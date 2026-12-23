`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module gemm_accelerator_top
(
    input  wire                     clk,
    input  wire                     rst_n,
    // Giao diện điều khiển chạy
    input  wire                     start,
    output wire                     busy,
    output wire                     done,
    // Giao diện đọc kết quả Ma trận C(4x4) sau khi DONE = 1
    input  wire [1:0]               rd_row,     // Đọc hàng 0, 1, 2, hoặc 3
    output wire signed [31:0]       c_out0,     // Phần tử C[rd_row][0]
    output wire signed [31:0]       c_out1,     // Phần tử C[rd_row][1]
    output wire signed [31:0]       c_out2,     // Phần tử C[rd_row][2]
    output wire signed [31:0]       c_out3      // Phần tử C[rd_row][3]
);
    // 1. KHAI BÁO TÍN HIỆU KẾT NỐI NỘI BỘ (INTERNAL WIRES)
    wire        rd_a_en;
    wire [2:0]  addr_a;
    wire        rd_w_en;
    wire [2:0]  addr_w;
    wire        load_w;
    wire        compute_en;
    wire        clear_acc;
    wire        phase;
    wire        acc_en;
    wire signed [7:0] mem_a_row0, mem_a_row1, mem_a_row2, mem_a_row3;
    wire signed [7:0] mem_w_col0, mem_w_col1, mem_w_col2, mem_w_col3;
    wire signed [7:0] skew_a_row0, skew_a_row1, skew_a_row2, skew_a_row3;
    wire signed [31:0] psum_bot0, psum_bot1, psum_bot2, psum_bot3;
    // 2. TÍCH HỢP BỘ ĐIỀU KHIỂN (GEMM CONTROLLER)=
    gemm_controller #(
        .TILE           (4),
        .K_TOTAL        (8),
        .K_PER_PHASE    (4),
        .PIPELINE_DELAY (5)
    ) u_controller (
        .clk        (clk),
        .rst_n      (rst_n),
        .start      (start),
        .rd_a_en    (rd_a_en),
        .addr_a     (addr_a),
        .rd_w_en    (rd_w_en),
        .addr_w     (addr_w),
        .load_w     (load_w),
        .compute_en (compute_en),
        .clear_acc  (clear_acc),
        .phase      (phase),
        .acc_en     (acc_en),
        .busy       (busy),
        .done       (done)
    );
    // 3. TÍCH HỢP BỘ NHỚ RAM (MEMORY INTERFACE)
    memory_interface #(
        .DATA_WIDTH (8),
        .M          (4),
        .K          (8),
        .N          (4)
    ) u_memory (
        .clk     (clk),
        .rst_n   (rst_n),
        .rd_a_en (rd_a_en),
        .addr_a  (addr_a),
        .a_row0  (mem_a_row0),
        .a_row1  (mem_a_row1),
        .a_row2  (mem_a_row2),
        .a_row3  (mem_a_row3),
        .rd_w_en (rd_w_en),
        .addr_w  (addr_w),
        .w_col0  (mem_w_col0),
        .w_col1  (mem_w_col1),
        .w_col2  (mem_w_col2),
        .w_col3  (mem_w_col3)
    );
    // 4. TÍCH HỢP KHỐI BẺ TRỄ ĐẦU VÀO (INPUT SKEWING)
    input_skewing u_skewing (
        .clk        (clk),
        .rst_n      (rst_n),
        .compute_en (compute_en),
        .a0_in      (mem_a_row0),
        .a1_in      (mem_a_row1),
        .a2_in      (mem_a_row2),
        .a3_in      (mem_a_row3),
        .a0_out     (skew_a_row0),
        .a1_out     (skew_a_row1),
        .a2_out     (skew_a_row2),
        .a3_out     (skew_a_row3)
    );
    // 5. TÍCH HỢP MẢNG TÂM THU 4x4 (SYSTOLIC ARRAY 4x4)
    systolic_array_4x4 u_systolic_array (
        .clk        (clk),
        .rst_n      (rst_n),
        .load_w     (load_w),
        .compute_en (compute_en),
        // Đầu vào ma trận A (đã qua bẻ trễ)
        .a_row0     (skew_a_row0),
        .a_row1     (skew_a_row1),
        .a_row2     (skew_a_row2),
        .a_row3     (skew_a_row3),
        // Đầu vào Weight B (nạp trực tiếp từ BRAM)
        .w_col0     (mem_w_col0),
        .w_col1     (mem_w_col1),
        .w_col2     (mem_w_col2),
        .w_col3     (mem_w_col3),
        // Output Psum chảy ra ở đáy mảng
        .psum_bot0  (psum_bot0),
        .psum_bot1  (psum_bot1),
        .psum_bot2  (psum_bot2),
        .psum_bot3  (psum_bot3)
    );
    // 6. TÍCH HỢP BỘ ĐỆM CỘNG DỒN (ACCUMULATOR BUFFER)
    accumulator_buffer #(
        .ACC_WIDTH  (32),
        .ARRAY_SIZE (4)
    ) u_acc_buffer (
        .clk       (clk),
        .rst_n     (rst_n),
        .clear     (clear_acc),
        .acc_en    (acc_en),
        .phase     (phase),
        .psum_bot0 (psum_bot0),
        .psum_bot1 (psum_bot1),
        .psum_bot2 (psum_bot2),
        .psum_bot3 (psum_bot3),
        .rd_row    (rd_row),
        .c_out0    (c_out0),
        .c_out1    (c_out1),
        .c_out2    (c_out2),
        .c_out3    (c_out3)
    );
endmodule