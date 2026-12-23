`timescale 1ns / 1ps

module gemm_axi_stream_wrapper
#(
    parameter DATA_IN_WIDTH  = 8,   // int8 Input
    parameter DATA_OUT_WIDTH = 32,  // int32 Output
    parameter MATRIX_A_BYTES = 128, // 8 x 16
    parameter MATRIX_W_BYTES = 128, // 16 x 8
    parameter MATRIX_C_ELEMS = 64   // 8 x 8
)
(
    input  wire                      clk,
    input  wire                      rst_n,

    // ----------------------------------------------------
    // AXI4-Stream Slave Interface (S_AXIS) - Input int8
    // ----------------------------------------------------
    input  wire [DATA_IN_WIDTH-1:0]  s_axis_tdata,
    input  wire                      s_axis_tvalid,
    output wire                      s_axis_tready,
    input  wire                      s_axis_tlast,

    // ----------------------------------------------------
    // AXI4-Stream Master Interface (M_AXIS) - Output int32
    // ----------------------------------------------------
    output wire [DATA_OUT_WIDTH-1:0] m_axis_tdata,
    output wire                      m_axis_tvalid,
    input  wire                      m_axis_tready,
    output wire                      m_axis_tlast
);

    // FSM States
    localparam STATE_RX      = 2'd0; // Nhận ma trận A và W qua S_AXIS
    localparam STATE_START   = 2'd1; // Tạo xung kích hoạt GEMM
    localparam STATE_COMPUTE = 2'd2; // Chờ tính toán hoàn thành
    localparam STATE_TX      = 2'd3; // Truyền ma trận C ra M_AXIS

    reg [1:0] state;
    reg [8:0] rx_cnt; // Đếm từ 0 đến 255 (128 bytes A + 128 bytes W)
    reg [5:0] tx_cnt; // Đếm từ 0 đến 63 (64 phần tử int32)

    reg start_reg;
    wire busy, done;

    // Tín hiệu kết nối với Top Level GEMM Accelerator
    wire ext_wr_a_en;
    wire [6:0] ext_wr_a_addr;
    wire signed [7:0] ext_wr_a_data;

    wire ext_wr_w_en;
    wire [6:0] ext_wr_w_addr;
    wire signed [7:0] ext_wr_w_data;

    wire [2:0] rd_row;
    wire signed [31:0] c_out0, c_out1, c_out2, c_out3;
    wire signed [31:0] c_out4, c_out5, c_out6, c_out7;

    // Logic giải mã nạp dữ liệu vào BRAM A & BRAM W
    assign ext_wr_a_en   = (state == STATE_RX) && s_axis_tvalid && (rx_cnt < MATRIX_A_BYTES);
    assign ext_wr_a_addr = rx_cnt[6:0];
    assign ext_wr_a_data = s_axis_tdata;

    assign ext_wr_w_en   = (state == STATE_RX) && s_axis_tvalid && (rx_cnt >= MATRIX_A_BYTES) && (rx_cnt < (MATRIX_A_BYTES + MATRIX_W_BYTES));
    assign ext_wr_w_addr = (rx_cnt - MATRIX_A_BYTES);
    assign ext_wr_w_data = s_axis_tdata;

    assign s_axis_tready = (state == STATE_RX);

    // Logic đọc kết quả từ Accumulator Buffer ra M_AXIS
    assign rd_row = tx_cnt[5:3]; // Đọc từng hàng (0 đến 7)

    wire signed [31:0] c_out_arr [0:7];
    assign c_out_arr[0] = c_out0; assign c_out_arr[1] = c_out1;
    assign c_out_arr[2] = c_out2; assign c_out_arr[3] = c_out3;
    assign c_out_arr[4] = c_out4; assign c_out_arr[5] = c_out5;
    assign c_out_arr[6] = c_out6; assign c_out_arr[7] = c_out7;

    wire [2:0] col_idx   = tx_cnt[2:0]; // Tách từng cột (0 đến 7)
    assign m_axis_tdata  = c_out_arr[col_idx];
    assign m_axis_tvalid = (state == STATE_TX);
    assign m_axis_tlast  = (state == STATE_TX) && (tx_cnt == MATRIX_C_ELEMS - 1);

    // Finite State Machine (FSM)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state     <= STATE_RX;
            rx_cnt    <= 9'd0;
            tx_cnt    <= 6'd0;
            start_reg <= 1'b0;
        end else begin
            case (state)
                STATE_RX: begin
                    start_reg <= 1'b0;
                    if (s_axis_tvalid && s_axis_tready) begin
                        // Chỉ chuyển state khi nhận đủ 256 bytes (128A + 128W)
                        if (rx_cnt == (MATRIX_A_BYTES + MATRIX_W_BYTES - 1)) begin
                            state  <= STATE_START;
                            rx_cnt <= 9'd0;
                        end else begin
                            rx_cnt <= rx_cnt + 1'b1;
                        end
                    end
                end

                STATE_START: begin
                    start_reg <= 1'b1; // Phát xung start 1 chu kỳ clock
                    state     <= STATE_COMPUTE;
                end

                STATE_COMPUTE: begin
                    start_reg <= 1'b0;
                    if (done) begin
                        state  <= STATE_TX;
                        tx_cnt <= 6'd0;
                    end
                end

                STATE_TX: begin
                    if (m_axis_tvalid && m_axis_tready) begin
                        if (tx_cnt == MATRIX_C_ELEMS - 1) begin
                            state  <= STATE_RX; // Quay về nhận ma trận tiếp theo
                            tx_cnt <= 6'd0;
                        end else begin
                            tx_cnt <= tx_cnt + 1'b1;
                        end
                    end
                end

                default: state <= STATE_RX;
            endcase
        end
    end

    // Instance Module Top Level
    gemm_accelerator_top u_gemm_top (
        .clk           (clk),
        .rst_n         (rst_n),
        .start         (start_reg),
        .busy          (busy),
        .done          (done),
        .ext_wr_a_en   (ext_wr_a_en),
        .ext_wr_a_addr (ext_wr_a_addr),
        .ext_wr_a_data (ext_wr_a_data),
        .ext_wr_w_en   (ext_wr_w_en),
        .ext_wr_w_addr (ext_wr_w_addr),
        .ext_wr_w_data (ext_wr_w_data),
        .rd_row        (rd_row),
        .c_out0        (c_out0),
        .c_out1        (c_out1),
        .c_out2        (c_out2),
        .c_out3        (c_out3),
        .c_out4        (c_out4),
        .c_out5        (c_out5),
        .c_out6        (c_out6),
        .c_out7        (c_out7)
    );

endmodule