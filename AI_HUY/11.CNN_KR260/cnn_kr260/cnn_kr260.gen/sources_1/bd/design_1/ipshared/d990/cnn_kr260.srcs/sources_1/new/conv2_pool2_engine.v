`timescale 1ns / 1ps
`include "lenet5_param.vh"
module conv2_pool2_engine (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    start,
    output reg                     done,
    // Giao tiếp AXI-Stream Slave (Từ tầng Conv1/Pool1: Feature Map 14x14x6)
    input  wire signed [7:0]        in_data,
    input  wire                    in_valid,
    output wire                    in_ready,
    // Giao tiếp AXI-Stream Master / Tầng Fully Connected (Feature Map 5x5x16)
    output reg  signed [7:0]        out_data,
    output reg                     out_valid,
    input  wire                    out_ready,
    output reg                     out_last,
    // Giao tiếp BRAM ROM Trọng số
    output reg  [ADDR_WIDTH-1:0]   rom_addr,
    input  wire signed [7:0]        rom_dout
);
    // Địa chỉ bắt đầu của trọng số Conv2 trong ROM
    localparam CONV2_ROM_OFFSET = 16'd156;
    // 0. Biến vòng lặp & Bộ đếm (Chuẩn Verilog-2001)
    integer r_lb, ch_w, r_win, c_win, ch_p;
    reg [3:0] f_cnt_w;  // Đếm Filter Conv2 (0..15)
    reg [2:0] ch_cnt_w; // Đếm Input Channel (0..5)
    reg [2:0] r_cnt_w;  // Đếm Row trọng số (0..4)
    reg [2:0] c_cnt_w;  // Đếm Col trọng số (0..4)
    // 1. Khai báo FSM & Thanh ghi Điều khiển
    localparam S_IDLE         = 2'd0;
    localparam S_LOAD_WEIGHTS = 2'd1;
    localparam S_PROCESS      = 2'd2;
    localparam S_DONE         = 2'd3;
    reg [1:0]  state;
    reg [11:0] weight_cnt; // Đếm tổng 2400 weights + 16 biases = 2416 entries
    reg signed [7:0]  weights [0:15][0:5][0:4][0:4]; // 16 filters, 6 channels, 5x5
    reg signed [31:0] biases  [0:15];               // 16 biases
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
                    // Nạp 2400 Trọng số (16 x 6 x 5 x 5)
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
                    // Nạp 16 Biases
                    else if (weight_cnt >= 12'd2400 && weight_cnt < 12'd2416) begin
                        biases[weight_cnt - 2400] <= {{24{rom_dout[7]}}, rom_dout};
                    end
                    if (weight_cnt == 12'd2415) begin
                        state <= S_PROCESS;
                    end
                end
                S_PROCESS: begin
                    if (out_last && out_valid && out_ready) begin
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
    reg [2:0] in_ch;  
    reg [3:0] in_col; 
    reg [3:0] in_row; 
    reg [6:0] lb_idx; 
    wire pixel_act = in_valid && in_ready;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            in_ch  <= 3'd0;
            in_col <= 4'd0;
            in_row <= 4'd0;
            lb_idx <= 7'd0;
        end else if (state == S_IDLE && start) begin
            in_ch  <= 3'd0;
            in_col <= 4'd0;
            in_row <= 4'd0;
            lb_idx <= 7'd0;
        end else if (state == S_PROCESS && pixel_act) begin
            line_buf[0][lb_idx] <= in_data;
            for (r_lb = 1; r_lb < 4; r_lb = r_lb + 1) begin
                line_buf[r_lb][lb_idx] <= line_buf[r_lb-1][lb_idx];
            end
            lb_idx <= (lb_idx == 7'd83) ? 7'd0 : lb_idx + 1'b1;
            if (in_ch == 3'd5) begin
                in_ch <= 3'd0;
                if (in_col == 4'd13) begin
                    in_col <= 4'd0;
                    if (in_row == 4'd13) // Đã sửa lỗi syntax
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
    always @(posedge clk) begin
        if (state == S_PROCESS && pixel_act) begin
            for (r_win = 0; r_win < 5; r_win = r_win + 1) begin
                for (c_win = 0; c_win < 4; c_win = c_win + 1) begin
                    window[in_ch][r_win][c_win] <= window[in_ch][r_win][c_win+1];
                end
            end    
            window[in_ch][0][4] <= in_data;
            window[in_ch][1][4] <= line_buf[0][lb_idx];
            window[in_ch][2][4] <= line_buf[1][lb_idx];
            window[in_ch][3][4] <= line_buf[2][lb_idx];
            window[in_ch][4][4] <= line_buf[3][lb_idx];
        end
    end
    wire conv_valid_comb = (state == S_PROCESS) && pixel_act && (in_ch == 3'd5) && (in_row >= 4'd4) && (in_col >= 4'd4);
    reg       conv_valid_d;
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
                conv_row <= in_row - 4'd4;
                conv_col <= in_col - 4'd4;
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
                if (conv_col[0] == 1'b0) begin // Đã sửa lỗi syntax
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
    // 6. Serializer 16 Channels & Chuẩn Giao tiếp AXI-Stream Output
    reg [4:0] ch_cnt;           // Đếm kênh đầu ra (0..16)
    reg       serial_busy;
    reg [4:0] pooled_pixel_cnt; // Đếm 25 vị trí không gian (0..24)
    // Đã sửa ch_cnt == 4'd16 để khớp chính xác timing handshaking
    assign in_ready = (state == S_PROCESS) && (!serial_busy || (out_valid && out_ready && ch_cnt == 5'd16));
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_valid        <= 1'b0;
            out_last         <= 1'b0;
            out_data         <= 8'd0;
            ch_cnt           <= 5'd0;
            serial_busy      <= 1'b0;
            pooled_pixel_cnt <= 5'd0;
        end else if (state == S_IDLE && start) begin
            out_valid        <= 1'b0;
            out_last         <= 1'b0;
            out_data         <= 8'd0;
            ch_cnt           <= 5'd0;
            serial_busy      <= 1'b0;
            pooled_pixel_cnt <= 5'd0;
        end else begin
            if (pool_valid) begin
                serial_busy <= 1'b1;
                out_valid   <= 1'b1;
                out_data    <= pool_out[0];
                ch_cnt      <= 5'd1;
                out_last    <= 1'b0;
            end else if (serial_busy && out_ready) begin
                if (ch_cnt < 5'd16) begin
                    out_data  <= pool_out[ch_cnt];
                    out_valid <= 1'b1;
                    if (pooled_pixel_cnt == 5'd24 && ch_cnt == 5'd15)
                        out_last <= 1'b1;
                    else
                        out_last <= 1'b0;
                    ch_cnt <= ch_cnt + 1'b1;
                end else begin
                    out_valid   <= 1'b0;
                    out_last    <= 1'b0;
                    serial_busy <= 1'b0;
                    ch_cnt      <= 5'd0;
                    if (pooled_pixel_cnt == 5'd24) begin
                        pooled_pixel_cnt <= 5'd0;
                    end else begin
                        pooled_pixel_cnt <= pooled_pixel_cnt + 1'b1;
                    end
                end
            end else if (out_last && out_valid && out_ready) begin
                out_last  <= 1'b0;
                out_valid <= 1'b0; // Đã dọn dẹp lệnh thừa
            end
        end
    end
endmodule
