/* LED_Control.c - Lab 01: ZC706 LED Control
 * Điều khiển 4 LED qua thanh ghi AXI4-Lite bằng Linux UIO.
 */
#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <signal.h>
#include <time.h>

#include "../deviceTree/FPGA_Driver.c"

#define LED_OFF 0x00u
#define LED_ON  0x0Fu
#define BLINK_MS 500L

/* slv_reg0: first 32-bit register in the UIO mapping. */
static void led_write(U32 value)
{
    MY_IP_info.pio_32_mmap[0] = value;
}

static volatile sig_atomic_t running = 1;

static void stop_blink(int signal_number)
{
    (void)signal_number;
    running = 0;
}

static int led_blink(void)
{
    U32 value = LED_ON;
    int result = EXIT_SUCCESS;
    struct sigaction action = {0};
    action.sa_handler = stop_blink;
    sigemptyset(&action.sa_mask);

    if (sigaction(SIGINT, &action, NULL) == -1 ||
        sigaction(SIGTERM, &action, NULL) == -1) {
        perror("sigaction");
        return EXIT_FAILURE;
    }

    printf("LED blink: %ld ms ON / %ld ms OFF. Press Ctrl+C to stop.\n",
           BLINK_MS, BLINK_MS);
    fflush(stdout);

    const struct timespec delay = {.tv_nsec = BLINK_MS * 1000000L};

    while (running) {
        led_write(value);

        if (nanosleep(&delay, NULL) == -1 && errno != EINTR) {
            perror("nanosleep");
            result = EXIT_FAILURE;
            break;
        }

        value = (value == LED_ON) ? LED_OFF : LED_ON;
    }

    led_write(LED_OFF);  // Tắt LED khi thoát chế độ blink.
    puts("LED blink stopped. All LEDs OFF.");
    return result;
}

int main(int argc, char *argv[])
{
    int blink = 0;
    U32 value = LED_OFF;

    if (argc == 2 && strcmp(argv[1], "-b") == 0) {
        blink = 1;
    } else if (argc == 3 && strcmp(argv[1], "-n") == 0) {
        char *end;
        errno = 0;
        long number = strtol(argv[2], &end, 10);

        if (errno != 0 || end == argv[2] || *end != '\0' ||
            number < 0 || number > 15) {
            fprintf(stderr, "Error: LED value must be an integer from 0 to 15.\n");
            return EXIT_FAILURE;
        }
        value = (U32)number;
    } else {
        fprintf(stderr, "Usage: %s -n <0-15> | -b\n", argv[0]);
        return EXIT_FAILURE;
    }

    if (fpga_open() != 1) {
        fprintf(stderr, "Failed to open FPGA device.\n");
        return EXIT_FAILURE;
    }

    int result = EXIT_SUCCESS;
    if (blink) {
        result = led_blink();
    } else {
        led_write(value);
        printf("Sent value %u (0x%02X) to FPGA.\n",
               (unsigned int)value, (unsigned int)value);
    }

    fpga_close();  // Giải phóng vùng mmap, không thay đổi LED ở chế độ -n.
    return result;
}
