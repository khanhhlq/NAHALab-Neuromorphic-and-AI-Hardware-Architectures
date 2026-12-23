`timescale 1ns / 1ps
module gemm_axi_wrapper #(
    parameter integer C_S_AXI_DATA_WIDTH = 32,
    parameter integer C_S_AXI_ADDR_WIDTH = 5
)
(
    input  wire                              clk,
    input  wire                              rst_n,
 
    // ------------------- AXI4-LITE SLAVE (dieu khien) -------------------
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]     s_axi_awaddr,
    input  wire                              s_axi_awvalid,
    output wire                              s_axi_awready,
 
    input  wire [C_S_AXI_DATA_WIDTH-1:0]     s_axi_wdata,
    input  wire [(C_S_AXI_DATA_WIDTH/8)-1:0] s_axi_wstrb,
    input  wire                              s_axi_wvalid,
    output wire                              s_axi_wready,
 
    output wire [1:0]                        s_axi_bresp,
    output wire                              s_axi_bvalid,
    input  wire                              s_axi_bready,
 
    input  wire [C_S_AXI_ADDR_WIDTH-1:0]     s_axi_araddr,
    input  wire                              s_axi_arvalid,
    output wire                              s_axi_arready,
 
    output wire [C_S_AXI_DATA_WIDTH-1:0]     s_axi_rdata,
    output wire [1:0]                        s_axi_rresp,
    output wire                              s_axi_rvalid,
    input  wire                              s_axi_rready,
 
    // ------------------- AXI4-STREAM SLAVE (nap A roi B) -------------------
    input  wire signed [7:0]                 s_axis_tdata,
    input  wire                              s_axis_tvalid,
    output wire                              s_axis_tready,
    input  wire                              s_axis_tlast,
 
    // ------------------- AXI4-STREAM MASTER (xuat C) -------------------
    output wire signed [31:0]                m_axis_tdata,
    output wire                              m_axis_tvalid,
    input  wire                              m_axis_tready,
    output wire                              m_axis_tlast
);
 
    //=========================================================================
    // 1. KHOI GEMM LOI (khong doi, tai su dung nguyen ban)
    //=========================================================================
    wire                busy, done, start;
    wire                wr_a_en, wr_b_en;
    wire [6:0]          wr_addr_a, wr_addr_b;
    wire signed [7:0]   wr_data_a, wr_data_b;
    wire [2:0]          rd_row;
    wire signed [31:0]  c_out0, c_out1, c_out2, c_out3;
    wire signed [31:0]  c_out4, c_out5, c_out6, c_out7;
 
    gemm_accelerator_top u_gemm_core (
        .clk        (clk),
        .rst_n      (rst_n),
        .wr_a_en    (wr_a_en),
        .wr_addr_a  (wr_addr_a),
        .wr_data_a  (wr_data_a),
        .wr_b_en    (wr_b_en),
        .wr_addr_b  (wr_addr_b),
        .wr_data_b  (wr_data_b),
        .start      (start),
        .busy       (busy),
        .done       (done),
        .rd_row     (rd_row),
        .c_out0     (c_out0), .c_out1 (c_out1),
        .c_out2     (c_out2), .c_out3 (c_out3),
        .c_out4     (c_out4), .c_out5 (c_out5),
        .c_out6     (c_out6), .c_out7 (c_out7)
    );
 
    //=========================================================================
    // 2. AXI4-LITE SLAVE - CTRL_REG / STATUS_REG (mau chuan Xilinx, rut gon)
    //=========================================================================
    reg                             axi_awready, axi_wready;
    reg  [C_S_AXI_ADDR_WIDTH-1:0]   axi_awaddr;
    reg                             axi_bvalid;
    reg  [1:0]                      axi_bresp;
    reg                             axi_arready;
    reg  [C_S_AXI_ADDR_WIDTH-1:0]   axi_araddr;
    reg                             axi_rvalid;
    reg  [1:0]                      axi_rresp;
    reg  [C_S_AXI_DATA_WIDTH-1:0]   axi_rdata;
 
    reg                             start_reg;   // CTRL_REG bit0
 
    // ---- Write address channel ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            axi_awready <= 1'b0;
        else if (~axi_awready && s_axi_awvalid && s_axi_wvalid)
            axi_awready <= 1'b1;
        else
            axi_awready <= 1'b0;
    end
 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            axi_awaddr <= {C_S_AXI_ADDR_WIDTH{1'b0}};
        else if (~axi_awready && s_axi_awvalid && s_axi_wvalid)
            axi_awaddr <= s_axi_awaddr;
    end
 
    // ---- Write data channel ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            axi_wready <= 1'b0;
        else if (~axi_wready && s_axi_wvalid && s_axi_awvalid)
            axi_wready <= 1'b1;
        else
            axi_wready <= 1'b0;
    end
 
    // ---- Thanh ghi CTRL_REG (chi co bit START duoc dung) ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            start_reg <= 1'b0;
        else if (axi_awready && s_axi_awvalid && axi_wready && s_axi_wvalid) begin
            case (axi_awaddr[4:2])
                3'h0: if (s_axi_wstrb[0]) start_reg <= s_axi_wdata[0];
                default: ; // STATUS_REG (0x04) la read-only, bo qua ghi
            endcase
        end
    end
 
    // ---- Write response channel ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            axi_bvalid <= 1'b0;
            axi_bresp  <= 2'b00;
        end
        else if (axi_awready && s_axi_awvalid && axi_wready && s_axi_wvalid && ~axi_bvalid) begin
            axi_bvalid <= 1'b1;
            axi_bresp  <= 2'b00; // OKAY
        end
        else if (s_axi_bready && axi_bvalid) begin
            axi_bvalid <= 1'b0;
        end
    end
 
    // ---- Read address channel ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            axi_arready <= 1'b0;
            axi_araddr  <= {C_S_AXI_ADDR_WIDTH{1'b0}};
        end
        else if (~axi_arready && s_axi_arvalid) begin
            axi_arready <= 1'b1;
            axi_araddr  <= s_axi_araddr;
        end
        else begin
            axi_arready <= 1'b0;
        end
    end
 
    // ---- Read data channel ----
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            axi_rvalid <= 1'b0;
            axi_rresp  <= 2'b00;
        end
        else if (axi_arready && s_axi_arvalid && ~axi_rvalid) begin
            axi_rvalid <= 1'b1;
            axi_rresp  <= 2'b00; // OKAY
        end
        else if (axi_rvalid && s_axi_rready) begin
            axi_rvalid <= 1'b0;
        end
    end
 
    always @(*) begin
        case (axi_araddr[4:2])
            3'h0: axi_rdata = {{(C_S_AXI_DATA_WIDTH-1){1'b0}}, start_reg};
            3'h1: axi_rdata = {{(C_S_AXI_DATA_WIDTH-2){1'b0}}, done, busy};
            default: axi_rdata = {C_S_AXI_DATA_WIDTH{1'b0}};
        endcase
    end
 
    assign s_axi_awready = axi_awready;
    assign s_axi_wready  = axi_wready;
    assign s_axi_bresp   = axi_bresp;
    assign s_axi_bvalid  = axi_bvalid;
    assign s_axi_arready = axi_arready;
    assign s_axi_rdata   = axi_rdata;
    assign s_axi_rresp   = axi_rresp;
    assign s_axi_rvalid  = axi_rvalid;
 
    assign start = start_reg;
 
    //=========================================================================
    // 3. AXI4-STREAM SLAVE - nap 128 byte A roi 128 byte B (tong 256 beat)
    //    tready = 0 trong luc dang busy de tranh ghi de RAM khi dang tinh
    //=========================================================================
    reg [8:0] cnt_in; // 0..255
 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt_in <= 9'd0;
        else if (s_axis_tvalid && s_axis_tready) begin
            if (cnt_in == 9'd255 || s_axis_tlast)
                cnt_in <= 9'd0;
            else
                cnt_in <= cnt_in + 9'd1;
        end
    end
 
    assign s_axis_tready = ~busy;
 
    assign wr_a_en   = s_axis_tvalid && s_axis_tready && (cnt_in <  9'd128);
    assign wr_b_en   = s_axis_tvalid && s_axis_tready && (cnt_in >= 9'd128);
    assign wr_addr_a = cnt_in[6:0];
    assign wr_addr_b = (cnt_in - 9'd128);
    assign wr_data_a = s_axis_tdata;
    assign wr_data_b = s_axis_tdata;
 
    //=========================================================================
    // 4. AXI4-STREAM MASTER - xuat 8 hang x 8 cot (64 tu int32) sau khi DONE
    //    tu dong bat dau khi thay DONE chuyen 0->1 (dung 1 lan / 1 lan chay)
    //=========================================================================
    reg        done_d;
    reg        streaming;
    reg [2:0]  row_cnt, col_cnt;
 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) done_d <= 1'b0;
        else        done_d <= done;
    end
    wire done_rise = done & ~done_d;
 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            streaming <= 1'b0;
            row_cnt   <= 3'd0;
            col_cnt   <= 3'd0;
        end
        else if (done_rise && !streaming) begin
            streaming <= 1'b1;
            row_cnt   <= 3'd0;
            col_cnt   <= 3'd0;
        end
        else if (streaming && m_axis_tvalid && m_axis_tready) begin
            if (col_cnt == 3'd7) begin
                col_cnt <= 3'd0;
                if (row_cnt == 3'd7) begin
                    streaming <= 1'b0;
                    row_cnt   <= 3'd0;
                end
                else begin
                    row_cnt <= row_cnt + 3'd1;
                end
            end
            else begin
                col_cnt <= col_cnt + 3'd1;
            end
        end
    end
 
    assign rd_row       = row_cnt;
    assign m_axis_tvalid = streaming;
    assign m_axis_tlast  = streaming && (row_cnt == 3'd7) && (col_cnt == 3'd7);
 
    reg signed [31:0] c_mux;
    always @(*) begin
        case (col_cnt)
            3'd0: c_mux = c_out0;
            3'd1: c_mux = c_out1;
            3'd2: c_mux = c_out2;
            3'd3: c_mux = c_out3;
            3'd4: c_mux = c_out4;
            3'd5: c_mux = c_out5;
            3'd6: c_mux = c_out6;
            3'd7: c_mux = c_out7;
            default: c_mux = 32'sd0;
        endcase
    end
    assign m_axis_tdata = c_mux;
 
endmodule