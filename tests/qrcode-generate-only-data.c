#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "qrcodegen.h"

#define SRC_SIZE 25
#define DST_SIZE 200
#define SCALE    (DST_SIZE / SRC_SIZE) // 200 / 25 = 8
#define LENGTH_OVERFLOW -1



// Function prototypes
static void printQr(const uint8_t qrcode[], char dst[18]);

bool qrcodegen_encodeSegmentsAdvanced2(const struct qrcodegen_Segment segs[], size_t len, enum qrcodegen_Ecc ecl,
		int minVersion, int maxVersion, enum qrcodegen_Mask mask, bool boostEcl, uint8_t tempBuffer[], uint8_t qrcode[]) {
	assert(segs != NULL || len == 0);
	assert(qrcodegen_VERSION_MIN <= minVersion && minVersion <= maxVersion && maxVersion <= qrcodegen_VERSION_MAX);
	assert(0 <= (int)ecl && (int)ecl <= 3 && -1 <= (int)mask && (int)mask <= 7);
	
	// Find the minimal version number to use
	int version, dataUsedBits;
	for (version = minVersion; ; version++) {
		int dataCapacityBits = getNumDataCodewords(version, ecl) * 8;  // Number of data bits available
		dataUsedBits = getTotalBits(segs, len, version);
		if (dataUsedBits != LENGTH_OVERFLOW && dataUsedBits <= dataCapacityBits)
			break;  // This version number is found to be suitable
		if (version >= maxVersion) {  // All versions in the range could not fit the given data
			qrcode[0] = 0;  // Set size to invalid value for safety
			return false;
		}
	}
	assert(dataUsedBits != LENGTH_OVERFLOW);
	
	// Concatenate all segments to create the data bit string
	memset(qrcode, 0, (size_t)qrcodegen_BUFFER_LEN_FOR_VERSION(version) * sizeof(qrcode[0]));
	int bitLen = 0;
	for (size_t i = 0; i < len; i++) {
		const struct qrcodegen_Segment *seg = &segs[i];
		appendBitsToBuffer((unsigned int)seg->mode, 4, qrcode, &bitLen);
		appendBitsToBuffer((unsigned int)seg->numChars, numCharCountBits(seg->mode, version), qrcode, &bitLen);
		for (int j = 0; j < seg->bitLength; j++) {
			int bit = (seg->data[j >> 3] >> (7 - (j & 7))) & 1;
			appendBitsToBuffer((unsigned int)bit, 1, qrcode, &bitLen);
		}
	}
	assert(bitLen == dataUsedBits);
	
	// Add terminator and pad up to a byte if applicable
	int dataCapacityBits = getNumDataCodewords(version, ecl) * 8;
	assert(bitLen <= dataCapacityBits);
	int terminatorBits = dataCapacityBits - bitLen;
	if (terminatorBits > 4)
		terminatorBits = 4;
	appendBitsToBuffer(0, terminatorBits, qrcode, &bitLen);
	appendBitsToBuffer(0, (8 - bitLen % 8) % 8, qrcode, &bitLen);
	assert(bitLen % 8 == 0);
	
	// Pad with alternating bytes until data capacity is reached
	for (uint8_t padByte = 0xEC; bitLen < dataCapacityBits; padByte ^= 0xEC ^ 0x11)
		appendBitsToBuffer(padByte, 8, qrcode, &bitLen);
	
	// Compute ECC, draw modules
	addEccAndInterleave(qrcode, version, ecl, tempBuffer);
	initializeFunctionModules(version, qrcode);
	drawCodewords(tempBuffer, getNumRawDataModules(version) / 8, qrcode);
	//drawLightFunctionModules(qrcode, version);
	//initializeFunctionModules(version, tempBuffer);
		
	return true;
}


