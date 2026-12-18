`timescale 1ns/1ps

module mac_unit_tb;
    reg clk = 0, rst = 0;
    reg signed [7:0] a, w;
    wire signed [31:0] mac_out;
    // Tổng tích lũy tham chiếu từ cột thứ ba của mỗi dòng.
    reg signed [31:0] expected;
    // fd là mã định danh tệp do $fopen trả về. fd = 0 nghĩa là mở tệp thất bại.
    // i là số thứ tự vector đang kiểm tra.
    integer fd, i;
    // Xem trạng thái trên waveform. test_failed bật khi đọc tệp lỗi hoặc kết quả sai.
    reg test_done = 0, test_failed = 0;

    // Mạch MAC cần kiểm tra. en luôn bằng 1 để cộng mỗi tích vào tổng.
    mac_unit dut (
        .clk(clk), .rst(rst), .en(1'b1),
        .a(a), .w(w), .mac_out(mac_out)
    );

    // Đảo xung mỗi 5 ns để tạo chu kỳ 10 ns.
    always #5 clk = ~clk;

    initial begin
        // Xóa tổng trước khi chạy các vector.
        a = 0;
        w = 0;
        #1 rst = 1;
        // Khi rst = 1, mac_out sẽ được đặt về 0. Chờ một chu kỳ clock để đảm bảo mac_out đã được reset.
        @(negedge clk);
        rst = 0;

        // Mở tệp ở chế độ đọc. Dùng fd để đọc và đóng đúng tệp này.
        fd = $fopen("mac_vectors.txt", "r");
        if (fd == 0) begin
            test_failed = 1;
            $finish;
        end

        for (i = 1; i <= 1000; i = i + 1) begin
            // %d đọc số thập phân có dấu. $fscanf phải đọc đủ ba cột a, w và expected.
            if ($fscanf(fd, "%d %d %d", a, w, expected) != 3) begin
                test_failed = 1;
                $finish;
            end
            @(posedge clk);
            #1; // Chờ mac_out cập nhật rồi mới so sánh.
            if (mac_out !== expected) begin
                test_failed = 1;
                $finish;
            end
            @(negedge clk);
        end

        // Chỉ đánh dấu test_done khi cả 1.000 phép so sánh đều khớp.
        $fclose(fd);
        test_done = 1;
        $finish;
    end
endmodule
