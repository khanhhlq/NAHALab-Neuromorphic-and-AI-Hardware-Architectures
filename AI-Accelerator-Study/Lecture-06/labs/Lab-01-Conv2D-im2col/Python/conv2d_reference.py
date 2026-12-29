import numpy as np
import torch
import torch.nn.functional as F
from pathlib import Path
from numpy.lib.stride_tricks import sliding_window_view

# Khởi tạo dữ liệu INT8
np.random.seed(42)
X = np.random.randint(-128, 128, (1, 1, 16, 16), dtype=np.int8)
W = np.random.randint(-128, 128, (8, 1, 3, 3), dtype=np.int8)

# PyTorch reference
x = torch.from_numpy(X).int()
w = torch.from_numpy(W).int()
Y = F.conv2d(x, w)
C_ref = Y[0].reshape(8, 196).T.numpy()

# im2col + GEMM
A = sliding_window_view(X[0, 0], (3, 3)).reshape(196, 9).astype(np.int32)
B = W.reshape(8, 9).T.astype(np.int32)
C_gemm = A @ B

# Padding K = 9 lên 12
A_pad = np.pad(A, ((0, 0), (0, 3)))
B_pad = np.pad(B, ((0, 3), (0, 0)))

# Tiled GEMM 4x4
C_tile = np.zeros((196, 8), dtype=np.int32)

for n in range(0, 8, 4):
    for k in range(0, 12, 4):
        A_tile = A_pad[:, k:k+4]
        B_tile = B_pad[k:k+4, n:n+4]
        C_tile[:, n:n+4] += A_tile @ B_tile

# Kiểm chứng
gemm_pass = np.array_equal(C_ref, C_gemm)
tile_pass = np.array_equal(C_ref, C_tile)
matched = np.count_nonzero(C_ref == C_tile)

print("GEMM vs PyTorch       :", gemm_pass)
print("Tiled GEMM vs PyTorch :", tile_pass)
print(f"Matched: {matched}/{C_ref.size} ({matched/C_ref.size:.2%})")

assert gemm_pass and tile_pass, "Verification failed!"

# Xuất dữ liệu
data_dir = Path(__file__).resolve().parent / "data"
data_dir.mkdir(exist_ok=True)

def save_hex(filename, data, bits):
    with open(data_dir / filename, "w") as f:
        for value in data.flat:
            f.write(f"{int(value) & ((1 << bits) - 1):0{bits//4}X}\n")

save_hex("input.hex", X, 8)
save_hex("weight.hex", W, 8)
save_hex("output_ref.hex", C_ref, 32)

for name, matrix in zip("ABC", [A, B, C_ref]):
    np.savetxt(data_dir / f"matrix_{name}.csv", matrix, fmt="%d", delimiter=",")