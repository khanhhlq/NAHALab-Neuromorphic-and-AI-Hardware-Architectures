import numpy as np

# Kích thước ma trận GEMM mới: A(8x16) x B(16x8) = C(8x8)
M, K, N = 8, 16, 8
DATA_WIDTH_IN = 8    # 8-bit signed cho input A, B (2 ký tự Hex / 1 Byte)
DATA_WIDTH_OUT = 32  # 32-bit signed cho output C (8 ký tự Hex / 4 Bytes)

np.random.seed(42)

# Khởi tạo ma trận A (8x16) và B (16x8) dạng số nguyên có dấu (-10 đến 10)
matrix_A = np.random.randint(-10, 10, size=(M, K), dtype=np.int8)
matrix_B = np.random.randint(-10, 10, size=(K, N), dtype=np.int8)

# Tính kết quả chuẩn C = A x B (8x8) dạng 32-bit
matrix_C_golden = np.matmul(matrix_A.astype(np.int32), matrix_B.astype(np.int32))

# Hàm chuyển đổi số nguyên sang chuỗi Hex Bù 2
def to_hex(val, width):
    hex_digits = width // 4
    return f"{(int(val) & ((1 << width) - 1)):0{hex_digits}X}"

# --- 1. XUẤT MATRIX A (128 phần tử: 8 hàng x 16 cột) ---
with open("matrix_a.mem", "w") as f_mem, open("matrix_a.bin", "wb") as f_bin:
    for i in range(M):
        for k in range(K):
            val = matrix_A[i, k]
            f_mem.write(to_hex(val, DATA_WIDTH_IN) + "\n")
            f_bin.write(int(val).to_bytes(1, byteorder='little', signed=True))

# --- 2. XUẤT MATRIX B (128 phần tử: 16 hàng x 8 cột) ---
with open("matrix_b.mem", "w") as f_mem, open("matrix_b.bin", "wb") as f_bin:
    for k in range(K):
        for j in range(N):
            val = matrix_B[k, j]
            f_mem.write(to_hex(val, DATA_WIDTH_IN) + "\n")
            f_bin.write(int(val).to_bytes(1, byteorder='little', signed=True))

# --- 3. XUẤT MATRIX C GOLDEN (64 phần tử: 8 hàng x 8 cột - 32-bit) ---
with open("matrix_c_golden.mem", "w") as f_mem, open("matrix_c_golden.bin", "wb") as f_bin:
    for i in range(M):
        for j in range(N):
            val = matrix_C_golden[i, j]
            f_mem.write(to_hex(val, DATA_WIDTH_OUT) + "\n")
            f_bin.write(int(val).to_bytes(4, byteorder='little', signed=True))

print("=== DA TAO THANH CONG CAC FILE .MEM VA .BIN CHO MA TRAN A, B, C GOLDEN ===")