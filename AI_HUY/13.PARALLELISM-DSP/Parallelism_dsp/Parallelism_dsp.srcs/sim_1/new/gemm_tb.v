`timescale 1ns / 1ps

module gemm_tb;

    // 1. KHOI TAO TIN HIEU
    reg        clk;
    reg        rst_n;
    reg        start;
    wire       busy;
    wire       done;

    // Giao dien ghi nạp ma tran
    reg        we_a;
    reg  [6:0] addr_a_wr;
    reg  signed [7:0] din_a;

    reg        we_b;
    reg  [6:0] addr_b_wr;
    reg  signed [7:0] din_b;

    // Giao dien doc ket qua
    reg  [2:0] rd_row;
    wire signed [31:0] c_out0, c_out1, c_out2, c_out3;
    wire signed [31:0] c_out4, c_out5, c_out6, c_out7;

    // Bộ nhớ mô phỏng đệm dữ liệu từ file .mem
    reg signed [7:0]  tb_ram_a [0:127];
    reg signed [7:0]  tb_ram_b [0:127];
    reg signed [31:0] tb_ram_c_golden [0:63];

    integer i, r, c;
    integer pass_count;

    // 2. KHOI TAO GEMM TOP
    gemm_accelerator_top u_top (
        .clk       (clk),
        .rst_n     (rst_n),
        .start     (start),
        .busy      (busy),
        .done      (done),
        .we_a      (we_a),
        .addr_a_wr (addr_a_wr),
        .din_a     (din_a),
        .we_b      (we_b),
        .addr_b_wr (addr_b_wr),
        .din_b     (din_b),
        .rd_row    (rd_row),
        .c_out0    (c_out0), .c_out1 (c_out1), .c_out2 (c_out2), .c_out3 (c_out3),
        .c_out4    (c_out4), .c_out5 (c_out5), .c_out6 (c_out6), .c_out7 (c_out7)
    );

    // 3. TAO XUNG CLOCK (100MHz -> Chu ky 10ns)
    always #5 clk = ~clk;

    // Mảng tạm chứa dữ liệu 1 hàng kết quả để kiểm tra
    reg signed [31:0] hw_row [0:7];
    reg signed [31:0] gold_row [0:7];

    // 4. CHINTH TRINH KIEM THU (TEST SEQUENCE)
    initial begin
        // Khoi tao gia tri ban dau
        clk        = 0;
        rst_n      = 0;
        start      = 0;
        we_a       = 0;
        we_b       = 0;
        addr_a_wr  = 0;
        addr_b_wr  = 0;
        din_a      = 0;
        din_b      = 0;
        rd_row     = 0;
        pass_count = 0;

        // Doc du lieu tu file .mem vao TB
        $readmemh("matrix_a.mem", tb_ram_a);
        $readmemh("matrix_b.mem", tb_ram_b);
        $readmemh("matrix_c_golden.mem", tb_ram_c_golden);

        #20;
        rst_n = 1;
        #10;

        $display("------------------------------------------------------------------");
        $display("--- BUOC 1: NAP DU LIEU TANG MA TRAN A VA B VAO MEMORY INTERFACE ---");
        $display("------------------------------------------------------------------");
        we_a = 1;
        we_b = 1;
        for (i = 0; i < 128; i = i + 1) begin
            addr_a_wr = i[6:0];
            din_a     = tb_ram_a[i];
            addr_b_wr = i[6:0];
            din_b     = tb_ram_b[i];
            @(posedge clk);
        end
        we_a = 0;
        we_b = 0;
        @(posedge clk);

        $display("------------------------------------------------------------------");
        $display("--- BUOC 2: PHAT TIN HIEU START VA CHO CHIP TINH TOAN xong (DONE) ---");
        $display("------------------------------------------------------------------");
        start = 1;
        @(posedge clk);
        start = 0;

        // Cho đến khi chip bao DONE
        wait(done == 1'b1);
        @(posedge clk);

        $display("------------------------------------------------------------------");
        $display("--- BUOC 3: SOC SANH KET QUA PHAN CUNG (HW) VS GOLDEN (MODEL) ---");
        $display("------------------------------------------------------------------");

        for (r = 0; r < 8; r = r + 1) begin
            rd_row = r[2:0];
            #1; // Cho Mux logic on dinh

            hw_row[0] = c_out0; hw_row[1] = c_out1; hw_row[2] = c_out2; hw_row[3] = c_out3;
            hw_row[4] = c_out4; hw_row[5] = c_out5; hw_row[6] = c_out6; hw_row[7] = c_out7;

            for (c = 0; c < 8; c = c + 1) begin
                gold_row[c] = tb_ram_c_golden[r * 8 + c];
                if (hw_row[c] === gold_row[c]) begin
                    pass_count = pass_count + 1;
                end else begin
                    $display("[LOI] Hang %0d, Cot %0d: HW = %d, Golden = %d", r, c, hw_row[c], gold_row[c]);
                end
            end

            $display("Hang %0d HW    : %6d %6d %6d %6d %6d %6d %6d %6d", r,
                     hw_row[0], hw_row[1], hw_row[2], hw_row[3],
                     hw_row[4], hw_row[5], hw_row[6], hw_row[7]);
            $display("Hang %0d Golden: %6d %6d %6d %6d %6d %6d %6d %6d", r,
                     gold_row[0], gold_row[1], gold_row[2], gold_row[3],
                     gold_row[4], gold_row[5], gold_row[6], gold_row[7]);
            $display("------------------------------------------------------------------");
        end

        // KIEM TRA KET QUA CUOI CUNG
        if (pass_count == 64) begin
            $display("=== KET QUA: PASS 64/64 PHAN TU TRUNG KHOP HOAN TOAN! ===");
        end else begin
            $display("=== KET QUA: THAT BAI! CHI PASS %0d/64 PHAN TU ===", pass_count);
        end
        $display("------------------------------------------------------------------");

        $finish;
    end

endmodule