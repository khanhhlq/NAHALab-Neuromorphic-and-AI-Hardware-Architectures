from pathlib import Path
import numpy as np
from numpy.testing import assert_array_equal as check
from generate_data import A, B

# Duong dan thu muc xsim
tb = Path(__file__).resolve().parent
project = "Lab-02-GEMM-4x8-Vivado"
xsim = tb.parent / project / f"{project}.sim/sim_1/behav/xsim"

# Doc ket qua mo phong
data = np.loadtxt(xsim / "output.csv", delimiter=",", dtype=int)
check(data.shape, (14, 6))

# Cot j tra 4 ket qua lien tiep, bat dau tu dong j.
C0, C1 = np.empty((2, 4, 4), dtype=int)
for tile, C in enumerate((C0, C1)):
    rows = data[data[:, 0] == tile]
    check(rows[:, 1], [1, 3, 7, 15, 14, 12, 8])
    for j in range(4):
        C[:, j] = rows[j:j+4, j+2]

check(C0, A[:, :4] @ B[:4])
check(C1, A[:, 4:] @ B[4:])
check(C0 + C1, A @ B)

print("PASS: 16/16")