from pathlib import Path
import numpy as np
from generate_data import A, B

folder = Path(__file__).resolve().parent
project = "Lab-02-GEMM-4x8-Vivado"
xsim = folder.parent / project / (project + ".sim") / "sim_1/behav/xsim"

# Kiem tra du lieu da chep sang XSim.
for name in ("a.mem", "b.mem", "gold.mem"):
    if (folder / name).read_bytes() != (xsim / name).read_bytes():
        raise ValueError(f"Copy {name} to xsim")

data = np.loadtxt(xsim / "output.csv", delimiter=",", dtype=int, ndmin=2)
if data.shape != (14, 6):
    raise ValueError("Expected 14 rows and 6 columns in output.csv")

# Moi luot co 7 nhip ra, moi cot co 4 mau hop le.
parts = np.empty((2, 4, 4), dtype=int)
for tile in range(2):
    rows = data[data[:, 0] == tile]
    np.testing.assert_array_equal(rows[:, 1], [1, 3, 7, 15, 14, 12, 8])
    for j in range(4):
        valid = (rows[:, 1] & (1 << j)) != 0
        parts[tile, :, j] = rows[valid, j + 2]

gold = A @ B
C0, C1 = parts
C = C0 + C1
print("    XSim C0 + C1        NumPy A @ B")
for x, y in zip(C, gold):
    print(f"    {str(x):20}{y}")
np.testing.assert_array_equal(C0, A[:,:4] @ B[:4])
np.testing.assert_array_equal(C1, A[:,4:] @ B[4:])
np.testing.assert_array_equal(C, gold)
print("PASS: 16/16   |   Max error:", abs(C-gold).max())
