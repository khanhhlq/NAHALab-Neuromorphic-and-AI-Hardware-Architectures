`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module line_buffer_3x3 (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        clear,     
    input  wire        in_valid,
    input  wire [7:0]  in_data,
    // Xuất Combinational để khớp nhịp tức thì với in_data
    output wire        out_valid, 
    output wire [7:0]  win_00, win_01, win_02,
    output wire [7:0]  win_10, win_11, win_12,
    output wire [7:0]  win_20, win_21, win_22
);
    // 1. Bộ đếm tọa độ Pixel trong Tile (0 đến 31)
    reg [4:0] col_cnt, row_cnt;
    wire [4:0] next_col, next_row;
    assign next_col = (col_cnt == 5'd31) ? 5'd0 : col_cnt + 1'b1;
    assign next_row = (col_cnt == 5'd31) ? ((row_cnt == 5'd31) ? 5'd0 : row_cnt + 1'b1) : row_cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            col_cnt <= 5'd0;
            row_cnt <= 5'd0;
        end else if (clear) begin
            col_cnt <= 5'd0;
            row_cnt <= 5'd0;
        end else if (in_valid) begin
            col_cnt <= next_col;
            row_cnt <= next_row;
        end
    end
    // 2. Hai đường Line Buffer 32-pixel (Mapped SRL32E)
    reg [7:0] line1 [0:31];
    reg [7:0] line2 [0:31];
    integer k;
    always @(posedge clk) begin
        if (in_valid) begin
            line1[0] <= in_data;
            for (k = 1; k < 32; k = k + 1) line1[k] <= line1[k-1];
            
            line2[0] <= line1[31];
            for (k = 1; k < 32; k = k + 1) line2[k] <= line2[k-1];
        end
    end
    // 3. Thanh ghi đệm 2 cột bên trái của cửa sổ
    reg [7:0] r0_0, r0_1; 
    reg [7:0] r1_0, r1_1; 
    reg [7:0] r2_0, r2_1; 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            {r0_0, r0_1} <= 16'd0;
            {r1_0, r1_1} <= 16'd0;
            {r2_0, r2_1} <= 16'd0;
        end else if (clear) begin
            {r0_0, r0_1} <= 16'd0;
            {r1_0, r1_1} <= 16'd0;
            {r2_0, r2_1} <= 16'd0;
        end else if (in_valid) begin
            r2_0 <= in_data;   r2_1 <= r2_0;
            r1_0 <= line1[31]; r1_1 <= r1_0;
            r0_0 <= line2[31]; r0_1 <= r0_0;
        end
    end
    // 4. Bypass trực tiếp dữ liệu cột phải (Cột 2) ra dây nối
    assign win_22 = in_data;   assign win_21 = r2_0; assign win_20 = r2_1;
    assign win_12 = line1[31]; assign win_11 = r1_0; assign win_10 = r1_1;
    assign win_02 = line2[31]; assign win_01 = r0_0; assign win_00 = r0_1;
    // 5. Cờ out_valid phát Combinational đúng 900 xung (Row 2..31, Col 2..31)
    assign out_valid = in_valid && (col_cnt >= 5'd2) && (row_cnt >= 5'd2);
endmodule