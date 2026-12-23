`timescale 1ns / 1ps
module input_skewing
(
    input  wire              clk,
    input  wire              rst_n,
    input  wire              compute_en,
    input  wire signed [7:0] a0_in,
    input  wire signed [7:0] a1_in,
    input  wire signed [7:0] a2_in,
    input  wire signed [7:0] a3_in,
    input  wire signed [7:0] a4_in,
    input  wire signed [7:0] a5_in,
    input  wire signed [7:0] a6_in,
    input  wire signed [7:0] a7_in,
    output wire signed [7:0] a0_out,
    output wire signed [7:0] a1_out,
    output wire signed [7:0] a2_out,
    output wire signed [7:0] a3_out,
    output wire signed [7:0] a4_out,
    output wire signed [7:0] a5_out,
    output wire signed [7:0] a6_out,
    output wire signed [7:0] a7_out
);
    localparam NUM_ROWS = 8;
 
    // Gom port ngoai vao bus noi bo de duyet vong lap generate
    wire signed [7:0] a_in_bus  [0:NUM_ROWS-1];
    wire signed [7:0] a_out_bus [0:NUM_ROWS-1];
 
    assign a_in_bus[0] = a0_in; assign a_in_bus[1] = a1_in;
    assign a_in_bus[2] = a2_in; assign a_in_bus[3] = a3_in;
    assign a_in_bus[4] = a4_in; assign a_in_bus[5] = a5_in;
    assign a_in_bus[6] = a6_in; assign a_in_bus[7] = a7_in;
 
    assign a0_out = a_out_bus[0]; assign a1_out = a_out_bus[1];
    assign a2_out = a_out_bus[2]; assign a3_out = a_out_bus[3];
    assign a4_out = a_out_bus[4]; assign a5_out = a_out_bus[5];
    assign a6_out = a_out_bus[6]; assign a7_out = a_out_bus[7];
 
    // HANG 0: tre 0 chu ky - noi thang (giong het ban goc)
    assign a_out_bus[0] = a_in_bus[0];
 
    // HANG 1..7: tre i chu ky bang i Flip-Flop noi tiep
    genvar r;
    generate
        for (r = 1; r < NUM_ROWS; r = r + 1) begin : ROW_DELAY
            reg signed [7:0] dly [1:r];
            integer k;
            always @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                    for (k = 1; k <= r; k = k + 1)
                        dly[k] <= 8'sd0;
                end
                else if (compute_en) begin
                    dly[1] <= a_in_bus[r];
                    for (k = 2; k <= r; k = k + 1)
                        dly[k] <= dly[k-1];
                end
            end
            assign a_out_bus[r] = dly[r];
        end
    endgenerate
endmodule
 