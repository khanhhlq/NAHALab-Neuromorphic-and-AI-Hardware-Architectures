// AXI4-Stream store-and-forward buffer: one packet of up to 128 beats.
// Input packets are packed: only the final beat may have a partial TKEEP.
module axis_bram (
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET aresetn" *)
    input  wire        aclk,
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input  wire        aresetn,

    input  wire [63:0] s_axis_tdata,
    input  wire [7:0]  s_axis_tkeep,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    input  wire        s_axis_tlast,

    output reg  [63:0] m_axis_tdata,
    output wire [7:0]  m_axis_tkeep,
    output reg         m_axis_tvalid,
    input  wire        m_axis_tready,
    output reg         m_axis_tlast
);

    localparam WRITE = 1'b0, READ = 1'b1;

    (* ram_style = "block" *) reg [63:0] mem [0:127];
    reg       state;
    reg [6:0] addr, last_addr;
    reg [7:0] last_keep;

    assign s_axis_tready = aresetn && (state == WRITE);
    assign m_axis_tkeep  = m_axis_tlast ? last_keep : 8'hFF;

    wire push = s_axis_tvalid && s_axis_tready;
    wire pop  = m_axis_tvalid && m_axis_tready;
    wire fetch = aresetn && (state == READ) &&
                 (!m_axis_tvalid || (pop && !m_axis_tlast));

    // Synchronous RAM. Hold the output while the receiver is stalled.
    always @(posedge aclk) begin
        if (push)
            mem[addr] <= s_axis_tdata;
        else if (fetch)
            m_axis_tdata <= mem[addr];
    end

    always @(posedge aclk) begin
        if (!aresetn) begin
            state         <= WRITE;
            addr          <= 0;
            m_axis_tvalid <= 0;
            m_axis_tlast  <= 0;
        end else if (push) begin
            if (s_axis_tlast) begin
                last_addr <= addr;
                last_keep <= s_axis_tkeep;
                state     <= READ;
                addr      <= 0;
            end else begin
                addr <= addr + 1'b1;
            end
        end else if (fetch) begin
            m_axis_tvalid <= 1;
            m_axis_tlast  <= (addr == last_addr);
            addr          <= addr + 1'b1;
        end else if (pop && m_axis_tlast) begin
            state         <= WRITE;
            addr          <= 0;
            m_axis_tvalid <= 0;
            m_axis_tlast  <= 0;
        end
    end
endmodule
