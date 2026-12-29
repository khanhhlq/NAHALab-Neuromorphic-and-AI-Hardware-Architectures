`timescale 1ns/1ps
module tb_conv2d;
    reg clk=0, rst=1, start=0, input_we=0, weight_we=0;
    reg [7:0] input_addr=0;
    reg [6:0] weight_addr=0;
    reg signed [7:0] input_data=0, weight_data=0;
    reg [10:0] output_addr=0;
    wire signed [31:0] output_data;
    wire done;
    integer fi, fw, fo, i;

    conv2d_top dut(
        clk,rst,start,input_we,weight_we,
        input_addr,weight_addr,input_data,weight_data,
        output_addr,output_data,done
    );

    always #5 clk=~clk;

    initial begin
        fi=$fopen("input.txt","r");
        fw=$fopen("weight.txt","r");
        fo=$fopen("output.txt","w");
        if(!fi || !fw || !fo) $finish;

        repeat(3) @(negedge clk);
        rst=0;

        // Load input
        input_we=1;
        for(i=0;i<256;i=i+1) begin
            input_addr=i;
            if($fscanf(fi,"%d",input_data)!=1) $finish;
            @(negedge clk);
        end
        input_we=0;

        // Load weight
        weight_we=1;
        for(i=0;i<72;i=i+1) begin
            weight_addr=i;
            if($fscanf(fw,"%d",weight_data)!=1) $finish;
            @(negedge clk);
        end
        weight_we=0;

        // Run Conv2D
        start=1;
        @(negedge clk);
        start=0;
        wait(done);
        @(negedge clk);

        // Export output
        for(i=0;i<1568;i=i+1) begin
            output_addr=i;
            @(negedge clk);
            $fwrite(fo,"%0d",output_data);
            if(i%8==7) $fwrite(fo,"\n");
            else $fwrite(fo," ");
        end

        $fclose(fi); $fclose(fw); $fclose(fo);
        $finish;
    end

    initial #150000 $finish;
endmodule