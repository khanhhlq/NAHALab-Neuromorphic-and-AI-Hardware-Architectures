`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module axis_fsm_ctrl (
    input  wire        clk,
    input  wire        rst_n,
    // Giao tiếp AXI Stream Input (Slave - nhận luồng ảnh)
    input  wire        s_axis_tvalid,
    output reg         s_axis_tready,
    // Giao tiếp AXI Stream Output (Master - gửi kết quả)
    output reg         m_axis_tvalid,
    input  wire        m_axis_tready,
    output reg         m_axis_tlast,
    // Điều khiển các module nội bộ
    output reg         clear,        // Xóa bộ đếm line_buffer và acc_bram
    output reg [1:0]   tile_idx,     // Chỉ số kênh: 0 (R), 1 (G), 2 (B)
    output reg [9:0]   rd_addr       // Địa chỉ đọc kết quả từ BRAM (0 đến 899)
);
    // Định nghĩa các trạng thái FSM
    localparam S_IDLE       = 3'd0; // Chờ DMA phát tín hiệu bắt đầu
    localparam S_COMPUTE    = 3'd1; // Nhận luồng pixel và tính toán
    localparam S_WAIT_PIPE  = 3'd2; // Chờ xả hết dữ liệu trong Pipeline
    localparam S_CHECK_TILE = 3'd3; // Kiểm tra chuyển Tile
    localparam S_PREP_FLUSH = 3'd4; // Nạp trước địa chỉ 1 bù trễ BRAM
    localparam S_SEND_DATA  = 3'd5; // Streaming liên tục ra AXI Stream
    reg [2:0] state;
    reg [9:0] pixel_cnt; // Đếm 0 -> 1023 (1024 pixels / tile)
    reg [3:0] wait_cnt;  // Đếm chu kỳ chờ Pipeline
    // FSM Logic Chuyển trạng thái & Điều khiển
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= S_IDLE;
            pixel_cnt     <= 10'd0;
            wait_cnt      <= 4'd0;
            tile_idx      <= 2'd0;
            rd_addr       <= 10'd0;
            clear         <= 1'b0;
            s_axis_tready <= 1'b0;
            m_axis_tvalid <= 1'b0;
            m_axis_tlast  <= 1'b0;
        end else begin
            // Mặc định clear chỉ giữ mức cao trong đúng 1 chu kỳ clock
            clear <= 1'b0;
            case (state)
                // 1. CHỜ DMA BẮT ĐẦU TRUYỀN TILE 0
                S_IDLE: begin
                    tile_idx      <= 2'd0;
                    pixel_cnt     <= 10'd0;
                    rd_addr       <= 10'd0;
                    s_axis_tready <= 1'b0;
                    m_axis_tvalid <= 1'b0;
                    m_axis_tlast  <= 1'b0;
                    if (s_axis_tvalid) begin
                        clear <= 1'b1;      // Reset các bộ đếm trước 1 nhịp
                        state <= S_COMPUTE;
                    end
                end
                // 2. MỞ HANDSHAKE & NHẬN PIXEL
                S_COMPUTE: begin
                    s_axis_tready <= 1'b1; // Mở nhận dữ liệu từ DMA
                    if (s_axis_tvalid && s_axis_tready) begin
                        if (pixel_cnt == 10'd1023) begin
                            s_axis_tready <= 1'b0; // Khóa nhận khi đủ 1024 pixel
                            pixel_cnt     <= 10'd0;
                            wait_cnt      <= 4'd0;
                            state         <= S_WAIT_PIPE;
                        end else begin
                            pixel_cnt <= pixel_cnt + 1'b1;
                        end
                    end
                end
                // 3. CHỜ XẢ PIPELINE (Line Buffer -> PE -> BRAM)
                S_WAIT_PIPE: begin
                    if (wait_cnt == 4'd8) begin
                        wait_cnt <= 4'd0;
                        state    <= S_CHECK_TILE;
                    end else begin
                        wait_cnt <= wait_cnt + 1'b1;
                    end
                end
                // 4. KIỂM TRA CHUYỂN TILE HOẶC XẢ DỮ LIỆU
                S_CHECK_TILE: begin
                    if (tile_idx == 2'd2) begin
                        state   <= S_PREP_FLUSH;
                        rd_addr <= 10'd0; // BRAM bắt đầu nạp mem[0]
                    end else begin
                        tile_idx <= tile_idx + 1'b1;
                        clear    <= 1'b1; // Reset line_buffer cho Tile mới
                        state    <= S_COMPUTE;
                    end
                end
                // 5. CHUẨN BỊ STREAMING (Nạp trước địa chỉ 1 cho nhịp kế)
                S_PREP_FLUSH: begin
                    rd_addr       <= 10'd1; // BRAM đang ra mem[0], chuẩn bị nạp mem[1]
                    m_axis_tvalid <= 1'b1;  // Dựng cờ Valid đẩy mem[0] ra bus
                    m_axis_tlast  <= 1'b0;
                    state         <= S_SEND_DATA;
                end
                // 6. XẢ KẾT QUẢ TỐC ĐỘ CAO (1 PIXEL / CLOCK)
                S_SEND_DATA: begin
                    if (m_axis_tready) begin
                        if (rd_addr == 10'd900) begin
                            m_axis_tvalid <= 1'b0;
                            m_axis_tlast  <= 1'b0;
                            rd_addr       <= 10'd0;
                            state         <= S_IDLE; // Hoàn thành 1 bức ảnh
                        end else begin
                            rd_addr <= rd_addr + 1'b1;
                            // Bật m_axis_tlast đúng nhịp truyền pixel cuối cùng (mem[899])
                            if (rd_addr == 10'd899)
                                m_axis_tlast <= 1'b1;
                        end
                    end
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule