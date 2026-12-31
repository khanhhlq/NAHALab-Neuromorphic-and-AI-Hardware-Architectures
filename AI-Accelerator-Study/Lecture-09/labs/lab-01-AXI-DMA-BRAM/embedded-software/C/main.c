#include "../deviceTree/FPGA_Driver.c"

int main(void)
{
    fpga_open();

    // Mỗi phần tử INT8 chiếm một byte.
    for (int i = 0; i < N; i++) {
        tx[i] = (i % 256) - 128;
        rx[i] = 0;
    }

    int status = dma_transfer();
    if (status == 0)
        printf("DMA completed: %d bytes received\n", N);

    fpga_close();
    return status;
}
