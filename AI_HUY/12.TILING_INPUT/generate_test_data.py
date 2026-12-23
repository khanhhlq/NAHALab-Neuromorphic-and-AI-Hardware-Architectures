import numpy as np

# 1. Cấu hình thông số
TILE_W, TILE_H = 32, 32
OUT_W, OUT_H = 30, 30  # Thiết kế phần cứng xả 900 pixel (30x30)
NUM_TILES = 3

np.random.seed(42) # Cố định seed để kết quả kiểm thử đồng nhất

# 2. Khởi tạo Kernel 3x3 NGẪU NHIÊN (INT8 signed: -128 đến 127)
kernel = np.random.randint(-128, 128, size=(3, 3), dtype=np.int8)

# 3. Khởi tạo dữ liệu 3 Tile NGẪU NHIÊN (3 x 1024 bytes = 3072 bytes)
# (Giới hạn 0-127 để tránh bị hiểu nhầm thành số âm ở đầu vào win_xx)
input_stream = np.random.randint(0, 128, size=(NUM_TILES, TILE_H, TILE_W), dtype=np.uint8)

# 4. Tính toán kết quả Golden Reference (Accumulate 3 Tile)
golden_acc = np.zeros((OUT_H, OUT_W), dtype=np.int32)

for t in range(NUM_TILES):
    tile = input_stream[t]
    conv_tile = np.zeros((OUT_H, OUT_W), dtype=np.int32)
    
    for r in range(OUT_H):
        for c in range(OUT_W):
            win = tile[r:r+3, c:c+3].astype(np.int32)
            conv_tile[r, c] = np.sum(win * kernel.astype(np.int32))
            
    golden_acc += conv_tile

# -------------------------------------------------------------
# A. TẠO FILE .MEM (Dạng Hex ASCII - Dùng cho Vivado $readmemh)
# -------------------------------------------------------------
with open("input_data.mem", "w") as f:
    for pixel in input_stream.flatten():
        f.write(f"{pixel:02X}\n")

with open("kernel_data.mem", "w") as f:
    for k in kernel.flatten():
        f.write(f"{int(k) & 0xFF:02X}\n")

with open("golden_output.mem", "w") as f:
    for out in golden_acc.flatten():
        f.write(f"{int(out) & 0xFFFFFFFF:08X}\n")

# -------------------------------------------------------------
# B. TẠO FILE .BIN (Dạng Nhị phân - Dùng cho DMA/PYNQ trên Kit)
# -------------------------------------------------------------
input_stream.flatten().astype(np.uint8).tofile("input_data.bin")
kernel.flatten().astype(np.int8).tofile("kernel_data.bin")
golden_acc.flatten().astype('<i4').tofile("golden_output.bin")

print("=== ĐÃ TẠO THÀNH CÔNG DỮ LIỆU NGẪU NHIÊN ===")
print("Ma trận Kernel ngẫu nhiên sinh ra:")
print(kernel)
print("\n[Files Testbench] : input_data.mem, kernel_data.mem, golden_output.mem")
print("[Files Hardware]  : input_data.bin, kernel_data.bin, golden_output.bin")