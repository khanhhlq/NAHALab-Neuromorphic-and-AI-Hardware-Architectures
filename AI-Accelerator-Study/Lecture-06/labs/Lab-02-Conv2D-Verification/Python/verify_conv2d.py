import numpy as np
import torch
import torch.nn.functional as F
from pathlib import Path

folder = Path(__file__).resolve().parent

# Đọc dữ liệu
X = np.loadtxt(folder / "input.txt", dtype=np.float32)
W = np.loadtxt(folder / "weight.txt", dtype=np.float32)
Y = np.loadtxt(folder / "output.txt", dtype=np.int32)

# Khôi phục kích thước tensor
X = torch.from_numpy(X).reshape(1, 1, 16, 16)
W = torch.from_numpy(W.T).reshape(8, 1, 3, 3)

# Tính Conv2D bằng PyTorch
ref = F.conv2d(X, W)
ref = ref.reshape(8, 196).T.numpy()

# Đối chiếu kết quả
match = np.sum(Y == ref)
print(f"Matched: {match}/{ref.size}")
print(f"Accuracy: {match/ref.size*100:.2f}%")
print(f"Max error: {np.max(np.abs(Y-ref))}")