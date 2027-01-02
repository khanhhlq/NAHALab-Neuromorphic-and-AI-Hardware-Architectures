`timescale 1ns/1ps
// One packet computes up to four output channels, one K tile at a time.
module conv2d_controller(
    input clk, rst, start, conv2, tile_done,
    output load, calc, weight_load, valid_in,
    output reg [4:0] row, col,
    output reg [2:0] lane,
    output reg [1:0] wr,
    output reg [5:0] tile_k,
    output reg done
);
    localparam IDLE=0, LOAD=1, CALC=2, DRAIN=3;
    reg [1:0] state;
    wire [4:0] last_pos = conv2 ? 9 : 27;
    wire last_tile = tile_k == (conv2 ? 37 : 6);

    // Lanes 0..3 request bytes, lane 4 collects the last byte, lane 5 issues.
    assign load = state==LOAD;
    assign calc = state==CALC;
    assign weight_load = load && lane==5;
    assign valid_in = calc && lane==5;

    always @(posedge clk) begin
        if(rst) begin
            state<=IDLE; tile_k<=0; lane<=0;
            row<=0; col<=0; wr<=3; done<=0;
        end else begin
            done <= 0;
            if(load || calc) lane <= lane==5 ? 0 : lane+1;
            case(state)
                IDLE: if(start) begin
                    tile_k<=0;
                    state<=LOAD;
                end
                LOAD: if(weight_load) begin
                    if(wr==0) state<=CALC;
                    else wr<=wr-1;
                end
                CALC: if(valid_in) begin
                    if(col==last_pos) begin
                        col<=0;
                        if(row==last_pos) state<=DRAIN;
                        else row<=row+1;
                    end else col<=col+1;
                end
                DRAIN: if(tile_done) begin
                    row<=0; wr<=3;
                    done<=last_tile;
                    state<=last_tile ? IDLE : LOAD;
                    if(!last_tile) tile_k<=tile_k+1;
                end
            endcase
        end
    end
endmodule
