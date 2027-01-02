#define _FILE_OFFSET_BITS 64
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

// Đồng hồ Linux dùng để hiệu chuẩn và giới hạn thời gian reset.
static long long now_ns(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC_RAW, &t)) { perror("clock_gettime"); exit(1); }
    return t.tv_sec * 1000000000LL + t.tv_nsec;
}

// Cortex-A9 Global Timer dùng chung với Linux. Chỉ đọc, không reset timer.
#define GT_ADDR 0xF8F00200UL
static void *gt_page;
static size_t page_size;
static const volatile uint32_t *gt;
static double ns_per_tick;

static uint64_t ticks(void)
{
    uint32_t hi, lo;
    do {
        hi = gt[1];
        lo = gt[0];
    } while (hi != gt[1]);
    return ((uint64_t)hi << 32) | lo;
}

static void timer_open(void)
{
    int fd = open("/dev/mem", O_RDONLY | O_SYNC);
    if (fd < 0) { perror("open /dev/mem"); exit(1); }
    page_size = getpagesize();
    size_t offset = GT_ADDR % page_size;
    gt_page = mmap(NULL, page_size, PROT_READ, MAP_SHARED, fd, GT_ADDR - offset);
    if (gt_page == MAP_FAILED) { perror("mmap ARM Global Timer"); exit(1); }
    close(fd);
    gt = (const volatile uint32_t *)((char *)gt_page + offset);

    // Đo tần số thực một lần trước vòng lặp, độc lập với FCLK_CLK0.
    long long ref = now_ns();
    uint64_t start = ticks();
    usleep(100000);
    uint64_t count = ticks() - start;
    long long ns = now_ns() - ref;
    if (!(gt[2] & 1) || !count || ns < 50000000) {
        fprintf(stderr, "ARM Global Timer stopped or calibration interrupted\n");
        exit(1);
    }
    ns_per_tick = (double)ns / count;
    printf("ARM Global Timer: %.3f MHz\n", 1000.0 / ns_per_tick);
}

static void fpga_open(void)
{
    open_uio();
    timer_open();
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
    munmap(gt_page, page_size);
    munmap((void *)dma, MAP_SIZE);
}

// PG021, Simple DMA. Các offset tính bằng byte.
enum { TX_CTRL=0x00, TX_STATUS=0x04, TX_ADDR=0x18, TX_LEN=0x28,
       RX_CTRL=0x30, RX_STATUS=0x34, RX_ADDR=0x48, RX_LEN=0x58 };
enum { RUN=1, RESET=4, ERROR_MASK=0x70, DONE=0x1002 }; // IOC + Idle
#define TIMEOUT_NS 1000000000LL

static void dma_reset(void)
{
    REG(TX_CTRL) = RESET;
    long long start = now_ns();
    while (REG(TX_CTRL) & RESET) {
        if (now_ns() - start >= TIMEOUT_NS) {
            fprintf(stderr, "Reset timeout\n");
            exit(1);
        }
    }
}

// Chỉ kiểm tra thời gian sau mỗi 256 lần đọc trạng thái.
static inline int wait_done(unsigned status, uint64_t start)
{
    for (unsigned poll = 1; ; poll++) {
        uint32_t value = REG(status);
        if (value & ERROR_MASK) return 0;
        if ((value & DONE) == DONE) return 1;
        if (poll % 256 == 0 && (poll >= 100000000U ||
            (ticks() - start) * ns_per_tick >= TIMEOUT_NS)) return 0;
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

    // Đo từ lúc kích hoạt TX đến khi cả hai kênh hoàn tất.
    uint64_t start = ticks();
    __sync_synchronize();
    REG(TX_LEN) = N;

    if (!wait_done(TX_STATUS, start) || !wait_done(RX_STATUS, start)) {
        fprintf(stderr, "DMA error or timeout: MM2S=0x%x S2MM=0x%x\n",
                REG(TX_STATUS), REG(RX_STATUS));
    } else {
        __sync_synchronize();
        uint64_t delta = ticks() - start;
        uint32_t len = REG(RX_LEN);
        if (len == N) return (long long)(delta * ns_per_tick + 0.5);
        fprintf(stderr, "Unexpected RX length: %u\n", len);
    }
    dma_reset();
    return -1;
}