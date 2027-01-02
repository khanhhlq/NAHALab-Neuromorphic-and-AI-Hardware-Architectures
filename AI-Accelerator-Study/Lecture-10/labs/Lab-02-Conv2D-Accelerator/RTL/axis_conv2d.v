module axis_conv2d (
    input wire aclk, aresetn,

    input  wire [63:0] s_axis_tdata,
    input  wire [7:0]  s_axis_tkeep,
    input  wire s_axis_tvalid, s_axis_tlast,
    output wire s_axis_tready,

    output wire [63:0] m_axis_tdata,
    output wire [7:0]  m_axis_tkeep,
    output wire m_axis_tvalid, m_axis_tlast,
    input  wire m_axis_tready
);

    localparam RX = 0, WRITE = 1, START = 2,
               WAIT = 3, READ = 4, PACK = 5, TX = 6;

    reg [2:0]  state;
    reg [10:0] addr;
    reg [63:0] buffer;
    reg [31:0] low_data;

    wire done;
    wire signed [31:0] output_data;

    assign s_axis_tready = aresetn && state == RX;
    assign m_axis_tvalid = aresetn && state == TX;
    assign m_axis_tdata  = {output_data, low_data};
    assign m_axis_tkeep  = 8'hFF;
    assign m_axis_tlast  = m_axis_tvalid && addr == 1567;

    // Conv2D accelerator - Lecture 06
    conv2d_top u_conv2d (
        .clk         (aclk),
        .rst         (!aresetn),
        .start       (state == START),

        .input_we    (state == WRITE && !addr[8]),
        .weight_we   (state == WRITE && addr[8]),
        .input_addr  (addr[7:0]),
        .weight_addr (addr[6:0]),
        .input_data  (buffer[7:0]),
        .weight_data (buffer[7:0]),

        .output_addr (addr),
        .output_data (output_data),
        .done        (done)
    );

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
                buffer <= buffer >> 8;
                addr   <= (addr == 327) ? 0 : addr + 1;

                if (addr == 327)
                    state <= START;
                else if (addr[2:0] == 7)
                    state <= RX;
            end

            START: state <= WAIT;

            WAIT: if (done)
                state <= READ;

            READ: begin
                addr  <= addr + 1;
                state <= PACK;
            end

            PACK: begin
                low_data <= output_data;
                state    <= TX;
            end

            TX: if (m_axis_tready) begin
                addr  <= m_axis_tlast ? 0 : addr + 1;
                state <= m_axis_tlast ? RX : READ;
            end

            default: begin
                state <= RX;
                addr  <= 0;
            end

        endcase
    end

endmodule
