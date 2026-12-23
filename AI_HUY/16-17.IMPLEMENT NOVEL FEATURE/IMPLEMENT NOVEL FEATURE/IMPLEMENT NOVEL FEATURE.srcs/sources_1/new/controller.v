`timescale 1ns/1ps
//==============================================================================
// controller : FSM  IDLE -> LOAD_BUFF -> EXEC_DW -> EXEC_PW -> WRITEBACK -> DONE
//
//  LOAD_BUFF : nap (IMG_W+2) pixel dau vao line_buffer (1 pixel/chu ky).
//  EXEC_DW   : moi pixel tam = 4 chu ky (ph=0..3 = kenh 0..3, 9 MAC/chu ky);
//              cuoi buoc (ph=3) dich them 1 pixel moi vao line_buffer.
//              Doc BRAM bank0 (ping), ket qua DW ghi vao bank1 (pong).
//  EXEC_PW   : moi pixel = 2 chu ky (ph=0,1 = cap kenh ra {0,1},{2,3}).
//              Doc bank1, ket qua ghi vao bank0.  (2 chu ky mo dau de nap pixel 0)
//  WRITEBACK : cho pipeline PE->quant->ghi BRAM xa het (DRAIN chu ky).
//  DONE      : xung done 1 chu ky (giong baseline), ket qua nam o bank0.
//
//  Doc BRAM dong bo: dia chi (reg) o chu ky k -> du lieu o chu ky k+1.
//  Do dich pixel vao line_buffer tre them 1 chu ky (v1->v2), tong 2 chu ky.
//==============================================================================
module controller #(
    parameter IMG_W = 8,
    parameter IMG_H = 8,
    parameter AW    = 6,
    parameter DRAIN = 4
) (
    input  wire            clk,
    input  wire            rst_n,
    input  wire            start,
    output reg             busy,
    output reg             done,
    output wire            idle,
    // line buffer / BRAM doc
    output reg             lb_clear,
    output reg  [AW-1:0]   rd0_addr,   // bank0 (nguon DW)
    output reg  [AW-1:0]   rd1_addr,   // bank1 (nguon PW)
    output wire            sh_en,      // dich 1 pixel vao line_buffer
    output wire            sh_zero,    // pixel dich vao = 0 (flush)
    // dieu khien PE
    output wire            mode_sel,   // 0 = DW, 1 = PW
    output wire            op_valid,
    output wire [1:0]      ph_sel,
    output wire [AW-1:0]   pix_idx,
    output wire [2:0]      state_o
);
    localparam NPIX = IMG_W * IMG_H;
 
    localparam [2:0] S_IDLE   = 3'd0,
                     S_LOAD   = 3'd1,   // LOAD_BUFF
                     S_DW     = 3'd2,   // EXEC_DW
                     S_PW     = 3'd3,   // EXEC_PW
                     S_WB     = 3'd4,   // WRITEBACK
                     S_DONE   = 3'd5;
 
    reg [2:0]    state;
    reg [15:0]   lc;
    reg [1:0]    ph;
    reg [AW-1:0] pix;
    reg [1:0]    pre;
    reg [3:0]    wbc;
    reg          v1, v2, z1, z2;
    integer      nidx;
 
    assign idle     = (state == S_IDLE);
    assign state_o  = state;
    assign sh_en    = v2;
    assign sh_zero  = z2;
    assign mode_sel = (state == S_PW);
    assign op_valid = (state == S_DW) || ((state == S_PW) && (pre == 2'd2));
    assign ph_sel   = ph;
    assign pix_idx  = pix;
 
    always @(posedge clk) begin
        if (!rst_n) begin
            state <= S_IDLE; busy <= 1'b0; done <= 1'b0; lb_clear <= 1'b0;
            lc <= 0; ph <= 0; pix <= 0; pre <= 0; wbc <= 0;
            v1 <= 1'b0; v2 <= 1'b0; z1 <= 1'b0; z2 <= 1'b0;
            rd0_addr <= 0; rd1_addr <= 0;
        end else begin
            done     <= 1'b0;
            lb_clear <= 1'b0;
            v2 <= v1;  z2 <= z1;          // pipeline pixel: addr -> rdata -> line_buffer
            v1 <= 1'b0; z1 <= 1'b0;
 
            case (state)
                S_IDLE: begin
                    busy <= 1'b0;
                    if (start) begin
                        busy     <= 1'b1;
                        lb_clear <= 1'b1;
                        lc       <= 0;
                        state    <= S_LOAD;
                    end
                end
 
                S_LOAD: begin
                    lc <= lc + 1'b1;
                    if (lc <= IMG_W + 1) begin          // doc pixel 0 .. IMG_W+1
                        rd0_addr <= lc[AW-1:0];
                        v1       <= 1'b1;
                    end
                    if (lc == IMG_W + 3) begin          // lan dich cuoi xong
                        state <= S_DW;
                        ph    <= 0;
                        pix   <= 0;
                    end
                end
 
                S_DW: begin
                    ph <= ph + 1'b1;
                    // ph==1: doc truoc pixel (c + IMG_W + 2) cho buoc ke tiep
                    if (ph == 2'd1 && pix != NPIX-1) begin
                        nidx = pix + IMG_W + 2;
                        v1   <= 1'b1;
                        if (nidx < NPIX) begin rd0_addr <= nidx[AW-1:0]; z1 <= 1'b0; end
                        else             begin rd0_addr <= 0;            z1 <= 1'b1; end
                    end
                    if (ph == 2'd3) begin
                        if (pix == NPIX-1) begin
                            state <= S_PW;
                            pix   <= 0;
                            ph    <= 0;
                            pre   <= 0;
                        end else
                            pix <= pix + 1'b1;
                    end
                end
 
                S_PW: begin
                    if (pre == 2'd0) begin
                        rd1_addr <= 0;                  // doc pixel 0 cua bank1
                        pre      <= 2'd1;
                    end else if (pre == 2'd1) begin
                        pre      <= 2'd2;
                    end else begin
                        if (ph[0] == 1'b0 && pix != NPIX-1)
                            rd1_addr <= pix + 1'b1;     // doc truoc pixel ke tiep
                        ph <= {1'b0, ~ph[0]};
                        if (ph[0] == 1'b1) begin
                            if (pix == NPIX-1) begin
                                state <= S_WB;
                                wbc   <= 0;
                            end else
                                pix <= pix + 1'b1;
                        end
                    end
                end
 
                S_WB: begin
                    wbc <= wbc + 1'b1;
                    if (wbc == DRAIN-1) state <= S_DONE;
                end
 
                S_DONE: begin
                    busy  <= 1'b0;
                    done  <= 1'b1;
                    state <= S_IDLE;
                end
 
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
 