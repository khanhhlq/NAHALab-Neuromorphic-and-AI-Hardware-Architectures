`timescale 1ns/1ps
// Simulation-first baseline CNN accelerator.
// Fixed configuration: 8x8 spatial, Cin=4, Cout=4, DW 3x3 pad=1 stride=1.
// Four MAC lanes process four DW taps per cycle (3 groups per output pixel).
// PW uses four lânes to reduce across Cin=4 in one cycle per output pixel/Cout.
// Host interface is a simple synchronous register-like interface; AXI DMA is
// intentionally out of scope until RTL behavior is verified.
module cnn_accelerator_baseline #(
    parameter IMG_W = 8,
    parameter IMG_H = 8,
    parameter CIN   = 4,
    parameter COUT  = 4,
    parameter Q_SHIFT = 3
) (
    input  wire clk,
    input  wire rst_n,

    input  wire host_we,
    input  wire [1:0] host_mem_sel, // 0=IFM, 1=DW weights, 2=PW weights
    input  wire [11:0] host_addr,
    input  wire signed [7:0] host_wdata,

    input  wire start,
    output reg  busy,
    output reg  done,

    input  wire [11:0] ofm_raddr,
    output reg  signed [7:0] ofm_rdata
);
    localparam NPIX = IMG_W * IMG_H;
    localparam IFM_SIZE = NPIX * CIN;
    localparam DW_W_SIZE = CIN * 9;
    localparam PW_W_SIZE = COUT * CIN;

    localparam S_IDLE=4'd0, S_DW_SETUP=4'd1, S_DW_MAC=4'd2,
               S_DW_STORE=4'd3, S_PW_SETUP=4'd4, S_PW_MAC=4'd5,
               S_PW_STORE=4'd6, S_DONE=4'd7;

    reg [3:0] state;

    reg signed [7:0] ifm_mem [0:IFM_SIZE-1];
    reg signed [7:0] dw_w_mem [0:DW_W_SIZE-1];
    reg signed [7:0] pw_w_mem [0:PW_W_SIZE-1];
    reg signed [7:0] dw_mem [0:IFM_SIZE-1];
    reg signed [7:0] ofm_mem [0:NPIX*COUT-1];

    integer pix_idx;
    integer ch_idx;
    integer out_ch_idx;
    integer tap_group;
    integer tap_idx;
    integer iy, ix;
    integer k, src_y, src_x, src_idx;
    integer base_idx;

    reg signed [31:0] dw_acc;
    reg signed [31:0] pw_acc;
    reg signed [31:0] mac_sum;
    reg signed [7:0] x0,x1,x2,x3,w0,w1,w2,w3;
    wire signed [31:0] lane_sum;

    // Reuse the four-lane MAC for both DW and PW.
    mac4_int8 u_mac4 (
        .x0(x0), .x1(x1), .x2(x2), .x3(x3),
        .w0(w0), .w1(w1), .w2(w2), .w3(w3),
        .sum(lane_sum)
    );

    // Round-to-nearest is intentionally not included in this baseline.
    // Arithmetic right shift, then saturate to signed INT8.
    function signed [7:0] quant_relu;
        input signed [31:0] value;
        reg signed [31:0] shifted;
        begin
            shifted = value >>> Q_SHIFT;
            if (shifted < 0)
                quant_relu = 8'sd0;          // ReLU
            else if (shifted > 127)
                quant_relu = 8'sd127;        // positive saturation
            else
                quant_relu = shifted[7:0];
        end
    endfunction

    // Synchronous host read of final OFM.
    always @* begin
        if (ofm_raddr < NPIX*COUT)
            ofm_rdata = ofm_mem[ofm_raddr];
        else
            ofm_rdata = 8'sd0;
    end

    // Input/weight loading is allowed while idle only.
    always @(posedge clk) begin
        if (rst_n && host_we && state == S_IDLE) begin
            case (host_mem_sel)
                2'd0: if (host_addr < IFM_SIZE) ifm_mem[host_addr] <= host_wdata;
                2'd1: if (host_addr < DW_W_SIZE) dw_w_mem[host_addr] <= host_wdata;
                2'd2: if (host_addr < PW_W_SIZE) pw_w_mem[host_addr] <= host_wdata;
                default: ;
            endcase
        end
    end

    // Combinational operands for the current MAC group.
    // DW: tap_group 0 => taps 0..3, 1 => 4..7, 2 => tap 8 + three zeros.
    // Out-of-range coordinates implement zero padding.
    always @* begin
        x0=0; x1=0; x2=0; x3=0;
        w0=0; w1=0; w2=0; w3=0;
        if (state == S_DW_MAC) begin
            for (k=0; k<4; k=k+1) begin
                tap_idx = tap_group*4 + k;
                src_y = (pix_idx / IMG_W) + (tap_idx / 3) - 1;
                src_x = (pix_idx % IMG_W) + (tap_idx % 3) - 1;
                src_idx = src_y*IMG_W + src_x;
                if (src_y >= 0 && src_y < IMG_H &&
                    src_x >= 0 && src_x < IMG_W && tap_idx < 9) begin
                    case (k)
                        0: begin x0=ifm_mem[src_idx*CIN+ch_idx]; w0=dw_w_mem[ch_idx*9+tap_idx]; end
                        1: begin x1=ifm_mem[src_idx*CIN+ch_idx]; w1=dw_w_mem[ch_idx*9+tap_idx]; end
                        2: begin x2=ifm_mem[src_idx*CIN+ch_idx]; w2=dw_w_mem[ch_idx*9+tap_idx]; end
                        3: begin x3=ifm_mem[src_idx*CIN+ch_idx]; w3=dw_w_mem[ch_idx*9+tap_idx]; end
                    endcase
                end else begin
                    case (k)
                        0: begin x0=0; w0=0; end
                        1: begin x1=0; w1=0; end
                        2: begin x2=0; w2=0; end
                        3: begin x3=0; w3=0; end
                    endcase
                end
            end
        end else if (state == S_PW_MAC) begin
            // One output pixel and output channel; four lanes cover all Cin=4.
            x0=dw_mem[pix_idx*CIN+0]; x1=dw_mem[pix_idx*CIN+1];
            x2=dw_mem[pix_idx*CIN+2]; x3=dw_mem[pix_idx*CIN+3];
            w0=pw_w_mem[out_ch_idx*CIN+0]; w1=pw_w_mem[out_ch_idx*CIN+1];
            w2=pw_w_mem[out_ch_idx*CIN+2]; w3=pw_w_mem[out_ch_idx*CIN+3];
        end
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            state <= S_IDLE;
            busy <= 1'b0;
            done <= 1'b0;
            pix_idx <= 0;
            ch_idx <= 0;
            out_ch_idx <= 0;
            tap_group <= 0;
            dw_acc <= 0;
            pw_acc <= 0;
            mac_sum <= 0;
        end else begin
            done <= 1'b0;
            case (state)
                S_IDLE: begin
                    busy <= 1'b0;
                    if (start) begin
                        busy <= 1'b1;
                        pix_idx <= 0;
                        ch_idx <= 0;
                        tap_group <= 0;
                        dw_acc <= 0;
                        state <= S_DW_SETUP;
                    end
                end
                S_DW_SETUP: begin
                    // Each output pixel/channel uses 3 groups of four MAC lanes.
                    tap_group <= 0;
                    dw_acc <= 0;
                    state <= S_DW_MAC;
                end
                S_DW_MAC: begin
                    mac_sum <= lane_sum;
                    dw_acc <= dw_acc + lane_sum;
                    if (tap_group == 2) begin
                        state <= S_DW_STORE;
                    end else begin
                        tap_group <= tap_group + 1;
                    end
                end
                S_DW_STORE: begin
                    dw_mem[pix_idx*CIN+ch_idx] <= quant_relu(dw_acc);
                    if (ch_idx == CIN-1) begin
                        ch_idx <= 0;
                        if (pix_idx == NPIX-1) begin
                            pix_idx <= 0;
                            out_ch_idx <= 0;
                            state <= S_PW_SETUP;
                        end else begin
                            pix_idx <= pix_idx + 1;
                            state <= S_DW_SETUP;
                        end
                    end else begin
                        ch_idx <= ch_idx + 1;
                        state <= S_DW_SETUP;
                    end
                end
                S_PW_SETUP: begin
                    pw_acc <= 0;
                    state <= S_PW_MAC;
                end
                S_PW_MAC: begin
                    pw_acc <= lane_sum;
                    state <= S_PW_STORE;
                end
                S_PW_STORE: begin
                    ofm_mem[pix_idx*COUT+out_ch_idx] <= quant_relu(pw_acc);
                    if (out_ch_idx == COUT-1) begin
                        out_ch_idx <= 0;
                        if (pix_idx == NPIX-1) begin
                            state <= S_DONE;
                        end else begin
                            pix_idx <= pix_idx + 1;
                            state <= S_PW_SETUP;
                        end
                    end else begin
                        out_ch_idx <= out_ch_idx + 1;
                        state <= S_PW_SETUP;
                    end
                end
                S_DONE: begin
                    busy <= 1'b0;
                    done <= 1'b1;
                    state <= S_IDLE;
                end
                default: state <= S_IDLE;
            endcase
        end
    end
endmodule
