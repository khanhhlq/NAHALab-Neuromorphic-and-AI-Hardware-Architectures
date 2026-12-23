`timescale 1ns / 1ps
module tb_gemm_axi_wrapper2;

    // 1. THAM SỐ VÀ TÍN HIỆU
    parameter ADDR_WIDTH = 6;
    parameter DATA_WIDTH = 32;
    parameter CLK_PERIOD = 10; // 100 MHz (10ns)

    reg                    clk = 0;
    reg                    rst_n;

    // AXI-Lite Signals
    reg [ADDR_WIDTH-1:0]   s_axi_awaddr;
    reg                    s_axi_awvalid;
    wire                   s_axi_awready;

    reg [DATA_WIDTH-1:0]   s_axi_wdata;
    reg [3:0]              s_axi_wstrb;
    reg                    s_axi_wvalid;
    wire                   s_axi_wready;

    wire [1:0]             s_axi_bresp;
    wire                   s_axi_bvalid;
    reg                    s_axi_bready;

    reg [ADDR_WIDTH-1:0]   s_axi_araddr;
    reg                    s_axi_arvalid;
    wire                   s_axi_arready;

    wire [DATA_WIDTH-1:0]  s_axi_rdata;
    wire [1:0]             s_axi_rresp;
    wire                   s_axi_rvalid;
    reg                    s_axi_rready;

    // Bộ nhớ nạp từ file .mem
    reg [7:0]              mem_a [0:127];
    reg [7:0]              mem_w [0:127];
    reg [31:0]             mem_golden [0:63];

    // Biến đếm và dữ liệu kiểm thử
    integer i, r, c;
    integer match_count = 0;
    integer error_count = 0;
    reg [31:0] read_val;
    reg [31:0] golden_val;

    // 2. KHỞI TẠO DUT (DEVICE UNDER TEST)
    gemm_axi_wrapper #(
        .C_S_AXI_DATA_WIDTH(DATA_WIDTH),
        .C_S_AXI_ADDR_WIDTH(ADDR_WIDTH)
    ) u_dut (
        .S_AXI_ACLK    (clk),
        .S_AXI_ARESETN (rst_n),
        .S_AXI_AWADDR  (s_axi_awaddr),
        .S_AXI_AWVALID (s_axi_awvalid),
        .S_AXI_AWREADY (s_axi_awready),
        .S_AXI_WDATA   (s_axi_wdata),
        .S_AXI_WSTRB   (s_axi_wstrb),
        .S_AXI_WVALID  (s_axi_wvalid),
        .S_AXI_WREADY  (s_axi_wready),
        .S_AXI_BRESP   (s_axi_bresp),
        .S_AXI_BVALID  (s_axi_bvalid),
        .S_AXI_BREADY  (s_axi_bready),
        .S_AXI_ARADDR  (s_axi_araddr),
        .S_AXI_ARVALID (s_axi_arvalid),
        .S_AXI_ARREADY (s_axi_arready),
        .S_AXI_RDATA   (s_axi_rdata),
        .S_AXI_RRESP   (s_axi_rresp),
        .S_AXI_RVALID  (s_axi_rvalid),
        .S_AXI_RREADY  (s_axi_rready)
    );

    // 3. TẠO XUNG CLOCK
    always #(CLK_PERIOD/2) clk = ~clk;

    // 4. WATCHDOG TIMER (CHỐNG MÔ PHỎNG BỊ TREO VÔ TẬN)
    initial begin
        #200000;
        $display("\n=================================================");
        $display("[TIMEOUT ERROR] MO PHONG BI TREO HOAC MAT TIN HIEU DONE!");
        $display("=================================================");
        $finish;
    end

    // 5. TASKS GIAO TIẾP AXI4-LITE (ĐÃ CHUẨN HÓA BẮT TAY KÊNH CHUẨN)
    task axi_write(input [ADDR_WIDTH-1:0] addr, input [DATA_WIDTH-1:0] data);
        reg aw_done, w_done;
        begin
            @(posedge clk);
            s_axi_awaddr  <= addr;
            s_axi_awvalid <= 1'b1;
            s_axi_wdata   <= data;
            s_axi_wstrb   <= 4'b1111;
            s_axi_wvalid  <= 1'b1;
            s_axi_bready  <= 1'b1;
            aw_done = 0;
            w_done  = 0;

            while (!aw_done || !w_done) begin
                @(posedge clk);
                if (s_axi_awready && s_axi_awvalid) begin
                    s_axi_awvalid <= 1'b0;
                    aw_done = 1;
                end
                if (s_axi_wready && s_axi_wvalid) begin
                    s_axi_wvalid <= 1'b0;
                    w_done = 1;
                end
            end

            while (!s_axi_bvalid) begin
                @(posedge clk);
            end
            @(posedge clk);
            s_axi_bready <= 1'b0;
        end
    endtask

    task axi_read(input [ADDR_WIDTH-1:0] addr, output [DATA_WIDTH-1:0] data);
        begin
            @(posedge clk);
            s_axi_araddr  <= addr;
            s_axi_arvalid <= 1'b1;
            s_axi_rready  <= 1'b1;

            while (!s_axi_arready) @(posedge clk);
            s_axi_arvalid <= 1'b0;

            while (!s_axi_rvalid) @(posedge clk);
            data = s_axi_rdata;
            @(posedge clk);
            s_axi_rready  <= 1'b0;
        end
    endtask

    // 6. LUỒNG KIỂM THỬ CHÍNH
    initial begin
        $dumpfile("tb_gemm_axi.vcd");
        $dumpvars(0, tb_gemm_axi_wrapper2);

        // Khởi tạo trạng thái tín hiệu AXI
        rst_n         = 0;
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
        $display("[TESTBENCH] BAT DAU QUA TRINH MO PHONG GEMM AXI");
        $display("=================================================");

        $readmemh("input_a.mem", mem_a);
        $readmemh("weight_b.mem", mem_w);
        $readmemh("golden_c.mem", mem_golden);
        $display("[THONG BAO] DA NAP THANH CONG CAC FILE .MEM VAO BO NHO TB");

        #(CLK_PERIOD * 5);
        rst_n = 1;
        #(CLK_PERIOD * 2);

        // --- BƯỚC 1: NẠP MA TRẬN INPUT A ---
        $display("[BUOC 1] DANG NAP MA TRAN INPUT A (128 PHAN TU)...");
        for (i = 0; i < 128; i = i + 1) begin
            axi_write(6'h08, 32'h8000_0000 | ((i & 32'h7F) << 16) | (mem_a[i] & 32'hFF));
        end
        $display("[BUOC 1] HOAN THANH NAP MA TRAN INPUT A!");

        // --- BƯỚC 2: NẠP MA TRẬN WEIGHT B ---
        $display("[BUOC 2] DANG NAP MA TRAN WEIGHT B (128 PHAN TU)...");
        for (i = 0; i < 128; i = i + 1) begin
            axi_write(6'h0C, 32'h8000_0000 | ((i & 32'h7F) << 16) | (mem_w[i] & 32'hFF));
        end
        $display("[BUOC 2] HOAN THANH NAP MA TRAN WEIGHT B!");

        // --- BƯỚC 3: KÍCH HOẠT GEMM ACCELERATOR ---
        $display("[BUOC 3] PHAT TIN HIEU START DE TINH TOAN GEMM...");
        axi_write(6'h00, 32'h0000_0001);

        // --- BƯỚC 4: CHỜ TÍN HIỆU DONE ---
        $display("[BUOC 4] DANG CHO GEMM TINH TOAN XONG (POLLING STATUS REG)...");
        read_val = 0;
        while ((read_val & 32'h1) == 0) begin
            axi_read(6'h04, read_val);
            #(CLK_PERIOD * 2);
        end
        $display("[BUOC 4] GEMM DA TINH TOAN XONG! (DONE BIT = 1)");

        #(CLK_PERIOD * 2); // Chờ RAM nội ghi xong hoàn toàn

        // --- BƯỚC 5: ĐỌC KẾT QUẢ VÀ SO SÁNH VỚI GOLDEN C ---
        $display("[BUOC 5] BAT DAU KIEM TRA KET QUA MA TRAN C (64 PHAN TU)...");
        $display("-------------------------------------------------");

        for (r = 0; r < 8; r = r + 1) begin
            axi_write(6'h10, r); // Chọn Row index
            #(CLK_PERIOD);       // Chờ giải mã địa chỉ RAM

            for (c = 0; c < 8; c = c + 1) begin
                axi_read(6'h14 + (c * 4), read_val);
                golden_val = mem_golden[(r * 8) + c];

                if (read_val === golden_val) begin
                    match_count = match_count + 1;
                end else begin
                    error_count = error_count + 1;
                    $display("[LOI PHAT HIEN] C[%0d][%0d] (Index %0d) -> THUC TE: %0d (0x%0h) | MONG DOI: %0d (0x%0h)",
                             r, c, (r * 8) + c, 
                             $signed(read_val), read_val, 
                             $signed(golden_val), golden_val);
                end
            end
        end

        // --- BƯỚC 6: HIỂN THỊ MA TRẬN DẠNG LƯỚI TRỰC QUAN ---
        $display("\n=================================================");
        $display("--- BANG SO SANH MA TRAN KET QUA C (THUC TE vs MONG DOI) ---");
        $display("=================================================");
        for (r = 0; r < 8; r = r + 1) begin
            $write("Hang %0d [THUC TE] : ", r);
            axi_write(6'h10, r);
            #(CLK_PERIOD);
            for (c = 0; c < 8; c = c + 1) begin
                axi_read(6'h14 + (c * 4), read_val);
                $write("%6d ", $signed(read_val));
            end
            $write("\n       [MONG DOI]: ");
            for (c = 0; c < 8; c = c + 1) begin
                $write("%6d ", $signed(mem_golden[(r * 8) + c]));
            end
            $write("\n---------------------------------------------------------------\n");
        end

        // --- BƯỚC 7: TỔNG KẾT VÀ XUẤT KẾT QUẢ ---
        $display("-------------------------------------------------");
        $display("[KET QUA KIEM THU] SO LUONG DU LIEU KHOP: %0d / 64", match_count);

        if (match_count == 64 && error_count == 0) begin
            $display("=================================================");
            $display("[THANH CONG] KET QUA HOAN HAO: PASS 64/64 DU LIEU!");
            $display("=================================================");
        end else begin
            $display("=================================================");
            $display("[THAT BAI] PHAT HIEN %0d LOI TRONG QUA TRINH TINH TOAN!", error_count);
            $display("=================================================");
        end

        #(CLK_PERIOD * 10);
        $finish;
    end

endmodule