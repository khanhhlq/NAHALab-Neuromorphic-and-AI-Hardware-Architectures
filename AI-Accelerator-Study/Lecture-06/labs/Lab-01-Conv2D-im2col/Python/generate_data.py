import numpy as np
from pathlib import Path

# Khởi tạo input và weight INT8
np.random.seed(42)
X = np.random.randint(-128, 128, (16, 16), dtype=np.int8)
W = np.random.randint(-128, 128, (8, 3, 3), dtype=np.int8)

# Xuất dữ liệu
folder = Path(__file__).resolve().parent
np.savetxt(folder / "input.txt", X, fmt="%d")
np.savetxt(folder / "weight.txt", W.reshape(8, 9).T, fmt="%d")