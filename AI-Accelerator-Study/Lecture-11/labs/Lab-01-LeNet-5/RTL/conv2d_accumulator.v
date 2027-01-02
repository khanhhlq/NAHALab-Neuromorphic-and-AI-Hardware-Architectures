`timescale 1ns/1ps
module conv2d_accumulator(
    input clk, rst, load, conv2, first_tile,
    input [3:0] valid_out,
    input [127:0] psum_out,
    input [9:0] read_pos,
    input read_high,
    output [63:0] output_data,
    output tile_done
);
    wire [3:0] full;
    wire [127:0] result;
    reg high_q;
    always @(posedge clk) high_q <= read_high;
    assign output_data = high_q ? result[127:64] : result[63:0];
    assign tile_done = &full;

    // Doc truoc tong cua vi tri ke tiep trong luc ghi vi tri hien tai.
    genvar c;
    for(c=0; c<4; c=c+1) begin : bank
        (* ram_style="block" *) reg signed [31:0] ram [0:783];
        reg signed [31:0] prev;
        reg [9:0] count;
        wire signed [31:0] psum = psum_out[32*c +: 32];
        wire write_en = valid_out[c] && !full[c] && !load && !rst;
        wire [9:0] next_pos = count + write_en;
        wire [9:0] read_addr = full[c] ? read_pos : (next_pos==784 ? 0 : next_pos);
        assign full[c] = count == (conv2 ? 100 : 784);
        assign result[32*c +: 32] = prev;

        always @(posedge clk) begin
            if(rst || load) count <= 0;
            else count <= next_pos;
            if(write_en) ram[count] <= first_tile ? psum : prev+psum;
            prev <= ram[read_addr];
        end
    end
endmodule
