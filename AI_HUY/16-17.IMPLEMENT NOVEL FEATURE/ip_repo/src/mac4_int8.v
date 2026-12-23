`timescale 1ns/1ps
// Four-lane signed INT8 MAC reduction.
// Products are signed 16-bit; the sum is signed 32-bit.
module mac4_int8 (
    input  wire signed [7:0] x0, x1, x2, x3,
    input  wire signed [7:0] w0, w1, w2, w3,
    output wire signed [31:0] sum
);
    wire signed [15:0] p0 = x0 * w0;
    wire signed [15:0] p1 = x1 * w1;
    wire signed [15:0] p2 = x2 * w2;
    wire signed [15:0] p3 = x3 * w3;

    assign sum = {{16{p0[15]}},p0}
               + {{16{p1[15]}},p1}
               + {{16{p2[15]}},p2}
               + {{16{p3[15]}},p3};
endmodule
