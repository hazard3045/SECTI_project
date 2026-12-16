/* 
 * QR Code generator demo (C)
 * 
 * Run this command-line program with no arguments. The program
 * computes a demonstration QR Codes and print it to the console.
 * 
 * Copyright (c) Project Nayuki. (MIT License)
 * https://www.nayuki.io/page/qr-code-generator-library
 * 
 * Permission is hereby granted, free of charge, to any person obtaining a copy of
 * this software and associated documentation files (the "Software"), to deal in
 * the Software without restriction, including without limitation the rights to
 * use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of
 * the Software, and to permit persons to whom the Software is furnished to do so,
 * subject to the following conditions:
 * - The above copyright notice and this permission notice shall be included in
 *   all copies or substantial portions of the Software.
 * - The Software is provided "as is", without warranty of any kind, express or
 *   implied, including but not limited to the warranties of merchantability,
 *   fitness for a particular purpose and noninfringement. In no event shall the
 *   authors or copyright holders be liable for any claim, damages or other
 *   liability, whether in an action of contract, tort or otherwise, arising from,
 *   out of or in connection with the Software or the use or other dealings in the
 *   Software.
 */

#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "qrcodegen.h"

#define SRC_SIZE 25
#define DST_SIZE 200
#define SCALE    (DST_SIZE / SRC_SIZE) // 200 / 25 = 8

// Function prototypes
static void doBasicDemo(void);
static void printQr(const uint8_t qrcode[]);


// The main application program.
int main(void) {
	doBasicDemo();
	return EXIT_SUCCESS;
}



/*---- Demo suite ----*/

// Creates a single QR Code, then prints it to the console.
static void doBasicDemo(void) {
	const char *text = "Hello, world!";                // User-supplied text
	enum qrcodegen_Ecc errCorLvl = qrcodegen_Ecc_LOW;  // Error correction level
	
	// Make and print the QR Code symbol
	uint8_t qrcode[qrcodegen_BUFFER_LEN_MAX];
	uint8_t tempBuffer[qrcodegen_BUFFER_LEN_MAX];
	bool ok = qrcodegen_encodeText(text, tempBuffer, qrcode, errCorLvl,
		2, 2, 0, true);
	
	if (ok)
		printQr(qrcode);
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
            fputc(dst[y][x] ? '1' : '0', f);
        }
        fputc('\n', f);
    }

    fclose(f);
    return true;
}

static bool sauvegarder_texte25(const char *chemin, const uint8_t dst[SRC_SIZE][SRC_SIZE]) {
    FILE *f = fopen(chemin, "w");
    if (f == NULL) {
        perror("Erreur ouverture fichier texte");
        return false;
    }

    for (int y = 0; y < SRC_SIZE; y++) {
        for (int x = 0; x < SRC_SIZE; x++) {
            fputc(dst[y][x] ? '1' : '0', f);
        }
        fputc('\n', f);
    }

    fclose(f);
    return true;
}

static void printQr(const uint8_t qrcode[]) {
    int size = qrcodegen_getSize(qrcode);
    int border = 0;

    uint8_t grille25[SRC_SIZE][SRC_SIZE] = {0};

    for (int y = -border; y < size + border; y++) {
        for (int x = -border; x < size + border; x++) {
            if (!isFunctionOrReservedModule(x, y, size)) {
                bool val = qrcodegen_getModule(qrcode, x, y) ^ ((x + y) % 2 == 0);

                if (y >= 0 && y < SRC_SIZE && x >= 0 && x < SRC_SIZE) {
                    grille25[y][x] = val;
                }

                fputs((val ? "##" : "  "), stdout);
            } else {
                fputs("  ", stdout);
            }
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

    // 3. Sauvegarde dans un fichier
	sauvegarder_texte25("qr_data25.txt", grille25);
    sauvegarder_texte("qr_data.txt", grille200);
}