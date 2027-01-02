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

#define IFMAP_SIZE  (16 * 16)
#define WEIGHT_SIZE (8 * 3 * 3)
#define TX_BYTES     (IFMAP_SIZE + WEIGHT_SIZE)
#define OUTPUT_COUNT (14 * 14 * 8)
#define RX_BYTES     (OUTPUT_COUNT * sizeof(int32_t))
#define BUFFER_BYTES (TX_BYTES + RX_BYTES)
#define BUFFER "/sys/class/u-dma-buf/udmabuf0"
#define MAP_SIZE 0x10000
#define REG(offset) dma[(offset) / 4]

static volatile uint32_t *dma;
static volatile int8_t *tx;
static volatile int32_t *rx;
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
    if (!base || base % 8 || base > 0x40000000UL - BUFFER_BYTES ||
        read_value(BUFFER, "size") < BUFFER_BYTES || read_value(BUFFER, "sync_mode") != 1) {
        fprintf(stderr, "Invalid udmabuf0 address, size or sync_mode\n");
        exit(1);
    }
    buf_fd = open("/dev/udmabuf0", O_RDWR | O_SYNC);
    if (buf_fd < 0 || flock(buf_fd, LOCK_EX | LOCK_NB)) {
        perror("udmabuf0");
        exit(1);
    }
    tx = map_device(buf_fd, BUFFER_BYTES);
    rx = (volatile int32_t *)(tx + TX_BYTES);
    printf("TX=0x%08lx RX=0x%08lx\n", base, base + TX_BYTES);
}

static void fpga_close(void)
{
    munmap((void *)tx, BUFFER_BYTES);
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
enum { RUN=1, RESET=4, ERROR_MASK=0x70, DONE=0x1002 }; // DONE = IOC + Idle

static void dma_reset(void)
{
    REG(TX_CTRL) = RESET;  // Reset cả hai kênh.
    long long end = now_ns() + 1000000000LL;
    while (REG(TX_CTRL) & RESET)
        if (now_ns() >= end) { fprintf(stderr, "Reset timeout\n"); exit(1); }
}

static int dma_transfer(long long *elapsed_ns)
{
    dma_reset();
    __sync_synchronize();

    long long start = now_ns();
    // S2MM: chuẩn bị nhận vào DDR trước.
    REG(RX_CTRL) = RUN;
    REG(RX_ADDR) = base + TX_BYTES;
    REG(RX_LEN)  = RX_BYTES;

    // MM2S: phát dữ liệu từ DDR sang BRAM.
    REG(TX_CTRL) = RUN;
    REG(TX_ADDR) = base;
    REG(TX_LEN)  = TX_BYTES;

    // Chờ cả hai kênh hoàn tất, tối đa một giây.
    long long end = start + 1000000000LL;
    uint32_t send, recv;
    do {
        send = REG(TX_STATUS);
        recv = REG(RX_STATUS);
        if ((send | recv) & ERROR_MASK) break;
        if ((send & DONE) == DONE && (recv & DONE) == DONE) {
            __sync_synchronize();
            long long stop = now_ns();
            if (REG(RX_LEN) == RX_BYTES) {
                *elapsed_ns = stop - start;
                return 0;
            }
            fprintf(stderr, "Unexpected RX length: %u\n", REG(RX_LEN));
            break;
        }
    } while (now_ns() < end);

    fprintf(stderr, "DMA failed: MM2S=0x%08x S2MM=0x%08x\n", send, recv);
    dma_reset();
    return 1;
}
