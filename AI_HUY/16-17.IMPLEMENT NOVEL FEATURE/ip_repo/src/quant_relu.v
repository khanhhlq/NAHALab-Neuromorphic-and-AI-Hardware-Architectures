`timescale 1ns/1ps
//==============================================================================
// quant_relu : INT32 -> INT8, 1 tang thanh ghi (do tre = 1).
//   USE_SCALE = 0 : dout = clamp(din >>> Q_SHIFT, 0, 127)      (giong baseline)
//   USE_SCALE = 1 : dout = clamp((din * scale) >>> Q_SHIFT, 0, 127)
//                   scale la so khong dau SCALE_W bit (scale=1 cho ket qua nhu tren)
// Dich phai SO HOC (khong lam tron), ReLU, bao hoa duong tai 127.
//==============================================================================
module quant_relu #(
    parameter Q_SHIFT   = 3,
    parameter USE_SCALE = 0,
    parameter SCALE_W   = 16,
    parameter TAG_W     = 9
) (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    in_valid,
    input  wire [TAG_W-1:0]        in_tag,
    input  wire signed [31:0]      din,
    input  wire [SCALE_W-1:0]      scale,
    output reg                     out_valid,
    output reg  [TAG_W-1:0]        out_tag,
    output reg  signed [7:0]       dout
);
    wire signed [47:0] scaled;
    generate
        if (USE_SCALE != 0) begin : g_scale
            wire signed [SCALE_W:0] s_signed = {1'b0, scale};
            assign scaled = din * s_signed;
        end else begin : g_noscale
            assign scaled = {{16{din[31]}}, din};
        end
    endgenerate
 
    wire signed [47:0] shifted = scaled >>> Q_SHIFT;
 
    always @(posedge clk) begin
        if (!rst_n) out_valid <= 1'b0;
        else        out_valid <= in_valid;
        out_tag <= in_tag;
        if (shifted < 0)        dout <= 8'sd0;
        else if (shifted > 127) dout <= 8'sd127;
        else                    dout <= shifted[7:0];
    end
endmodule