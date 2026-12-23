`timescale 1ns / 1ps
module gemm_controller
#(
    parameter TILE            = 8,
    parameter K_TOTAL         = 16,
    parameter K_PER_PHASE     = 8,
    parameter PIPELINE_DELAY  = 9
)
(
    input  wire       clk,
    input  wire       rst_n,
    input  wire       start,
    // Giao dien RAM A & B (addr rong 4 bit: encoding row/col-index + phase)
    output reg        rd_a_en,
    output reg  [3:0] addr_a,
    output reg        rd_w_en,
    output reg  [3:0] addr_w,
    // Tin hieu dieu khien
    output reg        load_w,
    output reg        compute_en,
    output reg        clear_acc,
    output reg        phase,
    output reg        acc_en,
    output reg        busy,
    output reg        done
);
    // 1. DINH NGHIA CAC TRANG THAI FSM (y het ban goc)
    localparam IDLE     = 3'd0;
    localparam CLEAR    = 3'd1;
    localparam LOAD_W0  = 3'd2;
    localparam COMPUTE0 = 3'd3;
    localparam LOAD_W1  = 3'd4;
    localparam COMPUTE1 = 3'd5;
    localparam FINISH   = 3'd6;
 
    reg [2:0] state, next_state;
    reg [5:0] cnt; // mo rong tu 5-bit len 6-bit vi TILE=8 can dem toi ~23
 
    // 2. CHUYEN TRANG THAI VA BO DEM COUNTER (y het ban goc)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= IDLE;
            cnt   <= 6'd0;
        end
        else begin
            state <= next_state;
            if (state != next_state)
                cnt <= 6'd0;
            else if (state != IDLE)
                cnt <= cnt + 1'b1;
            else
                cnt <= 6'd0;
        end
    end
 
    // 3. LOGIC CHUYEN TRANG THAI (NEXT STATE LOGIC) - y het ban goc, chi doi
    //    nguong so sanh theo TILE/PIPELINE_DELAY moi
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
                if (cnt == TILE)
                    next_state = COMPUTE0;
            end
            COMPUTE0: begin
                if (cnt == (PIPELINE_DELAY + 2*TILE - 2))
                    next_state = LOAD_W1;
            end
            LOAD_W1: begin
                if (cnt == TILE)
                    next_state = COMPUTE1;
            end
            COMPUTE1: begin
                if (cnt == (PIPELINE_DELAY + 2*TILE - 2))
                    next_state = FINISH;
            end
            FINISH: begin
                if (!start)
                    next_state = IDLE;
            end
            default: next_state = IDLE;
        endcase
    end
 
    // 4. LOGIC TIN HIEU DAU RA (OUTPUT LOGIC) - y het ban goc, chi doi
    //    hang so TILE, K_TOTAL, K_PER_PHASE va do rong addr
    always @(*) begin
        rd_a_en    = 1'b0;
        rd_w_en    = 1'b0;
        addr_a     = 4'd0;
        addr_w     = 4'd0;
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
                // Doc RAM B tu dia chi (TILE-1) giam dan ve 0
                if (cnt < TILE) begin
                    rd_w_en = 1'b1;
                    addr_w  = (TILE - 1) - cnt[3:0];
                end
                if (cnt >= 6'd1 && cnt <= TILE) begin
                    load_w = 1'b1;
                end
            end
            COMPUTE0: begin
                phase      = 1'b0;
                compute_en = 1'b1;
                // Doc TILE cot dau tien cua A (A[0] -> A[TILE-1])
                if (cnt < TILE) begin
                    rd_a_en = 1'b1;
                    addr_a  = cnt[3:0];
                end
                // Bat Accumulator dung nhip khi ket qua Col 0 chay ra day mang
                if (cnt >= PIPELINE_DELAY && cnt < (PIPELINE_DELAY + TILE)) begin
                    acc_en = 1'b1;
                end
            end
            LOAD_W1: begin
                phase = 1'b1;
                // Doc RAM B tu dia chi (K_TOTAL-1) giam dan ve TILE
                if (cnt < TILE) begin
                    rd_w_en = 1'b1;
                    addr_w  = (K_TOTAL - 1) - cnt[3:0];
                end
                if (cnt >= 6'd1 && cnt <= TILE) begin
                    load_w = 1'b1;
                end
            end
            COMPUTE1: begin
                phase      = 1'b1;
                compute_en = 1'b1;
                // Doc TILE cot sau cua A (A[TILE] -> A[K_TOTAL-1])
                if (cnt < TILE) begin
                    rd_a_en = 1'b1;
                    addr_a  = TILE[3:0] + cnt[3:0];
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