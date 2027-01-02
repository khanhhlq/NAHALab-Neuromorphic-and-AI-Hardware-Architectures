module systolic_1_pe (
    input clk, rst, weight_load, valid_in,
    input signed [7:0] weight_in,
    input [7:0] act_in,
    input signed [31:0] psum_in,
    output reg signed [7:0] weight_out,
    output reg [7:0] act_out,
    output reg signed [31:0] psum_out,
    output reg valid_out
);
    // Zero-extend UINT8 before signed multiplication.
    wire signed [8:0] activation = {1'b0, act_in};

    always @(posedge clk) begin
        valid_out <= !rst && !weight_load && valid_in;
        if (rst)
            {weight_out, act_out, psum_out} <= 0;
        else if (weight_load)
            weight_out <= weight_in;
        else if (valid_in) begin
            act_out <= act_in;
            psum_out <= psum_in + activation * weight_out;
        end
    end
endmodule
