from pathlib import Path
import numpy as np

A = np.array([[1,2,3,4,1,1,1,1],
              [2,3,4,5,2,2,2,2],
              [3,4,5,6,3,3,3,3],
              [4,5,6,7,4,4,4,4]])
I = np.eye(4, dtype=int)
B = np.vstack([I, 2*I])
gold = A @ B

folder = Path(__file__).resolve().parent
for name, matrix in [('a', A), ('b', B), ('gold', gold)]:
    fmt = '%08x' if name == 'gold' else '%02x'
    np.savetxt(folder / (name+'.mem'), matrix.ravel(), fmt=fmt)
