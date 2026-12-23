`timescale 1ns/1ps
//==============================================================================
// cnn_baseline_axi : wrapper AXI cho cnn_accelerator_baseline (BASELINE, de so sanh),
//                 giao dien/thanh ghi/dinh dang goi GIONG HET cnn_accel_axi. Dung voi
//                 Zynq UltraScale+ MPSoC (KR260) + AXI DMA (simple/direct mode)
//
//  * s_axi_*  : AXI4-Lite slave (32 bit)  - thanh ghi dieu khien / trang thai
//  * s_axis_* : AXI4-Stream slave 32 bit  - noi voi M_AXIS_MM2S cua AXI DMA
//  * m_axis_* : AXI4-Stream master 32 bit - noi voi S_AXIS_S2MM cua AXI DMA
//  * irq      : ngat muc cao (done / loi do dai goi)
//  * Mot clock aclk, reset aresetn (muc thap) cho toan bo.
//
//  GOI VAO (1 transfer MM2S, TLAST o word cuoi), little-endian, 77 word = 308 byte:
//     word  0..8   : trong so DW   36 byte  [c][ky][kx]  (byte i = dw_weight_data.mem[i])
//     word  9..12  : trong so PW   16 byte  [oc][ic]
//     word 13..76  : IFM           256 byte [y][x][c]    (1 pixel = 1 word, byte0 = kenh 0)
//  GOI RA (1 transfer S2MM, 64 word = 256 byte, TLAST o word cuoi):
//     OFM [y][x][oc], 1 pixel = 1 word, byte0 = oc 0   (= expected_ofm.mem)
//
//  Luong tu dong (CTRL.AUTO_RUN=1, mac dinh): nhan du goi -> tu start -> tinh
//  -> tu day OFM ra M_AXIS.  AUTO_RUN=0: sau khi nhan goi, cho CTRL.START.
//
//  Thanh ghi (offset byte):
//   0x00 CTRL    RW  [0] START (ghi 1 = xung, chi co tac dung khi cho START)
//                    [1] AUTO_RUN (reset = 1)
//                    [2] SOFT_RST (ghi 1 = reset lõi + FSM stream vai chu ky)
//   0x04 STATUS  RO/W1C [0] BUSY (dang tinh)  [1] DONE (sticky, W1C)
//                    [2] IN_LOAD  [3] OUT_ACTIVE  [4] ERR_LEN (sticky, W1C)
//                    [5] WAIT_START  [10:8] ma trang thai FSM
//   0x08 ID      RO  0x434E4E30 ("CNN0" = baseline; ban tang toc la "CNN1")
//   0x0C LATENCY RO  so chu ky tu start den done cua lan chay gan nhat
//   0x10 IER     RW  [0] done, [1] err
//   0x14 ISR     RW1C [0] done, [1] err
//   0x18 RXWORDS RO  so word cua goi hop le gan nhat
//   0x1C INFO    RO  [15:0] so word goi vao, [31:16] so word goi ra
//==============================================================================
module cnn_baseline_axi #(
    parameter IMG_W   = 8,
    parameter IMG_H   = 8,
    parameter Q_SHIFT = 3,           // bo golden dung 3 (mac dinh baseline la 7)
    parameter C_S_AXI_ADDR_WIDTH = 6
) (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi:s_axis:m_axis, ASSOCIATED_RESET aresetn" *)
    input  wire                              aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire                              aresetn,
 
    // ---------------- AXI4-Lite slave ----------------
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]     s_axi_awaddr,
    input  wire [2:0]                        s_axi_awprot,
    input  wire                              s_axi_awvalid,
    output wire                              s_axi_awready,
    input  wire [31:0]                       s_axi_wdata,
    input  wire [3:0]                        s_axi_wstrb,
    input  wire                              s_axi_wvalid,
    output wire                              s_axi_wready,
    output wire [1:0]                        s_axi_bresp,
    output wire                              s_axi_bvalid,
    input  wire                              s_axi_bready,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]     s_axi_araddr,
    input  wire [2:0]                        s_axi_arprot,
    input  wire                              s_axi_arvalid,
    output wire                              s_axi_arready,
    output wire [31:0]                       s_axi_rdata,
    output wire [1:0]                        s_axi_rresp,
    output wire                              s_axi_rvalid,
    input  wire                              s_axi_rready,
 
    // ---------------- AXI4-Stream slave (tu DMA MM2S) ----------------
    input  wire [31:0]                       s_axis_tdata,
    input  wire [3:0]                        s_axis_tkeep,
    input  wire                              s_axis_tlast,
    input  wire                              s_axis_tvalid,
    output wire                              s_axis_tready,
 
    // ---------------- AXI4-Stream master (den DMA S2MM) ----------------
    output wire [31:0]                       m_axis_tdata,
    output wire [3:0]                        m_axis_tkeep,
    output wire                              m_axis_tlast,
    output wire                              m_axis_tvalid,
    input  wire                              m_axis_tready,
 
    (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *)
    (* X_INTERFACE_PARAMETER = "SENSITIVITY LEVEL_HIGH" *)
    output wire                              irq
);
    // ------------------------------------------------------------ hang so
    localparam NPIX      = IMG_W * IMG_H;
    localparam DW_WORDS  = 9;
    localparam PW_WORDS  = 4;
    localparam PKT_WORDS = DW_WORDS + PW_WORDS + NPIX;     // 77
    localparam OFM_WORDS = NPIX;                           // 64
    localparam OFM_BYTES = NPIX * 4;                       // 256
    localparam [31:0] ID_VALUE = 32'h434E4E30;
 
    localparam [2:0] W_LOAD = 3'd0, W_WAITSTART = 3'd1, W_START = 3'd2,
                     W_RUN  = 3'd3, W_OUT = 3'd4;
 
    // ------------------------------------------------- thanh ghi AXI-Lite
    reg        auto_run;
    reg        start_pulse;
    reg [2:0]  srst_cnt;
    reg        sts_done, sts_err;
    reg [1:0]  ier, isr;
    reg        bvalid_r, rvalid_r;
    reg [31:0] rdata_r;
    reg        irq_r;
 
    wire soft_rst = (srst_cnt != 3'd0);
    wire rst_n    = aresetn & ~soft_rst;      // reset cho loi + FSM stream
 
    // ------------------------------------------------------- FSM / stream
    reg [2:0]  state;
    reg [31:0] ld_word;
    reg [2:0]  ld_b;                          // so byte con phai ghi (0 = ranh)
    reg [15:0] ld_widx;
    reg [15:0] wcnt;
    reg        drop, pk_bad, pkt_end;
    reg [31:0] lat_cnt, lat_reg;
    reg [15:0] rx_words;
 
    reg [11:0] rd_idx;
    reg [1:0]  ab;
    reg [23:0] asm_w;
    reg        o_fin;
    reg [31:0] m_tdata_r;
    reg        m_tvalid_r, m_tlast_r;
 
    // ------------------------------------------------------- loi tinh toan
    reg  [1:0]  h_sel;
    reg  [11:0] h_addr;
    wire        h_we   = (ld_b != 3'd0);
    wire [1:0]  bi     = 2'd0 - ld_b[1:0];    // 4->0, 3->1, 2->2, 1->3
    wire [7:0]  h_data = ld_word[bi*8 +: 8];
    wire        c_start = (state == W_START);
    wire        c_busy, c_done;
    wire signed [7:0] o_data;
    wire [11:0] o_addr = rd_idx;
 
    always @* begin
        if (ld_widx < DW_WORDS) begin
            h_sel  = 2'd1;
            h_addr = (ld_widx << 2) + bi;
        end else if (ld_widx < DW_WORDS + PW_WORDS) begin
            h_sel  = 2'd2;
            h_addr = ((ld_widx - DW_WORDS) << 2) + bi;
        end else begin
            h_sel  = 2'd0;
            h_addr = ((ld_widx - DW_WORDS - PW_WORDS) << 2) + bi;
        end
    end
 
    cnn_accelerator_baseline #(
        .IMG_W(IMG_W), .IMG_H(IMG_H), .CIN(4), .COUT(4), .Q_SHIFT(Q_SHIFT)
    ) u_core (
        .clk(aclk), .rst_n(rst_n),
        .host_we(h_we), .host_mem_sel(h_sel), .host_addr(h_addr),
        .host_wdata(h_data),
        .start(c_start), .busy(c_busy), .done(c_done),
        .ofm_raddr(o_addr), .ofm_rdata(o_data)
    );
 
    // ------------------------------------------------------------ stream in
    assign s_axis_tready = (state == W_LOAD) && (ld_b == 3'd0) && !pkt_end;
    wire   s_fire        = s_axis_tvalid & s_axis_tready;
 
    // ----------------------------------------------------------- stream out
    assign m_axis_tdata  = m_tdata_r;
    assign m_axis_tvalid = m_tvalid_r;
    assign m_axis_tlast  = m_tlast_r;
    assign m_axis_tkeep  = 4'hF;
    wire   m_fire        = m_tvalid_r & m_axis_tready;
 
    // su kien cho khoi thanh ghi
    wire ev_done  = (state == W_RUN)  && c_done;
    wire ev_err   = (state == W_LOAD) && pkt_end && (ld_b == 3'd0) && pk_bad;
    wire ev_start = (state == W_START);
 
    always @(posedge aclk) begin
        if (!rst_n) begin
            state <= W_LOAD; ld_b <= 3'd0; ld_word <= 32'd0; ld_widx <= 16'd0;
            wcnt <= 16'd0; drop <= 1'b0; pk_bad <= 1'b0; pkt_end <= 1'b0;
            rd_idx <= 12'd0; ab <= 2'd0; asm_w <= 24'd0; o_fin <= 1'b0;
            m_tvalid_r <= 1'b0; m_tlast_r <= 1'b0; m_tdata_r <= 32'd0;
            lat_cnt <= 32'd0; lat_reg <= 32'd0; rx_words <= 16'd0;
        end else begin
            if (m_fire)        m_tvalid_r <= 1'b0;
            if (ld_b != 3'd0)  ld_b <= ld_b - 3'd1;       // serializer 32 -> 4 byte
 
            case (state)
                W_LOAD: begin
                    if (s_fire) begin
                        if (!drop && wcnt < PKT_WORDS) begin
                            ld_word <= s_axis_tdata;
                            ld_widx <= wcnt;
                            ld_b    <= 3'd4;
                            wcnt    <= wcnt + 16'd1;
                        end else begin
                            drop   <= 1'b1;               // qua dai: bo di
                            pk_bad <= 1'b1;
                        end
                        if (s_axis_tlast) begin
                            pkt_end <= 1'b1;
                            if (!(wcnt == PKT_WORDS-1 && !drop)) pk_bad <= 1'b1;
                        end
                    end
                    if (pkt_end && ld_b == 3'd0) begin     // serializer da xa het
                        pkt_end <= 1'b0; wcnt <= 16'd0; drop <= 1'b0; pk_bad <= 1'b0;
                        if (!pk_bad) begin
                            rx_words <= PKT_WORDS;
                            state    <= auto_run ? W_START : W_WAITSTART;
                        end
                    end
                end
 
                W_WAITSTART: if (start_pulse) state <= W_START;
 
                W_START: begin
                    lat_cnt <= 32'd0;
                    state   <= W_RUN;
                end
 
                W_RUN: begin
                    lat_cnt <= lat_cnt + 32'd1;
                    if (c_done) begin
                        lat_reg <= lat_cnt + 32'd1;
                        rd_idx  <= 12'd0; ab <= 2'd0; o_fin <= 1'b0;
                        state   <= W_OUT;
                    end
                end
 
                W_OUT: begin
                    if (!o_fin) begin
                        if (ab != 2'd3) begin               // gom 3 byte dau
                            asm_w[ab*8 +: 8] <= o_data;
                            ab     <= ab + 2'd1;
                            rd_idx <= rd_idx + 12'd1;
                        end else if (!m_tvalid_r || m_axis_tready) begin
                            m_tdata_r  <= {o_data, asm_w};   // byte 3 -> word day du
                            m_tvalid_r <= 1'b1;
                            m_tlast_r  <= (rd_idx == OFM_BYTES-1);
                            ab         <= 2'd0;
                            if (rd_idx == OFM_BYTES-1) o_fin <= 1'b1;
                            else                       rd_idx <= rd_idx + 12'd1;
                        end
                    end
                    if (m_fire && m_tlast_r) begin           // beat cuoi da duoc nhan
                        state <= W_LOAD;
                        rd_idx <= 12'd0; ab <= 2'd0; o_fin <= 1'b0;
                    end
                end
 
                default: state <= W_LOAD;
            endcase
        end
    end
 
    // ------------------------------------------------------- AXI4-Lite slave
    wire wr_en = s_axi_awvalid & s_axi_wvalid & ~bvalid_r;
    assign s_axi_awready = wr_en;
    assign s_axi_wready  = wr_en;
    assign s_axi_bresp   = 2'b00;
    assign s_axi_bvalid  = bvalid_r;
 
    wire [3:0] waddr = s_axi_awaddr[5:2];
    wire wr_ctrl   = wr_en && (waddr == 4'd0);
    wire wr_status = wr_en && (waddr == 4'd1);
    wire wr_ier    = wr_en && (waddr == 4'd4);
    wire wr_isr    = wr_en && (waddr == 4'd5);
 
    assign s_axi_arready = s_axi_arvalid & ~rvalid_r;
    assign s_axi_rvalid  = rvalid_r;
    assign s_axi_rdata   = rdata_r;
    assign s_axi_rresp   = 2'b00;
    assign irq           = irq_r;
 
    wire [31:0] status_w = {21'd0, state, 2'd0,
                            (state == W_WAITSTART), sts_err,
                            (state == W_OUT), (state == W_LOAD),
                            sts_done, (state == W_START || state == W_RUN)};
 
    reg [31:0] rd_mux;
    always @* begin
        case (s_axi_araddr[5:2])
            4'd0:    rd_mux = {30'd0, auto_run, 1'b0};
            4'd1:    rd_mux = status_w;
            4'd2:    rd_mux = ID_VALUE;
            4'd3:    rd_mux = lat_reg;
            4'd4:    rd_mux = {30'd0, ier};
            4'd5:    rd_mux = {30'd0, isr};
            4'd6:    rd_mux = {16'd0, rx_words};
            4'd7:    rd_mux = {OFM_WORDS[15:0], PKT_WORDS[15:0]};
            default: rd_mux = 32'd0;
        endcase
    end
 
    always @(posedge aclk) begin
        if (!aresetn) begin
            auto_run <= 1'b1; start_pulse <= 1'b0; srst_cnt <= 3'd0;
            sts_done <= 1'b0; sts_err <= 1'b0; ier <= 2'b00; isr <= 2'b00;
            bvalid_r <= 1'b0; rvalid_r <= 1'b0; rdata_r <= 32'd0; irq_r <= 1'b0;
        end else begin
            // ---- ghi
            if (wr_en) bvalid_r <= 1'b1;
            else if (s_axi_bready) bvalid_r <= 1'b0;
 
            start_pulse <= wr_ctrl & s_axi_wstrb[0] & s_axi_wdata[0];
            if (wr_ctrl & s_axi_wstrb[0] & s_axi_wdata[2]) srst_cnt <= 3'd4;
            else if (srst_cnt != 3'd0)                     srst_cnt <= srst_cnt - 3'd1;
            if (wr_ctrl & s_axi_wstrb[0]) auto_run <= s_axi_wdata[1];
            if (wr_ier  & s_axi_wstrb[0]) ier <= s_axi_wdata[1:0];
 
            sts_done <= (sts_done & ~((wr_status & s_axi_wdata[1]) | ev_start)) | ev_done;
            sts_err  <= (sts_err  & ~ (wr_status & s_axi_wdata[4]))             | ev_err;
            isr[0]   <= (isr[0]   & ~ (wr_isr & s_axi_wdata[0]))                | ev_done;
            isr[1]   <= (isr[1]   & ~ (wr_isr & s_axi_wdata[1]))                | ev_err;
            irq_r    <= |(isr & ier);
 
            // ---- doc
            if (s_axi_arvalid & ~rvalid_r) begin
                rvalid_r <= 1'b1;
                rdata_r  <= rd_mux;
            end else if (s_axi_rready) rvalid_r <= 1'b0;
        end
    end
endmodule