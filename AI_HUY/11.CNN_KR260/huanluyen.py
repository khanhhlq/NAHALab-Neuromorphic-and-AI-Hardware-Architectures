import os
import math
import numpy as np
import torch
import torch.nn as nn
import torch.optim as optim
from torchvision import datasets, transforms
from torch.utils.data import DataLoader

# -------------------------------------------------------------------
# 1. Định nghĩa Mô hình LeNet-5 (Chuẩn cho FPGA)
# -------------------------------------------------------------------
class LeNet5(nn.Module):
    def __init__(self):
        super(LeNet5, self).__init__()
        self.conv1 = nn.Conv2d(1, 6, kernel_size=5, stride=1, padding=0)
        self.pool1 = nn.AvgPool2d(kernel_size=2, stride=2)
        self.conv2 = nn.Conv2d(6, 16, kernel_size=5, stride=1, padding=0)
        self.pool2 = nn.AvgPool2d(kernel_size=2, stride=2)
        self.fc1   = nn.Linear(16 * 5 * 5, 120)
        self.fc2   = nn.Linear(120, 84)
        self.fc3   = nn.Linear(84, 10)
        self.relu  = nn.ReLU()

    def forward(self, x):
        x = self.pool1(self.relu(self.conv1(x)))
        x = self.pool2(self.relu(self.conv2(x)))
        x = x.view(-1, 16 * 5 * 5)
        x = self.relu(self.fc1(x))
        x = self.relu(self.fc2(x))
        x = self.fc3(x)
        return x

# -------------------------------------------------------------------
# 2. PyTorch Training Pipeline (Huấn luyện Float32)
# -------------------------------------------------------------------
def train_model():
    device = torch.device("cuda" if torch.cuda.is_available() else "cpu")
    print(f"--> Đang sử dụng thiết bị: {device}")

    transform = transforms.Compose([
        transforms.Resize((32, 32)),
        transforms.ToTensor(),
        transforms.Normalize((0.1307,), (0.3081,))
    ])

    train_dataset = datasets.MNIST(root='./data', train=True, download=True, transform=transform)
    test_dataset  = datasets.MNIST(root='./data', train=False, download=True, transform=transform)

    train_loader = DataLoader(train_dataset, batch_size=64, shuffle=True)
    test_loader  = DataLoader(test_dataset, batch_size=1000, shuffle=False)

    model = LeNet5().to(device)
    criterion = nn.CrossEntropyLoss()
    optimizer = optim.Adam(model.parameters(), lr=0.001)

    epochs = 12
    print("--> Bắt đầu huấn luyện...")
    for epoch in range(1, epochs + 1):
        model.train()
        for data, target in train_loader:
            data, target = data.to(device), target.to(device)
            optimizer.zero_grad()
            output = model(data)
            loss = criterion(output, target)
            loss.backward()
            optimizer.step()

        model.eval()
        correct = 0
        with torch.no_grad():
            for data, target in test_loader:
                data, target = data.to(device), target.to(device)
                output = model(data)
                pred = output.argmax(dim=1, keepdim=True)
                correct += pred.eq(target.view_as(pred)).sum().item()

        acc = 100. * correct / len(test_loader.dataset)
        print(f"Epoch {epoch:02d}/{epochs} | Accuracy: {acc:.2f}%")

    return model, test_loader

