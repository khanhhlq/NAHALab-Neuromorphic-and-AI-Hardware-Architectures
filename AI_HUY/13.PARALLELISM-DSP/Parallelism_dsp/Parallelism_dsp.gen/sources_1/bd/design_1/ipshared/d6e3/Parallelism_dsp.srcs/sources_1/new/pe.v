`timescale 1ns / 1ps
(* use_dsp = "yes" *)
module pe
(
    input  wire                      clk,
    input  wire                      rst_n,
    input  wire                      load_w,
    input  wire                      compute_en,
    input  wire signed [7:0]         a_in,
    input  wire signed [7:0]         w_in,
    input  wire signed [31:0]        psum_in,
    output reg  signed [7:0]         a_out,
    output reg  signed [7:0]         w_out,
    output reg  signed [31:0]        psum_out
);
    reg signed [7:0] weight_reg;
    wire signed [15:0] mult_result;

    assign mult_result = a_in * weight_reg;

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

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_out    <= 8'sd0;
            psum_out <= 32'sd0;
        end
        else if (compute_en) begin
            a_out    <= a_in;
            psum_out <= psum_in + mult_result;
        end
        else begin
            a_out    <= 8'sd0;
            psum_out <= 32'sd0;
        end
    end
endmodule