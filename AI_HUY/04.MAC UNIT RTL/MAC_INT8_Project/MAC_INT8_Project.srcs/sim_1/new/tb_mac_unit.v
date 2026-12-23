`timescale 1ns / 1ps
module tb_mac_unit();
    reg clk;
    reg rst_n;
    reg valid_in;
    reg clear_acc;
    reg signed [7:0] A;
    reg signed [7:0] B;
    wire signed [31:0] Accumulator_out;
    wire valid_out;
    // Bộ nhớ lưu dữ liệu từ file Python
    reg [15:0] in_mem [0:999];  
    reg [31:0] out_mem [0:999]; 
    integer i;
    integer check_idx = 0;
    integer error_count = 0;
    mac_unit_2stage uut (
        .clk(clk),
        .rst_n(rst_n),
        .valid_in(valid_in),
        .clear_acc(clear_acc),
        .A(A),
        .B(B),
        .Accumulator_out(Accumulator_out),
        .valid_out(valid_out)
    );
    initial begin
        clk = 0;
        forever #5 clk = ~clk; 
    end
    initial begin 
        $readmemh("input_vectors.txt", in_mem);
        $readmemh("golden_output.txt", out_mem);  
        rst_n = 0;
        valid_in = 0;
        clear_acc = 0;
        A = 0;
        B = 0;
        #20;
        rst_n = 1;
        #10;
        for (i = 0; i < 1000; i = i + 1) begin
            @(negedge clk);
            A = in_mem[i][15:8];
            B = in_mem[i][7:0];
            valid_in = 1;
            if (i == 0) 
                clear_acc = 1;
            else 
                clear_acc = 0;
        end 
        // Ngừng bơm dữ liệu
        @(negedge clk);
        valid_in = 0;
        clear_acc = 0;
    end

    always @(posedge clk) begin
        if (valid_out) begin  
            if (Accumulator_out !== out_mem[check_idx]) begin
                $display("[LỖI] Mẫu %0d: Kỳ vọng = %h (%0d), Thực tế = %h (%0d)", 
                         check_idx, out_mem[check_idx], $signed(out_mem[check_idx]), 
                         Accumulator_out, Accumulator_out);
                error_count = error_count + 1;
            end
            check_idx = check_idx + 1;
            if (check_idx == 1000) begin
                $display("\n------------------------------------------------");
                if (error_count == 0)
                    $display(">>> PASS SIMULATION 100%% (0 LỖI / 1000 SAMPLE) <<<");
                else
                    $display(">>> SIMULATION FINISH: TỒN TẠI %0d LỖI !!! <<<", error_count); 
                $display("------------------------------------------------\n");
                $stop; 
            end
        end
    end
endmodule
