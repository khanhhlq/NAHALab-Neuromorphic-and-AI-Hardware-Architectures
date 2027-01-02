import torch
import numpy as np
import matplotlib.pyplot as plt
from pathlib import Path

folder = Path(__file__).resolve().parent
lab = folder.parents[3] / "Lecture-02/labs/lab-01"
data = lab / "dataset/MNIST/raw"

model = torch.load(lab / "models/lenet_int8.pt",
                   map_location="cpu", weights_only=True)

scale = model["net_0_input_scale_0"].item()
zp = model["net_0_input_zero_point_0"].item()

# Read MNIST image
index = 0
image = np.fromfile(data / "t10k-images-idx3-ubyte",
                    np.uint8, 784, offset=16 + index * 784).reshape(28, 28)

label = np.fromfile(data / "t10k-labels-idx1-ubyte",
                    np.uint8, 1, offset=8 + index)[0]

# Quantize to UINT8
X = torch.from_numpy(image).float() / 255
X = torch.quantize_per_tensor(X, scale, zp, torch.quint8)
X = X.int_repr().numpy()

np.savetxt(folder / "input.txt", X, fmt="%d")

print("Label:", label)
print("Input:", X.shape, X.dtype)
print("Range:", X.min(), X.max())

plt.imshow(X, cmap="gray")
plt.title(f"MNIST - Label: {label}")
plt.axis("off")
plt.show()