bool qrcodegen_without_mask_encodeText(const char *text, uint8_t tempBuffer[], uint8_t qrcode[],
		enum qrcodegen_Ecc ecl, int minVersion, int maxVersion, enum qrcodegen_Mask mask, bool boostEcl) {
	
	size_t textLen = strlen(text);
	if (textLen == 0)
		return qrcodegen_encodeSegmentsAdvanced(NULL, 0, ecl, minVersion, maxVersion, mask, boostEcl, tempBuffer, qrcode);
	size_t bufLen = (size_t)qrcodegen_BUFFER_LEN_FOR_VERSION(maxVersion);
	
	struct qrcodegen_Segment seg;
	if (qrcodegen_isNumeric(text)) {
		if (qrcodegen_calcSegmentBufferSize(qrcodegen_Mode_NUMERIC, textLen) > bufLen)
			goto fail;
		seg = qrcodegen_makeNumeric(text, tempBuffer);
	} else if (qrcodegen_isAlphanumeric(text)) {
		if (qrcodegen_calcSegmentBufferSize(qrcodegen_Mode_ALPHANUMERIC, textLen) > bufLen)
			goto fail;
		seg = qrcodegen_makeAlphanumeric(text, tempBuffer);
	} else {
		if (textLen > bufLen)
			goto fail;
		for (size_t i = 0; i < textLen; i++)
			tempBuffer[i] = (uint8_t)text[i];
		seg.mode = qrcodegen_Mode_BYTE;
		seg.bitLength = calcSegmentBitLength(seg.mode, textLen);
		if (seg.bitLength == LENGTH_OVERFLOW)
			goto fail;
		seg.numChars = (int)textLen;
		seg.data = tempBuffer;
	}
	return qrcodegen_encodeSegmentsAdvanced2(&seg, 1, ecl, minVersion, maxVersion, mask, boostEcl, tempBuffer, qrcode);
	
fail:
	qrcode[0] = 0;  // Set size to invalid value for safety
	return false;
}


// The main application program.
int main(void) {
    const char *text = "Hello, world!";                // User-supplied text
	enum qrcodegen_Ecc errCorLvl = qrcodegen_Ecc_LOW;  // Error correction level
	
	// Make and print the QR Code symbol
	uint8_t qrcode[qrcodegen_BUFFER_LEN_MAX];
	uint8_t tempBuffer[qrcodegen_BUFFER_LEN_MAX];

	for(int mask = 0; mask <= 0; mask++) {
		bool ok = qrcodegen_without_mask_encodeText(text, tempBuffer, qrcode, errCorLvl,
		2, 2, 0, true);

		char dst[18] = "data";
		itoa(mask, dst+8, 10);
		strcat(dst, "_reg5.txt");
	
		if (ok){
			printQr(qrcode, dst);
		}
	}
	return EXIT_SUCCESS;
}


static bool isFunctionOrReservedModule(int x, int y, int size) {
	// Hors de la matrice (quiet zone)
	if (x < 0 || x >= size || y < 0 || y >= size)
		return true;

	// Lignes de synchronisation (timing patterns)
	if (x == 6 || y == 6)
		return true;

	// 3 motifs de recherche (finder) + séparateurs autour (0..8)
	if ((x <= 8 && y <= 8) ||
	    (x >= size - 8 && y <= 8) ||
	    (x <= 8 && y >= size - 8))
		return true;

	// Motif d'alignement en version 2 (centre en 18, 18 -> zone 16..20)
	if (size >= 25 && x >= 16 && x <= 20 && y >= 16 && y <= 20)
		return true;

	return false;
}

static bool sauvegarder_texte(const char *chemin, const uint8_t dst[DST_SIZE][DST_SIZE]) {
    FILE *f = fopen(chemin, "w");
    if (f == NULL) {
        perror("Erreur ouverture fichier texte");
        return false;
    }

    for (int y = 0; y < DST_SIZE; y++) {
        for (int x = 0; x < DST_SIZE; x++) {
            fputc(dst[y][x] ? '0' : '1', f);
        }
        fputc('\n', f);
    }

    fclose(f);
    return true;
}

static void printQr(const uint8_t qrcode[], char dst[18]) {
	int size = qrcodegen_getSize(qrcode);
	int border = 0;

	uint8_t grille25[SRC_SIZE][SRC_SIZE] = {0};

	for (int y = -border; y < size + border; y++) {
		for (int x = -border; x < size + border; x++) {
			grille25[y][x] = qrcodegen_getModule(qrcode, x, y);
			fputs((qrcodegen_getModule(qrcode, x, y) ? "##" : "  "), stdout);
		}
		fputs("\n", stdout);
	}
	fputs("\n", stdout);

	uint8_t grille200[DST_SIZE][DST_SIZE] = {0};

    for (int y = 0; y < SRC_SIZE; y++) {
        for (int x = 0; x < SRC_SIZE; x++) {
            uint8_t v = grille25[y][x];
            for (int dy = 0; dy < SCALE; dy++) {
                for (int dx = 0; dx < SCALE; dx++) {
                    grille200[y * SCALE + dy][x * SCALE + dx] = v;
                }
            }
        }
    }

	sauvegarder_texte(dst, grille200);
}