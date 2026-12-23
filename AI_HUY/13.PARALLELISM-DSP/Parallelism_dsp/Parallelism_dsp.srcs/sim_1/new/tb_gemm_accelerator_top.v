`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module tb_gemm_accelerator_top;
    reg        clk, rst_n, start;
    wire       busy, done;
    reg  [2:0] rd_row;

    // Tín hiệu nạp động dữ liệu
    reg        we_a, we_b;
    reg  [6:0] waddr_a, waddr_b;
    reg  signed [7:0] wdata_a, wdata_b;

    wire signed [31:0] c_out0, c_out1, c_out2, c_out3, c_out4, c_out5, c_out6, c_out7;

    // Bộ nhớ đệm đọc file test
    reg signed [7:0]  a_mem [0:127];
    reg signed [7:0]  b_mem [0:127];
    reg signed [31:0] c_golden_mem [0:63];
    reg signed [31:0] c_golden [0:7][0:7];
    reg signed [31:0] c_hw     [0:7][0:7];

    integer error_count, r, c, i;

    gemm_accelerator_top u_top (
        .clk(clk), .rst_n(rst_n),
        .we_a(we_a), .waddr_a(waddr_a), .wdata_a(wdata_a),
        .we_b(we_b), .waddr_b(waddr_b), .wdata_b(wdata_b),
        .start(start), .busy(busy), .done(done),
        .rd_row(rd_row),
        .c_out0(c_out0), .c_out1(c_out1), .c_out2(c_out2), .c_out3(c_out3),
        .c_out4(c_out4), .c_out5(c_out5), .c_out6(c_out6), .c_out7(c_out7)
    );

    always #5 clk = ~clk;

    initial begin
        // 1. ĐỌC FILE DỮ LIỆU ĐẦU VÀO VÀ GOLDEN
        $readmemh("matrix_a.mem", a_mem);
        $readmemh("matrix_b.mem", b_mem);
        $readmemh("matrix_c_golden.mem", c_golden_mem);

        for (r = 0; r < 8; r = r + 1)
            for (c = 0; c < 8; c = c + 1)
                c_golden[r][c] = c_golden_mem[(r * 8) + c];

        // Init tín hiệu
        clk = 0; rst_n = 0; start = 0; rd_row = 0; error_count = 0;
        we_a = 0; waddr_a = 0; wdata_a = 0;
        we_b = 0; waddr_b = 0; wdata_b = 0;

        #20; rst_n = 1; #20;

        $display("\n==========================================================");
        $display("[SIMULATION] DYNAMICALLY LOADING DATA INTO BRAM...");
        $display("==========================================================");

        // 2. NẠP ĐỘNG MATRIX A VÀO HARDWARE (128 Bytes)
        for (i = 0; i < 128; i = i + 1) begin
            @(posedge clk);
            we_a    <= 1'b1;
            waddr_a <= i[6:0];
            wdata_a <= a_mem[i];
        end
        @(posedge clk); we_a <= 1'b0;

        // 3. NẠP ĐỘNG MATRIX B VÀO HARDWARE (128 Bytes)
        for (i = 0; i < 128; i = i + 1) begin
            @(posedge clk);
            we_b    <= 1'b1;
            waddr_b <= i[6:0];
            wdata_b <= b_mem[i];
        end
        @(posedge clk); we_b <= 1'b0;

        $display("--> DUX LIEU DA DUOC NAP XONG! BAT DAU CHAY ACCELERATOR...");

        // 4. KÍCH HOẠT GEMM
        #20;
        start = 1; #10; start = 0;

        wait(done == 1'b1);
        #10;

        // 5. ĐỌC VÀ KẾT QUẢ KHI TÍNH XONG
        for (r = 0; r < 8; r = r + 1) begin
            rd_row = r[2:0]; #10;
            c_hw[r][0] = c_out0; c_hw[r][1] = c_out1; c_hw[r][2] = c_out2; c_hw[r][3] = c_out3;
            c_hw[r][4] = c_out4; c_hw[r][5] = c_out5; c_hw[r][6] = c_out6; c_hw[r][7] = c_out7;
        end

        // Kiểm tra lỗi
        for (r = 0; r < 8; r = r + 1) begin
            for (c = 0; c < 8; c = c + 1) begin
                if (c_hw[r][c] !== c_golden[r][c]) begin
                    error_count = error_count + 1;
                    $display("[LOI] C[%0d][%0d] | Golden: %d <--> HW: %d", r, c, c_golden[r][c], c_hw[r][c]);
                end
            end
        end

        if (error_count == 0) begin
            $display("**********************************************************");
            $display("***    DYNAMIC LOAD TEST PASS: KHOP GOLDEN 100%%!       ***");
            $display("**********************************************************\n");
        end else begin
            $display("**********************************************************");
            $display("***             TEST FAIL: CO %2d LOI                  ***", error_count);
            $display("**********************************************************\n");
        end

        $finish;
    end
endmodule