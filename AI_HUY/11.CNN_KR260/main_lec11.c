#define _GNU_SOURCE
#define _FILE_OFFSET_BITS 64

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <inttypes.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/ioctl.h>
#include <unistd.h>
#include <string.h>
#include <errno.h>
#include <linux/dma-heap.h>
#include <linux/dma-buf.h>

#define DMA_BASE_ADDR   0xA0000000ULL
#define IP_BASE_ADDR    0xA0010000ULL
#define MAP_SIZE        0x10000

#define NUM_TILES         4
#define TX_WORDS_PER_TILE 324   // 18x18
#define RX_WORDS_PER_TILE 256   // 16x16

#define TX_BYTES_PER_TILE (TX_WORDS_PER_TILE * sizeof(uint32_t)) 
#define RX_BYTES_PER_TILE (RX_WORDS_PER_TILE * sizeof(int32_t))  

// Offsets AXI DMA
#define MM2S_CR       (0x00/4)
#define MM2S_SR       (0x04/4)
#define MM2S_SA       (0x18/4)
#define MM2S_SA_MSB   (0x1C/4)
#define MM2S_LEN      (0x28/4)

#define S2MM_CR       (0x30/4)
#define S2MM_SR       (0x34/4)
#define S2MM_DA       (0x48/4)
#define S2MM_DA_MSB   (0x4C/4)
#define S2MM_LEN      (0x58/4)

// Offsets IP Conv2D
#define IP_CTRL_REG   (0x00/4)
#define IP_W0_REG     (0x10/4)
#define IP_BIAS_REG   (0x2C/4)

typedef struct {
    void *vaddr;
    uint64_t paddr;
    int buf_fd;
    size_t size;
} dma_buffer_t;

uint64_t get_physical_address(void *vaddr) {
    int page_fd = open("/proc/self/pagemap", O_RDONLY);
    if (page_fd < 0) return 0;
    uint64_t entry = 0;
    off_t offset = ((uintptr_t)vaddr / getpagesize()) * sizeof(uint64_t);
    if (pread(page_fd, &entry, sizeof(entry), offset) != sizeof(entry)) {
        close(page_fd);
        return 0;
    }
    close(page_fd);
    if (!(entry & (1ULL << 63))) return 0;
    return ((entry & ((1ULL << 55) - 1)) * getpagesize()) + ((uintptr_t)vaddr % getpagesize());
}

int alloc_dma_buffer(size_t size, dma_buffer_t *buf) {
    int heap_fd = open("/dev/dma_heap/reserved", O_RDWR);
    if (heap_fd < 0) heap_fd = open("/dev/dma_heap/system", O_RDWR);
    if (heap_fd < 0) return -1;

    struct dma_heap_allocation_data alloc = { .len = size, .fd_flags = O_RDWR | O_CLOEXEC };
    if (ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC, &alloc) < 0) { close(heap_fd); return -1; }
    close(heap_fd);

    void *ptr = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, alloc.fd, 0);
    if (ptr == MAP_FAILED) { close(alloc.fd); return -1; }

    // Ghi đè bộ nhớ để ép Linux commit physical page trước khi đọc pagemap
    memset(ptr, 0, size);

    buf->vaddr = ptr;
    buf->buf_fd = alloc.fd;
    buf->size = size;
    buf->paddr = get_physical_address(ptr);
    return 0;
}

void dma_sync_cache(dma_buffer_t *buf, uint64_t flags) {
    struct dma_buf_sync sync = { .flags = flags };
    ioctl(buf->buf_fd, DMA_BUF_IOCTL_SYNC, &sync);
}

int load_bin_file(const char *filename, void *buffer, size_t size) {
    FILE *f = fopen(filename, "rb");
    if (!f) return -1;
    size_t read_bytes = fread(buffer, 1, size, f);
    fclose(f);
    return (read_bytes == size) ? 0 : -1;
}

void print_dma_status(const char *name, uint32_t sr) {
    printf("  - Status [%s]: 0x%08X (Halted:%d, Idle:%d, Err_Int:%d, Err_Slave:%d, Err_Dec:%d)\n",
           name, sr,
           (sr & 0x01) ? 1 : 0,
           (sr & 0x02) ? 1 : 0,
           (sr & 0x10) ? 1 : 0,
           (sr & 0x20) ? 1 : 0,
           (sr & 0x40) ? 1 : 0);
}

