`timescale 1ns/1ps
module tb_pipeline;
    reg clk=0, rst=1, start=0;
    reg input_we=0, weight_we=0;
    reg [7:0] input_addr=0;
    reg [6:0] weight_addr=0;
    reg signed [7:0] input_data=0, weight_data=0;
    reg output_ready=1;

    wire signed [31:0] output_data;
    wire output_valid, done;

    reg signed [31:0] result [0:391];
    integer fi, fw, fo, i, j, count=0;

    pipeline_top dut(
        clk,rst,start,input_we,weight_we,
        input_addr,weight_addr,input_data,weight_data,
        output_ready,output_data,output_valid,done
    );

    always #5 clk=~clk;

    // Nhan ket qua MaxPool
    always @(posedge clk) begin
        if(!rst && output_valid && output_ready) begin
            result[count] <= output_data;
            count <= count+1;
        end
    end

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

        // Run pipeline
        start=1;
        @(negedge clk);
        start=0;
        wait(done);
        @(negedge clk);

        // Export 49 vi tri, moi vi tri 8 kenh
        for(i=0;i<49;i=i+1) begin
            for(j=0;j<8;j=j+1) begin
                $fwrite(fo,"%0d",result[(j/4)*196+i*4+j%4]);
                if(j==7) $fwrite(fo,"\n");
                else $fwrite(fo," ");
            end
        end

        $fclose(fi);
        $fclose(fw);
        $fclose(fo);
        $finish;
    end

    initial #150000 $finish;
endmodule
