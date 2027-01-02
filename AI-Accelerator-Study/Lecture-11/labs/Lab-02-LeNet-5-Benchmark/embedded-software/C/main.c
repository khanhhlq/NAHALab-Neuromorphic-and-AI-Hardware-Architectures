#include "../deviceTree/FPGA_Driver.c"
#include <math.h>

// lenet.bin: mỗi lớp có scale đầu ra, scale từng kênh, bias và trọng số.
typedef struct {
    float scale, ws[120], bias[120];
    int8_t *w;
} Layer;

static Layer conv1, conv2, fc1, fc2, fc3;
static float input_scale, flat_scale, output_zp;

static void read_layer(FILE *f, Layer *layer, int channels, int bytes)
{
    static int8_t weights[2*100 + 4*600 + 120*400 + 84*120 + 10*84];
    static int offset;
    layer->w = weights + offset;
    offset += bytes;
    if (fread(&layer->scale, 4, 1, f) != 1 ||
        fread(layer->ws, 4, channels, f) != (size_t)channels ||
        fread(layer->bias, 4, channels, f) != (size_t)channels ||
        fread(layer->w, 1, bytes, f) != (size_t)bytes) {
        fprintf(stderr, "Invalid layer in lenet.bin\n");
        exit(1);
    }
}

static void load_model(void)
{
    FILE *f = fopen("lenet.bin", "rb");
    if (!f) { perror("lenet.bin"); exit(1); }
    char tag[4];
    if (fread(tag, 1, 4, f) != 4 || memcmp(tag, "LEN1", 4) ||
        fread(&input_scale, 4, 1, f) != 1 || fread(&flat_scale, 4, 1, f) != 1 ||
        fread(&output_zp, 4, 1, f) != 1) {
        fprintf(stderr, "Invalid lenet.bin\n");
        exit(1);
    }
    read_layer(f, &conv1, 6, 2*100);
    read_layer(f, &conv2, 16, 4*600);
    read_layer(f, &fc1, 120, 120*400);
    read_layer(f, &fc2, 84, 84*120);
    read_layer(f, &fc3, 10, 10*84);
    fclose(f);
}

static uint8_t quantize(float x)
{
    return x <= 0 ? 0 : x >= 255 ? 255 : (uint8_t)nearbyintf(x);
}

// Zero-point bằng 0 ở các lớp ẩn nên chặn dưới tại 0 cũng thực hiện ReLU.
static uint8_t activate(const Layer *l, int c, int32_t sum, float sx, int zp)
{
    float value = sum * (sx * l->ws[c]) + l->bias[c];
    return quantize(nearbyintf(value / l->scale) + zp);
}

enum { MACS = 28*28*6*25 + 10*10*16*150 + 400*120 + 120*84 + 84*10 };

static int64_t now_ns(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) { perror("clock_gettime"); exit(1); }
    return (int64_t)t.tv_sec * 1000000000 + t.tv_nsec;
}

// PL tính tích chập. PS xử lý từng nhóm trước khi DMA ghi đè rx.
static int conv_pool(const Layer *l, const uint8_t *x, float sx, uint8_t *y,
                     int64_t *dma_ns)
{
    int second = l == &conv2;
    int h = second ? 10 : 28;
    for (int g = 0; g < (second ? 4 : 2); g++) {
        unsigned mode = second ? CONV2 : g;
        int lanes = mode == CONV1_LAST ? 2 : 4;
        // Bao gồm đóng gói, reset DMA, truyền dữ liệu và chờ FPGA.
        int64_t start = now_ns();
        if (dma_transfer(mode, x, l->w + g*(second ? 600 : 100))) return 1;
        *dma_ns += now_ns() - start;
        for (int j = 0; j < lanes; j++) {
            int c = 4*g + j;
            for (int r = 0; r < h; r += 2)
                for (int col = 0; col < h; col += 2) {
                    int total = 0;
                    for (int k = 0; k < 4; k++) {
                        int pos = (r + k/2)*h + col + k%2;
                        total += activate(l, c, rx[pos*lanes+j], sx, 0);
                    }
                    *y++ = quantize(total * 0.25f); // Average Pooling, thứ tự CHW
                }
        }
    }
    return 0;
}

