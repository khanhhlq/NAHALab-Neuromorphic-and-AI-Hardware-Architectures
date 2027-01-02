`timescale 1ns/1ps
module axis_conv2d (
    input wire aclk, aresetn,
    input wire [63:0] s_axis_tdata,
    input wire [7:0] s_axis_tkeep,
    input wire s_axis_tvalid, s_axis_tlast,
    output wire s_axis_tready,
    output wire [63:0] m_axis_tdata,
    output wire [7:0] m_axis_tkeep,
    output wire m_axis_tvalid, m_axis_tlast,
    input wire m_axis_tready
);
    // Mode 0/1: Conv1 (4/2 kenh). Mode 2: Conv2 (4 kenh).
    localparam HEADER=0, RX=1, START=2, WAIT_DONE=3, TX=4, DROP=5;
    reg [2:0] state;
    reg conv2, two_channels;
    reg [7:0] word_idx;
    reg [10:0] beat;
    wire done;

    // Mot tu AXI gom 8 byte. Conv1 co 4 byte dem cuoi goi.
    wire [7:0] image_words = conv2 ? 1176/8 : 784/8;
    wire in_image = word_idx < image_words;
    wire last_word = word_idx == (conv2 ? 222-1 : 111-1);
    wire packet_ok = s_axis_tkeep==8'hff && s_axis_tlast==last_word;
    wire write_en = state==RX && s_axis_tvalid && packet_ok && aresetn;

    assign s_axis_tready = aresetn && (state==HEADER || state==RX || state==DROP);
    assign m_axis_tvalid = aresetn && state==TX;
    assign m_axis_tkeep = 8'hff;
    assign m_axis_tlast = m_axis_tvalid && beat==(conv2 ? 199 : two_channels ? 783 : 1567);

    // BRAM doc tre mot nhip. Chi doc tu ke tiep khi DMA da nhan tu hien tai.
    wire advance = m_axis_tvalid && m_axis_tready && !m_axis_tlast;
    wire [10:0] fetch = beat + advance;
    conv2d_top u_conv2d (
        .clk(aclk), .rst(!aresetn), .start(state==START), .conv2(conv2),
        .input_we(write_en && in_image), .weight_we(write_en && !in_image),
        .word_addr(in_image ? word_idx : word_idx-image_words),
        .word_data(s_axis_tdata),
        .read_pos(two_channels ? fetch[9:0] : fetch[10:1]),
        .read_high(!two_channels && fetch[0]),
        .output_data(m_axis_tdata), .done(done)
    );

    always @(posedge aclk) begin
        if(!aresetn) begin
            state<=HEADER; word_idx<=0; beat<=0; conv2<=0; two_channels<=0;
        end else case(state)
            HEADER: if(s_axis_tvalid) begin
                word_idx<=0; beat<=0;
                conv2<=s_axis_tdata==2;
                two_channels<=s_axis_tdata==1;
                if(s_axis_tlast) state<=HEADER;
                else if(s_axis_tkeep!=8'hff || s_axis_tdata>2) state<=DROP;
                else state<=RX;
            end
            RX: if(s_axis_tvalid) begin
                if(!packet_ok) state<=s_axis_tlast ? HEADER : DROP;
                else if(last_word) state<=START;
                else word_idx<=word_idx+1;
            end
            DROP: if(s_axis_tvalid && s_axis_tlast) state<=HEADER;
            START: state<=WAIT_DONE;
            WAIT_DONE: if(done) state<=TX;
            TX: if(m_axis_tready) begin
                if(m_axis_tlast) state<=HEADER;
                else beat<=fetch;
            end
            default: state<=HEADER;
        endcase
    end
endmodule
