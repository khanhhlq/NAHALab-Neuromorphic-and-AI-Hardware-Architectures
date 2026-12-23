`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module conv_relu_pool_top #(
    parameter INPUT_IMG_WIDTH = 6, 
    parameter CONV_OUT_WIDTH  = 4  
) (
    input  wire        clk,
    input  wire        rst_n,
    // AXI4-Stream Slave Interface (Nhận Kernel 3x3 và Ảnh 6x6)
    input  wire [7:0]  s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    // AXI4-Stream Master Interface (Đầu ra kết quả MaxPool 2x2)
    output wire [7:0]  m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready
);
    wire [7:0] conv_to_relu_tdata;
    wire       conv_to_relu_tvalid;
    wire       conv_to_relu_tready;
    wire [7:0] relu_to_pool_tdata;
    wire       relu_to_pool_tvalid;
    wire       relu_to_pool_tready;
    conv3x3_axis #(
        .IMG_WIDTH(INPUT_IMG_WIDTH)
    ) u_conv (
        .clk           (clk),
        .rst_n         (rst_n),
        .s_axis_tdata  (s_axis_tdata),
        .s_axis_tvalid (s_axis_tvalid),
        .s_axis_tready (s_axis_tready),
        .m_axis_tdata  (conv_to_relu_tdata),
        .m_axis_tvalid (conv_to_relu_tvalid),
        .m_axis_tready (conv_to_relu_tready)
    );
    relu_axis u_relu (
        .s_axis_tdata  (conv_to_relu_tdata),
        .s_axis_tvalid (conv_to_relu_tvalid),
        .s_axis_tready (conv_to_relu_tready),
        .m_axis_tdata  (relu_to_pool_tdata),
        .m_axis_tvalid (relu_to_pool_tvalid),
        .m_axis_tready (relu_to_pool_tready)
    );
    maxpool2x2_axis #(
        .IMG_WIDTH(CONV_OUT_WIDTH)
    ) u_maxpool (
        .clk           (clk),
        .rst_n         (rst_n),
        .s_axis_tdata  (relu_to_pool_tdata),
        .s_axis_tvalid (relu_to_pool_tvalid),
        .s_axis_tready (relu_to_pool_tready),
        .m_axis_tdata  (m_axis_tdata),
        .m_axis_tvalid (m_axis_tvalid),
        .m_axis_tready (m_axis_tready)
    );
endmodule