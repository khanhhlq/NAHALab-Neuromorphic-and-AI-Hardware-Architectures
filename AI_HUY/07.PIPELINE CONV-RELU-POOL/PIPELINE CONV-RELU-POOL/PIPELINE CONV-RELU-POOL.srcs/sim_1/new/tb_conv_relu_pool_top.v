`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
module tb_conv_relu_pool_top;
    parameter CLK_PERIOD  = 10; 
    parameter INPUT_SIZE  = 36; 
    parameter KERNEL_SIZE = 9;  
    parameter GOLDEN_SIZE = 4;  
    reg        clk;
    reg        rst_n;
    // AXI4-Stream Slave Interface (Đầu vào)
    reg  [7:0] s_axis_tdata;
    reg        s_axis_tvalid;
    wire       s_axis_tready;
    // AXI4-Stream Master Interface (Đầu ra)
    wire [7:0] m_axis_tdata;
    wire       m_axis_tvalid;
    reg        m_axis_tready;
    reg [7:0] kernel_mem [0:KERNEL_SIZE-1];
    reg [7:0] input_mem  [0:INPUT_SIZE-1];
    reg [7:0] golden_mem [0:GOLDEN_SIZE-1];
    // Biến quản lý kiểm thử & đo Latency
    integer error_count;
    integer out_cnt;
    integer i;
    integer start_cycle, end_cycle, cycle_cnt;
    conv_relu_pool_top #(
        .INPUT_IMG_WIDTH(6),
        .CONV_OUT_WIDTH(4)
    ) dut (
        .clk           (clk),
        .rst_n         (rst_n),
        .s_axis_tdata  (s_axis_tdata),
        .s_axis_tvalid (s_axis_tvalid),
        .s_axis_tready (s_axis_tready),
        .m_axis_tdata  (m_axis_tdata),
        .m_axis_tvalid (m_axis_tvalid),
        .m_axis_tready (m_axis_tready)
    );
    always #(CLK_PERIOD / 2) clk = ~clk;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cycle_cnt <= 0;
        else
            cycle_cnt <= cycle_cnt + 1;
    end
    // Quy trình kích thích đầu vào (Stimulus Driver)
    initial begin
        clk           = 0;
        rst_n         = 0;
        s_axis_tdata  = 8'h00;
        s_axis_tvalid = 1'b0;
        m_axis_tready = 1'b1; // Sẵn sàng nhận dữ liệu ở đầu ra
        error_count   = 0;
        out_cnt       = 0;
        // Đọc các file .hex vào bộ nhớ
        $readmemh("kernel.hex", kernel_mem);
        $readmemh("input.hex",  input_mem);
        $readmemh("golden.hex", golden_mem);
        $display("\n======================================================================");
        $display("   STARTING CONV -> RELU -> MAXPOOL PIPELINE END-TO-END SIMULATION   ");
        $display("======================================================================\n");
        // Reset hệ thống
        #(CLK_PERIOD * 2);
        rst_n = 1;
        #(CLK_PERIOD);
        // --- BƯỚC 1: Nạp 9 byte Kernel 3x3 ---
        $display("[TB] Step 1: Loading Kernel Data (9 Bytes)...");
        for (i = 0; i < KERNEL_SIZE; i = i + 1) begin
            s_axis_tdata  <= kernel_mem[i];
            s_axis_tvalid <= 1'b1;
            @(posedge clk);
            while (!s_axis_tready) begin
                @(posedge clk);
            end
        end
        s_axis_tvalid <= 1'b0;
        $display("[TB] Kernel Load Complete!\n");
        // --- BƯỚC 2: Bơm 36 byte Ảnh 6x6 ---
        $display("[TB] Step 2: Streaming Image Pixels (36 Bytes)...");
        for (i = 0; i < INPUT_SIZE; i = i + 1) begin
            s_axis_tdata  <= input_mem[i];
            s_axis_tvalid <= 1'b1;
            @(posedge clk);
            while (!s_axis_tready) begin
                @(posedge clk);
            end
            // Đánh dấu thời điểm pixel đầu tiên được chấp nhận
            if (i == 0) begin
                start_cycle = cycle_cnt;
            end
        end
        s_axis_tvalid <= 1'b0;
        s_axis_tdata  <= 8'h00;
        $display("[TB] All Input Pixels Successfully Streamed.\n");
        // Chờ nhận đủ 4 byte kết quả đầu ra
        wait(out_cnt == GOLDEN_SIZE);
        #(CLK_PERIOD * 2);
        // --- BƯỚC 3: Tổng hợp báo cáo ---
        $display("\n======================================================================");
        $display("                         SIMULATION REPORT                            ");
        $display("======================================================================");
        $display(" Total Input Pixels Streamed : %0d", INPUT_SIZE);
        $display(" Total Output Pixels Received: %0d", GOLDEN_SIZE);
        $display(" Total Pipeline Latency      : %0d clock cycles", (end_cycle - start_cycle + 1));
        $display(" Total Error Count           : %0d", error_count);
        $display("----------------------------------------------------------------------");
        if (error_count == 0) begin
            $display(" VERDICT: [PASS] ALL HARDWARE OUTPUTS MATCH GOLDEN DATA PERFECTLY!");
            $display("======================================================================\n");
        end else begin
            $display(" VERDICT: [FAIL] MISMATCH DETECTED! PLEASE CHECK WAVEFORM.");
            $display("======================================================================\n");
        end

        $finish;
    end
    // 3. Quy trình hứng dữ liệu & So sánh Tự động (Output Verification)
    always @(posedge clk) begin
        if (rst_n && m_axis_tvalid && m_axis_tready) begin
            // Đánh dấu thời điểm nhận xong pixel cuối cùng
            if (out_cnt == GOLDEN_SIZE - 1) begin
                end_cycle = cycle_cnt;
            end
            // In thông tin so sánh từng vị trí
            if (m_axis_tdata === golden_mem[out_cnt]) begin
                $display("[MATCH] Pos index %0d (Row %0d, Col %0d) | HW Output: 0x%02X | Golden: 0x%02X", 
                         out_cnt, out_cnt / 2, out_cnt % 2, m_axis_tdata, golden_mem[out_cnt]);
            end else begin
                $display("[ERROR] Mismatch at index %0d (Row %0d, Col %0d) | HW Output: 0x%02X | Golden: 0x%02X <--- FAULT!", 
                         out_cnt, out_cnt / 2, out_cnt % 2, m_axis_tdata, golden_mem[out_cnt]);
                error_count = error_count + 1;
            end
            out_cnt = out_cnt + 1;
        end
    end
endmodule