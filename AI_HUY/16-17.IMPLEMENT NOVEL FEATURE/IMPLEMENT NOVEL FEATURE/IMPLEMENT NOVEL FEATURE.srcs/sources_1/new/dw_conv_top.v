`timescale 1ns/1ps
//==============================================================================
// dw_conv_top : bo tang toc DW3x3 + PW1x1 (kien truc tang toc)
// Giao dien chan-tuong-thich voi cnn_accelerator_baseline (cung testbench).
//
//   host_mem_sel: 0 = IFM (byte addr = pix*4+ch), 1 = trong so DW, 2 = trong so PW
//   Ghi host chi hop le khi IDLE.  OFM doc bang ofm_raddr (to hop), hop le khi done.
//
//   Ping-Pong:  bank0(ping) --DW--> bank1(pong) --PW--> bank0(ping)
//   => IFM trong bank0 bi ghi de boi OFM: nap lai IFM truoc moi lan chay.
//==============================================================================
module dw_conv_top #(
    parameter IMG_W     = 8,
    parameter IMG_H     = 8,
    parameter CIN       = 4,
    parameter COUT      = 4,
    parameter Q_SHIFT   = 7,
    parameter USE_SCALE = 0,
    parameter [15:0] SCALE = 16'd1
) (
    input  wire clk,
    input  wire rst_n,
 
    input  wire host_we,
    input  wire [1:0] host_mem_sel,
    input  wire [11:0] host_addr,
    input  wire signed [7:0] host_wdata,
 
    input  wire start,
    output wire busy,
    output wire done,
 
    input  wire [11:0] ofm_raddr,
    output reg  signed [7:0] ofm_rdata
);
    function integer clog2;
        input integer v;
        integer t;
        begin
            t = v - 1; clog2 = 0;
            while (t > 0) begin clog2 = clog2 + 1; t = t >> 1; end
        end
    endfunction
 
    localparam NPIX     = IMG_W * IMG_H;
    localparam AW       = clog2(NPIX);
    localparam IFM_SIZE = NPIX * CIN;
    localparam DW_SIZE  = CIN * 9;
    localparam PW_SIZE  = COUT * CIN;
    localparam OFM_SIZE = NPIX * COUT;
    localparam DATA_W   = 8 * CIN;          // 32
    localparam TAG_W    = AW + 3;           // {mode, sel[1:0], addr}
 
    initial begin
        if (CIN != 4 || COUT != 4) begin
            $display("dw_conv_top: ERROR - chi ho tro CIN=COUT=4");
            $finish;
        end
    end
 
    // ------------------------------------------------------------------ ctrl
    wire              idle, lb_clear, sh_en, sh_zero, mode_sel, op_valid;
    wire [1:0]        ph_sel;
    wire [AW-1:0]     pix_idx, rd0_addr, rd1_addr;
    wire [2:0]        state_o;
 
    controller #(.IMG_W(IMG_W), .IMG_H(IMG_H), .AW(AW), .DRAIN(4)) u_ctrl (
        .clk(clk), .rst_n(rst_n), .start(start),
        .busy(busy), .done(done), .idle(idle),
        .lb_clear(lb_clear), .rd0_addr(rd0_addr), .rd1_addr(rd1_addr),
        .sh_en(sh_en), .sh_zero(sh_zero),
        .mode_sel(mode_sel), .op_valid(op_valid),
        .ph_sel(ph_sel), .pix_idx(pix_idx), .state_o(state_o)
    );
 
    // --------------------------------------------------------------- weights
    reg signed [7:0] dw_w [0:DW_SIZE-1];
    reg signed [7:0] pw_w [0:PW_SIZE-1];
 
    always @(posedge clk) begin
        if (rst_n && host_we && idle) begin
            case (host_mem_sel)
                2'd1: if (host_addr < DW_SIZE) dw_w[host_addr] <= host_wdata;
                2'd2: if (host_addr < PW_SIZE) pw_w[host_addr] <= host_wdata;
                default: ;
            endcase
        end
    end
 
    // ------------------------------------------------------- ping-pong banks
    wire [31:0]   rdata0, rdata1, hdata0, hdata1;
    wire [3:0]    we0, we1;
    wire [AW-1:0] wa0, wa1;
    wire [31:0]   wd0, wd1;
 
    // ghi tu pipeline (sau quant)
    wire              q_valid;
    wire [TAG_W-1:0]  q_tag;
    wire signed [7:0] q_d0, q_d1;
    wire              wr_mode = q_tag[TAG_W-1];
    wire [1:0]        wr_sel  = q_tag[AW+1:AW];
    wire [AW-1:0]     wr_addr = q_tag[AW-1:0];
 
    wire [3:0]  wr_we4 = !q_valid ? 4'b0000 :
                         wr_mode  ? (wr_sel[0] ? 4'b1100 : 4'b0011)
                                  : (4'b0001 << wr_sel);
    wire [31:0] wr_dat = wr_mode ? {q_d1, q_d0, q_d1, q_d0}
                                 : {4{q_d0}};
 
    // host ghi IFM vao bank0 khi IDLE
    wire        h_ifm = host_we && idle && rst_n && (host_mem_sel == 2'd0) &&
                        (host_addr < IFM_SIZE);
    wire [3:0]  h_we4 = h_ifm ? (4'b0001 << host_addr[1:0]) : 4'b0000;
 
    assign we0 = idle ? h_we4 : (wr_mode ? wr_we4 : 4'b0000);
    assign wa0 = idle ? host_addr[AW+1:2] : wr_addr;
    assign wd0 = idle ? {4{host_wdata}} : wr_dat;
 
    assign we1 = (!wr_mode) ? wr_we4 : 4'b0000;     // DW -> bank1
    assign wa1 = wr_addr;
    assign wd1 = wr_dat;
 
    pp_bram #(.DEPTH(NPIX), .AW(AW)) u_bank0 (
        .clk(clk), .we(we0), .waddr(wa0), .wdata(wd0),
        .raddr(rd0_addr), .rdata(rdata0),
        .haddr(ofm_raddr[AW+1:2]), .hdata(hdata0));
 
    pp_bram #(.DEPTH(NPIX), .AW(AW)) u_bank1 (
        .clk(clk), .we(we1), .waddr(wa1), .wdata(wd1),
        .raddr(rd1_addr), .rdata(rdata1),
        .haddr({AW{1'b0}}), .hdata(hdata1));
 
    // ----------------------------------------------------------- line buffer
    wire [9*DATA_W-1:0] win;
    wire                win_valid;
 
    line_buffer #(.IMG_W(IMG_W), .IMG_H(IMG_H), .DATA_W(DATA_W)) u_lb (
        .clk(clk), .rst_n(rst_n), .clear(lb_clear), .en(sh_en),
        .din(sh_zero ? {DATA_W{1'b0}} : rdata0),
        .win(win), .win_valid(win_valid));
 
    // ------------------------------------------------------ operand selection
    reg [71:0] x_flat, w_flat;
    integer    n;
    always @* begin
        x_flat = 72'd0;
        w_flat = 72'd0;
        if (mode_sel) begin                      // PW: 2 kenh ra x 4 kenh vao
            for (n = 0; n < 4; n = n + 1) begin
                x_flat[n*8 +: 8]       = rdata1[n*8 +: 8];
                w_flat[n*8 +: 8]       = pw_w[(2*ph_sel[0])*4 + n];
                w_flat[(n+4)*8 +: 8]   = pw_w[(2*ph_sel[0]+1)*4 + n];
            end
        end else begin                           // DW: 9 tap cua kenh ph_sel
            for (n = 0; n < 9; n = n + 1) begin
                x_flat[n*8 +: 8] = win[n*DATA_W + ph_sel*8 +: 8];
                w_flat[n*8 +: 8] = dw_w[ph_sel*9 + n];
            end
        end
    end
 
    // -------------------------------------------------------------- PE + quant
    wire                    pe_valid;
    wire [TAG_W-1:0]        pe_tag;
    wire signed [31:0]      pe_s0, pe_s1;
 
    pe_array #(.TAG_W(TAG_W)) u_pe (
        .clk(clk), .rst_n(rst_n), .mode_sel(mode_sel),
        .in_valid(op_valid), .in_tag({mode_sel, ph_sel, pix_idx}),
        .x_flat(x_flat), .w_flat(w_flat),
        .out_valid(pe_valid), .out_tag(pe_tag), .sum0(pe_s0), .sum1(pe_s1));
 
    wire q1_valid_unused;
    wire [TAG_W-1:0] q1_tag_unused;
 
    quant_relu #(.Q_SHIFT(Q_SHIFT), .USE_SCALE(USE_SCALE), .TAG_W(TAG_W)) u_q0 (
        .clk(clk), .rst_n(rst_n), .in_valid(pe_valid), .in_tag(pe_tag),
        .din(pe_s0), .scale(SCALE),
        .out_valid(q_valid), .out_tag(q_tag), .dout(q_d0));
 
    quant_relu #(.Q_SHIFT(Q_SHIFT), .USE_SCALE(USE_SCALE), .TAG_W(TAG_W)) u_q1 (
        .clk(clk), .rst_n(rst_n), .in_valid(pe_valid), .in_tag(pe_tag),
        .din(pe_s1), .scale(SCALE),
        .out_valid(q1_valid_unused), .out_tag(q1_tag_unused), .dout(q_d1));
 
    // ------------------------------------------------------------ OFM readback
    always @* begin
        if (ofm_raddr < OFM_SIZE) begin
            case (ofm_raddr[1:0])
                2'd0: ofm_rdata = hdata0[ 7: 0];
                2'd1: ofm_rdata = hdata0[15: 8];
                2'd2: ofm_rdata = hdata0[23:16];
                default: ofm_rdata = hdata0[31:24];
            endcase
        end else
            ofm_rdata = 8'sd0;
    end
endmodule