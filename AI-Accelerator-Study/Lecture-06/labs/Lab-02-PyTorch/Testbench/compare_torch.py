from pathlib import Path
import numpy as np
import torch
import torch.nn.functional as F

root = Path(__file__).resolve().parents[1]
csv = next(root.glob('*-Vivado/*.sim/sim_1/behav/xsim/output.csv'))
rtl = np.loadtxt(csv, dtype=np.int32)
a = (13*np.arange(256)+7)%29-14
b = (5*np.arange(72)+2)%11-5
x = torch.Tensor(a.reshape(1,1,16,16))
w = torch.Tensor(b.reshape(8,1,3,3))
c = F.conv2d(x, w)
win = np.lib.stride_tricks.sliding_window_view
tiles = win(a.reshape(16,16), (3,3)).reshape(196,9)
gemm = tiles @ b.reshape(8,9).T
np.testing.assert_array_equal(gemm.T, c.numpy().reshape(8,196))
ref = c.numpy().reshape(-1)
np.testing.assert_array_equal(rtl, ref)
print('Shape', tuple(c.shape), 'Matched', rtl.size, '/', ref.size)
print('RTL    ', rtl[:8])
print('PyTorch', ref[:8].astype(int))
print('Max error', abs(rtl-ref).max())
