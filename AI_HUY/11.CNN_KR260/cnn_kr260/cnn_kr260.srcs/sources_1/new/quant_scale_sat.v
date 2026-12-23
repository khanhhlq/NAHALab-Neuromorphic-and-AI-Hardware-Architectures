`timescale 1ns / 1ps
`include "lenet5_param.vh"

module quant_scale_sat #(
    parameter SHIFT_AMOUNT = 12,
    parameter USE_RELU     = 1  // 1: ReLU (0..127), 0: Bypass/Signed (-128..127)
)(
    input  wire signed [ACC_WIDTH-1:0]  acc_in,
    output reg  signed [DATA_WIDTH-1:0] data_out
);
    // Shift phải bảo toàn dấu
    wire signed [ACC_WIDTH-1:0] shifted_acc = acc_in >>> SHIFT_AMOUNT;

    // Dùng generate-if để tối ưu hóa tĩnh lúc Synthesis
    generate
        if (USE_RELU == 1) begin : GEN_RELU
            always @(*) begin
                if (shifted_acc < 32'sd0)
                    data_out = 8'sd0;
                else if (shifted_acc > 32'sd127)
                    data_out = 8'sd127;
                else
                    data_out = shifted_acc[DATA_WIDTH-1:0];
            end
        end else begin : GEN_SIGNED_SAT
            always @(*) begin
                if (shifted_acc > 32'sd127)
                    data_out = 8'sd127;
                else if (shifted_acc < -32'sd128)
                    data_out = -8'sd128;
                else
                    data_out = shifted_acc[DATA_WIDTH-1:0];
            end
        end
    endgenerate

endmodule