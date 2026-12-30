#include <stdio.h>
#include "../deviceTree/FPGA_Driver.c"

int main(void)
{
    const U32 data[4] = {0x12345678, 0xABCDEF01, 0x55555555, 0xAAAAAAAA};

    if (!fpga_open()) {
        fprintf(stderr, "Cannot open MY_IP via UIO.\n");
        return 1;
    }

    volatile U32 *reg = MY_IP_info.pio_32_mmap;
    int failed = 0;

    // Ghi cả 4 thanh ghi trước khi đọc để phát hiện lỗi trùng địa chỉ.
    for (int i = 0; i < 4; i++)
        reg[i] = data[i];

    for (int i = 0; i < 4; i++) {
        U32 value = reg[i];
        int match = (value == data[i]);
        printf("REG%d | Write: 0x%08X | Read: 0x%08X | %s\n",
               i, data[i], value, match ? "PASS" : "FAIL");
        if (!match)
            failed = 1;
    }

    fpga_close();
    return failed;
}
