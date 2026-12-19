`timescale 1ns / 1ps
module systolic_array_4x4 (
    input wire clk, rst, weight_load, valid_in,
    input wire [31:0] weight_in, act_in,
    output wire [3:0] valid_out,
    output wire [127:0] psum_out
);
    // Byte thap nhat ung voi cot 0 cua B hoac phan tu 0 cua hang A.
    wire signed [7:0] weight [0:4][0:3];
    wire signed [7:0] act [0:3][0:4];
    wire signed [31:0] psum [0:4][0:3];
    wire valid [0:3][0:4];

    // Tre hang 0, 1, 2, 3 lan luot 0, 1, 2, 3 chu ky.
    reg [31:0] d1, d2, d3;
    reg [2:0] delay_valid;
    always @(posedge clk) begin
        if (rst || weight_load) begin
            d1 <= 0;
            d2 <= 0;
            d3 <= 0;
            delay_valid <= 0;
        end else begin
            d1 <= act_in;
            d2 <= d1;
            d3 <= d2;
            delay_valid <= {delay_valid[1:0], valid_in};
        end
    end

    assign act[0][0] = act_in[7:0];
    assign act[1][0] = d1[15:8];
    assign act[2][0] = d2[23:16];
    assign act[3][0] = d3[31:24];
    assign valid[0][0] = valid_in;
    assign valid[1][0] = delay_valid[0];
    assign valid[2][0] = delay_valid[1];
    assign valid[3][0] = delay_valid[2];

    genvar r, c;
    generate
        for (c = 0; c < 4; c = c + 1) begin : col
            assign weight[0][c] = weight_in[8*c +: 8];
            assign psum[0][c] = 0;
            // Moi cot tra ket qua rieng o day mang.
            assign psum_out[32*c +: 32] = psum[4][c];
            assign valid_out[c] = valid[3][c+1];

            for (r = 0; r < 4; r = r + 1) begin : row
                systolic_1_pe pe (
                    .clk(clk), .rst(rst), .weight_load(weight_load),
                    .weight_in(weight[r][c]), .weight_out(weight[r+1][c]),
                    .act_in(act[r][c]), .act_out(act[r][c+1]),
                    .valid_in(valid[r][c]), .valid_out(valid[r][c+1]),
                    .psum_in(psum[r][c]), .psum_out(psum[r+1][c])
                );
            end
        end
    endgenerate
endmodule
