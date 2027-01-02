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

// PL tính tích chập. PS xử lý từng nhóm trước khi DMA ghi đè rx.
static int conv_pool(const Layer *l, const uint8_t *x, float sx, uint8_t *y)
{
    int second = l == &conv2;
    int h = second ? 10 : 28;
    for (int g = 0; g < (second ? 4 : 2); g++) {
        unsigned mode = second ? CONV2 : g;
        int lanes = mode == CONV1_LAST ? 2 : 4;
        if (dma_transfer(mode, x, l->w + g*(second ? 600 : 100))) return 1;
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

int main(int argc, char **argv)
{
    uint8_t image[784], pool1[1176], flat[400], a[120], b[84], scores[10];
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
    int failed = conv_pool(&conv1, image, input_scale, pool1) ||
                 conv_pool(&conv2, pool1, conv1.scale, flat);
    fpga_close();
    if (failed) return 1;

    // Pool2 đã lưu theo CHW. Đổi scale trước khi đưa vào FC1.
    for (int i = 0; i < 400; i++)
        flat[i] = quantize(flat[i] * conv2.scale / flat_scale);
    dense(&fc1, flat, 400, flat_scale, a, 120, 0);
    dense(&fc2, a, 120, fc1.scale, b, 84, 0);
    dense(&fc3, b, 84, fc2.scale, scores, 10, (int)output_zp);

    int best = 0;
    for (int i = 0; i < 10; i++) {
        printf("%d: %.4f\n", i, (scores[i] - output_zp) * fc3.scale);
        if (scores[i] > scores[best]) best = i;
    }
    printf("Prediction: %d\n", best);
    return 0;
}

