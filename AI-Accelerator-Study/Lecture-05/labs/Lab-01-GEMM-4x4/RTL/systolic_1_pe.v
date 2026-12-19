module systolic_1_pe (
    input  wire               clk,
    input  wire               rst,
    input  wire               weight_load,
    input  wire signed [7:0]  weight_in,
    input  wire               valid_in,
    input  wire signed [7:0]  act_in,
    input  wire signed [31:0] psum_in,

    output reg                valid_out,
    output reg  signed [7:0]  act_out,
    output reg  signed [31:0] psum_out,
    output reg  signed [7:0]  weight_out
);

    // Nap: dich weight xuong. Tinh: gui act sang phai, psum xuong duoi.
    always @(posedge clk) begin
        if (rst) begin
            weight_out <= 0;
            valid_out  <= 0;
            act_out    <= 0;
            psum_out   <= 0;
        end else if (weight_load) begin
            weight_out <= weight_in;
            valid_out  <= 0;
        end else begin
            valid_out <= valid_in;
            if (valid_in) begin
                act_out  <= act_in;
                psum_out <= psum_in + act_in * weight_out;
            end
        end
    end
endmodule
