`timescale 1ns / 1ps
//////////////////
module bram_sdp #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_WIDTH = 8,
    parameter RAM_DEPTH  = 256
)(
    input  wire                  clk,
    // Write Port
    input  wire                  we,
    input  wire [ADDR_WIDTH-1:0] waddr,
    input  wire [DATA_WIDTH-1:0] din,
    // Read Port
    input  wire [ADDR_WIDTH-1:0] raddr,
    output reg  [DATA_WIDTH-1:0] dout
);
    // Vivado tổng hợp BRAM cứng, không bị chiếm LUTRAM
    (* ram_style = "block" *) reg [DATA_WIDTH-1:0] ram [0:RAM_DEPTH-1];
    // Ghi 
    always @(posedge clk) begin
        if (we) begin
            ram[waddr] <= din;
        end
    end
    // Đọc (1 cycle latency)
    always @(posedge clk) begin
        dout <= ram[raddr];
    end
endmodule