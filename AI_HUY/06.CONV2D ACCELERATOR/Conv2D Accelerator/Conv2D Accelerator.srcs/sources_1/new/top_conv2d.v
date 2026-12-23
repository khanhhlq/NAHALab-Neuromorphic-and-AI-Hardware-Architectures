`timescale 1ns / 1ps
////////////////////////////////////
module top_conv2d (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,
    output wire        done,
    // Giao tiếp Testbench nạp ảnh 
    input  wire        tb_img_we,
    input  wire [7:0]  tb_img_waddr,
    input  wire [7:0]  tb_img_din,
    // Giao tiếp Testbench nạp trọng số 
    input  wire        tb_w_we,
    input  wire [6:0]  tb_w_waddr,
    input  wire [7:0]  tb_w_din,
    // Giao tiếp Testbench đọc kết quả 
    input  wire [10:0] tb_out_raddr,
    output wire [31:0] tb_out_dout
);
    // Dây tín hiệu nội bộ nối giữa Controller và BRAMs
    wire [7:0]  ctrl_img_raddr;
    wire [7:0]  img_dout;

    wire        ctrl_im2col_we;
    wire [10:0] ctrl_im2col_waddr;
    wire [7:0]  ctrl_im2col_din;
    wire [10:0] ctrl_im2col_raddr;
    wire [7:0]  im2col_dout;

    wire [6:0]  ctrl_w_raddr;
    wire [7:0]  w_dout;

    wire        ctrl_out_we;
    wire [10:0] ctrl_out_waddr;
    wire [31:0] ctrl_out_din;
    // 1. BRAM Chứa ảnh đầu vào (16x16 = 256 bytes)
    bram_sdp #(
        .DATA_WIDTH(8), 
        .ADDR_WIDTH(8), 
        .RAM_DEPTH(256)
    ) u_input_bram (
        .clk(clk), 
        .we(tb_img_we), 
        .waddr(tb_img_waddr), 
        .din(tb_img_din),
        .raddr(ctrl_img_raddr), 
        .dout(img_dout)
    );
    // 2. BRAM Đệm im2col (9x196 = 1764 bytes)
    bram_sdp #(
        .DATA_WIDTH(8), 
        .ADDR_WIDTH(11), 
        .RAM_DEPTH(1764)
    ) u_im2col_bram (
        .clk(clk), 
        .we(ctrl_im2col_we), 
        .waddr(ctrl_im2col_waddr), 
        .din(ctrl_im2col_din),
        .raddr(ctrl_im2col_raddr), 
        .dout(im2col_dout)
    );
    // 3. BRAM Chứa Filter Trọng số (8x9 = 72 bytes)
    bram_sdp #(
        .DATA_WIDTH(8), 
        .ADDR_WIDTH(7), 
        .RAM_DEPTH(72)
    ) u_weight_bram (
        .clk(clk), 
        .we(tb_w_we), 
        .waddr(tb_w_waddr), 
        .din(tb_w_din),
        .raddr(ctrl_w_raddr), 
        .dout(w_dout)
    );
    // 4. BRAM Chứa Ma trận kết quả Conv2D (8x196 = 1568 ô 32-bit)
    bram_sdp #(
        .DATA_WIDTH(32), 
        .ADDR_WIDTH(11), 
        .RAM_DEPTH(1568)
    ) u_output_bram (
        .clk(clk), 
        .we(ctrl_out_we), 
        .waddr(ctrl_out_waddr), 
        .din(ctrl_out_din),
        .raddr(tb_out_raddr), 
        .dout(tb_out_dout)
    );
    // 5. Bộ điều khiển Conv2D & GEMM
    conv2d_controller u_controller (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .done(done),

        .img_raddr(ctrl_img_raddr),
        .img_dout(img_dout),

        .im2col_we(ctrl_im2col_we),
        .im2col_waddr(ctrl_im2col_waddr),
        .im2col_din(ctrl_im2col_din),
        .im2col_raddr(ctrl_im2col_raddr),
        .im2col_dout(im2col_dout),

        .w_raddr(ctrl_w_raddr),
        .w_dout(w_dout),

        .out_we(ctrl_out_we),
        .out_waddr(ctrl_out_waddr),
        .out_din(ctrl_out_din)
    );
endmodule