`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module acc_bram (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        clear,          
    input  wire [1:0]  tile_idx,
    input  wire        conv_valid,
    input  wire signed [31:0] conv_out,
    input  wire [9:0]  rd_addr,        
    input  wire        rd_en,           // SỬA: Thêm cờ cho phép đọc BRAM
    output wire signed [31:0] rd_data  
);
    reg signed [31:0] mem [0:899];
    reg [9:0]  wr_addr;
    reg [9:0]  wr_addr_d1;
    reg [1:0]  tile_idx_d1;
    reg        conv_valid_d1;
    reg signed [31:0] conv_out_d1;
    reg signed [31:0] bram_rd_data;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_addr       <= 10'd0;
            wr_addr_d1    <= 10'd0;
            tile_idx_d1   <= 2'd0;
            conv_valid_d1 <= 1'b0;
            conv_out_d1   <= 32'sd0;
        end else if (clear) begin
            wr_addr       <= 10'd0;
            wr_addr_d1    <= 10'd0;
            tile_idx_d1   <= 2'd0;
            conv_valid_d1 <= 1'b0;
            conv_out_d1   <= 32'sd0;
        end else begin
            conv_valid_d1 <= conv_valid;
            conv_out_d1   <= conv_out;
            tile_idx_d1   <= tile_idx;
            wr_addr_d1    <= wr_addr;
            if (conv_valid) begin
                if (wr_addr == 10'd899) wr_addr <= 10'd0;
                else                    wr_addr <= wr_addr + 1'b1;
            end
        end
    end
    wire [9:0] ram_rd_addr = conv_valid ? wr_addr : rd_addr;
    always @(posedge clk) begin
        // SỬA: Chỉ đọc BRAM khi đang tính toán (conv_valid) 
        // HOẶC khi DMA sẵn sàng nhận (rd_en). Nếu bị stall, giữ nguyên data.
        if (conv_valid || rd_en) begin
            bram_rd_data <= mem[ram_rd_addr];
        end
    end
    always @(posedge clk) begin
        if (conv_valid_d1) begin
            if (tile_idx_d1 == 2'd0) begin
                mem[wr_addr_d1] <= conv_out_d1;
            end else begin
                mem[wr_addr_d1] <= bram_rd_data + conv_out_d1;
            end
        end
    end
    assign rd_data = bram_rd_data;
endmodule