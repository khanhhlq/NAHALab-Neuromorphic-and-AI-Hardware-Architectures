`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module conv2d_tiling_top (
    input  wire        clk,
    input  wire        rst_n,
    
    // 9 cổng nạp Kernel từ bên ngoài (INT8)
    input  wire signed [7:0] k00, k01, k02,
    input  wire signed [7:0] k10, k11, k12,
    input  wire signed [7:0] k20, k21, k22,

    // Giao tiếp AXI-Stream Input (Slave - 8 bit)
    input  wire [7:0]  s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    
    // Giao tiếp AXI-Stream Output (Master - 32 bit)
    output wire [31:0] m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready,
    output wire        m_axis_tlast
);

    wire        clear;
    wire [1:0]  tile_idx;
    wire [9:0]  rd_addr;
    wire        lb_valid_out;
    wire [7:0]  w00, w01, w02, w10, w11, w12, w20, w21, w22;
    wire        pe_valid_out;
    wire [31:0] pe_data_out;

    wire stream_in_accept = s_axis_tvalid & s_axis_tready;
    wire bram_rd_en       = m_axis_tready | ~m_axis_tvalid;

    // 1. Pipeline Register cho Kernel: Tối ưu Setup Time trên KR260
    reg signed [7:0] k00_r, k01_r, k02_r;
    reg signed [7:0] k10_r, k11_r, k12_r;
    reg signed [7:0] k20_r, k21_r, k22_r;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            k00_r <= 8'sd0; k01_r <= 8'sd0; k02_r <= 8'sd0;
            k10_r <= 8'sd0; k11_r <= 8'sd0; k12_r <= 8'sd0;
            k20_r <= 8'sd0; k21_r <= 8'sd0; k22_r <= 8'sd0;
        end else begin
            k00_r <= k00; k01_r <= k01; k02_r <= k02;
            k10_r <= k10; k11_r <= k11; k12_r <= k12;
            k20_r <= k20; k21_r <= k21; k22_r <= k22;
        end
    end

    // 2. FSM Controller điều khiển luồng AXI-Stream & Tile
    axis_fsm_ctrl u_fsm (
        .clk            (clk),
        .rst_n          (rst_n),
        .s_axis_tvalid  (s_axis_tvalid),
        .s_axis_tready  (s_axis_tready),
        .m_axis_tvalid  (m_axis_tvalid),
        .m_axis_tready  (m_axis_tready),
        .m_axis_tlast   (m_axis_tlast),
        .clear          (clear),
        .tile_idx       (tile_idx),
        .rd_addr        (rd_addr)
    );

    // 3. Line Buffer 3x3
    line_buffer_3x3 u_line_buffer (
        .clk            (clk),
        .rst_n          (rst_n),
        .clear          (clear),
        .in_valid       (stream_in_accept),
        .in_data        (s_axis_tdata), 
        .out_valid      (lb_valid_out),
        .win_00(w00), .win_01(w01), .win_02(w02),
        .win_10(w10), .win_11(w11), .win_12(w12),
        .win_20(w20), .win_21(w21), .win_22(w22)
    );

    // 4. Processing Element (Nhân ma trận tích lũy với Kernel đã chốt thanh ghi)
    conv_pe u_conv_pe (
        .clk            (clk),
        .rst_n          (rst_n),
        .in_valid       (lb_valid_out),
        .win_00(w00), .win_01(w01), .win_02(w02),
        .win_10(w10), .win_11(w11), .win_12(w12),
        .win_20(w20), .win_21(w21), .win_22(w22),
        .k00(k00_r), .k01(k01_r), .k02(k02_r),
        .k10(k10_r), .k11(k11_r), .k12(k12_r),
        .k20(k20_r), .k21(k21_r), .k22(k22_r),
        .out_valid      (pe_valid_out),
        .conv_out       (pe_data_out)
    );

    // 5. Accumulator BRAM
    acc_bram u_acc_bram (
        .clk            (clk),
        .rst_n          (rst_n),
        .clear          (clear),
        .tile_idx       (tile_idx),
        .conv_valid     (pe_valid_out),
        .conv_out       (pe_data_out),
        .rd_addr        (rd_addr),
        .rd_en          (bram_rd_en),   
        .rd_data        (m_axis_tdata)
    );

endmodule