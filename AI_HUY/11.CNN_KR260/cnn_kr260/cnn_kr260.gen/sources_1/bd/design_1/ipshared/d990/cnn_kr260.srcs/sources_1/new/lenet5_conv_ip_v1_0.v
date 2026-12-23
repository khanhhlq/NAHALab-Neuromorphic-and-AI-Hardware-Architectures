`timescale 1ns / 1ps
`include "lenet5_param.vh"

module lenet5_conv_ip_v1_0 # (
    parameter integer C_S_AXI_DATA_WIDTH   = 32,
    parameter integer C_S_AXI_ADDR_WIDTH   = 4,
    parameter integer C_S_AXIS_TDATA_WIDTH = 8,
    parameter integer C_M_AXIS_TDATA_WIDTH = 8
)(
    // AXI Clock & Reset
    input  wire  aclk,
    input  wire  aresetn,

    // AXI4-Lite Slave Interface
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0] s_axi_awaddr,
    input  wire [2 : 0] s_axi_awprot,
    input  wire  s_axi_awvalid,
    output wire  s_axi_awready,
    input  wire [C_S_AXI_DATA_WIDTH-1 : 0] s_axi_wdata,
    input  wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] s_axi_wstrb,
    input  wire  s_axi_wvalid,
    output wire  s_axi_wready,
    output wire [1 : 0] s_axi_bresp,
    output wire  s_axi_bvalid,
    input  wire  s_axi_bready,
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0] s_axi_araddr,
    input  wire [2 : 0] s_axi_arprot,
    input  wire  s_axi_arvalid,
    output wire  s_axi_arready,
    output wire [C_S_AXI_DATA_WIDTH-1 : 0] s_axi_rdata,
    output wire [1 : 0] s_axi_rresp,
    output wire  s_axi_rvalid,
    input  wire  s_axi_rready,

    // AXI4-Stream Slave Interface (Nhận Ảnh)
    output wire  s_axis_tready,
    input  wire [C_S_AXIS_TDATA_WIDTH-1 : 0] s_axis_tdata,
    input  wire  s_axis_tlast,
    input  wire  s_axis_tvalid,

    // AXI4-Stream Master Interface (Xuất Kết Quả)
    output wire  m_axis_tvalid,
    output wire [C_M_AXIS_TDATA_WIDTH-1 : 0] m_axis_tdata,
    output wire  m_axis_tlast,
    input  wire  m_axis_tready
);

    // Signals Nối Nội bộ
    wire ctrl_start;
    wire ctrl_soft_rst_n;
    wire core_busy;
    wire core_done;
    wire core_out_valid;
    wire [3:0] core_class_out;
    
    // Reset hệ thống riêng cho Core và Stream (kết hợp Hardware & Soft Reset)
    wire sys_rst_n = aresetn & ctrl_soft_rst_n;

    // RAM Ảnh 32x32 (1024 Bytes Dual-Port BRAM)
    reg signed [7:0] img_ram [0:1023];
    wire [9:0]        img_wr_addr;
    wire signed [7:0] img_wr_data;
    wire              img_wr_en;
    wire [9:0]        img_rd_addr;
    reg  signed [7:0] img_rd_data;
    wire              img_loaded;

    // ROM Trọng số & Biases Dùng chung (Đã sửa từ reg thành wire)
    wire [ADDR_WIDTH-1:0] rom_addr;
    wire signed [7:0]     rom_dout;

    // Đọc/Ghi RAM Ảnh (Dual-Port Access)
    always @(posedge aclk) begin
        if (img_wr_en)
            img_ram[img_wr_addr] <= img_wr_data;
        img_rd_data <= img_ram[img_rd_addr];
    end

    // Instance BRAM ROM Trọng số
    lenet5_weights_rom u_weights_rom (
        .clk(aclk),
        .addr(rom_addr),
        .dout(rom_dout)
    );

    // Instantiation AXI4-Lite Slave (Cấp aresetn gốc để chống ngắt kết nối bus AXI)
    lenet5_conv_ip_v1_0_S_AXI #(
        .C_S_AXI_DATA_WIDTH(C_S_AXI_DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(C_S_AXI_ADDR_WIDTH)
    ) u_s_axi (
        .S_AXI_ACLK(aclk), 
        .S_AXI_ARESETN(aresetn),
        .S_AXI_AWADDR(s_axi_awaddr), .S_AXI_AWPROT(s_axi_awprot), .S_AXI_AWVALID(s_axi_awvalid), .S_AXI_AWREADY(s_axi_awready),
        .S_AXI_WDATA(s_axi_wdata), .S_AXI_WSTRB(s_axi_wstrb), .S_AXI_WVALID(s_axi_wvalid), .S_AXI_WREADY(s_axi_wready),
        .S_AXI_BRESP(s_axi_bresp), .S_AXI_BVALID(s_axi_bvalid), .S_AXI_BREADY(s_axi_bready),
        .S_AXI_ARADDR(s_axi_araddr), .S_AXI_ARPROT(s_axi_arprot), .S_AXI_ARVALID(s_axi_arvalid), .S_AXI_ARREADY(s_axi_arready),
        .S_AXI_RDATA(s_axi_rdata), .S_AXI_RRESP(s_axi_rresp), .S_AXI_RVALID(s_axi_rvalid), .S_AXI_RREADY(s_axi_rready),
        .ctrl_start(ctrl_start), .ctrl_soft_rst_n(ctrl_soft_rst_n),
        .core_busy(core_busy), .core_done(core_done), .core_out_valid(core_out_valid), .core_class_out(core_class_out)
    );

    // Instantiation AXI4-Stream Slave (Bổ sung core_busy)
    lenet5_conv_ip_v1_0_S_AXIS #(
        .C_S_AXIS_TDATA_WIDTH(C_S_AXIS_TDATA_WIDTH)
    ) u_s_axis (
        .S_AXIS_ACLK(aclk), 
        .S_AXIS_ARESETN(sys_rst_n),
        .S_AXIS_TREADY(s_axis_tready), .S_AXIS_TDATA(s_axis_tdata), .S_AXIS_TLAST(s_axis_tlast), .S_AXIS_TVALID(s_axis_tvalid),
        .core_busy(core_busy),
        .img_wr_addr(img_wr_addr), .img_wr_data(img_wr_data), .img_wr_en(img_wr_en), .img_loaded(img_loaded)
    );

    // Instantiation AXI4-Stream Master (Đã sửa lỗi m_axis_ready -> m_axis_tready)
    lenet5_conv_ip_v1_0_M_AXIS #(
        .C_M_AXIS_TDATA_WIDTH(C_M_AXIS_TDATA_WIDTH)
    ) u_m_axis (
        .M_AXIS_ACLK(aclk), 
        .M_AXIS_ARESETN(sys_rst_n),
        .M_AXIS_TVALID(m_axis_tvalid), .M_AXIS_TDATA(m_axis_tdata), .M_AXIS_TLAST(m_axis_tlast), .M_AXIS_TREADY(m_axis_tready),
        .core_out_valid(core_out_valid), .core_class_out(core_class_out)
    );

    // Instantiation LeNet-5 Core Engine
    lenet5_pipeline_core u_lenet5_core (
        .clk(aclk),
        .rst_n(sys_rst_n),
        .start(ctrl_start | img_loaded), // Tự kích hoạt khi nạp xong ảnh (DMA) hoặc bấm Start từ CPU (AXI-Lite)
        .busy(core_busy),
        .done(core_done),
        .img_rd_addr(img_rd_addr),
        .img_rd_data(img_rd_data),
        .rom_addr(rom_addr),
        .rom_dout(rom_dout),
        .class_out(core_class_out),
        .out_valid(core_out_valid)
    );

endmodule