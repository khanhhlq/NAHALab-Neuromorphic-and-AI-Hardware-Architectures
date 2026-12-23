`timescale 1ns / 1ps
`include "lenet5_param.vh"

module conv1_pool1_engine (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    start,
    output reg                     done,

    // Giao tiếp RAM Ảnh đầu vào (32x32)
    output reg  [9:0]              img_rd_addr,
    input  wire signed [7:0]       img_rd_data,

    // Giao tiếp BRAM ROM Trọng số
    output reg  [ADDR_WIDTH-1:0]   rom_addr,
    input  wire signed [7:0]       rom_dout,

    // Giao tiếp BRAM S2 Buffer
    output reg  [10:0]             s2_wr_addr,
    output reg  signed [7:0]       s2_wr_data,
    output reg                     s2_wr_en
);

    // 0. Biến vòng lặp & Bộ đếm
    integer r_lb, r_win, c_win, ch_p;
    reg [2:0] f_cnt; // Đếm Filter (0..5)
    reg [2:0] r_cnt; // Đếm Row trọng số (0..4)
    reg [2:0] c_cnt; // Đếm Col trọng số (0..4)

    // 1. Khai báo FSM & Thanh ghi Điều khiển
    localparam S_IDLE         = 2'd0;
    localparam S_LOAD_WEIGHTS = 2'd1;
    localparam S_PROCESS      = 2'd2;
    localparam S_DONE         = 2'd3;
    reg [1:0] state;

    reg [7:0] weight_cnt; 
    reg signed [7:0]  weights [0:5][0:4][0:4]; 
    reg signed [31:0] biases  [0:5];           

    // 2. Nạp Trọng số & Bias từ ROM
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= S_IDLE;
            rom_addr   <= {ADDR_WIDTH{1'b0}};
            weight_cnt <= 8'd0;
            done       <= 1'b0;
            f_cnt      <= 3'd0;
            r_cnt      <= 3'd0;
            c_cnt      <= 3'd0;
        end else begin
            case (state)
                S_IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        state      <= S_LOAD_WEIGHTS;
                        rom_addr   <= {ADDR_WIDTH{1'b0}};
                        weight_cnt <= 8'd0;
                        f_cnt      <= 3'd0;
                        r_cnt      <= 3'd0;
                        c_cnt      <= 3'd0;
                    end
                end

                S_LOAD_WEIGHTS: begin
                    rom_addr   <= rom_addr + 1'b1;
                    weight_cnt <= weight_cnt + 1'b1;
                    
                    if (weight_cnt < 8'd150) begin
                        weights[f_cnt][r_cnt][c_cnt] <= rom_dout;
                        
                        if (c_cnt == 3'd4) begin
                            c_cnt <= 3'd0;
                            if (r_cnt == 3'd4) begin
                                r_cnt <= 3'd0;
                                f_cnt <= f_cnt + 1'b1;
                            end else begin
                                r_cnt <= r_cnt + 1'b1;
                            end
                        end else begin
                            c_cnt <= c_cnt + 1'b1;
                        end
                    end
                    else if (weight_cnt >= 8'd150 && weight_cnt < 8'd156) begin
                        biases[weight_cnt - 150] <= {{24{rom_dout[7]}}, rom_dout};
                    end

                    if (weight_cnt == 8'd155) begin
                        state <= S_PROCESS;
                    end
                end

                S_PROCESS: begin
                    // Kết thúc khi đã ghi hết 196 điểm ảnh x 6 channel vào S2 buffer
                    if (s2_wr_en && s2_wr_addr == 11'd1175) begin
                        state <= S_DONE;
                    end
                end

                S_DONE: begin
                    done  <= 1'b1;
                    state <= S_IDLE;
                end
            endcase
        end
    end

    // 3. Khối Line Buffer & Cửa sổ Trượt 5x5 (Shift Window)
    reg signed [7:0] line_buf [0:3][0:31]; 
    reg signed [7:0] window   [0:4][0:4];   
    reg [5:0] col_cnt; 
    reg [5:0] row_cnt; 

    wire pixel_act = (state == S_PROCESS) && (img_rd_addr < 10'd1024);

    // Tăng địa chỉ đọc RAM Ảnh tự động
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            img_rd_addr <= 10'd0;
        end else if (state == S_IDLE && start) begin
            img_rd_addr <= 10'd0;
        end else if (state == S_PROCESS && pixel_act) begin
            img_rd_addr <= img_rd_addr + 1'b1;
        end
    end

    // Cập nhật Line Buffer từ RAM Ảnh
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            col_cnt <= 6'd0;
            row_cnt <= 6'd0;
        end else if (state == S_IDLE && start) begin
            col_cnt <= 6'd0;
            row_cnt <= 6'd0;
        end else if (state == S_PROCESS && pixel_act) begin
            line_buf[0][col_cnt] <= img_rd_data;
            for (r_lb = 1; r_lb < 4; r_lb = r_lb + 1) begin
                line_buf[r_lb][col_cnt] <= line_buf[r_lb-1][col_cnt];
            end
            if (col_cnt == IMG_WIDTH - 1) begin
                col_cnt <= 6'd0;
                if (row_cnt == IMG_HEIGHT - 1)
                    row_cnt <= 6'd0;
                else
                    row_cnt <= row_cnt + 1'b1;
            end else begin
                col_cnt <= col_cnt + 1'b1;
            end
        end
    end

    // Cập nhật Ma trận Cửa sổ 5x5
    always @(posedge clk) begin
        if (state == S_PROCESS && pixel_act) begin
            for (r_win = 0; r_win < 5; r_win = r_win + 1) begin
                for (c_win = 0; c_win < 4; c_win = c_win + 1) begin
                    window[r_win][c_win] <= window[r_win][c_win+1]; 
                end
            end
            window[0][4] <= img_rd_data;
            window[1][4] <= line_buf[0][col_cnt];
            window[2][4] <= line_buf[1][col_cnt];
            window[3][4] <= line_buf[2][col_cnt];
            window[4][4] <= line_buf[3][col_cnt];
        end
    end

    // Khử lệch Timing: Đệm 1 tầng thanh ghi cho conv_valid và Tọa độ
    wire conv_valid_comb = (state == S_PROCESS) && pixel_act && (row_cnt >= 6'd4) && (col_cnt >= 6'd4);
    reg  conv_valid_d;
    reg  [5:0] conv_row;
    reg  [5:0] conv_col;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            conv_valid_d <= 1'b0;
            conv_row     <= 6'd0;
            conv_col     <= 6'd0;
        end else begin
            conv_valid_d <= conv_valid_comb;
            if (conv_valid_comb) begin
                conv_row <= row_cnt - 6'd4;
                conv_col <= col_cnt - 6'd4;
            end
        end
    end

    // 4. Ma trận Nhân-Cộng Song song (6 MAC Engines) & Quantization
    reg  signed [ACC_WIDTH-1:0] mac_acc  [0:5];
    wire signed [7:0]            conv_out [0:5];

    genvar f_idx;
    generate
        for (f_idx = 0; f_idx < 6; f_idx = f_idx + 1) begin : CONV1_MAC_PARALLEL
            always @(*) begin : MAC_CALC
                integer r_mac, c_mac;
                reg signed [ACC_WIDTH-1:0] temp_acc;
                
                temp_acc = biases[f_idx];
                for (r_mac = 0; r_mac < 5; r_mac = r_mac + 1) begin
                    for (c_mac = 0; c_mac < 5; c_mac = c_mac + 1) begin
                        temp_acc = temp_acc + ($signed(window[r_mac][c_mac]) * $signed(weights[f_idx][r_mac][c_mac]));
                    end
                end
                mac_acc[f_idx] = temp_acc;
            end

            quant_scale_sat #(
                .SHIFT_AMOUNT(SHIFT_CONV1),
                .USE_RELU(1)
            ) u_quant_conv1 (
                .acc_in(mac_acc[f_idx]),
                .data_out(conv_out[f_idx])
            );
        end
    endgenerate

    // 5. Khối Average Pooling 2x2
    reg signed [7:0] pool_lb  [0:5][0:27]; 
    reg signed [7:0] pool_reg [0:5];        
    reg signed [7:0] pool_out [0:5];
    reg              pool_valid;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pool_valid <= 1'b0;
        end else if (conv_valid_d) begin
            if (conv_row[0] == 1'b0) begin
                for (ch_p = 0; ch_p < 6; ch_p = ch_p + 1)
                    pool_lb[ch_p][conv_col] <= conv_out[ch_p];
                pool_valid <= 1'b0;
            end else begin
                if (conv_col[0] == 1'b0) begin
                    for (ch_p = 0; ch_p < 6; ch_p = ch_p + 1)
                        pool_reg[ch_p] <= conv_out[ch_p];
                    pool_valid <= 1'b0;
                end else begin
                    for (ch_p = 0; ch_p < 6; ch_p = ch_p + 1) begin
                        pool_out[ch_p] <= ($signed({{2{pool_lb[ch_p][conv_col-1][7]}}, pool_lb[ch_p][conv_col-1]}) + 
                                           $signed({{2{pool_lb[ch_p][conv_col][7]}},   pool_lb[ch_p][conv_col]})   +
                                           $signed({{2{pool_reg[ch_p][7]}},           pool_reg[ch_p]})            + 
                                           $signed({{2{conv_out[ch_p][7]}},           conv_out[ch_p]})) >>> 2; 
                    end
                    pool_valid <= 1'b1; 
                end
            end
        end else begin
            pool_valid <= 1'b0;
        end
    end

    // 6. Ghi kết quả Pooling vào BRAM S2 Buffer
    reg [2:0] ch_cnt;
    reg       writing_s2;
    reg [7:0] pooled_pixel_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s2_wr_en         <= 1'b0;
            s2_wr_addr       <= 11'd0;
            s2_wr_data       <= 8'd0;
            ch_cnt           <= 3'd0;
            writing_s2       <= 1'b0;
            pooled_pixel_cnt <= 8'd0;
        end else if (state == S_IDLE && start) begin
            s2_wr_en         <= 1'b0;
            s2_wr_addr       <= 11'd0;
            s2_wr_data       <= 8'd0;
            ch_cnt           <= 3'd0;
            writing_s2       <= 1'b0;
            pooled_pixel_cnt <= 8'd0;
        end else begin
            if (pool_valid) begin
                writing_s2   <= 1'b1;
                s2_wr_en     <= 1'b1;
                s2_wr_data   <= pool_out[0];
                s2_wr_addr   <= pooled_pixel_cnt;
                ch_cnt       <= 3'd1;
            end else if (writing_s2) begin
                if (ch_cnt < 3'd6) begin
                    s2_wr_en   <= 1'b1;
                    s2_wr_data <= pool_out[ch_cnt];
                    s2_wr_addr <= ch_cnt * 11'd196 + pooled_pixel_cnt;
                    ch_cnt     <= ch_cnt + 1'b1;
                end else begin
                    s2_wr_en   <= 1'b0;
                    writing_s2 <= 1'b0;
                    ch_cnt     <= 3'd0;
                    if (pooled_pixel_cnt == 8'd195)
                        pooled_pixel_cnt <= 8'd0;
                    else
                        pooled_pixel_cnt <= pooled_pixel_cnt + 1'b1;
                end
            end else begin
                s2_wr_en <= 1'b0;
            end
        end
    end

endmodule
