`timescale 1ns / 1ps

module tb_gemm_axi_wrapper1;

    // ----------------------------------------------------
    // Khai báo Tín hiệu Testbench
    // ----------------------------------------------------
    reg         clk;
    reg         rst_n;

    // S_AXIS (Slave Stream - Input int8)
    reg  [7:0]  s_axis_tdata;
    reg         s_axis_tvalid;
    wire        s_axis_tready;
    reg         s_axis_tlast;

    // M_AXIS (Master Stream - Output int32)
    wire [31:0] m_axis_tdata;
    wire        m_axis_tvalid;
    reg         m_axis_tready;
    wire        m_axis_tlast;

    // Các mảng lưu bộ nhớ
    reg signed [7:0]  mem_input_a  [0:127]; // 128 Bytes Input A (8x16)
    reg signed [7:0]  mem_weight_b [0:127]; // 128 Bytes Weight B (16x8)
    reg signed [31:0] mem_golden_c [0:63];  // 64 Elems Golden C (8x8)
    reg signed [31:0] hw_result_c  [0:63];  // Mảng lưu kết quả Hardware để in dạng Grid

    // Biến đếm kiểm thử
    integer i, row, col;
    integer error_count;

    // ----------------------------------------------------
    // Instance IP Core Wrapper (DUT)
    // ----------------------------------------------------
    gemm_axi_stream_wrapper u_dut (
        .clk           (clk),
        .rst_n         (rst_n),
        .s_axis_tdata  (s_axis_tdata),
        .s_axis_tvalid (s_axis_tvalid),
        .s_axis_tready (s_axis_tready),
        .s_axis_tlast  (s_axis_tlast),
        .m_axis_tdata  (m_axis_tdata),
        .m_axis_tvalid (m_axis_tvalid),
        .m_axis_tready (m_axis_tready),
        .m_axis_tlast  (m_axis_tlast)
    );

    // Clock 100 MHz (Chu kỳ 10ns)
    always #5 clk = ~clk;

    // ----------------------------------------------------
    // WATCHDOG TIMEOUT (Chống treo Simulation)
    // ----------------------------------------------------
    initial begin
        #50000; // Giới hạn 50us (5000 cycles)
        $display("\n=======================================================");
        $error("[FATAL TIMEOUT] Simulation bi treo! Hardware khong phat m_axis_tvalid.");
        $display("=======================================================\n");
        $finish;
    end

    // ----------------------------------------------------
    // TASK: TRUYỀN 1 BYTE DỮ LIỆU QUA S_AXIS
    // ----------------------------------------------------
    task send_axis_byte(input [7:0] data, input last);
        begin
            @(posedge clk);
            s_axis_tvalid <= 1'b1;
            s_axis_tdata  <= data;
            s_axis_tlast  <= last;
            @(posedge clk);
            while (!s_axis_tready) @(posedge clk); // Chờ Handshake thành công
            s_axis_tvalid <= 1'b0;
            s_axis_tlast  <= 1'b0;
        end
    endtask

    // ----------------------------------------------------
    // Luồng Mô Phỏng Kiểm Thử Chính
    // ----------------------------------------------------
    initial begin
        // Khởi tạo trạng thái ban đầu
        clk           = 0;
        rst_n         = 0;
        s_axis_tdata  = 0;
        s_axis_tvalid = 0;
        s_axis_tlast  = 0;
        m_axis_tready = 1; // Luôn sẵn sàng nhận đầu ra
        error_count   = 0;

        // 1. Nạp dữ liệu từ file .mem
        $display("-------------------------------------------------------");
        $display("[INFO] DANG NAP DU LIEU TU CAC FILE .MEM...");
        $readmemh("input_a.mem",  mem_input_a);
        $readmemh("weight_b.mem", mem_weight_b);
        $readmemh("golden_c.mem", mem_golden_c);
        $display("[INFO] NAP DU LIEU THANH CONG!");
        $display("-------------------------------------------------------");

        // Release Reset
        #20;
        rst_n = 1;
        #20;

        // 2. Bơm 128 Bytes từ Input A
        $display("[INFO] DANG TRUYEN LUONG INPUT A (128 BYTES)...");
        for (i = 0; i < 128; i = i + 1) begin
            send_axis_byte(mem_input_a[i], 1'b0);
        end

        // 3. Bơm nối tiếp 128 Bytes từ Weight B (Set TLAST ở byte cuối)
        $display("[INFO] DANG TRUYEN LUONG WEIGHT B (128 BYTES)...");
        for (i = 0; i < 128; i = i + 1) begin
            send_axis_byte(mem_weight_b[i], (i == 127) ? 1'b1 : 1'b0);
        end

        $display("[INFO] DA TRUYEN XONG 256 BYTES. DANG CHO CORE TINH TOAN...");
        $display("-------------------------------------------------------");

        // 4. Nhận dữ liệu M_AXIS & So sánh
        $display("=== KIEM TRA DETAILED KET QUA DAU RA M_AXIS (MA TRAN C 8x8) ===");
        
        for (i = 0; i < 64; i = i + 1) begin
            row = i / 8;
            col = i % 8;

            // Chờ Handshake M_AXIS
            @(posedge clk);
            while (!(m_axis_tvalid && m_axis_tready)) @(posedge clk);

            // Lưu kết quả phần cứng
            hw_result_c[i] = $signed(m_axis_tdata);

            // Kiểm tra tín hiệu m_axis_tlast chuẩn giao thức
            if (i == 63 && !m_axis_tlast) begin
                $error("[AXI ERROR] Thieu m_axis_tlast tai phan tu cuoi cung (Index 63)!");
                error_count = error_count + 1;
            end else if (i < 63 && m_axis_tlast) begin
                $error("[AXI ERROR] m_axis_tlast bi bat som tai Index %0d!", i);
                error_count = error_count + 1;
            end

            // So sánh giá trị tính toán
            if ($signed(m_axis_tdata) !== $signed(mem_golden_c[i])) begin
                $error("[SAI/FAIL] [H%0d, C%0d] (Idx %02d) | HW: %10d (0x%08h) | Golden: %10d (0x%08h) | Diff: %d", 
                       row, col, i, 
                       $signed(m_axis_tdata), m_axis_tdata, 
                       $signed(mem_golden_c[i]), mem_golden_c[i],
                       $signed(m_axis_tdata) - $signed(mem_golden_c[i]));
                error_count = error_count + 1;
            end else begin
                $display("[DUNG/PASS] [H%0d, C%0d] (Idx %02d) | Val: %10d (0x%08h)", 
                         row, col, i, $signed(m_axis_tdata), m_axis_tdata);
            end
        end

        // 5. In trực quan ma trận C dạng Grid 8x8
        $display("\n=================== MA TRAN KET QUA HARDWARE (8x8) ===================");
        for (row = 0; row < 8; row = row + 1) begin
            $write("Hang %0d: ", row);
            for (col = 0; col < 8; col = col + 1) begin
                $write("%8d ", hw_result_c[row*8 + col]);
            end
            $write("\n");
        end

        // 6. Tổng kết
        $display("\n-------------------------------------------------------");
        $display("=== KET QUA KIEM THU CUOI CUNG ===");
        if (error_count == 0) begin
            $display(">>>>> PASS 100%! KHONG CO LOI NAO. IP CORE SAN SANG DONG GOI! <<<<<");
        end else begin
            $display(">>>>> FAIL! PHAT HIEN %0d LOI TRONG QUA TRINH SIMULATION! <<<<<", error_count);
        end
        $display("-------------------------------------------------------\n");

        #100;
        $finish;
    end

endmodule