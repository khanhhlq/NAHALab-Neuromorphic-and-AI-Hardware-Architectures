`timescale 1ns / 1ps
module systolic_array_8x8
(
    input  wire                     clk,
    input  wire                     rst_n,
    input  wire                     load_w,
    input  wire                     compute_en,
 
    input  wire signed [7:0]        a_row0,
    input  wire signed [7:0]        a_row1,
    input  wire signed [7:0]        a_row2,
    input  wire signed [7:0]        a_row3,
    input  wire signed [7:0]        a_row4,
    input  wire signed [7:0]        a_row5,
    input  wire signed [7:0]        a_row6,
    input  wire signed [7:0]        a_row7,
 
    input  wire signed [7:0]        w_col0,
    input  wire signed [7:0]        w_col1,
    input  wire signed [7:0]        w_col2,
    input  wire signed [7:0]        w_col3,
    input  wire signed [7:0]        w_col4,
    input  wire signed [7:0]        w_col5,
    input  wire signed [7:0]        w_col6,
    input  wire signed [7:0]        w_col7,
 
    output wire signed [31:0]       psum_bot0,
    output wire signed [31:0]       psum_bot1,
    output wire signed [31:0]       psum_bot2,
    output wire signed [31:0]       psum_bot3,
    output wire signed [31:0]       psum_bot4,
    output wire signed [31:0]       psum_bot5,
    output wire signed [31:0]       psum_bot6,
    output wire signed [31:0]       psum_bot7
);
    localparam N = 8;
 
    // A di ngang: N hang, N+1 chang noi (0..N)
    wire signed [7:0]  a_wire    [0:N-1][0:N];
    // Weight di doc: N+1 chang noi (0..N), N cot
    wire signed [7:0]  w_wire    [0:N][0:N-1];
    // Psum di doc: N+1 chang noi (0..N), N cot
    wire signed [31:0] psum_wire [0:N][0:N-1];
 
    // Canh trai: du lieu A vao cot 0 cua tung hang
    assign a_wire[0][0] = a_row0;
    assign a_wire[1][0] = a_row1;
    assign a_wire[2][0] = a_row2;
    assign a_wire[3][0] = a_row3;
    assign a_wire[4][0] = a_row4;
    assign a_wire[5][0] = a_row5;
    assign a_wire[6][0] = a_row6;
    assign a_wire[7][0] = a_row7;
 
    // Canh tren: Weight vao hang 0 cua tung cot
    assign w_wire[0][0] = w_col0;
    assign w_wire[0][1] = w_col1;
    assign w_wire[0][2] = w_col2;
    assign w_wire[0][3] = w_col3;
    assign w_wire[0][4] = w_col4;
    assign w_wire[0][5] = w_col5;
    assign w_wire[0][6] = w_col6;
    assign w_wire[0][7] = w_col7;
 
    // Canh tren: Psum dau vao tai dinh luon = 0
    genvar c0;
    generate
        for (c0 = 0; c0 < N; c0 = c0 + 1) begin : PSUM_TOP
            assign psum_wire[0][c0] = 32'sd0;
        end
    endgenerate
 
    // Khoi tao mang PE NxN
    genvar i, j;
    generate
        for (i = 0; i < N; i = i + 1) begin : ROW
            for (j = 0; j < N; j = j + 1) begin : COL
                pe PE_inst (
                    .clk        (clk),
                    .rst_n      (rst_n),
                    .load_w     (load_w),
                    .compute_en (compute_en),
                    .a_in       (a_wire[i][j]),
                    .w_in       (w_wire[i][j]),
                    .psum_in    (psum_wire[i][j]),
                    .a_out      (a_wire[i][j+1]),     // sang PE ben phai
                    .w_out      (w_wire[i+1][j]),     // xuong PE ben duoi
                    .psum_out   (psum_wire[i+1][j])   // xuong PE ben duoi
                );
            end
        end
    endgenerate
 
    // Trich xuat ket qua o day mang (hang index N)
    assign psum_bot0 = psum_wire[N][0];
    assign psum_bot1 = psum_wire[N][1];
    assign psum_bot2 = psum_wire[N][2];
    assign psum_bot3 = psum_wire[N][3];
    assign psum_bot4 = psum_wire[N][4];
    assign psum_bot5 = psum_wire[N][5];
    assign psum_bot6 = psum_wire[N][6];
    assign psum_bot7 = psum_wire[N][7];
endmodule