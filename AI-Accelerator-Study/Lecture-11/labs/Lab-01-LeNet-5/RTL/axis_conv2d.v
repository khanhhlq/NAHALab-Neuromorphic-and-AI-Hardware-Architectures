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
    // Packet: 64-bit mode, CHW pixels, W[K][4], zero pad to 8 bytes.
    // 0: Conv1 channels 0..3; 1: Conv1 channels 4..5; 2: Conv2 group of 4.
    localparam HEADER=0, RX=1, WRITE=2, START=3, WAIT_DONE=4,
               READ=5, TX=6, DROP=7;
    reg [2:0] state;
    reg conv2, two_channels, high_pair;
    reg [9:0] pos;
    reg [10:0] addr;
    reg [63:0] buffer;
    wire done;
    wire [10:0] pixels = conv2 ? 1176 : 784;
    wire [10:0] payload = conv2 ? 1776 : 888;
    wire [10:0] wa = addr - pixels;
    wire last_word = addr == payload-8;
    wire last_pair = two_channels || high_pair;

    assign s_axis_tready = aresetn && (state==HEADER || state==RX || state==DROP);
    assign m_axis_tvalid = aresetn && state==TX;
    assign m_axis_tkeep = 8'hff;
    assign m_axis_tlast = m_axis_tvalid && last_pair && pos==(conv2 ? 99 : 783);

    conv2d_top u_conv2d (
        .clk(aclk), .rst(!aresetn), .start(state==START), .conv2(conv2),
        .input_we(state==WRITE && addr<pixels),
        .weight_we(state==WRITE && addr>=pixels && wa<(conv2 ? 600 : 100)),
        .input_addr(addr), .weight_addr(wa[9:0]),
        .input_data(buffer[7:0]), .weight_data(buffer[7:0]),
        .read_pos(pos), .read_high(high_pair),
        .output_data(m_axis_tdata), .done(done)
    );

    always @(posedge aclk) begin
        if(!aresetn) begin
            state<=HEADER; addr<=0; pos<=0; high_pair<=0; conv2<=0; two_channels<=0;
        end else case(state)
            HEADER: if(s_axis_tvalid) begin
                addr<=0; pos<=0; high_pair<=0;
                conv2<=s_axis_tdata==2;
                two_channels<=s_axis_tdata==1;
                if(s_axis_tlast) state<=HEADER;
                else if(s_axis_tkeep!=8'hff || s_axis_tdata>2) state<=DROP;
                else state<=RX;
            end
            RX: if(s_axis_tvalid) begin
                if(s_axis_tkeep!=8'hff || s_axis_tlast!=last_word)
                    state<=s_axis_tlast ? HEADER : DROP;
                else begin buffer<=s_axis_tdata; state<=WRITE; end
            end
            DROP: if(s_axis_tvalid && s_axis_tlast) state<=HEADER;
            WRITE: begin
                buffer<=buffer>>8;
                addr<=addr+1;
                if(addr==payload-1) state<=START;
                else if(addr[2:0]==7) state<=RX;
            end
            START: state<=WAIT_DONE;
            WAIT_DONE: if(done) state<=READ;
            READ: state<=TX; // synchronous BRAM read
            TX: if(m_axis_tready) begin
                if(m_axis_tlast) state<=HEADER;
                else begin
                    high_pair<=!last_pair;
                    if(last_pair) pos<=pos+1;
                    state<=READ;
                end
            end
            default: state<=HEADER;
        endcase
    end
endmodule
