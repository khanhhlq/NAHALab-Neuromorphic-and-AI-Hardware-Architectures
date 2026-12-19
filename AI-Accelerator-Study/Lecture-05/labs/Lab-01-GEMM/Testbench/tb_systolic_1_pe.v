`timescale 1ns / 1ps
module tb_systolic_1_pe;
    reg clk = 0;
    reg rst = 1;
    reg weight_load = 0, valid_in = 0;
    reg signed [7:0] weight_in = 0, act_in = 0;
    reg signed [31:0] psum_in = 0;
    wire valid_out;
    wire signed [7:0] act_out;
    wire signed [31:0] psum_out;

    systolic_1_pe dut (
        .clk(clk), .rst(rst),
        .weight_load(weight_load), .weight_in(weight_in),
        .valid_in(valid_in), .act_in(act_in), .psum_in(psum_in),
        .valid_out(valid_out), .act_out(act_out), .psum_out(psum_out)
    );

    always #5 clk = ~clk;

    initial begin
        @(negedge clk);
        rst = 0;
        weight_load = 1;
        weight_in = 8'sd2;
        // MAC output: 5.
        @(negedge clk);
        weight_load = 0;
        weight_in = 0;
        valid_in = 1;
        act_in = 8'sd2;
        psum_in = 32'sd1;

        // MAC output: -2.
        @(negedge clk);
        act_in = -8'sd3;
        psum_in = 32'sd4;

        @(negedge clk);
        valid_in = 0;
        @(negedge clk);
        $finish;
    end
endmodule
