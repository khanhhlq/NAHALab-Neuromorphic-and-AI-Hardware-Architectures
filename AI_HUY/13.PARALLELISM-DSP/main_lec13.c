#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>
#include <time.h>
#include <string.h>
 
// =========================================================================
// 1. CAU HINH DIA CHI & KICH THUOC (theo Address Editor - Vivado)
// =========================================================================
#define DMA_BASE_ADDR   0xA0000000   // axi_dma_0/S_AXI_LITE  (Range 64K)
#define IP_BASE_ADDR    0xA0010000   // gemm_axi_wrapper_0/s_axi (Range 4K)
#define MAP_SIZE        0x20000      // du de bao ca 2 vung tren trong 1 lan mmap
 
#define M 8
#define K 16
#define N 8
 
#define A_SIZE  (M * K)              // 128 byte  (int8)
#define B_SIZE  (K * N)              // 128 byte  (int8)
#define TX_SIZE (A_SIZE + B_SIZE)    // 256 byte  (A ghep truoc, B ghep sau)
#define RX_SIZE (M * N * 4)          // 256 byte  (64 phan tu int32)
#define NUM_C_ELEM (M * N)           // 64
 
#define PAGE_SIZE_4K 4096
 
// Thanh ghi AXI DMA (giu nguyen offset chuan cua IP axi_dma)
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
 
// Thanh ghi AXI4-Lite cua gemm_axi_wrapper (dung theo gemm_axi_wrapper.v)
// CTRL_REG   (0x00): bit0 = start (ghi 1 de kich hoat, ghi 0 truoc khi chay lai)
// STATUS_REG (0x04): bit0 = busy, bit1 = done (chi doc)
#define CTRL_REG     (0x00/4)
#define STATUS_REG   (0x04/4)
 
// =========================================================================
// 2. HAM TIEN ICH (giu nguyen tu lec truoc - da chay dung tren kit)
// =========================================================================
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
 
// =========================================================================
// 3. LUONG DIEU KHIEN DMA + WRAPPER CHO GEMM 8x8
//    Khac voi conv2d lec truoc: phai doi MM2S gui XONG (A+B da nam trong RAM
//    cua IP) roi moi duoc ghi START qua AXI4-Lite, vi controller khong tu
//    kich hoat tinh toan - phai cho phan mem bam nut.
// =========================================================================
void dma_exec_gemm(volatile uint32_t *dma, volatile uint32_t *ip_regs,
                    uint64_t tx_phys, uint64_t rx_phys) {
    // Xoa co trang thai cu (bit IOC/Err) truoc khi chay lan moi
    dma[MM2S_SR] = 0x1000;
    dma[S2MM_SR] = 0x1000;
 
    // 1. Cau hinh va bat S2MM TRUOC - san sang nhan ket qua ngay khi IP xuat ra
    dma[S2MM_CR]     |= 0x1;
    dma[S2MM_DA]       = (uint32_t)rx_phys;
    dma[S2MM_DA_MSB]   = (uint32_t)(rx_phys >> 32);
    dma[S2MM_LEN]       = RX_SIZE;
 
    // 2. Cau hinh va bat MM2S - day 256 byte (A roi B) vao s_axis cua wrapper
    dma[MM2S_CR]      |= 0x1;
    dma[MM2S_SA]        = (uint32_t)tx_phys;
    dma[MM2S_SA_MSB]    = (uint32_t)(tx_phys >> 32);
    dma[MM2S_LEN]        = TX_SIZE;
 
    // 3. Cho MM2S gui xong - luc nay A va B da duoc wrapper ghi het vao RAM cua IP
    while (!(dma[MM2S_SR] & 0x1002));
    printf("[INFO] MM2S hoan tat - da nap du 128 byte A + 128 byte B vao IP.\n");
 
    // 4. Ghi START qua AXI4-Lite cua wrapper de kich hoat controller tinh toan
    ip_regs[CTRL_REG] = 0x1;
    printf("[INFO] Da ghi CTRL_REG = 1 (start), cho IP tinh toan GEMM...\n");
 
    // 5. Cho S2MM nhan du 256 byte (64 phan tu C) - chi xay ra sau khi IP
    //    tinh xong va tu dong phat 64 beat qua m_axis
    while (!(dma[S2MM_SR] & 0x1002));
    printf("[INFO] S2MM hoan tat - da nhan du 64 phan tu C tu IP.\n");
 
    // Tat start de san sang cho lan chay ke tiep (controller can !start de ve IDLE)
    ip_regs[CTRL_REG] = 0x0;
}
 
