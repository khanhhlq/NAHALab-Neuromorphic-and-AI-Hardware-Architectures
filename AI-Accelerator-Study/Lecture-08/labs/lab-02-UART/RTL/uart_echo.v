module uart_echo #(
    parameter CLK_FREQ  = 50_000_000,
    parameter BAUD_RATE = 115_200
)(
    input  wire clk,
    input  wire resetn,
    input  wire rx,
    output wire tx
);

    localparam N = (CLK_FREQ + BAUD_RATE/2) / BAUD_RATE;

    reg [1:0] rx_sync;
    reg [$clog2(N)-1:0] cnt;
    reg [4:0] bit_cnt;
    reg [9:0] shift_reg;

    assign tx = (bit_cnt >= 11) ? shift_reg[0] : 1'b1;

    always @(posedge clk) begin
        if (!resetn) begin
            rx_sync   <= 2'b11;
            cnt       <= 0;
            bit_cnt   <= 0;
            shift_reg <= 10'h3FF;
        end else begin
            rx_sync <= {rx_sync[0], rx};

            if (bit_cnt == 0) begin
                // Detect start bit
                if (!rx_sync[1]) begin
                    cnt     <= N/2 - 1;
                    bit_cnt <= 1;
                end
            end else if (cnt != 0) begin
                cnt <= cnt - 1;
            end else begin
                cnt <= N - 1;

                if (bit_cnt == 1) begin
                    // Verify start bit
                    bit_cnt <= rx_sync[1] ? 0 : 2;

                end else if (bit_cnt <= 9) begin
                    // Receive 8 data bits
                    shift_reg[7:0] <= {rx_sync[1], shift_reg[7:1]};
                    bit_cnt <= bit_cnt + 1;

                end else if (bit_cnt == 10) begin
                    // Check stop bit and prepare echo
                    shift_reg <= {1'b1, shift_reg[7:0], 1'b0};
                    bit_cnt <= rx_sync[1] ? 11 : 0;

                end else begin
                    // Transmit UART frame
                    shift_reg <= {1'b1, shift_reg[9:1]};
                    bit_cnt <= (bit_cnt == 20) ? 0 : bit_cnt + 1;
                end
            end
        end
    end

endmodule
