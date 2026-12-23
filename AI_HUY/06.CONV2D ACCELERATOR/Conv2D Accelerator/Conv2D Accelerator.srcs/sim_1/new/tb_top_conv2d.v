`timescale 1ns / 1ps
///////////////////////////
module tb_top_conv2d;
    reg         clk;
    reg         rst_n;
    reg         start;
    wire        done;

    reg         tb_img_we;
    reg  [7:0]  tb_img_waddr;
    reg  [7:0]  tb_img_din;

    reg         tb_w_we;
    reg  [6:0]  tb_w_waddr;
    reg  [7:0]  tb_w_din;

    reg  [10:0] tb_out_raddr;
    wire [31:0] tb_out_dout;
    // Bộ nhớ đệm mô phỏng
    reg [7:0]         img_mem    [0:255];
    reg [7:0]         w_mem      [0:71];
    reg signed [15:0] golden_mem [0:1567]; 
    reg signed [31:0] rtl_out    [0:1567];
    integer i, f, r, c, idx;
    integer error_cnt;
    reg signed [31:0] golden_32bit;
    top_conv2d u_dut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .done(done),
        .tb_img_we(tb_img_we),
        .tb_img_waddr(tb_img_waddr),
        .tb_img_din(tb_img_din),
        .tb_w_we(tb_w_we),
        .tb_w_waddr(tb_w_waddr),
        .tb_w_din(tb_w_din),
        .tb_out_raddr(tb_out_raddr),
        .tb_out_dout(tb_out_dout)
    );
    always #5 clk = ~clk;
    initial begin
        clk          = 0;
        rst_n        = 0;
        start        = 0;
        tb_img_we    = 0;
        tb_img_waddr = 0;
        tb_img_din   = 0;
        tb_w_we      = 0;
        tb_w_waddr   = 0;
        tb_w_din     = 0;
        tb_out_raddr = 0;
        error_cnt    = 0;
        $readmemh("input_image.mem",   img_mem);
        $readmemh("weights.mem",       w_mem);
        $readmemh("golden_output.mem", golden_mem);
        #20;
        rst_n = 1;
        #20;
        // 1. Nạp Input Image vào BRAM
        $display("=== Dang nap input_image.mem vao BRAM ===");
        for (i = 0; i < 256; i = i + 1) begin
            @(posedge clk);
            tb_img_we    <= 1'b1;
            tb_img_waddr <= i[7:0];
            tb_img_din   <= img_mem[i];
        end
        @(posedge clk);
        tb_img_we <= 1'b0;
        // 2. Nạp Weight vào BRAM
        $display("=== Dang nap weights.mem vao BRAM ===");
        for (i = 0; i < 72; i = i + 1) begin
            @(posedge clk);
            tb_w_we    <= 1'b1;
            tb_w_waddr <= i[6:0];
            tb_w_din   <= w_mem[i];
        end
        @(posedge clk);
        tb_w_we <= 1'b0;

        #20;
        // 3. Kích hoạt tính toán Conv2D
        $display("=== Bat dau tinh toan Conv2D & GEMM ===");
        @(posedge clk);
        start <= 1'b1;
        @(posedge clk);
        start <= 1'b0;
        wait (done == 1'b1);
        $display("=== Tinh toan hoan tat! Dang doc BRAM Output... ===");
        // 4. ĐỌC PIPELINE BRAM OUTPUT 
        tb_out_raddr = 0;
        @(posedge clk); // Chờ BRAM latch địa chỉ 0
        for (i = 0; i < 1568; i = i + 1) begin
            @(posedge clk);
            rtl_out[i]   = tb_out_dout; // Lấy dữ liệu địa chỉ i
            tb_out_raddr = i + 1;       // Phát địa chỉ i+1 cho nhịp tiếp theo
        end
        #20;
        // 5. IN MA TRẬN VÀ SO SÁNH
        $display("\n=======================================================");
        $display("            SO SANH CHI TIET CAC MATRIX OUTPUT           ");
        $display("=======================================================");
        for (f = 0; f < 8; f = f + 1) begin
            $display("\n--- FILTER [%0d] ---", f);
            $display("[GOLDEN MATRIX 14x14]:");
            for (r = 0; r < 14; r = r + 1) begin
                $write("  Row %2d: ", r);
                for (c = 0; c < 14; c = c + 1) begin
                    idx = f * 196 + r * 14 + c;
                    golden_32bit = {{16{golden_mem[idx][15]}}, golden_mem[idx]};
                    $write("%6d ", golden_32bit);
                end
                $display("");
            end
            $display("[RTL OUTPUT MATRIX 14x14]:");
            for (r = 0; r < 14; r = r + 1) begin
                $write("  Row %2d: ", r);
                for (c = 0; c < 14; c = c + 1) begin
                    idx = f * 196 + r * 14 + c;
                    $write("%6d ", rtl_out[idx]);
                end
                $display("");
            end
        end
        // 6. KIỂM TRA LỖI
        $display("\n=======================================================");
        $display("                KET QUA KIEM TRA (CHECK)               ");
        $display("=======================================================");

        for (f = 0; f < 8; f = f + 1) begin
            for (r = 0; r < 14; r = r + 1) begin
                for (c = 0; c < 14; c = c + 1) begin
                    idx = f * 196 + r * 14 + c;
                    golden_32bit = {{16{golden_mem[idx][15]}}, golden_mem[idx]};

                    if (rtl_out[idx] !== golden_32bit) begin
                        error_cnt = error_cnt + 1;
                        $display("[LOI %0d] Index: %4d | Filter: %0d | Row: %2d | Col: %2d ==> Golden: %6d | RTL: %6d", 
                                 error_cnt, idx, f, r, c, golden_32bit, rtl_out[idx]);
                    end
                end
            end
        end
        $display("-------------------------------------------------------");
        if (error_cnt == 0) begin
            $display("   [PASS 100%%] KET QUA HOAN HAO! TAT CA 1568 PHAN TU TRUNG KHOP!");
        end else begin
            $display("   [FAIL] Phat hien tong cong %0d / 1568 vi tri bi sai!", error_cnt);
        end
        $display("-------------------------------------------------------\n");
        $finish;
    end
endmodule