import torch
import numpy as np
from pathlib import Path

folder = Path(__file__).resolve().parent

model_path = (
    folder.parents[3]
    / "Lecture-02/labs/lab-01/models/lenet_int8.pt"
)

model = torch.load(
    model_path,
    map_location="cpu",
    weights_only=True
)


def extract_weights(layer, name):
    weight = model[f"{layer}.weight"]
    bias = model[f"{layer}.bias"]

    assert weight.dtype == torch.qint8
    assert weight.q_per_channel_axis() == 0
    assert torch.all(weight.q_per_channel_zero_points() == 0)

    # Extract signed INT8 weights
    W = weight.int_repr().numpy()

    # Convert [Cout, Cin, Kh, Kw] to [K, Cout]
    W = W.reshape(W.shape[0], -1).T

    # Pad output channels to a multiple of 4
    padding = (-W.shape[1]) % 4
    W = np.pad(W, ((0, 0), (0, padding)))

    # Export four output channels per group
    for i in range(W.shape[1] // 4):
        group = W[:, 4*i:4*i+4]

        np.savetxt(
            folder / f"{name}_weight_{i}.txt",
            group,
            fmt="%d"
        )

    # Save bias and weight scales for PS
    np.savetxt(
        folder / f"{name}_bias.txt",
        bias.detach().numpy(),
        fmt="%.10e"
    )

    np.savetxt(
        folder / f"{name}_scale.txt",
        weight.q_per_channel_scales().numpy(),
        fmt="%.10e"
    )

    print(f"{name}: {W.shape}")


extract_weights("net.0", "conv1")
extract_weights("net.3", "conv2")