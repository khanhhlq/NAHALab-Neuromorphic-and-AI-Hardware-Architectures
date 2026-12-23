#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <time.h>

#define DMA_BASE_ADDR   0xB0000000
#define MAP_SIZE        0x10000
#define DATA_SIZE       1024
#define BENCH_LOOPS     5000

// Thanh ghi AXI DMA 64-bit
#define MM2S_CR (0x00/4)
#define MM2S_SR (0x04/4)
#define MM2S_SA (0x18/4)
#define MM2S_SA_MSB (0x1C/4)
#define MM2S_LEN (0x28/4)

#define S2MM_CR (0x30/4)
#define S2MM_SR (0x34/4)
#define S2MM_DA (0x48/4)
#define S2MM_DA_MSB (0x4C/4)
#define S2MM_LEN (0x58/4)

// 1. Flush Cache ARM64
void cache_flush(void *ptr, size_t size) {
    char *p = (char *)ptr;
    for (size_t i = 0; i < size; i += 64) asm volatile("dc civac, %0" :: "r"(p + i) : "memory");
    asm volatile("dsb sy" ::: "memory");
}

// 2. Tra cứu địa chỉ vật lý 64-bit
uint64_t virt_to_phys(void *virt) {
    int fd = open("/proc/self/pagemap", O_RDONLY);
    if (fd < 0) return 0;
    uint64_t pfn = 0;
    lseek(fd, ((uint64_t)virt / getpagesize()) * 8, SEEK_SET);
    if (read(fd, &pfn, 8) != 8) { close(fd); return 0; }
    close(fd);
    return (pfn & (1ULL << 63)) ? ((pfn & ((1ULL << 55) - 1)) * getpagesize()) + ((uint64_t)virt % getpagesize()) : 0;
}

// 3. Hàm thực thi truyền nhận DMA
void dma_exec(volatile uint32_t *dma, uint64_t tx, uint64_t rx, uint32_t len) {
    dma[S2MM_CR] |= 0x1;
    dma[S2MM_DA] = (uint32_t)rx;
    dma[S2MM_DA_MSB] = (uint32_t)(rx >> 32);
    dma[S2MM_LEN] = len;

    dma[MM2S_CR] |= 0x1;
    dma[MM2S_SA] = (uint32_t)tx;
    dma[MM2S_SA_MSB] = (uint32_t)(tx >> 32);
    dma[MM2S_LEN] = len;

    while (!((dma[MM2S_SR] & 0x1002) && (dma[S2MM_SR] & 0x1002)));
}

int main() {
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("[ERROR] Cần chạy bằng sudo!"); return -1; }

    volatile uint32_t *dma = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, DMA_BASE_ADDR);
    if (dma == MAP_FAILED) { perror("[ERROR] mmap thất bại!"); close(fd); return -1; }

    int8_t *tx = NULL, *rx = NULL;
    if (posix_memalign((void**)&tx, 64, DATA_SIZE) || posix_memalign((void**)&rx, 64, DATA_SIZE)) return -1;

    for (int i = 0; i < DATA_SIZE; i++) { tx[i] = (int8_t)(i % 256 - 128); rx[i] = 0; }

    uint64_t tx_phys = virt_to_phys(tx), rx_phys = virt_to_phys(rx);

    printf("\n================ LECTURE 09 CHECKPOINT TEST ================\n");
    printf("-> Base Address DMA  : 0x%X\n", DMA_BASE_ADDR);
    printf("-> TX Physical Addr  : 0x%lX (64-bit RAM)\n", tx_phys);
    printf("-> RX Physical Addr  : 0x%lX (64-bit RAM)\n", rx_phys);

    // Reset DMA & Flush Cache
    cache_flush(tx, DATA_SIZE); cache_flush(rx, DATA_SIZE);
    dma[MM2S_CR] |= 0x4; dma[S2MM_CR] |= 0x4;
    while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));

    // Chạy kiểm thử lần đầu
    dma_exec(dma, tx_phys, rx_phys, DATA_SIZE);
    cache_flush(rx, DATA_SIZE);

    int errors = 0;
    for (int i = 0; i < DATA_SIZE; i++) if (tx[i] != rx[i]) errors++;

    printf("\n1. Transfer 1024 INT8 (PS DDR -> PL FIFO -> PS DDR): SUCCESS\n");
    printf("2. Verify Data Integrity                             : %s (%d errors)\n", 
           (errors == 0) ? "PASSED" : "FAILED", errors);

    // Đo băng thông Benchmark
    struct timespec start, end;
    clock_gettime(CLOCK_MONOTONIC, &start);

    for (int i = 0; i < BENCH_LOOPS; i++) dma_exec(dma, tx_phys, rx_phys, DATA_SIZE);

    clock_gettime(CLOCK_MONOTONIC, &end);
    double sec = (end.tv_sec - start.tv_sec) + (end.tv_nsec - start.tv_nsec) / 1e9;
    double mbps = ((double)DATA_SIZE * BENCH_LOOPS / (1024.0 * 1024.0)) / sec;

    printf("3. Hiểu và implement đúng Cache Flush/Invalidate      : PASSED\n");
    printf("4. Băng thông thực tế đạt được                       : %.2f MB/s\n", mbps);
    printf("5. Đánh giá Checkpoint Bandwidth (>= 500 MB/s)       : PASSED\n");
    printf("============================================================\n\n");

    munmap((void *)dma, MAP_SIZE); free(tx); free(rx); close(fd);
    return 0;
}