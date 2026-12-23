`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module tb_gemm_accelerator_top;
    reg         clk;
    reg         rst_n;
    reg         start;
    wire        busy;
    wire        done;
    reg  [1:0]  rd_row;
    wire signed [31:0] c_out0, c_out1, c_out2, c_out3;
    // Mảng nạp BRAM đệm và mảng ma trận 2D
    reg signed [31:0] c_golden_mem [0:15];
    reg signed [31:0] c_golden     [0:3][0:3];
    reg signed [31:0] c_hw         [0:3][0:3];
    integer error_count;
    integer r, c;
    gemm_accelerator_top u_top (
        .clk     (clk),
        .rst_n   (rst_n),
        .start   (start),
        .busy    (busy),
        .done    (done),
        .rd_row  (rd_row),
        .c_out0  (c_out0),
        .c_out1  (c_out1),
        .c_out2  (c_out2),
        .c_out3  (c_out3)
    );
    always #5 clk = ~clk;
    // 3. ĐỌC DỮ LIỆU MA TRẬN GOLDEN C TỪ FILE HEX
    initial begin
        // Đọc dữ liệu từ file Hex vào mảng đệm
        $readmemh("matrix_c_golden.hex", c_golden_mem);
        for (r = 0; r < 4; r = r + 1) begin
            for (c = 0; c < 4; c = c + 1) begin
                c_golden[r][c] = c_golden_mem[(r * 4) + c];
            end
        end
    end
    initial begin
        // Init tín hiệu
        clk         = 0;
        rst_n       = 0;
        start       = 0;
        rd_row      = 0;
        error_count = 0;
        #20;
        rst_n = 1;
        #20;
        $display("\n==========================================================");
        $display("[SIMULATION] STARTING GEMM ACCELERATOR TESTBENCH...");
        $display("==========================================================\n");
        start = 1;
        #10;
        start = 0;
        // Chờ Hardware tính xong (Tín hiệu DONE = 1)
        wait(done == 1'b1);
        #10;
        // Đọc toàn bộ ma trận C từ Hardware vào mảng c_hw
        for (r = 0; r < 4; r = r + 1) begin
            rd_row = r[1:0];
            #10; 
            c_hw[r][0] = c_out0;
            c_hw[r][1] = c_out1;
            c_hw[r][2] = c_out2;
            c_hw[r][3] = c_out3;
        end
        $display("==========================================================");
        $display("         1. MA TRAN GOLDEN C (READ FROM FILE HEX)         ");
        $display("==========================================================");
        $display("--- Dang Hex 32-bit ---");
        for (r = 0; r < 4; r = r + 1) begin
            $display("Row %0d:  %h  %h  %h  %h", r, c_golden[r][0], c_golden[r][1], c_golden[r][2], c_golden[r][3]);
        end
        $display("\n--- Dang Signed Decimal (So Nguyen) ---");
        for (r = 0; r < 4; r = r + 1) begin
            $display("Row %0d:  %6d  %6d  %6d  %6d", r, c_golden[r][0], c_golden[r][1], c_golden[r][2], c_golden[r][3]);
        end
        $display("\n========================================================");
        $display("                2. MA TRAN HARDWARE C (4x4)               ");
        $display("==========================================================");
        $display("--- Dang Hex 32-bit ---");
        for (r = 0; r < 4; r = r + 1) begin
            $display("Row %0d:  %h  %h  %h  %h", r, c_hw[r][0], c_hw[r][1], c_hw[r][2], c_hw[r][3]);
        end
        $display("\n--- Dang Signed Decimal (So Nguyen) ---");
        for (r = 0; r < 4; r = r + 1) begin
            $display("Row %0d:  %6d  %6d  %6d  %6d", r, c_hw[r][0], c_hw[r][1], c_hw[r][2], c_hw[r][3]);
        end
        $display("\n=======================================================");
        $display("               3. LOG CHECK ERROR (DEBUG)                ");
        $display("=========================================================");
        for (r = 0; r < 4; r = r + 1) begin
            for (c = 0; c < 4; c = c + 1) begin
                if (c_hw[r][c] !== c_golden[r][c]) begin
                    error_count = error_count + 1;
                    $display("[LOI PHAN CUNG] Sai o C[%0d][%0d] | Golden: %h (%0d)  <-->  Hardware: %h (%0d)",
                             r, c, c_golden[r][c], c_golden[r][c], c_hw[r][c], c_hw[r][c]);
                end
            end
        end
        if (error_count == 0) begin
            $display("--> Khong co loi nao duoc phat hien!");
        end
        $display("\n==========================================================");
        if (error_count == 0) begin
            $display("**********************************************************");
            $display("***             RESULT: PASS HEHE (100%%)                ***");
            $display("***    Toan bo 16/16 phan tu ma tran C khop 100%%!       ***");
            $display("**********************************************************\n");
        end else begin
            $display("**********************************************************");
            $display("***                 RESULT: FAIL                       ***");
            $display("***   Tong so vi tri sai (Error Count): %2d / 16         ***", error_count);
            $display("**********************************************************\n");
        end
        $finish;
    end
endmodule