`timescale 1ns / 1ps
module memory_interface
#(
    parameter DATA_WIDTH = 8,
    parameter M          = 8,
    parameter K          = 16,
    parameter N          = 8
)
(
    input  wire                         clk,
    input  wire                         rst_n,
 
    // --- Cong GHI TU BEN NGOAI (thay the cho readmemh co dinh) ---
    input  wire                         wr_a_en,
    input  wire [$clog2(M*K)-1:0]       wr_addr_a,
    input  wire signed [DATA_WIDTH-1:0] wr_data_a,
    input  wire                         wr_b_en,
    input  wire [$clog2(K*N)-1:0]       wr_addr_b,
    input  wire signed [DATA_WIDTH-1:0] wr_data_b,
 
    // --- Giao tiep doc ma tran Input A (dieu khien boi gemm_controller) ---
    input  wire                         rd_a_en,
    input  wire [3:0]                   addr_a,
    output reg  signed [DATA_WIDTH-1:0] a_row0,
    output reg  signed [DATA_WIDTH-1:0] a_row1,
    output reg  signed [DATA_WIDTH-1:0] a_row2,
    output reg  signed [DATA_WIDTH-1:0] a_row3,
    output reg  signed [DATA_WIDTH-1:0] a_row4,
    output reg  signed [DATA_WIDTH-1:0] a_row5,
    output reg  signed [DATA_WIDTH-1:0] a_row6,
    output reg  signed [DATA_WIDTH-1:0] a_row7,
 
    // --- Giao tiep doc ma tran Weight B ---
    input  wire                         rd_w_en,
    input  wire [3:0]                   addr_w,
    output reg  signed [DATA_WIDTH-1:0] w_col0,
    output reg  signed [DATA_WIDTH-1:0] w_col1,
    output reg  signed [DATA_WIDTH-1:0] w_col2,
    output reg  signed [DATA_WIDTH-1:0] w_col3,
    output reg  signed [DATA_WIDTH-1:0] w_col4,
    output reg  signed [DATA_WIDTH-1:0] w_col5,
    output reg  signed [DATA_WIDTH-1:0] w_col6,
    output reg  signed [DATA_WIDTH-1:0] w_col7
);
    // 1. BO NHO BRAM (khong con initial readmemh - nap tu ben ngoai qua wr_*)
    reg signed [DATA_WIDTH-1:0] ram_a [0:(M*K)-1];
    reg signed [DATA_WIDTH-1:0] ram_b [0:(K*N)-1];
 
    // 1b. LOGIC GHI TU BEN NGOAI (moi - phuc vu nap ngoai qua AXI wrapper sau nay)
    always @(posedge clk) begin
        if (wr_a_en)
            ram_a[wr_addr_a] <= wr_data_a;
    end
    always @(posedge clk) begin
        if (wr_b_en)
            ram_b[wr_addr_b] <= wr_data_b;
    end
 
    // 2. TINH TOAN VI TRI HANG VA BUOC NHAY PHASE K
    // addr_a[2:0] la chi so hang m (0..7) vi TILE=8=2^3
    // addr_a[3]   danh dau Phase: 0 -> K_offset = 0, 1 -> K_offset = 8
    wire [2:0] row_m    = addr_a[2:0];
    wire [3:0] k_offset = addr_a[3] ? 4'd8 : 4'd0;
 
    // 3. LOGIC DOC MA TRAN A (duoi du lieu theo cot vao cac hang cua array)
    //    Y HET nguyen ly ban goc, chi mo rong 4 -> 8 hang
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            a_row0 <= {DATA_WIDTH{1'b0}}; a_row1 <= {DATA_WIDTH{1'b0}};
            a_row2 <= {DATA_WIDTH{1'b0}}; a_row3 <= {DATA_WIDTH{1'b0}};
            a_row4 <= {DATA_WIDTH{1'b0}}; a_row5 <= {DATA_WIDTH{1'b0}};
            a_row6 <= {DATA_WIDTH{1'b0}}; a_row7 <= {DATA_WIDTH{1'b0}};
        end
        else if (rd_a_en) begin
            a_row0 <= ram_a[(row_m * K) + 0 + k_offset];
            a_row1 <= ram_a[(row_m * K) + 1 + k_offset];
            a_row2 <= ram_a[(row_m * K) + 2 + k_offset];
            a_row3 <= ram_a[(row_m * K) + 3 + k_offset];
            a_row4 <= ram_a[(row_m * K) + 4 + k_offset];
            a_row5 <= ram_a[(row_m * K) + 5 + k_offset];
            a_row6 <= ram_a[(row_m * K) + 6 + k_offset];
            a_row7 <= ram_a[(row_m * K) + 7 + k_offset];
        end
        else begin
            a_row0 <= {DATA_WIDTH{1'b0}}; a_row1 <= {DATA_WIDTH{1'b0}};
            a_row2 <= {DATA_WIDTH{1'b0}}; a_row3 <= {DATA_WIDTH{1'b0}};
            a_row4 <= {DATA_WIDTH{1'b0}}; a_row5 <= {DATA_WIDTH{1'b0}};
            a_row6 <= {DATA_WIDTH{1'b0}}; a_row7 <= {DATA_WIDTH{1'b0}};
        end
    end
 
    // 4. LOGIC DOC MA TRAN WEIGHT B - Y HET nguyen ly ban goc, mo rong 4 -> 8 cot
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            w_col0 <= {DATA_WIDTH{1'b0}}; w_col1 <= {DATA_WIDTH{1'b0}};
            w_col2 <= {DATA_WIDTH{1'b0}}; w_col3 <= {DATA_WIDTH{1'b0}};
            w_col4 <= {DATA_WIDTH{1'b0}}; w_col5 <= {DATA_WIDTH{1'b0}};
            w_col6 <= {DATA_WIDTH{1'b0}}; w_col7 <= {DATA_WIDTH{1'b0}};
        end
        else if (rd_w_en) begin
            w_col0 <= ram_b[(addr_w * N) + 0];
            w_col1 <= ram_b[(addr_w * N) + 1];
            w_col2 <= ram_b[(addr_w * N) + 2];
            w_col3 <= ram_b[(addr_w * N) + 3];
            w_col4 <= ram_b[(addr_w * N) + 4];
            w_col5 <= ram_b[(addr_w * N) + 5];
            w_col6 <= ram_b[(addr_w * N) + 6];
            w_col7 <= ram_b[(addr_w * N) + 7];
        end
        else begin
            w_col0 <= {DATA_WIDTH{1'b0}}; w_col1 <= {DATA_WIDTH{1'b0}};
            w_col2 <= {DATA_WIDTH{1'b0}}; w_col3 <= {DATA_WIDTH{1'b0}};
            w_col4 <= {DATA_WIDTH{1'b0}}; w_col5 <= {DATA_WIDTH{1'b0}};
            w_col6 <= {DATA_WIDTH{1'b0}}; w_col7 <= {DATA_WIDTH{1'b0}};
        end
    end
endmodule