int main() {
    printf("\n==================================================================\n");
    printf("   CONV2D ACCELERATOR DIAGNOSTIC TEST — KRIA KR260 HARDWARE\n");
    printf("==================================================================\n");

    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0) { perror("[LỖI] Cần quyền sudo"); return -1; }

    volatile uint32_t *dma = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, DMA_BASE_ADDR);
    volatile uint32_t *ip  = (volatile uint32_t *)mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE, MAP_SHARED, fd, IP_BASE_ADDR);

    if (dma == MAP_FAILED || ip == MAP_FAILED) {
        perror("[LỖI] mmap thất bại");
        return -1;
    }

    dma_buffer_t tx_buf, rx_buf;
    if (alloc_dma_buffer(TX_BYTES_PER_TILE, &tx_buf) < 0 || alloc_dma_buffer(RX_BYTES_PER_TILE, &rx_buf) < 0) {
        fprintf(stderr, "[LỖI] Cấp phát bộ nhớ DMA thất bại!\n");
        return -1;
    }

    printf("[INFO] TX Phys Addr: 0x%" PRIx64 "\n", tx_buf.paddr);
    printf("[INFO] RX Phys Addr: 0x%" PRIx64 "\n", rx_buf.paddr);

    if (tx_buf.paddr == 0 || rx_buf.paddr == 0) {
        fprintf(stderr, "[LỖI CRITICAL] Không lấy được Địa chỉ Vật lý! DMA sẽ bị kẹt.\n");
        return -1;
    }

    uint32_t all_inputs[NUM_TILES * TX_WORDS_PER_TILE];
    int32_t  all_goldens[NUM_TILES * RX_WORDS_PER_TILE];
    uint32_t weights_regs[7];
    int32_t  bias_val;

    if (load_bin_file("input_tile.bin", all_inputs, sizeof(all_inputs)) < 0 ||
        load_bin_file("output_tile.bin", all_goldens, sizeof(all_goldens)) < 0 ||
        load_bin_file("weights.bin", weights_regs, sizeof(weights_regs)) < 0 ||
        load_bin_file("bias.bin", &bias_val, sizeof(bias_val)) < 0) {
        fprintf(stderr, "[LỖI] Không thể đọc các file .bin!\n");
        return -1;
    }

    // 1. Reset DMA hoàn toàn
    dma[MM2S_CR] = 0x4;
    dma[S2MM_CR] = 0x4;
    usleep(2000);

    while ((dma[MM2S_CR] & 0x4) || (dma[S2MM_CR] & 0x4));

    // Clear Status Flags
    dma[MM2S_SR] = 0x7000;
    dma[S2MM_SR] = 0x7000;

    // Nạp Weights & Bias vào IP
    for (int i = 0; i < 7; i++) ip[IP_W0_REG + i] = weights_regs[i];
    ip[IP_BIAS_REG] = (uint32_t)bias_val;
    printf("[OK] Đã nạp Weights & Bias vào IP.\n\n");

    int total_errors = 0;

    for (int t = 0; t < NUM_TILES; t++) {
        memcpy(tx_buf.vaddr, &all_inputs[t * TX_WORDS_PER_TILE], TX_BYTES_PER_TILE);
        memset(rx_buf.vaddr, 0x55, RX_BYTES_PER_TILE); // Pattern nhận dạng dữ liệu rác

        dma_sync_cache(&tx_buf, DMA_BUF_SYNC_START | DMA_BUF_SYNC_WRITE);
        dma_sync_cache(&rx_buf, DMA_BUF_SYNC_START | DMA_BUF_SYNC_WRITE);

        // --- BƯỚC THỨ TỰ KÍCH HOẠT CHUẨN ---
        // A. Bật Run/Stop Bit
        dma[S2MM_CR] |= 0x1;
        dma[MM2S_CR] |= 0x1;

        // B. Cấu hình địa chỉ nguồn và đích
        dma[S2MM_DA]     = (uint32_t)(rx_buf.paddr & 0xFFFFFFFF);
        dma[S2MM_DA_MSB] = (uint32_t)(rx_buf.paddr >> 32);

        dma[MM2S_SA]     = (uint32_t)(tx_buf.paddr & 0xFFFFFFFF);
        dma[MM2S_SA_MSB] = (uint32_t)(tx_buf.paddr >> 32);

        // C. Kích hoạt DMA Nhận trước (S2MM)
        dma[S2MM_LEN] = RX_BYTES_PER_TILE;

        // D. Kích hoạt IP Conv2D
        ip[IP_CTRL_REG] = 0x01;

        // E. Kích hoạt DMA Gửi (MM2S) đẩy dữ liệu sang IP
        dma[MM2S_LEN] = TX_BYTES_PER_TILE;

        // Chờ DMA xử lý
        int timeout_ms = 1000;
        while (timeout_ms > 0) {
            if ((dma[MM2S_LEN] == 0) && (dma[S2MM_LEN] == 0)) break;
            usleep(100);
            timeout_ms--;
        }

        dma_sync_cache(&rx_buf, DMA_BUF_SYNC_END | DMA_BUF_SYNC_READ);

        uint32_t mm2s_rem = dma[MM2S_LEN];
        uint32_t s2mm_rem = dma[S2MM_LEN];

        printf("[CHẨN ĐOÁN Tile %d]\n", t);
        printf("  - MM2S Dư: %u bytes\n", mm2s_rem);
        print_dma_status("MM2S", dma[MM2S_SR]);
        printf("  - S2MM Dư: %u bytes\n", s2mm_rem);
        print_dma_status("S2MM", dma[S2MM_SR]);

        int tile_errors = 0;
        int32_t *hw_res = (int32_t *)rx_buf.vaddr;
        int32_t *golden_tile = &all_goldens[t * RX_WORDS_PER_TILE];

        for (int i = 0; i < RX_WORDS_PER_TILE; i++) {
            if (hw_res[i] != golden_tile[i]) {
                tile_errors++;
            }
        }

        if (tile_errors == 0 && timeout_ms > 0) {
            printf("  => Tile %d: [PASS EXCELLENT]\n\n", t);
        } else {
            printf("  => Tile %d: [FAIL] Lỗi %d/256 Pixels (Pixel 0: HW=%d | SW=%d)\n\n", 
                   t, tile_errors, hw_res[0], golden_tile[0]);
            total_errors += tile_errors;
        }
    }

    printf("==================================================================\n");
    printf("  TỔNG LỖI: %d\n", total_errors);
    printf("==================================================================\n\n");

    close(tx_buf.buf_fd);
    close(rx_buf.buf_fd);
    munmap((void *)ip, MAP_SIZE);
    munmap((void *)dma, MAP_SIZE);
    close(fd);
    return 0;
}