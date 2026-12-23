`timescale 1ns/1ps
//==============================================================================
// pp_bram : 1 bank cua bo dem Ping-Pong. Word 32 bit = 4 kenh INT8 cua 1 pixel
//   - cong ghi: byte-enable we[3:0]                       (dong bo)
//   - cong doc A: raddr -> rdata, 1 chu ky tre            (dong bo, suy ra BRAM)
//   - cong doc B: haddr -> hdata, to hop                  (chi de host doc OFM)
//   Neu khong dung hdata (bank1) Vivado se cat bo cong nay.
//==============================================================================
module pp_bram #(
    parameter DEPTH = 64,
    parameter AW    = 6
) (
    input  wire            clk,
    input  wire [3:0]      we,
    input  wire [AW-1:0]   waddr,
    input  wire [31:0]     wdata,
    input  wire [AW-1:0]   raddr,
    output reg  [31:0]     rdata,
    input  wire [AW-1:0]   haddr,
    output wire [31:0]     hdata
);
    reg [31:0] mem [0:DEPTH-1];
    integer k;
    initial begin
        for (k = 0; k < DEPTH; k = k + 1) mem[k] = 32'd0;
        rdata = 32'd0;
    end
 
    always @(posedge clk) begin
        if (we[0]) mem[waddr][ 7: 0] <= wdata[ 7: 0];
        if (we[1]) mem[waddr][15: 8] <= wdata[15: 8];
        if (we[2]) mem[waddr][23:16] <= wdata[23:16];
        if (we[3]) mem[waddr][31:24] <= wdata[31:24];
        rdata <= mem[raddr];
    end
 
    assign hdata = mem[haddr];
endmodule