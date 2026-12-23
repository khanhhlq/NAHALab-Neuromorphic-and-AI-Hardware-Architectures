import numpy as np

def to_hex8(val):
    """Chuyển số INT8 (có dấu) sang Hex 2 ký tự (Bù 2)"""
    return f"{int(val) & 0xFF:02X}"

np.random.seed(42)

input_img = np.random.randint(-7, 8, size=(6, 6), dtype=np.int8)
kernel = np.random.randint(-2, 3, size=(3, 3), dtype=np.int8)
# Khai báo ma trận đầu ra
conv_out = np.zeros((4, 4), dtype=np.int8)
golden_out = np.zeros((2, 2), dtype=np.int8)
# Tính Conv2D
for r in range(4):
    for c in range(4):
        conv_out[r, c] = np.sum(input_img[r : r + 3, c : c + 3] * kernel)
# Tính ReLU
relu_out = np.maximum(0, conv_out)
# Tính MaxPool2D
for r in range(2):
    for c in range(2):
        golden_out[r, c] = np.max(relu_out[r * 2 : r * 2 + 2, c * 2 : c * 2 + 2])

def save_hex_matrix(filename, matrix):
    with open(filename, "w") as f:
        for row in matrix:
            # Ghép các giá trị trên 1 hàng, cách nhau bằng dấu cách
            row_hex = " ".join([to_hex8(x) for x in row])
            f.write(f"{row_hex}\n")
save_hex_matrix("input.hex", input_img)
save_hex_matrix("kernel.hex", kernel)
save_hex_matrix("golden.hex", golden_out)
print("Đã tạo thành công 3 file .hex dạng ma trận hàng-cột!")