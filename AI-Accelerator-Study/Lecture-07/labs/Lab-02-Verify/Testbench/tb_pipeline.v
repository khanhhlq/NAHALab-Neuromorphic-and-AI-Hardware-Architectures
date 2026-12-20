`timescale 1ns/1ps
module tb_pipeline;
    reg clk=0, rst=1, we=0, start=0;
    integer i, fd, cycle=0, count=0, first=0, last=0;
    reg [7:0] addr;
    reg signed [7:0] data, weight;
    wire valid;
    wire signed [31:0] result;
    wire ready = cycle%100 >= 40;
    pipeline dut(clk,rst,we,start,ready,addr,data,weight,valid,result);
    always #5 clk = ~clk;

    initial begin
        fd = $fopen("output.csv","w");
        @(negedge clk);
        rst=0; we=1;
        for (i=0; i<256; i=i+1) begin
            addr=i;
            data=(13*i+7)%29-14;
            weight=(5*i+2)%11-5;
            @(negedge clk);
        end
        we=0; start=1;
        @(negedge clk);
        start=0;
        repeat (25000) @(posedge clk);
        $finish; // Gioi han cho
    end

    // Moc 0 la canh nhan start
    always @(posedge clk) begin
        if (start) cycle <= 0;
        else if (!we && !rst) cycle <= cycle+1;
        if (valid && ready) begin
            $fwrite(fd,"%0d\n",result);
            count <= count+1;
            if (count == 392-1) begin
                $fclose(fd);
                #2 $finish;
            end
        end
    end

    // Lay mau sau khi thanh ghi cap nhat
    always @(negedge clk) if (valid) begin
        if (!first) first = cycle;
        if (count == 392-1) last = cycle;
    end
    integer conv_last=0, stalls=0;
    reg held=0;
    reg signed [31:0] prev;
    reg error=0;
    always @(negedge clk) begin
        if (dut.cv) conv_last = cycle;
        if (held && (!valid || result !== prev)) error=1;
        held = valid && !ready;
        if (held) stalls = stalls+1;
        prev = result;
    end
endmodule
