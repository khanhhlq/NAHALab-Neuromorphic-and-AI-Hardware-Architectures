`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module pe
(
    input  wire                     clk,
    input  wire                     rst_n,
    input  wire                     load_w,
    input  wire                     compute_en,
    input  wire signed [7:0]        a_in,
    input  wire signed [7:0]        w_in,
    input  wire signed [31:0]       psum_in,
    output reg  signed [7:0]        a_out,
    output reg  signed [7:0]        w_out,
    output reg  signed [31:0]       psum_out
);
    // Thanh ghi lưu Weight
    reg signed [7:0] weight_reg;
    wire signed [15:0] mult_result;
    assign mult_result = a_in * weight_reg;
    // Weight Preload & Shift
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            weight_reg <= 8'sd0;
            w_out      <= 8'sd0;
        end
        else if (load_w) begin
            weight_reg <= w_in;
            w_out      <= w_in;
        end
    end
    // MAC & Dịch truyền dữ liệu
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_out    <= 8'sd0;
            psum_out <= 32'sd0;
        end
        else begin
            a_out <= a_in;
            // MAC khi có tín hiệu compute_en
            if (compute_en)
                psum_out <= psum_in + mult_result; 
            else
                psum_out <= psum_in;              
        end
    end
endmodule
