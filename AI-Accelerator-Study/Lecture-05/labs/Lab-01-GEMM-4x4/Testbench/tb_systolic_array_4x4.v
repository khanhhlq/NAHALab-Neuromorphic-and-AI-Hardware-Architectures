`timescale 1ns / 1ps
module tb_systolic_array_4x4;
    reg clk = 0, rst = 1, weight_load = 0, valid_in = 0;
    reg [31:0] weight_in = 0, act_in = 0;
    wire [3:0] valid_out;
    wire [127:0] psum_out;
    wire signed [31:0] col0, col1, col2, col3;
    assign {col3, col2, col1, col0} = psum_out;

    systolic_array_4x4 dut (
        .clk(clk), .rst(rst), .weight_load(weight_load),
        .weight_in(weight_in), .valid_in(valid_in), .act_in(act_in),
        .valid_out(valid_out), .psum_out(psum_out)
    );
    always #5 clk = ~clk;

    // Viet tung hang theo thu tu cot 0, 1, 2, 3.
    function [31:0] pack_row;
        input [7:0] a, b, c, d;
        pack_row = {d, c, b, a};
    endfunction

    initial begin
        // Nap B tu duoi len.
        @(negedge clk);
        rst = 0;
        weight_load = 1;
        weight_in = pack_row(4, 2, 1, 0);
        @(negedge clk); weight_in = pack_row(3, 1, 0, 1);
        @(negedge clk); weight_in = pack_row(2, 1, 0, 1);
        @(negedge clk); weight_in = pack_row(1, 2, 1, 0);

        // Cap A tu tren xuong.
        @(negedge clk);
        weight_load = 0;
        weight_in = 0;
        valid_in = 1;
        act_in = pack_row(1, 2, 4, 5);
        @(negedge clk); act_in = pack_row(2, 3, 5, 6);
        @(negedge clk); act_in = pack_row(4, 5, 7, 8);
        @(negedge clk); act_in = pack_row(5, 6, 8, 9);

        @(negedge clk);
        valid_in = 0;
        act_in = 0;
        repeat (7) @(negedge clk); // Thu ket qua va cho valid_out ve 0.
        $finish;
    end
endmodule
