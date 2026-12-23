import numpy as np
import matplotlib.pyplot as plt # drawing library
# THÔNG SỐ PHẦN CỨNG (ZYNQ ZC706)
BANDWIDTH = 5.33      
PEAK_PERF = 360.0     
oi_crit = PEAK_PERF / BANDWIDTH
# Công thức: OI = FLOPs / Memory_Bytes (Input + Output + Weights)
# 1 phần tử FP32 = 4 Bytes
layers = {
    'Conv1': {
        'flops': 235200, 
        # In: 32x32x1, Out: 28x28x6, Weights: 156
        'bytes': (1024 + 4704 + 156) * 4 
    },
    'Conv2': {
        'flops': 480000, 
        # In: 14x14x6, Out: 10x10x16, Weights: 2416
        'bytes': (1176 + 1600 + 2416) * 4 
    },
    'FC1': {
        'flops': 96000,  
        # In: 400, Out: 120, Weights: 48120
        'bytes': (400 + 120 + 48120) * 4 
    },
    'FC2': {
        'flops': 20160,  
        # In: 120, Out: 84, Weights: 10164
        'bytes': (120 + 84 + 10164) * 4 
    },
    'FC3': {
        'flops': 1680,   
        # In: 84, Out: 10, Weights: 850
        'bytes': (84 + 10 + 850) * 4 
    }
}
plt.figure(figsize=(10, 6))
x_oi = np.logspace(-2, 3, 500)
y_roof = np.minimum(PEAK_PERF, x_oi * BANDWIDTH)
plt.plot(x_oi, y_roof, color='blue', linewidth=2.5, label='Hardware Limit (ZC706)')
# Vẽ đường nét đứt biểu diễn các giới hạn
plt.axvline(x=oi_crit, color='gray', linestyle='--', alpha=0.7)
plt.text(oi_crit * 1.1, PEAK_PERF / 10, f'Knee Point: {oi_crit:.1f} FLOP/Byte', color='gray', rotation=90)
plt.axhline(y=PEAK_PERF, color='red', linestyle='--', alpha=0.3)
plt.text(0.012, PEAK_PERF * 1.1, f'Peak Compute: {PEAK_PERF} GFLOPs/s', color='red')
# Tính toán vị trí và vẽ từng layer lên đường Roofline
colors = ['purple', 'orange', 'green', 'red', 'brown']
for (name, data), color in zip(layers.items(), colors):
    oi = data['flops'] / data['bytes']
    # Đặt layer nằm ngay trên đường "trần" nhà để biểu diễn hiệu năng tối đa lý thuyết đạt được
    attainable_perf = min(PEAK_PERF, oi * BANDWIDTH)
    
    plt.scatter(oi, attainable_perf, color=color, s=100, zorder=5, edgecolor='black', label=f'{name} (OI: {oi:.2f})')

# Cấu hình biểu đồ (Scale logarit cho cả 2 trục)
plt.xscale('log')
plt.yscale('log')

plt.title('Roofline Model for LeNet-5 on Xilinx ZC706 (FP32)', fontsize=14, fontweight='bold')
plt.xlabel('Operational Intensity (FLOPs / Byte)', fontsize=12)
plt.ylabel('Attainable Performance (GFLOPs / s)', fontsize=12)
plt.grid(True, which="both", ls="--", alpha=0.5)
plt.legend(loc='lower right', fontsize=10)

# Giới hạn trục để nhìn đẹp hơn
plt.xlim(0.01, 1000)
plt.ylim(0.1, PEAK_PERF * 5)

plt.tight_layout()
plt.show()