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

    // Moi tu 32 bit chua 4 so INT8, byte thap truoc.
    reg [31:0] a[0:7], b[0:7];
    integer tile, r, i, fd, fa, fb, act, weight;
    initial begin
        fa = $fopen("activations.txt", "r");
        fb = $fopen("weights.txt", "r");
        fd = $fopen("output.csv", "w");
        if (!fa || !fb || !fd) $finish;
        for (i=0; i<32; i=i+1) begin
            if ($fscanf(fa, "%d", act) != 1) $finish;
            if ($fscanf(fb, "%d", weight) != 1) $finish;
            if (act < -128 || act > 127 || weight < -128 || weight > 127) $finish;
            a[i/4][8*(i%4) +: 8] = act;
            b[i/4][8*(i%4) +: 8] = weight;
        end
        $fclose(fa);
        $fclose(fb);

        @(negedge clk);
        rst = 0;
        for (tile=0; tile<2; tile=tile+1) begin
            // B: nap 4 hang theo thu tu nguoc.
            weight_load = 1;
            for (r=3; r>=0; r=r-1) begin
                weight_in = b[4*tile + r];
                @(negedge clk);
            end
            weight_load = 0;
            weight_in = 0;

            // A: chon nua trai hoac nua phai cua tung hang.
            valid_in = 1;
            for (r=0; r<4; r=r+1) begin
                act_in = a[2*r + tile];
                @(negedge clk);
            end
            valid_in = 0;
            act_in = 0;
            repeat (6) @(negedge clk); // Thu het ket qua.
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
