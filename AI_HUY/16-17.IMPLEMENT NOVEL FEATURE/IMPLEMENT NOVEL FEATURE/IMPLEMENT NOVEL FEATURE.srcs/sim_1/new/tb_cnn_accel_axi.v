`timescale 1ns/1ps
//==============================================================================
// tb_cnn_accel_axi : kiem thu wrapper AXI (cnn_accel_axi) bang cac vector golden.
//   - AXI-Lite master BFM (doc/ghi thanh ghi)
//   - Nguon AXIS gia lap DMA MM2S (co khe ho ngau nhien)
//   - Dich AXIS gia lap DMA S2MM (tready ngau nhien = backpressure)
//   - Kiem tra giao thuc AXIS ngo ra (tvalid/tdata on dinh khi chua tready, TLAST dung vi tri)
// Test: (1) golden  (2) stress  (3) goi qua ngan  (4) goi qua dai  (5) AUTO_RUN=0
//       (6) goi do dang + SOFT_RST  (7) chay lai golden sau tat ca
// In "AXI TESTS PASS" chi khi moi kiem tra deu dat.
//==============================================================================
module tb_cnn_accel_axi;
    localparam PKT_WORDS = 77;
    localparam OFM_WORDS = 64;
    localparam TIMEOUT   = 200000;

    reg clk = 1'b0;
    always #5 clk = ~clk;
    reg aresetn = 1'b0;

    // AXI-Lite
    reg  [5:0]  awaddr = 0;  reg awvalid = 0;  wire awready;
    reg  [31:0] wdata  = 0;  reg [3:0] wstrb = 4'hF;  reg wvalid = 0;  wire wready;
    wire [1:0]  bresp;       wire bvalid;       reg bready = 1;
    reg  [5:0]  araddr = 0;  reg arvalid = 0;  wire arready;
    wire [31:0] rdata;       wire [1:0] rresp; wire rvalid;     reg rready = 1;
    // AXIS
    reg  [31:0] s_tdata = 0; reg s_tlast = 0;  reg s_tvalid = 0;  wire s_tready;
    wire [31:0] m_tdata;     wire m_tlast;     wire m_tvalid;     reg m_tready = 1;
    wire [3:0]  m_tkeep;
    wire irq;

    cnn_accel_axi #(.IMG_W(8), .IMG_H(8), .Q_SHIFT(3)) dut (
        .aclk(clk), .aresetn(aresetn),
        .s_axi_awaddr(awaddr), .s_axi_awprot(3'b000), .s_axi_awvalid(awvalid), .s_axi_awready(awready),
        .s_axi_wdata(wdata), .s_axi_wstrb(wstrb), .s_axi_wvalid(wvalid), .s_axi_wready(wready),
        .s_axi_bresp(bresp), .s_axi_bvalid(bvalid), .s_axi_bready(bready),
        .s_axi_araddr(araddr), .s_axi_arprot(3'b000), .s_axi_arvalid(arvalid), .s_axi_arready(arready),
        .s_axi_rdata(rdata), .s_axi_rresp(rresp), .s_axi_rvalid(rvalid), .s_axi_rready(rready),
        .s_axis_tdata(s_tdata), .s_axis_tkeep(4'hF), .s_axis_tlast(s_tlast),
        .s_axis_tvalid(s_tvalid), .s_axis_tready(s_tready),
        .m_axis_tdata(m_tdata), .m_axis_tkeep(m_tkeep), .m_axis_tlast(m_tlast),
        .m_axis_tvalid(m_tvalid), .m_axis_tready(m_tready),
        .irq(irq));

    // ------------------------------------------------------------ du lieu
    reg [7:0]  b_dw [0:35];   reg [7:0] b_pw [0:15];
    reg [7:0]  b_if [0:255];  reg [7:0] b_ex [0:255];
    reg [31:0] pkt [0:2*80-1];             // set*80 + i
    reg [31:0] exp_w [0:2*64-1];            // set*64 + i
    integer errors = 0;
    integer checks = 0;

    task chk;
        input cond;
        input [8*40-1:0] what;
        begin
            checks = checks + 1;
            if (!cond) begin
                errors = errors + 1;
                $display("[TB][ERROR] %0s  (t=%0t)", what, $time);
            end
        end
    endtask

    task load_set;
        input integer set;
        input [8*64-1:0] d_dw;
        input [8*64-1:0] d_pw;
        input [8*64-1:0] d_if;
        input [8*64-1:0] d_ex;
        integer i;
        begin
            $readmemh(d_dw, b_dw); $readmemh(d_pw, b_pw);
            $readmemh(d_if, b_if); $readmemh(d_ex, b_ex);
            for (i = 0; i < 9;  i = i + 1)
                pkt[set*80 + i]      = {b_dw[4*i+3], b_dw[4*i+2], b_dw[4*i+1], b_dw[4*i]};
            for (i = 0; i < 4;  i = i + 1)
                pkt[set*80 + 9 + i]  = {b_pw[4*i+3], b_pw[4*i+2], b_pw[4*i+1], b_pw[4*i]};
            for (i = 0; i < 64; i = i + 1)
                pkt[set*80 + 13 + i] = {b_if[4*i+3], b_if[4*i+2], b_if[4*i+1], b_if[4*i]};
            for (i = 0; i < 64; i = i + 1)
                exp_w[set*64 + i]    = {b_ex[4*i+3], b_ex[4*i+2], b_ex[4*i+1], b_ex[4*i]};
        end
    endtask

    // ------------------------------------------------------------ AXI-Lite BFM
    task axil_write;
        input [5:0] a; input [31:0] d;
        begin
            @(negedge clk); awaddr = a; awvalid = 1; wdata = d; wstrb = 4'hF; wvalid = 1;
            @(posedge clk); while (!(awready && wready)) @(posedge clk);
            @(negedge clk); awvalid = 0; wvalid = 0;
            @(posedge clk); while (!bvalid) @(posedge clk);
            chk(bresp == 2'b00, "bresp OKAY");
        end
    endtask

    task axil_read;
        input [5:0] a; output [31:0] d;
        begin
            @(negedge clk); araddr = a; arvalid = 1;
            @(posedge clk); while (!arready) @(posedge clk);
            @(negedge clk); arvalid = 0;
            @(posedge clk); while (!rvalid) @(posedge clk);
            d = rdata;
            chk(rresp == 2'b00, "rresp OKAY");
        end
    endtask

    // ------------------------------------------------------------ nguon AXIS (DMA MM2S)
    reg [15:0] lfsr_s = 16'hACE1;
    task send_packet;
        input integer set;
        input integer nwords;
        input integer with_last;
        input integer gappy;
        integer i, g;
        begin
            for (i = 0; i < nwords; i = i + 1) begin
                if (gappy) begin
                    lfsr_s = {lfsr_s[14:0], lfsr_s[15]^lfsr_s[13]^lfsr_s[12]^lfsr_s[10]};
                    for (g = 0; g < (lfsr_s[1:0]); g = g + 1) @(negedge clk);
                end
                @(negedge clk);
                s_tvalid = 1; s_tdata = pkt[set*80 + (i % 77)];
                s_tlast  = (with_last != 0) && (i == nwords-1);
                @(posedge clk); while (!s_tready) @(posedge clk);
            end
            @(negedge clk); s_tvalid = 0; s_tlast = 0;
        end
    endtask

    // ------------------------------------------------------------ dich AXIS (DMA S2MM)
    reg [15:0] lfsr_m = 16'hBEEF;
    reg         bp_mode = 0;                     // 1 = backpressure ngau nhien
    integer    out_cnt = 0;
    reg [31:0] out_w [0:127];
    reg         out_last_seen = 0;
    integer    out_proto_err = 0;
    reg         prev_stall = 0;
    reg [31:0] prev_data = 0;
    reg         prev_last = 0;

    always @(negedge clk) begin
        lfsr_m = {lfsr_m[14:0], lfsr_m[15]^lfsr_m[13]^lfsr_m[12]^lfsr_m[10]};
        m_tready = bp_mode ? (lfsr_m[0] | lfsr_m[5]) & ~(lfsr_m[2] & lfsr_m[7]) : 1'b1;
    end

    always @(posedge clk) if (aresetn) begin
        if (prev_stall) begin
            if (!m_tvalid || m_tdata !== prev_data || m_tlast !== prev_last) out_proto_err = out_proto_err + 1;
        end
        prev_stall = m_tvalid && !m_tready;
        prev_data  = m_tdata;
        prev_last  = m_tlast;
        if (m_tvalid && m_tready) begin
            if (out_cnt < 128) out_w[out_cnt] = m_tdata;
            if (m_tkeep !== 4'hF) out_proto_err = out_proto_err + 1;
            if (m_tlast) begin
                out_last_seen = 1;
                if (out_cnt != OFM_WORDS-1) out_proto_err = out_proto_err + 1;
            end else if (out_cnt == OFM_WORDS-1) out_proto_err = out_proto_err + 1;
            out_cnt = out_cnt + 1;
        end
    end

    task clear_out;
        begin out_cnt = 0; out_last_seen = 0; out_proto_err = 0; end
    endtask

    task wait_out;                        // cho TLAST dau ra (co watchdog)
        integer n;
        begin
            n = 0;
            while (!out_last_seen && n < TIMEOUT) begin @(posedge clk); n = n + 1; end
            chk(out_last_seen, "nhan duoc TLAST ngo ra (khong timeout)");
            repeat (5) @(posedge clk);
        end
    endtask

    task compare_out;
        input integer set;
        input [8*24-1:0] tag;
        integer i, bad;
        begin
            bad = 0;
            for (i = 0; i < OFM_WORDS; i = i + 1)
                if (out_w[i] !== exp_w[set*64 + i]) begin
                    bad = bad + 1;
                    if (bad <= 6)
                        $display("[TB] MISMATCH %0s word %0d: got %08h exp %08h", tag, i, out_w[i], exp_w[set*64+i]);
                end
            chk(bad == 0, "OFM khop 64/64 word");
            chk(out_cnt == OFM_WORDS, "so word ra = 64");
            chk(out_proto_err == 0, "giao thuc AXIS ngo ra hop le");
            $display("[TB] %0s : OFM %0d/%0d word khop, proto_err=%0d, out_cnt=%0d", tag, OFM_WORDS-bad, OFM_WORDS, out_proto_err, out_cnt);
        end
    endtask

    // ------------------------------------------------------------ kich ban
    reg [31:0] rv;
    integer n;

    initial begin
        // Nạp dữ liệu từ 4 tệp mem chuẩn:
        // 1. dw_weight_data.mem
        // 2. pw_weight_data.mem
        // 3. ifm_data.mem
        // 4. expected_ofm.mem
        load_set(0, "dw_weight_data.mem", "pw_weight_data.mem", "ifm_data.mem", "expected_ofm.mem");
        load_set(1, "dw_weight_data.mem", "pw_weight_data.mem", "ifm_data.mem", "expected_ofm.mem");

        repeat (6) @(negedge clk); aresetn = 1; repeat (4) @(negedge clk);
        $display("==============================================================");
        $display("[TB] cnn_accel_axi | Q_SHIFT=3 | AXI-Lite + AXIS (DMA gia lap)");
        $display("==============================================================");

        // ---- thanh ghi co ban
        axil_read(6'h08, rv); chk(rv == 32'h434E4E31, "ID = CNN1");
        axil_read(6'h1C, rv); chk(rv == {16'd64, 16'd77}, "INFO = 77 word vao / 64 word ra");
        axil_read(6'h00, rv); chk(rv[1] == 1'b1, "AUTO_RUN mac dinh = 1");
        axil_read(6'h04, rv); chk(rv[2] == 1'b1 && rv[0] == 1'b0, "STATUS: IN_LOAD, khong BUSY");
        axil_write(6'h10, 32'h3);              // IER: done + err
        $display("[TB] thanh ghi co ban OK (ID=%08h)", 32'h434E4E31);

        // ---- Test 1: golden, DMA lien tuc, sink luon san sang
        bp_mode = 0; clear_out();
        send_packet(0, 77, 1, 0);
        wait_out();
        compare_out(0, "T1 golden");
        axil_read(6'h04, rv); chk(rv[1] == 1'b1, "STATUS.DONE = 1");
        axil_read(6'h0C, rv); $display("[TB] LATENCY = %0d chu ky (start->done)", rv); chk(rv > 300 && rv < 600, "LATENCY hop ly");
        axil_read(6'h18, rv); chk(rv == 77, "RXWORDS = 77");
        chk(irq == 1'b1, "irq = 1 sau done");
        axil_write(6'h14, 32'h1); repeat (3) @(posedge clk);
        chk(irq == 1'b0, "irq ve 0 sau khi xoa ISR");
        axil_write(6'h04, 32'h2);
        axil_read(6'h04, rv); chk(rv[1] == 1'b0, "STATUS.DONE xoa duoc (W1C)");

        // ---- Test 2: stress, nguon co khe ho + sink backpressure
        bp_mode = 1; clear_out();
        send_packet(1, 77, 1, 1);
        wait_out();
        compare_out(1, "T2 stress+bp");
        axil_write(6'h14, 32'h3);

        // ---- Test 3: goi qua ngan (TLAST som) -> ERR_LEN, khong co dau ra
        bp_mode = 0; clear_out();
        send_packet(0, 50, 1, 0);
        repeat (200) @(posedge clk);
        axil_read(6'h04, rv); chk(rv[4] == 1'b1, "T3 ERR_LEN set (goi ngan)");
        chk(rv[2] == 1'b1, "T3 van o IN_LOAD de nhan goi moi");
        chk(out_cnt == 0, "T3 khong co du lieu ra");
        chk(irq == 1'b1, "T3 irq do loi");
        axil_write(6'h04, 32'h10); axil_write(6'h14, 32'h3);
        axil_read(6'h04, rv); chk(rv[4] == 1'b0, "ERR_LEN xoa duoc");
        clear_out(); send_packet(0, 77, 1, 0); wait_out(); compare_out(0, "T3b hoi phuc");
        axil_write(6'h14, 32'h3);

        // ---- Test 4: goi qua dai (80 word, TLAST o cuoi)
        clear_out();
        send_packet(1, 80, 1, 0);
        repeat (200) @(posedge clk);
        axil_read(6'h04, rv); chk(rv[4] == 1'b1, "T4 ERR_LEN set (goi dai)");
        chk(out_cnt == 0, "T4 khong co du lieu ra");
        axil_write(6'h04, 32'h10); axil_write(6'h14, 32'h3);
        clear_out(); send_packet(1, 77, 1, 1); bp_mode = 1; wait_out(); compare_out(1, "T4b hoi phuc");
        axil_write(6'h14, 32'h3); bp_mode = 0;

        // ---- Test 5: AUTO_RUN = 0, cho START
        axil_write(6'h00, 32'h0);              // AUTO_RUN = 0
        clear_out(); send_packet(0, 77, 1, 0);
        repeat (300) @(posedge clk);
        axil_read(6'h04, rv); chk(rv[5] == 1'b1, "T5 trang thai WAIT_START");
        chk(out_cnt == 0, "T5 chua chay khi chua START");
        axil_write(6'h00, 32'h1);              // START (AUTO_RUN van = 0)
        wait_out(); compare_out(0, "T5 manual start");
        axil_write(6'h00, 32'h2);              // AUTO_RUN = 1 lai
        axil_write(6'h14, 32'h3);

        // ---- Test 6: goi do dang (thieu word, khong TLAST) roi SOFT_RST
        clear_out(); send_packet(0, 30, 0, 0);
        repeat (50) @(posedge clk);
        axil_write(6'h00, 32'h4 | 32'h2);    // SOFT_RST (giu AUTO_RUN)
        repeat (20) @(posedge clk);
        axil_read(6'h04, rv); chk(rv[2] == 1'b1 && rv[4] == 1'b0, "T6 sau SOFT_RST: IN_LOAD, sach loi");
        clear_out(); send_packet(1, 77, 1, 0); wait_out(); compare_out(1, "T6 sau soft reset");
        axil_write(6'h14, 32'h3);

        // ---- Test 7: nhieu lan chay lien tiep
        bp_mode = 1;
        for (n = 0; n < 3; n = n + 1) begin
            clear_out(); send_packet(0, 77, 1, 1); wait_out(); compare_out(0, "T7 lap lai");
            axil_write(6'h14, 32'h3);
        end

        $display("--------------------------------------------------------------");
        if (errors == 0) $display("AXI TESTS PASS : %0d checks, 0 errors", checks);
        else             $display("AXI TESTS FAIL : %0d errors / %0d checks", errors, checks);
        $display("--------------------------------------------------------------");
        $finish;
    end

    initial begin
        #200000000;
        $display("[TB] FAIL: watchdog toan cuc");
        $finish;
    end
endmodule