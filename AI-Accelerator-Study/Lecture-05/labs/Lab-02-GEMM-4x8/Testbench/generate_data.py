from pathlib import Path
import numpy as np

A = np.array([[1,2,3,4,1,1,1,1],
              [2,3,4,5,2,2,2,2],
              [3,4,5,6,3,3,3,3],
              [4,5,6,7,4,4,4,4]])
I = np.eye(4, dtype=int)
B = np.vstack([I, 2*I])
# Chi ghi file khi chay truc tiep.
if __name__ == "__main__":
    folder = Path(__file__).resolve().parent
    np.savetxt(folder / "a.mem", A.ravel(), "%02x")
    np.savetxt(folder / "b.mem", B.ravel(), "%02x")
    np.savetxt(folder / "gold.mem", (A @ B).ravel(), "%08x")
