`timescale 1ns/1ps
module conv2d_top(
    input clk, rst, start,
    input input_we, weight_we,
    input [7:0] input_addr,
    input [6:0] weight_addr,
    input signed [7:0] input_data, weight_data,
    input output_ready,
    output signed [31:0] output_data,
    output output_valid, done
);
    wire load, calc, weight_load, valid_in, group_n, tile_done;
    wire [1:0] tile_k, wr;
    wire [2:0] lane;
    wire [3:0] row, col, mask, valid_out;
    wire [7:0] a0, a1, a2, a3;
    wire [31:0] buffer;
    wire [127:0] psum_out;

    conv2d_controller u_ctrl(
        clk,rst,start,tile_done,load,calc,weight_load,
        valid_in,row,col,lane,wr,tile_k,group_n,done
    );
    im2col u_im2col(row,col,tile_k,a0,a1,a2,a3,mask);
    conv2d_memory u_mem(
        clk,input_we,weight_we,input_addr,weight_addr,
        input_data,weight_data,load,calc,lane,tile_k,
        wr,group_n,a0,a1,a2,a3,mask,buffer
    );
    systolic_array_4x4 u_array(
        clk,rst,weight_load,valid_in,buffer,buffer,valid_out,psum_out
    );
    conv2d_accumulator u_acc(
        clk,rst,load,tile_k,group_n,valid_out,
        psum_out,output_ready,output_data,output_valid,tile_done
    );
endmodule
