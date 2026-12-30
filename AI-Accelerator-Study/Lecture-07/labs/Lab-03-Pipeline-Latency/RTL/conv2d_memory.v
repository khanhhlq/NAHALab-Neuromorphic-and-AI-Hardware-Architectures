`timescale 1ns/1ps
module conv2d_memory(
    input clk, input_we, weight_we,
    input [7:0] input_addr,
    input [6:0] weight_addr,
    input signed [7:0] input_data, weight_data,
    input load, calc,
    input [2:0] lane,
    input [1:0] tile_k, wr,
    input group_n,
    input [7:0] addr0, addr1, addr2, addr3,
    input [3:0] mask,
    output reg [31:0] buffer
);
    (* ram_style="block" *) reg signed [7:0] X [0:255];
    (* ram_style="block" *) reg signed [7:0] W [0:71];

    reg [7:0] xq, wq;
    reg use_w, keep_byte;
    wire [3:0] k = {tile_k, wr};
    wire [6:0] wa = {k, group_n, lane[1:0]};
    wire [31:0] addrs = {addr3, addr2, addr1, addr0};
    wire [7:0] addr = addrs[8*lane[1:0] +: 8];
    wire [7:0] data = keep_byte ? (use_w ? wq : xq) : 0;

    always @(posedge clk) begin
        if(input_we) X[input_addr] <= input_data;
        if(weight_we) W[weight_addr] <= weight_data;
        if(calc && lane<4) xq <= X[addr];
        if(load && lane<4 && k<9) wq <= W[wa];
        use_w <= load;
        keep_byte <= load ? k<9 : mask[lane[1:0]];
        if(lane>=1 && lane<=4)
            buffer <= {data, buffer[31:8]};
    end
endmodule
