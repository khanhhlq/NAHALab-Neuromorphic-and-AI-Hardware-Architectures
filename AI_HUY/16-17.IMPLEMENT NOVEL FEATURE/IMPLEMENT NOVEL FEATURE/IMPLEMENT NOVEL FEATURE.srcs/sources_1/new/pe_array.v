`timescale 1ns/1ps
//==============================================================================
// pe_array : mang 9 MAC INT8 (signed), 2 tang pipeline, do tre co dinh = 2.
//
//  mode_sel = 0  (DW) : sum0 = sum_{i=0..8} x[i]*w[i]          sum1 = 0
//  mode_sel = 1  (PW) : sum0 = sum_{i=0..3} x[i]*w[i]          (output channel A)
//                       sum1 = sum_{i=0..3} x[i]*w[i+4]        (output channel B)
//                       lane 4..7 dung lai x[0..3]; lane 8 tat.
//
//  x_flat/w_flat : 9 x INT8, lane i o [i*8 +: 8].
//  Tag (mode/dia chi ghi) di cung du lieu qua pipeline -> khong lech pha.
//  Tang 1: thanh ghi tich 16 bit (map vao DSP48E2 + thanh ghi)
//  Tang 2: cay cong 32 bit
//==============================================================================
module pe_array #(
    parameter TAG_W = 9
) (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    mode_sel,
    input  wire                    in_valid,
    input  wire [TAG_W-1:0]        in_tag,
    input  wire [71:0]             x_flat,
    input  wire [71:0]             w_flat,
    output reg                     out_valid,
    output reg  [TAG_W-1:0]        out_tag,
    output reg  signed [31:0]      sum0,
    output reg  signed [31:0]      sum1
);
    // ---- Tang 1: 9 phep nhan ------------------------------------------------
    wire [143:0] p_flat;
    genvar i;
    generate
        for (i = 0; i < 9; i = i + 1) begin : g_mul
            localparam J = (i >= 4 && i < 8) ? (i - 4) : i;   // lane PW dung lai x[0..3]
            wire signed [7:0]  xi = (mode_sel && (i >= 4) && (i < 8)) ? x_flat[J*8 +: 8]
                                                                       : x_flat[i*8 +: 8];
            wire signed [7:0]  wi = w_flat[i*8 +: 8];
            wire signed [15:0] pm = xi * wi;
            reg  signed [15:0] pr;
            always @(posedge clk)
                pr <= (mode_sel && (i == 8)) ? 16'sd0 : pm;
            assign p_flat[i*16 +: 16] = pr;
        end
    endgenerate
 
    reg              v1, m1;
    reg [TAG_W-1:0]  t1;
    always @(posedge clk) begin
        if (!rst_n) v1 <= 1'b0;
        else        v1 <= in_valid;
        m1 <= mode_sel;
        t1 <= in_tag;
    end
 
    // ---- Tang 2: cay cong ---------------------------------------------------
    wire signed [15:0] p0 = p_flat[0*16 +: 16];
    wire signed [15:0] p1 = p_flat[1*16 +: 16];
    wire signed [15:0] p2 = p_flat[2*16 +: 16];
    wire signed [15:0] p3 = p_flat[3*16 +: 16];
    wire signed [15:0] p4 = p_flat[4*16 +: 16];
    wire signed [15:0] p5 = p_flat[5*16 +: 16];
    wire signed [15:0] p6 = p_flat[6*16 +: 16];
    wire signed [15:0] p7 = p_flat[7*16 +: 16];
    wire signed [15:0] p8 = p_flat[8*16 +: 16];
 
    wire signed [31:0] s03 = p0 + p1 + p2 + p3;
    wire signed [31:0] s47 = p4 + p5 + p6 + p7;
    wire signed [31:0] s8  = p8;
 
    always @(posedge clk) begin
        if (!rst_n) out_valid <= 1'b0;
        else        out_valid <= v1;
        out_tag <= t1;
        if (m1) begin
            sum0 <= s03;
            sum1 <= s47;
        end else begin
            sum0 <= s03 + s47 + s8;
            sum1 <= 32'sd0;
        end
    end
endmodule