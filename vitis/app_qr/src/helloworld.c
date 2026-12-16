/******************************************************************************
*
* Copyright (C) 2009 - 2014 Xilinx, Inc.  All rights reserved.
*
* Permission is hereby granted, free of charge, to any person obtaining a copy
* of this software and associated documentation files (the "Software"), to deal
* in the Software without restriction, including without limitation the rights
* to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
* copies of the Software, and to permit persons to whom the Software is
* furnished to do so, subject to the following conditions:
*
* The above copyright notice and this permission notice shall be included in
* all copies or substantial portions of the Software.
*
* Use of the Software is limited solely to applications:
* (a) running on a Xilinx device, or
* (b) that interact with a Xilinx device through a bus or interconnect.
*
* THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
* IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
* FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
* XILINX  BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY,
* WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF
* OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
* SOFTWARE.
*
* Except as contained in this notice, the name of the Xilinx shall not be used
* in advertising or otherwise to promote the sale, use or other dealings in
* this Software without prior written authorization from Xilinx.
*
******************************************************************************/

/*
 * helloworld.c: simple test application
 *
 * This application configures UART 16550 to baud rate 9600.
 * PS7 UART (Zynq) is not initialized by this application, since
 * bootrom/bsp configures it to baud rate 115200
 *
 * ------------------------------------------------
 * | UART TYPE   BAUD RATE                        |
 * ------------------------------------------------
 *   uartns550   9600
 *   uartlite    Configurable only in HW design
 *   ps7_uart    115200 (configured by bootrom/bsp)
 */

#include <stdio.h>
#include "xil_printf.h"
#include "xparameters.h"
#include "xgpio.h"
#include "xstatus.h"
#include "qrcodegen.h"
#include "xscugic.h"

static bool isFunctionOrReservedModule(int x, int y, int size);
void swtchIsr(void *InstancePtr);
int SetupInterruptSystem(XScuGic *IntcInstancePtr, XGpio *GpioInstancePtr);

#define CHANNEL       1             /* an AXI GPIO has 2 channels; we use channel 1 */
#define ALL_INPUTS    0xFF          /* TRI register: 1 = input  */
#define ALL_OUTPUTS   0x00          /* TRI register: 0 = output */
#define INTC_SWITCH_INTERRUPT_ID	XPAR_FABRIC_GPIO_0_VEC_ID
#define INTC_DEVICE_ID	XPAR_PS7_SCUGIC_0_DEVICE_ID
#define BASE_ADDR_REGS XPAR_DATA_PROCESSING_0_S00_AXI_BASEADDR
#define SWITCH_INTERRUPT XGPIO_IR_CH1_MASK
#define OFFSET_MASK 0x04
#define OFFSET_DATA 0x00

int main(void)
{

    /** init gpio */
    XGpio swtch = {0};
    XScuGic Intc;
    int status;
    u32 word;

    status = XGpio_Initialize(&swtch, XPAR_SWITCH_DEVICE_ID);
    if (status != XST_SUCCESS) {
        xil_printf("ERROR: cannot initialise the switches GPIO\r\n");
        return 1;
    }

    XGpio_SetDataDirection(&swtch, CHANNEL, ALL_INPUTS);

    SetupInterruptSystem(&Intc, &swtch);

    /** generate qr code */
    const char *text = "youtu.be/Sagg08DrO5U";                // User-supplied text
	enum qrcodegen_Ecc errCorLvl = qrcodegen_Ecc_LOW;  // Error correction level

	// Make and print the QR Code symbol
	uint8_t qrcode[qrcodegen_BUFFER_LEN_MAX];
	uint8_t tempBuffer[qrcodegen_BUFFER_LEN_MAX];
//	bool ok = qrcodegen_encodeText(text, tempBuffer, qrcode, errCorLvl,
//		2, 2, 0, true);

	bool ok = qrcode_generate_data(text, tempBuffer, qrcode, errCorLvl,
			2, 2, 0, true);

    xil_printf("\r\n   move the slide switches and watch the LEDs \r\n\r\n");

    int size = qrcodegen_getSize(qrcode);
	int border = 0;

//	for (int y = -border; y < size + border; y++) {
//        word = 0U;
//		for (int x = -border; x < size + border; x++) {
//			if (!isFunctionOrReservedModule(x, y, size)) {
//				bool val = qrcodegen_getModule(qrcode, x, y) ^ ((x+y)%2==0);
//                if (val) {
//                    word |= (1U << (24-x) );
//                }
//			}
//		}
//
//		Xil_Out32(BASE_ADDR_REGS + OFFSET_DATA, word);
//	}


	for (int y = -border; y < size + border; y++) {
        word = 0U;
		for (int x = -border; x < size + border; x++) {
			if (!isFunctionOrReservedModule(x, y, size)) {
				bool val = qrcodegen_getModule(qrcode, x, y);
                if (val) {
                    word |= (1U << (24-x) );
                }
			}
		}

		Xil_Out32(BASE_ADDR_REGS + OFFSET_DATA, word);
	}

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

void swtchIsr(void *InstancePtr)
{
    XGpio *GpioPtr = (XGpio *)InstancePtr;

    XGpio_InterruptDisable(GpioPtr, SWITCH_INTERRUPT);

    int last_switch_val = XGpio_DiscreteRead(GpioPtr, CHANNEL);
    int switch_changed = 1;

    if(last_switch_val >= 0 && last_switch_val <= 7) {
        Xil_Out32(BASE_ADDR_REGS + OFFSET_MASK, last_switch_val);
    }

    XGpio_InterruptClear(GpioPtr, SWITCH_INTERRUPT);
    XGpio_InterruptEnable(GpioPtr, SWITCH_INTERRUPT);
}

int SetupInterruptSystem(XScuGic *IntcInstancePtr, XGpio *GpioInstancePtr)
{
    int Status;
    XScuGic_Config *IntcConfig;

    IntcConfig = XScuGic_LookupConfig(INTC_DEVICE_ID);
    if (IntcConfig == NULL) {
        return XST_FAILURE;
    }

    Status = XScuGic_CfgInitialize(IntcInstancePtr, IntcConfig,
                                  IntcConfig->CpuBaseAddress);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    XScuGic_SetPriorityTriggerType(IntcInstancePtr, INTC_SWITCH_INTERRUPT_ID,
                                   0xA0, 0x3);

    Status = XScuGic_Connect(IntcInstancePtr, INTC_SWITCH_INTERRUPT_ID,
                             (Xil_ExceptionHandler)swtchIsr,
                             (void *)GpioInstancePtr);
    if (Status != XST_SUCCESS) {
        return XST_FAILURE;
    }

    XScuGic_Enable(IntcInstancePtr, INTC_SWITCH_INTERRUPT_ID);

    XGpio_InterruptEnable(GpioInstancePtr, SWITCH_INTERRUPT);
    XGpio_InterruptGlobalEnable(GpioInstancePtr);

    Xil_ExceptionInit();
    Xil_ExceptionRegisterHandler(XIL_EXCEPTION_ID_INT,
                                 (Xil_ExceptionHandler)XScuGic_InterruptHandler,
                                 IntcInstancePtr);
    Xil_ExceptionEnable();

    return XST_SUCCESS;
}
