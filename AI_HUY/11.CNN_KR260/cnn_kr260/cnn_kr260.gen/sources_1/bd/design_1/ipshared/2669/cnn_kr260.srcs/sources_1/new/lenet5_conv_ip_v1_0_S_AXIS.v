`timescale 1ns / 1ps
module lenet5_conv_ip_v1_0_S_AXIS # (
    parameter integer C_S_AXIS_TDATA_WIDTH = 8
)(
    input  wire  S_AXIS_ACLK,
    input  wire  S_AXIS_ARESETN,
    output wire  S_AXIS_TREADY,
    input  wire [C_S_AXIS_TDATA_WIDTH-1 : 0] S_AXIS_TDATA,
    input  wire  S_AXIS_TLAST,
    input  wire  S_AXIS_TVALID,
    // Tín hiệu báo trạng thái từ LeNet Core
    input  wire  core_busy,
    // Giao tiếp ghi vào RAM Ảnh (Image BRAM)
    output reg  [9:0]        img_wr_addr,
    output wire signed [7:0] img_wr_data,
    output wire              img_wr_en,
    output reg               img_loaded
);
    // Chỉ sẵn sàng nhận Stream khi Core RẢNH và CHƯA có ảnh mới đang chờ xử lý
    assign S_AXIS_TREADY = !core_busy && !img_loaded;
    assign img_wr_en     = S_AXIS_TVALID && S_AXIS_TREADY;
    assign img_wr_data   = $signed(S_AXIS_TDATA);
    always @(posedge S_AXIS_ACLK) begin
        if (!S_AXIS_ARESETN) begin
            img_wr_addr <= 10'd0;
            img_loaded  <= 1'b0;
        end else begin
            if (img_wr_en) begin
                if (S_AXIS_TLAST || (img_wr_addr == 10'd1023)) begin
                    img_wr_addr <= 10'd0;
                    img_loaded  <= 1'b1; // Báo đã nạp đủ 1,024 bytes (32x32)
                end else begin
                    img_wr_addr <= img_wr_addr + 1'b1;
                end
            end 
            // Xóa cờ img_loaded ngay khi LeNet Core chính thức bắt đầu xử lý (core_busy = 1)
            else if (core_busy && img_loaded) begin
                img_loaded <= 1'b0;
            end
        end
    end
endmodule
