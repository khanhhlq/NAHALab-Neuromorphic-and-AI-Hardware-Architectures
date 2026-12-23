#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <time.h>
#include <string.h>

// =========================================================================
// 1. CẤU HÌNH ĐỊA CHỈ & KÍCH THƯỚC
// =========================================================================
#define DMA_BASE_ADDR   0xA0000000  
#define IP_BASE_ADDR    0xA0010000  
#define MAP_SIZE        0x20000     

#define TILE_W 32
#define TILE_H 32
#define NUM_TILES 3
#define OUT_W 30
#define OUT_H 30

#define TX_SIZE (NUM_TILES * TILE_W * TILE_H)             // 3072 bytes
#define RX_SIZE (OUT_W * OUT_H * 4)                       // 3600 bytes (900 x int32)
#define PAGE_SIZE_4K 4096                                 // 1 Trang bộ nhớ Linux ARM64

// Thanh ghi AXI DMA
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

// Flush CPU cache cho ARMv8
void cache_flush(void *ptr, size_t size) {
    char *p = (char *)ptr;
    for (size_t i = 0; i < size; i += 64) asm volatile("dc civac, %0" :: "r"(p + i) : "memory");
    asm volatile("dsb sy" ::: "memory");
}

uint64_t virt_to_phys(void *virt) {
    int fd = open("/proc/self/pagemap", O_RDONLY);
    if (fd < 0) return 0;
    uint64_t pfn = 0;
    lseek(fd, ((uint64_t)virt / getpagesize()) * 8, SEEK_SET);
    if (read(fd, &pfn, 8) != 8) { close(fd); return 0; }
    close(fd);
    return (pfn & (1ULL << 63)) ? ((pfn & ((1ULL << 55) - 1)) * getpagesize()) + ((uint64_t)virt % getpagesize()) : 0;
}

int load_bin_file(const char *filename, void *buffer, size_t expected_size) {
    FILE *fp = fopen(filename, "rb");
    if (!fp) {
        fprintf(stderr, "[ERROR] Khong the mo file: %s\n", filename);
        return -1;
    }
    fseek(fp, 0, SEEK_END);
    size_t file_size = ftell(fp);
    fseek(fp, 0, SEEK_SET);

    if (file_size != expected_size) {
        fprintf(stderr, "[ERROR] File %s sai size! Can %zu, thuc te: %zu\n", filename, expected_size, file_size);
        fclose(fp);
        return -1;
    }

    if (fread(buffer, 1, file_size, fp) != file_size) {
        fprintf(stderr, "[ERROR] Doc file %s khong du du lieu!\n", filename);
        fclose(fp);
        return -1;
    }

    fclose(fp);
    return 0;
}

void dma_exec_conv2d(volatile uint32_t *dma, uint64_t tx_phys, uint64_t rx_phys) {
    dma[MM2S_SR] = 0x1000;
    dma[S2MM_SR] = 0x1000;

    dma[S2MM_CR] |= 0x1;
    dma[S2MM_DA] = (uint32_t)rx_phys;
    dma[S2MM_DA_MSB] = (uint32_t)(rx_phys >> 32);
    dma[S2MM_LEN] = RX_SIZE;

    dma[MM2S_CR] |= 0x1;
    dma[MM2S_SA] = (uint32_t)tx_phys;
    dma[MM2S_SA_MSB] = (uint32_t)(tx_phys >> 32);
    dma[MM2S_LEN] = TX_SIZE;

    while (!((dma[MM2S_SR] & 0x1002) && (dma[S2MM_SR] & 0x1002)));
}

