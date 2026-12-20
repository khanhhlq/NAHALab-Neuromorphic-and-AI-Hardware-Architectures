module conv2d(
    input clk, rst, we, start, ready,
    input [7:0] addr,
    input signed [7:0] data, weight,
    output reg valid,
    output reg signed [31:0] result
);
    (* ram_style="block" *) reg signed [7:0] img[0:255];
    (* ram_style="block" *) reg signed [7:0] w[0:71];
    reg signed [7:0] a, b;
    reg signed [31:0] sum;
    reg [3:0] x, y, k;
    reg [2:0] f;
    reg busy;
    wire advance = !valid || ready;
    wire [7:0] pos = {y,x} + (k/3)*16 + k%3;

    // Ghi truoc khi start, doc dong bo trong 9 nhip
    always @(posedge clk) begin
        if (we) begin
            img[addr] <= data;
            if (addr < 72) w[addr] <= weight;
        end
        if (busy && advance && k < 9) begin
            a <= img[pos];
            b <= w[f*9 + k];
        end
    end

    // Nhip k=9 cong tich cuoi va chot ket qua
    always @(posedge clk) begin
        if (rst) begin
            busy <= 0;
            valid <= 0;
        end else if (advance) begin
            valid <= 0;
            if (!busy) begin
                busy <= start;
                {f,y,x,k} <= 0;
            end else if (k < 9) begin
                sum <= (k == 0) ? 0 : sum + a*b;
                k <= k + 1;
            end else begin
                result <= sum + a*b;
                valid <= 1;
                k <= 0;
                x <= (x == 13) ? 0 : x + 1;
                if (x == 13) begin
                    y <= (y == 13) ? 0 : y + 1;
                    if (y == 13) begin
                        f <= f + 1;
                        if (f == 7) busy <= 0;
                    end
                end
            end
        end
    end
endmodule
