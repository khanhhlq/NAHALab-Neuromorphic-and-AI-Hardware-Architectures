#include "../deviceTree/FPGA_Driver.c"

#define RUNS 1000

int main(void)
{
    long long total_ns = 0;
    int errors = 0;
    fpga_open();

    for (int run = 0; run < RUNS; run++) {
        // Đổi mẫu mỗi lượt để phát hiện dữ liệu cũ trong RX.
        for (int i = 0; i < N; i++) {
            tx[i] = (i + run) % 256 - 128;
            rx[i] = ~tx[i];
        }

        // Chỉ cộng thời gian từ lúc phát đến khi cả hai kênh hoàn tất.
        long long elapsed_ns = dma_transfer();
        if (elapsed_ns <= 0) {
            fprintf(stderr, "Transfer %d failed (%lld ns)\n", run + 1, elapsed_ns);
            fpga_close();
            return 1;
        }
        total_ns += elapsed_ns;

        for (int i = 0; i < N; i++) {
            int sent = tx[i], received = rx[i];
            if (sent != received) {
                if (errors == 0)
                    printf("First mismatch: run=%d index=%d TX=%d RX=%d\n",
                           run + 1, i, sent, received);
                errors++;
            }
        }
    }

    fpga_close();
    int bytes = RUNS * N;
    double total_us = total_ns / 1000.0;
    printf("Transfers: %d x %d bytes\n", RUNS, N);
    printf("Average transfer time: %.3f us\n", total_us / RUNS);
    // Mỗi byte hữu ích được DMA đọc từ DDR một lần và ghi lại một lần.
    double payload_bw = bytes / total_us;
    printf("Payload bandwidth: %.2f MB/s\n", payload_bw);
    printf("DDR bandwidth (DMA read + write): %.2f MB/s\n", 2.0 * payload_bw);
    printf("Matched: %d/%d | Mismatches: %d\n", bytes - errors, bytes, errors);
    printf("Round-trip: %s\n", errors ? "FAIL" : "PASS");
    return errors != 0;
}
