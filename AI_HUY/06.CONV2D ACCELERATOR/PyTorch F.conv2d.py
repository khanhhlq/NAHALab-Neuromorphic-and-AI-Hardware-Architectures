import torch
import torch.nn.functional as F
import numpy as np

def generate_conv2d_clean_matrix_files():
    np.random.seed(42)
    torch.manual_seed(42)

    H_IN, W_IN = 16, 16
    K_H, K_W = 3, 3
    NUM_FILTERS = 8
    H_OUT, W_OUT = 14, 14

    input_img = np.random.randint(0, 16, size=(H_IN, W_IN), dtype=np.int32)
    weights = np.random.randint(-8, 8, size=(NUM_FILTERS, K_H, K_W), dtype=np.int32)
    input_tensor = torch.from_numpy(input_img).unsqueeze(0).unsqueeze(0).float()
    weight_tensor = torch.from_numpy(weights).unsqueeze(1).float()
    pytorch_out = F.conv2d(input_tensor, weight_tensor, stride=1, padding=0)
    pytorch_out_np = pytorch_out.squeeze(0).numpy().astype(np.int32) # Shape: [8, 14, 14]

    to_hex8  = lambda val: f"{val & 0xFF:02X}"
    to_hex16 = lambda val: f"{val & 0xFFFF:04X}"

    with open("input_image.mem", "w") as f:
        for r in range(H_IN):
            row_str = " ".join([to_hex8(input_img[r, c]) for c in range(W_IN)])
            f.write(row_str + "\n")

    with open("weights.mem", "w") as f:
        for f_idx in range(NUM_FILTERS):
            for r in range(K_H):
                row_str = " ".join([to_hex8(weights[f_idx, r, c]) for c in range(K_W)])
                f.write(row_str + "\n")

    with open("golden_output.mem", "w") as f:
        for f_idx in range(NUM_FILTERS):
            for r in range(H_OUT):
                row_str = " ".join([to_hex16(pytorch_out_np[f_idx, r, c]) for c in range(W_OUT)])
                f.write(row_str + "\n")

    print("[SUCCESS] Da tao xong 3 file ma tran sach:")

if __name__ == "__main__":
    generate_conv2d_clean_matrix_files()