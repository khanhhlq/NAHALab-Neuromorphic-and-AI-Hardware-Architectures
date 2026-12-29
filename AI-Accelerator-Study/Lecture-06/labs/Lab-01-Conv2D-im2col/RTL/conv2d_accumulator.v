`timescale 1ns/1ps
module conv2d_accumulator(
    input clk, rst, load,
    input [1:0] tile_k,
    input group_n,
    input [3:0] valid_out,
    input [127:0] psum_out,
    input [10:0] output_addr,
    output signed [31:0] output_data,
    output tile_done
);
    wire [3:0] full;
    wire [127:0] result;
    reg [1:0] sel;
    always @(posedge clk) sel <= output_addr[1:0];
    assign output_data = result[32*sel +: 32];
    assign tile_done = &full;

    genvar c;
    for(c=0; c<4; c=c+1) begin : bank
        (* ram_style="block" *) reg signed [31:0] ram [0:511];
        reg signed [31:0] prev, dout;
        reg [7:0] count;
        wire [8:0] addr = {group_n, count};
        wire signed [31:0] psum = psum_out[32*c +: 32];
        wire write_en = valid_out[c] && !full[c] && !load && !rst;
        assign full[c] = count==196;
        assign result[32*c +: 32] = dout;

        always @(posedge clk) begin
            if(rst || load) count <= 0;
            else if(write_en) count <= count+1;
            if(write_en) ram[addr] <= tile_k==0 ? psum : prev+psum;
            else prev <= ram[addr];
            dout <= ram[{output_addr[2], output_addr[10:3]}];
        end
    end
endmodule
