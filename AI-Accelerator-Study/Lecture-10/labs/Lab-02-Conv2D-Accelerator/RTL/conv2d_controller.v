`timescale 1ns/1ps
module conv2d_controller(
    input clk, rst, start, tile_done,
    output load, calc, weight_load, valid_in,
    output reg [3:0] row, col,
    output reg [2:0] lane,
    output reg [1:0] wr,
    output [1:0] tile_k,
    output group_n,
    output reg done
);
    localparam IDLE=0, LOAD=1, CALC=2, DRAIN=3;

    reg [1:0] state;
    reg [2:0] tile;

    assign tile_k = (tile<3) ? tile : tile-3;
    assign group_n = (tile>=3);
    assign load = (state==LOAD);
    assign calc = (state==CALC);
    assign weight_load = load && (lane==5);
    assign valid_in = calc && (lane==5);

    always @(posedge clk) begin
        if(rst) begin
            state<=IDLE; tile<=0; lane<=0;
            row<=0; col<=0; wr<=3; done<=0;
        end else begin
            done <= 0;
            if(load || calc)
                lane <= (lane==5) ? 0 : lane+1;

            case(state)
                IDLE: if(start) begin
                    state<=LOAD; tile<=0;
                end
                LOAD: if(weight_load) begin
                    if(wr==0) state<=CALC;
                    else wr<=wr-1;
                end
                CALC: if(valid_in) begin
                    if(col==13) begin
                        col<=0;
                        if(row==13) state<=DRAIN;
                        else row<=row+1;
                    end else col<=col+1;
                end
                DRAIN: if(tile_done) begin
                    row<=0; wr<=3;
                    done <= (tile==5);
                    state <= (tile==5) ? IDLE : LOAD;
                    tile <= (tile==5) ? 0 : tile+1;
                end
            endcase
        end
    end
endmodule
