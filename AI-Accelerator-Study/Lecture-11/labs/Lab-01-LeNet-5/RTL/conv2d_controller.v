`timescale 1ns/1ps
// One packet computes up to four output channels, one K tile at a time.
module conv2d_controller(
    input clk, rst, start, conv2, tile_done,
    output load, calc,
    output reg weight_load, valid_in,
    output reg [4:0] row, col,
    output reg [1:0] wr,
    output reg [5:0] tile_k,
    output reg done
);
    localparam IDLE=0, LOAD=1, CALC=2, DRAIN=3;
    reg [1:0] state;
    wire [4:0] last_pos = conv2 ? 9 : 27;
    wire last_tile = tile_k == (conv2 ? 37 : 6);

    assign load = state==LOAD;
    assign calc = state==CALC;

    // BRAM tra du lieu sau mot nhip, ke ca vector cuoi moi tile.
    always @(posedge clk) begin
        weight_load <= !rst && load;
        valid_in <= !rst && calc;
    end

    always @(posedge clk) begin
        if(rst) begin
            state<=IDLE; tile_k<=0;
            row<=0; col<=0; wr<=3; done<=0;
        end else begin
            done <= 0;
            case(state)
                IDLE: if(start) begin
                    tile_k<=0;
                    state<=LOAD;
                end
                LOAD: begin
                    if(wr==0) state<=CALC;
                    else wr<=wr-1;
                end
                CALC: begin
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
