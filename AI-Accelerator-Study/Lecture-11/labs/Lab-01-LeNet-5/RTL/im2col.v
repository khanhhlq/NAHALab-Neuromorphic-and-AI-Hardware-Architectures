`timescale 1ns/1ps
// k = channel*25 + ky*5 + kx. IFMap is stored in CHW order.
module im2col(
    input conv2,
    input [4:0] row, col,
    input [7:0] k,
    output [10:0] addr,
    output valid
);
    wire [2:0] channel = k / 25;
    wire [4:0] offset = k % 25;
    wire [5:0] y = row + offset / 5;
    wire [5:0] x = col + offset % 5;

    // Conv1: virtual 2-pixel border. Conv2: six 14x14 channels.
    wire inside_image = y>=2 && y<30 && x>=2 && x<30;
    assign valid = conv2 ? k<150 : k<25 && inside_image;
    assign addr = !valid ? 0 : conv2 ? channel*196 + y*14 + x
                                      : (y-2)*28 + (x-2);
endmodule
