`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module memory_interface
#(
    parameter DATA_WIDTH = 8,
    parameter M          = 4,
    parameter K          = 8,
    parameter N          = 4
)
(
    input  wire                     clk,
    input  wire                     rst_n,
    // Giao tiếp đọc ma trận Input A
    input  wire                     rd_a_en,
    input  wire [2:0]               addr_a,        
    output reg  signed [DATA_WIDTH-1:0] a_row0,
    output reg  signed [DATA_WIDTH-1:0] a_row1,
    output reg  signed [DATA_WIDTH-1:0] a_row2,
    output reg  signed [DATA_WIDTH-1:0] a_row3,
    // Gio tiếp đọc ma trận Weight B
    input  wire                     rd_w_en,
    input  wire [2:0]               addr_w,        
    output reg  signed [DATA_WIDTH-1:0] w_col0,
    output reg  signed [DATA_WIDTH-1:0] w_col1,
    output reg  signed [DATA_WIDTH-1:0] w_col2,
    output reg  signed [DATA_WIDTH-1:0] w_col3
);
    // 1. BỘ NHỚ BRAM
    reg signed [DATA_WIDTH-1:0] ram_a [0:(M*K)-1];
    reg signed [DATA_WIDTH-1:0] ram_b [0:(K*N)-1];
    initial begin
        $readmemh("matrix_a.hex", ram_a);
        $readmemh("matrix_b.hex", ram_b);
    end
    // 2. TÍNH TOÁN VỊ TRÍ HÀNG VÀ BƯỚC NHẢY PHASE K
    // addr_a[1:0] là chỉ số hàng m (0, 1, 2, 3)
    // addr_a[2]   đánh dấu Phase: 0 -> K_offset = 0, 1 -> K_offset = 4
    wire [1:0] row_m    = addr_a[1:0];
    wire [2:0] k_offset = addr_a[2] ? 3'd4 : 3'd0;
    // 3. LOGIC ĐỌC MA TRẬN A (ĐUỔI DỮ LIỆU THEO CỘT VÀO CÁC HÀNG CỦA ARRAY)
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_row0 <= {DATA_WIDTH{1'b0}};
            a_row1 <= {DATA_WIDTH{1'b0}};
            a_row2 <= {DATA_WIDTH{1'b0}};
            a_row3 <= {DATA_WIDTH{1'b0}};
        end
        else if (rd_a_en) begin
            a_row0 <= ram_a[(row_m * K) + 0 + k_offset];
            a_row1 <= ram_a[(row_m * K) + 1 + k_offset];
            a_row2 <= ram_a[(row_m * K) + 2 + k_offset];
            a_row3 <= ram_a[(row_m * K) + 3 + k_offset];
        end
        else begin
            a_row0 <= {DATA_WIDTH{1'b0}};
            a_row1 <= {DATA_WIDTH{1'b0}};
            a_row2 <= {DATA_WIDTH{1'b0}};
            a_row3 <= {DATA_WIDTH{1'b0}};
        end
    end
    // 4. LOGIC ĐỌC MA TRẬN WEIGHT B
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            w_col0 <= {DATA_WIDTH{1'b0}};
            w_col1 <= {DATA_WIDTH{1'b0}};
            w_col2 <= {DATA_WIDTH{1'b0}};
            w_col3 <= {DATA_WIDTH{1'b0}};
        end
        else if (rd_w_en) begin
            w_col0 <= ram_b[(addr_w * N) + 0];
            w_col1 <= ram_b[(addr_w * N) + 1];
            w_col2 <= ram_b[(addr_w * N) + 2];
            w_col3 <= ram_b[(addr_w * N) + 3];
        end
        else begin
            w_col0 <= {DATA_WIDTH{1'b0}};
            w_col1 <= {DATA_WIDTH{1'b0}};
            w_col2 <= {DATA_WIDTH{1'b0}};
            w_col3 <= {DATA_WIDTH{1'b0}};
        end
    end
endmodule