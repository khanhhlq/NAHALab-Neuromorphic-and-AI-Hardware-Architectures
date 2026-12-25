`timescale 1ns/1ps
module tb_gemm_4x8;
    reg clk=0, rst=1, weight_load=0, valid_in=0;
    reg [31:0] weight_in=0, act_in=0;
    wire [3:0] valid_out;
    wire [127:0] psum_out;
    wire signed [31:0] col0, col1, col2, col3;
    assign {col3,col2,col1,col0} = psum_out;
    always #5 clk = ~clk;

    systolic_array_4x4 dut (
        .clk(clk), .rst(rst), .weight_load(weight_load),
        .valid_in(valid_in), .weight_in(weight_in), .act_in(act_in),
        .valid_out(valid_out), .psum_out(psum_out)
    );

    reg [7:0] a[0:31], b[0:31];
    integer tile, fd, r, j;
    integer fa, fb, i, act, weight;
    initial begin
        // Doc 32 gia tri thap phan tu moi file.
        fa = $fopen("activations.txt", "r");
        fb = $fopen("weights.txt", "r");
        if (!fa || !fb) $finish;
        for (i=0; i<32; i=i+1) begin
            if ($fscanf(fa, "%d", act) != 1) $finish;
            if ($fscanf(fb, "%d", weight) != 1) $finish;
            if (act < -128 || act > 127 || weight < -128 || weight > 127) $finish;
            a[i] = act;
            b[i] = weight;
        end
        $fclose(fa);
        $fclose(fb);

        fd = $fopen("output.csv", "w");
        @(negedge clk);
        rst = 0;
        for (tile=0; tile<2; tile=tile+1) begin
            weight_load = 1;
            for (r=3; r>=0; r=r-1) begin
                for (j=0; j<4; j=j+1)
                    weight_in[8*j +: 8] = b[16*tile+4*r+j];
                @(negedge clk);
            end
            weight_load = 0;
            weight_in = 0;

            valid_in = 1;
            for (r=0; r<4; r=r+1) begin
                for (j=0; j<4; j=j+1)
                    act_in[8*j +: 8] = a[8*r+4*tile+j];
                @(negedge clk);
            end
            valid_in = 0;
            act_in = 0;
            repeat (6) @(negedge clk);
        end
        #10 $fclose(fd);
        $finish;
    end
    // Ghi 4 cot sau canh len 1 ns.
    always @(posedge clk) begin
        #1;
        if (valid_out != 0)
            $fwrite(fd, "%0d,%0d,%0d,%0d,%0d,%0d\n",
                    tile, valid_out, col0, col1, col2, col3);
    end
endmodule
