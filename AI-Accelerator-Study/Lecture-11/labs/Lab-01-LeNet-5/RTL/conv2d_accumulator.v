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

    // One bank per output channel. Read previous sum before valid_out.
    genvar c;
    for(c=0; c<4; c=c+1) begin : bank
        (* ram_style="block" *) reg signed [31:0] ram [0:783];
        reg signed [31:0] prev, dout;
        reg [9:0] count;
        wire signed [31:0] psum = psum_out[32*c +: 32];
        wire write_en = valid_out[c] && !full[c] && !load && !rst;
        assign full[c] = count == (conv2 ? 100 : 784);
        assign result[32*c +: 32] = dout;
        always @(posedge clk) begin
            if(rst || load) count <= 0;
            else if(write_en) count <= count+1;
            if(write_en) ram[count] <= first_tile ? psum : prev+psum;
            else if(!full[c]) prev <= ram[count];
            dout <= ram[read_pos];
        end
    end
endmodule
