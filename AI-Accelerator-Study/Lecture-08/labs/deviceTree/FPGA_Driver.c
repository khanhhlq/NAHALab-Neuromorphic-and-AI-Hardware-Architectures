#include <dirent.h>
#include <fcntl.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>

typedef uint32_t U32;

#define REG_BASE_PHYS 0x40000000ul
#define REG_MMAP_SIZE 0x00010000ul

static struct {
    volatile U32 *pio_32_mmap;
} MY_IP_info;

static int is_target_dev(const char *device)
{
    char path[512];
    char name[64];
    snprintf(path, sizeof path, "/sys/class/uio/%s/name", device);
    FILE *file = fopen(path, "r");
    if (file == NULL)
        return 0;

    int matches = fgets(name, sizeof name, file) != NULL &&
                  strcmp(name, "MY_IP\n") == 0;
    fclose(file);
    return matches;
}

static unsigned long read_map_value(const char *device, const char *attribute)
{
    char path[512];
    unsigned long value = 0;
    snprintf(path, sizeof path, "/sys/class/uio/%s/maps/map0/%s",
             device, attribute);
    FILE *file = fopen(path, "r");
    if (file == NULL)
        return 0;

    if (fscanf(file, "%lx", &value) != 1)
        value = 0;
    fclose(file);
    return value;
}

static int fpga_open(void)
{
    if (MY_IP_info.pio_32_mmap != NULL)
        return 1;

    DIR *uio = opendir("/sys/class/uio");
    if (uio == NULL) {
        perror("/sys/class/uio");
        return 0;
    }

    int opened = 0;
    struct dirent *entry;
    while ((entry = readdir(uio)) != NULL) {
        const char *device = entry->d_name;
        if (strncmp(device, "uio", 3) != 0 || !is_target_dev(device) ||
            read_map_value(device, "addr") != REG_BASE_PHYS ||
            read_map_value(device, "size") != REG_MMAP_SIZE)
            continue;

        char path[512];
        snprintf(path, sizeof path, "/dev/%s", device);
        int fd = open(path, O_RDWR | O_SYNC);
        if (fd < 0) {
            perror(path);
            break;
        }

        void *mapped = mmap(NULL, REG_MMAP_SIZE, PROT_READ | PROT_WRITE,
                            MAP_SHARED, fd, 0);
        if (mapped == MAP_FAILED)
            perror("mmap MY_IP");
        close(fd);
        if (mapped == MAP_FAILED)
            break;

        MY_IP_info.pio_32_mmap = mapped;
        opened = 1;
        break;
    }
    closedir(uio);
    return opened;
}

static void fpga_close(void)
{
    if (MY_IP_info.pio_32_mmap != NULL) {
        munmap((void *)MY_IP_info.pio_32_mmap, REG_MMAP_SIZE);
        MY_IP_info.pio_32_mmap = NULL;
    }
}