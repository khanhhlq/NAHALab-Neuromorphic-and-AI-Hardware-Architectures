`timescale 1ns/1ps
//==============================================================================
// line_buffer : sinh cua so 3x3 tu luong pixel (raster order), zero-padding.
//
//  * Moi "pixel" la 1 word DATA_W bit (vi du 4 kenh INT8 dong goi = 32 bit),
//    nen mot line_buffer phuc vu dong thoi tat ca cac kenh.
//  * Hai duong tre (line delay) do dai IMG_W dung shift-register co enable
//    (Vivado se map thanh SRL32/SRLC hoac FF; voi anh rong co the doi sang
//    BRAM circular buffer ma khong doi giao dien).
//  * Cua so 3x3 la 9 thanh ghi. Sau (IMG_W+2) lan dich dau tien, cua so tro
//    thanh cua so cua pixel tam so 0; moi lan dich tiep theo tien 1 pixel tam.
//  * Padding duoc ap bang mat na (mask) dua tren toa do (cx,cy) cua pixel tam
//    -> chan ca dong ngoai anh lan du lieu "quan" dong truoc.
//
//  win tap k = ky*3+kx nam o win[k*DATA_W +: DATA_W]
//        (ky=0 hang tren, kx=0 cot trai) -> trung voi layout trong so DW.
//==============================================================================
module line_buffer #(
    parameter IMG_W  = 8,
    parameter IMG_H  = 8,
    parameter DATA_W = 32
) (
    input  wire                    clk,
    input  wire                    rst_n,
    input  wire                    clear,      // dua bo dem ve trang thai ban dau
    input  wire                    en,         // 1 xung = dich them 1 pixel
    input  wire [DATA_W-1:0]       din,
    output wire [9*DATA_W-1:0]     win,
    output reg                     win_valid   // cua so tam hop le (>= IMG_W+2 lan dich)
);
    reg [DATA_W-1:0] dl1 [0:IMG_W-1];   // tre IMG_W   : pixel hang y-1
    reg [DATA_W-1:0] dl2 [0:IMG_W-1];   // tre 2*IMG_W : pixel hang y-2
    reg [DATA_W-1:0] w   [0:8];         // cua so 3x3 (chua mask)
 
    reg [15:0] cnt;                     // so lan dich (bao hoa tai IMG_W+2)
    reg [15:0] cx, cy;                  // toa do pixel tam
 
    integer i, j;
    initial begin
        for (j = 0; j < IMG_W; j = j + 1) begin dl1[j] = 0; dl2[j] = 0; end
        for (j = 0; j < 9; j = j + 1) w[j] = 0;
    end
 
    wire [DATA_W-1:0] dl1_out = dl1[IMG_W-1];
    wire [DATA_W-1:0] dl2_out = dl2[IMG_W-1];
 
    // Duong tre + cua so (khong reset de suy ra SRL; du lieu rac bi mask)
    always @(posedge clk) begin
        if (en) begin
            for (i = IMG_W-1; i > 0; i = i - 1) begin
                dl1[i] <= dl1[i-1];
                dl2[i] <= dl2[i-1];
            end
            dl1[0] <= din;
            dl2[0] <= dl1_out;
            // hang duoi (y+1): pixel moi nhat
            w[6] <= w[7]; w[7] <= w[8]; w[8] <= din;
            // hang giua (y)
            w[3] <= w[4]; w[4] <= w[5]; w[5] <= dl1_out;
            // hang tren (y-1)
            w[0] <= w[1]; w[1] <= w[2]; w[2] <= dl2_out;
        end
    end
 
    // Bo dem toa do pixel tam
    always @(posedge clk) begin
        if (!rst_n || clear) begin
            cnt <= 0; cx <= 0; cy <= 0; win_valid <= 1'b0;
        end else if (en) begin
            if (cnt < IMG_W + 2) begin
                cnt <= cnt + 1'b1;
                if (cnt == IMG_W + 1) win_valid <= 1'b1;
            end else begin
                if (cx == IMG_W-1) begin cx <= 0; cy <= cy + 1'b1; end
                else                     cx <= cx + 1'b1;
            end
        end
    end
 
    wire top_z = (cy == 0);
    wire bot_z = (cy == IMG_H-1);
    wire lef_z = (cx == 0);
    wire rig_z = (cx == IMG_W-1);
 
    genvar r, c;
    generate
        for (r = 0; r < 3; r = r + 1) begin : g_r
            for (c = 0; c < 3; c = c + 1) begin : g_c
                wire kill = ((r == 0) & top_z) | ((r == 2) & bot_z) |
                            ((c == 0) & lef_z) | ((c == 2) & rig_z);
                assign win[(r*3+c)*DATA_W +: DATA_W] = kill ? {DATA_W{1'b0}} : w[r*3+c];
            end
        end
    endgenerate
endmodule