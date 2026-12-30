`timescale 1ns/1ps
module relu(
    input clk, rst,
    input signed [31:0] in_data,
    input in_valid,
    output in_ready,
    output reg signed [31:0] out_data,
    output reg out_valid,
    input out_ready
);
    assign in_ready = !out_valid || out_ready;

    always @(posedge clk) begin
        if(rst) begin
            out_data <= 0;
            out_valid <= 0;
        end else if(in_ready) begin
            out_valid <= in_valid;
            if(in_valid)
                out_data <= in_data[31] ? 0 : in_data;
        end
    end
endmodule