# -------------------------------------------------------------------
# 3. Lượng hóa INT8 & Tính Hằng số Shift cho RTL
# -------------------------------------------------------------------
def quantize_and_extract_shifts(model):
    model.eval()
    layers = [model.conv1, model.conv2, model.fc1, model.fc2, model.fc3]
    layer_names = ["CONV1", "CONV2", "FC1", "FC2", "FC3"]

    int8_weights = []
    int8_biases = []
    shift_amounts = []

    print("\n" + "="*50)
    print(" BẮT ĐẦU LƯỢNG HÓA INT8 & TÍNH TOÁN SHIFT")
    print("="*50)

    for i, layer in enumerate(layers):
        w = layer.weight.data.cpu().numpy()
        b = layer.bias.data.cpu().numpy()

        max_w = np.max(np.abs(w))
        scale_w = 127.0 / max_w if max_w != 0 else 1.0
        w_int8 = np.clip(np.round(w * scale_w), -128, 127).astype(np.int8)

        if i == 0:
            kernel_elements = 5 * 5 * 1
        elif i == 1:
            kernel_elements = 5 * 5 * 6
        elif i == 2:
            kernel_elements = 400
        elif i == 3:
            kernel_elements = 120
        else:
            kernel_elements = 84

        max_in = 127.0
        max_acc = max_in * max_w * scale_w * kernel_elements
        shift = max(0, math.ceil(math.log2(max_acc / 127.0))) if max_acc > 0 else 0

        b_int8 = np.clip(np.round(b * scale_w), -128, 127).astype(np.int8)

        int8_weights.append(w_int8.flatten())
        int8_biases.append(b_int8.flatten())
        shift_amounts.append(shift)

        print(f"Layer {layer_names[i]}:")
        print(f"  - Weights count : {w_int8.size}")
        print(f"  - Biases count  : {b_int8.size}")
        print(f"  - Calculated SHIFT: {shift}")

    return int8_weights, int8_biases, shift_amounts

# -------------------------------------------------------------------
# 4. Xuất File `.coe` Cho Vivado, `.mem` Cho Testbench & In Tham Số
# -------------------------------------------------------------------
def export_files(weights_list, bias_list, shifts, test_loader):
    all_bytes = []
    for w, b in zip(weights_list, bias_list):
        all_bytes.extend(w)
        all_bytes.extend(b)

    hex_values = [f"{(int(b) & 0xFF):02X}" for b in all_bytes]
    total_bytes = len(all_bytes)
    addr_width = math.ceil(math.log2(total_bytes))

    # 1. Xuất file .coe cho Vivado Block Memory Generator
    coe_filename = "lenet5_weights.coe"
    with open(coe_filename, "w") as f:
        f.write("memory_initialization_radix=16;\n")
        f.write("memory_initialization_vector=\n")
        f.write(",\n".join(hex_values) + ";\n")

    # 2. Xuất file .mem cho $readmemh trong Verilog Simulation
    mem_weights_filename = "lenet5_weights.mem"
    with open(mem_weights_filename, "w") as f:
        f.write("\n".join(hex_values) + "\n")

    print("\n" + "="*50)
    print(f"--> Đã xuất file Vivado COE : {coe_filename}")
    print(f"--> Đã xuất file Verilog MEM : {mem_weights_filename}")
    print(f"--> Tổng dung lượng bộ nhớ  : {total_bytes} Bytes ({total_bytes/1024:.2f} KB)")
    print("="*50)

    # 3. In cấu hình cho file lenet5_param.vh
    print("\nNỘI DUNG COPY VÀO FILE 'lenet5_param.vh':\n")
    print(f"`ifndef LENET5_PARAM_VH")
    print(f"`define LENET5_PARAM_VH\n")
    print(f"parameter integer TOTAL_WEIGHT_BYTES = {total_bytes};")
    print(f"parameter integer ADDR_WIDTH         = {addr_width};")
    print(f"parameter integer SHIFT_CONV1        = {shifts[0]};")
    print(f"parameter integer SHIFT_CONV2        = {shifts[1]};")
    print(f"parameter integer SHIFT_FC1          = {shifts[2]};")
    print(f"parameter integer SHIFT_FC2          = {shifts[3]};")
    print(f"parameter integer SHIFT_FC3          = {shifts[4]};\n")
    print(f"`endif")

    # 4. Xuất 1 ảnh test mẫu ra file .mem cho Testbench
    for images, labels in test_loader:
        img = images[0].numpy().squeeze()
        label = labels[0].item()
        img_int8 = np.clip(np.round(img * 127.0), -128, 127).astype(np.int8)
        img_hex = [f"{(int(pixel) & 0xFF):02X}" for pixel in img_int8.flatten()]
        
        mem_filename = f"sample_image_label_{label}.mem"
        with open(mem_filename, "w") as f_img:
            f_img.write("\n".join(img_hex) + "\n")
        print(f"\n--> Đã xuất file ảnh test mẫu cho Testbench: {mem_filename} (1024 Bytes, Label = {label})")
        break

if __name__ == "__main__":
    trained_model, test_loader = train_model()
    weights, biases, shifts = quantize_and_extract_shifts(trained_model)
    export_files(weights, biases, shifts, test_loader)