`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module conv2d_accel #(
    parameter DATA_WIDTH  = 32,
    parameter IMG_W       = 5,    
    parameter IMG_H       = 5,   
    parameter KERNEL_SIZE = 3    
)(
    input  wire                  clk,
    input  wire                  rst_n,
    // AXI4-Stream Slave Interface (Nhận Weights + Image từ DMA)
    input  wire [DATA_WIDTH-1:0] s_axis_tdata,
    input  wire                  s_axis_tvalid,
    output wire                  s_axis_tready,
    input  wire                  s_axis_tlast,
    // AXI4-Stream Master Interface (Đẩy kết quả về DMA)
    output wire [DATA_WIDTH-1:0] m_axis_tdata,
    output reg                   m_axis_tvalid,
    input  wire                  m_axis_tready,
    output reg                   m_axis_tlast
);
    localparam NUM_WEIGHTS = KERNEL_SIZE * KERNEL_SIZE;        
    localparam NUM_PIXELS  = IMG_W * IMG_H;                       
    localparam OUT_W       = IMG_W - KERNEL_SIZE + 1;             
    localparam OUT_H       = IMG_H - KERNEL_SIZE + 1;             
    // FSM States
    localparam S_RX_WEIGHTS = 2'b00;
    localparam S_RX_IMAGE   = 2'b01;
    localparam S_COMPUTE_TX = 2'b10;
    reg [1:0] state;
    // Internal Buffers
    reg signed [DATA_WIDTH-1:0] weights [0:NUM_WEIGHTS-1];
    reg signed [DATA_WIDTH-1:0] image   [0:NUM_PIXELS-1];
    // Counters
    reg [$clog2(NUM_PIXELS)-1:0] rx_cnt;
    reg [$clog2(OUT_W):0]        out_x;
    reg [$clog2(OUT_H):0]        out_y;
    // Ready handshake
    assign s_axis_tready = (state == S_RX_WEIGHTS) || (state == S_RX_IMAGE);
    // Tính Conv2D tổ hợp (Combinational)
    reg signed [DATA_WIDTH-1:0] conv_sum;
    integer ky, kx;
    always @(*) begin
        conv_sum = 0;
        for (ky = 0; ky < KERNEL_SIZE; ky = ky + 1) begin
            for (kx = 0; kx < KERNEL_SIZE; kx = kx + 1) begin
                conv_sum = conv_sum + image[(out_y + ky)*IMG_W + (out_x + kx)] * weights[ky*KERNEL_SIZE + kx];
            end
        end
    end
    // Gán dữ liệu đầu ra trực tiếp từ conv_sum
    assign m_axis_tdata = conv_sum;
    // FSM Control
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= S_RX_WEIGHTS;
            rx_cnt        <= 0;
            out_x         <= 0;
            out_y         <= 0;
            m_axis_tvalid <= 1'b0;
            m_axis_tlast  <= 1'b0;
        end else begin
            case (state)
                S_RX_WEIGHTS: begin
                    m_axis_tvalid <= 1'b0;
                    m_axis_tlast  <= 1'b0;
                    if (s_axis_tvalid && s_axis_tready) begin
                        weights[rx_cnt] <= s_axis_tdata;
                        if (rx_cnt == NUM_WEIGHTS - 1) begin
                            rx_cnt <= 0;
                            state  <= S_RX_IMAGE;
                        end else begin
                            rx_cnt <= rx_cnt + 1;
                        end
                    end
                end
                S_RX_IMAGE: begin
                    if (s_axis_tvalid && s_axis_tready) begin
                        image[rx_cnt] <= s_axis_tdata;
                        if (rx_cnt == NUM_PIXELS - 1) begin
                            rx_cnt        <= 0;
                            state         <= S_COMPUTE_TX;
                            out_x         <= 0;
                            out_y         <= 0;
                            m_axis_tvalid <= 1'b1;
                            m_axis_tlast  <= (OUT_H == 1 && OUT_W == 1);
                        end else begin
                            rx_cnt <= rx_cnt + 1;
                        end
                    end
                end
                S_COMPUTE_TX: begin
                    m_axis_tvalid <= 1'b1; 
                    m_axis_tlast  <= (out_y == OUT_H - 1) && (out_x == OUT_W - 1);

                    if (m_axis_tready && m_axis_tvalid) begin
                        if (out_x == OUT_W - 1) begin
                            out_x <= 0;
                            if (out_y == OUT_H - 1) begin
                                out_y         <= 0;
                                m_axis_tvalid <= 1'b0;
                                m_axis_tlast  <= 1'b0;
                                state         <= S_RX_WEIGHTS;
                            end else begin
                                out_y <= out_y + 1;
                            end
                        end else begin
                            out_x <= out_x + 1;
                        end
                    end
                end
                default: state <= S_RX_WEIGHTS;
            endcase
        end
    end
endmodule