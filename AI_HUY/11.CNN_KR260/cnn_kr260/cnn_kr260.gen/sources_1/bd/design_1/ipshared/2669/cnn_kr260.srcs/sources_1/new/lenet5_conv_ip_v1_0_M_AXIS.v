`timescale 1ns / 1ps

module lenet5_conv_ip_v1_0_M_AXIS # (
    parameter integer C_M_AXIS_TDATA_WIDTH = 8
)(
    input  wire  M_AXIS_ACLK,
    input  wire  M_AXIS_ARESETN,
    output reg   M_AXIS_TVALID,
    output reg  [C_M_AXIS_TDATA_WIDTH-1 : 0] M_AXIS_TDATA,
    output reg   M_AXIS_TLAST,
    input  wire  M_AXIS_TREADY,

    // Giao tiếp từ LeNet Core
    input  wire       core_out_valid,
    input  wire [3:0] core_class_out
);

    always @(posedge M_AXIS_ACLK) begin
        if (!M_AXIS_ARESETN) begin
            M_AXIS_TVALID <= 1'b0;
            M_AXIS_TDATA  <= 8'd0;
            M_AXIS_TLAST  <= 1'b0;
        end else begin
            if (core_out_valid) begin
                M_AXIS_TVALID <= 1'b1;
                M_AXIS_TDATA  <= {4'b0000, core_class_out};
                M_AXIS_TLAST  <= 1'b1;
            end else if (M_AXIS_TVALID && M_AXIS_TREADY) begin
                M_AXIS_TVALID <= 1'b0;
                M_AXIS_TLAST  <= 1'b0;
            end
        end
    end
endmodule
