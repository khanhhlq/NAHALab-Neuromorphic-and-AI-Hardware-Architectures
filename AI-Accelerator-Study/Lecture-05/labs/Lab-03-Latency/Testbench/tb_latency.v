`timescale 1ns/1ps
module tb_latency;
    reg clk=0, rst=1, weight_load=0, valid_in=0;
    reg [31:0] weight_in=0, act_in=0;
    wire [3:0] valid_out;
    wire [127:0] psum_out;
    wire signed [31:0] col0, col1, col2, col3;
    integer tile, cycle=0, count=0, first=0, latency=0, start_ns=0, end_ns=0;
    reg pass=0, failed=0;

    always #5 clk = ~clk;
    assign {col3,col2,col1,col0} = psum_out;
    systolic_array_4x4 dut(clk, rst, weight_load, valid_in,
                           weight_in, act_in, valid_out, psum_out);

    initial begin
        @(negedge clk) rst = 0;
        for (tile=0; tile<2; tile=tile+1) begin
            // Nap 4 hang trong so, tu duoi len.
            weight_load = 1;
            weight_in = tile ? 32'h02000000 : 32'h01000000;
            @(posedge clk) {cycle, count, first, latency} = 0;
            repeat (4) @(negedge clk) weight_in = weight_in >> 8;
            weight_load = 0;

            // Gui 4 hang A, tiep tuc dem den khi du 16 ket qua.
            act_in = tile ? 32'h01010101 : 32'h04030201;
            while (count < 16 && cycle < 20) begin
                valid_in = cycle < 4;
                @(posedge clk);
                if (cycle == 0) start_ns = $time;
                cycle = cycle + 1;
                #1; // Cho PE cap nhat.
                if (first == 0 && valid_out != 0) first = cycle;
                count = count + valid_out[0] + valid_out[1] + valid_out[2] + valid_out[3];
                if (count == 16) begin
                    latency = cycle;
                    end_ns = $time - 1;
                end
                @(negedge clk);
                act_in = (cycle < 4) ? act_in + 32'h01010101 : 0;
            end
            if (first !== 4 || latency !== 10 || count !== 16) failed = 1;
        end
        pass = !failed;
        #10 $finish;
    end
endmodule
