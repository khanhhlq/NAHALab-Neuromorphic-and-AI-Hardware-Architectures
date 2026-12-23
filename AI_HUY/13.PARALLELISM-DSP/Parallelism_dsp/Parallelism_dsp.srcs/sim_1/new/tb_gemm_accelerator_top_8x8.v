`timescale 1ns/1ps
 
module tb_gemm_accelerator_top_8x8;
 
    // ---- Thong so kich thuoc ----
    localparam M = 8;
    localparam K = 16;
    localparam N = 8;
    localparam CLK_PERIOD = 10;
 
    // ---- Tin hieu ket noi DUT ----
    reg                      clk;
    reg                      rst_n;
 
    reg                      wr_a_en;
    reg  [6:0]                wr_addr_a;
    reg  signed [7:0]        wr_data_a;
    reg                      wr_b_en;
    reg  [6:0]                wr_addr_b;
    reg  signed [7:0]        wr_data_b;
 
    reg                      start;
    wire                     busy;
    wire                     done;
 
    reg  [2:0]               rd_row;
    wire signed [31:0]       c_out0, c_out1, c_out2, c_out3;
    wire signed [31:0]       c_out4, c_out5, c_out6, c_out7;
 
    // ---- Bo nho luu du lieu test doc tu file .mem ----
    reg signed [7:0]  mem_a        [0:(M*K)-1];   // 128 phan tu
    reg signed [7:0]  mem_b        [0:(K*N)-1];   // 128 phan tu
    reg signed [31:0] mem_c_golden [0:(M*N)-1];   // 64 phan tu
 
    integer idx;
    integer i;
    integer pass_count;
    integer total_count;
 
    // ---- Khoi tao DUT ----
    gemm_accelerator_top DUT (
        .clk        (clk),
        .rst_n      (rst_n),
        .wr_a_en    (wr_a_en),
        .wr_addr_a  (wr_addr_a),
        .wr_data_a  (wr_data_a),
        .wr_b_en    (wr_b_en),
        .wr_addr_b  (wr_addr_b),
        .wr_data_b  (wr_data_b),
        .start      (start),
        .busy       (busy),
        .done       (done),
        .rd_row     (rd_row),
        .c_out0     (c_out0),
        .c_out1     (c_out1),
        .c_out2     (c_out2),
        .c_out3     (c_out3),
        .c_out4     (c_out4),
        .c_out5     (c_out5),
        .c_out6     (c_out6),
        .c_out7     (c_out7)
    );
 
    // ---- Sinh xung clock ----
    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;
 
    // ---- Task so sanh 1 phan tu C voi golden ----
    task automatic check_val(input integer row, input integer col, input signed [31:0] val);
        integer gidx;
        begin
            gidx = row * N + col;
            if (val === mem_c_golden[gidx]) begin
                pass_count = pass_count + 1;
            end
            else begin
                $display("  SAI  : C[%0d][%0d] = %0d  (mong doi %0d)", row, col, val, mem_c_golden[gidx]);
            end
        end
    endtask
 
    // ---- Chuong trinh chinh ----
    initial begin
        // 1. Reset he thong
        rst_n     = 1'b0;
        start     = 1'b0;
        wr_a_en   = 1'b0;
        wr_b_en   = 1'b0;
        wr_addr_a = 7'd0;
        wr_addr_b = 7'd0;
        wr_data_a = 8'sd0;
        wr_data_b = 8'sd0;
        rd_row    = 3'd0;
        pass_count  = 0;
        total_count = M * N;
 
        repeat (5) @(posedge clk);
        rst_n = 1'b1;
        @(posedge clk);
 
        // 2. Doc du lieu test tu file .mem (do file python xuat ra)
        $display("=== DOC FILE DU LIEU TEST (.mem) ===");
        $readmemh("matrix_a.mem", mem_a);
        $readmemh("matrix_b.mem", mem_b);
        $readmemh("matrix_c_golden.mem", mem_c_golden);
        $display("Da doc xong matrix_a.mem (%0d phan tu), matrix_b.mem (%0d phan tu), matrix_c_golden.mem (%0d phan tu)", M*K, K*N, M*N);
 
        // 3. Nap du lieu A va B vao RAM cua DUT qua CONG GHI NGOAI
        //    (mo phong dung viec AXI wrapper se lam sau nay: doi voi cac gia
        //    tri A va B day tuan tu qua cong ghi, khong con readmemh co dinh)
        $display("=== BAT DAU NAP MA TRAN A VA B QUA CONG WR_A_EN / WR_B_EN ===");
        for (idx = 0; idx < (M*K); idx = idx + 1) begin
            @(posedge clk);
            wr_a_en   = 1'b1;
            wr_addr_a = idx[6:0];
            wr_data_a = mem_a[idx];
 
            if (idx < (K*N)) begin
                wr_b_en   = 1'b1;
                wr_addr_b = idx[6:0];
                wr_data_b = mem_b[idx];
            end
            else begin
                wr_b_en = 1'b0;
            end
        end
        @(posedge clk);
        wr_a_en = 1'b0;
        wr_b_en = 1'b0;
        $display("Da nap xong: %0d phan tu A, %0d phan tu B", M*K, K*N);
 
        // 4. Bat dau tinh toan GEMM
        @(posedge clk);
        start = 1'b1;
        $display("=== BAT DAU TINH TOAN GEMM (start = 1) ===");
 
        wait (done == 1'b1);
        @(posedge clk);
        $display("=== TINH TOAN HOAN TAT (done = 1), DANG DOC VA SO SANH KET QUA ===");
 
        // 5. Doc 8 hang ket qua C va so sanh voi golden
        for (i = 0; i < M; i = i + 1) begin
            rd_row = i[2:0];
            #1; // cho tin hieu doc combinational on dinh
            check_val(i, 0, c_out0);
            check_val(i, 1, c_out1);
            check_val(i, 2, c_out2);
            check_val(i, 3, c_out3);
            check_val(i, 4, c_out4);
            check_val(i, 5, c_out5);
            check_val(i, 6, c_out6);
            check_val(i, 7, c_out7);
        end
 
        start = 1'b0;
 
        // 6. In ket qua tong ket
        $display("");
        $display("========================================");
        if (pass_count == total_count)
            $display("KET QUA: %0d/%0d PASS - TAT CA DUNG", pass_count, total_count);
        else
            $display("KET QUA: %0d/%0d PASS - CO %0d PHAN TU SAI", pass_count, total_count, total_count - pass_count);
        $display("========================================");
 
        repeat (5) @(posedge clk);
        $finish;
    end
 
    // ---- Bo an toan: timeout neu done khong len sau qua lau ----
    initial begin
        #200000;
        if (!done) begin
            $display("LOI: TIMEOUT - done khong len muc 1 sau qua lau, kiem tra lai PIPELINE_DELAY hoac FSM");
            $finish;
        end
    end
 
endmodule