static void dense(const Layer *l, const uint8_t *x, int n, float sx,
                  uint8_t *y, int m, int zp)
{
    for (int i = 0; i < m; i++) {
        int32_t sum = 0;
        for (int j = 0; j < n; j++) sum += x[j] * l->w[i*n+j];
        y[i] = activate(l, i, sum, sx, zp);
    }
}

static void report(const char *name, int64_t ns, int64_t total)
{
    printf("%-25s %8.4f ms  %6.2f%%\n", name, ns / 1e6, 100.0 * ns / total);
}

static int benchmark(const uint8_t *image)
{
    uint8_t pool1[1176], flat[400], a[120], b[84], scores[10];
    int64_t dma1 = 0, dma2 = 0;

    int64_t start = now_ns();
    if (conv_pool(&conv1, image, input_scale, pool1, &dma1)) return 1;
    int64_t end1 = now_ns();
    if (conv_pool(&conv2, pool1, conv1.scale, flat, &dma2)) return 1;
    int64_t end2 = now_ns();

    // Pool2 đã lưu theo CHW. Đổi scale trước khi đưa vào FC1.
    for (int i = 0; i < 400; i++)
        flat[i] = quantize(flat[i] * conv2.scale / flat_scale);
    int64_t end_flat = now_ns();

    dense(&fc1, flat, 400, flat_scale, a, 120, 0);
    int64_t end_fc1 = now_ns();
    dense(&fc2, a, 120, fc1.scale, b, 84, 0);
    int64_t end_fc2 = now_ns();
    dense(&fc3, b, 84, fc2.scale, scores, 10, (int)output_zp);
    int64_t end_fc3 = now_ns();

    int digit = 0;
    for (int i = 1; i < 10; i++)
        if (scores[i] > scores[digit]) digit = i;
    int64_t end = now_ns();
    int64_t elapsed = end - start;
    if (elapsed <= 0) return 1;

    // Trừ phần DMA + FPGA để tránh tính hai lần.
    report("Conv1 DMA + FPGA", dma1, elapsed);
    report("Conv1 ARM (ReLU + pool)", end1 - start - dma1, elapsed);
    report("Conv2 DMA + FPGA", dma2, elapsed);
    report("Conv2 ARM (ReLU + pool)", end2 - end1 - dma2, elapsed);
    report("Requantize before FC1", end_flat - end2, elapsed);
    report("FC1", end_fc1 - end_flat, elapsed);
    report("FC2", end_fc2 - end_fc1, elapsed);
    report("FC3", end_fc3 - end_fc2, elapsed);
    report("Argmax", end - end_fc3, elapsed);

    printf("Prediction: %d\n", digit);
    printf("Latency: %.4f ms\n", elapsed / 1e6);
    printf("Throughput: %.6f GOPS\n", 2.0 * MACS / elapsed);
    printf("Inference rate: %.2f images/s\n", 1e9 / elapsed);
    return 0;
}

int main(int argc, char **argv)
{
    uint8_t image[784];
    const char *path = argc > 1 ? argv[1] : "input.txt";
    FILE *f = fopen(path, "r");
    if (!f) { perror(path); return 1; }
    for (int i = 0; i < 784; i++) {
        int v;
        if (fscanf(f, "%d", &v) != 1 || v < 0 || v > 255) {
            fprintf(stderr, "Invalid pixel %d\n", i);
            fclose(f);
            return 1;
        }
        image[i] = v;
    }
    fclose(f);
    load_model();
    fpga_open();
    int status = benchmark(image);
    fpga_close();
    return status;
}
