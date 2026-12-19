`timescale 1ns / 1ps
module systolic_array_4x4 (
    input wire clk, rst, weight_load, valid_in,
    input wire [31:0] weight_in, act_in,
    output wire [3:0] valid_out,
    output wire [127:0] psum_out
);
    // Day [hang][cot]. Chi so 4 la dau ra sau PE cuoi.
    wire signed  [7:0] act    [0:3][0:4];
    wire               valid  [0:3][0:4];
    wire signed  [7:0] weight [0:4][0:3];
    wire signed [31:0] psum   [0:4][0:3];

    // Hang 0 dung ngay A. Hang 1, 2, 3 cho 1, 2, 3 clock.
    reg [31:0] d1, d2, d3;
    reg v1, v2, v3;
    always @(posedge clk) begin
        d1 <= act_in;
        d2 <= d1;
        d3 <= d2;
        if (rst || weight_load)
            {v3, v2, v1} <= 0;
        else
            {v3, v2, v1} <= {v2, v1, valid_in};
    end

    assign act[0][0] = act_in[7:0];  assign valid[0][0] = valid_in;
    assign act[1][0] = d1[15:8];     assign valid[1][0] = v1;
    assign act[2][0] = d2[23:16];    assign valid[2][0] = v2;
    assign act[3][0] = d3[31:24];    assign valid[3][0] = v3;

    genvar r, c;
    generate
        for (c = 0; c < 4; c = c + 1) begin : col
            // Dinh cot: nap 1 byte cua B, bat dau tong tu 0.
            assign weight[0][c] = weight_in[8*c +: 8];
            assign psum[0][c] = 0;

            for (r = 0; r < 4; r = r + 1) begin : row
                systolic_1_pe pe (
                    .clk(clk), .rst(rst), .weight_load(weight_load),
                    .act_in(act[r][c]),       .act_out(act[r][c+1]),
                    .valid_in(valid[r][c]),   .valid_out(valid[r][c+1]),
                    .weight_in(weight[r][c]), .weight_out(weight[r+1][c]),
                    .psum_in(psum[r][c]),     .psum_out(psum[r+1][c])
                );
            end

            // Day cot: chi doc ket qua khi valid_out[c] = 1.
            assign psum_out[32*c +: 32] = psum[4][c];
            assign valid_out[c] = valid[3][c+1];
        end
    endgenerate
endmodule
