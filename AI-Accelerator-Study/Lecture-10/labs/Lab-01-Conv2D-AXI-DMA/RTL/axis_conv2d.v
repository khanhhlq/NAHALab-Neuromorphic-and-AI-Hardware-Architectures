module axis_conv2d (
    input wire aclk, aresetn,

    input  wire [63:0] s_axis_tdata,
    input  wire [7:0]  s_axis_tkeep,
    input  wire s_axis_tvalid, s_axis_tlast,
    output wire s_axis_tready,

    output reg  [63:0] m_axis_tdata,
    output wire [7:0]  m_axis_tkeep,
    output wire m_axis_tvalid, m_axis_tlast,
    input  wire m_axis_tready
);

    localparam RX = 0, WRITE = 1, READ = 2, TX = 3;
    // 256 bytes of IFMap, then 72 bytes of weights. Low byte first.
    reg [31:0] X [0:63], W [0:17];
    reg [63:0] buffer;
    reg [8:0] addr;
    reg [1:0] state;
    wire [4:0] w_index = addr[6:2];
    wire [5:0] x_index = addr[7:2];
    wire [4:0] shift = {addr[1:0], 3'b000};

    assign s_axis_tready = aresetn && state == RX;
    assign m_axis_tvalid = aresetn && state == TX;
    assign m_axis_tlast  = m_axis_tvalid && addr == 324;
    assign m_axis_tkeep  = 8'hFF;

    always @(posedge aclk) begin
        if (!aresetn) begin
            state <= RX;
            addr  <= 0;
        end else case (state)
            RX: if (s_axis_tvalid) begin
                buffer <= s_axis_tdata;
                state  <= WRITE;
            end

            WRITE: begin
                if (addr[8]) W[w_index][shift +: 8] <= buffer[7:0];
                else         X[x_index][shift +: 8] <= buffer[7:0];
                buffer <= buffer >> 8;
                addr <= (addr == 327) ? 0 : addr + 1;
                if (addr == 327) state <= READ;
                else if (addr[2:0] == 7) state <= RX;
            end

            READ: begin
                // Pack two consecutive 32-bit words into one beat.
                m_axis_tdata <= {addr[8] ? W[w_index] : X[x_index], m_axis_tdata[63:32]};
                if (addr[2]) state <= TX;
                else addr <= addr + 4;
            end

            TX: if (m_axis_tready) begin
                addr  <= m_axis_tlast ? 0 : addr + 4;
                state <= m_axis_tlast ? RX : READ;
            end
        endcase
    end
endmodule
