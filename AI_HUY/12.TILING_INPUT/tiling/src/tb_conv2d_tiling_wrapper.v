`timescale 1ns / 1ps

module tb_conv2d_tiling_wrapper;

    // 1. Khai báo tín hiệu
    reg clk;
    reg rst_n;

    // AXI4-Lite Slave Signals (Truyền Kernel)
    reg  [5:0]  s_axi_awaddr;
    reg         s_axi_awvalid;
    wire        s_axi_awready;
    reg  [31:0] s_axi_wdata;
    reg  [3:0]  s_axi_wstrb;
    reg         s_axi_wvalid;
    wire        s_axi_wready;
    wire [1:0]  s_axi_bresp;
    wire        s_axi_bvalid;
    reg         s_axi_bready;

    reg  [5:0]  s_axi_araddr;
    reg         s_axi_arvalid;
    wire        s_axi_arready;
    wire [31:0] s_axi_rdata;
    wire [1:0]  s_axi_rresp;
    wire        s_axi_rvalid;
    reg         s_axi_rready;

    // AXI4-Stream Slave (Input Pixel)
    reg  [7:0]  s_axis_tdata;
    reg         s_axis_tvalid;
    wire        s_axis_tready;

    // AXI4-Stream Master (Output Data)
    wire [31:0] m_axis_tdata;
    wire        m_axis_tvalid;
    reg         m_axis_tready;
    wire        m_axis_tlast;

    // Mảng lưu trữ dữ liệu kiểm thử (.mem)
    reg [7:0]  in_mem     [0:3071];
    reg [7:0]  kernel_mem [0:8];
    reg [31:0] golden_mem [0:899];

    // Biến đếm và kiểm tra
    integer match_cnt = 0;
    integer error_cnt = 0;
    integer out_cnt   = 0;
    integer in_idx    = 0;
    integer k_idx     = 0;

    // 2. Gọi khối DUT (Device Under Test) với giao tiếp AXI4-Lite mới
    conv2d_tiling_wrapper u_dut (
        .clk           (clk),
        .rst_n         (rst_n),

        // AXI4-Lite Interface
        .s_axi_awaddr  (s_axi_awaddr),
        .s_axi_awvalid (s_axi_awvalid),
        .s_axi_awready (s_axi_awready),
        .s_axi_wdata   (s_axi_wdata),
        .s_axi_wstrb   (s_axi_wstrb),
        .s_axi_wvalid  (s_axi_wvalid),
        .s_axi_wready  (s_axi_wready),
        .s_axi_bresp   (s_axi_bresp),
        .s_axi_bvalid  (s_axi_bvalid),
        .s_axi_bready  (s_axi_bready),
        .s_axi_araddr  (s_axi_araddr),
        .s_axi_arvalid (s_axi_arvalid),
        .s_axi_arready (s_axi_arready),
        .s_axi_rdata   (s_axi_rdata),
        .s_axi_rresp   (s_axi_rresp),
        .s_axi_rvalid  (s_axi_rvalid),
        .s_axi_rready  (s_axi_rready),

        // AXI4-Stream Slave Interface
        .s_axis_tdata  (s_axis_tdata),
        .s_axis_tvalid (s_axis_tvalid),
        .s_axis_tready (s_axis_tready),

        // AXI4-Stream Master Interface
        .m_axis_tdata  (m_axis_tdata),
        .m_axis_tvalid (m_axis_tvalid),
        .m_axis_tready (m_axis_tready),
        .m_axis_tlast  (m_axis_tlast)
    );

    // Tạo xung Clock 100MHz (Chu kỳ 10ns)
    always #5 clk = ~clk;

    // Task ghi dữ liệu vào thanh ghi Kernel qua giao thức AXI4-Lite
    task axi_write(input [5:0] addr, input [31:0] data);
        begin
            @(posedge clk);
            s_axi_awaddr  <= addr;
            s_axi_awvalid <= 1'b1;
            s_axi_wdata   <= data;
            s_axi_wstrb   <= 4'b1111;
            s_axi_wvalid  <= 1'b1;
            s_axi_bready  <= 1'b1;

            @(posedge clk);
            while (!(s_axi_awready && s_axi_wready)) begin
                @(posedge clk);
            end
            s_axi_awvalid <= 1'b0;
            s_axi_wvalid  <= 1'b0;

            while (!s_axi_bvalid) begin
                @(posedge clk);
            end
            s_axi_bready  <= 1'b0;
        end
    endtask

    // Nạp file bộ nhớ
    initial begin
        $readmemh("input_data.mem", in_mem);
        $readmemh("kernel_data.mem", kernel_mem);
        $readmemh("golden_output.mem", golden_mem);
    end

    // 3. Tiến trình phát dữ liệu Input (Driver)
    initial begin
        clk           = 0;
        rst_n         = 0;
        s_axis_tvalid = 0;
        s_axis_tdata  = 0;
        m_axis_tready = 1; // DMA phía nhận luôn sẵn sàng

        s_axi_awaddr  = 0;
        s_axi_awvalid = 0;
        s_axi_wdata   = 0;
        s_axi_wstrb   = 0;
        s_axi_wvalid  = 0;
        s_axi_bready  = 0;
        s_axi_araddr  = 0;
        s_axi_arvalid = 0;
        s_axi_rready  = 0;

        $display("=================================================");
        $display("[THONG BAO] BAT DAU MO PHONG CONV2D TILING TOP (AXI-LITE)");
        $display("=================================================");

        #20;
        rst_n = 1;
        #10;

        // Ghi 9 trọng số Kernel vào thanh ghi phần cứng thông qua AXI4-Lite
        $display("[AXI-LITE] Dang ghi 9 trong so Kernel vao thanh ghi qua AXI-Lite...");
        for (k_idx = 0; k_idx < 9; k_idx = k_idx + 1) begin
            axi_write(k_idx * 4, {{24{kernel_mem[k_idx][7]}}, kernel_mem[k_idx]});
        end

        $display("[KHOI TAO] Da nap thanh cong 9 trong so Kernel:");
        $display("          [%4d %4d %4d]", $signed(kernel_mem[0]), $signed(kernel_mem[1]), $signed(kernel_mem[2]));
        $display("          [%4d %4d %4d]", $signed(kernel_mem[3]), $signed(kernel_mem[4]), $signed(kernel_mem[5]));
        $display("          [%4d %4d %4d]", $signed(kernel_mem[6]), $signed(kernel_mem[7]), $signed(kernel_mem[8]));
        $display("-------------------------------------------------");

        @(posedge clk);

        // Đẩy 3 Tile (3072 bytes) qua AXI-Stream
        $display("[LUONG IN] Bat dau gui 3072 bytes input (3 Tiles x 1024 bytes)...");

        for (in_idx = 0; in_idx < 3072; in_idx = in_idx + 1) begin
            s_axis_tvalid <= 1'b1;
            s_axis_tdata  <= in_mem[in_idx];

            if (in_idx == 0)    $display("[LUONG IN] Dang truyen Tile 0 (Byte 0 -> 1023)...");
            if (in_idx == 1024) $display("[LUONG IN] Dang truyen Tile 1 (Byte 1024 -> 2047)...");
            if (in_idx == 2048) $display("[LUONG IN] Dang truyen Tile 2 (Byte 2048 -> 3071)...");

            @(posedge clk);
            while (!s_axis_tready) begin
                @(posedge clk);
            end
        end

        s_axis_tvalid <= 1'b0;
        s_axis_tdata  <= 8'd0;
        $display("[LUONG IN] Hoan thanh truyen thanh cong 3072 bytes.");
        $display("-------------------------------------------------");
    end

    // 4. Tiến trình thu nhận và đối chiếu kết quả (Monitor)
    initial begin
        out_cnt   = 0;
        match_cnt = 0;
        error_cnt = 0;

        wait(rst_n == 1);
        $display("[LUONG OUT] Cho phan cung tinh toan va xa du lieu tu BRAM...");

        while (out_cnt < 900) begin
            @(posedge clk);
            if (m_axis_tvalid && m_axis_tready) begin
                // So sánh kết quả Hardware với Golden Reference
                if ($signed(m_axis_tdata) === $signed(golden_mem[out_cnt])) begin
                    match_cnt = match_cnt + 1;
                end else begin
                    error_cnt = error_cnt + 1;
                    $display("[LOI PHAN CUNG] Mau %0d: HW = %0d (0x%08X) | Golden = %0d (0x%08X)",
                             out_cnt, $signed(m_axis_tdata), m_axis_tdata, 
                             $signed(golden_mem[out_cnt]), golden_mem[out_cnt]);
                end

                // Kiểm tra cờ m_axis_tlast tại mẫu cuối cùng (mẫu 899)
                if (out_cnt == 899) begin
                    if (m_axis_tlast !== 1'b1) begin
                        $display("[LOI TLAST] Mau 899 xuat ra nhung m_axis_tlast CHUA len 1!");
                        error_cnt = error_cnt + 1;
                    end else begin
                        $display("[THONG BAO TLAST] Co m_axis_tlast da bat DUNG nhip tai mau cuoi 899.");
                    end
                end else if (m_axis_tlast === 1'b1) begin
                    $display("[LOI TLAST] Co m_axis_tlast bi bat SOM tai mau %0d!", out_cnt);
                    error_cnt = error_cnt + 1;
                end

                out_cnt = out_cnt + 1;
            end
        end

        // Báo cáo tổng kết
        #50;
        $display("=================================================");
        $display("[TONG KET KIEM THU PHAN CUNG]");
        $display(" - Tong so mau kiem tra : %0d / 900", out_cnt);
        $display(" - So mau TRUNG KHOP     : %0d / 900", match_cnt);
        $display(" - So mau BI LOI         : %0d / 900", error_cnt);
        $display("-------------------------------------------------");

        if (match_cnt == 900 && error_cnt == 0) begin
            $display("===> KET QUA: THANH CONG RUOIRANG - DAT 900/900 MATCH! <===");
        end else begin
            $display("===> KET QUA: THAT BAI - CAN KIEM TRA LAI BUG PHAN CUNG! <===");
        end
        $display("=================================================");
        $finish;
    end

    // Watchdog Timer (Tránh treo simulation nếu FSM bị kẹt)
    initial begin
        #500000; // Timeout 500us
        $display("\n[LOI TIMEOUT] Chuong trinh bi treo hoac khong nhan du 900 output!");
        $finish;
    end

endmodule