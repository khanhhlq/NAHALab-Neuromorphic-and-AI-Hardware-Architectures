module systolic_pe (
    input  wire               clk,
    input  wire               rst,
    input  wire               weight_load,
    input  wire signed [7:0]  weight_in,
    input  wire               valid_in,
    input  wire signed [7:0]  act_in,
    input  wire signed [31:0] psum_in,

    output reg                valid_out,
    output reg  signed [7:0]  act_out,
    output reg  signed [31:0] psum_out
);

    reg  signed [7:0]  weight_reg;
    wire signed [15:0] product;
    wire signed [31:0] product_ext;

    assign product     = act_in * weight_reg;
    assign product_ext = {{16{product[15]}}, product};

    always @(posedge clk) begin
        if (rst) begin
            weight_reg <= 8'sd0;
            valid_out  <= 1'b0;
            act_out    <= 8'sd0;
            psum_out   <= 32'sd0;
        end else begin
            valid_out <= valid_in && !weight_load;

            if (weight_load) begin
                weight_reg <= weight_in;
            end else if (valid_in) begin
                act_out  <= act_in;
                psum_out <= psum_in + product_ext;
            end
        end
    end

endmodule