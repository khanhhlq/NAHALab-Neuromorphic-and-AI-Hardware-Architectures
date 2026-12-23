`ifndef LENET5_PARAM_VH
`define LENET5_PARAM_VH

// Bit-width configurations
parameter integer DATA_WIDTH         = 8;        // INT8 Data & Weights
parameter integer ACC_WIDTH          = 32;       // INT32 Accumulator

// Image dimensions
parameter integer IMG_WIDTH          = 32;
parameter integer IMG_HEIGHT         = 32;
parameter integer IMG_PIXELS         = 1024;     // 32x32

// Quantization Shift Amounts (Đồng bộ chuẩn xác từ Python)
parameter integer SHIFT_CONV1        = 12;
parameter integer SHIFT_CONV2        = 15;
parameter integer SHIFT_FC1          = 16;
parameter integer SHIFT_FC2          = 14;
parameter integer SHIFT_FC3          = 14;

// ROM & Memory configurations
parameter integer TOTAL_WEIGHT_BYTES = 61706;    // 61,470 Weights + 236 Biases
parameter integer ADDR_WIDTH         = 16;       // 2^16 = 65,536 > 61,706

`endif