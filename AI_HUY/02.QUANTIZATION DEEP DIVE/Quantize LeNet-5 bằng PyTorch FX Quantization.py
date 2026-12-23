import os
import time
import torch
import torch.nn as nn
import torch.optim as optim
import torchvision
import torchvision.transforms as transforms
from torch.utils.data import DataLoader

torch.backends.quantized.engine = 'fbgemm'

# Sử dụng API FX Quantization
import torch.ao.quantization as quantization
from torch.ao.quantization.quantize_fx import prepare_fx, convert_fx

class LeNet5(nn.Module):
    def __init__(self):
        super(LeNet5, self).__init__()
        self.conv1 = nn.Conv2d(1, 6, kernel_size=5, stride=1, padding=2)
        self.relu1 = nn.ReLU()
        self.pool1 = nn.AvgPool2d(kernel_size=2, stride=2)
        self.conv2 = nn.Conv2d(6, 16, kernel_size=5, stride=1)
        self.relu2 = nn.ReLU()
        self.pool2 = nn.AvgPool2d(kernel_size=2, stride=2)
        self.fc1 = nn.Linear(16 * 5 * 5, 120)
        self.relu3 = nn.ReLU()
        self.fc2 = nn.Linear(120, 84)
        self.relu4 = nn.ReLU()
        self.fc3 = nn.Linear(84, 10)

    def forward(self, x):
        x = self.pool1(self.relu1(self.conv1(x)))
        x = self.pool2(self.relu2(self.conv2(x)))
        x = torch.flatten(x, 1)
        x = self.relu3(self.fc1(x))
        x = self.relu4(self.fc2(x))
        x = self.fc3(x)
        return x

# Huấn luyện nhanh mô hình FP32
def train_model(model, data_loader, epochs=10):
    model.train()
    criterion = nn.CrossEntropyLoss()
    optimizer = optim.Adam(model.parameters(), lr=0.001)
    print(f"Đang huấn luyện mô hình FP32 trong {epochs} epoch(s)...")
    for epoch in range(epochs):
        for images, labels in data_loader:
            optimizer.zero_grad()
            outputs = model(images)
            loss = criterion(outputs, labels)
            loss.backward()
            optimizer.step()
    print("Hoàn tất huấn luyện!")
    return model

def evaluate_model(model, data_loader):
    model.eval()
    correct = 0
    total = 0
    start_time = time.perf_counter()
    with torch.no_grad():
        for images, labels in data_loader:
            outputs = model(images)
            _, predicted = torch.max(outputs.data, 1)
            total += labels.size(0)
            correct += (predicted == labels).sum().item()
    end_time = time.perf_counter()
    accuracy = 100 * correct / total
    latency_ms = (end_time - start_time) * 1000 / len(data_loader.dataset)
    return accuracy, latency_ms

def print_model_size(model, label="Model"):
    torch.save(model.state_dict(), "temp.p")
    size_mb = os.path.getsize("temp.p") / (1024 * 1024)
    if os.path.exists("temp.p"):
        os.remove("temp.p")
    print(f"[{label}] Dung lượng File: {size_mb:.3f} MB")
    return size_mb

# Hàm trích xuất Scale và Zero-point tương thích với Per-Channel
def print_scale_zeropoint(model_int8):
    print("\n--- THÔNG SỐ SCALE VÀ ZERO-POINT CỦA CÁC LAYER (TRỌNG SỐ) ---")
    for name, module in model_int8.named_modules():
        if hasattr(module, 'weight'):
            # Lấy weight an toàn cho cả 2 định dạng API
            w = module.weight() if callable(module.weight) else module.weight
            
            if w is not None and w.is_quantized:
                qscheme = w.qscheme()
                
                # Nếu là Per-Tensor (Chung 1 scale)
                if qscheme in [torch.per_tensor_affine, torch.per_tensor_symmetric]:
                    print(f"Layer: {name: <10} (Per-Tensor)  | Scale: {w.q_scale():.6f} | Zero-Point: {w.q_zero_point()}")
                
                # Nếu là Per-Channel (Mỗi kênh 1 scale, lấy giá trị trung bình để hiển thị cho gọn)
                else:
                    scales = w.q_per_channel_scales()
                    zps = w.q_per_channel_zero_points()
                    print(f"Layer: {name: <10} (Per-Channel) | Scale (Trung bình): {scales.mean().item():.6f} | Zero-Point (TB): {zps.float().mean().item():.2f}")

# Dữ liệu MNIST
transform = transforms.Compose([
    transforms.ToTensor(),
    transforms.Normalize((0.1307,), (0.3081,))
])

train_dataset = torchvision.datasets.MNIST(root='./data', train=True, download=True, transform=transform)
test_dataset = torchvision.datasets.MNIST(root='./data', train=False, download=True, transform=transform)

train_loader = DataLoader(train_dataset, batch_size=64, shuffle=True)
test_loader = DataLoader(test_dataset, batch_size=1000, shuffle=False)

# Mô hình FP32
model_fp32 = LeNet5()
model_fp32 = train_model(model_fp32, train_loader, epochs=2) 
model_fp32.eval()

print("\n--- ĐÁNH GIÁ MÔ HÌNH FP32 ---")
acc_fp32, time_fp32 = evaluate_model(model_fp32, test_loader)
size_fp32 = print_model_size(model_fp32, "FP32 Model")
print(f"Accuracy FP32: {acc_fp32:.2f}% | Latency: {time_fp32:.4f} ms/mẫu\n")

# FX Quantization (Post-Training Quantization - PTQ)
print("--- LƯỢNG TỬ HÓA INT8 VỚI PYTORCH FX ---")
qconfig_mapping = quantization.get_default_qconfig_mapping("fbgemm")
example_inputs = (torch.randn(1, 1, 28, 28),)

model_prepared = prepare_fx(model_fp32, qconfig_mapping, example_inputs)

print("Đang tiến hành Calibration (Hiệu chỉnh) để tìm Scale/Zero-point...")
with torch.no_grad():
    for i, (images, _) in enumerate(train_loader):
        model_prepared(images)
        if i >= 10: 
            break

model_int8 = convert_fx(model_prepared)
print("Chuyển đổi INT8 thành công!\n")

# Kết quả Checkpoint
print("--- BÁO CÁO KẾT QUẢ CHECKPOINT ---")
acc_int8, time_int8 = evaluate_model(model_int8, test_loader)
size_int8 = print_model_size(model_int8, "INT8 Model")

print(f"Accuracy INT8: {acc_int8:.2f}%")
print(f"-> Accuracy Drop: {(acc_fp32 - acc_int8):.2f}%")
print(f"-> Nén dung lượng: {(size_fp32 / size_int8):.2f}x lần")
print(f"-> Tăng tốc độ Inference (Speedup): {(time_fp32 / time_int8):.2f}x lần")

# Gọi hàm in thông số đã được sửa
print_scale_zeropoint(model_int8)