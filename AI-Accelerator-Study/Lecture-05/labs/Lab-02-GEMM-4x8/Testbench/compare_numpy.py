# Mở Terminal tại Testbench. Sau khi chạy Vivado, gõ python compare_numpy.py
# Nếu đổi vị trí dự án, sửa xsim bên dưới thành thư mục chứa output.csv.
from pathlib import Path
import numpy as np
from numpy.testing import assert_array_equal as check
from generate_data import A, B

tb = Path(__file__).resolve().parent
# Người học tự thay đổi đường dẫn xsim nếu cần.
project = "Lab-02-GEMM-4x8-Vivado"
xsim = tb.parent / project / f"{project}.sim/sim_1/behav/xsim"

for name in ("activations.txt", "weights.txt", "output.txt"):
    if (tb / name).read_bytes() != (xsim / name).read_bytes():
        raise ValueError(f"Chép lại {name} vào {xsim}")

# Mỗi lượt có 7 dòng CSV. Mỗi cột chỉ nhận 4 mẫu hợp lệ.
data = np.loadtxt(xsim / "output.csv", delimiter=",", dtype=int)
check(data.shape, (14, 6))
parts = np.empty((2, 4, 4), dtype=int)
for t in range(2):
    rows = data[data[:, 0] == t]
    check(rows[:, 1], [1, 3, 7, 15, 14, 12, 8])
    for j in range(4):
        valid = (rows[:, 1] & (1 << j)) != 0
        parts[t, :, j] = rows[valid, j + 2]

C0, C1 = parts
check(C0, A[:, :4] @ B[:4])
check(C1, A[:, 4:] @ B[4:])
check(C0 + C1, A @ B)
print("PASS: 16/16")
