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

int main(void)
{
    // Giữ thứ tự trong tệp: 256 byte IFMap, sau đó 72 byte trọng số.
    int8_t data[N];
    if (!read_int8("input.txt", data, IFMAP_SIZE) ||
        !read_int8("weight.txt", data + IFMAP_SIZE, WEIGHT_SIZE))
        return 1;

    fpga_open();
    for (int i = 0; i < N; i++) {
        tx[i] = data[i];
        rx[i] = ~data[i];  // Giá trị ban đầu luôn khác dữ liệu gửi.
    }

    if (dma_transfer() != 0) {
        fpga_close();
        return 1;
    }

    int errors = 0;
    for (int i = 0; i < N; i++) {
        int received = rx[i];
        if (received != data[i]) {
            if (errors == 0)
                printf("First mismatch: index=%d TX=%d RX=%d\n", i, data[i], received);
            errors++;
        }
    }

    printf("Matched: %d/%d | Mismatches: %d\n", N - errors, N, errors);
    printf("Round-trip: %s\n", errors ? "FAIL" : "PASS");
    fpga_close();
    return errors != 0;
}
