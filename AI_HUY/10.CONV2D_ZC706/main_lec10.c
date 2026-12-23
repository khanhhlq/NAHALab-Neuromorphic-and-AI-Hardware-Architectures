#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <time.h>
#include <string.h>

// =========================================================================
// 1. CẤU HÌNH ĐỊA CHỈ & KÍCH THƯỚC (Khớp Vivado Address Editor & Verilog)
// =========================================================================
#define DMA_BASE_ADDR   0xA0000000  // Trùng khớp địa chỉ AXI DMA S_AXI_LITE
#define MAP_SIZE        0x10000     // 64K

#define IMG_W 5
#define IMG_H 5
#define K_SIZE 3
#define OUT_W (IMG_W - K_SIZE + 1) // 3
#define OUT_H (IMG_H - K_SIZE + 1) // 3

#define NUM_WEIGHTS (K_SIZE * K_SIZE)    // 9 int32 (36 bytes)
#define NUM_PIXELS  (IMG_W * IMG_H)      // 25 int32 (100 bytes)
#define NUM_OUT     (OUT_W * OUT_H)      // 9 int32 (36 bytes)

#define TX_SIZE ((NUM_WEIGHTS + NUM_PIXELS) * 4) // Total 136 bytes gửi tới PL
#define RX_SIZE (NUM_OUT * 4)                    // Total 36 bytes nhận từ PL

#define LATENCY_BENCH_LOOPS 500                  // Số lần lặp để đo độ trễ trung bình

// =========================================================================
// 2. THANH GHI AXI DMA (Hỗ trợ 64-bit Physical Address cho KR260)
// =========================================================================
#define MM2S_CR      (0x00/4)
#define MM2S_SR      (0x04/4)
#define MM2S_SA      (0x18/4)
#define MM2S_SA_MSB  (0x1C/4)
#define MM2S_LEN     (0x28/4)

#define S2MM_CR      (0x30/4)
#define S2MM_SR      (0x34/4)
#define S2MM_DA      (0x48/4)
#define S2MM_DA_MSB  (0x4C/4)
#define S2MM_LEN     (0x58/4)

// =========================================================================
// 3. HÀM TIỆN ÍCH HỆ THỐNG
// =========================================================================

// Flush & Invalidate Cache ARM64 để đảm bảo tính toàn vẹn dữ liệu RAM-DMA
void cache_flush(void *ptr, size_t size) {
    char *p = (char *)ptr;
    for (size_t i = 0; i < size; i += 64) asm volatile("dc civac, %0" :: "r"(p + i) : "memory");
    asm volatile("dsb sy" ::: "memory");
}

// Chuyển đổi địa chỉ ảo User-Space thành địa chỉ vật lý 64-bit trên DDR
uint64_t virt_to_phys(void *virt) {
    int fd = open("/proc/self/pagemap", O_RDONLY);
    if (fd < 0) return 0;
    uint64_t pfn = 0;
    lseek(fd, ((uint64_t)virt / getpagesize()) * 8, SEEK_SET);
    if (read(fd, &pfn, 8) != 8) { close(fd); return 0; }
    close(fd);
    return (pfn & (1ULL << 63)) ? ((pfn & ((1ULL << 55) - 1)) * getpagesize()) + ((uint64_t)virt % getpagesize()) : 0;
}

// Nạp dữ liệu binary thô từ file .bin vào bộ nhớ RAM
int load_bin_file(const char *filename, void *buffer, size_t expected_size) {
    FILE *fp = fopen(filename, "rb");
    if (!fp) {
        fprintf(stderr, "[ERROR] Không mở được file: %s\n", filename);
        return -1;
    }
    fseek(fp, 0, SEEK_END);
    size_t file_size = ftell(fp);
    fseek(fp, 0, SEEK_SET);

    if (file_size != expected_size) {
        fprintf(stderr, "[ERROR] Kích thước file %s không khớp! Cần %zu bytes, thực tế: %zu bytes\n", filename, expected_size, file_size);
        fclose(fp);
        return -1;
    }
    fread(buffer, 1, file_size, fp);
    fclose(fp);
    return 0;
}

// =========================================================================
// 4. THỰC THI TRUYỀN NHẬN DMA
// =========================================================================
void dma_exec_conv2d(volatile uint32_t *dma, uint64_t tx_phys, uint64_t rx_phys) {
    // Xóa cờ ngắt cũ (Write-1-to-Clear)
    dma[MM2S_SR] = 0x1000;
    dma[S2MM_SR] = 0x1000;

    // 1. Kích hoạt Kênh Nhận (S2MM)
    dma[S2MM_CR] |= 0x1;
    dma[S2MM_DA] = (uint32_t)rx_phys;
    dma[S2MM_DA_MSB] = (uint32_t)(rx_phys >> 32);
    dma[S2MM_LEN] = RX_SIZE;

    // 2. Kích hoạt Kênh Gửi (MM2S)
    dma[MM2S_CR] |= 0x1;
    dma[MM2S_SA] = (uint32_t)tx_phys;
    dma[MM2S_SA_MSB] = (uint32_t)(tx_phys >> 32);
    dma[MM2S_LEN] = TX_SIZE;

    // 3. Chờ cả 2 kênh hoàn tất (Bit 1: Idle, Bit 12: Complete)
    while (!((dma[MM2S_SR] & 0x1002) && (dma[S2MM_SR] & 0x1002)));
}

