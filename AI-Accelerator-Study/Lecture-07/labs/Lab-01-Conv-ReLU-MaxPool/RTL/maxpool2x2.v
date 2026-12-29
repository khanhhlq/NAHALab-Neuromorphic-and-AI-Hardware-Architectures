`timescale 1ns/1ps
module maxpool2x2(
    input clk, rst,
    input signed [31:0] in_data,
    input in_valid,
    output in_ready,
    output reg signed [31:0] out_data,
    output reg out_valid,
    input out_ready
);
    reg signed [31:0] left [0:3];
    reg signed [31:0] line_buffer [0:27];
    reg [1:0] ch;
    reg [3:0] col;
    reg row_odd;

    wire [4:0] addr = {col[3:1], ch};
    wire signed [31:0] hmax = left[ch]>in_data ? left[ch] : in_data;
    wire signed [31:0] vmax = line_buffer[addr]>hmax ?
                              line_buffer[addr] : hmax;

    assign in_ready = !out_valid || out_ready;

    always @(posedge clk) begin
        if(rst) begin
            ch <= 0;
            col <= 0;
            row_odd <= 0;
            out_data <= 0;
            out_valid <= 0;
        end else if(in_ready) begin
            out_valid <= 0;

            if(in_valid) begin
                // MaxPool 2x2
                if(!col[0])
                    left[ch] <= in_data;
                else if(!row_odd)
                    line_buffer[addr] <= hmax;
                else begin
                    out_data <= vmax;
                    out_valid <= 1;
                end

                // Cap nhat vi tri
                ch <= ch+1'b1;
                if(ch==3) begin
                    if(col==13) begin
                        col <= 0;
                        row_odd <= !row_odd;
                    end else col <= col+1'b1;
                end
            end
        end
    end
endmodule
