import argparse
import warnings
from pathlib import Path

import numpy as np
import torch

LAB = Path(__file__).resolve().parents[1]
SOURCE = LAB.parents[2] / "Lecture-02/labs/lab-01"
OUT = LAB / "embedded-software/C"


def pack_model(model):
    header = [model["net_0_input_scale_0"], model["net_6_scale_0"], model["net.11.zero_point"]]
    data = bytearray(b"LEN1")
    data.extend(np.asarray(header, dtype="<f4").tobytes())

    # Conv1, Conv2, FC1, FC2, FC3 theo thứ tự trong main.c
    for key in ("net.0", "net.3", "net.7", "net.9", "net.11"):
        is_conv = f"{key}.weight" in model
        if is_conv:
            weight, bias = model[f"{key}.weight"], model[f"{key}.bias"]
        else:
            weight, bias = model[f"{key}._packed_params._packed_params"]

        weights = weight.int_repr().flatten(1).numpy()
        if is_conv:
            # RTL đọc 4 kênh ra mỗi nhóm.
            channels, k = weights.shape
            weights = np.pad(weights, ((0, -channels % 4), (0, 0)))
            weights = weights.reshape(-1, 4, k).transpose(0, 2, 1)

        for field in (model[f"{key}.scale"], weight.q_per_channel_scales(), bias.detach()):
            data.extend(np.asarray(field, dtype="<f4").tobytes())
        data.extend(weights.tobytes())
    if len(data) != 63_444:
        raise ValueError("Kích thước lenet.bin không khớp main.c")
    return data


def read_image(index, scale):
    raw = SOURCE / "dataset/MNIST/raw"
    labels = np.fromfile(raw / "t10k-labels-idx1-ubyte", np.uint8, offset=8)
    if not 0 <= index < len(labels):
        raise ValueError(f"Chọn ảnh từ 0 đến {len(labels) - 1}")

    pixels = np.fromfile(raw / "t10k-images-idx3-ubyte", np.uint8, 784, offset=16 + index * 784)
    image = torch.from_numpy(pixels.reshape(28, 28)).float() / 255
    image = torch.quantize_per_tensor(image, scale, 0, torch.quint8)
    return image.int_repr().numpy(), labels[index]


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--index", type=int, default=0)
    parser.add_argument("--show", action="store_true")
    args = parser.parse_args()

    model = torch.load(SOURCE / "models/lenet_int8.pt", map_location="cpu", weights_only=True)
    image, label = read_image(args.index, model["net_0_input_scale_0"].item())
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "lenet.bin").write_bytes(pack_model(model))
    np.savetxt(OUT / "input.txt", image, fmt="%d")
    print(f"MNIST[{args.index}] - Label: {label}")

    if args.show:
        import matplotlib.pyplot as plt
        plt.imshow(image, cmap="gray")
        plt.title(f"MNIST - Label: {label}")
        plt.axis("off")
        plt.show()


if __name__ == "__main__":
    warnings.filterwarnings("ignore", "TypedStorage is deprecated", UserWarning, r"torch\._utils$")
    warnings.filterwarnings("ignore", r"torch\.quantize_per_tensor, .*deprecated", UserWarning, r"torch\._utils$")
    main()
