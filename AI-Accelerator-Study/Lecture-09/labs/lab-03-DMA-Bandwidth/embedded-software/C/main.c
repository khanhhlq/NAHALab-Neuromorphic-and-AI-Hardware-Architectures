#include "../deviceTree/FPGA_Driver.c"

int main(void)
{
    fpga_open();

    for (int i = 0; i < N; i++) {
        tx[i] = (i % 256) - 128;
        rx[i] = ~tx[i];  // Giá trị ban đầu luôn khác dữ liệu gửi.
    }

    // Đo một vòng DDR → BRAM → DDR, không tính reset và cấu hình.
    long long elapsed_ns = dma_transfer();
    if (elapsed_ns <= 0) {
        if (elapsed_ns == 0) fprintf(stderr, "Invalid transfer time\n");
        fpga_close();
        return 1;
    }

    double time_us = elapsed_ns / 1000.0;
    printf("Transfer time: %.3f us\n", time_us);
    printf("Bandwidth: %.2f MB/s\n", N / time_us);

    // So sánh đủ N phần tử, chỉ in chi tiết lỗi đầu tiên.
    int errors = 0;
    for (int i = 0; i < N; i++) {
        int sent = tx[i], received = rx[i];
        if (sent != received) {
            if (errors == 0)
                printf("First mismatch: index=%d TX=%d RX=%d\n", i, sent, received);
            errors++;
        }
    }

    printf("Matched: %d/%d | Mismatches: %d\n", N - errors, N, errors);
    printf("Round-trip: %s\n", errors ? "FAIL" : "PASS");
    fpga_close();
    return errors != 0;
}
