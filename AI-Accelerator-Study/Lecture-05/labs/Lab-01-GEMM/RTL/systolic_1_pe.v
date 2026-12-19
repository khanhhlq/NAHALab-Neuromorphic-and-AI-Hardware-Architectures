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
    output wire signed [7:0]  weight_out
);

    reg  signed [7:0]  weight_reg;
    wire signed [15:0] product;

    // Chuyen weight xuong PE ben duoi khi nap.
    assign weight_out = weight_reg;
    assign product = act_in * weight_reg;

    always @(posedge clk) begin
        if (rst) begin
            weight_reg <= 8'sd0;
            valid_out  <= 1'b0;
            act_out    <= 8'sd0;
            psum_out   <= 32'sd0;
        end else begin
            // valid_out chi duoc kich hoat khi co du lieu hop le va weight khong duoc nap.
            valid_out <= valid_in && !weight_load;

            // Nap weight hoac tinh MAC trong moi chu ky.
            if (weight_load) begin
                weight_reg <= weight_in;
            end else if (valid_in) begin // Khi valid_in duoc kich hoat, tinh MAC va truyen du lieu ra ngoai.
                // Truyen du lieu act_in ra ngoai.
                act_out  <= act_in;
                // Tich signed duoc mo rong dau khi cong 32 bit.
                psum_out <= psum_in + product;
            end
        end
    end

endmodule