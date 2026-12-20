`timescale 1ns/1ps
module tb_latency;
    reg clk=0, rst=1, weight_load=0, valid_in=0;
    reg [31:0] weight_in=0, act_in=0;
    wire [3:0] valid_out;
    wire [127:0] psum_out;
    wire signed [31:0] col0, col1, col2, col3;
    assign {col3,col2,col1,col0} = psum_out;
    always #5 clk = ~clk;

    systolic_array_4x4 dut (
        .clk(clk), .rst(rst), .weight_load(weight_load),
        .weight_in(weight_in), .valid_in(valid_in),
        .act_in(act_in), .valid_out(valid_out),
        .psum_out(psum_out)
    );

    // Do tu hang A dau tien den ket qua thu 16.
    integer cycle=0, count=0, first=0, latency=0;
    integer start_ns=0, end_ns=0, tile, j;
    reg pass=0, failed=0;
    always @(posedge clk) begin
        if (rst || weight_load) begin
            cycle = 0;
            count = 0;
            first = 0;
            latency = 0;
        end else if (valid_in || (cycle > 0 && count < 16)) begin
            if (cycle == 0) start_ns = $time;
            cycle = cycle + 1;
            #1; // Cho cac PE cap nhat.
            if (count == 0 && |valid_out) first = cycle;
            for (j=0; j<4; j=j+1)
                if (valid_out[j]) count = count + 1;
            if (count == 16) begin
                end_ns = $time - 1;
                latency = cycle;
            end
        end
    end

    initial begin
        @(negedge clk);
        rst = 0;
        for (tile=0; tile<2; tile=tile+1) begin
            // Nap I, sau do 2I.
            weight_load = 1;
            weight_in = (tile+1) << 24;
            repeat (4) begin
                @(negedge clk);
                weight_in = weight_in >> 8;
            end
            weight_load = 0;

            // Cap bon hang A, sau do cho du 16 ket qua.
            valid_in = 1;
            act_in = tile ? 32'h01010101 : 32'h04030201;
            repeat (4) begin
                @(negedge clk);
                act_in = act_in + 32'h01010101;
            end
            valid_in = 0;
            act_in = 0;
            while (count < 16 && cycle < 20) @(negedge clk);
            if (first != 4 || latency != 10 || count != 16)
                failed = 1;
        end
        pass = !failed;
        #10 $finish;
    end
endmodule
