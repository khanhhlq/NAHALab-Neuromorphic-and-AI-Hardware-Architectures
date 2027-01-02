`timescale 1ns/1ps
module conv2d_memory(
    input clk, conv2, input_we, weight_we,
    input [7:0] word_addr,
    input [63:0] word_data,
    input load, calc,
    input [7:0] k,
    input [10:0] pixel_addr, offset,
    input pixel_valid,
    output [31:0] buffer
);
    // Moi tu AXI chua hai hang W[k][0:3]. Doc mot hang moi nhip LOAD.
    reg [63:0] W [0:74];
    reg [31:0] weights;
    reg use_w;
    always @(posedge clk) begin
        if(weight_we) W[word_addr[6:0]] <= word_data;
        if(load) weights <= pixel_valid ? W[k[7:1]][32*k[0] +: 32] : 0;
        use_w <= load;
    end

    // Ghi chung 8 pixel, doc doc lap 4 dia chi cho systolic array 4x4.
    wire [31:0] pixels;
    assign buffer = use_w ? weights : pixels;
    genvar i;
    for(i=0; i<4; i=i+1) begin : bank
        (* ram_style="block" *) reg [63:0] X [0:146];
        reg [63:0] data_q;
        reg [2:0] byte_q;
        reg [10:0] delta;
        reg keep, valid_q;

        wire [10:0] pos = pixel_addr + delta;
        wire [4:0] y = pos[9:5], x = pos[4:0];
        wire inside_image = y>=2 && y<30 && x>=2 && x<30;
        wire [10:0] addr = conv2 ? pos : inside_image ? (y-2)*28 + (x-2) : 0;

        always @(posedge clk) begin
            if(input_we) X[word_addr] <= word_data;
            if(load && k[1:0]==i) begin
                delta <= pixel_valid ? offset : 0;
                keep <= pixel_valid;
            end
            if(calc) begin
                data_q <= X[addr[10:3]];
                byte_q <= addr[2:0];
                valid_q <= keep && (conv2 || inside_image);
            end
        end
        assign pixels[8*i +: 8] = valid_q ? data_q[8*byte_q +: 8] : 0;
    end
endmodule
