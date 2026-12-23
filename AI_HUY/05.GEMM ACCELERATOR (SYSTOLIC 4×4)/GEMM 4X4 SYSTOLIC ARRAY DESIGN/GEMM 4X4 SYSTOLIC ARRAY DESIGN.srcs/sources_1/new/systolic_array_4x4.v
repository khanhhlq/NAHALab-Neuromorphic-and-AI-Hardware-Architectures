`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module systolic_array_4x4
(
    input  wire                     clk,
    input  wire                     rst_n,
    input  wire                     load_w,
    input  wire                     compute_en,
    input  wire signed [7:0]        a_row0,
    input  wire signed [7:0]        a_row1,
    input  wire signed [7:0]        a_row2,
    input  wire signed [7:0]        a_row3,
    input  wire signed [7:0]        w_col0,
    input  wire signed [7:0]        w_col1,
    input  wire signed [7:0]        w_col2,
    input  wire signed [7:0]        w_col3,
    output wire signed [31:0]       psum_bot0,
    output wire signed [31:0]       psum_bot1,
    output wire signed [31:0]       psum_bot2,
    output wire signed [31:0]       psum_bot3
);
    // KHAI BÁO CÁC ĐƯỜNG BUS KẾT NỐI NỘI BỘ
    // A đi ngang: 4 hàng, 5 chặng kết nối (từ index 0 đến 4)
    wire signed [7:0]  a_wire    [0:3][0:4];
    // Weight đi dọc: 5 chặng kết nối (từ index 0 đến 4), 4 cột
    wire signed [7:0]  w_wire    [0:4][0:3];
    // Psum đi dọc: 5 chặng kết nối (từ index 0 đến 4), 4 cột
    wire signed [31:0] psum_wire [0:4][0:3];
    // GÁN DỮ LIỆU ĐẦU VÀO CHO CÁC CẠNH MẢNG
    // Cạnh Trái: Nối dữ liệu A vào cột 0 của từng hàng
    assign a_wire[0][0] = a_row0;
    assign a_wire[1][0] = a_row1;
    assign a_wire[2][0] = a_row2;
    assign a_wire[3][0] = a_row3;
    // Cạnh Trên: Nối Weight W vào hàng 0 của từng cột
    assign w_wire[0][0] = w_col0;
    assign w_wire[0][1] = w_col1;
    assign w_wire[0][2] = w_col2;
    assign w_wire[0][3] = w_col3;
    // Cạnh Trên: Khởi tạo Psum đầu vào tại đỉnh luôn bằng 0 (32-bit signed)
    assign psum_wire[0][0] = 32'sd0;
    assign psum_wire[0][1] = 32'sd0;
    assign psum_wire[0][2] = 32'sd0;
    assign psum_wire[0][3] = 32'sd0;
    // KHỞI TẠO MẢNG PE 4x4
    genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin : ROW
            for (j = 0; j < 4; j = j + 1) begin : COL
                pe PE_inst (
                    .clk        (clk),
                    .rst_n      (rst_n),
                    .load_w     (load_w),
                    .compute_en (compute_en),
                    .a_in       (a_wire[i][j]),
                    .w_in       (w_wire[i][j]),
                    .psum_in    (psum_wire[i][j]),
                    .a_out      (a_wire[i][j+1]),     // Truyền A sang PE bên phải
                    .w_out      (w_wire[i+1][j]),     // Truyền Weight xuống PE bên dưới
                    .psum_out   (psum_wire[i+1][j])   // Truyền Psum xuống PE bên dưới
                );
            end
        end
    endgenerate
    // TRÍCH XUẤT KẾT QUẢ ĐẦU RA Ở ĐÁY MẢNG (HÀNG INDEX 4)
    assign psum_bot0 = psum_wire[4][0];
    assign psum_bot1 = psum_wire[4][1];
    assign psum_bot2 = psum_wire[4][2];
    assign psum_bot3 = psum_wire[4][3];
endmodule
