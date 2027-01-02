from pathlib import Path

import numpy as np
import torch

lab = Path(__file__).resolve().parents[1]
src = lab.parents[2] / "Lecture-02/labs/lab-01/models/lenet_int8.pt"
d = torch.load(src, map_location="cpu", weights_only=True)
out = lab / "embedded-software/C/lenet.bin"
assert all(int(v)==0 for k,v in d.items() if "zero_point" in k and k!="net.11.zero_point")
data = bytearray(b"LEN1")
def floats(a):
    data.extend(np.asarray(a, dtype="<f4").tobytes())

floats([d["net_0_input_scale_0"], d["net_6_scale_0"], d["net.11.zero_point"]])
for i, n, k in [(0,6,25), (3,16,150), (7,120,400), (9,84,120), (11,10,84)]:
    key = f"net.{i}."
    if i < 7:
        w, b = d[key+"weight"], d[key+"bias"]
    else:
        w, b = d[key+"_packed_params._packed_params"]
    assert w.dtype == torch.qint8 and w.q_per_channel_axis()==0
    assert not w.q_per_channel_zero_points().any() and w.shape[0]==n
    floats(d[key+"scale"])
    floats(w.q_per_channel_scales())
    floats(b.detach())
    a = w.int_repr().numpy().reshape(n,k)
    if i < 7:  # RTL: group, k, lane
        a = np.pad(a, ((0, -n % 4), (0,0))).reshape(-1,4,k).transpose(0,2,1)
    data.extend(a.tobytes())
out.write_bytes(data)
print(out, len(data), "bytes")

