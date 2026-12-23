`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module window_3x3_gen #(
    parameter IMG_WIDTH = 6
) (
    input  wire        clk,
    input  wire        rst_n,
    // Stream Input
    input  wire [7:0]  s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    // Cửa sổ 3x3 xuất ra cho khối MAC
    output wire [7:0]  win_00, win_01, win_02,
    output wire [7:0]  win_10, win_11, win_12,
    output wire [7:0]  win_20, win_21, win_22,
    output reg         win_valid,
    input  wire        m_axis_tready
);
    assign s_axis_tready = !win_valid || m_axis_tready;
    wire shift_en        = s_axis_tvalid && s_axis_tready;
    // Line Buffer 0 & 1
    wire [7:0] lb0_out, lb1_out;
    line_buffer #(.DATA_WIDTH(8), .DEPTH(IMG_WIDTH)) u_lb0 (
        .clk(clk), .rst_n(rst_n), .shift_en(shift_en),
        .din(s_axis_tdata), .dout(lb0_out)
    );
    line_buffer #(.DATA_WIDTH(8), .DEPTH(IMG_WIDTH)) u_lb1 (
        .clk(clk), .rst_n(rst_n), .shift_en(shift_en),
        .din(lb0_out), .dout(lb1_out)
    );
    // Thanh ghi lưu cửa sổ 3x3
    reg [7:0] r0_c0, r0_c1, r0_c2;
    reg [7:0] r1_c0, r1_c1, r1_c2;
    reg [7:0] r2_c0, r2_c1, r2_c2;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            r0_c0 <= 8'd0; r0_c1 <= 8'd0; r0_c2 <= 8'd0;
            r1_c0 <= 8'd0; r1_c1 <= 8'd0; r1_c2 <= 8'd0;
            r2_c0 <= 8'd0; r2_c1 <= 8'd0; r2_c2 <= 8'd0;
        end else if (shift_en) begin
            r0_c2 <= lb1_out;      r0_c1 <= r0_c2; r0_c0 <= r0_c1;
            r1_c2 <= lb0_out;      r1_c1 <= r1_c2; r1_c0 <= r1_c1;
            r2_c2 <= s_axis_tdata; r2_c1 <= r2_c2; r2_c0 <= r2_c1;
        end
    end
    assign win_00 = r0_c0; assign win_01 = r0_c1; assign win_02 = r0_c2;
    assign win_10 = r1_c0; assign win_11 = r1_c1; assign win_12 = r1_c2;
    assign win_20 = r2_c0; assign win_21 = r2_c1; assign win_22 = r2_c2;
    // Bộ đếm tọa độ Pixel
    reg [2:0] col_cnt, row_cnt;
    wire [2:0] next_col = (col_cnt == IMG_WIDTH - 1) ? 3'd0 : col_cnt + 3'd1;
    wire [2:0] next_row = (col_cnt == IMG_WIDTH - 1) ? ((row_cnt == IMG_WIDTH - 1) ? 3'd0 : row_cnt + 3'd1) : row_cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            col_cnt   <= 3'd0;
            row_cnt   <= 3'd0;
            win_valid <= 1'b0;
        end else if (shift_en) begin
            col_cnt <= next_col;
            row_cnt <= next_row;
            // FIX: Dùng row_cnt và col_cnt hiện tại để xác định cửa sổ đã đủ 3x3 chưa
            win_valid <= (row_cnt >= 3'd2) && (col_cnt >= 3'd2);
        end else if (m_axis_tready && win_valid) begin
            win_valid <= 1'b0;
        end
    end
endmodule