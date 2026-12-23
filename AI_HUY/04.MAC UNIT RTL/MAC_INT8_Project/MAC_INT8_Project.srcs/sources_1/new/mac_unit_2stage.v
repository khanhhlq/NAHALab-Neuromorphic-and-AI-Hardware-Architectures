`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/29/2026 04:25:42 PM
// Design Name: 
// Module Name: mac_unit_2stage
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module mac_unit_2stage (
    input wire clk,
    input wire rst_n,       
    input wire valid_in, // Báo hiệu dữ liệu A, B hợp lệ
    input wire clear_acc,   
    input wire signed [7:0] A,           
    input wire signed [7:0] B,               
    output reg signed [31:0] Accumulator_out, 
    output reg valid_out        
);
    // PIPELINE STAGE 1
    reg signed [15:0] prod_reg;  // Thanh ghi lưu kết quả nhân
    reg valid_s1;  // Dời tín hiệu valid_in sang 1 chu kỳ clock
    reg clear_s1;  // Dời tín hiệu clear_acc sang 1 chu kỳ clock 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            prod_reg <= 16'd0;
            valid_s1 <= 1'b0;
            clear_s1 <= 1'b0;
        end else begin
            valid_s1 <= valid_in;
            clear_s1 <= clear_acc;
            if (valid_in) begin
                prod_reg <= A * B; 
            end
        end
    end
    // Mở rộng kết quả nhân 16-bit lên 32-bit trước khi cộng dồn
    wire signed [31:0] prod_ext;
    assign prod_ext = {{16{prod_reg[15]}}, prod_reg}; 
    // STAGE 2: ACCUMULATE 
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Accumulator_out <= 32'd0;
            valid_out <= 1'b0;
        end else begin
            valid_out <= valid_s1;
            // Xử lý bộ cộng dồn
            if (clear_s1) begin
            // giá trị mới của Accumulator chính là kết quả nhân hiện tại 
                if (valid_s1) begin
                    Accumulator_out <= prod_ext;
                end else begin
                    Accumulator_out <= 32'd0;
                end
            end else if (valid_s1) begin
                // Nếu không clear và có dữ liệu hợp lệ, thực hiện cộng dồn
                Accumulator_out <= Accumulator_out + prod_ext;
            end
        end
    end
endmodule