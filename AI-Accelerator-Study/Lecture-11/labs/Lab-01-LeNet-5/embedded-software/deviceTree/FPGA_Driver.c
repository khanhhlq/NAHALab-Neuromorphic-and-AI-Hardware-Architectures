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

enum { CONV1_FIRST, CONV1_LAST, CONV2 };
typedef struct { unsigned pixels, weights, side, lanes; } Conv;
static const Conv config[] = {
    [CONV1_FIRST] = {784,  100, 28, 4},
    [CONV1_LAST]  = {784,  100, 28, 2},
    [CONV2]       = {1176, 600, 10, 4}
};
enum {
    HEADER = 8,
    RX_OFFSET = HEADER + 6*14*14 + 150*4,  // Gói TX lớn nhất (Conv2)
    BUFFER_BYTES = RX_OFFSET + 28*28*4*4   // RX lớn nhất (Conv1, 4 kênh)
};
#define BUFFER "/sys/class/u-dma-buf/udmabuf0"
#define MAP_SIZE 0x10000
#define REG(offset) dma[(offset) / 4]

static volatile uint32_t *dma;
static uint8_t *tx;
static volatile int32_t *rx;
static unsigned long base;
static int buf_fd;

static void fail(const char *message)
{
    fprintf(stderr, "%s\n", message);
    exit(1);
}

static unsigned long read_value(const char *dir, const char *file)
{
    char path[512], value[64];
    snprintf(path, sizeof path, "%s/%s", dir, file);
    FILE *f = fopen(path, "r");
    if (!f || !fgets(value, sizeof value, f)) { perror(path); exit(1); }
    fclose(f);
    return strtoul(value, NULL, 0);
}

static int open_device(const char *path)
{
    int fd = open(path, O_RDWR | O_SYNC);
    if (fd < 0) { perror(path); exit(1); }
    return fd;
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
        int fd = open_device(path);
        dma = map_device(fd, MAP_SIZE);
        close(fd);
        break;
    }
    globfree(&list);
    if (!dma) fail("AXI_DMA UIO not found");
}

static void fpga_open(void)
{
    open_uio();
    base = read_value(BUFFER, "phys_addr");
    if (!base || base % 8 || base > 0x40000000UL - BUFFER_BYTES ||
        read_value(BUFFER, "size") < BUFFER_BYTES || read_value(BUFFER, "sync_mode") != 1)
        fail("Invalid udmabuf0 address, size or sync_mode");
    buf_fd = open_device("/dev/udmabuf0");
    if (flock(buf_fd, LOCK_EX | LOCK_NB)) fail("Cannot lock udmabuf0");
    tx = map_device(buf_fd, BUFFER_BYTES);
    rx = (volatile int32_t *)(tx + RX_OFFSET);
}

static void fpga_close(void)
{
    munmap(tx, BUFFER_BYTES);
    close(buf_fd);
    munmap((void *)dma, MAP_SIZE);
}

static long long now_ms(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) fail("Clock error");
    return 1000LL * t.tv_sec + t.tv_nsec / 1000000;
}

// PG021, Simple DMA. Các offset tính bằng byte.
enum { TX_CTRL=0x00, TX_STATUS=0x04, TX_ADDR=0x18, TX_LEN=0x28,
       RX_CTRL=0x30, RX_STATUS=0x34, RX_ADDR=0x48, RX_LEN=0x58 };
enum { RUN=1, RESET=4, ERROR_MASK=0x70, DONE=0x1002 }; // DONE = IOC + Idle

static void dma_reset(void)
{
    REG(TX_CTRL) = RESET;  // Reset cả hai kênh.
    long long end = now_ms() + 1000;
    while (REG(TX_CTRL) & RESET)
        if (now_ms() >= end) fail("DMA reset timeout");
}

static int dma_transfer(unsigned mode, const uint8_t *image, const int8_t *weights)
{
    if (mode > CONV2 || !image || !weights) return 1;
    const Conv *cfg = &config[mode];
    unsigned size = HEADER + cfg->pixels + cfg->weights;
    unsigned tx_bytes = (size + 7u) & ~7u;
    unsigned rx_bytes = cfg->side * cfg->side * cfg->lanes * sizeof(*rx);

    memset(tx, 0, HEADER);
    tx[0] = mode;
    memcpy(tx + HEADER, image, cfg->pixels);
    memcpy(tx + HEADER + cfg->pixels, weights, cfg->weights);
    memset(tx + size, 0, tx_bytes - size);

    dma_reset();
    __sync_synchronize();
    // Chuẩn bị kênh nhận trước khi phát.
    REG(RX_CTRL) = RUN;
    REG(RX_ADDR) = base + RX_OFFSET;
    REG(RX_LEN)  = rx_bytes;
    REG(TX_CTRL) = RUN;
    REG(TX_ADDR) = base;
    REG(TX_LEN)  = tx_bytes;

    long long end = now_ms() + 1000;
    uint32_t send, recv;
    do {
        send = REG(TX_STATUS);
        recv = REG(RX_STATUS);
        if ((send | recv) & ERROR_MASK) break;
        if ((send & DONE) == DONE && (recv & DONE) == DONE) {
            __sync_synchronize();
            if (REG(RX_LEN) == rx_bytes) return 0;
            fprintf(stderr, "Unexpected RX length: %u\n", REG(RX_LEN));
            break;
        }
    } while (now_ms() < end);

    fprintf(stderr, "DMA failed: MM2S=0x%08x S2MM=0x%08x\n", send, recv);
    dma_reset();
    return 1;
}
