`timescale 1ns / 1ps
///////////////////////
module relu_axis (
    // AXI4-Stream Slave Interface
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire [7:0]  s_axis_tdata,
    // AXI4-Stream Master Interface
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready,
    output wire [7:0]  m_axis_tdata
);
    // Mạch tổ hợp 0-cycle latency: Truyền thẳng tín hiệu bắt tay
    assign m_axis_tvalid = s_axis_tvalid;
    assign s_axis_tready = m_axis_tready;
    // ReLU: Nếu bit MSB (bit 7) = 1 (số âm) -> ép về 0, ngược lại giữ nguyên
    assign m_axis_tdata  = (s_axis_tdata[7] == 1'b1) ? 8'h00 : s_axis_tdata;
endmodule