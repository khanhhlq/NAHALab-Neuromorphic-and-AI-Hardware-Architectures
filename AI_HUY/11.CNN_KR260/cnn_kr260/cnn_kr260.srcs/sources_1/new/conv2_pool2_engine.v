`timescale 1ns / 1ps
`include "lenet5_param.vh"

module conv2_pool2_engine (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    start,
    output reg                     done,

    // Giao tiếp BRAM S2 Buffer (Đọc Feature Map 14x14x6 = 1176 bytes)
    output reg  [10:0]             s2_rd_addr,
    input  wire signed [7:0]       s2_rd_data,

    // Giao tiếp BRAM ROM Trọng số
    output reg  [ADDR_WIDTH-1:0]   rom_addr,
    input  wire signed [7:0]       rom_dout,

    // Giao tiếp BRAM Flatten Buffer (Ghi Feature Map 5x5x16 = 400 bytes)
    output reg  [8:0]              flatten_wr_addr,
    output reg  signed [7:0]       flatten_wr_data,
    output reg                     flatten_wr_en
);

    localparam CONV2_ROM_OFFSET = 16'd156;

    // 0. Biến vòng lặp & Bộ đếm
    integer r_lb, r_win, c_win, ch_p;
    reg [3:0] f_cnt_w;  // Filter Conv2 (0..15)
    reg [2:0] ch_cnt_w; // Input Channel (0..5)
    reg [2:0] r_cnt_w;  // Row trọng số (0..4)
    reg [2:0] c_cnt_w;  // Col trọng số (0..4)

    // 1. Khai báo FSM & Thanh ghi Điều khiển
    localparam S_IDLE         = 2'd0;
    localparam S_LOAD_WEIGHTS = 2'd1;
    localparam S_PROCESS      = 2'd2;
    localparam S_DONE         = 2'd3;
    reg [1:0]  state;

    reg [11:0] weight_cnt; 
    reg signed [7:0]  weights [0:15][0:5][0:4][0:4]; 
    reg signed [31:0] biases  [0:15];               

    // 2. Nạp Trọng số & Bias Conv2 từ ROM
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= S_IDLE;
            rom_addr   <= CONV2_ROM_OFFSET;
            weight_cnt <= 12'd0;
            done       <= 1'b0;
            f_cnt_w    <= 4'd0;
            ch_cnt_w   <= 3'd0;
            r_cnt_w    <= 3'd0;
            c_cnt_w    <= 3'd0;
        end else begin
            case (state)
                S_IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        state      <= S_LOAD_WEIGHTS;
                        rom_addr   <= CONV2_ROM_OFFSET;
                        weight_cnt <= 12'd0;
                        f_cnt_w    <= 4'd0;
                        ch_cnt_w   <= 3'd0;
                        r_cnt_w    <= 3'd0;
                        c_cnt_w    <= 3'd0;
                    end
                end

                S_LOAD_WEIGHTS: begin
                    rom_addr   <= rom_addr + 1'b1;
                    weight_cnt <= weight_cnt + 1'b1;

                    if (weight_cnt < 12'd2400) begin
                        weights[f_cnt_w][ch_cnt_w][r_cnt_w][c_cnt_w] <= rom_dout;
                        
                        if (c_cnt_w == 3'd4) begin
                            c_cnt_w <= 3'd0;
                            if (r_cnt_w == 3'd4) begin
                                r_cnt_w <= 3'd0;
                                if (ch_cnt_w == 3'd5) begin
                                    ch_cnt_w <= 3'd0;
                                    f_cnt_w  <= f_cnt_w + 1'b1;
                                end else begin
                                    ch_cnt_w <= ch_cnt_w + 1'b1;
                                end
                            end else begin
                                r_cnt_w <= r_cnt_w + 1'b1;
                            end
                        end else begin
                            c_cnt_w <= c_cnt_w + 1'b1;
                        end
                    end
                    else if (weight_cnt >= 12'd2400 && weight_cnt < 12'd2416) begin
                        biases[weight_cnt - 2400] <= {{24{rom_dout[7]}}, rom_dout};
                    end

                    if (weight_cnt == 12'd2415) begin
                        state <= S_PROCESS;
                    end
                end

                S_PROCESS: begin
                    if (flatten_wr_en && flatten_wr_addr == 9'd399) begin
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

    // 3. Line Buffer & Cửa sổ Trượt 3D (5x5x6)
    reg signed [7:0] line_buf [0:3][0:83]; 
    reg signed [7:0] window   [0:5][0:4][0:4]; 

    reg [2:0]  in_ch;  
    reg [3:0]  in_col; 
    reg [3:0]  in_row; 
    reg [6:0]  lb_idx; 
    reg [10:0] read_cnt;

    reg        pixel_valid_d;
    reg [2:0]  pipe_ch;
    reg [3:0]  pipe_col;
    reg [3:0]  pipe_row;

    // Sinh địa chỉ đọc BRAM S2 Buffer
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            s2_rd_addr <= 11'd0;
            in_ch      <= 3'd0;
            in_col     <= 4'd0;
            in_row     <= 4'd0;
            read_cnt   <= 11'd0;
        end else if (state == S_IDLE && start) begin
            s2_rd_addr <= 11'd0;
            in_ch      <= 3'd0;
            in_col     <= 4'd0;
            in_row     <= 4'd0;
            read_cnt   <= 11'd0;
        end else if (state == S_PROCESS && read_cnt < 11'd1176) begin
            s2_rd_addr <= in_ch * 11'd196 + in_row * 11'd14 + in_col;
            read_cnt   <= read_cnt + 1'b1;

            if (in_ch == 3'd5) begin
                in_ch <= 3'd0;
                if (in_col == 4'd13) begin
                    in_col <= 4'd0;
                    if (in_row == 4'd13)
                        in_row <= 4'd0;
                    else
                        in_row <= in_row + 1'b1;
                end else begin
                    in_col <= in_col + 1'b1;
                end
            end else begin
                in_ch <= in_ch + 1'b1;
            end
        end
    end

    // Latency 1-cycle cho BRAM Read
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pixel_valid_d <= 1'b0;
            pipe_ch       <= 3'd0;
            pipe_col      <= 4'd0;
            pipe_row      <= 4'd0;
        end else begin
            pixel_valid_d <= (state == S_PROCESS && read_cnt > 11'd0 && read_cnt <= 11'd1176);
            pipe_ch       <= in_ch;
            pipe_col      <= in_col;
            pipe_row      <= in_row;
        end
    end

    // Cập nhật Line Buffer & Sliding Window
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            lb_idx <= 7'd0;
        end else if (state == S_IDLE && start) begin
            lb_idx <= 7'd0;
        end else if (pixel_valid_d) begin
            line_buf[0][lb_idx] <= s2_rd_data;
            for (r_lb = 1; r_lb < 4; r_lb = r_lb + 1) begin
                line_buf[r_lb][lb_idx] <= line_buf[r_lb-1][lb_idx];
            end
            lb_idx <= (lb_idx == 7'd83) ? 7'd0 : lb_idx + 1'b1;
        end
    end

    always @(posedge clk) begin
        if (pixel_valid_d) begin
            for (r_win = 0; r_win < 5; r_win = r_win + 1) begin
                for (c_win = 0; c_win < 4; c_win = c_win + 1) begin
                    window[pipe_ch][r_win][c_win] <= window[pipe_ch][r_win][c_win+1];
                end
            end    
            window[pipe_ch][0][4] <= s2_rd_data;
            window[pipe_ch][1][4] <= line_buf[0][lb_idx];
            window[pipe_ch][2][4] <= line_buf[1][lb_idx];
            window[pipe_ch][3][4] <= line_buf[2][lb_idx];
            window[pipe_ch][4][4] <= line_buf[3][lb_idx];
        end
    end

    wire conv_valid_comb = pixel_valid_d && (pipe_ch == 3'd5) && (pipe_row >= 4'd4) && (pipe_col >= 4'd4);
    reg  conv_valid_d;
    reg [3:0] conv_row;
    reg [3:0] conv_col;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            conv_valid_d <= 1'b0;
            conv_row     <= 4'd0;
            conv_col     <= 4'd0;
        end else begin
            conv_valid_d <= conv_valid_comb;
            if (conv_valid_comb) begin
                conv_row <= pipe_row - 4'd4;
                conv_col <= pipe_col - 4'd4;
            end
        end
    end

    // 4. Ma trận Nhân-Cộng Song song (16 MAC Engines) & Quantization
    reg  signed [ACC_WIDTH-1:0] mac_acc  [0:15];
    wire signed [7:0]            conv_out [0:15];

    genvar f_idx;
    generate
        for (f_idx = 0; f_idx < 16; f_idx = f_idx + 1) begin : CONV2_MAC_PARALLEL
            always @(*) begin : MAC_CALC
                integer ch_m, r_m, c_m;
                reg signed [ACC_WIDTH-1:0] temp_acc;

                temp_acc = biases[f_idx];
                for (ch_m = 0; ch_m < 6; ch_m = ch_m + 1) begin
                    for (r_m = 0; r_m < 5; r_m = r_m + 1) begin
                        for (c_m = 0; c_m < 5; c_m = c_m + 1) begin
                            temp_acc = temp_acc + ($signed(window[ch_m][r_m][c_m]) * $signed(weights[f_idx][ch_m][r_m][c_m]));
                        end
                    end
                end
                mac_acc[f_idx] = temp_acc;
            end

            quant_scale_sat #(
                .SHIFT_AMOUNT(SHIFT_CONV2),
                .USE_RELU(1)
            ) u_quant_conv2 (
                .acc_in(mac_acc[f_idx]),
                .data_out(conv_out[f_idx])
            );
        end
    endgenerate

    // 5. Khối Average Pooling 2x2 cho 16 Channels
    reg signed [7:0] pool_lb  [0:15][0:9]; 
    reg signed [7:0] pool_reg [0:15];      
    reg signed [7:0] pool_out [0:15];
    reg              pool_valid;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            pool_valid <= 1'b0;
        end else if (conv_valid_d) begin
            if (conv_row[0] == 1'b0) begin
                for (ch_p = 0; ch_p < 16; ch_p = ch_p + 1)
                    pool_lb[ch_p][conv_col] <= conv_out[ch_p];
                pool_valid <= 1'b0;
            end else begin
                if (conv_col[0] == 1'b0) begin
                    for (ch_p = 0; ch_p < 16; ch_p = ch_p + 1)
                        pool_reg[ch_p] <= conv_out[ch_p];
                    pool_valid <= 1'b0;
                end else begin
                    for (ch_p = 0; ch_p < 16; ch_p = ch_p + 1) begin
                        pool_out[ch_p] <= ($signed({{3{pool_lb[ch_p][conv_col-1][7]}}, pool_lb[ch_p][conv_col-1]}) + 
                                           $signed({{3{pool_lb[ch_p][conv_col][7]}},   pool_lb[ch_p][conv_col]})   +
                                           $signed({{3{pool_reg[ch_p][7]}},           pool_reg[ch_p]})            + 
                                           $signed({{3{conv_out[ch_p][7]}},           conv_out[ch_p]})) >>> 2; 
                    end
                    pool_valid <= 1'b1; 
                end
            end
        end else begin
            pool_valid <= 1'b0;
        end
    end

    // 6. Ghi kết quả Pooling vào BRAM Flatten Buffer (400 elements)
    reg [4:0] ch_cnt;
    reg       writing_flatten;
    reg [4:0] pooled_pixel_cnt;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            flatten_wr_en    <= 1'b0;
            flatten_wr_addr  <= 9'd0;
            flatten_wr_data  <= 8'd0;
            ch_cnt           <= 5'd0;
            writing_flatten  <= 1'b0;
            pooled_pixel_cnt <= 5'd0;
        end else if (state == S_IDLE && start) begin
            flatten_wr_en    <= 1'b0;
            flatten_wr_addr  <= 9'd0;
            flatten_wr_data  <= 8'd0;
            ch_cnt           <= 5'd0;
            writing_flatten  <= 1'b0;
            pooled_pixel_cnt <= 5'd0;
        end else begin
            if (pool_valid) begin
                writing_flatten <= 1'b1;
                flatten_wr_en   <= 1'b1;
                flatten_wr_data <= pool_out[0];
                flatten_wr_addr <= pooled_pixel_cnt;
                ch_cnt          <= 5'd1;
            end else if (writing_flatten) begin
                if (ch_cnt < 5'd16) begin
                    flatten_wr_en   <= 1'b1;
                    flatten_wr_data <= pool_out[ch_cnt];
                    flatten_wr_addr <= ch_cnt * 9'd25 + pooled_pixel_cnt;
                    ch_cnt          <= ch_cnt + 1'b1;
                end else begin
                    flatten_wr_en   <= 1'b0;
                    writing_flatten <= 1'b0;
                    ch_cnt          <= 5'd0;
                    if (pooled_pixel_cnt == 5'd24)
                        pooled_pixel_cnt <= 5'd0;
                    else
                        pooled_pixel_cnt <= pooled_pixel_cnt + 1'b1;
                end
            end else begin
                flatten_wr_en <= 1'b0;
            end
        end
    end

endmodule