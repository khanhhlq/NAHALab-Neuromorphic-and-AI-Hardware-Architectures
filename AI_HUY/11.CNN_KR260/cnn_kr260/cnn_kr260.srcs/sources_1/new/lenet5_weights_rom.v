`timescale 1ns / 1ps
`include "lenet5_param.vh"
module lenet5_weights_rom (
    input  wire                    clk,
    input  wire [ADDR_WIDTH-1:0]   addr,
    output reg  signed [DATA_WIDTH-1:0] dout
);
    // Khởi tạo mảng BRAM chứa 61,706 Bytes
    reg signed [DATA_WIDTH-1:0] rom [0:TOTAL_WEIGHT_BYTES-1];
    // Nạp dữ liệu weights & biases thu được từ Python
    initial begin
        $readmemh("lenet5_weights.mem", rom); 
        // Lưu ý: Nếu dùng IP Block Memory Generator của Vivado thì import file .coe trực tiếp trong giao diện GUI.
    end
    // Truy xuất bộ nhớ đồng bộ xung nhịp
    always @(posedge clk) begin
        dout <= rom[addr];
    end
endmodule
