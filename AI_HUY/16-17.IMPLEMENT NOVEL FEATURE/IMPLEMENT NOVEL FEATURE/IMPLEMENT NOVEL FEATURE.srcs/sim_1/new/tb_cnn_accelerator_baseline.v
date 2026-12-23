`timescale 1ns/1ps
//==============================================================================
// Self-checking testbench: cnn_accelerator_baseline vs. Python golden reference
//   seed = 20261025, 8x8, CIN=4, COUT=4, DW3x3(pad1,s1) + PW1x1, Q_SHIFT = 3
//
// Files read with $readmemh (1 byte / line, two's complement):
//   ifm_data.mem (256)  dw_weight_data.mem (36)  pw_weight_data.mem (16)
//   expected_ofm.mem (256)
//
// PASS is printed ONLY if all 256/256 bytes match exactly (4-state compare).
//==============================================================================
module tb_cnn_accelerator_baseline;
 
    // ---------------- Configuration (must match the golden vectors) ----------
    localparam IMG_W   = 8;
    localparam IMG_H   = 8;
    localparam CIN     = 4;
    localparam COUT    = 4;
    localparam Q_SHIFT = 3;                 // golden set uses 3, NOT the RTL default 7
 
    localparam NPIX     = IMG_W * IMG_H;    // 64
    localparam IFM_SIZE = NPIX * CIN;       // 256
    localparam DW_SIZE  = CIN * 9;          // 36
    localparam PW_SIZE  = COUT * CIN;       // 16
    localparam OFM_SIZE = NPIX * COUT;      // 256
 
    localparam MAX_CYCLES = 200000;         // watchdog
 
    // File names. In Vivado xsim use an absolute path (or add the .mem files as
    // simulation sources) e.g. "C:/proj/vectors/ifm_data.mem".
    parameter IFM_FILE = "ifm_data.mem";
    parameter DW_FILE  = "dw_weight_data.mem";
    parameter PW_FILE  = "pw_weight_data.mem";
    parameter EXP_FILE = "expected_ofm.mem";
 
    // ---------------- DUT signals --------------------------------------------
    reg         clk;
    reg         rst_n;
    reg         host_we;
    reg  [1:0]  host_mem_sel;
    reg  [11:0] host_addr;
    reg  signed [7:0] host_wdata;
    reg         start;
    wire        busy;
    wire        done;
    reg  [11:0] ofm_raddr;
    wire signed [7:0] ofm_rdata;
 
    cnn_accelerator_baseline #(
        .IMG_W  (IMG_W),
        .IMG_H  (IMG_H),
        .CIN    (CIN),
        .COUT   (COUT),
        .Q_SHIFT(Q_SHIFT)                   // override RTL default (7)
    ) dut (
        .clk(clk), .rst_n(rst_n),
        .host_we(host_we), .host_mem_sel(host_mem_sel),
        .host_addr(host_addr), .host_wdata(host_wdata),
        .start(start), .busy(busy), .done(done),
        .ofm_raddr(ofm_raddr), .ofm_rdata(ofm_rdata)
    );
 
    // ---------------- Clock: 100 MHz -----------------------------------------
    initial clk = 1'b0;
    always #5 clk = ~clk;
 
    // ---------------- Vector storage -----------------------------------------
    reg [7:0] ifm_vec [0:IFM_SIZE-1];
    reg [7:0] dw_vec  [0:DW_SIZE-1];
    reg [7:0] pw_vec  [0:PW_SIZE-1];
    reg [7:0] exp_vec [0:OFM_SIZE-1];
 
    integer i;
    integer mismatches;
    integer compared;
    integer load_errors;
    integer cycles;
    reg     timed_out;
    reg     seen_done;
    reg [7:0] act_b;
    reg [7:0] exp_b;
 
    // ---------------- Tasks ---------------------------------------------------
    // Drive on negedge so the DUT samples stable inputs on the following posedge.
    task host_write;
        input [1:0]  sel;
        input [11:0] addr;
        input [7:0]  data;
        begin
            @(negedge clk);
            host_we      = 1'b1;
            host_mem_sel = sel;
            host_addr    = addr;
            host_wdata   = data;
            @(negedge clk);
            host_we      = 1'b0;
        end
    endtask
 
    task check_loaded;
        input [8*24-1:0] name;
        input integer    n;
        input integer    which;   // 0=ifm 1=dw 2=pw 3=exp
        integer j;
        reg [7:0] v;
        begin
            for (j = 0; j < n; j = j + 1) begin
                case (which)
                    0: v = ifm_vec[j];
                    1: v = dw_vec[j];
                    2: v = pw_vec[j];
                    default: v = exp_vec[j];
                endcase
                if ((^v) === 1'bx) begin
                    load_errors = load_errors + 1;
                    if (load_errors <= 8)
                        $display("[TB][ERROR] %0s[%0d] is X/unloaded after $readmemh", name, j);
                end
            end
        end
    endtask
 
    // ---------------- Main sequence -------------------------------------------
    initial begin
        mismatches   = 0;
        compared     = 0;
        load_errors  = 0;
        cycles       = 0;
        timed_out    = 1'b0;
        seen_done    = 1'b0;
 
        rst_n        = 1'b0;
        host_we      = 1'b0;
        host_mem_sel = 2'd0;
        host_addr    = 12'd0;
        host_wdata   = 8'sd0;
        start        = 1'b0;
        ofm_raddr    = 12'd0;
 
        $display("==============================================================");
        $display("[TB] CNN baseline golden test | seed=20261025 | Q_SHIFT=%0d", Q_SHIFT);
        $display("==============================================================");
 
        // Fill with X so that a missing file is detected ($readmemh only warns).
        for (i = 0; i < IFM_SIZE; i = i + 1) ifm_vec[i] = 8'hxx;
        for (i = 0; i < DW_SIZE;  i = i + 1) dw_vec[i]  = 8'hxx;
        for (i = 0; i < PW_SIZE;  i = i + 1) pw_vec[i]  = 8'hxx;
        for (i = 0; i < OFM_SIZE; i = i + 1) exp_vec[i] = 8'hxx;
 
        $readmemh(IFM_FILE, ifm_vec);
        $readmemh(DW_FILE,  dw_vec);
        $readmemh(PW_FILE,  pw_vec);
        $readmemh(EXP_FILE, exp_vec);
 
        check_loaded("ifm_data.mem",       IFM_SIZE, 0);
        check_loaded("dw_weight_data.mem", DW_SIZE,  1);
        check_loaded("pw_weight_data.mem", PW_SIZE,  2);
        check_loaded("expected_ofm.mem",   OFM_SIZE, 3);
 
        if (load_errors != 0) begin
            $display("[TB] FAIL: %0d vector bytes missing/X - check file paths (see IFM_FILE etc.)", load_errors);
            $finish;
        end
        $display("[TB] Vectors loaded: IFM=%0d DW=%0d PW=%0d EXP=%0d bytes",
                 IFM_SIZE, DW_SIZE, PW_SIZE, OFM_SIZE);
 
        // Reset
        repeat (5) @(negedge clk);
        rst_n = 1'b1;
        repeat (3) @(negedge clk);
 
        if (busy !== 1'b0 || done !== 1'b0) begin
            $display("[TB][ERROR] busy/done not 0 after reset (busy=%b done=%b)", busy, done);
            mismatches = mismatches + 1;
        end
 
        // Load IFM, DW weights, PW weights through the host interface
        for (i = 0; i < IFM_SIZE; i = i + 1) host_write(2'd0, i[11:0], ifm_vec[i]);
        for (i = 0; i < DW_SIZE;  i = i + 1) host_write(2'd1, i[11:0], dw_vec[i]);
        for (i = 0; i < PW_SIZE;  i = i + 1) host_write(2'd2, i[11:0], pw_vec[i]);
        $display("[TB] Host load complete (IFM/DW/PW). Starting accelerator...");
 
        // One-cycle start pulse
        @(negedge clk); start = 1'b1;
        @(negedge clk); start = 1'b0;
 
        // Wait for the 1-cycle done pulse (sampled at posedge), with watchdog
        while (!seen_done && !timed_out) begin
            @(posedge clk);
            cycles = cycles + 1;
            if (done === 1'b1) seen_done = 1'b1;
            if (cycles >= MAX_CYCLES) timed_out = 1'b1;
        end
 
        if (timed_out) begin
            $display("[TB] FAIL: timeout - 'done' not asserted within %0d cycles", MAX_CYCLES);
            $finish;
        end
        $display("[TB] done asserted after %0d cycles (busy=%b)", cycles, busy);
 
        // Read back and compare all 256 bytes (exact, 4-state compare)
        for (i = 0; i < OFM_SIZE; i = i + 1) begin
            ofm_raddr = i[11:0];
            #1;
            act_b = ofm_rdata;
            exp_b = exp_vec[i];
            compared = compared + 1;
            if (act_b !== exp_b) begin
                mismatches = mismatches + 1;
                $display("[TB] MISMATCH addr=%0d (0x%03h) [pixel=%0d ch=%0d]: actual=0x%02h (%0d)  expected=0x%02h (%0d)",
                         i, i[11:0], i / COUT, i % COUT,
                         act_b, $signed(act_b), exp_b, $signed(exp_b));
            end
            #1;
        end
 
        $display("--------------------------------------------------------------");
        if (mismatches == 0 && compared == OFM_SIZE) begin
            $display("PASS 100%% : %0d/%0d bytes match exactly (Q_SHIFT=%0d)",
                     compared - mismatches, OFM_SIZE, Q_SHIFT);
        end else begin
            $display("FAIL : total mismatches = %0d / %0d bytes (%0d/%0d matched)",
                     mismatches, OFM_SIZE, compared - mismatches, OFM_SIZE);
        end
        $display("--------------------------------------------------------------");
        $finish;
    end
 
endmodule