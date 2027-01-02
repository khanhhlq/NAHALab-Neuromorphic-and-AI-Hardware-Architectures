`timescale 1ns/1ps
// k = channel*25 + ky*5 + kx. Conv1 dung luoi ao 32x32 co vien 2 pixel.
module im2col(
    input conv2,
    input [4:0] row, col,
    input [7:0] k,
    output [10:0] addr, offset,
    output valid
);
    wire [2:0] channel = k / 25;
    wire [4:0] pos = k % 25;
    wire [2:0] ky = pos / 5;
    wire [2:0] kx = pos % 5;

    // LOAD luu offset theo k. CALC chi thay doi goc cua so.
    assign valid = k < (conv2 ? 150 : 25);
    assign offset = conv2 ? channel*196 + ky*14 + kx : ky*32 + kx;
    assign addr = conv2 ? row*14 + col : {1'b0, row, col};
endmodule
