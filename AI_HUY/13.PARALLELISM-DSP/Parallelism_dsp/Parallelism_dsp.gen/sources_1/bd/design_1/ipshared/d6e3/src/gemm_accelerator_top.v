`timescale 1ns / 1ps
module gemm_accelerator_top
(
    input  wire                     clk,
    input  wire                     rst_n,
 
    // --- Cong nap du lieu tu ben ngoai (thay readmemh) ---
    input  wire                     wr_a_en,
    input  wire [6:0]               wr_addr_a,   // 0..(8*16-1)=127
    input  wire signed [7:0]        wr_data_a,
    input  wire                     wr_b_en,
    input  wire [6:0]               wr_addr_b,   // 0..(16*8-1)=127
    input  wire signed [7:0]        wr_data_b,
 
    // --- Giao dien dieu khien chay ---
    input  wire                     start,
    output wire                     busy,
    output wire                     done,
 
    // --- Giao dien doc ket qua Ma tran C(8x8) sau khi DONE = 1 ---
    input  wire [2:0]               rd_row,     // Doc hang 0..7
    output wire signed [31:0]       c_out0,
    output wire signed [31:0]       c_out1,
    output wire signed [31:0]       c_out2,
    output wire signed [31:0]       c_out3,
    output wire signed [31:0]       c_out4,
    output wire signed [31:0]       c_out5,
    output wire signed [31:0]       c_out6,
    output wire signed [31:0]       c_out7
);
    // 1. KHAI BAO TIN HIEU KET NOI NOI BO (INTERNAL WIRES)
    wire        rd_a_en;
    wire [3:0]  addr_a;
    wire        rd_w_en;
    wire [3:0]  addr_w;
    wire        load_w;
    wire        compute_en;
    wire        clear_acc;
    wire        phase;
    wire        acc_en;
 
    wire signed [7:0] mem_a_row0, mem_a_row1, mem_a_row2, mem_a_row3;
    wire signed [7:0] mem_a_row4, mem_a_row5, mem_a_row6, mem_a_row7;
    wire signed [7:0] mem_w_col0, mem_w_col1, mem_w_col2, mem_w_col3;
    wire signed [7:0] mem_w_col4, mem_w_col5, mem_w_col6, mem_w_col7;
    wire signed [7:0] skew_a_row0, skew_a_row1, skew_a_row2, skew_a_row3;
    wire signed [7:0] skew_a_row4, skew_a_row5, skew_a_row6, skew_a_row7;
    wire signed [31:0] psum_bot0, psum_bot1, psum_bot2, psum_bot3;
    wire signed [31:0] psum_bot4, psum_bot5, psum_bot6, psum_bot7;
 
    // 2. TICH HOP BO DIEU KHIEN (GEMM CONTROLLER)
    gemm_controller #(
        .TILE           (8),
        .K_TOTAL        (16),
        .K_PER_PHASE    (8),
        .PIPELINE_DELAY (9)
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
 
    // 3. TICH HOP BO NHO RAM (MEMORY INTERFACE) - co cong nap ngoai
    memory_interface #(
        .DATA_WIDTH (8),
        .M          (8),
        .K          (16),
        .N          (8)
    ) u_memory (
        .clk       (clk),
        .rst_n     (rst_n),
        .wr_a_en   (wr_a_en),
        .wr_addr_a (wr_addr_a),
        .wr_data_a (wr_data_a),
        .wr_b_en   (wr_b_en),
        .wr_addr_b (wr_addr_b),
        .wr_data_b (wr_data_b),
        .rd_a_en   (rd_a_en),
        .addr_a    (addr_a),
        .a_row0    (mem_a_row0), .a_row1 (mem_a_row1),
        .a_row2    (mem_a_row2), .a_row3 (mem_a_row3),
        .a_row4    (mem_a_row4), .a_row5 (mem_a_row5),
        .a_row6    (mem_a_row6), .a_row7 (mem_a_row7),
        .rd_w_en   (rd_w_en),
        .addr_w    (addr_w),
        .w_col0    (mem_w_col0), .w_col1 (mem_w_col1),
        .w_col2    (mem_w_col2), .w_col3 (mem_w_col3),
        .w_col4    (mem_w_col4), .w_col5 (mem_w_col5),
        .w_col6    (mem_w_col6), .w_col7 (mem_w_col7)
    );
 
    // 4. TICH HOP KHOI BE TRE DAU VAO (INPUT SKEWING)
    input_skewing u_skewing (
        .clk        (clk),
        .rst_n      (rst_n),
        .compute_en (compute_en),
        .a0_in      (mem_a_row0), .a1_in (mem_a_row1),
        .a2_in      (mem_a_row2), .a3_in (mem_a_row3),
        .a4_in      (mem_a_row4), .a5_in (mem_a_row5),
        .a6_in      (mem_a_row6), .a7_in (mem_a_row7),
        .a0_out     (skew_a_row0), .a1_out (skew_a_row1),
        .a2_out     (skew_a_row2), .a3_out (skew_a_row3),
        .a4_out     (skew_a_row4), .a5_out (skew_a_row5),
        .a6_out     (skew_a_row6), .a7_out (skew_a_row7)
    );
 
    // 5. TICH HOP MANG TAM THU 8x8 (SYSTOLIC ARRAY 8x8)
    systolic_array_8x8 u_systolic_array (
        .clk        (clk),
        .rst_n      (rst_n),
        .load_w     (load_w),
        .compute_en (compute_en),
        .a_row0     (skew_a_row0), .a_row1 (skew_a_row1),
        .a_row2     (skew_a_row2), .a_row3 (skew_a_row3),
        .a_row4     (skew_a_row4), .a_row5 (skew_a_row5),
        .a_row6     (skew_a_row6), .a_row7 (skew_a_row7),
        .w_col0     (mem_w_col0), .w_col1 (mem_w_col1),
        .w_col2     (mem_w_col2), .w_col3 (mem_w_col3),
        .w_col4     (mem_w_col4), .w_col5 (mem_w_col5),
        .w_col6     (mem_w_col6), .w_col7 (mem_w_col7),
        .psum_bot0  (psum_bot0), .psum_bot1 (psum_bot1),
        .psum_bot2  (psum_bot2), .psum_bot3 (psum_bot3),
        .psum_bot4  (psum_bot4), .psum_bot5 (psum_bot5),
        .psum_bot6  (psum_bot6), .psum_bot7 (psum_bot7)
    );
 
    // 6. TICH HOP BO DEM CONG DON (ACCUMULATOR BUFFER)
    accumulator_buffer #(
        .ACC_WIDTH  (32),
        .ARRAY_SIZE (8)
    ) u_acc_buffer (
        .clk       (clk),
        .rst_n     (rst_n),
        .clear     (clear_acc),
        .acc_en    (acc_en),
        .phase     (phase),
        .psum_bot0 (psum_bot0), .psum_bot1 (psum_bot1),
        .psum_bot2 (psum_bot2), .psum_bot3 (psum_bot3),
        .psum_bot4 (psum_bot4), .psum_bot5 (psum_bot5),
        .psum_bot6 (psum_bot6), .psum_bot7 (psum_bot7),
        .rd_row    (rd_row),
        .c_out0    (c_out0), .c_out1 (c_out1),
        .c_out2    (c_out2), .c_out3 (c_out3),
        .c_out4    (c_out4), .c_out5 (c_out5),
        .c_out6    (c_out6), .c_out7 (c_out7)
    );
endmodule