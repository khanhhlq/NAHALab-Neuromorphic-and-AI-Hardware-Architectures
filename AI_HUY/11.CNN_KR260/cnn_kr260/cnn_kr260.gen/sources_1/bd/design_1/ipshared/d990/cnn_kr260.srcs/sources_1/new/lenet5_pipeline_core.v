`timescale 1ns / 1ps
`include "lenet5_param.vh"

module lenet5_pipeline_core (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    start,           // Tín hiệu bắt đầu suy luận 1 ảnh
    output reg                     busy,            // Core đang bận xử lý
    output reg                     done,            // Hoàn thành nhận dạng 1 ảnh

    // Giao tiếp RAM Ảnh đầu vào (32x32 = 1024 bytes) - ĐÃ SỬA: output wire
    output wire [9:0]              img_rd_addr,
    input  wire signed [7:0]       img_rd_data,

    // Giao tiếp ROM Trọng số & Biases dùng chung toàn bộ LeNet-5
    output reg  [ADDR_WIDTH-1:0]   rom_addr,
    input  wire signed [7:0]       rom_dout,

    // Kết quả phân loại đầu ra (Dự đoán chữ số 0..9)
    output wire [3:0]              class_out,
    output wire                    out_valid
);

    // 1. Khai báo FSM Quản lý Pipeline
    localparam S_IDLE        = 2'd0;
    localparam S_CONV1_POOL1 = 2'd1;
    localparam S_CONV2_POOL2 = 2'd2;
    localparam S_FC_ENGINE   = 2'd3;
    reg [1:0] state;

    // 2. Tín hiệu Trigger & Done cho các tầng
    reg  c1s2_start;
    wire c1s2_done;
    reg  c3s4_start;
    wire c3s4_done;
    reg  fc_start;
    wire fc_done;

    // Bus ROM của riêng từng khối
    wire [ADDR_WIDTH-1:0] c1s2_rom_addr;
    wire [ADDR_WIDTH-1:0] c3s4_rom_addr;
    wire [ADDR_WIDTH-1:0] fc_rom_addr;

    // 3. Khai báo BRAM Trung gian (Inter-stage Feature Buffers)
    // Buffer giữa S2 -> C3 (6 feature maps x 14 x 14 = 1,176 elements)
    reg  signed [7:0] s2_buffer [0:1175];
    wire [10:0]        s2_wr_addr;
    wire signed [7:0] s2_wr_data;
    wire              s2_wr_en;
    wire [10:0]        s2_rd_addr;
    reg  signed [7:0] s2_rd_data;

    // Buffer Flatten giữa S4 -> FC1 (16 feature maps x 5 x 5 = 400 elements)
    reg  signed [7:0] flatten_buffer [0:399];
    wire [8:0]         flatten_wr_addr;
    wire signed [7:0] flatten_wr_data;
    wire              flatten_wr_en;
    wire [8:0]         flatten_rd_addr;
    reg  signed [7:0] flatten_rd_data;

    // Ghi/Đọc S2 Buffer (Infer BRAM 1-cycle latency)
    always @(posedge clk) begin
        if (s2_wr_en)
            s2_buffer[s2_wr_addr] <= s2_wr_data;
        s2_rd_data <= s2_buffer[s2_rd_addr];
    end

    // Ghi/Đọc Flatten Buffer (Infer BRAM 1-cycle latency)
    always @(posedge clk) begin
        if (flatten_wr_en)
            flatten_buffer[flatten_wr_addr] <= flatten_wr_data;
        flatten_rd_data <= flatten_buffer[flatten_rd_addr];
    end

    // 4. Multiplexer Điều khiển ROM Trọng số (ROM Bus Arbitration)
    always @(*) begin
        case (state)
            S_CONV1_POOL1: rom_addr = c1s2_rom_addr;
            S_CONV2_POOL2: rom_addr = c3s4_rom_addr;
            S_FC_ENGINE:   rom_addr = fc_rom_addr;
            default:       rom_addr = {ADDR_WIDTH{1'b0}};
        endcase
    end

    // 5. Instantiation các Khối Engine Con
    // Engine C1 (Conv 5x5) + S2 (Max Pooling 2x2)
    conv1_pool1_engine u_conv1_pool1 (
        .clk            (clk),
        .rst_n          (rst_n),
        .start          (c1s2_start),
        .done           (c1s2_done),
        .img_rd_addr    (img_rd_addr),
        .img_rd_data    (img_rd_data),
        .rom_addr       (c1s2_rom_addr),
        .rom_dout       (rom_dout),
        .s2_wr_addr     (s2_wr_addr),
        .s2_wr_data     (s2_wr_data),
        .s2_wr_en       (s2_wr_en)
    );

    // Engine C3 (Conv 5x5) + S4 (Max Pooling 2x2)
    conv2_pool2_engine u_conv2_pool2 (
        .clk            (clk),
        .rst_n          (rst_n),
        .start          (c3s4_start),
        .done           (c3s4_done),
        .s2_rd_addr     (s2_rd_addr),
        .s2_rd_data     (s2_rd_data),
        .rom_addr       (c3s4_rom_addr),
        .rom_dout       (rom_dout),
        .flatten_wr_addr(flatten_wr_addr),
        .flatten_wr_data(flatten_wr_data),
        .flatten_wr_en  (flatten_wr_en)
    );

    // Engine FC Layers (FC1 -> FC2 -> FC3 -> Argmax)
    fc_layers_engine u_fc_engine (
        .clk            (clk),
        .rst_n          (rst_n),
        .start          (fc_start),
        .done           (fc_done),
        .flatten_rd_addr(flatten_rd_addr),
        .flatten_rd_data(flatten_rd_data),
        .rom_addr       (fc_rom_addr),
        .rom_dout       (rom_dout),
        .class_out      (class_out),
        .out_valid      (out_valid)
    );

    // 6. Top Pipeline FSM Sequence Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state      <= S_IDLE;
            busy       <= 1'b0;
            done       <= 1'b0;
            c1s2_start <= 1'b0;
            c3s4_start <= 1'b0;
            fc_start   <= 1'b0;
        end else begin
            // Mặc định hạ pulse start của các engine về 0 sau 1 cycle
            c1s2_start <= 1'b0;
            c3s4_start <= 1'b0;
            fc_start   <= 1'b0;

            case (state)
                S_IDLE: begin
                    done <= 1'b0;
                    if (start) begin
                        busy       <= 1'b1;
                        c1s2_start <= 1'b1;
                        state      <= S_CONV1_POOL1;
                    end else begin
                        busy <= 1'b0;
                    end
                end

                S_CONV1_POOL1: begin
                    if (c1s2_done) begin
                        c3s4_start <= 1'b1;
                        state      <= S_CONV2_POOL2;
                    end
                end

                S_CONV2_POOL2: begin
                    if (c3s4_done) begin
                        fc_start <= 1'b1;
                        state    <= S_FC_ENGINE;
                    end
                end

                S_FC_ENGINE: begin
                    if (fc_done) begin
                        busy  <= 1'b0;
                        done  <= 1'b1;
                        state <= S_IDLE;
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule
