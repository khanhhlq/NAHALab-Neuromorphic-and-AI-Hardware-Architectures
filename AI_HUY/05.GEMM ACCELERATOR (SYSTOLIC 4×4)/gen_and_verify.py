import numpy as np

# Kích thước ma trận GEMM
M, K, N = 4, 8, 4
DATA_WIDTH_IN = 8    # 8-bit signed cho input A, B (2 ký tự Hex)
DATA_WIDTH_OUT = 32  # 32-bit signed cho output C (8 ký tự Hex)

np.random.seed(42)

# Khởi tạo ma trận A (4x8) và B (8x4) dạng số nguyên có dấu (-10 đến 10)
matrix_A = np.random.randint(-10, 10, size=(M, K), dtype=np.int32)
matrix_B = np.random.randint(-10, 10, size=(K, N), dtype=np.int32)

# Tính kết quả chuẩn C = A x B (4x4)
matrix_C_golden = np.matmul(matrix_A, matrix_B)

# Hàm chuyển đổi số nguyên sang chuỗi Hex Bù 2 chuẩn số bit
def to_hex(val, width):
    hex_digits = width // 4  # 8-bit -> 2 chars, 32-bit -> 8 chars
    return f"{(int(val) & ((1 << width) - 1)):0{hex_digits}X}"

# --- 1. LƯU MATRIX A (ĐÚNG 4 DÒNG, MỖI DÒNG 8 CỘT) ---
with open("matrix_a.hex", "w") as f:
    for i in range(M):
        line_vals = [to_hex(matrix_A[i, k], DATA_WIDTH_IN) for k in range(K)]
        f.write(" ".join(line_vals) + "\n")

# --- 2. LƯU MATRIX B (ĐÚNG 8 DÒNG, MỖI DÒNG 4 CỘT) ---
with open("matrix_b.hex", "w") as f:
    for k in range(K):
        line_vals = [to_hex(matrix_B[k, j], DATA_WIDTH_IN) for j in range(N)]
        f.write(" ".join(line_vals) + "\n")

# --- 3. LƯU MATRIX C GOLDEN (4 DÒNG, MỖI DÒNG 4 CỘT - CHUẨN 32-BIT HEX) ---
with open("matrix_c_golden.hex", "w") as f:
    for i in range(M):
        line_vals = [to_hex(matrix_C_golden[i, j], DATA_WIDTH_OUT) for j in range(N)]
        f.write(" ".join(line_vals) + "\n")

print("=== ĐÃ TẠO LẠI FILE HEX CHUẨN THÀNH CÔNG ===")