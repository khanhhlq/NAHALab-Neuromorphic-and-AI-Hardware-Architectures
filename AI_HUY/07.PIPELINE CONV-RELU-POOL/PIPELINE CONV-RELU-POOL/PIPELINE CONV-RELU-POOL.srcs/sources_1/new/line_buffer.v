`timescale 1ns / 1ps
/////////////////////////
module line_buffer #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH      = 6
) (
    input  wire                  clk,
    input  wire                  rst_n,
    input  wire                  shift_en,
    input  wire [DATA_WIDTH-1:0] din,
    output wire [DATA_WIDTH-1:0] dout
);
    reg [DATA_WIDTH-1:0] shift_reg [0:DEPTH-1];
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < DEPTH; i = i + 1) begin
                shift_reg[i] <= {DATA_WIDTH{1'b0}};
            end
        end else if (shift_en) begin
            shift_reg[0] <= din;
            for (i = 1; i < DEPTH; i = i + 1) begin
                shift_reg[i] <= shift_reg[i-1];
            end
        end
    end
    assign dout = shift_reg[DEPTH-1];
endmodule