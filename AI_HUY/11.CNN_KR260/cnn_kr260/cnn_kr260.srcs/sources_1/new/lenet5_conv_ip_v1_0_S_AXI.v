`timescale 1ns / 1ps
module lenet5_conv_ip_v1_0_S_AXI # (
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 4
)(
    // Control & Status Signals giao tiếp với LeNet Core
    output reg        ctrl_start,
    output reg        ctrl_soft_rst_n,
    input  wire       core_busy,
    input  wire       core_done,
    input  wire       core_out_valid,
    input  wire [3:0] core_class_out,

    // Bus AXI4-Lite Signals
    input  wire  S_AXI_ACLK,
    input  wire  S_AXI_ARESETN,
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_AWADDR,
    input  wire [2 : 0] S_AXI_AWPROT,
    input  wire  S_AXI_AWVALID,
    output reg   S_AXI_AWREADY,
    input  wire [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_WDATA,
    input  wire [(C_S_AXI_DATA_WIDTH/8)-1 : 0] S_AXI_WSTRB,
    input  wire  S_AXI_WVALID,
    output reg   S_AXI_WREADY,
    output reg  [1 : 0] S_AXI_BRESP,
    output reg   S_AXI_BVALID,
    input  wire  S_AXI_BREADY,
    input  wire [C_S_AXI_ADDR_WIDTH-1 : 0] S_AXI_ARADDR,
    input  wire [2 : 0] S_AXI_ARPROT,
    input  wire  S_AXI_ARVALID,
    output reg   S_AXI_ARREADY,
    output reg  [C_S_AXI_DATA_WIDTH-1 : 0] S_AXI_RDATA,
    output reg  [1 : 0] S_AXI_RRESP,
    output reg   S_AXI_RVALID,
    input  wire  S_AXI_RREADY
);

    reg [C_S_AXI_DATA_WIDTH-1:0] slv_reg0; // Control Register (Bit 0: Start, Bit 1: Soft Reset)

    //--------------------------------------------------------------------------
    // 1. Logic Ghi AXI4-Lite (Write Channel)
    //--------------------------------------------------------------------------
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            S_AXI_AWREADY   <= 1'b0;
            S_AXI_WREADY    <= 1'b0;
            S_AXI_BVALID    <= 1'b0;
            S_AXI_BRESP     <= 2'b00;
            slv_reg0        <= 32'h0000_0002; // Mặc định Bit 1 (Soft Reset) = 1
            ctrl_start      <= 1'b0;
            ctrl_soft_rst_n <= 1'b1;
        end else begin
            // Mặc định tự động xóa pulse start sau 1 nhịp clock
            ctrl_start <= 1'b0;

            // Bắt tay ghi đồng thời (Chỉ cho phép ghi khi không có phản hồi BVALID đang chờ)
            if (!S_AXI_AWREADY && S_AXI_AWVALID && S_AXI_WVALID && !S_AXI_BVALID) begin
                S_AXI_AWREADY <= 1'b1;
                S_AXI_WREADY  <= 1'b1;
                S_AXI_BVALID  <= 1'b1;
                S_AXI_BRESP   <= 2'b00; // OKAY response

                // Ghi dữ liệu trực tiếp vào Register khi bắt tay thành công
                if (S_AXI_AWADDR[3:2] == 2'b00) begin
                    slv_reg0        <= S_AXI_WDATA;
                    ctrl_start      <= S_AXI_WDATA[0]; // Xung kích hoạt 1 chu kỳ
                    ctrl_soft_rst_n <= S_AXI_WDATA[1];
                end
            end else begin
                S_AXI_AWREADY <= 1'b0;
                S_AXI_WREADY  <= 1'b0;
            end

            // Giải phóng BVALID khi Master sẵn sàng nhận (BREADY = 1)
            if (S_AXI_BREADY && S_AXI_BVALID) begin
                S_AXI_BVALID <= 1'b0;
            end
        end
    end

    //--------------------------------------------------------------------------
    // 2. Logic Đọc AXI4-Lite (Read Channel)
    //--------------------------------------------------------------------------
    always @(posedge S_AXI_ACLK) begin
        if (!S_AXI_ARESETN) begin
            S_AXI_ARREADY <= 1'b0;
            S_AXI_RVALID  <= 1'b0;
            S_AXI_RRESP   <= 2'b00;
            S_AXI_RDATA   <= 32'd0;
        end else begin
            // Chỉ chấp nhận địa chỉ đọc mới khi kênh đọc cũ đã trống (RVALID = 0)
            if (!S_AXI_ARREADY && S_AXI_ARVALID && !S_AXI_RVALID) begin
                S_AXI_ARREADY <= 1'b1;
                S_AXI_RVALID  <= 1'b1;
                S_AXI_RRESP   <= 2'b00; // OKAY response

                // Phản hồi dữ liệu ngay lập tức theo địa chỉ đọc
                case (S_AXI_ARADDR[3:2])
                    2'b00: S_AXI_RDATA <= slv_reg0;
                    2'b01: S_AXI_RDATA <= {29'd0, core_out_valid, core_done, core_busy};
                    2'b10: S_AXI_RDATA <= {28'd0, core_class_out};
                    default: S_AXI_RDATA <= 32'd0;
                endcase
            end else begin
                S_AXI_ARREADY <= 1'b0;
                if (S_AXI_RREADY && S_AXI_RVALID) begin
                    S_AXI_RVALID <= 1'b0;
                end
            end
        end
    end
endmodule