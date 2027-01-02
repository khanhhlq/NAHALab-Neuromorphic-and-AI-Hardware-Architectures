`timescale 1ns/1ps
module conv2d_memory(
    input clk, conv2, input_we, weight_we,
    input [10:0] input_addr,
    input [9:0] weight_addr,
    input [7:0] input_data,
    input signed [7:0] weight_data,
    input load, calc,
    input [2:0] lane,
    input [5:0] tile_k,
    input [1:0] wr,
    input [10:0] pixel_addr,
    input pixel_valid,
    output reg [31:0] buffer
);
    (* ram_style="block" *) reg [7:0] X [0:1175];
    (* ram_style="block" *) reg [7:0] W [0:599];
    reg [7:0] xq, wq;
    reg use_w, keep_byte;

    // W[k][output lane], four weights per kernel position.
    wire [7:0] k = {tile_k, wr};
    wire [9:0] wa = {k, lane[1:0]};
    wire weight_valid = k < (conv2 ? 150 : 25);
    wire [7:0] data = keep_byte ? (use_w ? wq : xq) : 0;

    always @(posedge clk) begin
        if(input_we) X[input_addr] <= input_data;
        if(weight_we) W[weight_addr] <= weight_data;
        if(calc && lane<4) xq <= X[pixel_addr];
        if(load && lane<4 && weight_valid) wq <= W[wa];
        use_w <= load;
        keep_byte <= load ? weight_valid : pixel_valid;
        if(lane>=1 && lane<=4) buffer <= {data, buffer[31:8]};
    end
endmodule
