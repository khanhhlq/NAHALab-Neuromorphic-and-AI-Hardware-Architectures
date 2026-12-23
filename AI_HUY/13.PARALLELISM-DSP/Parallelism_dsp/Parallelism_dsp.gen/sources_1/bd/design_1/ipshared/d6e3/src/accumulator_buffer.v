`timescale 1ns / 1ps
module accumulator_buffer
#(
    parameter ACC_WIDTH  = 32,
    parameter ARRAY_SIZE = 8
)
(
    input  wire                        clk,
    input  wire                        rst_n,
    input  wire                        clear,
    input  wire                        acc_en,
    input  wire                        phase,      // 0: Phase 0 (Ghi moi), 1: Phase 1 (Cong don)
 
    input  wire signed [ACC_WIDTH-1:0] psum_bot0,
    input  wire signed [ACC_WIDTH-1:0] psum_bot1,
    input  wire signed [ACC_WIDTH-1:0] psum_bot2,
    input  wire signed [ACC_WIDTH-1:0] psum_bot3,
    input  wire signed [ACC_WIDTH-1:0] psum_bot4,
    input  wire signed [ACC_WIDTH-1:0] psum_bot5,
    input  wire signed [ACC_WIDTH-1:0] psum_bot6,
    input  wire signed [ACC_WIDTH-1:0] psum_bot7,
 
    input  wire [2:0]                  rd_row,     // chon hang muon doc (0..7)
 
    output wire signed [ACC_WIDTH-1:0] c_out0,
    output wire signed [ACC_WIDTH-1:0] c_out1,
    output wire signed [ACC_WIDTH-1:0] c_out2,
    output wire signed [ACC_WIDTH-1:0] c_out3,
    output wire signed [ACC_WIDTH-1:0] c_out4,
    output wire signed [ACC_WIDTH-1:0] c_out5,
    output wire signed [ACC_WIDTH-1:0] c_out6,
    output wire signed [ACC_WIDTH-1:0] c_out7
);
    localparam N = ARRAY_SIZE; // = 8
 
    // 1. BO NHO LUU TRU MA TRAN KET QUA C (NxN, ACC_WIDTH-bit signed)
    reg signed [ACC_WIDTH-1:0] buffer [0:N-1][0:N-1];
 
    // 2. MACH BE TRE SKEWING CHO ACC_EN (chuoi shift-register, giong het
    //    nguyen ly ban goc voi acc_en_d1..d3, chi mo rong toi d1..d7)
    reg [N-1:0] acc_en_dly; // acc_en_dly[k-1] = acc_en tre k chu ky (k=1..N-1)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            acc_en_dly <= {N{1'b0}};
        else
            acc_en_dly <= {acc_en_dly[N-2:0], acc_en};
    end
 
    wire [N-1:0] acc_en_col;
    assign acc_en_col[0] = acc_en;
    genvar g;
    generate
        for (g = 1; g < N; g = g + 1) begin : ACC_EN_TAP
            assign acc_en_col[g] = acc_en_dly[g-1];
        end
    endgenerate
 
    // 3. CON TRO HANG (ROW POINTER) DOC LAP CHO TUNG COT
    reg [2:0] row_ptr [0:N-1];
 
    // Gom Psum vao bus mang de duyet vong lap
    wire signed [ACC_WIDTH-1:0] psum_in [0:N-1];
    assign psum_in[0] = psum_bot0; assign psum_in[1] = psum_bot1;
    assign psum_in[2] = psum_bot2; assign psum_in[3] = psum_bot3;
    assign psum_in[4] = psum_bot4; assign psum_in[5] = psum_bot5;
    assign psum_in[6] = psum_bot6; assign psum_in[7] = psum_bot7;
 
    // 4. LOGIC GHI (PHASE 0) VA CONG DON (PHASE 1) - y het ban goc
    integer r, c, col_idx;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (r = 0; r < N; r = r + 1)
                for (c = 0; c < N; c = c + 1)
                    buffer[r][c] <= {ACC_WIDTH{1'b0}};
            for (c = 0; c < N; c = c + 1)
                row_ptr[c] <= 3'b0;
        end
        else if (clear) begin
            for (r = 0; r < N; r = r + 1)
                for (c = 0; c < N; c = c + 1)
                    buffer[r][c] <= {ACC_WIDTH{1'b0}};
            for (c = 0; c < N; c = c + 1)
                row_ptr[c] <= 3'b0;
        end
        else begin
            for (col_idx = 0; col_idx < N; col_idx = col_idx + 1) begin
                if (acc_en_col[col_idx]) begin
                    if (phase == 1'b0)
                        // Phase 0: luu Psum tam thoi tu Phase 0 vao buffer
                        buffer[row_ptr[col_idx]][col_idx] <= psum_in[col_idx];
                    else
                        // Phase 1: Psum moi cong truc tiep voi Phase 0 da luu
                        buffer[row_ptr[col_idx]][col_idx] <= buffer[row_ptr[col_idx]][col_idx] + psum_in[col_idx];
                    row_ptr[col_idx] <= row_ptr[col_idx] + 3'b1;
                end
                else begin
                    row_ptr[col_idx] <= 3'b0;
                end
            end
        end
    end
 
    // 5. TRICH XUAT HANG KET QUA THEO DIA CHI RD_ROW
    assign c_out0 = buffer[rd_row][0];
    assign c_out1 = buffer[rd_row][1];
    assign c_out2 = buffer[rd_row][2];
    assign c_out3 = buffer[rd_row][3];
    assign c_out4 = buffer[rd_row][4];
    assign c_out5 = buffer[rd_row][5];
    assign c_out6 = buffer[rd_row][6];
    assign c_out7 = buffer[rd_row][7];
endmodule