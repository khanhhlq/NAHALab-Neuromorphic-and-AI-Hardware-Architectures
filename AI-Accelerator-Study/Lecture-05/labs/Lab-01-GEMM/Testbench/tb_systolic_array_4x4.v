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

    initial begin
        // Nap B tu hang 3 den hang 0. Cot 0 o ben phai.
        @(negedge clk);
        rst = 0;
        weight_load = 1;
        weight_in = {8'd0, 8'd1, 8'd2, 8'd4};
        @(negedge clk); weight_in = {8'd1, 8'd0, 8'd1, 8'd3};
        @(negedge clk); weight_in = {8'd1, 8'd0, 8'd1, 8'd2};
        @(negedge clk); weight_in = {8'd0, 8'd1, 8'd2, 8'd1};

        // Moi chu ky cap mot hang A. Mang tu can tre.
        @(negedge clk);
        weight_load = 0;
        weight_in = 0;
        valid_in = 1;
        act_in = {8'd5, 8'd4, 8'd2, 8'd1};
        @(negedge clk); act_in = {8'd6, 8'd5, 8'd3, 8'd2};
        @(negedge clk); act_in = {8'd8, 8'd7, 8'd5, 8'd4};
        @(negedge clk); act_in = {8'd9, 8'd8, 8'd6, 8'd5};

        // Thu het ket qua, sau do valid_out ve 0.
        @(negedge clk);
        valid_in = 0;
        act_in = 0;
        repeat (7) @(negedge clk);
        $finish;
    end
endmodule
