module pipeline(
    input clk, rst, we, start, ready,
    input [7:0] addr,
    input signed [7:0] data, weight,
    output reg valid,
    output reg signed [31:0] result
);
    wire signed [31:0] c;
    wire cv;
    wire take = !valid || ready;
    conv2d conv(clk,rst,we,start,take,addr,data,weight,cv,c);

    // ReLU va max cua hai diem cung hang
    wire [31:0] relu = c[31] ? 0 : c;
    reg [31:0] left, line[0:6];
    reg [3:0] x, y;
    wire [31:0] pair_max = left > relu ? left : relu;
    wire [31:0] above = line[x/2];

    // Chi tien cua so khi nhan du lieu
    always @(posedge clk) begin
        if (rst) begin
            valid <= 0;
            x <= 0;
            y <= 0;
        end else if (take) begin
            valid <= 0;
            if (cv) begin
                if (!x[0]) left <= relu;
                else if (!y[0]) line[x/2] <= pair_max;
                else begin
                    result <= above > pair_max ? above : pair_max;
                    valid <= 1;
                end
                x <= (x == 13) ? 0 : x + 1;
                if (x == 13) y <= (y == 13) ? 0 : y + 1;
            end
        end
    end
endmodule
