`timescale 1ns/1ps
module conv2d_top(
    input clk, rst, start, conv2,
    input input_we, weight_we,
    input [7:0] word_addr,
    input [63:0] word_data,
    input [9:0] read_pos,
    input read_high,
    output [63:0] output_data,
    output done
);
    wire load, calc, weight_load, valid_in, tile_done, pixel_valid;
    wire [5:0] tile_k;
    wire [1:0] wr;
    wire [4:0] row, col;
    wire [3:0] valid_out;
    wire [10:0] pixel_addr, offset;
    wire [7:0] k = {tile_k, wr};
    wire [31:0] buffer;
    wire [127:0] psum_out;

    conv2d_controller u_ctrl(
        clk,rst,start,conv2,tile_done,load,calc,weight_load,
        valid_in,row,col,wr,tile_k,done
    );
    im2col u_im2col(
        conv2,row,col,k,pixel_addr,offset,pixel_valid
    );
    conv2d_memory u_mem(
        clk,conv2,input_we,weight_we,word_addr,word_data,
        load,calc,k,pixel_addr,offset,pixel_valid,buffer
    );
    systolic_array_4x4 u_array(
        clk,rst,weight_load,valid_in,buffer,buffer,valid_out,psum_out
    );
    conv2d_accumulator u_acc(
        clk,rst,load,conv2,tile_k==0,valid_out,psum_out,
        read_pos,read_high,output_data,tile_done
    );
endmodule
