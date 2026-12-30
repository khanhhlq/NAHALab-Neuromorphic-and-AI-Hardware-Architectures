// One packed AXI packet, up to 128 beats. Only the last beat may be partial.
module axis_bram (
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET aresetn" *)
    input wire aclk,
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input wire aresetn,
    input  wire [63:0] s_axis_tdata,
    input  wire [7:0]  s_axis_tkeep,
    input  wire s_axis_tvalid, output wire s_axis_tready, input wire s_axis_tlast,
    output reg  [63:0] m_axis_tdata,
    output wire [7:0]  m_axis_tkeep,
    output reg m_axis_tvalid, input wire m_axis_tready, output reg m_axis_tlast
);
    (* ram_style = "block" *) reg [63:0] mem [0:127];
    reg reading;
    reg [6:0] addr, last_addr;
    reg [7:0] last_keep;

    assign s_axis_tready = aresetn && !reading;
    assign m_axis_tkeep  = m_axis_tlast ? last_keep : 8'hFF;
    wire write_en = s_axis_tvalid && s_axis_tready;
    wire done = m_axis_tvalid && m_axis_tready && m_axis_tlast;
    wire read_en = reading && (!m_axis_tvalid || m_axis_tready) && !done;

    always @(posedge aclk)
        if (write_en) mem[addr] <= s_axis_tdata;
        else if (read_en) m_axis_tdata <= mem[addr];

    always @(posedge aclk) begin
        if (!aresetn || done) begin
            reading <= 0;
            addr <= 0;
            m_axis_tvalid <= 0;
            m_axis_tlast <= 0;
        end else if (write_en) begin
            addr <= s_axis_tlast ? 0 : addr + 1'b1;
            if (s_axis_tlast) begin
                reading <= 1;
                last_addr <= addr;
                last_keep <= s_axis_tkeep;
            end
        end else if (read_en) begin
            m_axis_tvalid <= 1;
            m_axis_tlast <= (addr == last_addr);
            addr <= addr + 1'b1;
        end
    end
endmodule
