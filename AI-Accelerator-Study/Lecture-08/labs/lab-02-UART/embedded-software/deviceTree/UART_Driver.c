#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>

#define SLCR_BASE   0xF8000000ULL
#define UART0_BASE  0xE0000000ULL
#define MAP_SIZE    4096

// Clock registers
#define APER_CLK    (0x12C / 4)
#define UART_CLK    (0x154 / 4)

// UART registers
#define CR          (0x00 / 4)
#define MR          (0x04 / 4)
#define IDR         (0x0C / 4)
#define BAUDGEN     (0x18 / 4)
#define STATUS      (0x2C / 4)
#define FIFO        (0x30 / 4)
#define BAUDDIV     (0x34 / 4)

static volatile uint32_t *slcr, *uart;
static uint32_t old_aper, old_clk;

// Initialize UART0
static int uart_open(void)
{
    if (access("/sys/bus/platform/devices/e0000000.serial/driver",
               F_OK) == 0)
        return -1;

    int fd = open("/dev/mem", O_RDWR | O_SYNC);
    if (fd < 0)
        return -1;

    slcr = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE,
                MAP_SHARED, fd, SLCR_BASE);

    uart = mmap(NULL, MAP_SIZE, PROT_READ | PROT_WRITE,
                MAP_SHARED, fd, UART0_BASE);

    close(fd);

    if (slcr == MAP_FAILED || uart == MAP_FAILED) {
        if (slcr != MAP_FAILED)
            munmap((void *)slcr, MAP_SIZE);
        if (uart != MAP_FAILED)
            munmap((void *)uart, MAP_SIZE);
        return -1;
    }

    // Enable UART0 clocks
    old_aper = slcr[APER_CLK];
    old_clk  = slcr[UART_CLK];

    slcr[APER_CLK] |= (1U << 20);
    slcr[UART_CLK] |= 1U;

    // Configure UART0: 115200 baud, 8N1
    uart[CR]      = 0x28;
    uart[IDR]     = 0x1FFF;
    uart[MR]      = 0x20;
    uart[BAUDGEN] = 62;
    uart[BAUDDIV] = 6;
    uart[CR]      = 0x03;

    usleep(1000);

    uart[CR] = 0x14;

    return 0;
}

// Send one byte
static int uart_send(uint8_t data)
{
    for (int i = 0; i < 1000; i++) {
        if (!(uart[STATUS] & 0x10)) {
            uart[FIFO] = data;
            return 0;
        }
        usleep(10);
    }

    return -1;
}

// Receive one byte
static int uart_receive(void)
{
    for (int i = 0; i < 1000; i++) {
        if (!(uart[STATUS] & 0x02))
            return uart[FIFO] & 0xFF;

        usleep(10);
    }

    return -1;
}

// Restore clocks and release memory
static void uart_close(void)
{
    uart[CR] = 0x28;

    slcr[UART_CLK] = (slcr[UART_CLK] & ~1U)
                   | (old_clk & 1U);

    slcr[APER_CLK] = (slcr[APER_CLK] & ~(1U << 20))
                   | (old_aper & (1U << 20));

    munmap((void *)uart, MAP_SIZE);
    munmap((void *)slcr, MAP_SIZE);
}