// =========================================================================
// 4. MAIN
// =========================================================================
int main() {
    printf("\n=================================================\n");
    printf("[BAT DAU TEST] GEMM 8x8 ACCELERATOR - LEC13\n");
    printf("=================================================\n");
    fflush(stdout);
 
    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("[ERROR] Hay chay bang quyen sudo!"); return -1; }
 
    volatile uint32_t *dma = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, DMA_BASE_ADDR);
    if (dma == MAP_FAILED) { perror("[ERROR] mmap DMA failed!"); close(fd); return -1; }
    volatile uint32_t *ip_regs = dma + (0x10000 / 4); // IP_BASE_ADDR - DMA_BASE_ADDR = 0x10000
 
    uint8_t  *tx_cma = NULL;
    int32_t  *rx_cma = NULL;
 
    // Can le 4096 byte de virt_to_phys luon lay dung dia chi vat ly dau trang
    if (posix_memalign((void**)&tx_cma, PAGE_SIZE_4K, PAGE_SIZE_4K) ||
        posix_memalign((void**)&rx_cma, PAGE_SIZE_4K, PAGE_SIZE_4K)) {
        fprintf(stderr, "[ERROR] Cap phat CMA that bai!\n");
        close(fd);
        return -1;
    }
 
    // Nap Matrix A vao tx_cma[0..127], Matrix B vao tx_cma[128..255]
    // (dung thu tu A truoc B sau, khop voi logic demux cnt_in<128->A, >=128->B
    //  trong gemm_axi_wrapper.v)
    if (load_bin_file("matrix_a.bin", tx_cma, A_SIZE) != 0) return -1;
    if (load_bin_file("matrix_b.bin", tx_cma + A_SIZE, B_SIZE) != 0) return -1;
 
    int32_t *golden_ref = (int32_t *)malloc(RX_SIZE);
    if (golden_ref == NULL) { fprintf(stderr, "[ERROR] malloc golden that bai!\n"); return -1; }
    if (load_bin_file("matrix_c_golden.bin", golden_ref, RX_SIZE) != 0) return -1;
 
    memset(rx_cma, 0, RX_SIZE);
 
    uint64_t tx_phys = virt_to_phys(tx_cma);
    uint64_t rx_phys = virt_to_phys(rx_cma);
    if (tx_phys == 0 || rx_phys == 0) {
        fprintf(stderr, "[ERROR] Khong lay duoc dia chi vat ly (virt_to_phys)!\n");
        return -1;
    }
    printf("[INFO] tx_phys = 0x%016lX | rx_phys = 0x%016lX\n", tx_phys, rx_phys);
 
    // Reset ca 2 kenh DMA truoc khi chay
    dma[MM2S_CR] |= 0x4; dma[S2MM_CR] |= 0x4;
    while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));
 
    // Flush cache: dam bao du lieu tx da ghi xuong RAM that (khong con trong L1/L2),
    // va rx duoc invalidate truoc khi DMA ghi vao (tranh CPU doc phai du lieu cu)
    cache_flush(tx_cma, TX_SIZE);
    cache_flush(rx_cma, RX_SIZE);
 
    dma_exec_gemm(dma, ip_regs, tx_phys, rx_phys);
 
    // Flush lai sau khi DMA ghi xong de CPU doc duoc du lieu MOI tu RAM (khong phai cache cu)
    cache_flush(rx_cma, RX_SIZE);
 
    // =====================================================================
    // 5. SO SANH KET QUA VOI GOLDEN (giong format testbench RTL da dung)
    // =====================================================================
    printf("\n[SO SANH KET QUA C(8x8) VOI GOLDEN]\n");
    int pass_count = 0;
    for (int r = 0; r < M; r++) {
        for (int c = 0; c < N; c++) {
            int idx = r * N + c;
            int32_t hw_val  = rx_cma[idx];
            int32_t exp_val = golden_ref[idx];
            if (hw_val == exp_val) {
                pass_count++;
            } else {
                printf("  SAI  : C[%d][%d] = %d  (mong doi %d)\n", r, c, hw_val, exp_val);
            }
        }
    }
 
    printf("\n========================================\n");
    if (pass_count == NUM_C_ELEM)
        printf("KET QUA: %d/%d PASS - PHAN CUNG CHAY DUNG 100%%\n", pass_count, NUM_C_ELEM);
    else
        printf("KET QUA: %d/%d PASS - CO %d PHAN TU SAI\n", pass_count, NUM_C_ELEM, NUM_C_ELEM - pass_count);
    printf("========================================\n");
 
    munmap((void *)dma, MAP_SIZE);
    free(tx_cma);
    free(rx_cma);
    free(golden_ref);
    close(fd);
    return 0;
}