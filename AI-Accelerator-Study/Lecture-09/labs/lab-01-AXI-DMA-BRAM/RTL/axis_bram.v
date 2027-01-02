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
    // 128 beats x 8 bytes. Counters include 128 so a full packet cannot wrap.
    (* ram_style = "block" *) reg [63:0] mem [0:127];
    reg [7:0] wr_count, rd_count;
    reg [7:0] last_keep;
    reg packet_stored;

    assign s_axis_tready = aresetn && !packet_stored && (wr_count < 128);
    assign m_axis_tkeep  = m_axis_tlast ? last_keep : 8'hFF;

    wire write_en = s_axis_tvalid && s_axis_tready;
    wire out_free = !m_axis_tvalid || m_axis_tready;
    wire read_en  = aresetn && out_free && (rd_count < wr_count);
    wire done     = m_axis_tvalid && m_axis_tready && m_axis_tlast;

    // Simple dual-port BRAM: port A writes, port B reads a previously written beat.
    always @(posedge aclk)
        if (write_en) mem[wr_count[6:0]] <= s_axis_tdata;

    always @(posedge aclk)
        if (read_en) m_axis_tdata <= mem[rd_count[6:0]];

    always @(posedge aclk) begin
        if (!aresetn || done) begin
            wr_count      <= 0;
            rd_count      <= 0;
            packet_stored <= 0;
            m_axis_tvalid <= 0;
            m_axis_tlast  <= 0;
        end else begin
            if (write_en) begin
                wr_count <= wr_count + 1'b1;
                if (s_axis_tlast) begin
                    packet_stored <= 1;
                    last_keep     <= s_axis_tkeep;
                end
            end

            // Hold data, valid and last while the receiver is stalled.
            if (out_free) begin
                m_axis_tvalid <= read_en;
                m_axis_tlast  <= read_en && packet_stored && (rd_count + 1'b1 == wr_count);
                if (read_en) rd_count <= rd_count + 1'b1;
            end
        end
    end
endmodule
