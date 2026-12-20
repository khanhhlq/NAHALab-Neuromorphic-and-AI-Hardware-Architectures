from pathlib import Path
import numpy as np

A = np.array([[1,2,3,4,1,1,1,1],
              [2,3,4,5,2,2,2,2],
              [3,4,5,6,3,3,3,3],
              [4,5,6,7,4,4,4,4]])
I = np.eye(4, dtype=int)
B = np.vstack([I, 2*I])
gold = A @ B

lab = Path(__file__).resolve().parents[1]
sim = lab / "Lab-02-GEMM-4x8-Vivado"
file = sim / (sim.name + ".sim") / "sim_1/behav/xsim/output.csv"
for name in ('a.mem', 'b.mem', 'gold.mem'):
    src = Path(__file__).with_name(name)
    if src.read_bytes() != (file.parent / name).read_bytes():
        raise ValueError("Copy " + name + " to xsim")
data = np.loadtxt(file, delimiter=",", dtype=int, ndmin=2)

# Moi cot chi lay 4 mau co bit valid tuong ung.
parts = np.zeros((2,4,4), dtype=int)
for t in range(2):
    rows = data[data[:,0] == t]
    for j in range(4):
        valid = (rows[:,1] & (1 << j)) != 0
        parts[t,:,j] = rows[valid, j+2].reshape(4)

C0, C1 = parts
C = C0 + C1
print("    XSim C0 + C1        NumPy A @ B")
for x, y in zip(C, gold):
    print(f"    {str(x):20}{y}")
np.testing.assert_array_equal(C0, A[:,:4] @ B[:4])
np.testing.assert_array_equal(C1, A[:,4:] @ B[4:])
np.testing.assert_array_equal(C, gold)
print("PASS: 16/16   |   Max error:", abs(C-gold).max())
