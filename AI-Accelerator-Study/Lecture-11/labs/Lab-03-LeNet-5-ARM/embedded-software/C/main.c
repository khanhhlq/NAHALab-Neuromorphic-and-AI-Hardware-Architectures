#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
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

// Tích chập 5x5 trên ARM, sau đó ReLU và average pooling 2x2.
static void conv_pool(const Layer *l, const uint8_t *x, float sx, uint8_t *y)
{
    int first = l == &conv1;
    int inputs = first ? 1 : 6;
    int outputs = first ? 6 : 16;
    int size = first ? 32 : 14;
    uint8_t padded[32*32] = {0};
    uint8_t map[28*28];

    // Conv1 thêm viền 0 rộng 2 pixel. Conv2 dùng trực tiếp Pool1.
    if (first) {
        for (int r = 0; r < 28; r++)
            memcpy(padded + (r+2)*32 + 2, x + r*28, 28);
        x = padded;
    }

    int h = size - 4;
    for (int c = 0; c < outputs; c++) {
        // lenet.bin lưu xen kẽ 4 kênh đầu ra trong mỗi nhóm.
        const int8_t *w = l->w + (c/4)*inputs*25*4 + c%4;
        for (int r = 0; r < h; r++)
            for (int col = 0; col < h; col++) {
                int32_t sum = 0;
                int k = 0;
                for (int i = 0; i < inputs; i++)
                    for (int a = 0; a < 5; a++) {
                        const uint8_t *row = x + (i*size + r+a)*size + col;
                        for (int b = 0; b < 5; b++)
                            sum += row[b] * w[4*k++];
                    }
                map[r*h + col] = activate(l, c, sum, sx, 0);
            }

        for (int r = 0; r < h; r += 2)
            for (int col = 0; col < h; col += 2) {
                int p = r*h + col;
                int total = map[p] + map[p+1] + map[p+h] + map[p+h+1];
                *y++ = quantize(total * 0.25f);
            }
    }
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

enum { MACS = 28*28*6*25 + 10*10*16*150 + 400*120 + 120*84 + 84*10 };

static int64_t now_ns(void)
{
    struct timespec t;
    if (clock_gettime(CLOCK_MONOTONIC, &t)) { perror("clock_gettime"); exit(1); }
    return (int64_t)t.tv_sec * 1000000000 + t.tv_nsec;
}

static int predict(const uint8_t *image)
{
    uint8_t pool1[1176], flat[400], a[120], b[84], scores[10];
    conv_pool(&conv1, image, input_scale, pool1);
    conv_pool(&conv2, pool1, conv1.scale, flat);

    // Pool2 đã lưu theo CHW. Đổi scale trước khi đưa vào FC1.
    for (int i = 0; i < 400; i++)
        flat[i] = quantize(flat[i] * conv2.scale / flat_scale);
    dense(&fc1, flat, 400, flat_scale, a, 120, 0);
    dense(&fc2, a, 120, fc1.scale, b, 84, 0);
    dense(&fc3, b, 84, fc2.scale, scores, 10, (int)output_zp);
    int best = 0;
    for (int i = 1; i < 10; i++)
        if (scores[i] > scores[best]) best = i;
    return best;
}

static int benchmark(const uint8_t *image)
{
    int64_t start = now_ns();
    int digit = predict(image);
    int64_t elapsed = now_ns() - start;
    if (elapsed <= 0) return 1;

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
    return benchmark(image);
}
