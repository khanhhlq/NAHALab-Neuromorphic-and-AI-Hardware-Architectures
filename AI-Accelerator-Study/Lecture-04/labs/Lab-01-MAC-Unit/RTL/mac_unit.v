module mac_unit (
    input wire clk, rst, en,
    input wire signed [7:0] a, w,
    output reg signed [31:0] mac_out
);

    // Lưu tích của hai số INT8 có dấu
    wire signed [15:0] product;

    // Nhân hai toán hạng
    assign product = a * w;

    // Tích lũy tại cạnh lên của xung nhịp
    // Reset bất đồng bộ
    always @(posedge clk or posedge rst) begin
        if (rst)
            mac_out <= 32'sd0;             // Xóa tổng
        else if (en)
            mac_out <= mac_out + product; // Cộng tích vào tổng
        // Khi en = 0, giữ nguyên tổng
    end

endmodule