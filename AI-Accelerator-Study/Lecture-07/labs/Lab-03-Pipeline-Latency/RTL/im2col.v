`timescale 1ns/1ps
module im2col(
    input [3:0] row, col,
    input [1:0] tile_k,
    output reg [7:0] addr0, addr1, addr2, addr3,
    output reg [3:0] mask
);
    wire [7:0] base = {row,col};

    always @(*) begin
        mask = 4'b1111;
        case(tile_k)
            0: begin
                addr0=base;    addr1=base+1;
                addr2=base+2;  addr3=base+16;
            end
            1: begin
                addr0=base+17; addr1=base+18;
                addr2=base+32; addr3=base+33;
            end
            default: begin
                addr0=base+34; addr1=0; addr2=0; addr3=0;
                mask=(tile_k==2) ? 4'b0001 : 4'b0000;
            end
        endcase
    end
endmodule
