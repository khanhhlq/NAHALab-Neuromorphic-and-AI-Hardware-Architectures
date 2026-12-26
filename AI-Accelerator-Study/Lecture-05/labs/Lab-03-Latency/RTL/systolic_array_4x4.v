`timescale 1ns/1ps

module systolic_array_4x4 (
    input clk, rst, weight_load, valid_in,
    input [31:0] weight_in, act_in,
    output [3:0] valid_out,
    output [127:0] psum_out
);
    wire [7:0] act [0:3][0:4], weight [0:4][0:3];
    wire valid [0:3][0:4];
    wire [31:0] psum [0:4][0:3];

    // Hang 0 dung valid_in. Hang 1, 2, 3 lay bit da tre.
    reg [2:0] valid_delay;
    always @(posedge clk)
        valid_delay <= (rst || weight_load) ? 3'b000 : {valid_delay[1:0], valid_in};
    wire [3:0] row_valid = {valid_delay, valid_in};

    genvar r, c;
    for (c=0; c<4; c=c+1) begin : column_io
        // Mot byte weight vao dinh cot, ket qua ra day cot.
        assign weight[0][c] = weight_in[8*c +: 8];
        assign psum[0][c] = 32'd0;
        assign psum_out[32*c +: 32] = psum[4][c];
        assign valid_out[c] = valid[3][c+1];
    end
    for (r=0; r<4; r=r+1) begin : row
        wire [7:0] act_byte = act_in[8*r +: 8];
        assign valid[r][0] = row_valid[r];
        if (r == 0) begin : direct
            assign act[r][0] = act_byte;
        end else begin : skew
            // Dich mot byte moi nhip. Lay byte cu nhat sau r nhip.
            reg [8*r-1:0] act_delay;
            always @(posedge clk)
                act_delay <= (act_delay << 8) | act_byte;
            assign act[r][0] = act_delay[8*r-1 -: 8];
        end

        // act/valid sang phai. weight/psum xuong duoi.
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
