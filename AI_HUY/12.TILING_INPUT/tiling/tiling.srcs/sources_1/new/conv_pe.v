`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module conv_pe (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        in_valid,
    input  wire signed [7:0] win_00, win_01, win_02,
    input  wire signed [7:0] win_10, win_11, win_12,
    input  wire signed [7:0] win_20, win_21, win_22,
    input  wire signed [7:0] k00, k01, k02,
    input  wire signed [7:0] k10, k11, k12,
    input  wire signed [7:0] k20, k21, k22,
    output reg         out_valid,
    output reg signed [31:0] conv_out
);
    wire signed [15:0] p00 = win_00 * k00;
    wire signed [15:0] p01 = win_01 * k01;
    wire signed [15:0] p02 = win_02 * k02;

    wire signed [15:0] p10 = win_10 * k10;
    wire signed [15:0] p11 = win_11 * k11;
    wire signed [15:0] p12 = win_12 * k12;

    wire signed [15:0] p20 = win_20 * k20;
    wire signed [15:0] p21 = win_21 * k21;
    wire signed [15:0] p22 = win_22 * k22;

    // SỬA LỖI: Ep kieu $signed() sang 32-bit truoc khi cong de tranh tran so INT16
    wire signed [31:0] sum_result = $signed(p00) + $signed(p01) + $signed(p02) +
                                    $signed(p10) + $signed(p11) + $signed(p12) +
                                    $signed(p20) + $signed(p21) + $signed(p22);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_valid <= 1'b0;
            conv_out  <= 32'sd0;
        end else begin
            out_valid <= in_valid;
            conv_out  <= in_valid ? sum_result : 32'sd0;
        end
    end
endmodule