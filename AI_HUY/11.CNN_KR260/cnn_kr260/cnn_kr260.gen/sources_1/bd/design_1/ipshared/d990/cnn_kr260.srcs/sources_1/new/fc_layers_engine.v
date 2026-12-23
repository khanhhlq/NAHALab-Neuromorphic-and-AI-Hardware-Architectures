`timescale 1ns / 1ps
`include "lenet5_param.vh"
module fc_layers_engine (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    start,          // Tín hiệu bắt đầu từ controller/buffer_ready
    output reg                     done,           // Báo hoàn thành toàn bộ mạng LeNet-5
    // Giao tiếp Đọc RAM từ flatten_buffer (Feature map 400 phần tử)
    output reg  [8:0]              flatten_rd_addr,
    input  wire signed [7:0]       flatten_rd_data,
    // Giao tiếp BRAM ROM Trọng số & Biases
    output reg  [ADDR_WIDTH-1:0]   rom_addr,
    input  wire signed [7:0]       rom_dout,
    // Kết quả dự đoán đầu ra (Phân loại chữ số 0..9)
    output reg  [3:0]              class_out,      // Chữ số dự đoán (0..9) có score cao nhất
    output reg                     out_valid
);
    // 0. Định nghĩa Địa chỉ ROM Offset
    localparam FC1_BIAS_OFFSET   = 16'd2572;                      // 120 biases
    localparam FC1_WEIGHT_OFFSET = FC1_BIAS_OFFSET + 16'd120;     // 48,000 weights (120x400)
    localparam FC2_BIAS_OFFSET   = FC1_WEIGHT_OFFSET + 16'd48000; // 84 biases
    localparam FC2_WEIGHT_OFFSET = FC2_BIAS_OFFSET + 16'd84;      // 10,080 weights (84x120)
    localparam FC3_BIAS_OFFSET   = FC2_WEIGHT_OFFSET + 16'd10080; // 10 biases
    localparam FC3_WEIGHT_OFFSET = FC3_BIAS_OFFSET + 16'd10;      // 840 weights (10x84)
    // 1. Khai báo FSM & Bộ nhớ đệm Trung gian
    localparam S_IDLE       = 3'd0;
    localparam S_FC1_BIAS   = 3'd1;
    localparam S_FC1_MAC    = 3'd2;
    localparam S_FC2_BIAS   = 3'd3;
    localparam S_FC2_MAC    = 3'd4;
    localparam S_FC3_BIAS   = 3'd5;
    localparam S_FC3_MAC    = 3'd6;
    localparam S_ARGMAX     = 3'd7;
    reg [2:0] state;
    // Output Buffers cho các tầng trung gian
    reg signed [7:0] fc1_buf [0:119];
    reg signed [7:0] fc2_buf [0:83];
    reg signed [7:0] fc3_buf [0:9];
    // Bộ đếm Neuron & Input
    reg [6:0] neuron_cnt; // Đếm tới 120 neurons
    reg [8:0] input_cnt;  // Đếm tới 400 inputs
    // Con trỏ ROM chạy liên tục (Tối ưu không dùng bộ nhân tổ hợp)
    reg [ADDR_WIDTH-1:0] weight_ptr;
    // Thanh ghi đệm cho pipeline MAC
    reg              mac_en;
    reg signed [7:0] feature_reg;
    // Thanh ghi Tích lũy MAC & Quantization
    reg signed [ACC_WIDTH-1:0] mac_acc;
    wire signed [7:0]          quant_out_fc1;
    wire signed [7:0]          quant_out_fc2;
    wire signed [7:0]          quant_out_fc3;
    // Argmax Register
    reg signed [7:0] max_score;
    reg [3:0]        best_class;
    // 2. Khối Quantization cho từng tầng FC
    quant_scale_sat #(.SHIFT_AMOUNT(SHIFT_FC1), .USE_RELU(1)) u_quant_fc1 (
        .acc_in(mac_acc), .data_out(quant_out_fc1)
    );
    quant_scale_sat #(.SHIFT_AMOUNT(SHIFT_FC2), .USE_RELU(1)) u_quant_fc2 (
        .acc_in(mac_acc), .data_out(quant_out_fc2)
    );
    // Tầng FC3/Output không dùng ReLU để giữ nguyên Logits cho Argmax
    quant_scale_sat #(.SHIFT_AMOUNT(SHIFT_FC3), .USE_RELU(0)) u_quant_fc3 (
        .acc_in(mac_acc), .data_out(quant_out_fc3)
    );
    // 3. FSM Điều khiển Tính toán FC1 -> FC2 -> FC3 -> Argmax
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state           <= S_IDLE;
            done            <= 1'b0;
            out_valid       <= 1'b0;
            rom_addr        <= {ADDR_WIDTH{1'b0}};
            flatten_rd_addr <= 9'd0;
            neuron_cnt      <= 7'd0;
            input_cnt       <= 9'd0;
            weight_ptr      <= {ADDR_WIDTH{1'b0}};
            mac_acc         <= {ACC_WIDTH{1'b0}};
            mac_en          <= 1'b0;
            feature_reg     <= 8'd0;
            class_out       <= 4'd0;
            best_class      <= 4'd0;
            max_score       <= -8'sd128;
        end else begin
            case (state)
                S_IDLE: begin
                    done      <= 1'b0;
                    out_valid <= 1'b0;
                    if (start) begin
                        state      <= S_FC1_BIAS;
                        neuron_cnt <= 7'd0;
                        rom_addr   <= FC1_BIAS_OFFSET;
                        weight_ptr <= FC1_WEIGHT_OFFSET;
                    end
                end
                // FC1 LAYER: 400 Inputs -> 120 Neurons
                S_FC1_BIAS: begin
                    mac_acc         <= $signed(rom_dout); // Tự động sign-extension theo ACC_WIDTH
                    input_cnt       <= 9'd0;
                    flatten_rd_addr <= 9'd0;             // Phát địa chỉ đọc Input 0
                    mac_en          <= 1'b0;
                    state           <= S_FC1_MAC;
                end
                S_FC1_MAC: begin
                    if (input_cnt < 9'd400) begin
                        rom_addr        <= weight_ptr + input_cnt;
                        feature_reg     <= flatten_rd_data;
                        flatten_rd_addr <= input_cnt + 1'b1;
                        input_cnt       <= input_cnt + 1'b1;
                    end else begin
                        input_cnt <= input_cnt + 1'b1;
                    end
                    // Đệm 1-cycle latency: Bật mac_en tại input_cnt = 0 để nhân ở cycle tiếp theo
                    mac_en <= (input_cnt < 9'd400);
                    if (mac_en) begin
                        mac_acc <= mac_acc + ($signed(feature_reg) * $signed(rom_dout));
                    end
                    if (input_cnt == 9'd401) begin
                        fc1_buf[neuron_cnt] <= quant_out_fc1;
                        weight_ptr          <= weight_ptr + 16'd400;
                        if (neuron_cnt == 7'd119) begin
                            state      <= S_FC2_BIAS;
                            neuron_cnt <= 7'd0;
                            rom_addr   <= FC2_BIAS_OFFSET;
                            weight_ptr <= FC2_WEIGHT_OFFSET;
                        end else begin
                            neuron_cnt <= neuron_cnt + 1'b1;
                            rom_addr   <= FC1_BIAS_OFFSET + neuron_cnt + 1'b1;
                            state      <= S_FC1_BIAS;
                        end
                    end
                end
                // FC2 LAYER: 120 Inputs -> 84 Neurons
                S_FC2_BIAS: begin
                    mac_acc   <= $signed(rom_dout);
                    input_cnt <= 9'd0;
                    mac_en    <= 1'b0;
                    state     <= S_FC2_MAC;
                end
                S_FC2_MAC: begin
                    if (input_cnt < 9'd120) begin
                        rom_addr    <= weight_ptr + input_cnt;
                        feature_reg <= fc1_buf[input_cnt];
                        input_cnt   <= input_cnt + 1'b1;
                    end else begin
                        input_cnt <= input_cnt + 1'b1;
                    end
                    mac_en <= (input_cnt < 9'd120);
                    if (mac_en) begin
                        mac_acc <= mac_acc + ($signed(feature_reg) * $signed(rom_dout));
                    end
                    if (input_cnt == 9'd121) begin
                        fc2_buf[neuron_cnt] <= quant_out_fc2;
                        weight_ptr          <= weight_ptr + 16'd120;
                        if (neuron_cnt == 7'd83) begin
                            state      <= S_FC3_BIAS;
                            neuron_cnt <= 7'd0;
                            rom_addr   <= FC3_BIAS_OFFSET;
                            weight_ptr <= FC3_WEIGHT_OFFSET;
                        end else begin
                            neuron_cnt <= neuron_cnt + 1'b1;
                            rom_addr   <= FC2_BIAS_OFFSET + neuron_cnt + 1'b1;
                            state      <= S_FC2_BIAS;
                        end
                    end
                end
                // FC3 LAYER: 84 Inputs -> 10 Neurons
                S_FC3_BIAS: begin
                    mac_acc   <= $signed(rom_dout);
                    input_cnt <= 9'd0;
                    mac_en    <= 1'b0;
                    state     <= S_FC3_MAC;
                end
                S_FC3_MAC: begin
                    if (input_cnt < 9'd84) begin
                        rom_addr    <= weight_ptr + input_cnt;
                        feature_reg <= fc2_buf[input_cnt];
                        input_cnt   <= input_cnt + 1'b1;
                    end else begin
                        input_cnt <= input_cnt + 1'b1;
                    end
                    mac_en <= (input_cnt < 9'd84);
                    if (mac_en) begin
                        mac_acc <= mac_acc + ($signed(feature_reg) * $signed(rom_dout));
                    end
                    if (input_cnt == 9'd85) begin
                        fc3_buf[neuron_cnt] <= quant_out_fc3;
                        weight_ptr          <= weight_ptr + 16'd84;
                        if (neuron_cnt == 7'd9) begin
                            state      <= S_ARGMAX;
                            neuron_cnt <= 7'd0;
                            max_score  <= -8'sd128;
                            best_class <= 4'd0;
                        end else begin
                            neuron_cnt <= neuron_cnt + 1'b1;
                            rom_addr   <= FC3_BIAS_OFFSET + neuron_cnt + 1'b1;
                            state      <= S_FC3_BIAS;
                        end
                    end
                end
                // ARGMAX: Tìm Neuron trong FC3 có Logit lớn nhất (Chữ số 0..9)
                S_ARGMAX: begin
                    if (neuron_cnt < 7'd10) begin
                        if ($signed(fc3_buf[neuron_cnt]) > $signed(max_score)) begin
                            max_score  <= fc3_buf[neuron_cnt];
                            best_class <= neuron_cnt[3:0];
                        end
                        neuron_cnt <= neuron_cnt + 1'b1;
                    end else begin
                        class_out <= best_class;
                        out_valid <= 1'b1;
                        done      <= 1'b1;
                        state     <= S_IDLE;
                    end
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
    
