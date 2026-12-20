`timescale 1ns/1ps
module systolic_array_4x4 (
    input clk, rst, weight_load, valid_in,
    input [31:0] weight_in, act_in,
    output [3:0] valid_out,
    output [127:0] psum_out
);
    // Tre hang 1, 2, 3 lan luot 1, 2, 3 nhip.
    reg [31:0] d1, d2, d3;
    reg [2:0] delay;
    always @(posedge clk) begin
        {d3,d2,d1} <= {d2,d1,act_in};
        delay <= (rst || weight_load) ? 0 : {delay[1:0],valid_in};
    end
    wire [31:0] left = {d3[31:24],d2[23:16],d1[15:8],act_in[7:0]};
    wire [3:0] ready = {delay,valid_in};

    wire [7:0] act [0:3][0:4], weight [0:4][0:3];
    wire valid [0:3][0:4];
    wire [31:0] psum [0:4][0:3];

    genvar r, c;
    for (r=0; r<4; r=r+1) begin : row
        assign act[r][0] = left[8*r +: 8];
        assign valid[r][0] = ready[r];
        assign weight[0][r] = weight_in[8*r +: 8];
        assign psum[0][r] = 0;
        assign psum_out[32*r +: 32] = psum[4][r];
        assign valid_out[r] = valid[3][r+1];

        // act va valid sang phai, weight va psum xuong duoi.
        for (c=0; c<4; c=c+1) begin : col
            systolic_1_pe pe (
                .clk(clk), .rst(rst), .weight_load(weight_load),
                .act_in(act[r][c]), .act_out(act[r][c+1]),
                .valid_in(valid[r][c]), .valid_out(valid[r][c+1]),
                .weight_in(weight[r][c]), .weight_out(weight[r+1][c]),
                .psum_in(psum[r][c]), .psum_out(psum[r+1][c])
            );
        end
    end
endmodule
