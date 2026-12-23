`timescale 1ns / 1ps
module tb_gemm_axi_wrapper;
 
    localparam M = 8, K = 16, N = 8;
    localparam CLK_PERIOD = 10;
 
    localparam ADDR_CTRL   = 5'h00;
    localparam ADDR_STATUS = 5'h04;
 
    reg clk;
    reg rst_n;
 
    // ---- AXI4-Lite ----
    reg  [4:0]  s_axi_awaddr;
    reg         s_axi_awvalid;
    wire        s_axi_awready;
    reg  [31:0] s_axi_wdata;
    reg  [3:0]  s_axi_wstrb;
    reg         s_axi_wvalid;
    wire        s_axi_wready;
    wire [1:0]  s_axi_bresp;
    wire        s_axi_bvalid;
    reg         s_axi_bready;
    reg  [4:0]  s_axi_araddr;
    reg         s_axi_arvalid;
    wire        s_axi_arready;
    wire [31:0] s_axi_rdata;
    wire [1:0]  s_axi_rresp;
    wire        s_axi_rvalid;
    reg         s_axi_rready;
 
    // ---- AXI4-Stream slave port (input A+B) ----
    reg  signed [7:0] s_axis_tdata;
    reg               s_axis_tvalid;
    wire              s_axis_tready;
    reg               s_axis_tlast;
 
    // ---- AXI4-Stream master port (output C) ----
    wire signed [31:0] m_axis_tdata;
    wire                m_axis_tvalid;
    reg                 m_axis_tready;
    wire                m_axis_tlast;
 
    // ---- Bo nho test (doc tu .mem, sinh boi gen_data.py) ----
    reg signed [7:0]  mem_a        [0:(M*K)-1];
    reg signed [7:0]  mem_b        [0:(K*N)-1];
    reg signed [31:0] mem_c_golden [0:(M*N)-1];
 
    integer pass_count, total_count;
    integer i;
 
    // ---- Bo thu du lieu ngo ra chay song song tu dau mo phong, khong phu
    //      thuoc vao thu tu lenh trong initial block chinh (tranh mat beat
    //      neu DUT tu dong bat dau xuat ngay khi DONE=1) ----
    reg [31:0] captured_c [0:63];
    integer    capture_idx;
    initial capture_idx = 0;
    always @(posedge clk) begin
        if (rst_n && m_axis_tvalid && m_axis_tready) begin
            if (capture_idx < 64)
                captured_c[capture_idx] <= m_axis_tdata;
            capture_idx <= capture_idx + 1;
        end
    end
 
    gemm_axi_wrapper DUT (
        .clk (clk), .rst_n (rst_n),
        .s_axi_awaddr  (s_axi_awaddr),  .s_axi_awvalid (s_axi_awvalid), .s_axi_awready (s_axi_awready),
        .s_axi_wdata   (s_axi_wdata),   .s_axi_wstrb   (s_axi_wstrb),   .s_axi_wvalid  (s_axi_wvalid), .s_axi_wready (s_axi_wready),
        .s_axi_bresp   (s_axi_bresp),   .s_axi_bvalid  (s_axi_bvalid),  .s_axi_bready  (s_axi_bready),
        .s_axi_araddr  (s_axi_araddr),  .s_axi_arvalid (s_axi_arvalid), .s_axi_arready (s_axi_arready),
        .s_axi_rdata   (s_axi_rdata),   .s_axi_rresp   (s_axi_rresp),   .s_axi_rvalid  (s_axi_rvalid), .s_axi_rready (s_axi_rready),
        .s_axis_tdata  (s_axis_tdata),  .s_axis_tvalid (s_axis_tvalid), .s_axis_tready (s_axis_tready), .s_axis_tlast (s_axis_tlast),
        .m_axis_tdata  (m_axis_tdata),  .m_axis_tvalid (m_axis_tvalid), .m_axis_tready (m_axis_tready), .m_axis_tlast (m_axis_tlast)
    );
 
    initial clk = 1'b0;
    always #(CLK_PERIOD/2) clk = ~clk;
 
    //=========================================================================
    // BFM TASKS
    //=========================================================================
    task automatic axi_lite_write(input [4:0] addr, input [31:0] data);
        begin
            @(posedge clk);
            s_axi_awaddr  <= addr;
            s_axi_awvalid <= 1'b1;
            s_axi_wdata   <= data;
            s_axi_wstrb   <= 4'hF;
            s_axi_wvalid  <= 1'b1;
            s_axi_bready  <= 1'b1;
            @(posedge clk);
            while (!(s_axi_awready && s_axi_wready)) @(posedge clk);
            s_axi_awvalid <= 1'b0;
            s_axi_wvalid  <= 1'b0;
            while (!s_axi_bvalid) @(posedge clk);
            @(posedge clk);
            s_axi_bready <= 1'b0;
        end
    endtask
 
    task automatic axi_lite_read(input [4:0] addr, output [31:0] data);
        begin
            @(posedge clk);
            s_axi_araddr  <= addr;
            s_axi_arvalid <= 1'b1;
            s_axi_rready  <= 1'b1;
            @(posedge clk);
            while (!s_axi_arready) @(posedge clk);
            s_axi_arvalid <= 1'b0;
            while (!s_axi_rvalid) @(posedge clk);
            data = s_axi_rdata;
            @(posedge clk);
            s_axi_rready <= 1'b0;
        end
    endtask
 
    // Bom N byte lien tiep vao s_axis, dung chuan AXI4-Stream: doi du lieu
    // o negedge (giua chu ky) va chi tang chi so khi tready THUC SU accept
    // tai posedge - tranh loi giu tvalid/tdata qua 2 chu ky (double-count).
    task automatic axis_send_array(
        input integer len,
        input integer base_idx // 0 cho mang A, dung rieng cho B khi goi voi mang mem_b
    );
        integer idx;
        begin
            idx = 0;
            @(negedge clk);
            s_axis_tvalid = 1'b1;
            while (idx < len) begin
                if (base_idx == 0)
                    s_axis_tdata = mem_a[idx];
                else
                    s_axis_tdata = mem_b[idx];
                // tlast chi duoc phep bao hieu KET THUC CA GOI 256 byte
                // (tuc la o byte cuoi cung cua B), khong phai cuoi rieng A
                s_axis_tlast = (base_idx == 1) && (idx == len-1);
                @(posedge clk);
                if (s_axis_tready) begin
                    idx = idx + 1;
                end
                @(negedge clk); // doi tin hieu on dinh o giua chu ky sau khi biet accept hay khong
            end
            s_axis_tvalid = 1'b0;
            s_axis_tlast  = 1'b0;
        end
    endtask
 
    //=========================================================================
    // MAIN
    //=========================================================================
    initial begin
        rst_n = 1'b0;
        s_axi_awaddr = 0; s_axi_awvalid = 0;
        s_axi_wdata  = 0; s_axi_wstrb = 0; s_axi_wvalid = 0;
        s_axi_bready = 0;
        s_axi_araddr = 0; s_axi_arvalid = 0; s_axi_rready = 0;
        s_axis_tdata = 0; s_axis_tvalid = 0; s_axis_tlast = 0;
        m_axis_tready = 1'b1; // luon san sang nhan, don gian hoa BFM output
        pass_count = 0;
        total_count = M*N;
 
        repeat (5) @(posedge clk);
        rst_n = 1'b1;
        repeat (2) @(posedge clk);
 
        $display("=== DOC FILE DU LIEU TEST (.mem, sinh boi gen_data.py) ===");
        $readmemh("matrix_a.mem", mem_a);
        $readmemh("matrix_b.mem", mem_b);
        $readmemh("matrix_c_golden.mem", mem_c_golden);
 
        // 1) Bom 128 byte A qua AXI4-Stream slave (mo phong AXI DMA MM2S)
        $display("=== NAP MA TRAN A (128 byte) QUA S_AXIS ===");
        axis_send_array(M*K, 0);
 
        // 2) Bom 128 byte B, byte cuoi cung keo tlast=1 (xu ly trong task)
        $display("=== NAP MA TRAN B (128 byte) QUA S_AXIS ===");
        axis_send_array(K*N, 1);
 
        // 2b) KIEM TRA NOI DUNG RAM THUC TE SAU KHI NAP (doi chieu voi mem_a/mem_b)
        begin : ram_check
            integer j, ram_err;
            ram_err = 0;
            for (j = 0; j < M*K; j = j + 1) begin
                if (DUT.u_gemm_core.u_memory.ram_a[j] !== mem_a[j]) begin
                    $display("  RAM_A SAI tai addr=%0d: got=%0d expect=%0d", j, DUT.u_gemm_core.u_memory.ram_a[j], mem_a[j]);
                    ram_err = ram_err + 1;
                end
            end
            for (j = 0; j < K*N; j = j + 1) begin
                if (DUT.u_gemm_core.u_memory.ram_b[j] !== mem_b[j]) begin
                    $display("  RAM_B SAI tai addr=%0d: got=%0d expect=%0d", j, DUT.u_gemm_core.u_memory.ram_b[j], mem_b[j]);
                    ram_err = ram_err + 1;
                end
            end
            $display("=== KIEM TRA RAM SAU NAP: %0d loi ===", ram_err);
        end
 
        // 3) Ghi CTRL_REG = 1 de bat dau tinh GEMM
        $display("=== GHI CTRL_REG = 1 (START) QUA AXI4-LITE ===");
        axi_lite_write(ADDR_CTRL, 32'h1);
 
        // 4) Poll STATUS_REG cho toi khi DONE = 1
        begin : poll_done
            reg [31:0] status;
            status = 0;
            while (!status[1]) begin
                axi_lite_read(ADDR_STATUS, status);
            end
            $display("=== DA THAY DONE = 1 QUA STATUS_REG (poll) ===");
        end
 
        // 5) Cho bo thu (chay song song tu dau) nhan du 64 tu roi so sanh
        $display("=== NHAN MA TRAN C (64 tu int32) QUA M_AXIS ===");
        while (capture_idx < 64) @(posedge clk);
        @(posedge clk); // cho gia tri cuoi on dinh trong bo nho captured_c
 
        for (i = 0; i < M*N; i = i + 1) begin
            if (captured_c[i] === mem_c_golden[i]) begin
                pass_count = pass_count + 1;
            end
            else begin
                $display("  SAI  : C[%0d] (hang=%0d,cot=%0d) = %0d (mong doi %0d)",
                          i, i/N, i%N, captured_c[i], mem_c_golden[i]);
            end
        end
 
        // 6) Ghi CTRL_REG = 0 de dua controller ve IDLE
        axi_lite_write(ADDR_CTRL, 32'h0);
 
        $display("");
        $display("========================================");
        if (pass_count == total_count)
            $display("KET QUA: %0d/%0d PASS - TAT CA DUNG", pass_count, total_count);
        else
            $display("KET QUA: %0d/%0d PASS - CO %0d PHAN TU SAI", pass_count, total_count, total_count-pass_count);
        $display("========================================");
 
        repeat (5) @(posedge clk);
        $finish;
    end
 
    initial begin
        #200000;
        $display("LOI: TIMEOUT");
        $finish;
    end
 
endmodule
 