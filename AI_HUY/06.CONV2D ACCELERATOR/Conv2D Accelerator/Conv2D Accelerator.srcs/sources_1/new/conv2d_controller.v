`timescale 1ns / 1ps
////////////////////////////////////////
module conv2d_controller (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        start,
    output reg         done,
    // Giao tiếp BRAM Input Image (16x16 = 256 B)
    output reg  [7:0]  img_raddr,
    input  wire [7:0]  img_dout,
    // Giao tiếp BRAM im2col Buffer (9x196 = 1764 B)
    output reg         im2col_we,
    output reg  [10:0] im2col_waddr,
    output reg  [7:0]  im2col_din,
    output reg  [10:0] im2col_raddr,
    input  wire [7:0]  im2col_dout,
    // Giao tiếp BRAM Weight (8x9 = 72 B)
    output reg  [6:0]  w_raddr,
    input  wire [7:0]  w_dout,
    // Giao tiếp BRAM Output (8x196 = 1568 x 32-bit)
    output reg         out_we,
    output reg  [10:0] out_waddr,
    output reg  [31:0] out_din
);
    // Trạng thái FSM
    localparam STATE_IDLE       = 3'd0; // Chờ lệnh start
    localparam STATE_IM2COL     = 3'd1; // Đang biến đổi ảnh thành ma trận Im2col
    localparam STATE_IM2COL_DN  = 3'd2; // Hoàn tất nốt điểm ảnh Im2col cuối cùng
    localparam STATE_GEMM       = 3'd3; // Đang tính nhân ma trận (MAC)
    localparam STATE_GEMM_DN    = 3'd4; // Ghi điểm ảnh GEMM cuối cùng vào BRAM
    localparam STATE_DONE       = 3'd5; // Báo xong
    reg [2:0] state;

    // Bộ đếm cho IM2COL (1764 bước)
    reg [10:0] im2col_rd_cnt;
    reg [10:0] im2col_waddr_cnt;
    reg        im2col_valid_d;
    // Bộ đếm tọa độ Img 
    reg [3:0] pr, pc; // Patch Row (0..13), Patch Col (0..13)
    reg [1:0] kr, kc; // Kernel Row (0..2), Kernel Col (0..2)
    reg [3:0] next_pr, next_pc;
    reg [1:0] next_kr, next_kc;
    // Bộ đếm cho GEMM 
    reg [2:0] gemm_f; // Quản lý Filter đang tính (0..7)
    reg [7:0] gemm_p; // Quản lý Vùng trượt / Pixel (0..195)
    reg [3:0] gemm_k; // Quản lý Phần tử Kernel (0..8)
    reg [2:0] next_gemm_f;
    reg [7:0] next_gemm_p;
    reg [3:0] next_gemm_k;
    // Pipeline trễ 1 clock cho GEMM
    reg [2:0] d_gemm_f;
    reg [7:0] d_gemm_p;
    reg [3:0] d_gemm_k;
    reg       gemm_valid_d;
    reg [10:0] out_waddr_cnt;
    // Thanh ghi nhân tích lũy
    reg signed [31:0] accum;
    // Ép kiểu Signed chuẩn xác cho phép nhân
    wire signed [8:0]  img_s = {1'b0, im2col_dout}; 
    wire signed [7:0]  w_s   = w_dout;              
    wire signed [16:0] prod  = img_s * w_s;
    // Hàm chuyển đổi k * 196 không dùng bộ nhân 
    function [10:0] mult_196;
        input [3:0] k;
        begin
            case (k)
                4'd0: mult_196 = 11'd0;
                4'd1: mult_196 = 11'd196;
                4'd2: mult_196 = 11'd392;
                4'd3: mult_196 = 11'd588;
                4'd4: mult_196 = 11'd784;
                4'd5: mult_196 = 11'd980;
                4'd6: mult_196 = 11'd1176;
                4'd7: mult_196 = 11'd1372;
                4'd8: mult_196 = 11'd1568;
                default: mult_196 = 11'd0;
            endcase
        end
    endfunction
    // Hàm chuyển đổi f * 9 không dùng bộ nhân
    function [6:0] mult_9;
        input [2:0] f;
        begin
            case (f)
                3'd0: mult_9 = 7'd0;
                3'd1: mult_9 = 7'd9;
                3'd2: mult_9 = 7'd18;
                3'd3: mult_9 = 7'd27;
                3'd4: mult_9 = 7'd36;
                3'd5: mult_9 = 7'd45;
                3'd6: mult_9 = 7'd54;
                3'd7: mult_9 = 7'd63;
                default: mult_9 = 7'd0;
            endcase
        end
    endfunction
    // Logic tính trạng thái kế tiếp của bộ đếm IM2COL
    always @(*) begin
        next_pc = pc;
        next_pr = pr;
        next_kc = kc;
        next_kr = kr;
        if (pc == 4'd13) begin
            next_pc = 4'd0;
            if (pr == 4'd13) begin
                next_pr = 4'd0;
                if (kc == 2'd2) begin
                    next_kc = 2'd0;
                    next_kr = kr + 1'b1;
                end else begin
                    next_kc = kc + 1'b1;
                end
            end else begin
                next_pr = pr + 1'b1;
            end
        end else begin
            next_pc = pc + 1'b1;
        end
    end
    // Logic tính trạng thái kế tiếp của bộ đếm GEMM
    always @(*) begin
        next_gemm_k = gemm_k;
        next_gemm_p = gemm_p;
        next_gemm_f = gemm_f;
        if (gemm_k == 4'd8) begin
            next_gemm_k = 4'd0;
            if (gemm_p == 8'd195) begin
                next_gemm_p = 8'd0;
                next_gemm_f = gemm_f + 1'b1;
            end else begin
                next_gemm_p = gemm_p + 1'b1;
            end
        end else begin
            next_gemm_k = gemm_k + 1'b1;
        end
    end
    // FSM Điều khiển chính
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state          <= STATE_IDLE;
            done           <= 1'b0;
            im2col_rd_cnt  <= 11'd0;
            im2col_waddr_cnt <= 11'd0;
            im2col_valid_d <= 1'b0;
            pr             <= 4'd0;
            pc             <= 4'd0;
            kr             <= 2'd0;
            kc             <= 2'd0;
            gemm_f         <= 3'd0;
            gemm_p         <= 8'd0;
            gemm_k         <= 4'd0;
            d_gemm_f       <= 3'd0;
            d_gemm_p       <= 8'd0;
            d_gemm_k       <= 4'd0;
            gemm_valid_d   <= 1'b0;
            img_raddr      <= 8'd0;
            im2col_we     <= 1'b0;
            im2col_waddr   <= 11'd0;
            im2col_din     <= 8'd0;
            im2col_raddr   <= 11'd0;
            w_raddr        <= 7'd0;
            out_we         <= 1'b0;
            out_waddr      <= 11'd0;
            out_waddr_cnt  <= 11'd0;
            out_din        <= 32'd0;
            accum          <= 32'sd0;
        end else begin
            case (state)
                STATE_IDLE: begin
                    done           <= 1'b0;
                    im2col_we      <= 1'b0;
                    out_we         <= 1'b0;
                    im2col_rd_cnt  <= 11'd0;
                    im2col_waddr_cnt <= 11'd0;
                    im2col_valid_d <= 1'b0;
                    pr             <= 4'd0;
                    pc             <= 4'd0;
                    kr             <= 2'd0;
                    kc             <= 2'd0;
                    gemm_f         <= 3'd0;
                    gemm_p         <= 8'd0;
                    gemm_k         <= 4'd0;
                    gemm_valid_d   <= 1'b0;
                    out_waddr_cnt  <= 11'd0;
                    if (start) begin
                        state     <= STATE_IM2COL;
                        img_raddr <= 8'd0; // Bắt đầu từ địa chỉ ô (0,0)
                    end
                end
                // GIAI ĐOẠN 1: ĐỌC ẢNH VÀ GHI VÀO IM2COL BRAM
                STATE_IM2COL: begin
                    im2col_valid_d <= 1'b1;
                    // Ghi dữ liệu trả về từ BRAM nhịp trước
                    if (im2col_valid_d) begin
                        im2col_we        <= 1'b1;
                        im2col_waddr     <= im2col_waddr_cnt;
                        im2col_waddr_cnt <= im2col_waddr_cnt + 1'b1;
                        im2col_din       <= img_dout;
                    end
                    // Chuyển bước và gửi địa chỉ đọc tiếp theo
                    if (im2col_rd_cnt == 11'd1763) begin
                        state <= STATE_IM2COL_DN;
                    end else begin
                        im2col_rd_cnt <= im2col_rd_cnt + 1'b1;
                        pr            <= next_pr;
                        pc            <= next_pc;
                        kr            <= next_kr;
                        kc            <= next_kc;
                        img_raddr     <= ((next_pr + next_kr) << 4) | (next_pc + next_kc);
                    end
                end
                // Xử lý nốt phần tử 1763 của IM2COL
                STATE_IM2COL_DN: begin
                    im2col_we    <= 1'b1;
                    im2col_waddr <= im2col_waddr_cnt;
                    im2col_din   <= img_dout;
                    // Khởi tạo cho GEMM
                    state         <= STATE_GEMM;
                    w_raddr       <= 7'd0;
                    im2col_raddr  <= 11'd0;
                    gemm_f        <= 3'd0;
                    gemm_p        <= 8'd0;
                    gemm_k        <= 4'd0;
                    gemm_valid_d  <= 1'b0;
                    out_waddr_cnt <= 11'd0;
                end
                // GIAI ĐOẠN 2: NHÂN MA TRẬN GEMM
                STATE_GEMM: begin
                    im2col_we    <= 1'b0;
                    gemm_valid_d <= 1'b1;
                    // Lưu vết chu kỳ trễ 1 clock cho BRAM
                    d_gemm_k <= gemm_k;
                    d_gemm_p <= gemm_p;
                    d_gemm_f <= gemm_f;
                    // Xử lý tích lũy dữ liệu trả về
                    if (gemm_valid_d) begin
                        if (d_gemm_k == 4'd0) begin
                            accum  <= prod;
                            out_we <= 1'b0;
                        end else if (d_gemm_k == 4'd8) begin
                            accum         <= 32'sd0;
                            out_we        <= 1'b1;
                            out_waddr     <= out_waddr_cnt;
                            out_waddr_cnt <= out_waddr_cnt + 1'b1;
                            out_din       <= accum + prod;
                        end else begin
                            accum  <= accum + prod;
                            out_we <= 1'b0;
                        end
                    end
                    // Chuyển bước đọc tiếp theo
                    if (gemm_k == 4'd8 && gemm_p == 8'd195 && gemm_f == 3'd7) begin
                        state <= STATE_GEMM_DN;
                    end else begin
                        gemm_k <= next_gemm_k;
                        gemm_p <= next_gemm_p;
                        gemm_f <= next_gemm_f;
                        w_raddr      <= mult_9(next_gemm_f) + next_gemm_k;
                        im2col_raddr <= mult_196(next_gemm_k) + next_gemm_p;
                    end
                end
                // Xử lý phần tử cuối cùng của GEMM
                STATE_GEMM_DN: begin
                    if (gemm_valid_d) begin
                        out_we        <= 1'b1;
                        out_waddr     <= out_waddr_cnt;
                        out_din       <= accum + prod;
                        out_waddr_cnt <= out_waddr_cnt + 1'b1;
                    end
                    state <= STATE_DONE;
                end
                STATE_DONE: begin
                    out_we <= 1'b0;
                    done   <= 1'b1;
                    if (!start) state <= STATE_IDLE;
                end
                default: state <= STATE_IDLE;
            endcase
        end
    end
endmodule