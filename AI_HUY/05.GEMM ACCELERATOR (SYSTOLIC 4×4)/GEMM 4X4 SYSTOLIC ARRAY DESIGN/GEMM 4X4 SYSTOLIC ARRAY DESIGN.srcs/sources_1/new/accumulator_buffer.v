`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module accumulator_buffer
#(
    parameter ACC_WIDTH  = 32,
    parameter ARRAY_SIZE = 4
)
(
    input  wire                     clk,
    input  wire                     rst_n,
    input  wire                     clear,     
    input  wire                     acc_en,     
    input  wire                     phase,      // 0: Phase 0 (Ghi mới), 1: Phase 1 (Cộng dồn)
    input  wire signed [ACC_WIDTH-1:0] psum_bot0,
    input  wire signed [ACC_WIDTH-1:0] psum_bot1,
    input  wire signed [ACC_WIDTH-1:0] psum_bot2,
    input  wire signed [ACC_WIDTH-1:0] psum_bot3,
    input  wire [1:0]               rd_row,     // Chọn hàng muốn đọc (0, 1, 2, 3)
    output wire signed [ACC_WIDTH-1:0] c_out0,   
    output wire signed [ACC_WIDTH-1:0] c_out1,   
    output wire signed [ACC_WIDTH-1:0] c_out2,   
    output wire signed [ACC_WIDTH-1:0] c_out3    
);
    // 1. BỘ NỚ LƯU TRỮ MA TRẬN KẾT QUẢ C (4x4, 32-BIT SIGNED)
    reg signed [ACC_WIDTH-1:0] buffer [0:3][0:3];
    // 2. MẠCH BẺ TRỄ SKEWING CHO TÍN HIỆU ACC_EN (ALIGNMENT SHIFT REGISTER)
    reg acc_en_d1, acc_en_d2, acc_en_d3;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc_en_d1 <= 1'b0;
            acc_en_d2 <= 1'b0;
            acc_en_d3 <= 1'b0;
        end
        else begin
            acc_en_d1 <= acc_en;
            acc_en_d2 <= acc_en_d1;
            acc_en_d3 <= acc_en_d2;
        end
    end
    wire [3:0] acc_en_col;
    assign acc_en_col[0] = acc_en;
    assign acc_en_col[1] = acc_en_d1;
    assign acc_en_col[2] = acc_en_d2;
    assign acc_en_col[3] = acc_en_d3;
    // 3. CON TRỎ HÀNG (ROW POINTER) ĐỘC LẬP CHO TỪNG CỘT
    reg [1:0] row_ptr [0:3];
    // Gom dữ liệu Psum vào bus mảng để duyệt vòng lặp
    wire signed [ACC_WIDTH-1:0] psum_in [0:3];
    assign psum_in[0] = psum_bot0;
    assign psum_in[1] = psum_bot1;
    assign psum_in[2] = psum_bot2;
    assign psum_in[3] = psum_bot3;
    // 4. LOGIC GHI (PHASE 0) VÀ CỘNG DỒN (PHASE 1)
    integer r, c, col_idx;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (r = 0; r < 4; r = r + 1) begin
                for (c = 0; c < 4; c = c + 1) begin
                    buffer[r][c] <= {ACC_WIDTH{1'b0}};
                end
            end
            for (c = 0; c < 4; c = c + 1) begin
                row_ptr[c] <= 2'b0;
            end
        end
        else if (clear) begin
            for (r = 0; r < 4; r = r + 1) begin
                for (c = 0; c < 4; c = c + 1) begin
                    buffer[r][c] <= {ACC_WIDTH{1'b0}};
                end
            end
            for (c = 0; c < 4; c = c + 1) begin
                row_ptr[c] <= 2'b0;
            end
        end
        else begin
            for (col_idx = 0; col_idx < 4; col_idx = col_idx + 1) begin
                if (acc_en_col[col_idx]) begin
                    if (phase == 1'b0) begin
                        // Phase 0: Lưu kết quả Psum tạm thời từ Phase 0 vào buffer
                        buffer[row_ptr[col_idx]][col_idx] <= psum_in[col_idx];
                    end
                    else begin
                        // Phase 1: Lấy Psum mới cộng trực tiếp với kết quả Phase 0 đã lưu
                        buffer[row_ptr[col_idx]][col_idx] <= buffer[row_ptr[col_idx]][col_idx] + psum_in[col_idx];
                    end
                    // Tăng con trỏ hàng để chờ phần tử tiếp theo của cột đó
                    row_ptr[col_idx] <= row_ptr[col_idx] + 1'b1;
                end
                else begin
                    // Tự động reset con trỏ hàng về 0 khi kết thúc đợt dữ liệu
                    row_ptr[col_idx] <= 2'b0;
                end
            end
        end
    end
    // 5. TRÍCH XUẤT HÀNG KẾT QUẢ THEO ĐỊA CHỈ RD_ROW
    assign c_out0 = buffer[rd_row][0];
    assign c_out1 = buffer[rd_row][1];
    assign c_out2 = buffer[rd_row][2];
    assign c_out3 = buffer[rd_row][3];
endmodule
