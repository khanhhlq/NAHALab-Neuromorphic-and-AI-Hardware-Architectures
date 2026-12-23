`timescale 1ns / 1ps
///////////////////////
module maxpool2x2_axis #(
    parameter IMG_WIDTH = 4 // Kích thước đầu vào MaxPool (Đầu ra của Conv 3x3 là 4x4)
) (
    input  wire        clk,
    input  wire        rst_n,
    // AXI4-Stream Slave Interface
    input  wire [7:0]  s_axis_tdata,
    input  wire        s_axis_tvalid,
    output wire        s_axis_tready,
    // AXI4-Stream Master Interface
    output wire [7:0]  m_axis_tdata,
    output wire        m_axis_tvalid,
    input  wire        m_axis_tready
);
    reg       out_valid_reg;
    reg [7:0] out_data_reg;
    // AXI4-Stream Handshake
    assign s_axis_tready = !out_valid_reg || m_axis_tready;
    wire shift_en        = s_axis_tvalid && s_axis_tready;
    assign m_axis_tvalid = out_valid_reg;
    assign m_axis_tdata  = out_data_reg;
    // Bộ đếm vị trí Pixel (Col & Row)
    reg [2:0] col_cnt, row_cnt;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            col_cnt <= 3'd0;
            row_cnt <= 3'd0;
        end else if (shift_en) begin
            if (col_cnt == IMG_WIDTH - 1) begin
                col_cnt <= 3'd0;
                row_cnt <= (row_cnt == IMG_WIDTH - 1) ? 3'd0 : row_cnt + 3'd1;
            end else begin
                col_cnt <= col_cnt + 3'd1;
            end
        end
    end
    // Line Buffer lưu hàng trước
    reg [7:0] line_buf [0:IMG_WIDTH-1];
    wire [7:0] lb_out = line_buf[IMG_WIDTH-1];

    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < IMG_WIDTH; i = i + 1) line_buf[i] <= 8'd0;
        end else if (shift_en) begin
            for (i = IMG_WIDTH-1; i > 0; i = i - 1) begin
                line_buf[i] <= line_buf[i-1];
            end
            line_buf[0] <= s_axis_tdata;
        end
    end
    // Lưu điểm ảnh liền trước trên cùng một hàng
    reg [7:0] prev_din, prev_lb;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prev_din <= 8'd0;
            prev_lb  <= 8'd0;
        end else if (shift_en) begin
            prev_din <= s_axis_tdata;
            prev_lb  <= lb_out;
        end
    end
    // Hàm tìm giá trị lớn nhất của 4 số (Signed INT8)
    function automatic signed [7:0] max4;
        input signed [7:0] a, b, c, d;
        reg signed [7:0] m1, m2;
        begin
            m1 = (a > b) ? a : b;
            m2 = (c > d) ? c : d;
            max4 = (m1 > m2) ? m1 : m2;
        end
    endfunction
    // Điều kiện chốt dữ liệu MaxPool
    wire is_odd_row = (row_cnt[0] == 1'b1); // Hàng 1, Hàng 3
    wire is_odd_col = (col_cnt[0] == 1'b1); // Cột 1, Cột 3
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_valid_reg <= 1'b0;
            out_data_reg  <= 8'd0;
        end else begin
            // Tự động hạ cờ valid khi tầng sau đã nhận xong dữ liệu
            if (m_axis_tvalid && m_axis_tready) begin
                out_valid_reg <= 1'b0;
            end

            // Chốt dữ liệu tại góc dưới-phải của cửa sổ 2x2
            if (shift_en && is_odd_row && is_odd_col) begin
                out_valid_reg <= 1'b1;
                out_data_reg  <= max4($signed(prev_lb), $signed(lb_out), 
                                      $signed(prev_din), $signed(s_axis_tdata));
            end
        end
    end
endmodule