int main() {
    printf("\n=================================================\n");
    printf("[BAT DAU TEST] CONV2D TILING SYSTEM DEBUGGER\n");
    printf("=================================================\n");
    fflush(stdout);

    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("[ERROR] Hay chay bang quyen sudo!"); return -1; }

    volatile uint32_t *dma = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, DMA_BASE_ADDR);
    if (dma == MAP_FAILED) { perror("[ERROR] mmap DMA failed!"); close(fd); return -1; }
    volatile uint32_t *ip_regs = dma + (0x10000 / 4);

    uint8_t *tx_cma = NULL;
    int32_t *rx_cma = NULL;

    // FIX CHÍNH LÀ Ở ĐÂY: Căn lề 4096 bytes để bộ nhớ luôn bắt đầu ngay đầu Trang RAM vật lý
    if (posix_memalign((void**)&tx_cma, PAGE_SIZE_4K, PAGE_SIZE_4K) || 
        posix_memalign((void**)&rx_cma, PAGE_SIZE_4K, PAGE_SIZE_4K)) {
        fprintf(stderr, "[ERROR] Cap phat CMA failure!\n"); 
        close(fd); 
        return -1;
    }

    int8_t kernel_buf[9];
    if (load_bin_file("kernel_data.bin", kernel_buf, 9) != 0) return -1;
    if (load_bin_file("input_data.bin", tx_cma, TX_SIZE) != 0) return -1;
    
    int32_t *golden_ref = (int32_t *)malloc(RX_SIZE);
    if (load_bin_file("golden_output.bin", golden_ref, RX_SIZE) != 0) return -1;

    memset(rx_cma, 0, RX_SIZE);
    uint64_t tx_phys = virt_to_phys(tx_cma);
    uint64_t rx_phys = virt_to_phys(rx_cma);

    // Ghi Kernel
    for (int i = 0; i < 9; i++) ip_regs[i] = (int32_t)kernel_buf[i];

    // Reset & Chạy DMA
    dma[MM2S_CR] |= 0x4; dma[S2MM_CR] |= 0x4;
    while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));

    cache_flush(tx_cma, TX_SIZE);
    cache_flush(rx_cma, RX_SIZE);

    dma_exec_conv2d(dma, tx_phys, rx_phys);
    cache_flush(rx_cma, RX_SIZE);

    // 1. IN SƠ ĐỒ LỖI 2D (MATRIX VISUALIZER)
    printf("\n[MA TRAN TRANG THAI PHAN CUNG (30x30 Output)]\n");
    printf("   ");
    for (int c = 0; c < OUT_W; c++) printf("%d", c % 10);
    printf("\n");

    int match_cnt = 0, error_cnt = 0;
    int first_err_idx = -1;

    for (int r = 0; r < OUT_H; r++) {
        printf("%02d ", r);
        for (int c = 0; c < OUT_W; c++) {
            int idx = r * OUT_W + c;
            if (rx_cma[idx] == golden_ref[idx]) {
                match_cnt++;
                printf("."); // Dot = Đúng
            } else {
                error_cnt++;
                printf("X"); // X = Sai
                if (first_err_idx == -1) first_err_idx = idx;
            }
        }
        printf("\n");
    }

    // 2. PHÂN TÍCH KẾT QUẢ
    printf("\n=================================================\n");
    printf("[KET QUA DIAGNOSTIC]\n");
    printf(" - So mau KHOP  : %d / 900\n", match_cnt);
    printf(" - So mau LOI   : %d / 900\n", error_cnt);
    
    if (first_err_idx != -1) {
        int err_row = first_err_idx / OUT_W;
        int err_col = first_err_idx % OUT_W;
        printf(" -> Lỗi đầu tiên xuất hiện tại Index [%d] (Hang: %d, Cot: %d)\n", first_err_idx, err_row, err_col);
        printf(" -> HW Out = %d (0x%08X) | Golden = %d (0x%08X)\n", 
                rx_cma[first_err_idx], rx_cma[first_err_idx], 
                golden_ref[first_err_idx], golden_ref[first_err_idx]);
    } else {
        printf(" -> KET QUA: SUCCESS! PHAN CUNG CHAY CHUAN 100%% (900/900)\n");
    }
    printf("=================================================\n");

    munmap((void *)dma, MAP_SIZE);
    free(tx_cma); free(rx_cma); free(golden_ref);
    close(fd);
    return 0;
}