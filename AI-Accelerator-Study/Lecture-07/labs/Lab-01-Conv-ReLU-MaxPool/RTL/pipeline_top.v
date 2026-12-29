`timescale 1ns/1ps
module pipeline_top(
    input clk, rst, start,
    input input_we, weight_we,
    input [7:0] input_addr,
    input [6:0] weight_addr,
    input signed [7:0] input_data, weight_data,
    input output_ready,
    output signed [31:0] output_data,
    output output_valid,
    output reg done
);
    wire signed [31:0] conv_data, relu_data;
    wire conv_valid, conv_ready, conv_done;
    wire relu_valid, relu_ready;
    reg [8:0] count;
    reg busy;

    conv2d_top u_conv(
        clk,rst,start && !busy,input_we,weight_we,
        input_addr,weight_addr,input_data,weight_data,
        conv_ready,conv_data,conv_valid,conv_done
    );

    relu u_relu(
        clk,rst,conv_data,conv_valid,conv_ready,
        relu_data,relu_valid,relu_ready
    );

    maxpool2x2 u_pool(
        clk,rst,relu_data,relu_valid,relu_ready,
        output_data,output_valid,output_ready
    );

    always @(posedge clk) begin
        if(rst) begin
            count <= 0;
            busy <= 0;
            done <= 0;
        end else begin
            done <= 0;

            if(start && !busy)
                busy <= 1;

            if(output_valid && output_ready) begin
                if(count==391) begin
                    count <= 0;
                    busy <= 0;
                    done <= 1;
                end else count <= count+1;
            end
        end
    end
endmodule
