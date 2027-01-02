#include "../deviceTree/FPGA_Driver.c"

static int read_int8(const char *path, int8_t *data, int count)
{
    FILE *file = fopen(path, "r");
    if (!file) {
        perror(path);
        return 0;
    }

    for (int i = 0; i < count; i++) {
        int value;
        if (fscanf(file, "%d", &value) != 1 || value < -128 || value > 127) {
            fprintf(stderr, "%s: invalid or missing INT8 at index %d\n", path, i);
            fclose(file);
            return 0;
        }
        data[i] = (int8_t)value;
    }

    char extra;
    int ok = fscanf(file, " %c", &extra) == EOF && !ferror(file);
    fclose(file);
    if (!ok) fprintf(stderr, "%s: expected %d values\n", path, count);
    return ok;
}

static int save_output(void)
{
    FILE *file = fopen("output.txt", "w");
    if (!file) return 1;

    // Mỗi dòng là một vị trí trên OFMap, gồm 8 kênh liên tiếp.
    for (int i = 0; i < OUTPUT_COUNT; i++) {
        if (fprintf(file, "%d%c", (int)rx[i], i % 8 == 7 ? '\n' : ' ') < 0) {
            fclose(file);
            return 1;
        }
    }
    return fclose(file) != 0;
}

int main(void)
{
    int8_t data[TX_BYTES];
    if (!read_int8("input.txt", data, IFMAP_SIZE) ||
        !read_int8("weight.txt", data + IFMAP_SIZE, WEIGHT_SIZE))
        return 1;

    fpga_open();
    for (int i = 0; i < TX_BYTES; i++)
        tx[i] = data[i];

    int status = dma_transfer();
    if (status == 0) {
        status = save_output();
        if (status) perror("output.txt");
        else printf("Saved %d INT32 values to output.txt\n", OUTPUT_COUNT);
    }

    fpga_close();
    return status;
}
