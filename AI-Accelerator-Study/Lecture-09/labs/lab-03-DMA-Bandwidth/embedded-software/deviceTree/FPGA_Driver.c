#include <fcntl.h>
#include <glob.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/file.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define N 1024
#define BUFFER "/sys/class/u-dma-buf/udmabuf0"
#define MAP_SIZE 0x10000
#define REG(offset) dma[(offset) / 4]

static volatile uint32_t *dma;
static volatile int8_t *tx, *rx;
static unsigned long base;
static int buf_fd;

static unsigned long read_value(const char *dir, const char *file)
{
    char path[512], value[64];
    snprintf(path, sizeof path, "%s/%s", dir, file);
    FILE *f = fopen(path, "r");
    if (!f || !fgets(value, sizeof value, f)) { perror(path); exit(1); }
    fclose(f);
    return strtoul(value, NULL, 0);
}

static void *map_device(int fd, size_t size)
{
    void *p = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
    if (p == MAP_FAILED) { perror("mmap"); exit(1); }
    return p;
}

// Tìm AXI DMA theo tên và địa chỉ, vì số thứ tự UIO có thể thay đổi.
static void open_uio(void)
{
    glob_t list = {0};
    glob("/sys/class/uio/uio*/name", 0, NULL, &list);
    for (size_t i = 0; i < list.gl_pathc; i++) {
        char *dir = list.gl_pathv[i], name[64], path[64];
        FILE *f = fopen(dir, "r");
        if (!f) continue;
        int found = fscanf(f, "%63s", name) == 1 && !strcmp(name, "AXI_DMA");
        fclose(f);
        if (!found) continue;

        *strrchr(dir, '/') = '\0';
        if (read_value(dir, "maps/map0/addr") != 0x40400000 ||
            read_value(dir, "maps/map0/size") != MAP_SIZE) continue;

        snprintf(path, sizeof path, "/dev%s", strrchr(dir, '/'));
        int fd = open(path, O_RDWR | O_SYNC);
        if (fd < 0) { perror(path); exit(1); }
        dma = map_device(fd, MAP_SIZE);
        close(fd);
        break;
    }
    globfree(&list);
    if (!dma) { fprintf(stderr, "AXI_DMA UIO not found\n"); exit(1); }
}

static void fpga_open(void)
{
    open_uio();
    base = read_value(BUFFER, "phys_addr");
    if (!base || base % 8 || base > 0x40000000UL - 2*N ||
        read_value(BUFFER, "size") < 2*N || read_value(BUFFER, "sync_mode") != 1) {
        fprintf(stderr, "Invalid udmabuf0 address, size or sync_mode\n");
        exit(1);
    }
    buf_fd = open("/dev/udmabuf0", O_RDWR | O_SYNC);
    if (buf_fd < 0 || flock(buf_fd, LOCK_EX | LOCK_NB)) {
        perror("udmabuf0");
        exit(1);
    }
    tx = map_device(buf_fd, 2*N);
    rx = tx + N;
    printf("TX=0x%08lx RX=0x%08lx\n", base, base + N);
}

static void fpga_close(void)
{
    munmap((void *)tx, 2*N);
    close(buf_fd);
    munmap((void *)dma, MAP_SIZE);
}

static long long now_ns(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t) != 0) {
        perror("clock_gettime");
        exit(1);
    }
    return 1000000000LL * t.tv_sec + t.tv_nsec;
}

// PG021, Simple DMA. Các offset tính bằng byte.
enum { TX_CTRL=0x00, TX_STATUS=0x04, TX_ADDR=0x18, TX_LEN=0x28,
       RX_CTRL=0x30, RX_STATUS=0x34, RX_ADDR=0x48, RX_LEN=0x58 };
enum { RUN=1, RESET=4, ERROR_MASK=0x70, DONE=0x1002 }; // IOC + Idle
#define TIMEOUT_NS 1000000000LL

static void dma_reset(void)
{
    REG(TX_CTRL) = RESET;
    long long deadline = now_ns() + TIMEOUT_NS;
    while (REG(TX_CTRL) & RESET) {
        if (now_ns() >= deadline) {
            fprintf(stderr, "Reset timeout\n");
            exit(1);
        }
    }
}

// Trả về thời gian truyền (ns), hoặc -1 nếu DMA gặp lỗi.
static long long dma_transfer(void)
{
    dma_reset();
    __sync_synchronize();

    // Chuẩn bị kênh nhận S2MM trước kênh phát MM2S.
    REG(RX_CTRL) = RUN;
    REG(RX_ADDR) = base + N;
    REG(RX_LEN)  = N;
    REG(TX_CTRL) = RUN;
    REG(TX_ADDR) = base;
    __sync_synchronize();

    long long start = now_ns();
    REG(TX_LEN) = N;

    for (unsigned poll = 1; ; poll++) {
        uint32_t tx_status = REG(TX_STATUS);
        uint32_t rx_status = REG(RX_STATUS);
        if ((tx_status | rx_status) & ERROR_MASK) {
            fprintf(stderr, "DMA error: MM2S=0x%x S2MM=0x%x\n", tx_status, rx_status);
            break;
        }
        if ((tx_status & DONE) == DONE && (rx_status & DONE) == DONE) {
            long long elapsed = now_ns() - start;
            __sync_synchronize();
            if (REG(RX_LEN) == N) return elapsed;
            fprintf(stderr, "Unexpected RX length: %u\n", REG(RX_LEN));
            break;
        }
        // Hạn chế gọi đồng hồ trong lúc chờ DMA.
        if (poll % 256 == 0 && now_ns() - start >= TIMEOUT_NS) {
            fprintf(stderr, "DMA timeout\n");
            break;
        }
    }
    dma_reset();
    return -1;
}
