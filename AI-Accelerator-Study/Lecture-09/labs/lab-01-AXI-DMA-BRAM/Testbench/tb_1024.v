`timescale 1ns/1ps
module tb_1024;
    reg clk=0, rst_n=0;
    always #3.5 clk = ~clk;  // 142.857 MHz
    reg signed [7:0] a [0:1023];
    reg [63:0] data;
    wire ready, valid, last;
    wire [63:0] q;
    wire [7:0] keep;
    integer tx=0, rx=0, cycles=0, matched=0, errors=0, i, f;

    axis_bram dut(clk, rst_n, data, 8'hFF, rst_n && tx<128, ready, tx==127,
                  q, keep, valid, 1'b1, last);

    initial begin
        for (i=0; i<1024; i=i+1)
            a[i] = (i*73 + (i/256)*19) % 256 - 128;
        repeat (4) @(negedge clk);
        rst_n = 1;
        while (rx<128 && cycles<500) begin
            if (tx<128) for (i=0; i<8; i=i+1) data[8*i+:8] = a[8*tx+i];
            @(posedge clk);
            cycles = cycles+1;
            if (valid) begin
                if (tx!=128 || keep!==8'hFF || last!==(rx==127)) errors=errors+1;
                for (i=0; i<8; i=i+1)
                    if (q[8*i+:8]===a[8*rx+i]) matched=matched+1;
                rx=rx+1;
            end
            @(negedge clk);
        end
        f=$fopen("result.txt","w");
        $fwrite(f,"TX=%0d RX=%0d matched=%0d/1024 errors=%0d cycles=%0d\n",tx,rx,matched,errors,cycles);
        if (matched==1024 && errors==0 && ready===1 && valid===0)
            $fwrite(f,"PASS  %0d ns  %.2f MB/s\n",cycles*7,1024000.0/(cycles*7));
        else $fwrite(f,"FAIL\n");
        $fclose(f);
        $finish;
    end
    always @(posedge clk) if (ready && tx<128) tx <= tx+1;
endmodule
