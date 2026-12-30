#define _FILE_OFFSET_BITS 64

#include <stdio.h>
#include "../deviceTree/UART_Driver.c"

int main(void)
{
    int pass = 0;

    if (uart_open() != 0) {
        printf("Cannot initialize UART0.\n");
        return 1;
    }

    printf("UART Echo Test - 115200 baud, 8N1\n\n");

    for (int tx = 0; tx < 256; tx++) {

        if (uart_send(tx) != 0) {
            printf("TX timeout\n");
            break;
        }

        int rx = uart_receive();

        if (rx < 0) {
            printf("RX timeout\n");
            break;
        }

        if (tx == rx)
            pass++;

        printf("TX: 0x%02X | RX: 0x%02X | %s\n",
               tx, rx, tx == rx ? "PASS" : "FAIL");
    }

    uart_close();

    printf("\nResult: %d/256 PASS\n", pass);

    return pass == 256 ? 0 : 1;
}