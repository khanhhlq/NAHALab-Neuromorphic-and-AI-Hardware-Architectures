`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module conv2d_tiling_wrapper #(
    parameter IN_DATA_WIDTH  = 8,
    parameter OUT_DATA_WIDTH = 32
)(
    input  wire        clk,
    input  wire        rst_n,

    // 1. AXI4-Lite Slave Interface (Giao tiếp ghi/đọc Kernel từ CPU/PYNQ)
    input  wire [5:0]  s_axi_awaddr,
    input  wire        s_axi_awvalid,
    output wire        s_axi_awready,
    input  wire [31:0] s_axi_wdata,
    input  wire [3:0]  s_axi_wstrb,
    input  wire        s_axi_wvalid,
    output wire        s_axi_wready,
    output wire [1:0]  s_axi_bresp,
    output wire        s_axi_bvalid,
    input  wire        s_axi_bready,

    input  wire [5:0]  s_axi_araddr,
    input  wire        s_axi_arvalid,
    output wire        s_axi_arready,
    output reg  [31:0] s_axi_rdata,
    output wire [1:0]  s_axi_rresp,
    output reg         s_axi_rvalid,
    input  wire        s_axi_rready,

    // 2. AXI4-Stream Slave Interface (Luồng Pixel vào)
    input  wire [IN_DATA_WIDTH-1:0]  s_axis_tdata,
    input  wire                      s_axis_tvalid,
    output wire                      s_axis_tready,

    // 3. AXI4-Stream Master Interface (Luồng Kết quả ra)
    output wire [OUT_DATA_WIDTH-1:0] m_axis_tdata,
    output wire                      m_axis_tvalid,
    input  wire                      m_axis_tready,
    output wire                      m_axis_tlast
);

    // Mảng 9 thanh ghi lưu Kernel (INT8)
    reg signed [7:0] kernel_regs [0:8];

    // Logic Ghi AXI-Lite
    reg awready_r, wready_r, bvalid_r;
    assign s_axi_awready = awready_r;
    assign s_axi_wready  = wready_r;
    assign s_axi_bvalid  = bvalid_r;
    assign s_axi_bresp   = 2'b00;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            awready_r <= 1'b0;
            wready_r  <= 1'b0;
            bvalid_r  <= 1'b0;
            kernel_regs[0] <= 8'sd0; kernel_regs[1] <= 8'sd0; kernel_regs[2] <= 8'sd0;
            kernel_regs[3] <= 8'sd0; kernel_regs[4] <= 8'sd0; kernel_regs[5] <= 8'sd0;
            kernel_regs[6] <= 8'sd0; kernel_regs[7] <= 8'sd0; kernel_regs[8] <= 8'sd0;
        end else begin
            if (~awready_r && s_axi_awvalid && s_axi_wvalid) begin
                awready_r <= 1'b1;
                wready_r  <= 1'b1;
                if (s_axi_awaddr[5:2] < 4'd9) begin
                    kernel_regs[s_axi_awaddr[5:2]] <= s_axi_wdata[7:0];
                end
            end else begin
                awready_r <= 1'b0;
                wready_r  <= 1'b0;
            end

            if (awready_r && s_axi_awvalid && wready_r && s_axi_wvalid && ~bvalid_r) begin
                bvalid_r <= 1'b1;
            end else if (s_axi_bready && bvalid_r) begin
                bvalid_r <= 1'b0;
            end
        end
    end

    // Logic Đọc AXI-Lite (Kiểm tra thanh ghi)
    reg arready_r;
    assign s_axi_arready = arready_r;
    assign s_axi_rresp   = 2'b00;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            arready_r    <= 1'b0;
            s_axi_rvalid <= 1'b0;
            s_axi_rdata  <= 32'd0;
        end else begin
            if (~arready_r && s_axi_arvalid) begin
                arready_r    <= 1'b1;
                s_axi_rvalid <= 1'b1;
                if (s_axi_araddr[5:2] < 4'd9) begin
                    s_axi_rdata <= {{24{kernel_regs[s_axi_araddr[5:2]][7]}}, kernel_regs[s_axi_araddr[5:2]]};
                end else begin
                    s_axi_rdata <= 32'd0;
                end
            end else begin
                arready_r <= 1'b0;
            end

            if (s_axi_rvalid && s_axi_rready) begin
                s_axi_rvalid <= 1'b0;
            end
        end
    end

    // Kết nối Core Top
    conv2d_tiling_top u_conv2d_tiling_top (
        .clk           (clk),
        .rst_n         (rst_n),
        .k00(kernel_regs[0]), .k01(kernel_regs[1]), .k02(kernel_regs[2]),
        .k10(kernel_regs[3]), .k11(kernel_regs[4]), .k12(kernel_regs[5]),
        .k20(kernel_regs[6]), .k21(kernel_regs[7]), .k22(kernel_regs[8]),
        .s_axis_tdata  (s_axis_tdata),
        .s_axis_tvalid (s_axis_tvalid),
        .s_axis_tready (s_axis_tready),
        .m_axis_tdata  (m_axis_tdata),
        .m_axis_tvalid (m_axis_tvalid),
        .m_axis_tready (m_axis_tready),
        .m_axis_tlast  (m_axis_tlast)
    );

endmodule