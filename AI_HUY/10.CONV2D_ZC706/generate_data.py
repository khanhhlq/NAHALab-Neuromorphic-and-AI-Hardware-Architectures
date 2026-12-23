import torch
import torch.nn.functional as F
import numpy as np

# Đảm bảo kết quả cố định để dễ debug
np.random.seed(42)

# 1. Cấu hình kích thước khớp 100% với Hardware Verilog
IMG_H, IMG_W = 5, 5
K_H, K_W     = 3, 3

# 2. Tạo dữ liệu số nguyên (int32) từ -10 đến 10 để tránh tràn số
image_np   = np.random.randint(-10, 10, size=(IMG_H, IMG_W), dtype=np.int32)
weights_np = np.random.randint(-5, 5, size=(K_H, K_W), dtype=np.int32)

# 3. Chuyển sang PyTorch Tensor (Định dạng NCHW: N=1, C=1)
image_tensor   = torch.from_numpy(image_np).float().unsqueeze(0).unsqueeze(0)
weights_tensor = torch.from_numpy(weights_np).float().unsqueeze(0).unsqueeze(0)

# 4. Chạy Conv2D chuẩn của PyTorch
output_tensor = F.conv2d(image_tensor, weights_tensor, stride=1, padding=0)

# 5. Ép kiểu kết quả về int32 (mảng 3x3)
ref_output_np = output_tensor.squeeze().detach().numpy().astype(np.int32)

# 6. Xuất ra các file binary thô (.bin)
image_np.tofile("image.bin")
weights_np.tofile("weights.bin")
ref_output_np.tofile("ref_output.bin")

print("--- ĐÃ XUẤT FILE BINARY THÀNH CÔNG ---")
print("Image (5x5):\n", image_np)
print("Weights (3x3):\n", weights_np)
print("PyTorch Output (3x3):\n", ref_output_np)