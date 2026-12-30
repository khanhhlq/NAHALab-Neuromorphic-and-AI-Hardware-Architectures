`timescale 1ns/1ps
module tb_latency;
    localparam T=10;
    reg clk=0, rst=1, start=0;
    reg input_we=0, weight_we=0;
    reg [7:0] input_addr=0;
    reg [6:0] weight_addr=0;
    reg signed [7:0] input_data, weight_data;
    reg output_ready=1;
    wire signed [31:0] output_data;
    wire output_valid, done;

    integer fi, fw, i, count=0;
    integer t0, t1, t2, t3;
    integer conv_latency, relu_latency, pool_latency;
    integer first_latency, drain_latency, total_latency;

    pipeline_top dut(
        clk,rst,start,input_we,weight_we,
        input_addr,weight_addr,input_data,weight_data,
        output_ready,output_data,output_valid,done
    );

    always #(T/2) clk=~clk;
    always @(posedge clk)
        if(output_valid && output_ready) count <= count+1;

    initial begin
        fi=$fopen("input.txt","r");
        fw=$fopen("weight.txt","r");
        if(!fi || !fw) $finish;

        repeat(3) @(negedge clk);
        rst=0;

        // Load input va weight
        for(i=0;i<328;i=i+1) begin
            input_we=i<256;
            weight_we=i>=256;
            if(input_we) begin
                input_addr=i;
                if($fscanf(fi,"%d",input_data)!=1) $finish;
            end else begin
                weight_addr=i-256;
                if($fscanf(fw,"%d",weight_data)!=1) $finish;
            end
            @(negedge clk);
        end
        weight_we=0;
        $fclose(fi);
        $fclose(fw);

        // Start pipeline
        start=1;
        @(posedge clk) t0=$time;
        @(negedge clk) start=0;

        // Do latency
        @(posedge dut.conv_valid) t1=$time;
        @(posedge dut.relu_valid) t2=$time;
        relu_latency=(t2-t1)/T;

        @(posedge output_valid);
        pool_latency=($time-t2)/T;
        first_latency=($time-t0)/T;

        @(posedge dut.conv_done) t3=$time;
        conv_latency=(t3-t0)/T;

        @(posedge done);
        drain_latency=($time-t3)/T;
        total_latency=($time-t0)/T;

        @(negedge clk) $finish;
    end

    initial #150000 $finish;
endmodule
