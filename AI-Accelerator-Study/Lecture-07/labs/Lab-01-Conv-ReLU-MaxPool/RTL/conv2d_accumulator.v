`timescale 1ns/1ps
module conv2d_accumulator(
    input clk, rst, load,
    input [1:0] tile_k,
    input group_n,
    input [3:0] valid_out,
    input [127:0] psum_out,
    input output_ready,
    output signed [31:0] output_data,
    output reg output_valid,
    output tile_done
);
    wire [3:0] full, write_en;
    wire [127:0] result;
    reg [8:0] produced, read_pos;
    reg [1:0] read_bank, sel;

    wire init_stream = rst || (load && !group_n && tile_k==0);
    wire can_update = !output_valid || output_ready;
    wire read_en = !init_stream && can_update && read_pos<produced;
    // Bo qua vung dia chi 196-255 giua hai nhom kernel.
    wire [8:0] read_addr = read_pos<196 ? read_pos : read_pos+9'd60;

    assign write_en = (rst || load) ? 4'b0 : valid_out & ~full;
    assign output_data = result[32*sel +: 32];
    assign tile_done = &full;

    always @(posedge clk) begin
        if(init_stream) begin
            produced <= 0;
            {read_pos, read_bank} <= 0;
            sel <= 0;
            output_valid <= 0;
        end else begin
            // Bank 3 ghi sau cung trong moi nhom bon kenh.
            if(tile_k==2 && write_en[3]) produced <= produced+1;
            if(can_update) output_valid <= read_en;
            if(read_en) begin
                sel <= read_bank;
                {read_pos, read_bank} <= {read_pos, read_bank}+1'b1;
            end
        end
    end

    genvar c;
    for(c=0; c<4; c=c+1) begin : bank
        (* ram_style="block" *) reg signed [31:0] ram [0:511];
        reg signed [31:0] prev, dout;
        reg [7:0] count;
        wire [8:0] addr = {group_n, count};
        wire signed [31:0] psum = psum_out[32*c +: 32];
        assign full[c] = count==196;
        assign result[32*c +: 32] = dout;

        always @(posedge clk) begin
            if(rst || load) count <= 0;
            else if(write_en[c]) count <= count+1;
            if(write_en[c]) ram[addr] <= tile_k==0 ? psum : prev+psum;
            else prev <= ram[addr];
            if(read_en) dout <= ram[read_addr];
        end
    end
endmodule
