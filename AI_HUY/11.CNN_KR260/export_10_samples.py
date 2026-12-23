import random
import numpy as np
import torch
from torchvision import datasets, transforms

# 1. Chuẩn hóa dữ liệu theo chuẩn LeNet-5
transform = transforms.Compose([
    transforms.Resize((32, 32)),
    transforms.ToTensor(),
    transforms.Normalize((0.1307,), (0.3081,))
])

test_ds = datasets.MNIST('./data', train=False, download=True, transform=transform)

# 2. Bốc NGẪU NHIÊN 10 chỉ số trong tổng số 10,000 ảnh test
random_indices = random.sample(range(len(test_ds)), 10)

hex_pixels = []
labels = []

for idx in random_indices:
    img, label = test_ds[idx]
    img_np = img.numpy().squeeze()
    img_int8 = np.clip(np.round(img_np * 127.0), -128, 127).astype(np.int8)
    
    for pixel in img_int8.flatten():
        hex_pixels.append(f"{(int(pixel) & 0xFF):02X}")
    labels.append(str(label))

# 3. Ghi đè 10 ảnh ngẫu nhiên vào file .mem (10240 dòng Hex)
with open("sample_images_10.mem", "w") as f:
    f.write("\n".join(hex_pixels) + "\n")

# 4. Ghi đè 10 nhãn tương ứng vào file .txt
with open("sample_labels_10.txt", "w") as f:
    f.write("\n".join(labels) + "\n")

print(f"--> Đã chọn ngẫu nhiên 10 ảnh tại chỉ số Index: {random_indices}")
print(f"--> 10 Nhãn thực tế (Ground Truth): {', '.join(labels)}")