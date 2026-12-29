module systolic_1_pe (
    input clk, rst, weight_load, valid_in,
    input signed [7:0] weight_in, act_in,
    input signed [31:0] psum_in,
    output reg signed [7:0] weight_out, act_out,
    output reg signed [31:0] psum_out,
    output reg valid_out
);
    always @(posedge clk) begin
        valid_out <= !rst && !weight_load && valid_in;
        if (rst)
            {weight_out, act_out, psum_out} <= 0;
        else if (weight_load)
            weight_out <= weight_in;
        else if (valid_in) begin
            act_out <= act_in;
            psum_out <= psum_in + act_in * weight_out;
        end
    end
endmodule
