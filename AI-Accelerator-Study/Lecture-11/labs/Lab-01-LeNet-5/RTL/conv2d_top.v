`timescale 1ns/1ps
module conv2d_top(
    input clk, rst, start, conv2,
    input input_we, weight_we,
    input [10:0] input_addr,
    input [9:0] weight_addr,
    input [7:0] input_data,
    input signed [7:0] weight_data,
    input [9:0] read_pos,
    input read_high,
    output [63:0] output_data,
    output done
);
    wire load, calc, weight_load, valid_in, tile_done, pixel_valid;
    wire [5:0] tile_k;
    wire [1:0] wr;
    wire [2:0] lane;
    wire [4:0] row, col;
    wire [3:0] valid_out;
    wire [10:0] pixel_addr;
    wire [31:0] buffer;
    wire [127:0] psum_out;

    conv2d_controller u_ctrl(
        clk,rst,start,conv2,tile_done,load,calc,weight_load,
        valid_in,row,col,lane,wr,tile_k,done
    );
    im2col u_im2col(
        conv2,row,col,{tile_k,lane[1:0]},pixel_addr,pixel_valid
    );
    conv2d_memory u_mem(
        clk,conv2,input_we,weight_we,input_addr,weight_addr,
        input_data,weight_data,load,calc,lane,tile_k,wr,
        pixel_addr,pixel_valid,buffer
    );
    systolic_array_4x4 u_array(
        clk,rst,weight_load,valid_in,buffer,buffer,valid_out,psum_out
    );
    conv2d_accumulator u_acc(
        clk,rst,load,conv2,tile_k==0,valid_out,psum_out,
        read_pos,read_high,output_data,tile_done
    );
endmodule
