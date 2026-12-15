#include "xparameters.h"
#include "xgpio.h"
#include "xstatus.h"
#include "xil_printf.h"
#include "qrcodegen.h"

static bool isFunctionOrReservedModule(int x, int y, int size);
static void doBasicDemo(void);
static void printQr(const uint8_t qrcode[]);

#define CHANNEL       1             /* an AXI GPIO has 2 channels; we use channel 1 */
#define ALL_INPUTS    0xFF          /* TRI register: 1 = input  */
#define ALL_OUTPUTS   0x00          /* TRI register: 0 = output */
#define EXIT_PATTERN  0xF0
#define DELAY_LOOPS   100000000     /* the delay between two reads */



int main(void)
{

    /** init gpio */
    XGpio reg, ready = {0};
    int status;
    u32 word;
    volatile int i;                

    status = XGpio_Initialize(&reg,  """XPAR_SWITCHES_DEVICE_ID""");
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: cannot initialise the switches GPIO\r\n");
        return 1;
    }

    status = XGpio_Initialize(&ready,  """XPAR_SWITCHES_DEVICE_ID""");
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: cannot initialise the switches GPIO\r\n");
        return 1;
    }

    XGpio_SetDataDirection(&reg, CHANNEL, ALL_OUTPUTS);
    XGpio_SetDataDirection(&ready, CHANNEL, ALL_OUTPUTS);

    /** generate qr code */
    const char *text = "Hello, world!";                // User-supplied text
	enum qrcodegen_Ecc errCorLvl = qrcodegen_Ecc_LOW;  // Error correction level
	
	// Make and print the QR Code symbol
	uint8_t qrcode[qrcodegen_BUFFER_LEN_MAX];
	uint8_t tempBuffer[qrcodegen_BUFFER_LEN_MAX];
	bool ok = qrcodegen_encodeText(text, tempBuffer, qrcode, errCorLvl,
		2, 2, 0, true);

    xil_printf("   Reg     GPIO at 0x%x \r\n", (unsigned)reg.BaseAddress);

    xil_printf("\r\n   move the slide switches and watch the LEDs \r\n\r\n");

    int size = qrcodegen_getSize(qrcode);
	int border = 0;

	for (int y = -border; y < size + border; y++) {
        word = 0U;
        XGpio_DiscreteWrite(&ready, CHANNEL, 0);
		for (int x = -border; x < size + border; x++) {
			if (!isFunctionOrReservedModule(x, y, size)) {
				bool val = qrcodegen_getModule(qrcode, x, y) ^ ((x+y)%2==0);
                if (val) {
                    word |= (1U << x);
                }
			}
		}
        XGpio_DiscreteWrite(&reg, CHANNEL, word);
        XGpio_DiscreteWrite(&ready, CHANNEL, 1);
	}

    XGpio_DiscreteWrite(&ready, CHANNEL, 0);

    while(1) {
        
    }

    xil_printf("\r\n-- End of program --\r\n");
    return 0;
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

static void printQr(const uint8_t qrcode[]) {
	int size = qrcodegen_getSize(qrcode);
	int border = 0;

	for (int y = -border; y < size + border; y++) {
		for (int x = -border; x < size + border; x++) {
			if (!isFunctionOrReservedModule(x, y, size)) {
				bool val = qrcodegen_getModule(qrcode, x, y) ^ ((x+y)%2==0);
				fputs((val ? "##" : "  "), stdout);
			} else {
				fputs("  ", stdout);
			}
		}
		fputs("\n", stdout);
	}
	fputs("\n", stdout);
}