#include <stdint.h>
#include <stdio.h>
#include "qrcodegen.h"

int main(void) {
    uint8_t result[10];  // Array of bytes, not pointers
    reedSolomonComputeDivisor(10, result);

    // Print each byte in decimal and hexadecimal
    for (int i = 0; i < 10; i++) {
        printf("result[%d] = %u (0x%02X)\n", i, result[i], result[i]);
    }

    return 0;
}