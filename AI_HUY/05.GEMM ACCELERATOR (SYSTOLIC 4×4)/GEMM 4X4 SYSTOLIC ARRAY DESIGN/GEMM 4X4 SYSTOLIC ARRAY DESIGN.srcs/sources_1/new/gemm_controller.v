`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////

module gemm_controller
#(
    parameter TILE            = 4,
    parameter K_TOTAL         = 8,
    parameter K_PER_PHASE     = 4,
    parameter PIPELINE_DELAY  = 5  
)
(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       start,
    // Giao diện RAM A & B
    output reg        rd_a_en,
    output reg  [2:0] addr_a,
    output reg        rd_w_en,
    output reg  [2:0] addr_w,
    // Tín hiệu điều khiển
    output reg        load_w,
    output reg        compute_en,
    output reg        clear_acc,
    output reg        phase,
    output reg        acc_en,
    output reg        busy,
    output reg        done
);
    // 1. DỊNH NGHĨA CÁC TRẠNG THÁI FSM
    localparam IDLE     = 3'd0;
    localparam CLEAR    = 3'd1;
    localparam LOAD_W0  = 3'd2;
    localparam COMPUTE0 = 3'd3;
    localparam LOAD_W1  = 3'd4;
    localparam COMPUTE1 = 3'd5;
    localparam FINISH   = 3'd6;

    reg [2:0] state, next_state;
    reg [4:0] cnt;
    // 2. CHUYỂN TRẠNG THÁI VÀ BỘ ĐẾM COUNTER
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            cnt   <= 5'd0;
        end
        else begin
            state <= next_state;
            if (state != next_state)
                cnt <= 5'd0;
            else if (state != IDLE)
                cnt <= cnt + 1'b1;
            else
                cnt <= 5'd0;
        end
    end
    // 3. LOGIC CHUYỂN TRẠNG THÁI (NEXT STATE LOGIC)
    always @(*) begin
        next_state = state;
        case (state)
            IDLE: begin
                if (start)
                    next_state = CLEAR;
            end

            CLEAR: begin
                next_state = LOAD_W0;
            end
            LOAD_W0: begin
                // Cần 5 cycles (cnt = 0..4) để đọc RAM (1 cycle delay) + nạp 4 hàng Weight
                if (cnt == TILE)
                    next_state = COMPUTE0;
            end
            COMPUTE0: begin
                // Cần đủ time để đẩy A vào + thời gian chờ Psum cuối cùng chảy ra
                // PIPELINE_DELAY (5) + TILE (4) + Skewing_Tail (3) - 1 = 11 cycles
                if (cnt == (PIPELINE_DELAY + TILE + 2))
                    next_state = LOAD_W1;
            end
            LOAD_W1: begin
                if (cnt == TILE)
                    next_state = COMPUTE1;
            end
            COMPUTE1: begin
                if (cnt == (PIPELINE_DELAY + TILE + 2))
                    next_state = FINISH;
            end
            FINISH: begin
                if (!start)
                    next_state = IDLE;
            end

            default: next_state = IDLE;
        endcase
    end
    // 4. LOGIC TÍN HIỆU ĐẦU RA (OUTPUT LOGIC)
    always @(*) begin
        rd_a_en    = 1'b0;
        rd_w_en    = 1'b0;
        addr_a     = 3'd0;
        addr_w     = 3'd0;
        load_w     = 1'b0;
        compute_en = 1'b0;
        clear_acc  = 1'b0;
        acc_en     = 1'b0;
        phase      = 1'b0;
        done       = 1'b0;
        busy       = 1'b1;
        case (state)
            IDLE: begin
                busy = 1'b0;
            end
            CLEAR: begin
                clear_acc = 1'b1;
            end
            LOAD_W0: begin
                phase = 1'b0;
                // Đọc RAM B từ địa chỉ 3 giảm dần về 0
                if (cnt < TILE) begin
                    rd_w_en = 1'b1;
                    addr_w  = 3'd3 - cnt[2:0];
                end
                // Bật load_w lệch 1 cycle so với rd_w_en để khớp dữ liệu RAM trả về
                if (cnt >= 5'd1 && cnt <= TILE) begin
                    load_w = 1'b1;
                end
            end
            COMPUTE0: begin
                phase      = 1'b0;
                compute_en = 1'b1;
                // Đọc 4 cột đầu tiên của A (A[0] -> A[3])
                if (cnt < TILE) begin
                    rd_a_en = 1'b1;
                    addr_a  = cnt[2:0];
                end
                // Bật Accumulator đúng nhịp khi kết quả Col 0 chảy ra đáy mảng
                if (cnt >= PIPELINE_DELAY && cnt < (PIPELINE_DELAY + TILE)) begin
                    acc_en = 1'b1;
                end
            end

            LOAD_W1: begin
                phase = 1'b1;
                // Đọc RAM B từ địa chỉ 7 giảm dần về 4
                if (cnt < TILE) begin
                    rd_w_en = 1'b1;
                    addr_w  = 3'd7 - cnt[2:0];
                end
                if (cnt >= 5'd1 && cnt <= TILE) begin
                    load_w = 1'b1;
                end
            end
            COMPUTE1: begin
                phase      = 1'b1;
                compute_en = 1'b1;
                // Đọc 4 cột sau của A (A[4] -> A[7])
                if (cnt < TILE) begin
                    rd_a_en = 1'b1;
                    addr_a  = 3'd4 + cnt[2:0];
                end
                if (cnt >= PIPELINE_DELAY && cnt < (PIPELINE_DELAY + TILE)) begin
                    acc_en = 1'b1;
                end
            end
            FINISH: begin
                busy = 1'b0;
                done = 1'b1;
            end
            default: ;
        endcase
    end
endmodule