// =========================================================================
// 5. CHƯƠNG TRÌNH CHÍNH
// =========================================================================
int main() {
    printf("\n================ LECTURE 10 - CONV2D INTEGRATION CHECKPOINT ================\n");

    // 1. Mở /dev/mem & Mapping DMA Register Space
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("[ERROR] Cần chạy bằng quyền sudo!"); return -1; }

    volatile uint32_t *dma = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, DMA_BASE_ADDR);
    if (dma == MAP_FAILED) { perror("[ERROR] mmap DMA thất bại!"); close(fd); return -1; }
    printf("[1/5] Init C Driver & Map DMA Base 0x%X : SUCCESS\n", DMA_BASE_ADDR);

    // 2. Cấp phát bộ nhớ Aligned 64-byte cho DMA
    int32_t *tx_cma = NULL, *rx_cma = NULL;
    if (posix_memalign((void**)&tx_cma, 64, TX_SIZE) || posix_memalign((void**)&rx_cma, 64, RX_SIZE)) {
        fprintf(stderr, "[ERROR] Cấp phát bộ nhớ DMA thất bại!\n"); return -1;
    }

    // 3. Nạp dữ liệu weights.bin và image.bin nối tiếp nhau vào tx_cma
    if (load_bin_file("weights.bin", tx_cma, NUM_WEIGHTS * 4) != 0) return -1;
    if (load_bin_file("image.bin", tx_cma + NUM_WEIGHTS, NUM_PIXELS * 4) != 0) return -1;
    memset(rx_cma, 0, RX_SIZE);
    printf("[2/5] Load Testing Binary Data (Weights + Image)  : SUCCESS\n");

    uint64_t tx_phys = virt_to_phys(tx_cma);
    uint64_t rx_phys = virt_to_phys(rx_cma);
    printf("      -> TX Phys: 0x%lX | RX Phys: 0x%lX\n", tx_phys, rx_phys);

    // Reset DMA phần cứng ban đầu
    dma[MM2S_CR] |= 0x4; dma[S2MM_CR] |= 0x4;
    while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));

    // 4. Chạy Conv2D Accelerator trên PL
    printf("[3/5] Executing Conv2D Accelerator on PL          : ");
    fflush(stdout);

    cache_flush(tx_cma, TX_SIZE);
    cache_flush(rx_cma, RX_SIZE);

    dma_exec_conv2d(dma, tx_phys, rx_phys);

    cache_flush(rx_cma, RX_SIZE);
    printf("DONE\n");

    // 5. Nạp kết quả ref_output.bin từ PyTorch & So sánh
    int32_t *pytorch_ref = (int32_t *)malloc(RX_SIZE);
    if (!pytorch_ref || load_bin_file("ref_output.bin", pytorch_ref, RX_SIZE) != 0) return -1;

    int errors = 0;
    for (int i = 0; i < NUM_OUT; i++) {
        if (rx_cma[i] != pytorch_ref[i]) errors++;
    }

    printf("[4/5] Verify Result vs PyTorch Output             : %s (%d errors)\n\n",
           (errors == 0) ? "PASSED (Khớp 100%)" : "FAILED", errors);

    // In trực quan ma trận kết quả 3x3
    printf("--- MA TRẬN KẾT QUẢ OUTPUT (3x3) ---\n");
    printf("PL Accelerator Output:\t\tPyTorch Golden Output:\n");
    for (int r = 0; r < OUT_H; r++) {
        for (int c = 0; c < OUT_W; c++) printf("%5d ", rx_cma[r * OUT_W + c]);
        printf("\t\t");
        for (int c = 0; c < OUT_W; c++) printf("%5d ", pytorch_ref[r * OUT_W + c]);
        printf("\n");
    }
    printf("------------------------------------\n\n");

    // 6. Đo Latency thực tế trên Board (Đã xử lý chống treo DMA)
    printf("[5/5] Actual Latency Benchmark (Benchmarking %d runs)... ", LATENCY_BENCH_LOOPS);
    fflush(stdout);

    struct timespec start, end;
    clock_gettime(CLOCK_MONOTONIC, &start);

    for (int i = 0; i < LATENCY_BENCH_LOOPS; i++) {
        // Soft-reset DMA giữa các lượt chạy liên tục để giải phóng kênh truyền
        dma[MM2S_CR] |= 0x4; dma[S2MM_CR] |= 0x4;
        while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));

        dma_exec_conv2d(dma, tx_phys, rx_phys);
    }

    clock_gettime(CLOCK_MONOTONIC, &end);
    double total_sec = (end.tv_sec - start.tv_sec) + (end.tv_nsec - start.tv_nsec) / 1e9;
    double latency_us = (total_sec / LATENCY_BENCH_LOOPS) * 1e6;

    printf("SUCCESS\n");
    printf("      -> Latency trung bình cho 1 ảnh 5x5         : %.3f us\n\n", latency_us);

    printf("========================================================================\n");
    printf("CHECKPOINT LECTURE 10 STATUS: %s\n", (errors == 0) ? "PASSED ALL REQUIREMENTS" : "FAILED VALIDATION");
    printf("========================================================================\n\n");

    // Giải phóng bộ nhớ và kết thúc
    munmap((void *)dma, MAP_SIZE);
    free(tx_cma); free(rx_cma); free(pytorch_ref);
    close(fd);
    return (errors == 0) ? 0 : -1;
}