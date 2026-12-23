`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module input_skewing
(
    input  wire                     clk,
    input  wire                     rst_n,
    input  wire                     compute_en,
    input  wire signed [7:0]        a0_in,
    input  wire signed [7:0]        a1_in,
    input  wire signed [7:0]        a2_in,
    input  wire signed [7:0]        a3_in,
    output wire signed [7:0]        a0_out,
    output wire signed [7:0]        a1_out,
    output wire signed [7:0]        a2_out,
    output wire signed [7:0]        a3_out
);
    // HÀNG 0: Trễ 0 chu kỳ (Kết nối trực tiếp)
    assign a0_out = a0_in;
    // HÀNG 1: Trễ 1 chu kỳ (1 Flip-Flop)
    reg signed [7:0] row1_d1;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            row1_d1 <= 8'sd0;
        else if (compute_en)
            row1_d1 <= a1_in;
    end
    assign a1_out = row1_d1;
    // HÀNG 2: Trễ 2 chu kỳ 
    reg signed [7:0] row2_d1;
    reg signed [7:0] row2_d2;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            row2_d1 <= 8'sd0;
            row2_d2 <= 8'sd0;
        end
        else if (compute_en) begin
            row2_d1 <= a2_in;
            row2_d2 <= row2_d1;
        end
    end
    assign a2_out = row2_d2;
    // HÀNG 3: Trễ 3 chu kỳ (3 Flip-Flops)
    reg signed [7:0] row3_d1;
    reg signed [7:0] row3_d2;
    reg signed [7:0] row3_d3;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            row3_d1 <= 8'sd0;
            row3_d2 <= 8'sd0;
            row3_d3 <= 8'sd0;
        end
        else if (compute_en) begin
            row3_d1 <= a3_in;
            row3_d2 <= row3_d1;
            row3_d3 <= row3_d2;
        end
    end
    assign a3_out = row3_d3;
endmodule