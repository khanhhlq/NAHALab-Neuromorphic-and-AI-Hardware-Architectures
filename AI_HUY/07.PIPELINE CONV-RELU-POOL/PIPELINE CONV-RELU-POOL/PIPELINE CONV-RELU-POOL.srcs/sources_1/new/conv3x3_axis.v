`timescale 1ns / 1ps
///////////////////////
module conv3x3_axis #(
    parameter IMG_WIDTH = 6
) (
    input  wire       clk,
    input  wire       rst_n,
    // AXI4-Stream Slave Interface
    input  wire [7:0] s_axis_tdata,
    input  wire       s_axis_tvalid,
    output wire       s_axis_tready,
    // AXI4-Stream Master Interface
    output wire [7:0] m_axis_tdata,
    output wire       m_axis_tvalid,
    input  wire       m_axis_tready
);
    localparam ST_LOAD_KERNEL = 1'b0;
    localparam ST_CONV        = 1'b1;
    reg state;
    reg signed [7:0] kernel [0:8];
    reg [3:0] kernel_cnt;
    // Phân luồng Ready
    wire win_gen_s_ready;
    assign s_axis_tready = (state == ST_LOAD_KERNEL) ? 1'b1 : win_gen_s_ready;
    // FSM Nạp Kernel
    integer k;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= ST_LOAD_KERNEL;
            kernel_cnt <= 4'd0;
            for (k = 0; k < 9; k = k + 1) kernel[k] <= 8'sd0;
        end else if (state == ST_LOAD_KERNEL && s_axis_tvalid) begin
            kernel[kernel_cnt] <= $signed(s_axis_tdata);
            if (kernel_cnt == 4'd8) begin
                state <= ST_CONV;
            end else begin
                kernel_cnt <= kernel_cnt + 1'b1;
            end
        end
    end
    // Tín hiệu kết nối tới Window Generator
    wire [7:0] win_gen_s_data  = s_axis_tdata;
    wire       win_gen_s_valid = (state == ST_CONV) ? s_axis_tvalid : 1'b0;
    wire signed [7:0] w00, w01, w02;
    wire signed [7:0] w10, w11, w12;
    wire signed [7:0] w20, w21, w22;
    wire              win_valid;
    window_3x3_gen #(
        .DATA_WIDTH(8),
        .IMG_WIDTH(IMG_WIDTH)
    ) u_window_gen (
        .clk(clk),
        .rst_n(rst_n),
        .s_axis_tdata(win_gen_s_data),
        .s_axis_tvalid(win_gen_s_valid),
        .s_axis_tready(win_gen_s_ready),
        .m_axis_tready(m_axis_tready),
        .win_00(w00), .win_01(w01), .win_02(w02),
        .win_10(w10), .win_11(w11), .win_12(w12),
        .win_20(w20), .win_21(w21), .win_22(w22),
        .win_valid(win_valid)
    );
    // Tính toán MAC 20-bit Signed (Combinational Logic)
    wire signed [19:0] mac_full;
    assign mac_full = (w00 * kernel[0]) + (w01 * kernel[1]) + (w02 * kernel[2]) +
                      (w10 * kernel[3]) + (w11 * kernel[4]) + (w12 * kernel[5]) +
                      (w20 * kernel[6]) + (w21 * kernel[7]) + (w22 * kernel[8]);
    // Saturation Clipping [-128, 127]
    wire signed [7:0] mac_sat;
    assign mac_sat = (mac_full > 20'sd127)  ? 8'sd127 :
                     (mac_full < -20'sd128) ? -8'sd128 : mac_full[7:0];
    // Kết nối Master AXI4-Stream
    assign m_axis_tvalid = (state == ST_CONV) ? win_valid : 1'b0;
    assign m_axis_tdata  = mac_sat;
endmodule
