// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Wed Sep  9 21:43:56 2026
// Host        : MSI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/_Workspace/Research/AI_HUY/12.TILING_INPUT/tiling/tiling.gen/sources_1/bd/design_1/ip/design_1_conv2d_tiling_wrapper_0_0/design_1_conv2d_tiling_wrapper_0_0_sim_netlist.v
// Design      : design_1_conv2d_tiling_wrapper_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_conv2d_tiling_wrapper_0_0,conv2d_tiling_wrapper,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "conv2d_tiling_wrapper,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_conv2d_tiling_wrapper_0_0
   (clk,
    rst_n,
    s_axi_awaddr,
    s_axi_awvalid,
    s_axi_awready,
    s_axi_wdata,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_wready,
    s_axi_bresp,
    s_axi_bvalid,
    s_axi_bready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    s_axis_tdata,
    s_axis_tvalid,
    s_axis_tready,
    m_axis_tdata,
    m_axis_tvalid,
    m_axis_tready,
    m_axis_tlast);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME clk, ASSOCIATED_BUSIF m_axis:s_axis:s_axi, ASSOCIATED_RESET rst_n, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 99999001, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWVALID" *) input s_axi_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWREADY" *) output s_axi_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WDATA" *) input [31:0]s_axi_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WSTRB" *) input [3:0]s_axi_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WVALID" *) input s_axi_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi WREADY" *) output s_axi_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BRESP" *) output [1:0]s_axi_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BVALID" *) output s_axi_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi BREADY" *) input s_axi_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [5:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [7:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;

  wire \<const0> ;
  wire clk;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire rst_n;
  wire [5:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [30:0]\^s_axi_rdata ;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire [7:0]s_axis_tdata;
  wire s_axis_tready;
  wire s_axis_tvalid;

  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rdata[31] = \^s_axi_rdata [30];
  assign s_axi_rdata[30] = \^s_axi_rdata [30];
  assign s_axi_rdata[29] = \^s_axi_rdata [30];
  assign s_axi_rdata[28] = \^s_axi_rdata [30];
  assign s_axi_rdata[27] = \^s_axi_rdata [30];
  assign s_axi_rdata[26] = \^s_axi_rdata [30];
  assign s_axi_rdata[25] = \^s_axi_rdata [30];
  assign s_axi_rdata[24] = \^s_axi_rdata [30];
  assign s_axi_rdata[23] = \^s_axi_rdata [30];
  assign s_axi_rdata[22] = \^s_axi_rdata [30];
  assign s_axi_rdata[21] = \^s_axi_rdata [30];
  assign s_axi_rdata[20] = \^s_axi_rdata [30];
  assign s_axi_rdata[19] = \^s_axi_rdata [30];
  assign s_axi_rdata[18] = \^s_axi_rdata [30];
  assign s_axi_rdata[17] = \^s_axi_rdata [30];
  assign s_axi_rdata[16] = \^s_axi_rdata [30];
  assign s_axi_rdata[15] = \^s_axi_rdata [30];
  assign s_axi_rdata[14] = \^s_axi_rdata [30];
  assign s_axi_rdata[13] = \^s_axi_rdata [30];
  assign s_axi_rdata[12] = \^s_axi_rdata [30];
  assign s_axi_rdata[11] = \^s_axi_rdata [30];
  assign s_axi_rdata[10] = \^s_axi_rdata [30];
  assign s_axi_rdata[9] = \^s_axi_rdata [30];
  assign s_axi_rdata[8] = \^s_axi_rdata [30];
  assign s_axi_rdata[7] = \^s_axi_rdata [30];
  assign s_axi_rdata[6:0] = \^s_axi_rdata [6:0];
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_wready = s_axi_awready;
  GND GND
       (.G(\<const0> ));
  design_1_conv2d_tiling_wrapper_0_0_conv2d_tiling_wrapper inst
       (.clk(clk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .rst_n(rst_n),
        .s_axi_araddr(s_axi_araddr[5:2]),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[5:2]),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata({\^s_axi_rdata [30],\^s_axi_rdata [6:0]}),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata[7:0]),
        .s_axi_wvalid(s_axi_wvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tready_reg(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "acc_bram" *) 
module design_1_conv2d_tiling_wrapper_0_0_acc_bram
   (m_axis_tdata,
    clk,
    mem_reg_bram_0_0,
    conv_valid_d1,
    \tile_idx_d1_reg[1]_0 ,
    clear,
    pe_valid_out,
    Q,
    D,
    \tile_idx_d1_reg[1]_1 ,
    E);
  output [31:0]m_axis_tdata;
  input clk;
  input mem_reg_bram_0_0;
  input conv_valid_d1;
  input \tile_idx_d1_reg[1]_0 ;
  input clear;
  input pe_valid_out;
  input [9:0]Q;
  input [23:0]D;
  input [1:0]\tile_idx_d1_reg[1]_1 ;
  input [0:0]E;

  wire [23:0]D;
  wire [0:0]E;
  wire [9:0]Q;
  wire \_inferred__0/i__carry__0_n_0 ;
  wire \_inferred__0/i__carry__0_n_1 ;
  wire \_inferred__0/i__carry__0_n_2 ;
  wire \_inferred__0/i__carry__0_n_3 ;
  wire \_inferred__0/i__carry__0_n_4 ;
  wire \_inferred__0/i__carry__0_n_5 ;
  wire \_inferred__0/i__carry__0_n_6 ;
  wire \_inferred__0/i__carry__0_n_7 ;
  wire \_inferred__0/i__carry__1_n_0 ;
  wire \_inferred__0/i__carry__1_n_1 ;
  wire \_inferred__0/i__carry__1_n_2 ;
  wire \_inferred__0/i__carry__1_n_3 ;
  wire \_inferred__0/i__carry__1_n_4 ;
  wire \_inferred__0/i__carry__1_n_5 ;
  wire \_inferred__0/i__carry__1_n_6 ;
  wire \_inferred__0/i__carry__1_n_7 ;
  wire \_inferred__0/i__carry__2_n_1 ;
  wire \_inferred__0/i__carry__2_n_2 ;
  wire \_inferred__0/i__carry__2_n_3 ;
  wire \_inferred__0/i__carry__2_n_4 ;
  wire \_inferred__0/i__carry__2_n_5 ;
  wire \_inferred__0/i__carry__2_n_6 ;
  wire \_inferred__0/i__carry__2_n_7 ;
  wire \_inferred__0/i__carry_n_0 ;
  wire \_inferred__0/i__carry_n_1 ;
  wire \_inferred__0/i__carry_n_2 ;
  wire \_inferred__0/i__carry_n_3 ;
  wire \_inferred__0/i__carry_n_4 ;
  wire \_inferred__0/i__carry_n_5 ;
  wire \_inferred__0/i__carry_n_6 ;
  wire \_inferred__0/i__carry_n_7 ;
  wire clear;
  wire clk;
  wire [30:0]conv_out_d1;
  wire conv_valid_d1;
  wire conv_valid_d1_reg_n_0;
  wire i__carry__0_i_1_n_0;
  wire i__carry__0_i_2_n_0;
  wire i__carry__0_i_3_n_0;
  wire i__carry__0_i_4_n_0;
  wire i__carry__0_i_5_n_0;
  wire i__carry__0_i_6_n_0;
  wire i__carry__0_i_7_n_0;
  wire i__carry__0_i_8_n_0;
  wire i__carry__1_i_1_n_0;
  wire i__carry__1_i_2_n_0;
  wire i__carry__1_i_3_n_0;
  wire i__carry__1_i_4_n_0;
  wire i__carry__1_i_5_n_0;
  wire i__carry__1_i_6_n_0;
  wire i__carry__1_i_7_n_0;
  wire i__carry__1_i_8_n_0;
  wire i__carry__2_i_1_n_0;
  wire i__carry__2_i_2_n_0;
  wire i__carry__2_i_3_n_0;
  wire i__carry__2_i_4_n_0;
  wire i__carry__2_i_5_n_0;
  wire i__carry__2_i_6_n_0;
  wire i__carry__2_i_7_n_0;
  wire i__carry__2_i_8_n_0;
  wire i__carry_i_1_n_0;
  wire i__carry_i_2_n_0;
  wire i__carry_i_3_n_0;
  wire i__carry_i_4_n_0;
  wire i__carry_i_5_n_0;
  wire i__carry_i_6_n_0;
  wire i__carry_i_7_n_0;
  wire i__carry_i_8_n_0;
  wire [31:0]m_axis_tdata;
  wire mem_reg_bram_0_0;
  wire [31:0]p_0_in;
  wire [9:1]p_1_in;
  wire pe_valid_out;
  wire [9:0]ram_rd_addr;
  wire [1:0]tile_idx_d1;
  wire \tile_idx_d1_reg[1]_0 ;
  wire [1:0]\tile_idx_d1_reg[1]_1 ;
  wire [9:0]wr_addr;
  wire \wr_addr[0]_i_1_n_0 ;
  wire \wr_addr[8]_i_2_n_0 ;
  wire \wr_addr[9]_i_3_n_0 ;
  wire \wr_addr[9]_i_4_n_0 ;
  wire \wr_addr[9]_i_5_n_0 ;
  wire \wr_addr[9]_i_6_n_0 ;
  wire [9:0]wr_addr_d1;
  wire \wr_addr_d1[0]_i_1_n_0 ;
  wire \wr_addr_d1[1]_i_1_n_0 ;
  wire \wr_addr_d1[2]_i_1_n_0 ;
  wire \wr_addr_d1[3]_i_1_n_0 ;
  wire \wr_addr_d1[4]_i_1_n_0 ;
  wire \wr_addr_d1[5]_i_1_n_0 ;
  wire \wr_addr_d1[6]_i_1_n_0 ;
  wire \wr_addr_d1[7]_i_1_n_0 ;
  wire \wr_addr_d1[8]_i_1_n_0 ;
  wire \wr_addr_d1[9]_i_1_n_0 ;
  wire [7:7]\NLW__inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire NLW_mem_reg_bram_0_CASOUTDBITERR_UNCONNECTED;
  wire NLW_mem_reg_bram_0_CASOUTSBITERR_UNCONNECTED;
  wire NLW_mem_reg_bram_0_DBITERR_UNCONNECTED;
  wire NLW_mem_reg_bram_0_SBITERR_UNCONNECTED;
  wire [31:0]NLW_mem_reg_bram_0_CASDOUTA_UNCONNECTED;
  wire [31:0]NLW_mem_reg_bram_0_CASDOUTB_UNCONNECTED;
  wire [3:0]NLW_mem_reg_bram_0_CASDOUTPA_UNCONNECTED;
  wire [3:0]NLW_mem_reg_bram_0_CASDOUTPB_UNCONNECTED;
  wire [31:0]NLW_mem_reg_bram_0_DOUTADOUT_UNCONNECTED;
  wire [3:0]NLW_mem_reg_bram_0_DOUTPADOUTP_UNCONNECTED;
  wire [3:0]NLW_mem_reg_bram_0_DOUTPBDOUTP_UNCONNECTED;
  wire [7:0]NLW_mem_reg_bram_0_ECCPARITY_UNCONNECTED;
  wire [8:0]NLW_mem_reg_bram_0_RDADDRECC_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \_inferred__0/i__carry 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\_inferred__0/i__carry_n_0 ,\_inferred__0/i__carry_n_1 ,\_inferred__0/i__carry_n_2 ,\_inferred__0/i__carry_n_3 ,\_inferred__0/i__carry_n_4 ,\_inferred__0/i__carry_n_5 ,\_inferred__0/i__carry_n_6 ,\_inferred__0/i__carry_n_7 }),
        .DI(conv_out_d1[7:0]),
        .O(p_0_in[7:0]),
        .S({i__carry_i_1_n_0,i__carry_i_2_n_0,i__carry_i_3_n_0,i__carry_i_4_n_0,i__carry_i_5_n_0,i__carry_i_6_n_0,i__carry_i_7_n_0,i__carry_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \_inferred__0/i__carry__0 
       (.CI(\_inferred__0/i__carry_n_0 ),
        .CI_TOP(1'b0),
        .CO({\_inferred__0/i__carry__0_n_0 ,\_inferred__0/i__carry__0_n_1 ,\_inferred__0/i__carry__0_n_2 ,\_inferred__0/i__carry__0_n_3 ,\_inferred__0/i__carry__0_n_4 ,\_inferred__0/i__carry__0_n_5 ,\_inferred__0/i__carry__0_n_6 ,\_inferred__0/i__carry__0_n_7 }),
        .DI(conv_out_d1[15:8]),
        .O(p_0_in[15:8]),
        .S({i__carry__0_i_1_n_0,i__carry__0_i_2_n_0,i__carry__0_i_3_n_0,i__carry__0_i_4_n_0,i__carry__0_i_5_n_0,i__carry__0_i_6_n_0,i__carry__0_i_7_n_0,i__carry__0_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \_inferred__0/i__carry__1 
       (.CI(\_inferred__0/i__carry__0_n_0 ),
        .CI_TOP(1'b0),
        .CO({\_inferred__0/i__carry__1_n_0 ,\_inferred__0/i__carry__1_n_1 ,\_inferred__0/i__carry__1_n_2 ,\_inferred__0/i__carry__1_n_3 ,\_inferred__0/i__carry__1_n_4 ,\_inferred__0/i__carry__1_n_5 ,\_inferred__0/i__carry__1_n_6 ,\_inferred__0/i__carry__1_n_7 }),
        .DI({conv_out_d1[30],conv_out_d1[22:16]}),
        .O(p_0_in[23:16]),
        .S({i__carry__1_i_1_n_0,i__carry__1_i_2_n_0,i__carry__1_i_3_n_0,i__carry__1_i_4_n_0,i__carry__1_i_5_n_0,i__carry__1_i_6_n_0,i__carry__1_i_7_n_0,i__carry__1_i_8_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \_inferred__0/i__carry__2 
       (.CI(\_inferred__0/i__carry__1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW__inferred__0/i__carry__2_CO_UNCONNECTED [7],\_inferred__0/i__carry__2_n_1 ,\_inferred__0/i__carry__2_n_2 ,\_inferred__0/i__carry__2_n_3 ,\_inferred__0/i__carry__2_n_4 ,\_inferred__0/i__carry__2_n_5 ,\_inferred__0/i__carry__2_n_6 ,\_inferred__0/i__carry__2_n_7 }),
        .DI({1'b0,conv_out_d1[30],conv_out_d1[30],conv_out_d1[30],conv_out_d1[30],conv_out_d1[30],conv_out_d1[30],conv_out_d1[30]}),
        .O(p_0_in[31:24]),
        .S({i__carry__2_i_1_n_0,i__carry__2_i_2_n_0,i__carry__2_i_3_n_0,i__carry__2_i_4_n_0,i__carry__2_i_5_n_0,i__carry__2_i_6_n_0,i__carry__2_i_7_n_0,i__carry__2_i_8_n_0}));
  FDCE \conv_out_d1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[0]),
        .Q(conv_out_d1[0]));
  FDCE \conv_out_d1_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[10]),
        .Q(conv_out_d1[10]));
  FDCE \conv_out_d1_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[11]),
        .Q(conv_out_d1[11]));
  FDCE \conv_out_d1_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[12]),
        .Q(conv_out_d1[12]));
  FDCE \conv_out_d1_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[13]),
        .Q(conv_out_d1[13]));
  FDCE \conv_out_d1_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[14]),
        .Q(conv_out_d1[14]));
  FDCE \conv_out_d1_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[15]),
        .Q(conv_out_d1[15]));
  FDCE \conv_out_d1_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[16]),
        .Q(conv_out_d1[16]));
  FDCE \conv_out_d1_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[17]),
        .Q(conv_out_d1[17]));
  FDCE \conv_out_d1_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[18]),
        .Q(conv_out_d1[18]));
  FDCE \conv_out_d1_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[19]),
        .Q(conv_out_d1[19]));
  FDCE \conv_out_d1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[1]),
        .Q(conv_out_d1[1]));
  FDCE \conv_out_d1_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[20]),
        .Q(conv_out_d1[20]));
  FDCE \conv_out_d1_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[21]),
        .Q(conv_out_d1[21]));
  FDCE \conv_out_d1_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[22]),
        .Q(conv_out_d1[22]));
  FDCE \conv_out_d1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[2]),
        .Q(conv_out_d1[2]));
  FDCE \conv_out_d1_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[23]),
        .Q(conv_out_d1[30]));
  FDCE \conv_out_d1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[3]),
        .Q(conv_out_d1[3]));
  FDCE \conv_out_d1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[4]),
        .Q(conv_out_d1[4]));
  FDCE \conv_out_d1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[5]),
        .Q(conv_out_d1[5]));
  FDCE \conv_out_d1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[6]),
        .Q(conv_out_d1[6]));
  FDCE \conv_out_d1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[7]),
        .Q(conv_out_d1[7]));
  FDCE \conv_out_d1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[8]),
        .Q(conv_out_d1[8]));
  FDCE \conv_out_d1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(D[9]),
        .Q(conv_out_d1[9]));
  FDCE conv_valid_d1_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(conv_valid_d1),
        .Q(conv_valid_d1_reg_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_1
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[15]),
        .I3(conv_out_d1[15]),
        .O(i__carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_2
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[14]),
        .I3(conv_out_d1[14]),
        .O(i__carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_3
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[13]),
        .I3(conv_out_d1[13]),
        .O(i__carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_4
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[12]),
        .I3(conv_out_d1[12]),
        .O(i__carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_5
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[11]),
        .I3(conv_out_d1[11]),
        .O(i__carry__0_i_5_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_6
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[10]),
        .I3(conv_out_d1[10]),
        .O(i__carry__0_i_6_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_7
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[9]),
        .I3(conv_out_d1[9]),
        .O(i__carry__0_i_7_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__0_i_8
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[8]),
        .I3(conv_out_d1[8]),
        .O(i__carry__0_i_8_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_1
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[23]),
        .I3(conv_out_d1[30]),
        .O(i__carry__1_i_1_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_2
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[22]),
        .I3(conv_out_d1[22]),
        .O(i__carry__1_i_2_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_3
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[21]),
        .I3(conv_out_d1[21]),
        .O(i__carry__1_i_3_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_4
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[20]),
        .I3(conv_out_d1[20]),
        .O(i__carry__1_i_4_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_5
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[19]),
        .I3(conv_out_d1[19]),
        .O(i__carry__1_i_5_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_6
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[18]),
        .I3(conv_out_d1[18]),
        .O(i__carry__1_i_6_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_7
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[17]),
        .I3(conv_out_d1[17]),
        .O(i__carry__1_i_7_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__1_i_8
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[16]),
        .I3(conv_out_d1[16]),
        .O(i__carry__1_i_8_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_1
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[31]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_1_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_2
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[30]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_2_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_3
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[29]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_3_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_4
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[28]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_4_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_5
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[27]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_5_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_6
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[26]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_6_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_7
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[25]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_7_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry__2_i_8
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[24]),
        .I3(conv_out_d1[30]),
        .O(i__carry__2_i_8_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_1
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[7]),
        .I3(conv_out_d1[7]),
        .O(i__carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_2
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[6]),
        .I3(conv_out_d1[6]),
        .O(i__carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_3
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[5]),
        .I3(conv_out_d1[5]),
        .O(i__carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_4
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[4]),
        .I3(conv_out_d1[4]),
        .O(i__carry_i_4_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_5
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[3]),
        .I3(conv_out_d1[3]),
        .O(i__carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_6
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[2]),
        .I3(conv_out_d1[2]),
        .O(i__carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_7
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[1]),
        .I3(conv_out_d1[1]),
        .O(i__carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h1FE0)) 
    i__carry_i_8
       (.I0(tile_idx_d1[1]),
        .I1(tile_idx_d1[0]),
        .I2(m_axis_tdata[0]),
        .I3(conv_out_d1[0]),
        .O(i__carry_i_8_n_0));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d32" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d32" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "DELAYED_WRITE" *) 
  (* RTL_RAM_BITS = "28800" *) 
  (* RTL_RAM_NAME = "design_1_conv2d_tiling_wrapper_0_0/inst/u_conv2d_tiling_top/u_acc_bram/mem_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "899" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB36E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("COMMON"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .EN_ECC_PIPE("FALSE"),
    .EN_ECC_READ("FALSE"),
    .EN_ECC_WRITE("FALSE"),
    .INIT_A(36'h000000000),
    .INIT_B(36'h000000000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(36),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(36'h000000000),
    .SRVAL_B(36'h000000000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(36),
    .WRITE_WIDTH_B(36)) 
    mem_reg_bram_0
       (.ADDRARDADDR({wr_addr_d1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({ram_rd_addr,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0,1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0,1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(NLW_mem_reg_bram_0_CASDOUTA_UNCONNECTED[31:0]),
        .CASDOUTB(NLW_mem_reg_bram_0_CASDOUTB_UNCONNECTED[31:0]),
        .CASDOUTPA(NLW_mem_reg_bram_0_CASDOUTPA_UNCONNECTED[3:0]),
        .CASDOUTPB(NLW_mem_reg_bram_0_CASDOUTPB_UNCONNECTED[3:0]),
        .CASINDBITERR(1'b0),
        .CASINSBITERR(1'b0),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CASOUTDBITERR(NLW_mem_reg_bram_0_CASOUTDBITERR_UNCONNECTED),
        .CASOUTSBITERR(NLW_mem_reg_bram_0_CASOUTSBITERR_UNCONNECTED),
        .CLKARDCLK(clk),
        .CLKBWRCLK(clk),
        .DBITERR(NLW_mem_reg_bram_0_DBITERR_UNCONNECTED),
        .DINADIN(p_0_in),
        .DINBDIN({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0,1'b0,1'b0}),
        .DINPBDINP({1'b0,1'b0,1'b0,1'b0}),
        .DOUTADOUT(NLW_mem_reg_bram_0_DOUTADOUT_UNCONNECTED[31:0]),
        .DOUTBDOUT(m_axis_tdata),
        .DOUTPADOUTP(NLW_mem_reg_bram_0_DOUTPADOUTP_UNCONNECTED[3:0]),
        .DOUTPBDOUTP(NLW_mem_reg_bram_0_DOUTPBDOUTP_UNCONNECTED[3:0]),
        .ECCPARITY(NLW_mem_reg_bram_0_ECCPARITY_UNCONNECTED[7:0]),
        .ECCPIPECE(1'b1),
        .ENARDEN(1'b1),
        .ENBWREN(mem_reg_bram_0_0),
        .INJECTDBITERR(1'b0),
        .INJECTSBITERR(1'b0),
        .RDADDRECC(NLW_mem_reg_bram_0_RDADDRECC_UNCONNECTED[8:0]),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SBITERR(NLW_mem_reg_bram_0_SBITERR_UNCONNECTED),
        .SLEEP(1'b0),
        .WEA({conv_valid_d1_reg_n_0,conv_valid_d1_reg_n_0,conv_valid_d1_reg_n_0,conv_valid_d1_reg_n_0}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_10
       (.I0(wr_addr[1]),
        .I1(pe_valid_out),
        .I2(Q[1]),
        .O(ram_rd_addr[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_11
       (.I0(wr_addr[0]),
        .I1(pe_valid_out),
        .I2(Q[0]),
        .O(ram_rd_addr[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_2
       (.I0(wr_addr[9]),
        .I1(pe_valid_out),
        .I2(Q[9]),
        .O(ram_rd_addr[9]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_3
       (.I0(wr_addr[8]),
        .I1(pe_valid_out),
        .I2(Q[8]),
        .O(ram_rd_addr[8]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_4
       (.I0(wr_addr[7]),
        .I1(pe_valid_out),
        .I2(Q[7]),
        .O(ram_rd_addr[7]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_5
       (.I0(wr_addr[6]),
        .I1(pe_valid_out),
        .I2(Q[6]),
        .O(ram_rd_addr[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_6
       (.I0(wr_addr[5]),
        .I1(pe_valid_out),
        .I2(Q[5]),
        .O(ram_rd_addr[5]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_7
       (.I0(wr_addr[4]),
        .I1(pe_valid_out),
        .I2(Q[4]),
        .O(ram_rd_addr[4]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_8
       (.I0(wr_addr[3]),
        .I1(pe_valid_out),
        .I2(Q[3]),
        .O(ram_rd_addr[3]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_bram_0_i_9
       (.I0(wr_addr[2]),
        .I1(pe_valid_out),
        .I2(Q[2]),
        .O(ram_rd_addr[2]));
  FDCE \tile_idx_d1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\tile_idx_d1_reg[1]_1 [0]),
        .Q(tile_idx_d1[0]));
  FDCE \tile_idx_d1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\tile_idx_d1_reg[1]_1 [1]),
        .Q(tile_idx_d1[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \wr_addr[0]_i_1 
       (.I0(wr_addr[0]),
        .I1(clear),
        .O(\wr_addr[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \wr_addr[1]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[1]),
        .I2(wr_addr[0]),
        .O(p_1_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \wr_addr[2]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[2]),
        .I2(wr_addr[0]),
        .I3(wr_addr[1]),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \wr_addr[3]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[3]),
        .I2(wr_addr[2]),
        .I3(wr_addr[1]),
        .I4(wr_addr[0]),
        .O(p_1_in[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \wr_addr[4]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[4]),
        .I2(wr_addr[3]),
        .I3(wr_addr[2]),
        .I4(wr_addr[1]),
        .I5(wr_addr[0]),
        .O(p_1_in[4]));
  LUT6 #(
    .INIT(64'h8888888828888888)) 
    \wr_addr[5]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[5]),
        .I2(wr_addr[4]),
        .I3(wr_addr[2]),
        .I4(wr_addr[3]),
        .I5(\wr_addr[8]_i_2_n_0 ),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \wr_addr[6]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[6]),
        .I2(\wr_addr[9]_i_4_n_0 ),
        .I3(wr_addr[1]),
        .I4(wr_addr[0]),
        .O(p_1_in[6]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \wr_addr[7]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[7]),
        .I2(wr_addr[0]),
        .I3(wr_addr[1]),
        .I4(wr_addr[6]),
        .I5(\wr_addr[9]_i_4_n_0 ),
        .O(p_1_in[7]));
  LUT6 #(
    .INIT(64'h8288888888888888)) 
    \wr_addr[8]_i_1 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[8]),
        .I2(\wr_addr[8]_i_2_n_0 ),
        .I3(wr_addr[7]),
        .I4(wr_addr[6]),
        .I5(\wr_addr[9]_i_4_n_0 ),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \wr_addr[8]_i_2 
       (.I0(wr_addr[0]),
        .I1(wr_addr[1]),
        .O(\wr_addr[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h88882888)) 
    \wr_addr[9]_i_2 
       (.I0(\wr_addr[9]_i_3_n_0 ),
        .I1(wr_addr[9]),
        .I2(wr_addr[6]),
        .I3(\wr_addr[9]_i_4_n_0 ),
        .I4(\wr_addr[9]_i_5_n_0 ),
        .O(p_1_in[9]));
  LUT6 #(
    .INIT(64'h00000000FFFF7FFF)) 
    \wr_addr[9]_i_3 
       (.I0(wr_addr[7]),
        .I1(wr_addr[0]),
        .I2(wr_addr[1]),
        .I3(wr_addr[8]),
        .I4(\wr_addr[9]_i_6_n_0 ),
        .I5(clear),
        .O(\wr_addr[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \wr_addr[9]_i_4 
       (.I0(wr_addr[4]),
        .I1(wr_addr[2]),
        .I2(wr_addr[3]),
        .I3(wr_addr[5]),
        .O(\wr_addr[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \wr_addr[9]_i_5 
       (.I0(wr_addr[7]),
        .I1(wr_addr[0]),
        .I2(wr_addr[1]),
        .I3(wr_addr[8]),
        .O(\wr_addr[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \wr_addr[9]_i_6 
       (.I0(wr_addr[6]),
        .I1(wr_addr[9]),
        .I2(wr_addr[4]),
        .I3(wr_addr[5]),
        .I4(wr_addr[3]),
        .I5(wr_addr[2]),
        .O(\wr_addr[9]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[0]_i_1 
       (.I0(wr_addr[0]),
        .I1(clear),
        .O(\wr_addr_d1[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[1]_i_1 
       (.I0(wr_addr[1]),
        .I1(clear),
        .O(\wr_addr_d1[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[2]_i_1 
       (.I0(wr_addr[2]),
        .I1(clear),
        .O(\wr_addr_d1[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[3]_i_1 
       (.I0(wr_addr[3]),
        .I1(clear),
        .O(\wr_addr_d1[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[4]_i_1 
       (.I0(wr_addr[4]),
        .I1(clear),
        .O(\wr_addr_d1[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[5]_i_1 
       (.I0(wr_addr[5]),
        .I1(clear),
        .O(\wr_addr_d1[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[6]_i_1 
       (.I0(wr_addr[6]),
        .I1(clear),
        .O(\wr_addr_d1[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[7]_i_1 
       (.I0(wr_addr[7]),
        .I1(clear),
        .O(\wr_addr_d1[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[8]_i_1 
       (.I0(wr_addr[8]),
        .I1(clear),
        .O(\wr_addr_d1[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \wr_addr_d1[9]_i_1 
       (.I0(wr_addr[9]),
        .I1(clear),
        .O(\wr_addr_d1[9]_i_1_n_0 ));
  FDCE \wr_addr_d1_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[0]_i_1_n_0 ),
        .Q(wr_addr_d1[0]));
  FDCE \wr_addr_d1_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[1]_i_1_n_0 ),
        .Q(wr_addr_d1[1]));
  FDCE \wr_addr_d1_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[2]_i_1_n_0 ),
        .Q(wr_addr_d1[2]));
  FDCE \wr_addr_d1_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[3]_i_1_n_0 ),
        .Q(wr_addr_d1[3]));
  FDCE \wr_addr_d1_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[4]_i_1_n_0 ),
        .Q(wr_addr_d1[4]));
  FDCE \wr_addr_d1_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[5]_i_1_n_0 ),
        .Q(wr_addr_d1[5]));
  FDCE \wr_addr_d1_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[6]_i_1_n_0 ),
        .Q(wr_addr_d1[6]));
  FDCE \wr_addr_d1_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[7]_i_1_n_0 ),
        .Q(wr_addr_d1[7]));
  FDCE \wr_addr_d1_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[8]_i_1_n_0 ),
        .Q(wr_addr_d1[8]));
  FDCE \wr_addr_d1_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr_d1[9]_i_1_n_0 ),
        .Q(wr_addr_d1[9]));
  FDCE \wr_addr_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(\wr_addr[0]_i_1_n_0 ),
        .Q(wr_addr[0]));
  FDCE \wr_addr_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[1]),
        .Q(wr_addr[1]));
  FDCE \wr_addr_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[2]),
        .Q(wr_addr[2]));
  FDCE \wr_addr_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[3]),
        .Q(wr_addr[3]));
  FDCE \wr_addr_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[4]),
        .Q(wr_addr[4]));
  FDCE \wr_addr_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[5]),
        .Q(wr_addr[5]));
  FDCE \wr_addr_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[6]),
        .Q(wr_addr[6]));
  FDCE \wr_addr_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[7]),
        .Q(wr_addr[7]));
  FDCE \wr_addr_reg[8] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[8]),
        .Q(wr_addr[8]));
  FDCE \wr_addr_reg[9] 
       (.C(clk),
        .CE(E),
        .CLR(\tile_idx_d1_reg[1]_0 ),
        .D(p_1_in[9]),
        .Q(wr_addr[9]));
endmodule

(* ORIG_REF_NAME = "axis_fsm_ctrl" *) 
module design_1_conv2d_tiling_wrapper_0_0_axis_fsm_ctrl
   (clear,
    s_axis_tready_reg_0,
    m_axis_tvalid,
    m_axis_tlast,
    E,
    clear_reg_0,
    stream_in_accept,
    Q,
    D,
    \tile_idx_reg[1]_0 ,
    clk,
    m_axis_tlast_reg_0,
    s_axis_tvalid,
    m_axis_tready,
    \row_cnt_reg[4] ,
    s_axis_tdata);
  output clear;
  output s_axis_tready_reg_0;
  output m_axis_tvalid;
  output m_axis_tlast;
  output [0:0]E;
  output [0:0]clear_reg_0;
  output stream_in_accept;
  output [9:0]Q;
  output [7:0]D;
  output [1:0]\tile_idx_reg[1]_0 ;
  input clk;
  input m_axis_tlast_reg_0;
  input s_axis_tvalid;
  input m_axis_tready;
  input \row_cnt_reg[4] ;
  input [7:0]s_axis_tdata;

  wire [7:0]D;
  wire [0:0]E;
  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire [9:0]Q;
  wire clear;
  wire clear_i_1_n_0;
  wire [0:0]clear_reg_0;
  wire clk;
  wire m_axis_tlast;
  wire m_axis_tlast_i_1_n_0;
  wire m_axis_tlast_i_2_n_0;
  wire m_axis_tlast_i_3_n_0;
  wire m_axis_tlast_i_4_n_0;
  wire m_axis_tlast_reg_0;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire m_axis_tvalid_i_1_n_0;
  wire m_axis_tvalid_i_2_n_0;
  wire m_axis_tvalid_i_3_n_0;
  wire m_axis_tvalid_i_4_n_0;
  wire [9:0]pixel_cnt;
  wire \pixel_cnt[5]_i_2_n_0 ;
  wire \pixel_cnt[9]_i_3_n_0 ;
  wire [0:0]pixel_cnt_0;
  wire \pixel_cnt_reg_n_0_[0] ;
  wire \pixel_cnt_reg_n_0_[1] ;
  wire \pixel_cnt_reg_n_0_[2] ;
  wire \pixel_cnt_reg_n_0_[3] ;
  wire \pixel_cnt_reg_n_0_[4] ;
  wire \pixel_cnt_reg_n_0_[5] ;
  wire \pixel_cnt_reg_n_0_[6] ;
  wire \pixel_cnt_reg_n_0_[7] ;
  wire \pixel_cnt_reg_n_0_[8] ;
  wire \pixel_cnt_reg_n_0_[9] ;
  wire [9:0]rd_addr;
  wire \rd_addr[0]_i_2_n_0 ;
  wire \rd_addr[5]_i_2_n_0 ;
  wire \rd_addr[9]_i_1_n_0 ;
  wire \rd_addr[9]_i_3_n_0 ;
  wire \rd_addr[9]_i_4_n_0 ;
  wire \rd_addr[9]_i_5_n_0 ;
  wire \rd_addr[9]_i_6_n_0 ;
  wire \row_cnt_reg[4] ;
  wire [7:0]s_axis_tdata;
  wire s_axis_tready_i_1_n_0;
  wire s_axis_tready_i_2_n_0;
  wire s_axis_tready_reg_0;
  wire s_axis_tvalid;
  wire [2:0]state;
  wire [2:0]state__0;
  wire stream_in_accept;
  wire [1:0]tile_idx;
  wire \tile_idx[0]_i_1_n_0 ;
  wire \tile_idx[1]_i_1_n_0 ;
  wire \tile_idx[1]_i_2_n_0 ;
  wire [1:0]\tile_idx_reg[1]_0 ;
  wire [0:0]wait_cnt;
  wire \wait_cnt[0]_i_1_n_0 ;
  wire \wait_cnt[1]_i_1_n_0 ;
  wire \wait_cnt[2]_i_1_n_0 ;
  wire \wait_cnt[3]_i_2_n_0 ;
  wire \wait_cnt_reg_n_0_[0] ;
  wire \wait_cnt_reg_n_0_[1] ;
  wire \wait_cnt_reg_n_0_[2] ;
  wire \wait_cnt_reg_n_0_[3] ;

  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'h1D151D1D)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(state[2]),
        .I3(tile_idx[0]),
        .I4(tile_idx[1]),
        .O(state__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAEAEAEAEFFAEAE)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_3_n_0 ),
        .I1(m_axis_tlast_i_3_n_0),
        .I2(m_axis_tvalid_i_2_n_0),
        .I3(\FSM_sequential_state[2]_i_4_n_0 ),
        .I4(\FSM_sequential_state[2]_i_5_n_0 ),
        .I5(\FSM_sequential_state[2]_i_6_n_0 ),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'h040000F0)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(tile_idx[0]),
        .I1(tile_idx[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state[1]),
        .O(state__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'h00FFF03A)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(s_axis_tvalid),
        .I1(\FSM_sequential_state[2]_i_7_n_0 ),
        .I2(state[1]),
        .I3(state[0]),
        .I4(state[2]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(s_axis_tvalid),
        .I1(s_axis_tready_reg_0),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(state[0]),
        .I1(state[2]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(\pixel_cnt_reg_n_0_[8] ),
        .I1(\pixel_cnt_reg_n_0_[6] ),
        .I2(\pixel_cnt[9]_i_3_n_0 ),
        .I3(\pixel_cnt_reg_n_0_[7] ),
        .I4(\pixel_cnt_reg_n_0_[9] ),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'hFFEF)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(\wait_cnt_reg_n_0_[1] ),
        .I1(\wait_cnt_reg_n_0_[2] ),
        .I2(\wait_cnt_reg_n_0_[3] ),
        .I3(\wait_cnt_reg_n_0_[0] ),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_WAIT_PIPE:010,S_CHECK_TILE:011,S_SEND_DATA:101,S_COMPUTE:001,S_PREP_FLUSH:100" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(clk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(state__0[0]),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_WAIT_PIPE:010,S_CHECK_TILE:011,S_SEND_DATA:101,S_COMPUTE:001,S_PREP_FLUSH:100" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(clk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(\FSM_sequential_state[1]_i_1_n_0 ),
        .Q(state[1]));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_WAIT_PIPE:010,S_CHECK_TILE:011,S_SEND_DATA:101,S_COMPUTE:001,S_PREP_FLUSH:100" *) 
  FDCE \FSM_sequential_state_reg[2] 
       (.C(clk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(state__0[2]),
        .Q(state[2]));
  LUT6 #(
    .INIT(64'h00000000B00FB000)) 
    clear_i_1
       (.I0(tile_idx[0]),
        .I1(tile_idx[1]),
        .I2(state[0]),
        .I3(state[1]),
        .I4(s_axis_tvalid),
        .I5(state[2]),
        .O(clear_i_1_n_0));
  FDCE clear_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(m_axis_tlast_reg_0),
        .D(clear_i_1_n_0),
        .Q(clear));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \col_cnt[4]_i_1 
       (.I0(clear),
        .I1(s_axis_tready_reg_0),
        .I2(s_axis_tvalid),
        .O(clear_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \line1_reg[30][7]_srl31_i_1 
       (.I0(s_axis_tready_reg_0),
        .I1(s_axis_tvalid),
        .O(stream_in_accept));
  LUT6 #(
    .INIT(64'h5C5C505408080000)) 
    m_axis_tlast_i_1
       (.I0(m_axis_tlast_i_2_n_0),
        .I1(state[0]),
        .I2(state[1]),
        .I3(m_axis_tlast_i_3_n_0),
        .I4(m_axis_tvalid_i_2_n_0),
        .I5(m_axis_tlast),
        .O(m_axis_tlast_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'h00000080)) 
    m_axis_tlast_i_2
       (.I0(m_axis_tlast_i_4_n_0),
        .I1(Q[8]),
        .I2(Q[7]),
        .I3(Q[3]),
        .I4(m_axis_tvalid_i_3_n_0),
        .O(m_axis_tlast_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    m_axis_tlast_i_3
       (.I0(state[2]),
        .I1(m_axis_tready),
        .O(m_axis_tlast_i_3_n_0));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    m_axis_tlast_i_4
       (.I0(state[2]),
        .I1(m_axis_tready),
        .I2(Q[2]),
        .I3(state[1]),
        .I4(Q[1]),
        .I5(Q[0]),
        .O(m_axis_tlast_i_4_n_0));
  FDCE m_axis_tlast_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(m_axis_tlast_reg_0),
        .D(m_axis_tlast_i_1_n_0),
        .Q(m_axis_tlast));
  LUT6 #(
    .INIT(64'hFFBFFFF0000000F0)) 
    m_axis_tvalid_i_1
       (.I0(m_axis_tvalid_i_2_n_0),
        .I1(m_axis_tready),
        .I2(state[2]),
        .I3(state[1]),
        .I4(state[0]),
        .I5(m_axis_tvalid),
        .O(m_axis_tvalid_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFEFFFF)) 
    m_axis_tvalid_i_2
       (.I0(m_axis_tvalid_i_3_n_0),
        .I1(Q[3]),
        .I2(m_axis_tvalid_i_4_n_0),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[0]),
        .O(m_axis_tvalid_i_2_n_0));
  LUT4 #(
    .INIT(16'hFFEF)) 
    m_axis_tvalid_i_3
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[9]),
        .I3(Q[6]),
        .O(m_axis_tvalid_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    m_axis_tvalid_i_4
       (.I0(Q[7]),
        .I1(Q[8]),
        .O(m_axis_tvalid_i_4_n_0));
  FDCE m_axis_tvalid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(m_axis_tlast_reg_0),
        .D(m_axis_tvalid_i_1_n_0),
        .Q(m_axis_tvalid));
  LUT2 #(
    .INIT(4'h2)) 
    \pixel_cnt[0]_i_1 
       (.I0(state[0]),
        .I1(\pixel_cnt_reg_n_0_[0] ),
        .O(pixel_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \pixel_cnt[1]_i_1 
       (.I0(s_axis_tready_i_2_n_0),
        .I1(\pixel_cnt_reg_n_0_[1] ),
        .I2(\pixel_cnt_reg_n_0_[0] ),
        .O(pixel_cnt[1]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \pixel_cnt[2]_i_1 
       (.I0(s_axis_tready_i_2_n_0),
        .I1(\pixel_cnt_reg_n_0_[2] ),
        .I2(\pixel_cnt_reg_n_0_[0] ),
        .I3(\pixel_cnt_reg_n_0_[1] ),
        .O(pixel_cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \pixel_cnt[3]_i_1 
       (.I0(s_axis_tready_i_2_n_0),
        .I1(\pixel_cnt_reg_n_0_[3] ),
        .I2(\pixel_cnt_reg_n_0_[1] ),
        .I3(\pixel_cnt_reg_n_0_[0] ),
        .I4(\pixel_cnt_reg_n_0_[2] ),
        .O(pixel_cnt[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \pixel_cnt[4]_i_1 
       (.I0(s_axis_tready_i_2_n_0),
        .I1(\pixel_cnt_reg_n_0_[4] ),
        .I2(\pixel_cnt_reg_n_0_[2] ),
        .I3(\pixel_cnt_reg_n_0_[0] ),
        .I4(\pixel_cnt_reg_n_0_[1] ),
        .I5(\pixel_cnt_reg_n_0_[3] ),
        .O(pixel_cnt[4]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'h82)) 
    \pixel_cnt[5]_i_1 
       (.I0(s_axis_tready_i_2_n_0),
        .I1(\pixel_cnt_reg_n_0_[5] ),
        .I2(\pixel_cnt[5]_i_2_n_0 ),
        .O(pixel_cnt[5]));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \pixel_cnt[5]_i_2 
       (.I0(\pixel_cnt_reg_n_0_[3] ),
        .I1(\pixel_cnt_reg_n_0_[1] ),
        .I2(\pixel_cnt_reg_n_0_[0] ),
        .I3(\pixel_cnt_reg_n_0_[2] ),
        .I4(\pixel_cnt_reg_n_0_[4] ),
        .O(\pixel_cnt[5]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h82)) 
    \pixel_cnt[6]_i_1 
       (.I0(\FSM_sequential_state[2]_i_5_n_0 ),
        .I1(\pixel_cnt_reg_n_0_[6] ),
        .I2(\pixel_cnt[9]_i_3_n_0 ),
        .O(pixel_cnt[6]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h8288)) 
    \pixel_cnt[7]_i_1 
       (.I0(\FSM_sequential_state[2]_i_5_n_0 ),
        .I1(\pixel_cnt_reg_n_0_[7] ),
        .I2(\pixel_cnt[9]_i_3_n_0 ),
        .I3(\pixel_cnt_reg_n_0_[6] ),
        .O(pixel_cnt[7]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'h88288888)) 
    \pixel_cnt[8]_i_1 
       (.I0(\FSM_sequential_state[2]_i_5_n_0 ),
        .I1(\pixel_cnt_reg_n_0_[8] ),
        .I2(\pixel_cnt_reg_n_0_[6] ),
        .I3(\pixel_cnt[9]_i_3_n_0 ),
        .I4(\pixel_cnt_reg_n_0_[7] ),
        .O(pixel_cnt[8]));
  LUT5 #(
    .INIT(32'h000000D5)) 
    \pixel_cnt[9]_i_1 
       (.I0(state[0]),
        .I1(s_axis_tvalid),
        .I2(s_axis_tready_reg_0),
        .I3(state[2]),
        .I4(state[1]),
        .O(pixel_cnt_0));
  LUT6 #(
    .INIT(64'h8828888888888888)) 
    \pixel_cnt[9]_i_2 
       (.I0(\FSM_sequential_state[2]_i_5_n_0 ),
        .I1(\pixel_cnt_reg_n_0_[9] ),
        .I2(\pixel_cnt_reg_n_0_[7] ),
        .I3(\pixel_cnt[9]_i_3_n_0 ),
        .I4(\pixel_cnt_reg_n_0_[6] ),
        .I5(\pixel_cnt_reg_n_0_[8] ),
        .O(pixel_cnt[9]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \pixel_cnt[9]_i_3 
       (.I0(\pixel_cnt_reg_n_0_[4] ),
        .I1(\pixel_cnt_reg_n_0_[2] ),
        .I2(\pixel_cnt_reg_n_0_[0] ),
        .I3(\pixel_cnt_reg_n_0_[1] ),
        .I4(\pixel_cnt_reg_n_0_[3] ),
        .I5(\pixel_cnt_reg_n_0_[5] ),
        .O(\pixel_cnt[9]_i_3_n_0 ));
  FDCE \pixel_cnt_reg[0] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[0]),
        .Q(\pixel_cnt_reg_n_0_[0] ));
  FDCE \pixel_cnt_reg[1] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[1]),
        .Q(\pixel_cnt_reg_n_0_[1] ));
  FDCE \pixel_cnt_reg[2] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[2]),
        .Q(\pixel_cnt_reg_n_0_[2] ));
  FDCE \pixel_cnt_reg[3] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[3]),
        .Q(\pixel_cnt_reg_n_0_[3] ));
  FDCE \pixel_cnt_reg[4] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[4]),
        .Q(\pixel_cnt_reg_n_0_[4] ));
  FDCE \pixel_cnt_reg[5] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[5]),
        .Q(\pixel_cnt_reg_n_0_[5] ));
  FDCE \pixel_cnt_reg[6] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[6]),
        .Q(\pixel_cnt_reg_n_0_[6] ));
  FDCE \pixel_cnt_reg[7] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[7]),
        .Q(\pixel_cnt_reg_n_0_[7] ));
  FDCE \pixel_cnt_reg[8] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[8]),
        .Q(\pixel_cnt_reg_n_0_[8] ));
  FDCE \pixel_cnt_reg[9] 
       (.C(clk),
        .CE(pixel_cnt_0),
        .CLR(m_axis_tlast_reg_0),
        .D(pixel_cnt[9]),
        .Q(\pixel_cnt_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[0]_i_1 
       (.I0(s_axis_tdata[0]),
        .I1(clear),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[1]_i_1 
       (.I0(s_axis_tdata[1]),
        .I1(clear),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[2]_i_1 
       (.I0(s_axis_tdata[2]),
        .I1(clear),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[3]_i_1 
       (.I0(s_axis_tdata[3]),
        .I1(clear),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[4]_i_1 
       (.I0(s_axis_tdata[4]),
        .I1(clear),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[5]_i_1 
       (.I0(s_axis_tdata[5]),
        .I1(clear),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[6]_i_1 
       (.I0(s_axis_tdata[6]),
        .I1(clear),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_0[7]_i_1 
       (.I0(s_axis_tdata[7]),
        .I1(clear),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'h000020F0)) 
    \rd_addr[0]_i_1 
       (.I0(\rd_addr[0]_i_2_n_0 ),
        .I1(Q[0]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state[1]),
        .O(rd_addr[0]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFDFFF)) 
    \rd_addr[0]_i_2 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[8]),
        .I3(Q[7]),
        .I4(Q[3]),
        .I5(m_axis_tvalid_i_3_n_0),
        .O(\rd_addr[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \rd_addr[1]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[1]),
        .I2(Q[0]),
        .O(rd_addr[1]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \rd_addr[2]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .O(rd_addr[2]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \rd_addr[3]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[0]),
        .I4(Q[2]),
        .O(rd_addr[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \rd_addr[4]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(rd_addr[4]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \rd_addr[5]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[5]),
        .I2(Q[3]),
        .I3(\rd_addr[5]_i_2_n_0 ),
        .I4(Q[2]),
        .I5(Q[4]),
        .O(rd_addr[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \rd_addr[5]_i_2 
       (.I0(Q[0]),
        .I1(Q[1]),
        .O(\rd_addr[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \rd_addr[6]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[6]),
        .I2(\rd_addr[9]_i_4_n_0 ),
        .O(rd_addr[6]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \rd_addr[7]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[7]),
        .I2(\rd_addr[9]_i_4_n_0 ),
        .I3(Q[6]),
        .O(rd_addr[7]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \rd_addr[8]_i_1 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[8]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(\rd_addr[9]_i_4_n_0 ),
        .O(rd_addr[8]));
  LUT6 #(
    .INIT(64'h00300000AA00FFFF)) 
    \rd_addr[9]_i_1 
       (.I0(m_axis_tready),
        .I1(tile_idx[0]),
        .I2(tile_idx[1]),
        .I3(state[2]),
        .I4(state[0]),
        .I5(state[1]),
        .O(\rd_addr[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \rd_addr[9]_i_2 
       (.I0(\rd_addr[9]_i_3_n_0 ),
        .I1(Q[9]),
        .I2(Q[7]),
        .I3(Q[8]),
        .I4(Q[6]),
        .I5(\rd_addr[9]_i_4_n_0 ),
        .O(rd_addr[9]));
  LUT6 #(
    .INIT(64'hFFFFFFFB00000000)) 
    \rd_addr[9]_i_3 
       (.I0(Q[0]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(\rd_addr[9]_i_5_n_0 ),
        .I4(m_axis_tvalid_i_3_n_0),
        .I5(\rd_addr[9]_i_6_n_0 ),
        .O(\rd_addr[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \rd_addr[9]_i_4 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[5]),
        .O(\rd_addr[9]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'hF7)) 
    \rd_addr[9]_i_5 
       (.I0(Q[8]),
        .I1(Q[7]),
        .I2(Q[3]),
        .O(\rd_addr[9]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rd_addr[9]_i_6 
       (.I0(state[0]),
        .I1(state[1]),
        .O(\rd_addr[9]_i_6_n_0 ));
  FDCE \rd_addr_reg[0] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[0]),
        .Q(Q[0]));
  FDCE \rd_addr_reg[1] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[1]),
        .Q(Q[1]));
  FDCE \rd_addr_reg[2] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[2]),
        .Q(Q[2]));
  FDCE \rd_addr_reg[3] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[3]),
        .Q(Q[3]));
  FDCE \rd_addr_reg[4] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[4]),
        .Q(Q[4]));
  FDCE \rd_addr_reg[5] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[5]),
        .Q(Q[5]));
  FDCE \rd_addr_reg[6] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[6]),
        .Q(Q[6]));
  FDCE \rd_addr_reg[7] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[7]),
        .Q(Q[7]));
  FDCE \rd_addr_reg[8] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[8]),
        .Q(Q[8]));
  FDCE \rd_addr_reg[9] 
       (.C(clk),
        .CE(\rd_addr[9]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(rd_addr[9]),
        .Q(Q[9]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'hFF08)) 
    \row_cnt[4]_i_1 
       (.I0(s_axis_tvalid),
        .I1(s_axis_tready_reg_0),
        .I2(\row_cnt_reg[4] ),
        .I3(clear),
        .O(E));
  LUT6 #(
    .INIT(64'hFFFFFFF2000000FA)) 
    s_axis_tready_i_1
       (.I0(state[0]),
        .I1(s_axis_tvalid),
        .I2(s_axis_tready_i_2_n_0),
        .I3(state[1]),
        .I4(state[2]),
        .I5(s_axis_tready_reg_0),
        .O(s_axis_tready_i_1_n_0));
  LUT6 #(
    .INIT(64'hF7FFFFFF00000000)) 
    s_axis_tready_i_2
       (.I0(\pixel_cnt_reg_n_0_[9] ),
        .I1(\pixel_cnt_reg_n_0_[7] ),
        .I2(\pixel_cnt[9]_i_3_n_0 ),
        .I3(\pixel_cnt_reg_n_0_[6] ),
        .I4(\pixel_cnt_reg_n_0_[8] ),
        .I5(\FSM_sequential_state[2]_i_5_n_0 ),
        .O(s_axis_tready_i_2_n_0));
  FDCE s_axis_tready_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(m_axis_tlast_reg_0),
        .D(s_axis_tready_i_1_n_0),
        .Q(s_axis_tready_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tile_idx[0]_i_1 
       (.I0(state[1]),
        .I1(tile_idx[0]),
        .O(\tile_idx[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0B00000F)) 
    \tile_idx[1]_i_1 
       (.I0(tile_idx[0]),
        .I1(tile_idx[1]),
        .I2(state[2]),
        .I3(state[0]),
        .I4(state[1]),
        .O(\tile_idx[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \tile_idx[1]_i_2 
       (.I0(state[1]),
        .I1(tile_idx[1]),
        .I2(tile_idx[0]),
        .O(\tile_idx[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tile_idx_d1[0]_i_1 
       (.I0(tile_idx[0]),
        .I1(clear),
        .O(\tile_idx_reg[1]_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tile_idx_d1[1]_i_1 
       (.I0(tile_idx[1]),
        .I1(clear),
        .O(\tile_idx_reg[1]_0 [1]));
  FDCE \tile_idx_reg[0] 
       (.C(clk),
        .CE(\tile_idx[1]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(\tile_idx[0]_i_1_n_0 ),
        .Q(tile_idx[0]));
  FDCE \tile_idx_reg[1] 
       (.C(clk),
        .CE(\tile_idx[1]_i_1_n_0 ),
        .CLR(m_axis_tlast_reg_0),
        .D(\tile_idx[1]_i_2_n_0 ),
        .Q(tile_idx[1]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h44404444)) 
    \wait_cnt[0]_i_1 
       (.I0(\wait_cnt_reg_n_0_[0] ),
        .I1(state[1]),
        .I2(\wait_cnt_reg_n_0_[1] ),
        .I3(\wait_cnt_reg_n_0_[2] ),
        .I4(\wait_cnt_reg_n_0_[3] ),
        .O(\wait_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \wait_cnt[1]_i_1 
       (.I0(state[1]),
        .I1(\wait_cnt_reg_n_0_[0] ),
        .I2(\wait_cnt_reg_n_0_[1] ),
        .O(\wait_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'h28A0)) 
    \wait_cnt[2]_i_1 
       (.I0(state[1]),
        .I1(\wait_cnt_reg_n_0_[0] ),
        .I2(\wait_cnt_reg_n_0_[2] ),
        .I3(\wait_cnt_reg_n_0_[1] ),
        .O(\wait_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000010000000CCCC)) 
    \wait_cnt[3]_i_1 
       (.I0(\FSM_sequential_state[2]_i_6_n_0 ),
        .I1(state[1]),
        .I2(s_axis_tvalid),
        .I3(s_axis_tready_reg_0),
        .I4(state[2]),
        .I5(state[0]),
        .O(wait_cnt));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h28A0A080)) 
    \wait_cnt[3]_i_2 
       (.I0(state[1]),
        .I1(\wait_cnt_reg_n_0_[0] ),
        .I2(\wait_cnt_reg_n_0_[3] ),
        .I3(\wait_cnt_reg_n_0_[2] ),
        .I4(\wait_cnt_reg_n_0_[1] ),
        .O(\wait_cnt[3]_i_2_n_0 ));
  FDCE \wait_cnt_reg[0] 
       (.C(clk),
        .CE(wait_cnt),
        .CLR(m_axis_tlast_reg_0),
        .D(\wait_cnt[0]_i_1_n_0 ),
        .Q(\wait_cnt_reg_n_0_[0] ));
  FDCE \wait_cnt_reg[1] 
       (.C(clk),
        .CE(wait_cnt),
        .CLR(m_axis_tlast_reg_0),
        .D(\wait_cnt[1]_i_1_n_0 ),
        .Q(\wait_cnt_reg_n_0_[1] ));
  FDCE \wait_cnt_reg[2] 
       (.C(clk),
        .CE(wait_cnt),
        .CLR(m_axis_tlast_reg_0),
        .D(\wait_cnt[2]_i_1_n_0 ),
        .Q(\wait_cnt_reg_n_0_[2] ));
  FDCE \wait_cnt_reg[3] 
       (.C(clk),
        .CE(wait_cnt),
        .CLR(m_axis_tlast_reg_0),
        .D(\wait_cnt[3]_i_2_n_0 ),
        .Q(\wait_cnt_reg_n_0_[3] ));
endmodule

(* ORIG_REF_NAME = "conv2d_tiling_top" *) 
module design_1_conv2d_tiling_wrapper_0_0_conv2d_tiling_top
   (m_axis_tdata,
    rst_n_0,
    s_axis_tready_reg,
    m_axis_tvalid,
    m_axis_tlast,
    s_axis_tdata,
    clk,
    s_axis_tvalid,
    m_axis_tready,
    rst_n,
    Q,
    \k22_r_reg[7]_0 ,
    \k21_r_reg[7]_0 ,
    \k20_r_reg[7]_0 ,
    \k12_r_reg[7]_0 ,
    \k11_r_reg[7]_0 ,
    \k10_r_reg[7]_0 ,
    \k02_r_reg[7]_0 ,
    \k01_r_reg[7]_0 );
  output [31:0]m_axis_tdata;
  output rst_n_0;
  output s_axis_tready_reg;
  output m_axis_tvalid;
  output m_axis_tlast;
  input [7:0]s_axis_tdata;
  input clk;
  input s_axis_tvalid;
  input m_axis_tready;
  input rst_n;
  input [7:0]Q;
  input [7:0]\k22_r_reg[7]_0 ;
  input [7:0]\k21_r_reg[7]_0 ;
  input [7:0]\k20_r_reg[7]_0 ;
  input [7:0]\k12_r_reg[7]_0 ;
  input [7:0]\k11_r_reg[7]_0 ;
  input [7:0]\k10_r_reg[7]_0 ;
  input [7:0]\k02_r_reg[7]_0 ;
  input [7:0]\k01_r_reg[7]_0 ;

  wire [14:12]C;
  wire [7:0]Q;
  wire clear;
  wire clk;
  wire conv_valid_d1;
  wire [7:0]k00_r;
  wire [7:0]k01_r;
  wire [7:0]\k01_r_reg[7]_0 ;
  wire [7:0]k02_r;
  wire [7:0]\k02_r_reg[7]_0 ;
  wire [7:0]k10_r;
  wire [7:0]\k10_r_reg[7]_0 ;
  wire [7:0]k11_r;
  wire [7:0]\k11_r_reg[7]_0 ;
  wire [7:0]k12_r;
  wire [7:0]\k12_r_reg[7]_0 ;
  wire [7:0]k20_r;
  wire [7:0]\k20_r_reg[7]_0 ;
  wire [7:0]k21_r;
  wire [7:0]\k21_r_reg[7]_0 ;
  wire [7:0]k22_r;
  wire [7:0]\k22_r_reg[7]_0 ;
  wire lb_valid_out;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [14:12]p01;
  wire [14:12]p02;
  wire [14:12]p10;
  wire [14:12]p11;
  wire [14:12]p12;
  wire [14:12]p20;
  wire [14:12]p21;
  wire pe_valid_out;
  wire [0:0]r2_0;
  wire [9:0]rd_addr_0;
  wire rst_n;
  wire rst_n_0;
  wire [7:0]s_axis_tdata;
  wire s_axis_tready_reg;
  wire s_axis_tvalid;
  wire stream_in_accept;
  wire [22:0]sum_result;
  wire u_conv_pe_n_1;
  wire u_conv_pe_n_11;
  wire u_conv_pe_n_12;
  wire u_conv_pe_n_122;
  wire u_conv_pe_n_123;
  wire u_conv_pe_n_124;
  wire u_conv_pe_n_125;
  wire u_conv_pe_n_126;
  wire u_conv_pe_n_127;
  wire u_conv_pe_n_128;
  wire u_conv_pe_n_129;
  wire u_conv_pe_n_13;
  wire u_conv_pe_n_130;
  wire u_conv_pe_n_131;
  wire u_conv_pe_n_132;
  wire u_conv_pe_n_133;
  wire u_conv_pe_n_134;
  wire u_conv_pe_n_135;
  wire u_conv_pe_n_136;
  wire u_conv_pe_n_137;
  wire u_conv_pe_n_138;
  wire u_conv_pe_n_139;
  wire u_conv_pe_n_14;
  wire u_conv_pe_n_140;
  wire u_conv_pe_n_141;
  wire u_conv_pe_n_142;
  wire u_conv_pe_n_143;
  wire u_conv_pe_n_144;
  wire u_conv_pe_n_145;
  wire u_conv_pe_n_146;
  wire u_conv_pe_n_147;
  wire u_conv_pe_n_149;
  wire u_conv_pe_n_15;
  wire u_conv_pe_n_16;
  wire u_conv_pe_n_17;
  wire u_conv_pe_n_2;
  wire u_conv_pe_n_21;
  wire u_conv_pe_n_22;
  wire u_conv_pe_n_23;
  wire u_conv_pe_n_24;
  wire u_conv_pe_n_25;
  wire u_conv_pe_n_26;
  wire u_conv_pe_n_27;
  wire u_conv_pe_n_3;
  wire u_conv_pe_n_31;
  wire u_conv_pe_n_32;
  wire u_conv_pe_n_33;
  wire u_conv_pe_n_34;
  wire u_conv_pe_n_35;
  wire u_conv_pe_n_36;
  wire u_conv_pe_n_37;
  wire u_conv_pe_n_4;
  wire u_conv_pe_n_41;
  wire u_conv_pe_n_42;
  wire u_conv_pe_n_43;
  wire u_conv_pe_n_44;
  wire u_conv_pe_n_45;
  wire u_conv_pe_n_46;
  wire u_conv_pe_n_47;
  wire u_conv_pe_n_5;
  wire u_conv_pe_n_51;
  wire u_conv_pe_n_52;
  wire u_conv_pe_n_53;
  wire u_conv_pe_n_54;
  wire u_conv_pe_n_55;
  wire u_conv_pe_n_56;
  wire u_conv_pe_n_57;
  wire u_conv_pe_n_6;
  wire u_conv_pe_n_61;
  wire u_conv_pe_n_62;
  wire u_conv_pe_n_63;
  wire u_conv_pe_n_64;
  wire u_conv_pe_n_65;
  wire u_conv_pe_n_66;
  wire u_conv_pe_n_67;
  wire u_conv_pe_n_7;
  wire u_conv_pe_n_71;
  wire u_conv_pe_n_72;
  wire u_conv_pe_n_73;
  wire u_conv_pe_n_74;
  wire u_conv_pe_n_75;
  wire u_conv_pe_n_76;
  wire u_conv_pe_n_77;
  wire u_conv_pe_n_78;
  wire u_conv_pe_n_79;
  wire u_conv_pe_n_80;
  wire u_conv_pe_n_81;
  wire u_conv_pe_n_82;
  wire u_conv_pe_n_83;
  wire u_conv_pe_n_84;
  wire u_conv_pe_n_85;
  wire u_conv_pe_n_86;
  wire u_conv_pe_n_87;
  wire u_conv_pe_n_88;
  wire u_conv_pe_n_89;
  wire u_conv_pe_n_90;
  wire u_conv_pe_n_91;
  wire u_conv_pe_n_92;
  wire u_conv_pe_n_93;
  wire u_conv_pe_n_94;
  wire u_conv_pe_n_95;
  wire u_fsm_n_17;
  wire u_fsm_n_18;
  wire u_fsm_n_19;
  wire u_fsm_n_20;
  wire u_fsm_n_21;
  wire u_fsm_n_22;
  wire u_fsm_n_23;
  wire u_fsm_n_24;
  wire u_fsm_n_25;
  wire u_fsm_n_26;
  wire u_fsm_n_4;
  wire u_line_buffer_n_0;
  wire u_line_buffer_n_1;
  wire u_line_buffer_n_10;
  wire u_line_buffer_n_100;
  wire u_line_buffer_n_101;
  wire u_line_buffer_n_102;
  wire u_line_buffer_n_103;
  wire u_line_buffer_n_104;
  wire u_line_buffer_n_105;
  wire u_line_buffer_n_106;
  wire u_line_buffer_n_107;
  wire u_line_buffer_n_108;
  wire u_line_buffer_n_109;
  wire u_line_buffer_n_11;
  wire u_line_buffer_n_110;
  wire u_line_buffer_n_111;
  wire u_line_buffer_n_112;
  wire u_line_buffer_n_113;
  wire u_line_buffer_n_114;
  wire u_line_buffer_n_115;
  wire u_line_buffer_n_116;
  wire u_line_buffer_n_117;
  wire u_line_buffer_n_118;
  wire u_line_buffer_n_119;
  wire u_line_buffer_n_12;
  wire u_line_buffer_n_120;
  wire u_line_buffer_n_121;
  wire u_line_buffer_n_122;
  wire u_line_buffer_n_123;
  wire u_line_buffer_n_124;
  wire u_line_buffer_n_125;
  wire u_line_buffer_n_126;
  wire u_line_buffer_n_127;
  wire u_line_buffer_n_128;
  wire u_line_buffer_n_129;
  wire u_line_buffer_n_13;
  wire u_line_buffer_n_130;
  wire u_line_buffer_n_131;
  wire u_line_buffer_n_132;
  wire u_line_buffer_n_133;
  wire u_line_buffer_n_134;
  wire u_line_buffer_n_135;
  wire u_line_buffer_n_136;
  wire u_line_buffer_n_137;
  wire u_line_buffer_n_138;
  wire u_line_buffer_n_139;
  wire u_line_buffer_n_14;
  wire u_line_buffer_n_140;
  wire u_line_buffer_n_141;
  wire u_line_buffer_n_142;
  wire u_line_buffer_n_143;
  wire u_line_buffer_n_144;
  wire u_line_buffer_n_145;
  wire u_line_buffer_n_146;
  wire u_line_buffer_n_147;
  wire u_line_buffer_n_148;
  wire u_line_buffer_n_149;
  wire u_line_buffer_n_15;
  wire u_line_buffer_n_150;
  wire u_line_buffer_n_151;
  wire u_line_buffer_n_152;
  wire u_line_buffer_n_153;
  wire u_line_buffer_n_154;
  wire u_line_buffer_n_155;
  wire u_line_buffer_n_156;
  wire u_line_buffer_n_157;
  wire u_line_buffer_n_158;
  wire u_line_buffer_n_159;
  wire u_line_buffer_n_16;
  wire u_line_buffer_n_160;
  wire u_line_buffer_n_161;
  wire u_line_buffer_n_162;
  wire u_line_buffer_n_163;
  wire u_line_buffer_n_164;
  wire u_line_buffer_n_165;
  wire u_line_buffer_n_166;
  wire u_line_buffer_n_167;
  wire u_line_buffer_n_168;
  wire u_line_buffer_n_169;
  wire u_line_buffer_n_17;
  wire u_line_buffer_n_170;
  wire u_line_buffer_n_171;
  wire u_line_buffer_n_172;
  wire u_line_buffer_n_173;
  wire u_line_buffer_n_174;
  wire u_line_buffer_n_175;
  wire u_line_buffer_n_176;
  wire u_line_buffer_n_177;
  wire u_line_buffer_n_178;
  wire u_line_buffer_n_179;
  wire u_line_buffer_n_18;
  wire u_line_buffer_n_180;
  wire u_line_buffer_n_181;
  wire u_line_buffer_n_182;
  wire u_line_buffer_n_183;
  wire u_line_buffer_n_184;
  wire u_line_buffer_n_185;
  wire u_line_buffer_n_186;
  wire u_line_buffer_n_187;
  wire u_line_buffer_n_188;
  wire u_line_buffer_n_189;
  wire u_line_buffer_n_19;
  wire u_line_buffer_n_190;
  wire u_line_buffer_n_191;
  wire u_line_buffer_n_192;
  wire u_line_buffer_n_193;
  wire u_line_buffer_n_194;
  wire u_line_buffer_n_195;
  wire u_line_buffer_n_196;
  wire u_line_buffer_n_197;
  wire u_line_buffer_n_198;
  wire u_line_buffer_n_199;
  wire u_line_buffer_n_2;
  wire u_line_buffer_n_20;
  wire u_line_buffer_n_200;
  wire u_line_buffer_n_201;
  wire u_line_buffer_n_202;
  wire u_line_buffer_n_203;
  wire u_line_buffer_n_204;
  wire u_line_buffer_n_205;
  wire u_line_buffer_n_206;
  wire u_line_buffer_n_207;
  wire u_line_buffer_n_208;
  wire u_line_buffer_n_209;
  wire u_line_buffer_n_21;
  wire u_line_buffer_n_210;
  wire u_line_buffer_n_211;
  wire u_line_buffer_n_212;
  wire u_line_buffer_n_213;
  wire u_line_buffer_n_214;
  wire u_line_buffer_n_215;
  wire u_line_buffer_n_216;
  wire u_line_buffer_n_217;
  wire u_line_buffer_n_218;
  wire u_line_buffer_n_219;
  wire u_line_buffer_n_22;
  wire u_line_buffer_n_220;
  wire u_line_buffer_n_221;
  wire u_line_buffer_n_222;
  wire u_line_buffer_n_223;
  wire u_line_buffer_n_224;
  wire u_line_buffer_n_225;
  wire u_line_buffer_n_226;
  wire u_line_buffer_n_227;
  wire u_line_buffer_n_228;
  wire u_line_buffer_n_229;
  wire u_line_buffer_n_23;
  wire u_line_buffer_n_230;
  wire u_line_buffer_n_231;
  wire u_line_buffer_n_232;
  wire u_line_buffer_n_233;
  wire u_line_buffer_n_234;
  wire u_line_buffer_n_235;
  wire u_line_buffer_n_236;
  wire u_line_buffer_n_237;
  wire u_line_buffer_n_238;
  wire u_line_buffer_n_239;
  wire u_line_buffer_n_24;
  wire u_line_buffer_n_240;
  wire u_line_buffer_n_241;
  wire u_line_buffer_n_242;
  wire u_line_buffer_n_243;
  wire u_line_buffer_n_244;
  wire u_line_buffer_n_245;
  wire u_line_buffer_n_246;
  wire u_line_buffer_n_247;
  wire u_line_buffer_n_248;
  wire u_line_buffer_n_249;
  wire u_line_buffer_n_25;
  wire u_line_buffer_n_250;
  wire u_line_buffer_n_251;
  wire u_line_buffer_n_252;
  wire u_line_buffer_n_253;
  wire u_line_buffer_n_254;
  wire u_line_buffer_n_255;
  wire u_line_buffer_n_256;
  wire u_line_buffer_n_257;
  wire u_line_buffer_n_258;
  wire u_line_buffer_n_259;
  wire u_line_buffer_n_26;
  wire u_line_buffer_n_260;
  wire u_line_buffer_n_261;
  wire u_line_buffer_n_262;
  wire u_line_buffer_n_263;
  wire u_line_buffer_n_264;
  wire u_line_buffer_n_265;
  wire u_line_buffer_n_266;
  wire u_line_buffer_n_267;
  wire u_line_buffer_n_268;
  wire u_line_buffer_n_269;
  wire u_line_buffer_n_27;
  wire u_line_buffer_n_270;
  wire u_line_buffer_n_271;
  wire u_line_buffer_n_272;
  wire u_line_buffer_n_273;
  wire u_line_buffer_n_274;
  wire u_line_buffer_n_275;
  wire u_line_buffer_n_276;
  wire u_line_buffer_n_277;
  wire u_line_buffer_n_278;
  wire u_line_buffer_n_279;
  wire u_line_buffer_n_28;
  wire u_line_buffer_n_280;
  wire u_line_buffer_n_281;
  wire u_line_buffer_n_282;
  wire u_line_buffer_n_283;
  wire u_line_buffer_n_284;
  wire u_line_buffer_n_285;
  wire u_line_buffer_n_286;
  wire u_line_buffer_n_287;
  wire u_line_buffer_n_288;
  wire u_line_buffer_n_289;
  wire u_line_buffer_n_29;
  wire u_line_buffer_n_290;
  wire u_line_buffer_n_291;
  wire u_line_buffer_n_292;
  wire u_line_buffer_n_293;
  wire u_line_buffer_n_294;
  wire u_line_buffer_n_295;
  wire u_line_buffer_n_296;
  wire u_line_buffer_n_297;
  wire u_line_buffer_n_298;
  wire u_line_buffer_n_299;
  wire u_line_buffer_n_3;
  wire u_line_buffer_n_30;
  wire u_line_buffer_n_300;
  wire u_line_buffer_n_301;
  wire u_line_buffer_n_302;
  wire u_line_buffer_n_303;
  wire u_line_buffer_n_304;
  wire u_line_buffer_n_305;
  wire u_line_buffer_n_306;
  wire u_line_buffer_n_307;
  wire u_line_buffer_n_308;
  wire u_line_buffer_n_309;
  wire u_line_buffer_n_31;
  wire u_line_buffer_n_310;
  wire u_line_buffer_n_311;
  wire u_line_buffer_n_312;
  wire u_line_buffer_n_313;
  wire u_line_buffer_n_314;
  wire u_line_buffer_n_315;
  wire u_line_buffer_n_316;
  wire u_line_buffer_n_317;
  wire u_line_buffer_n_318;
  wire u_line_buffer_n_319;
  wire u_line_buffer_n_32;
  wire u_line_buffer_n_320;
  wire u_line_buffer_n_321;
  wire u_line_buffer_n_322;
  wire u_line_buffer_n_323;
  wire u_line_buffer_n_324;
  wire u_line_buffer_n_325;
  wire u_line_buffer_n_326;
  wire u_line_buffer_n_327;
  wire u_line_buffer_n_328;
  wire u_line_buffer_n_329;
  wire u_line_buffer_n_33;
  wire u_line_buffer_n_330;
  wire u_line_buffer_n_331;
  wire u_line_buffer_n_332;
  wire u_line_buffer_n_333;
  wire u_line_buffer_n_334;
  wire u_line_buffer_n_335;
  wire u_line_buffer_n_336;
  wire u_line_buffer_n_337;
  wire u_line_buffer_n_338;
  wire u_line_buffer_n_339;
  wire u_line_buffer_n_34;
  wire u_line_buffer_n_340;
  wire u_line_buffer_n_341;
  wire u_line_buffer_n_342;
  wire u_line_buffer_n_343;
  wire u_line_buffer_n_344;
  wire u_line_buffer_n_345;
  wire u_line_buffer_n_346;
  wire u_line_buffer_n_347;
  wire u_line_buffer_n_348;
  wire u_line_buffer_n_349;
  wire u_line_buffer_n_35;
  wire u_line_buffer_n_350;
  wire u_line_buffer_n_351;
  wire u_line_buffer_n_352;
  wire u_line_buffer_n_353;
  wire u_line_buffer_n_354;
  wire u_line_buffer_n_355;
  wire u_line_buffer_n_356;
  wire u_line_buffer_n_357;
  wire u_line_buffer_n_358;
  wire u_line_buffer_n_359;
  wire u_line_buffer_n_36;
  wire u_line_buffer_n_360;
  wire u_line_buffer_n_361;
  wire u_line_buffer_n_362;
  wire u_line_buffer_n_363;
  wire u_line_buffer_n_364;
  wire u_line_buffer_n_365;
  wire u_line_buffer_n_366;
  wire u_line_buffer_n_367;
  wire u_line_buffer_n_368;
  wire u_line_buffer_n_369;
  wire u_line_buffer_n_37;
  wire u_line_buffer_n_370;
  wire u_line_buffer_n_371;
  wire u_line_buffer_n_372;
  wire u_line_buffer_n_373;
  wire u_line_buffer_n_374;
  wire u_line_buffer_n_375;
  wire u_line_buffer_n_376;
  wire u_line_buffer_n_377;
  wire u_line_buffer_n_378;
  wire u_line_buffer_n_379;
  wire u_line_buffer_n_38;
  wire u_line_buffer_n_380;
  wire u_line_buffer_n_381;
  wire u_line_buffer_n_382;
  wire u_line_buffer_n_383;
  wire u_line_buffer_n_384;
  wire u_line_buffer_n_385;
  wire u_line_buffer_n_386;
  wire u_line_buffer_n_387;
  wire u_line_buffer_n_388;
  wire u_line_buffer_n_389;
  wire u_line_buffer_n_39;
  wire u_line_buffer_n_390;
  wire u_line_buffer_n_391;
  wire u_line_buffer_n_392;
  wire u_line_buffer_n_393;
  wire u_line_buffer_n_394;
  wire u_line_buffer_n_395;
  wire u_line_buffer_n_396;
  wire u_line_buffer_n_397;
  wire u_line_buffer_n_398;
  wire u_line_buffer_n_399;
  wire u_line_buffer_n_4;
  wire u_line_buffer_n_40;
  wire u_line_buffer_n_400;
  wire u_line_buffer_n_401;
  wire u_line_buffer_n_402;
  wire u_line_buffer_n_403;
  wire u_line_buffer_n_404;
  wire u_line_buffer_n_405;
  wire u_line_buffer_n_406;
  wire u_line_buffer_n_407;
  wire u_line_buffer_n_408;
  wire u_line_buffer_n_409;
  wire u_line_buffer_n_41;
  wire u_line_buffer_n_410;
  wire u_line_buffer_n_411;
  wire u_line_buffer_n_412;
  wire u_line_buffer_n_413;
  wire u_line_buffer_n_414;
  wire u_line_buffer_n_415;
  wire u_line_buffer_n_418;
  wire u_line_buffer_n_419;
  wire u_line_buffer_n_42;
  wire u_line_buffer_n_420;
  wire u_line_buffer_n_421;
  wire u_line_buffer_n_422;
  wire u_line_buffer_n_423;
  wire u_line_buffer_n_424;
  wire u_line_buffer_n_425;
  wire u_line_buffer_n_426;
  wire u_line_buffer_n_427;
  wire u_line_buffer_n_428;
  wire u_line_buffer_n_429;
  wire u_line_buffer_n_43;
  wire u_line_buffer_n_430;
  wire u_line_buffer_n_431;
  wire u_line_buffer_n_432;
  wire u_line_buffer_n_433;
  wire u_line_buffer_n_434;
  wire u_line_buffer_n_435;
  wire u_line_buffer_n_436;
  wire u_line_buffer_n_437;
  wire u_line_buffer_n_438;
  wire u_line_buffer_n_439;
  wire u_line_buffer_n_44;
  wire u_line_buffer_n_440;
  wire u_line_buffer_n_441;
  wire u_line_buffer_n_442;
  wire u_line_buffer_n_443;
  wire u_line_buffer_n_444;
  wire u_line_buffer_n_445;
  wire u_line_buffer_n_446;
  wire u_line_buffer_n_447;
  wire u_line_buffer_n_448;
  wire u_line_buffer_n_449;
  wire u_line_buffer_n_45;
  wire u_line_buffer_n_450;
  wire u_line_buffer_n_451;
  wire u_line_buffer_n_452;
  wire u_line_buffer_n_453;
  wire u_line_buffer_n_454;
  wire u_line_buffer_n_455;
  wire u_line_buffer_n_456;
  wire u_line_buffer_n_457;
  wire u_line_buffer_n_458;
  wire u_line_buffer_n_459;
  wire u_line_buffer_n_46;
  wire u_line_buffer_n_460;
  wire u_line_buffer_n_461;
  wire u_line_buffer_n_462;
  wire u_line_buffer_n_463;
  wire u_line_buffer_n_464;
  wire u_line_buffer_n_465;
  wire u_line_buffer_n_466;
  wire u_line_buffer_n_467;
  wire u_line_buffer_n_468;
  wire u_line_buffer_n_469;
  wire u_line_buffer_n_47;
  wire u_line_buffer_n_470;
  wire u_line_buffer_n_471;
  wire u_line_buffer_n_472;
  wire u_line_buffer_n_473;
  wire u_line_buffer_n_474;
  wire u_line_buffer_n_475;
  wire u_line_buffer_n_476;
  wire u_line_buffer_n_477;
  wire u_line_buffer_n_478;
  wire u_line_buffer_n_479;
  wire u_line_buffer_n_48;
  wire u_line_buffer_n_480;
  wire u_line_buffer_n_481;
  wire u_line_buffer_n_482;
  wire u_line_buffer_n_483;
  wire u_line_buffer_n_484;
  wire u_line_buffer_n_485;
  wire u_line_buffer_n_486;
  wire u_line_buffer_n_487;
  wire u_line_buffer_n_488;
  wire u_line_buffer_n_489;
  wire u_line_buffer_n_49;
  wire u_line_buffer_n_490;
  wire u_line_buffer_n_491;
  wire u_line_buffer_n_492;
  wire u_line_buffer_n_493;
  wire u_line_buffer_n_494;
  wire u_line_buffer_n_495;
  wire u_line_buffer_n_496;
  wire u_line_buffer_n_497;
  wire u_line_buffer_n_498;
  wire u_line_buffer_n_499;
  wire u_line_buffer_n_5;
  wire u_line_buffer_n_50;
  wire u_line_buffer_n_500;
  wire u_line_buffer_n_501;
  wire u_line_buffer_n_502;
  wire u_line_buffer_n_503;
  wire u_line_buffer_n_504;
  wire u_line_buffer_n_505;
  wire u_line_buffer_n_506;
  wire u_line_buffer_n_507;
  wire u_line_buffer_n_508;
  wire u_line_buffer_n_509;
  wire u_line_buffer_n_51;
  wire u_line_buffer_n_510;
  wire u_line_buffer_n_511;
  wire u_line_buffer_n_52;
  wire u_line_buffer_n_53;
  wire u_line_buffer_n_54;
  wire u_line_buffer_n_55;
  wire u_line_buffer_n_56;
  wire u_line_buffer_n_57;
  wire u_line_buffer_n_58;
  wire u_line_buffer_n_59;
  wire u_line_buffer_n_6;
  wire u_line_buffer_n_60;
  wire u_line_buffer_n_61;
  wire u_line_buffer_n_62;
  wire u_line_buffer_n_63;
  wire u_line_buffer_n_64;
  wire u_line_buffer_n_65;
  wire u_line_buffer_n_66;
  wire u_line_buffer_n_67;
  wire u_line_buffer_n_68;
  wire u_line_buffer_n_69;
  wire u_line_buffer_n_7;
  wire u_line_buffer_n_70;
  wire u_line_buffer_n_71;
  wire u_line_buffer_n_72;
  wire u_line_buffer_n_73;
  wire u_line_buffer_n_74;
  wire u_line_buffer_n_75;
  wire u_line_buffer_n_76;
  wire u_line_buffer_n_77;
  wire u_line_buffer_n_78;
  wire u_line_buffer_n_79;
  wire u_line_buffer_n_8;
  wire u_line_buffer_n_80;
  wire u_line_buffer_n_81;
  wire u_line_buffer_n_82;
  wire u_line_buffer_n_83;
  wire u_line_buffer_n_84;
  wire u_line_buffer_n_85;
  wire u_line_buffer_n_86;
  wire u_line_buffer_n_87;
  wire u_line_buffer_n_88;
  wire u_line_buffer_n_89;
  wire u_line_buffer_n_9;
  wire u_line_buffer_n_90;
  wire u_line_buffer_n_91;
  wire u_line_buffer_n_92;
  wire u_line_buffer_n_93;
  wire u_line_buffer_n_94;
  wire u_line_buffer_n_95;
  wire u_line_buffer_n_96;
  wire u_line_buffer_n_97;
  wire u_line_buffer_n_98;
  wire u_line_buffer_n_99;

  FDCE \k00_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[0]),
        .Q(k00_r[0]));
  FDCE \k00_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[1]),
        .Q(k00_r[1]));
  FDCE \k00_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[2]),
        .Q(k00_r[2]));
  FDCE \k00_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[3]),
        .Q(k00_r[3]));
  FDCE \k00_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[4]),
        .Q(k00_r[4]));
  FDCE \k00_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[5]),
        .Q(k00_r[5]));
  FDCE \k00_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[6]),
        .Q(k00_r[6]));
  FDCE \k00_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(Q[7]),
        .Q(k00_r[7]));
  FDCE \k01_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [0]),
        .Q(k01_r[0]));
  FDCE \k01_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [1]),
        .Q(k01_r[1]));
  FDCE \k01_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [2]),
        .Q(k01_r[2]));
  FDCE \k01_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [3]),
        .Q(k01_r[3]));
  FDCE \k01_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [4]),
        .Q(k01_r[4]));
  FDCE \k01_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [5]),
        .Q(k01_r[5]));
  FDCE \k01_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [6]),
        .Q(k01_r[6]));
  FDCE \k01_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k01_r_reg[7]_0 [7]),
        .Q(k01_r[7]));
  FDCE \k02_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [0]),
        .Q(k02_r[0]));
  FDCE \k02_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [1]),
        .Q(k02_r[1]));
  FDCE \k02_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [2]),
        .Q(k02_r[2]));
  FDCE \k02_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [3]),
        .Q(k02_r[3]));
  FDCE \k02_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [4]),
        .Q(k02_r[4]));
  FDCE \k02_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [5]),
        .Q(k02_r[5]));
  FDCE \k02_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [6]),
        .Q(k02_r[6]));
  FDCE \k02_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k02_r_reg[7]_0 [7]),
        .Q(k02_r[7]));
  FDCE \k10_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [0]),
        .Q(k10_r[0]));
  FDCE \k10_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [1]),
        .Q(k10_r[1]));
  FDCE \k10_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [2]),
        .Q(k10_r[2]));
  FDCE \k10_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [3]),
        .Q(k10_r[3]));
  FDCE \k10_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [4]),
        .Q(k10_r[4]));
  FDCE \k10_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [5]),
        .Q(k10_r[5]));
  FDCE \k10_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [6]),
        .Q(k10_r[6]));
  FDCE \k10_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k10_r_reg[7]_0 [7]),
        .Q(k10_r[7]));
  FDCE \k11_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [0]),
        .Q(k11_r[0]));
  FDCE \k11_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [1]),
        .Q(k11_r[1]));
  FDCE \k11_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [2]),
        .Q(k11_r[2]));
  FDCE \k11_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [3]),
        .Q(k11_r[3]));
  FDCE \k11_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [4]),
        .Q(k11_r[4]));
  FDCE \k11_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [5]),
        .Q(k11_r[5]));
  FDCE \k11_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [6]),
        .Q(k11_r[6]));
  FDCE \k11_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k11_r_reg[7]_0 [7]),
        .Q(k11_r[7]));
  FDCE \k12_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [0]),
        .Q(k12_r[0]));
  FDCE \k12_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [1]),
        .Q(k12_r[1]));
  FDCE \k12_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [2]),
        .Q(k12_r[2]));
  FDCE \k12_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [3]),
        .Q(k12_r[3]));
  FDCE \k12_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [4]),
        .Q(k12_r[4]));
  FDCE \k12_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [5]),
        .Q(k12_r[5]));
  FDCE \k12_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [6]),
        .Q(k12_r[6]));
  FDCE \k12_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k12_r_reg[7]_0 [7]),
        .Q(k12_r[7]));
  FDCE \k20_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [0]),
        .Q(k20_r[0]));
  FDCE \k20_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [1]),
        .Q(k20_r[1]));
  FDCE \k20_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [2]),
        .Q(k20_r[2]));
  FDCE \k20_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [3]),
        .Q(k20_r[3]));
  FDCE \k20_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [4]),
        .Q(k20_r[4]));
  FDCE \k20_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [5]),
        .Q(k20_r[5]));
  FDCE \k20_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [6]),
        .Q(k20_r[6]));
  FDCE \k20_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k20_r_reg[7]_0 [7]),
        .Q(k20_r[7]));
  FDCE \k21_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [0]),
        .Q(k21_r[0]));
  FDCE \k21_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [1]),
        .Q(k21_r[1]));
  FDCE \k21_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [2]),
        .Q(k21_r[2]));
  FDCE \k21_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [3]),
        .Q(k21_r[3]));
  FDCE \k21_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [4]),
        .Q(k21_r[4]));
  FDCE \k21_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [5]),
        .Q(k21_r[5]));
  FDCE \k21_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [6]),
        .Q(k21_r[6]));
  FDCE \k21_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k21_r_reg[7]_0 [7]),
        .Q(k21_r[7]));
  FDCE \k22_r_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [0]),
        .Q(k22_r[0]));
  FDCE \k22_r_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [1]),
        .Q(k22_r[1]));
  FDCE \k22_r_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [2]),
        .Q(k22_r[2]));
  FDCE \k22_r_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [3]),
        .Q(k22_r[3]));
  FDCE \k22_r_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [4]),
        .Q(k22_r[4]));
  FDCE \k22_r_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [5]),
        .Q(k22_r[5]));
  FDCE \k22_r_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [6]),
        .Q(k22_r[6]));
  FDCE \k22_r_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst_n_0),
        .D(\k22_r_reg[7]_0 [7]),
        .Q(k22_r[7]));
  design_1_conv2d_tiling_wrapper_0_0_acc_bram u_acc_bram
       (.D({u_conv_pe_n_123,u_conv_pe_n_124,u_conv_pe_n_125,u_conv_pe_n_126,u_conv_pe_n_127,u_conv_pe_n_128,u_conv_pe_n_129,u_conv_pe_n_130,u_conv_pe_n_131,u_conv_pe_n_132,u_conv_pe_n_133,u_conv_pe_n_134,u_conv_pe_n_135,u_conv_pe_n_136,u_conv_pe_n_137,u_conv_pe_n_138,u_conv_pe_n_139,u_conv_pe_n_140,u_conv_pe_n_141,u_conv_pe_n_142,u_conv_pe_n_143,u_conv_pe_n_144,u_conv_pe_n_145,u_conv_pe_n_146}),
        .E(u_conv_pe_n_149),
        .Q(rd_addr_0),
        .clear(clear),
        .clk(clk),
        .conv_valid_d1(conv_valid_d1),
        .m_axis_tdata(m_axis_tdata),
        .mem_reg_bram_0_0(u_conv_pe_n_147),
        .pe_valid_out(pe_valid_out),
        .\tile_idx_d1_reg[1]_0 (rst_n_0),
        .\tile_idx_d1_reg[1]_1 ({u_fsm_n_25,u_fsm_n_26}));
  design_1_conv2d_tiling_wrapper_0_0_conv_pe u_conv_pe
       (.CO(u_conv_pe_n_1),
        .D({u_conv_pe_n_123,u_conv_pe_n_124,u_conv_pe_n_125,u_conv_pe_n_126,u_conv_pe_n_127,u_conv_pe_n_128,u_conv_pe_n_129,u_conv_pe_n_130,u_conv_pe_n_131,u_conv_pe_n_132,u_conv_pe_n_133,u_conv_pe_n_134,u_conv_pe_n_135,u_conv_pe_n_136,u_conv_pe_n_137,u_conv_pe_n_138,u_conv_pe_n_139,u_conv_pe_n_140,u_conv_pe_n_141,u_conv_pe_n_142,u_conv_pe_n_143,u_conv_pe_n_144,u_conv_pe_n_145,u_conv_pe_n_146}),
        .DI({u_line_buffer_n_10,u_line_buffer_n_11,u_line_buffer_n_12,u_line_buffer_n_13,u_line_buffer_n_14,u_line_buffer_n_15,u_line_buffer_n_16}),
        .E(u_conv_pe_n_149),
        .O({u_conv_pe_n_2,u_conv_pe_n_3}),
        .Q(k22_r),
        .S({u_line_buffer_n_2,u_line_buffer_n_3,u_line_buffer_n_4,u_line_buffer_n_5,u_line_buffer_n_6,u_line_buffer_n_7,u_line_buffer_n_8,u_line_buffer_n_9}),
        .clear(clear),
        .clk(clk),
        .\conv_out_reg[15]_0 ({u_line_buffer_n_509,u_line_buffer_n_510,u_line_buffer_n_511}),
        .\conv_out_reg[30]_0 ({u_line_buffer_n_392,u_line_buffer_n_393,u_line_buffer_n_394,u_line_buffer_n_395,u_line_buffer_n_396,u_line_buffer_n_397,u_line_buffer_n_398,u_line_buffer_n_399,u_line_buffer_n_400,u_line_buffer_n_401,u_line_buffer_n_402,u_line_buffer_n_403,u_line_buffer_n_404,u_line_buffer_n_405,u_line_buffer_n_406,u_line_buffer_n_407,u_line_buffer_n_408,u_line_buffer_n_409,u_line_buffer_n_410,u_line_buffer_n_411,u_line_buffer_n_412,u_line_buffer_n_413,u_line_buffer_n_414,u_line_buffer_n_415}),
        .conv_valid_d1(conv_valid_d1),
        .\k00_r_reg[6] ({u_conv_pe_n_4,u_conv_pe_n_5,u_conv_pe_n_6}),
        .\k00_r_reg[6]_0 (u_conv_pe_n_7),
        .\k01_r_reg[4] (u_conv_pe_n_71),
        .\k01_r_reg[4]_0 ({u_conv_pe_n_72,u_conv_pe_n_73}),
        .\k01_r_reg[6] ({u_conv_pe_n_74,u_conv_pe_n_75,u_conv_pe_n_76}),
        .\k01_r_reg[6]_0 (u_conv_pe_n_77),
        .\k02_r_reg[4] (u_conv_pe_n_61),
        .\k02_r_reg[4]_0 ({u_conv_pe_n_62,u_conv_pe_n_63}),
        .\k02_r_reg[6] ({u_conv_pe_n_64,u_conv_pe_n_65,u_conv_pe_n_66}),
        .\k02_r_reg[6]_0 (u_conv_pe_n_67),
        .\k10_r_reg[4] (u_conv_pe_n_51),
        .\k10_r_reg[4]_0 ({u_conv_pe_n_52,u_conv_pe_n_53}),
        .\k10_r_reg[6] ({u_conv_pe_n_54,u_conv_pe_n_55,u_conv_pe_n_56}),
        .\k10_r_reg[6]_0 (u_conv_pe_n_57),
        .\k11_r_reg[4] (u_conv_pe_n_41),
        .\k11_r_reg[4]_0 ({u_conv_pe_n_42,u_conv_pe_n_43}),
        .\k11_r_reg[6] ({u_conv_pe_n_44,u_conv_pe_n_45,u_conv_pe_n_46}),
        .\k11_r_reg[6]_0 (u_conv_pe_n_47),
        .\k12_r_reg[4] (u_conv_pe_n_31),
        .\k12_r_reg[4]_0 ({u_conv_pe_n_32,u_conv_pe_n_33}),
        .\k12_r_reg[6] ({u_conv_pe_n_34,u_conv_pe_n_35,u_conv_pe_n_36}),
        .\k12_r_reg[6]_0 (u_conv_pe_n_37),
        .\k20_r_reg[4] (u_conv_pe_n_21),
        .\k20_r_reg[4]_0 ({u_conv_pe_n_22,u_conv_pe_n_23}),
        .\k20_r_reg[6] ({u_conv_pe_n_24,u_conv_pe_n_25,u_conv_pe_n_26}),
        .\k20_r_reg[6]_0 (u_conv_pe_n_27),
        .\k21_r_reg[4] (u_conv_pe_n_11),
        .\k21_r_reg[4]_0 ({u_conv_pe_n_12,u_conv_pe_n_13}),
        .\k21_r_reg[6] ({u_conv_pe_n_14,u_conv_pe_n_15,u_conv_pe_n_16}),
        .\k21_r_reg[6]_0 (u_conv_pe_n_17),
        .lb_valid_out(lb_valid_out),
        .m_axis_tready(m_axis_tready),
        .m_axis_tready_0(u_conv_pe_n_147),
        .m_axis_tvalid(m_axis_tvalid),
        .out_valid_reg_0(rst_n_0),
        .p00__85_carry__0_i_3(u_line_buffer_n_423),
        .p00__85_carry__0_i_3_0(u_line_buffer_n_469),
        .p00__85_carry__0_i_5({u_line_buffer_n_421,u_line_buffer_n_422}),
        .p00__85_carry__0_i_5_0({u_line_buffer_n_17,u_line_buffer_n_18}),
        .p00__85_carry_i_16_0({u_line_buffer_n_27,u_line_buffer_n_28,u_line_buffer_n_29,u_line_buffer_n_30,u_line_buffer_n_31,u_line_buffer_n_32,u_line_buffer_n_33}),
        .p00__85_carry_i_16_1({u_line_buffer_n_19,u_line_buffer_n_20,u_line_buffer_n_21,u_line_buffer_n_22,u_line_buffer_n_23,u_line_buffer_n_24,u_line_buffer_n_25,u_line_buffer_n_26}),
        .p00__85_carry_i_3_0({u_line_buffer_n_419,u_line_buffer_n_420}),
        .p00__85_carry_i_3_1({u_line_buffer_n_0,u_line_buffer_n_1}),
        .p00__85_carry_i_5_0({u_line_buffer_n_336,u_line_buffer_n_337,u_line_buffer_n_338,u_line_buffer_n_339,u_line_buffer_n_340,u_line_buffer_n_341,u_line_buffer_n_342}),
        .p00__85_carry_i_5_1({u_line_buffer_n_34,u_line_buffer_n_35,u_line_buffer_n_36,u_line_buffer_n_37,u_line_buffer_n_38,u_line_buffer_n_39,u_line_buffer_n_40,u_line_buffer_n_41}),
        .p01__86_carry__0_i_2({u_line_buffer_n_464,u_line_buffer_n_465}),
        .p01__86_carry__0_i_2_0({u_line_buffer_n_311,u_line_buffer_n_312}),
        .p01__86_carry__0_i_3(u_line_buffer_n_466),
        .p01__86_carry__0_i_3_0(u_line_buffer_n_489),
        .p01__86_carry__0_i_5_0(p01),
        .p01__86_carry_i_3_0({u_line_buffer_n_462,u_line_buffer_n_463}),
        .p01__86_carry_i_3_1({u_line_buffer_n_294,u_line_buffer_n_295}),
        .p01__86_carry_i_5_0({u_line_buffer_n_385,u_line_buffer_n_386,u_line_buffer_n_387,u_line_buffer_n_388,u_line_buffer_n_389,u_line_buffer_n_390,u_line_buffer_n_391}),
        .p01__86_carry_i_5_1({u_line_buffer_n_328,u_line_buffer_n_329,u_line_buffer_n_330,u_line_buffer_n_331,u_line_buffer_n_332,u_line_buffer_n_333,u_line_buffer_n_334,u_line_buffer_n_335}),
        .p02__86_carry__0_i_2({u_line_buffer_n_457,u_line_buffer_n_458}),
        .p02__86_carry__0_i_2_0({u_line_buffer_n_269,u_line_buffer_n_270}),
        .p02__86_carry__0_i_3(u_line_buffer_n_459),
        .p02__86_carry__0_i_3_0(u_line_buffer_n_487),
        .p02__86_carry__0_i_5_0(p02),
        .p02__86_carry_i_3_0({u_line_buffer_n_455,u_line_buffer_n_456}),
        .p02__86_carry_i_3_1({u_line_buffer_n_252,u_line_buffer_n_253}),
        .p02__86_carry_i_5_0({u_line_buffer_n_378,u_line_buffer_n_379,u_line_buffer_n_380,u_line_buffer_n_381,u_line_buffer_n_382,u_line_buffer_n_383,u_line_buffer_n_384}),
        .p02__86_carry_i_5_1({u_line_buffer_n_286,u_line_buffer_n_287,u_line_buffer_n_288,u_line_buffer_n_289,u_line_buffer_n_290,u_line_buffer_n_291,u_line_buffer_n_292,u_line_buffer_n_293}),
        .p10__86_carry__0_i_2({u_line_buffer_n_450,u_line_buffer_n_451}),
        .p10__86_carry__0_i_2_0({u_line_buffer_n_227,u_line_buffer_n_228}),
        .p10__86_carry__0_i_3(u_line_buffer_n_452),
        .p10__86_carry__0_i_3_0(u_line_buffer_n_485),
        .p10__86_carry__0_i_5_0(p10),
        .p10__86_carry_i_3_0({u_line_buffer_n_448,u_line_buffer_n_449}),
        .p10__86_carry_i_3_1({u_line_buffer_n_210,u_line_buffer_n_211}),
        .p10__86_carry_i_5_0({u_line_buffer_n_371,u_line_buffer_n_372,u_line_buffer_n_373,u_line_buffer_n_374,u_line_buffer_n_375,u_line_buffer_n_376,u_line_buffer_n_377}),
        .p10__86_carry_i_5_1({u_line_buffer_n_244,u_line_buffer_n_245,u_line_buffer_n_246,u_line_buffer_n_247,u_line_buffer_n_248,u_line_buffer_n_249,u_line_buffer_n_250,u_line_buffer_n_251}),
        .p11__86_carry__0_i_2({u_line_buffer_n_443,u_line_buffer_n_444}),
        .p11__86_carry__0_i_2_0({u_line_buffer_n_185,u_line_buffer_n_186}),
        .p11__86_carry__0_i_3(u_line_buffer_n_445),
        .p11__86_carry__0_i_3_0(u_line_buffer_n_483),
        .p11__86_carry__0_i_5_0(p11),
        .p11__86_carry_i_3_0({u_line_buffer_n_441,u_line_buffer_n_442}),
        .p11__86_carry_i_3_1({u_line_buffer_n_168,u_line_buffer_n_169}),
        .p11__86_carry_i_5_0({u_line_buffer_n_364,u_line_buffer_n_365,u_line_buffer_n_366,u_line_buffer_n_367,u_line_buffer_n_368,u_line_buffer_n_369,u_line_buffer_n_370}),
        .p11__86_carry_i_5_1({u_line_buffer_n_202,u_line_buffer_n_203,u_line_buffer_n_204,u_line_buffer_n_205,u_line_buffer_n_206,u_line_buffer_n_207,u_line_buffer_n_208,u_line_buffer_n_209}),
        .p12__86_carry__0_i_2({u_line_buffer_n_436,u_line_buffer_n_437}),
        .p12__86_carry__0_i_2_0({u_line_buffer_n_143,u_line_buffer_n_144}),
        .p12__86_carry__0_i_3(u_line_buffer_n_438),
        .p12__86_carry__0_i_3_0(u_line_buffer_n_481),
        .p12__86_carry__0_i_5_0(p12),
        .p12__86_carry_i_3_0({u_line_buffer_n_434,u_line_buffer_n_435}),
        .p12__86_carry_i_3_1({u_line_buffer_n_126,u_line_buffer_n_127}),
        .p12__86_carry_i_5_0({u_line_buffer_n_357,u_line_buffer_n_358,u_line_buffer_n_359,u_line_buffer_n_360,u_line_buffer_n_361,u_line_buffer_n_362,u_line_buffer_n_363}),
        .p12__86_carry_i_5_1({u_line_buffer_n_160,u_line_buffer_n_161,u_line_buffer_n_162,u_line_buffer_n_163,u_line_buffer_n_164,u_line_buffer_n_165,u_line_buffer_n_166,u_line_buffer_n_167}),
        .p20__86_carry__0_i_3(u_line_buffer_n_433),
        .p20__86_carry__0_i_3_0(u_line_buffer_n_477),
        .p20__86_carry__0_i_5(p20),
        .p20__86_carry__0_i_5_0({u_line_buffer_n_431,u_line_buffer_n_432}),
        .p20__86_carry__0_i_5_1({u_line_buffer_n_101,u_line_buffer_n_102}),
        .p20__86_carry_i_3_0({u_line_buffer_n_429,u_line_buffer_n_430}),
        .p20__86_carry_i_3_1({u_line_buffer_n_84,u_line_buffer_n_85}),
        .p20__86_carry_i_5_0({u_line_buffer_n_350,u_line_buffer_n_351,u_line_buffer_n_352,u_line_buffer_n_353,u_line_buffer_n_354,u_line_buffer_n_355,u_line_buffer_n_356}),
        .p20__86_carry_i_5_1({u_line_buffer_n_118,u_line_buffer_n_119,u_line_buffer_n_120,u_line_buffer_n_121,u_line_buffer_n_122,u_line_buffer_n_123,u_line_buffer_n_124,u_line_buffer_n_125}),
        .p21__86_carry__0_i_3(u_line_buffer_n_428),
        .p21__86_carry__0_i_3_0(u_line_buffer_n_473),
        .p21__86_carry__0_i_5(p21),
        .p21__86_carry__0_i_5_0({u_line_buffer_n_426,u_line_buffer_n_427}),
        .p21__86_carry__0_i_5_1({u_line_buffer_n_59,u_line_buffer_n_60}),
        .p21__86_carry_i_3_0({u_line_buffer_n_424,u_line_buffer_n_425}),
        .p21__86_carry_i_3_1({u_line_buffer_n_42,u_line_buffer_n_43}),
        .p21__86_carry_i_5_0({u_line_buffer_n_343,u_line_buffer_n_344,u_line_buffer_n_345,u_line_buffer_n_346,u_line_buffer_n_347,u_line_buffer_n_348,u_line_buffer_n_349}),
        .p21__86_carry_i_5_1({u_line_buffer_n_76,u_line_buffer_n_77,u_line_buffer_n_78,u_line_buffer_n_79,u_line_buffer_n_80,u_line_buffer_n_81,u_line_buffer_n_82,u_line_buffer_n_83}),
        .pe_valid_out(pe_valid_out),
        .s_axis_tdata(s_axis_tdata),
        .sum_result(sum_result),
        .sum_result__152_carry_0({u_line_buffer_n_136,u_line_buffer_n_137,u_line_buffer_n_138,u_line_buffer_n_139,u_line_buffer_n_140,u_line_buffer_n_141,u_line_buffer_n_142}),
        .sum_result__152_carry_1({u_line_buffer_n_128,u_line_buffer_n_129,u_line_buffer_n_130,u_line_buffer_n_131,u_line_buffer_n_132,u_line_buffer_n_133,u_line_buffer_n_134,u_line_buffer_n_135}),
        .sum_result__152_carry__0_i_5({u_line_buffer_n_439,u_line_buffer_n_440}),
        .sum_result__152_carry__0_i_5_0(u_line_buffer_n_482),
        .sum_result__152_carry__0_i_9_0({u_conv_pe_n_87,u_conv_pe_n_88,u_conv_pe_n_89}),
        .sum_result__152_carry__0_i_9_1({u_line_buffer_n_494,u_line_buffer_n_495,u_line_buffer_n_496}),
        .sum_result__152_carry_i_5_0({u_line_buffer_n_153,u_line_buffer_n_154,u_line_buffer_n_155,u_line_buffer_n_156,u_line_buffer_n_157,u_line_buffer_n_158,u_line_buffer_n_159}),
        .sum_result__152_carry_i_5_1({u_line_buffer_n_145,u_line_buffer_n_146,u_line_buffer_n_147,u_line_buffer_n_148,u_line_buffer_n_149,u_line_buffer_n_150,u_line_buffer_n_151,u_line_buffer_n_152}),
        .sum_result__209_carry_0({u_line_buffer_n_178,u_line_buffer_n_179,u_line_buffer_n_180,u_line_buffer_n_181,u_line_buffer_n_182,u_line_buffer_n_183,u_line_buffer_n_184}),
        .sum_result__209_carry_1({u_line_buffer_n_170,u_line_buffer_n_171,u_line_buffer_n_172,u_line_buffer_n_173,u_line_buffer_n_174,u_line_buffer_n_175,u_line_buffer_n_176,u_line_buffer_n_177}),
        .sum_result__209_carry__0_i_5({u_line_buffer_n_446,u_line_buffer_n_447}),
        .sum_result__209_carry__0_i_5_0(u_line_buffer_n_484),
        .sum_result__209_carry__0_i_9_0({u_conv_pe_n_90,u_conv_pe_n_91,u_conv_pe_n_92}),
        .sum_result__209_carry__0_i_9_1({u_line_buffer_n_497,u_line_buffer_n_498,u_line_buffer_n_499}),
        .sum_result__209_carry_i_5_0({u_line_buffer_n_195,u_line_buffer_n_196,u_line_buffer_n_197,u_line_buffer_n_198,u_line_buffer_n_199,u_line_buffer_n_200,u_line_buffer_n_201}),
        .sum_result__209_carry_i_5_1({u_line_buffer_n_187,u_line_buffer_n_188,u_line_buffer_n_189,u_line_buffer_n_190,u_line_buffer_n_191,u_line_buffer_n_192,u_line_buffer_n_193,u_line_buffer_n_194}),
        .sum_result__269_carry_0({u_line_buffer_n_220,u_line_buffer_n_221,u_line_buffer_n_222,u_line_buffer_n_223,u_line_buffer_n_224,u_line_buffer_n_225,u_line_buffer_n_226}),
        .sum_result__269_carry_1({u_line_buffer_n_212,u_line_buffer_n_213,u_line_buffer_n_214,u_line_buffer_n_215,u_line_buffer_n_216,u_line_buffer_n_217,u_line_buffer_n_218,u_line_buffer_n_219}),
        .sum_result__269_carry__0_i_5({u_line_buffer_n_453,u_line_buffer_n_454}),
        .sum_result__269_carry__0_i_5_0(u_line_buffer_n_486),
        .sum_result__269_carry__0_i_9_0({u_conv_pe_n_93,u_conv_pe_n_94,u_conv_pe_n_95}),
        .sum_result__269_carry__0_i_9_1({u_line_buffer_n_500,u_line_buffer_n_501,u_line_buffer_n_502}),
        .sum_result__269_carry_i_5_0({u_line_buffer_n_237,u_line_buffer_n_238,u_line_buffer_n_239,u_line_buffer_n_240,u_line_buffer_n_241,u_line_buffer_n_242,u_line_buffer_n_243}),
        .sum_result__269_carry_i_5_1({u_line_buffer_n_229,u_line_buffer_n_230,u_line_buffer_n_231,u_line_buffer_n_232,u_line_buffer_n_233,u_line_buffer_n_234,u_line_buffer_n_235,u_line_buffer_n_236}),
        .sum_result__332_carry_0({u_line_buffer_n_262,u_line_buffer_n_263,u_line_buffer_n_264,u_line_buffer_n_265,u_line_buffer_n_266,u_line_buffer_n_267,u_line_buffer_n_268}),
        .sum_result__332_carry_1({u_line_buffer_n_254,u_line_buffer_n_255,u_line_buffer_n_256,u_line_buffer_n_257,u_line_buffer_n_258,u_line_buffer_n_259,u_line_buffer_n_260,u_line_buffer_n_261}),
        .sum_result__332_carry__0_i_5({u_line_buffer_n_460,u_line_buffer_n_461}),
        .sum_result__332_carry__0_i_5_0(u_line_buffer_n_488),
        .sum_result__332_carry__0_i_9_0(C),
        .sum_result__332_carry__0_i_9_1({u_line_buffer_n_503,u_line_buffer_n_504,u_line_buffer_n_505}),
        .sum_result__332_carry_i_5_0({u_line_buffer_n_279,u_line_buffer_n_280,u_line_buffer_n_281,u_line_buffer_n_282,u_line_buffer_n_283,u_line_buffer_n_284,u_line_buffer_n_285}),
        .sum_result__332_carry_i_5_1({u_line_buffer_n_271,u_line_buffer_n_272,u_line_buffer_n_273,u_line_buffer_n_274,u_line_buffer_n_275,u_line_buffer_n_276,u_line_buffer_n_277,u_line_buffer_n_278}),
        .sum_result__398_carry_0({u_line_buffer_n_304,u_line_buffer_n_305,u_line_buffer_n_306,u_line_buffer_n_307,u_line_buffer_n_308,u_line_buffer_n_309,u_line_buffer_n_310}),
        .sum_result__398_carry_1({u_line_buffer_n_296,u_line_buffer_n_297,u_line_buffer_n_298,u_line_buffer_n_299,u_line_buffer_n_300,u_line_buffer_n_301,u_line_buffer_n_302,u_line_buffer_n_303}),
        .sum_result__398_carry__0_i_5({u_line_buffer_n_467,u_line_buffer_n_468}),
        .sum_result__398_carry__0_i_5_0(u_line_buffer_n_490),
        .sum_result__398_carry__0_i_9_0({u_line_buffer_n_506,u_line_buffer_n_507,u_line_buffer_n_508}),
        .sum_result__398_carry__1_i_7_0(u_conv_pe_n_122),
        .sum_result__398_carry_i_5_0({u_line_buffer_n_321,u_line_buffer_n_322,u_line_buffer_n_323,u_line_buffer_n_324,u_line_buffer_n_325,u_line_buffer_n_326,u_line_buffer_n_327}),
        .sum_result__398_carry_i_5_1({u_line_buffer_n_313,u_line_buffer_n_314,u_line_buffer_n_315,u_line_buffer_n_316,u_line_buffer_n_317,u_line_buffer_n_318,u_line_buffer_n_319,u_line_buffer_n_320}),
        .sum_result__47_carry_0({u_line_buffer_n_52,u_line_buffer_n_53,u_line_buffer_n_54,u_line_buffer_n_55,u_line_buffer_n_56,u_line_buffer_n_57,u_line_buffer_n_58}),
        .sum_result__47_carry_1({u_line_buffer_n_44,u_line_buffer_n_45,u_line_buffer_n_46,u_line_buffer_n_47,u_line_buffer_n_48,u_line_buffer_n_49,u_line_buffer_n_50,u_line_buffer_n_51}),
        .sum_result__47_carry__0_i_5({u_line_buffer_n_474,u_line_buffer_n_475,u_line_buffer_n_476}),
        .sum_result__47_carry__0_i_9_0({u_conv_pe_n_81,u_conv_pe_n_82,u_conv_pe_n_83}),
        .sum_result__47_carry_i_5_0({u_line_buffer_n_69,u_line_buffer_n_70,u_line_buffer_n_71,u_line_buffer_n_72,u_line_buffer_n_73,u_line_buffer_n_74,u_line_buffer_n_75}),
        .sum_result__47_carry_i_5_1({u_line_buffer_n_61,u_line_buffer_n_62,u_line_buffer_n_63,u_line_buffer_n_64,u_line_buffer_n_65,u_line_buffer_n_66,u_line_buffer_n_67,u_line_buffer_n_68}),
        .sum_result__98_carry_0({u_line_buffer_n_94,u_line_buffer_n_95,u_line_buffer_n_96,u_line_buffer_n_97,u_line_buffer_n_98,u_line_buffer_n_99,u_line_buffer_n_100}),
        .sum_result__98_carry_1({u_line_buffer_n_86,u_line_buffer_n_87,u_line_buffer_n_88,u_line_buffer_n_89,u_line_buffer_n_90,u_line_buffer_n_91,u_line_buffer_n_92,u_line_buffer_n_93}),
        .sum_result__98_carry__0_i_5({u_line_buffer_n_478,u_line_buffer_n_479,u_line_buffer_n_480}),
        .sum_result__98_carry__0_i_9_0({u_conv_pe_n_84,u_conv_pe_n_85,u_conv_pe_n_86}),
        .sum_result__98_carry__0_i_9_1({u_line_buffer_n_491,u_line_buffer_n_492,u_line_buffer_n_493}),
        .sum_result__98_carry_i_5_0({u_line_buffer_n_111,u_line_buffer_n_112,u_line_buffer_n_113,u_line_buffer_n_114,u_line_buffer_n_115,u_line_buffer_n_116,u_line_buffer_n_117}),
        .sum_result__98_carry_i_5_1({u_line_buffer_n_103,u_line_buffer_n_104,u_line_buffer_n_105,u_line_buffer_n_106,u_line_buffer_n_107,u_line_buffer_n_108,u_line_buffer_n_109,u_line_buffer_n_110}),
        .sum_result_carry__0_i_5_0({u_line_buffer_n_470,u_line_buffer_n_471,u_line_buffer_n_472}),
        .sum_result_carry__0_i_9_0({u_conv_pe_n_78,u_conv_pe_n_79,u_conv_pe_n_80}));
  design_1_conv2d_tiling_wrapper_0_0_axis_fsm_ctrl u_fsm
       (.D({u_fsm_n_17,u_fsm_n_18,u_fsm_n_19,u_fsm_n_20,u_fsm_n_21,u_fsm_n_22,u_fsm_n_23,u_fsm_n_24}),
        .E(u_fsm_n_4),
        .Q(rd_addr_0),
        .clear(clear),
        .clear_reg_0(r2_0),
        .clk(clk),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tlast_reg_0(rst_n_0),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .\row_cnt_reg[4] (u_line_buffer_n_418),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tready_reg_0(s_axis_tready_reg),
        .s_axis_tvalid(s_axis_tvalid),
        .stream_in_accept(stream_in_accept),
        .\tile_idx_reg[1]_0 ({u_fsm_n_25,u_fsm_n_26}));
  design_1_conv2d_tiling_wrapper_0_0_line_buffer_3x3 u_line_buffer
       (.CO(u_conv_pe_n_1),
        .D({u_fsm_n_17,u_fsm_n_18,u_fsm_n_19,u_fsm_n_20,u_fsm_n_21,u_fsm_n_22,u_fsm_n_23,u_fsm_n_24}),
        .DI({u_line_buffer_n_10,u_line_buffer_n_11,u_line_buffer_n_12,u_line_buffer_n_13,u_line_buffer_n_14,u_line_buffer_n_15,u_line_buffer_n_16}),
        .E(r2_0),
        .O({u_conv_pe_n_2,u_conv_pe_n_3}),
        .Q(k00_r),
        .S({u_line_buffer_n_2,u_line_buffer_n_3,u_line_buffer_n_4,u_line_buffer_n_5,u_line_buffer_n_6,u_line_buffer_n_7,u_line_buffer_n_8,u_line_buffer_n_9}),
        .clear(clear),
        .clk(clk),
        .\col_cnt_reg[3]_0 ({u_line_buffer_n_392,u_line_buffer_n_393,u_line_buffer_n_394,u_line_buffer_n_395,u_line_buffer_n_396,u_line_buffer_n_397,u_line_buffer_n_398,u_line_buffer_n_399,u_line_buffer_n_400,u_line_buffer_n_401,u_line_buffer_n_402,u_line_buffer_n_403,u_line_buffer_n_404,u_line_buffer_n_405,u_line_buffer_n_406,u_line_buffer_n_407,u_line_buffer_n_408,u_line_buffer_n_409,u_line_buffer_n_410,u_line_buffer_n_411,u_line_buffer_n_412,u_line_buffer_n_413,u_line_buffer_n_414,u_line_buffer_n_415}),
        .\col_cnt_reg[3]_1 (u_line_buffer_n_418),
        .\conv_out_reg[30] (u_conv_pe_n_122),
        .\conv_out_reg[30]_0 (s_axis_tready_reg),
        .\k00_r_reg[1] ({u_line_buffer_n_419,u_line_buffer_n_420}),
        .\k00_r_reg[4] ({u_line_buffer_n_19,u_line_buffer_n_20,u_line_buffer_n_21,u_line_buffer_n_22,u_line_buffer_n_23,u_line_buffer_n_24,u_line_buffer_n_25,u_line_buffer_n_26}),
        .\k00_r_reg[4]_0 ({u_line_buffer_n_421,u_line_buffer_n_422}),
        .\k00_r_reg[6] ({u_line_buffer_n_336,u_line_buffer_n_337,u_line_buffer_n_338,u_line_buffer_n_339,u_line_buffer_n_340,u_line_buffer_n_341,u_line_buffer_n_342}),
        .\k00_r_reg[6]_0 (u_line_buffer_n_423),
        .\k01_r_reg[1] ({u_line_buffer_n_296,u_line_buffer_n_297,u_line_buffer_n_298,u_line_buffer_n_299,u_line_buffer_n_300,u_line_buffer_n_301,u_line_buffer_n_302,u_line_buffer_n_303}),
        .\k01_r_reg[1]_0 ({u_line_buffer_n_462,u_line_buffer_n_463}),
        .\k01_r_reg[4] ({u_line_buffer_n_313,u_line_buffer_n_314,u_line_buffer_n_315,u_line_buffer_n_316,u_line_buffer_n_317,u_line_buffer_n_318,u_line_buffer_n_319,u_line_buffer_n_320}),
        .\k01_r_reg[4]_0 ({u_line_buffer_n_464,u_line_buffer_n_465}),
        .\k01_r_reg[6] ({u_line_buffer_n_385,u_line_buffer_n_386,u_line_buffer_n_387,u_line_buffer_n_388,u_line_buffer_n_389,u_line_buffer_n_390,u_line_buffer_n_391}),
        .\k01_r_reg[6]_0 (u_line_buffer_n_466),
        .\k02_r_reg[1] ({u_line_buffer_n_254,u_line_buffer_n_255,u_line_buffer_n_256,u_line_buffer_n_257,u_line_buffer_n_258,u_line_buffer_n_259,u_line_buffer_n_260,u_line_buffer_n_261}),
        .\k02_r_reg[1]_0 ({u_line_buffer_n_455,u_line_buffer_n_456}),
        .\k02_r_reg[4] ({u_line_buffer_n_271,u_line_buffer_n_272,u_line_buffer_n_273,u_line_buffer_n_274,u_line_buffer_n_275,u_line_buffer_n_276,u_line_buffer_n_277,u_line_buffer_n_278}),
        .\k02_r_reg[4]_0 ({u_line_buffer_n_457,u_line_buffer_n_458}),
        .\k02_r_reg[6] ({u_line_buffer_n_378,u_line_buffer_n_379,u_line_buffer_n_380,u_line_buffer_n_381,u_line_buffer_n_382,u_line_buffer_n_383,u_line_buffer_n_384}),
        .\k02_r_reg[6]_0 (u_line_buffer_n_459),
        .\k10_r_reg[1] ({u_line_buffer_n_212,u_line_buffer_n_213,u_line_buffer_n_214,u_line_buffer_n_215,u_line_buffer_n_216,u_line_buffer_n_217,u_line_buffer_n_218,u_line_buffer_n_219}),
        .\k10_r_reg[1]_0 ({u_line_buffer_n_448,u_line_buffer_n_449}),
        .\k10_r_reg[4] ({u_line_buffer_n_229,u_line_buffer_n_230,u_line_buffer_n_231,u_line_buffer_n_232,u_line_buffer_n_233,u_line_buffer_n_234,u_line_buffer_n_235,u_line_buffer_n_236}),
        .\k10_r_reg[4]_0 ({u_line_buffer_n_450,u_line_buffer_n_451}),
        .\k10_r_reg[6] ({u_line_buffer_n_371,u_line_buffer_n_372,u_line_buffer_n_373,u_line_buffer_n_374,u_line_buffer_n_375,u_line_buffer_n_376,u_line_buffer_n_377}),
        .\k10_r_reg[6]_0 (u_line_buffer_n_452),
        .\k11_r_reg[1] ({u_line_buffer_n_170,u_line_buffer_n_171,u_line_buffer_n_172,u_line_buffer_n_173,u_line_buffer_n_174,u_line_buffer_n_175,u_line_buffer_n_176,u_line_buffer_n_177}),
        .\k11_r_reg[1]_0 ({u_line_buffer_n_441,u_line_buffer_n_442}),
        .\k11_r_reg[4] ({u_line_buffer_n_187,u_line_buffer_n_188,u_line_buffer_n_189,u_line_buffer_n_190,u_line_buffer_n_191,u_line_buffer_n_192,u_line_buffer_n_193,u_line_buffer_n_194}),
        .\k11_r_reg[4]_0 ({u_line_buffer_n_443,u_line_buffer_n_444}),
        .\k11_r_reg[6] ({u_line_buffer_n_364,u_line_buffer_n_365,u_line_buffer_n_366,u_line_buffer_n_367,u_line_buffer_n_368,u_line_buffer_n_369,u_line_buffer_n_370}),
        .\k11_r_reg[6]_0 (u_line_buffer_n_445),
        .\k12_r_reg[1] ({u_line_buffer_n_128,u_line_buffer_n_129,u_line_buffer_n_130,u_line_buffer_n_131,u_line_buffer_n_132,u_line_buffer_n_133,u_line_buffer_n_134,u_line_buffer_n_135}),
        .\k12_r_reg[1]_0 ({u_line_buffer_n_434,u_line_buffer_n_435}),
        .\k12_r_reg[4] ({u_line_buffer_n_145,u_line_buffer_n_146,u_line_buffer_n_147,u_line_buffer_n_148,u_line_buffer_n_149,u_line_buffer_n_150,u_line_buffer_n_151,u_line_buffer_n_152}),
        .\k12_r_reg[4]_0 ({u_line_buffer_n_436,u_line_buffer_n_437}),
        .\k12_r_reg[6] ({u_line_buffer_n_357,u_line_buffer_n_358,u_line_buffer_n_359,u_line_buffer_n_360,u_line_buffer_n_361,u_line_buffer_n_362,u_line_buffer_n_363}),
        .\k12_r_reg[6]_0 (u_line_buffer_n_438),
        .\k20_r_reg[1] ({u_line_buffer_n_86,u_line_buffer_n_87,u_line_buffer_n_88,u_line_buffer_n_89,u_line_buffer_n_90,u_line_buffer_n_91,u_line_buffer_n_92,u_line_buffer_n_93}),
        .\k20_r_reg[1]_0 ({u_line_buffer_n_429,u_line_buffer_n_430}),
        .\k20_r_reg[4] ({u_line_buffer_n_103,u_line_buffer_n_104,u_line_buffer_n_105,u_line_buffer_n_106,u_line_buffer_n_107,u_line_buffer_n_108,u_line_buffer_n_109,u_line_buffer_n_110}),
        .\k20_r_reg[4]_0 ({u_line_buffer_n_431,u_line_buffer_n_432}),
        .\k20_r_reg[6] ({u_line_buffer_n_350,u_line_buffer_n_351,u_line_buffer_n_352,u_line_buffer_n_353,u_line_buffer_n_354,u_line_buffer_n_355,u_line_buffer_n_356}),
        .\k20_r_reg[6]_0 (u_line_buffer_n_433),
        .\k21_r_reg[1] ({u_line_buffer_n_44,u_line_buffer_n_45,u_line_buffer_n_46,u_line_buffer_n_47,u_line_buffer_n_48,u_line_buffer_n_49,u_line_buffer_n_50,u_line_buffer_n_51}),
        .\k21_r_reg[1]_0 ({u_line_buffer_n_424,u_line_buffer_n_425}),
        .\k21_r_reg[4] ({u_line_buffer_n_61,u_line_buffer_n_62,u_line_buffer_n_63,u_line_buffer_n_64,u_line_buffer_n_65,u_line_buffer_n_66,u_line_buffer_n_67,u_line_buffer_n_68}),
        .\k21_r_reg[4]_0 ({u_line_buffer_n_426,u_line_buffer_n_427}),
        .\k21_r_reg[6] ({u_line_buffer_n_343,u_line_buffer_n_344,u_line_buffer_n_345,u_line_buffer_n_346,u_line_buffer_n_347,u_line_buffer_n_348,u_line_buffer_n_349}),
        .\k21_r_reg[6]_0 (u_line_buffer_n_428),
        .lb_valid_out(lb_valid_out),
        .\line1_reg[31][5]__0_0 ({u_line_buffer_n_136,u_line_buffer_n_137,u_line_buffer_n_138,u_line_buffer_n_139,u_line_buffer_n_140,u_line_buffer_n_141,u_line_buffer_n_142}),
        .\line1_reg[31][5]__0_1 ({u_line_buffer_n_153,u_line_buffer_n_154,u_line_buffer_n_155,u_line_buffer_n_156,u_line_buffer_n_157,u_line_buffer_n_158,u_line_buffer_n_159}),
        .\line1_reg[31][5]__0_2 ({u_line_buffer_n_160,u_line_buffer_n_161,u_line_buffer_n_162,u_line_buffer_n_163,u_line_buffer_n_164,u_line_buffer_n_165,u_line_buffer_n_166,u_line_buffer_n_167}),
        .\line1_reg[31][6]__0_0 ({u_line_buffer_n_126,u_line_buffer_n_127}),
        .\line1_reg[31][6]__0_1 ({u_line_buffer_n_143,u_line_buffer_n_144}),
        .\line1_reg[31][6]__0_2 (u_line_buffer_n_481),
        .\line2_reg[31][5]__0_0 ({u_line_buffer_n_262,u_line_buffer_n_263,u_line_buffer_n_264,u_line_buffer_n_265,u_line_buffer_n_266,u_line_buffer_n_267,u_line_buffer_n_268}),
        .\line2_reg[31][5]__0_1 ({u_line_buffer_n_279,u_line_buffer_n_280,u_line_buffer_n_281,u_line_buffer_n_282,u_line_buffer_n_283,u_line_buffer_n_284,u_line_buffer_n_285}),
        .\line2_reg[31][5]__0_2 ({u_line_buffer_n_286,u_line_buffer_n_287,u_line_buffer_n_288,u_line_buffer_n_289,u_line_buffer_n_290,u_line_buffer_n_291,u_line_buffer_n_292,u_line_buffer_n_293}),
        .\line2_reg[31][6]__0_0 ({u_line_buffer_n_252,u_line_buffer_n_253}),
        .\line2_reg[31][6]__0_1 ({u_line_buffer_n_269,u_line_buffer_n_270}),
        .\line2_reg[31][6]__0_2 (u_line_buffer_n_487),
        .p00__59_carry__0({u_line_buffer_n_470,u_line_buffer_n_471,u_line_buffer_n_472}),
        .p00__85_carry__0({u_conv_pe_n_4,u_conv_pe_n_5,u_conv_pe_n_6}),
        .p00__85_carry__0_0(u_conv_pe_n_7),
        .p01__59_carry({u_line_buffer_n_467,u_line_buffer_n_468}),
        .p01__59_carry_0(k01_r),
        .p01__59_carry__0(u_line_buffer_n_490),
        .p01__86_carry__0({u_conv_pe_n_72,u_conv_pe_n_73}),
        .p01__86_carry__0_0({u_conv_pe_n_74,u_conv_pe_n_75,u_conv_pe_n_76}),
        .p01__86_carry__0_1(u_conv_pe_n_71),
        .p01__86_carry__0_2(u_conv_pe_n_77),
        .p02__59_carry({u_line_buffer_n_460,u_line_buffer_n_461}),
        .p02__59_carry_0(k02_r),
        .p02__59_carry__0(u_line_buffer_n_488),
        .p02__86_carry__0({u_conv_pe_n_62,u_conv_pe_n_63}),
        .p02__86_carry__0_0({u_conv_pe_n_64,u_conv_pe_n_65,u_conv_pe_n_66}),
        .p02__86_carry__0_1(u_conv_pe_n_61),
        .p02__86_carry__0_2(u_conv_pe_n_67),
        .p10__59_carry({u_line_buffer_n_453,u_line_buffer_n_454}),
        .p10__59_carry_0(k10_r),
        .p10__59_carry__0(u_line_buffer_n_486),
        .p10__86_carry__0({u_conv_pe_n_52,u_conv_pe_n_53}),
        .p10__86_carry__0_0({u_conv_pe_n_54,u_conv_pe_n_55,u_conv_pe_n_56}),
        .p10__86_carry__0_1(u_conv_pe_n_51),
        .p10__86_carry__0_2(u_conv_pe_n_57),
        .p11__59_carry({u_line_buffer_n_446,u_line_buffer_n_447}),
        .p11__59_carry_0(k11_r),
        .p11__59_carry__0(u_line_buffer_n_484),
        .p11__86_carry__0({u_conv_pe_n_42,u_conv_pe_n_43}),
        .p11__86_carry__0_0({u_conv_pe_n_44,u_conv_pe_n_45,u_conv_pe_n_46}),
        .p11__86_carry__0_1(u_conv_pe_n_41),
        .p11__86_carry__0_2(u_conv_pe_n_47),
        .p12__59_carry({u_line_buffer_n_439,u_line_buffer_n_440}),
        .p12__59_carry_0(k12_r),
        .p12__59_carry__0(u_line_buffer_n_482),
        .p12__86_carry__0({u_conv_pe_n_32,u_conv_pe_n_33}),
        .p12__86_carry__0_0({u_conv_pe_n_34,u_conv_pe_n_35,u_conv_pe_n_36}),
        .p12__86_carry__0_1(u_conv_pe_n_31),
        .p12__86_carry__0_2(u_conv_pe_n_37),
        .p20__59_carry(k20_r),
        .p20__59_carry__0({u_line_buffer_n_478,u_line_buffer_n_479,u_line_buffer_n_480}),
        .p20__86_carry__0({u_conv_pe_n_22,u_conv_pe_n_23}),
        .p20__86_carry__0_0({u_conv_pe_n_24,u_conv_pe_n_25,u_conv_pe_n_26}),
        .p20__86_carry__0_1(u_conv_pe_n_21),
        .p20__86_carry__0_2(u_conv_pe_n_27),
        .p21__59_carry(k21_r),
        .p21__59_carry__0({u_line_buffer_n_474,u_line_buffer_n_475,u_line_buffer_n_476}),
        .p21__86_carry__0({u_conv_pe_n_12,u_conv_pe_n_13}),
        .p21__86_carry__0_0({u_conv_pe_n_14,u_conv_pe_n_15,u_conv_pe_n_16}),
        .p21__86_carry__0_1(u_conv_pe_n_11),
        .p21__86_carry__0_2(u_conv_pe_n_17),
        .\r0_0_reg[5]_0 ({u_line_buffer_n_304,u_line_buffer_n_305,u_line_buffer_n_306,u_line_buffer_n_307,u_line_buffer_n_308,u_line_buffer_n_309,u_line_buffer_n_310}),
        .\r0_0_reg[5]_1 ({u_line_buffer_n_321,u_line_buffer_n_322,u_line_buffer_n_323,u_line_buffer_n_324,u_line_buffer_n_325,u_line_buffer_n_326,u_line_buffer_n_327}),
        .\r0_0_reg[5]_2 ({u_line_buffer_n_328,u_line_buffer_n_329,u_line_buffer_n_330,u_line_buffer_n_331,u_line_buffer_n_332,u_line_buffer_n_333,u_line_buffer_n_334,u_line_buffer_n_335}),
        .\r0_0_reg[6]_0 ({u_line_buffer_n_294,u_line_buffer_n_295}),
        .\r0_0_reg[6]_1 ({u_line_buffer_n_311,u_line_buffer_n_312}),
        .\r0_0_reg[6]_2 (u_line_buffer_n_489),
        .\r0_1_reg[5]_0 ({u_line_buffer_n_27,u_line_buffer_n_28,u_line_buffer_n_29,u_line_buffer_n_30,u_line_buffer_n_31,u_line_buffer_n_32,u_line_buffer_n_33}),
        .\r0_1_reg[5]_1 ({u_line_buffer_n_34,u_line_buffer_n_35,u_line_buffer_n_36,u_line_buffer_n_37,u_line_buffer_n_38,u_line_buffer_n_39,u_line_buffer_n_40,u_line_buffer_n_41}),
        .\r0_1_reg[6]_0 ({u_line_buffer_n_0,u_line_buffer_n_1}),
        .\r0_1_reg[6]_1 ({u_line_buffer_n_17,u_line_buffer_n_18}),
        .\r0_1_reg[6]_2 (u_line_buffer_n_469),
        .\r1_0_reg[5]_0 ({u_line_buffer_n_178,u_line_buffer_n_179,u_line_buffer_n_180,u_line_buffer_n_181,u_line_buffer_n_182,u_line_buffer_n_183,u_line_buffer_n_184}),
        .\r1_0_reg[5]_1 ({u_line_buffer_n_195,u_line_buffer_n_196,u_line_buffer_n_197,u_line_buffer_n_198,u_line_buffer_n_199,u_line_buffer_n_200,u_line_buffer_n_201}),
        .\r1_0_reg[5]_2 ({u_line_buffer_n_202,u_line_buffer_n_203,u_line_buffer_n_204,u_line_buffer_n_205,u_line_buffer_n_206,u_line_buffer_n_207,u_line_buffer_n_208,u_line_buffer_n_209}),
        .\r1_0_reg[6]_0 ({u_line_buffer_n_168,u_line_buffer_n_169}),
        .\r1_0_reg[6]_1 ({u_line_buffer_n_185,u_line_buffer_n_186}),
        .\r1_0_reg[6]_2 (u_line_buffer_n_483),
        .\r1_1_reg[5]_0 ({u_line_buffer_n_220,u_line_buffer_n_221,u_line_buffer_n_222,u_line_buffer_n_223,u_line_buffer_n_224,u_line_buffer_n_225,u_line_buffer_n_226}),
        .\r1_1_reg[5]_1 ({u_line_buffer_n_237,u_line_buffer_n_238,u_line_buffer_n_239,u_line_buffer_n_240,u_line_buffer_n_241,u_line_buffer_n_242,u_line_buffer_n_243}),
        .\r1_1_reg[5]_2 ({u_line_buffer_n_244,u_line_buffer_n_245,u_line_buffer_n_246,u_line_buffer_n_247,u_line_buffer_n_248,u_line_buffer_n_249,u_line_buffer_n_250,u_line_buffer_n_251}),
        .\r1_1_reg[6]_0 ({u_line_buffer_n_210,u_line_buffer_n_211}),
        .\r1_1_reg[6]_1 ({u_line_buffer_n_227,u_line_buffer_n_228}),
        .\r1_1_reg[6]_2 (u_line_buffer_n_485),
        .\r2_0_reg[5]_0 ({u_line_buffer_n_52,u_line_buffer_n_53,u_line_buffer_n_54,u_line_buffer_n_55,u_line_buffer_n_56,u_line_buffer_n_57,u_line_buffer_n_58}),
        .\r2_0_reg[5]_1 ({u_line_buffer_n_69,u_line_buffer_n_70,u_line_buffer_n_71,u_line_buffer_n_72,u_line_buffer_n_73,u_line_buffer_n_74,u_line_buffer_n_75}),
        .\r2_0_reg[5]_2 ({u_line_buffer_n_76,u_line_buffer_n_77,u_line_buffer_n_78,u_line_buffer_n_79,u_line_buffer_n_80,u_line_buffer_n_81,u_line_buffer_n_82,u_line_buffer_n_83}),
        .\r2_0_reg[6]_0 ({u_line_buffer_n_42,u_line_buffer_n_43}),
        .\r2_0_reg[6]_1 ({u_line_buffer_n_59,u_line_buffer_n_60}),
        .\r2_0_reg[6]_2 (u_line_buffer_n_473),
        .\r2_1_reg[5]_0 ({u_line_buffer_n_94,u_line_buffer_n_95,u_line_buffer_n_96,u_line_buffer_n_97,u_line_buffer_n_98,u_line_buffer_n_99,u_line_buffer_n_100}),
        .\r2_1_reg[5]_1 ({u_line_buffer_n_111,u_line_buffer_n_112,u_line_buffer_n_113,u_line_buffer_n_114,u_line_buffer_n_115,u_line_buffer_n_116,u_line_buffer_n_117}),
        .\r2_1_reg[5]_2 ({u_line_buffer_n_118,u_line_buffer_n_119,u_line_buffer_n_120,u_line_buffer_n_121,u_line_buffer_n_122,u_line_buffer_n_123,u_line_buffer_n_124,u_line_buffer_n_125}),
        .\r2_1_reg[6]_0 ({u_line_buffer_n_84,u_line_buffer_n_85}),
        .\r2_1_reg[6]_1 ({u_line_buffer_n_101,u_line_buffer_n_102}),
        .\r2_1_reg[6]_2 (u_line_buffer_n_477),
        .\row_cnt_reg[4]_0 (u_fsm_n_4),
        .rst_n(rst_n),
        .rst_n_0(rst_n_0),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tvalid(s_axis_tvalid),
        .stream_in_accept(stream_in_accept),
        .sum_result(sum_result),
        .sum_result__152_carry__0({u_line_buffer_n_500,u_line_buffer_n_501,u_line_buffer_n_502}),
        .sum_result__152_carry__0_0(p12),
        .sum_result__152_carry__0_1({u_conv_pe_n_84,u_conv_pe_n_85,u_conv_pe_n_86}),
        .sum_result__209_carry__0({u_line_buffer_n_503,u_line_buffer_n_504,u_line_buffer_n_505}),
        .sum_result__209_carry__0_0(p11),
        .sum_result__209_carry__0_1({u_conv_pe_n_87,u_conv_pe_n_88,u_conv_pe_n_89}),
        .sum_result__269_carry__0({u_line_buffer_n_506,u_line_buffer_n_507,u_line_buffer_n_508}),
        .sum_result__269_carry__0_0(p10),
        .sum_result__269_carry__0_1({u_conv_pe_n_90,u_conv_pe_n_91,u_conv_pe_n_92}),
        .sum_result__332_carry__0({u_line_buffer_n_509,u_line_buffer_n_510,u_line_buffer_n_511}),
        .sum_result__332_carry__0_0(p02),
        .sum_result__332_carry__0_1({u_conv_pe_n_93,u_conv_pe_n_94,u_conv_pe_n_95}),
        .sum_result__398_carry__0(p01),
        .sum_result__398_carry__0_0(C),
        .sum_result__47_carry__0({u_line_buffer_n_494,u_line_buffer_n_495,u_line_buffer_n_496}),
        .sum_result__47_carry__0_0(p21),
        .sum_result__47_carry__0_1({u_conv_pe_n_78,u_conv_pe_n_79,u_conv_pe_n_80}),
        .sum_result__98_carry__0({u_line_buffer_n_497,u_line_buffer_n_498,u_line_buffer_n_499}),
        .sum_result__98_carry__0_0(p20),
        .sum_result__98_carry__0_1({u_conv_pe_n_81,u_conv_pe_n_82,u_conv_pe_n_83}),
        .sum_result_carry__0({u_line_buffer_n_491,u_line_buffer_n_492,u_line_buffer_n_493}));
endmodule

(* ORIG_REF_NAME = "conv2d_tiling_wrapper" *) 
module design_1_conv2d_tiling_wrapper_0_0_conv2d_tiling_wrapper
   (m_axis_tdata,
    s_axi_awready,
    s_axi_arready,
    s_axi_rdata,
    s_axis_tready_reg,
    m_axis_tvalid,
    m_axis_tlast,
    s_axi_bvalid,
    s_axi_rvalid,
    s_axis_tdata,
    clk,
    s_axi_wdata,
    s_axis_tvalid,
    m_axis_tready,
    s_axi_awaddr,
    s_axi_wvalid,
    s_axi_awvalid,
    s_axi_arvalid,
    s_axi_araddr,
    s_axi_bready,
    s_axi_rready,
    rst_n);
  output [31:0]m_axis_tdata;
  output s_axi_awready;
  output s_axi_arready;
  output [7:0]s_axi_rdata;
  output s_axis_tready_reg;
  output m_axis_tvalid;
  output m_axis_tlast;
  output s_axi_bvalid;
  output s_axi_rvalid;
  input [7:0]s_axis_tdata;
  input clk;
  input [7:0]s_axi_wdata;
  input s_axis_tvalid;
  input m_axis_tready;
  input [3:0]s_axi_awaddr;
  input s_axi_wvalid;
  input s_axi_awvalid;
  input s_axi_arvalid;
  input [3:0]s_axi_araddr;
  input s_axi_bready;
  input s_axi_rready;
  input rst_n;

  wire arready_r0;
  wire awready_r0;
  wire bvalid_r_i_1_n_0;
  wire clk;
  wire \kernel_regs[0][7]_i_1_n_0 ;
  wire \kernel_regs[1][7]_i_1_n_0 ;
  wire \kernel_regs[2][7]_i_1_n_0 ;
  wire \kernel_regs[3][7]_i_1_n_0 ;
  wire \kernel_regs[4][7]_i_1_n_0 ;
  wire \kernel_regs[5][7]_i_1_n_0 ;
  wire \kernel_regs[6][7]_i_1_n_0 ;
  wire \kernel_regs[7][7]_i_1_n_0 ;
  wire \kernel_regs[8][7]_i_1_n_0 ;
  wire [7:0]\kernel_regs_reg[0] ;
  wire [7:0]\kernel_regs_reg[1] ;
  wire [7:0]\kernel_regs_reg[2] ;
  wire [7:0]\kernel_regs_reg[3] ;
  wire [7:0]\kernel_regs_reg[4] ;
  wire [7:0]\kernel_regs_reg[5] ;
  wire [7:0]\kernel_regs_reg[6] ;
  wire [7:0]\kernel_regs_reg[7] ;
  wire [7:0]\kernel_regs_reg[8] ;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire rst_n;
  wire [3:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [7:0]s_axi_rdata;
  wire \s_axi_rdata[0]_i_1_n_0 ;
  wire \s_axi_rdata[0]_i_3_n_0 ;
  wire \s_axi_rdata[0]_i_4_n_0 ;
  wire \s_axi_rdata[1]_i_1_n_0 ;
  wire \s_axi_rdata[1]_i_3_n_0 ;
  wire \s_axi_rdata[1]_i_4_n_0 ;
  wire \s_axi_rdata[2]_i_1_n_0 ;
  wire \s_axi_rdata[2]_i_3_n_0 ;
  wire \s_axi_rdata[2]_i_4_n_0 ;
  wire \s_axi_rdata[31]_i_1_n_0 ;
  wire \s_axi_rdata[31]_i_3_n_0 ;
  wire \s_axi_rdata[31]_i_4_n_0 ;
  wire \s_axi_rdata[3]_i_1_n_0 ;
  wire \s_axi_rdata[3]_i_3_n_0 ;
  wire \s_axi_rdata[3]_i_4_n_0 ;
  wire \s_axi_rdata[4]_i_1_n_0 ;
  wire \s_axi_rdata[4]_i_3_n_0 ;
  wire \s_axi_rdata[4]_i_4_n_0 ;
  wire \s_axi_rdata[5]_i_1_n_0 ;
  wire \s_axi_rdata[5]_i_3_n_0 ;
  wire \s_axi_rdata[5]_i_4_n_0 ;
  wire \s_axi_rdata[6]_i_1_n_0 ;
  wire \s_axi_rdata[6]_i_3_n_0 ;
  wire \s_axi_rdata[6]_i_4_n_0 ;
  wire \s_axi_rdata_reg[0]_i_2_n_0 ;
  wire \s_axi_rdata_reg[1]_i_2_n_0 ;
  wire \s_axi_rdata_reg[2]_i_2_n_0 ;
  wire \s_axi_rdata_reg[31]_i_2_n_0 ;
  wire \s_axi_rdata_reg[3]_i_2_n_0 ;
  wire \s_axi_rdata_reg[4]_i_2_n_0 ;
  wire \s_axi_rdata_reg[5]_i_2_n_0 ;
  wire \s_axi_rdata_reg[6]_i_2_n_0 ;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire s_axi_rvalid_i_1_n_0;
  wire [7:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire [7:0]s_axis_tdata;
  wire s_axis_tready_reg;
  wire s_axis_tvalid;
  wire u_conv2d_tiling_top_n_32;

  LUT2 #(
    .INIT(4'h2)) 
    arready_r_i_1
       (.I0(s_axi_arvalid),
        .I1(s_axi_arready),
        .O(arready_r0));
  FDCE arready_r_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(arready_r0),
        .Q(s_axi_arready));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT3 #(
    .INIT(8'h08)) 
    awready_r_i_1
       (.I0(s_axi_wvalid),
        .I1(s_axi_awvalid),
        .I2(s_axi_awready),
        .O(awready_r0));
  FDCE awready_r_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(awready_r0),
        .Q(s_axi_awready));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT5 #(
    .INIT(32'h00FF8080)) 
    bvalid_r_i_1
       (.I0(s_axi_awready),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(s_axi_bready),
        .I4(s_axi_bvalid),
        .O(bvalid_r_i_1_n_0));
  FDCE bvalid_r_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(bvalid_r_i_1_n_0),
        .Q(s_axi_bvalid));
  LUT5 #(
    .INIT(32'h00000002)) 
    \kernel_regs[0][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[0][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \kernel_regs[1][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[1][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \kernel_regs[2][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[1]),
        .I4(s_axi_awaddr[0]),
        .O(\kernel_regs[2][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \kernel_regs[3][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[3][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \kernel_regs[4][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_awaddr[2]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[4][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \kernel_regs[5][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[1]),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_awaddr[2]),
        .O(\kernel_regs[5][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \kernel_regs[6][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[3]),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_awaddr[1]),
        .I4(s_axi_awaddr[2]),
        .O(\kernel_regs[6][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h08000000)) 
    \kernel_regs[7][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[2]),
        .I2(s_axi_awaddr[3]),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[7][7]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000200)) 
    \kernel_regs[8][7]_i_1 
       (.I0(awready_r0),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_awaddr[2]),
        .I3(s_axi_awaddr[3]),
        .I4(s_axi_awaddr[1]),
        .O(\kernel_regs[8][7]_i_1_n_0 ));
  FDCE \kernel_regs_reg[0][0] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[0] [0]));
  FDCE \kernel_regs_reg[0][1] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[0] [1]));
  FDCE \kernel_regs_reg[0][2] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[0] [2]));
  FDCE \kernel_regs_reg[0][3] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[0] [3]));
  FDCE \kernel_regs_reg[0][4] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[0] [4]));
  FDCE \kernel_regs_reg[0][5] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[0] [5]));
  FDCE \kernel_regs_reg[0][6] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[0] [6]));
  FDCE \kernel_regs_reg[0][7] 
       (.C(clk),
        .CE(\kernel_regs[0][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[0] [7]));
  FDCE \kernel_regs_reg[1][0] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[1] [0]));
  FDCE \kernel_regs_reg[1][1] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[1] [1]));
  FDCE \kernel_regs_reg[1][2] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[1] [2]));
  FDCE \kernel_regs_reg[1][3] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[1] [3]));
  FDCE \kernel_regs_reg[1][4] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[1] [4]));
  FDCE \kernel_regs_reg[1][5] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[1] [5]));
  FDCE \kernel_regs_reg[1][6] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[1] [6]));
  FDCE \kernel_regs_reg[1][7] 
       (.C(clk),
        .CE(\kernel_regs[1][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[1] [7]));
  FDCE \kernel_regs_reg[2][0] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[2] [0]));
  FDCE \kernel_regs_reg[2][1] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[2] [1]));
  FDCE \kernel_regs_reg[2][2] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[2] [2]));
  FDCE \kernel_regs_reg[2][3] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[2] [3]));
  FDCE \kernel_regs_reg[2][4] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[2] [4]));
  FDCE \kernel_regs_reg[2][5] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[2] [5]));
  FDCE \kernel_regs_reg[2][6] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[2] [6]));
  FDCE \kernel_regs_reg[2][7] 
       (.C(clk),
        .CE(\kernel_regs[2][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[2] [7]));
  FDCE \kernel_regs_reg[3][0] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[3] [0]));
  FDCE \kernel_regs_reg[3][1] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[3] [1]));
  FDCE \kernel_regs_reg[3][2] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[3] [2]));
  FDCE \kernel_regs_reg[3][3] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[3] [3]));
  FDCE \kernel_regs_reg[3][4] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[3] [4]));
  FDCE \kernel_regs_reg[3][5] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[3] [5]));
  FDCE \kernel_regs_reg[3][6] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[3] [6]));
  FDCE \kernel_regs_reg[3][7] 
       (.C(clk),
        .CE(\kernel_regs[3][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[3] [7]));
  FDCE \kernel_regs_reg[4][0] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[4] [0]));
  FDCE \kernel_regs_reg[4][1] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[4] [1]));
  FDCE \kernel_regs_reg[4][2] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[4] [2]));
  FDCE \kernel_regs_reg[4][3] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[4] [3]));
  FDCE \kernel_regs_reg[4][4] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[4] [4]));
  FDCE \kernel_regs_reg[4][5] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[4] [5]));
  FDCE \kernel_regs_reg[4][6] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[4] [6]));
  FDCE \kernel_regs_reg[4][7] 
       (.C(clk),
        .CE(\kernel_regs[4][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[4] [7]));
  FDCE \kernel_regs_reg[5][0] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[5] [0]));
  FDCE \kernel_regs_reg[5][1] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[5] [1]));
  FDCE \kernel_regs_reg[5][2] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[5] [2]));
  FDCE \kernel_regs_reg[5][3] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[5] [3]));
  FDCE \kernel_regs_reg[5][4] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[5] [4]));
  FDCE \kernel_regs_reg[5][5] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[5] [5]));
  FDCE \kernel_regs_reg[5][6] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[5] [6]));
  FDCE \kernel_regs_reg[5][7] 
       (.C(clk),
        .CE(\kernel_regs[5][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[5] [7]));
  FDCE \kernel_regs_reg[6][0] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[6] [0]));
  FDCE \kernel_regs_reg[6][1] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[6] [1]));
  FDCE \kernel_regs_reg[6][2] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[6] [2]));
  FDCE \kernel_regs_reg[6][3] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[6] [3]));
  FDCE \kernel_regs_reg[6][4] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[6] [4]));
  FDCE \kernel_regs_reg[6][5] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[6] [5]));
  FDCE \kernel_regs_reg[6][6] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[6] [6]));
  FDCE \kernel_regs_reg[6][7] 
       (.C(clk),
        .CE(\kernel_regs[6][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[6] [7]));
  FDCE \kernel_regs_reg[7][0] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[7] [0]));
  FDCE \kernel_regs_reg[7][1] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[7] [1]));
  FDCE \kernel_regs_reg[7][2] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[7] [2]));
  FDCE \kernel_regs_reg[7][3] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[7] [3]));
  FDCE \kernel_regs_reg[7][4] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[7] [4]));
  FDCE \kernel_regs_reg[7][5] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[7] [5]));
  FDCE \kernel_regs_reg[7][6] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[7] [6]));
  FDCE \kernel_regs_reg[7][7] 
       (.C(clk),
        .CE(\kernel_regs[7][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[7] [7]));
  FDCE \kernel_regs_reg[8][0] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[0]),
        .Q(\kernel_regs_reg[8] [0]));
  FDCE \kernel_regs_reg[8][1] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[1]),
        .Q(\kernel_regs_reg[8] [1]));
  FDCE \kernel_regs_reg[8][2] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[2]),
        .Q(\kernel_regs_reg[8] [2]));
  FDCE \kernel_regs_reg[8][3] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[3]),
        .Q(\kernel_regs_reg[8] [3]));
  FDCE \kernel_regs_reg[8][4] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[4]),
        .Q(\kernel_regs_reg[8] [4]));
  FDCE \kernel_regs_reg[8][5] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[5]),
        .Q(\kernel_regs_reg[8] [5]));
  FDCE \kernel_regs_reg[8][6] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[6]),
        .Q(\kernel_regs_reg[8] [6]));
  FDCE \kernel_regs_reg[8][7] 
       (.C(clk),
        .CE(\kernel_regs[8][7]_i_1_n_0 ),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_wdata[7]),
        .Q(\kernel_regs_reg[8] [7]));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[0]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[0]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [0]),
        .O(\s_axi_rdata[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[0]_i_3 
       (.I0(\kernel_regs_reg[3] [0]),
        .I1(\kernel_regs_reg[2] [0]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [0]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [0]),
        .O(\s_axi_rdata[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[0]_i_4 
       (.I0(\kernel_regs_reg[7] [0]),
        .I1(\kernel_regs_reg[6] [0]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [0]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [0]),
        .O(\s_axi_rdata[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[1]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[1]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [1]),
        .O(\s_axi_rdata[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[1]_i_3 
       (.I0(\kernel_regs_reg[3] [1]),
        .I1(\kernel_regs_reg[2] [1]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [1]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [1]),
        .O(\s_axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[1]_i_4 
       (.I0(\kernel_regs_reg[7] [1]),
        .I1(\kernel_regs_reg[6] [1]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [1]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [1]),
        .O(\s_axi_rdata[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[2]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[2]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [2]),
        .O(\s_axi_rdata[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[2]_i_3 
       (.I0(\kernel_regs_reg[3] [2]),
        .I1(\kernel_regs_reg[2] [2]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [2]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [2]),
        .O(\s_axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[2]_i_4 
       (.I0(\kernel_regs_reg[7] [2]),
        .I1(\kernel_regs_reg[6] [2]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [2]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [2]),
        .O(\s_axi_rdata[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[31]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[31]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [7]),
        .O(\s_axi_rdata[31]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[31]_i_3 
       (.I0(\kernel_regs_reg[3] [7]),
        .I1(\kernel_regs_reg[2] [7]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [7]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [7]),
        .O(\s_axi_rdata[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[31]_i_4 
       (.I0(\kernel_regs_reg[7] [7]),
        .I1(\kernel_regs_reg[6] [7]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [7]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [7]),
        .O(\s_axi_rdata[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[3]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[3]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [3]),
        .O(\s_axi_rdata[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[3]_i_3 
       (.I0(\kernel_regs_reg[3] [3]),
        .I1(\kernel_regs_reg[2] [3]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [3]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [3]),
        .O(\s_axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[3]_i_4 
       (.I0(\kernel_regs_reg[7] [3]),
        .I1(\kernel_regs_reg[6] [3]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [3]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [3]),
        .O(\s_axi_rdata[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[4]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[4]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [4]),
        .O(\s_axi_rdata[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[4]_i_3 
       (.I0(\kernel_regs_reg[3] [4]),
        .I1(\kernel_regs_reg[2] [4]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [4]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [4]),
        .O(\s_axi_rdata[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[4]_i_4 
       (.I0(\kernel_regs_reg[7] [4]),
        .I1(\kernel_regs_reg[6] [4]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [4]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [4]),
        .O(\s_axi_rdata[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[5]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[5]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [5]),
        .O(\s_axi_rdata[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[5]_i_3 
       (.I0(\kernel_regs_reg[3] [5]),
        .I1(\kernel_regs_reg[2] [5]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [5]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [5]),
        .O(\s_axi_rdata[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[5]_i_4 
       (.I0(\kernel_regs_reg[7] [5]),
        .I1(\kernel_regs_reg[6] [5]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [5]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [5]),
        .O(\s_axi_rdata[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0101FF000000FF00)) 
    \s_axi_rdata[6]_i_1 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(\s_axi_rdata_reg[6]_i_2_n_0 ),
        .I4(s_axi_araddr[3]),
        .I5(\kernel_regs_reg[8] [6]),
        .O(\s_axi_rdata[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[6]_i_3 
       (.I0(\kernel_regs_reg[3] [6]),
        .I1(\kernel_regs_reg[2] [6]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[1] [6]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[0] [6]),
        .O(\s_axi_rdata[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \s_axi_rdata[6]_i_4 
       (.I0(\kernel_regs_reg[7] [6]),
        .I1(\kernel_regs_reg[6] [6]),
        .I2(s_axi_araddr[1]),
        .I3(\kernel_regs_reg[5] [6]),
        .I4(s_axi_araddr[0]),
        .I5(\kernel_regs_reg[4] [6]),
        .O(\s_axi_rdata[6]_i_4_n_0 ));
  FDCE \s_axi_rdata_reg[0] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[0]_i_1_n_0 ),
        .Q(s_axi_rdata[0]));
  MUXF7 \s_axi_rdata_reg[0]_i_2 
       (.I0(\s_axi_rdata[0]_i_3_n_0 ),
        .I1(\s_axi_rdata[0]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[0]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[1] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[1]_i_1_n_0 ),
        .Q(s_axi_rdata[1]));
  MUXF7 \s_axi_rdata_reg[1]_i_2 
       (.I0(\s_axi_rdata[1]_i_3_n_0 ),
        .I1(\s_axi_rdata[1]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[1]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[2] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[2]_i_1_n_0 ),
        .Q(s_axi_rdata[2]));
  MUXF7 \s_axi_rdata_reg[2]_i_2 
       (.I0(\s_axi_rdata[2]_i_3_n_0 ),
        .I1(\s_axi_rdata[2]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[2]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[31] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[31]_i_1_n_0 ),
        .Q(s_axi_rdata[7]));
  MUXF7 \s_axi_rdata_reg[31]_i_2 
       (.I0(\s_axi_rdata[31]_i_3_n_0 ),
        .I1(\s_axi_rdata[31]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[31]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[3] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[3]_i_1_n_0 ),
        .Q(s_axi_rdata[3]));
  MUXF7 \s_axi_rdata_reg[3]_i_2 
       (.I0(\s_axi_rdata[3]_i_3_n_0 ),
        .I1(\s_axi_rdata[3]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[3]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[4] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[4]_i_1_n_0 ),
        .Q(s_axi_rdata[4]));
  MUXF7 \s_axi_rdata_reg[4]_i_2 
       (.I0(\s_axi_rdata[4]_i_3_n_0 ),
        .I1(\s_axi_rdata[4]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[4]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[5] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[5]_i_1_n_0 ),
        .Q(s_axi_rdata[5]));
  MUXF7 \s_axi_rdata_reg[5]_i_2 
       (.I0(\s_axi_rdata[5]_i_3_n_0 ),
        .I1(\s_axi_rdata[5]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[5]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  FDCE \s_axi_rdata_reg[6] 
       (.C(clk),
        .CE(arready_r0),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(\s_axi_rdata[6]_i_1_n_0 ),
        .Q(s_axi_rdata[6]));
  MUXF7 \s_axi_rdata_reg[6]_i_2 
       (.I0(\s_axi_rdata[6]_i_3_n_0 ),
        .I1(\s_axi_rdata[6]_i_4_n_0 ),
        .O(\s_axi_rdata_reg[6]_i_2_n_0 ),
        .S(s_axi_araddr[2]));
  LUT4 #(
    .INIT(16'h2722)) 
    s_axi_rvalid_i_1
       (.I0(s_axi_rvalid),
        .I1(s_axi_rready),
        .I2(s_axi_arready),
        .I3(s_axi_arvalid),
        .O(s_axi_rvalid_i_1_n_0));
  FDCE s_axi_rvalid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(u_conv2d_tiling_top_n_32),
        .D(s_axi_rvalid_i_1_n_0),
        .Q(s_axi_rvalid));
  design_1_conv2d_tiling_wrapper_0_0_conv2d_tiling_top u_conv2d_tiling_top
       (.Q(\kernel_regs_reg[0] ),
        .clk(clk),
        .\k01_r_reg[7]_0 (\kernel_regs_reg[1] ),
        .\k02_r_reg[7]_0 (\kernel_regs_reg[2] ),
        .\k10_r_reg[7]_0 (\kernel_regs_reg[3] ),
        .\k11_r_reg[7]_0 (\kernel_regs_reg[4] ),
        .\k12_r_reg[7]_0 (\kernel_regs_reg[5] ),
        .\k20_r_reg[7]_0 (\kernel_regs_reg[6] ),
        .\k21_r_reg[7]_0 (\kernel_regs_reg[7] ),
        .\k22_r_reg[7]_0 (\kernel_regs_reg[8] ),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tlast(m_axis_tlast),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .rst_n(rst_n),
        .rst_n_0(u_conv2d_tiling_top_n_32),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tready_reg(s_axis_tready_reg),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "conv_pe" *) 
module design_1_conv2d_tiling_wrapper_0_0_conv_pe
   (pe_valid_out,
    CO,
    O,
    \k00_r_reg[6] ,
    \k00_r_reg[6]_0 ,
    p21__86_carry__0_i_5,
    \k21_r_reg[4] ,
    \k21_r_reg[4]_0 ,
    \k21_r_reg[6] ,
    \k21_r_reg[6]_0 ,
    p20__86_carry__0_i_5,
    \k20_r_reg[4] ,
    \k20_r_reg[4]_0 ,
    \k20_r_reg[6] ,
    \k20_r_reg[6]_0 ,
    p12__86_carry__0_i_5_0,
    \k12_r_reg[4] ,
    \k12_r_reg[4]_0 ,
    \k12_r_reg[6] ,
    \k12_r_reg[6]_0 ,
    p11__86_carry__0_i_5_0,
    \k11_r_reg[4] ,
    \k11_r_reg[4]_0 ,
    \k11_r_reg[6] ,
    \k11_r_reg[6]_0 ,
    p10__86_carry__0_i_5_0,
    \k10_r_reg[4] ,
    \k10_r_reg[4]_0 ,
    \k10_r_reg[6] ,
    \k10_r_reg[6]_0 ,
    p02__86_carry__0_i_5_0,
    \k02_r_reg[4] ,
    \k02_r_reg[4]_0 ,
    \k02_r_reg[6] ,
    \k02_r_reg[6]_0 ,
    p01__86_carry__0_i_5_0,
    \k01_r_reg[4] ,
    \k01_r_reg[4]_0 ,
    \k01_r_reg[6] ,
    \k01_r_reg[6]_0 ,
    sum_result_carry__0_i_9_0,
    sum_result__47_carry__0_i_9_0,
    sum_result__98_carry__0_i_9_0,
    sum_result__152_carry__0_i_9_0,
    sum_result__209_carry__0_i_9_0,
    sum_result__269_carry__0_i_9_0,
    sum_result__332_carry__0_i_9_0,
    sum_result,
    sum_result__398_carry__1_i_7_0,
    D,
    m_axis_tready_0,
    conv_valid_d1,
    E,
    lb_valid_out,
    clk,
    out_valid_reg_0,
    DI,
    S,
    p00__85_carry_i_3_0,
    p00__85_carry_i_3_1,
    p00__85_carry_i_16_0,
    p00__85_carry_i_16_1,
    p00__85_carry__0_i_5,
    p00__85_carry__0_i_5_0,
    p00__85_carry_i_5_0,
    p00__85_carry_i_5_1,
    p00__85_carry__0_i_3,
    p00__85_carry__0_i_3_0,
    sum_result_carry__0_i_5_0,
    sum_result__47_carry_0,
    sum_result__47_carry_1,
    p21__86_carry_i_3_0,
    p21__86_carry_i_3_1,
    sum_result__47_carry_i_5_0,
    sum_result__47_carry_i_5_1,
    p21__86_carry__0_i_5_0,
    p21__86_carry__0_i_5_1,
    p21__86_carry_i_5_0,
    p21__86_carry_i_5_1,
    p21__86_carry__0_i_3,
    p21__86_carry__0_i_3_0,
    sum_result__47_carry__0_i_5,
    sum_result__98_carry_0,
    sum_result__98_carry_1,
    p20__86_carry_i_3_0,
    p20__86_carry_i_3_1,
    sum_result__98_carry_i_5_0,
    sum_result__98_carry_i_5_1,
    p20__86_carry__0_i_5_0,
    p20__86_carry__0_i_5_1,
    p20__86_carry_i_5_0,
    p20__86_carry_i_5_1,
    p20__86_carry__0_i_3,
    p20__86_carry__0_i_3_0,
    sum_result__98_carry__0_i_5,
    sum_result__152_carry_0,
    sum_result__152_carry_1,
    p12__86_carry_i_3_0,
    p12__86_carry_i_3_1,
    sum_result__152_carry_i_5_0,
    sum_result__152_carry_i_5_1,
    p12__86_carry__0_i_2,
    p12__86_carry__0_i_2_0,
    p12__86_carry_i_5_0,
    p12__86_carry_i_5_1,
    p12__86_carry__0_i_3,
    p12__86_carry__0_i_3_0,
    sum_result__152_carry__0_i_5,
    sum_result__152_carry__0_i_5_0,
    sum_result__209_carry_0,
    sum_result__209_carry_1,
    p11__86_carry_i_3_0,
    p11__86_carry_i_3_1,
    sum_result__209_carry_i_5_0,
    sum_result__209_carry_i_5_1,
    p11__86_carry__0_i_2,
    p11__86_carry__0_i_2_0,
    p11__86_carry_i_5_0,
    p11__86_carry_i_5_1,
    p11__86_carry__0_i_3,
    p11__86_carry__0_i_3_0,
    sum_result__209_carry__0_i_5,
    sum_result__209_carry__0_i_5_0,
    sum_result__269_carry_0,
    sum_result__269_carry_1,
    p10__86_carry_i_3_0,
    p10__86_carry_i_3_1,
    sum_result__269_carry_i_5_0,
    sum_result__269_carry_i_5_1,
    p10__86_carry__0_i_2,
    p10__86_carry__0_i_2_0,
    p10__86_carry_i_5_0,
    p10__86_carry_i_5_1,
    p10__86_carry__0_i_3,
    p10__86_carry__0_i_3_0,
    sum_result__269_carry__0_i_5,
    sum_result__269_carry__0_i_5_0,
    sum_result__332_carry_0,
    sum_result__332_carry_1,
    p02__86_carry_i_3_0,
    p02__86_carry_i_3_1,
    sum_result__332_carry_i_5_0,
    sum_result__332_carry_i_5_1,
    p02__86_carry__0_i_2,
    p02__86_carry__0_i_2_0,
    p02__86_carry_i_5_0,
    p02__86_carry_i_5_1,
    p02__86_carry__0_i_3,
    p02__86_carry__0_i_3_0,
    sum_result__332_carry__0_i_5,
    sum_result__332_carry__0_i_5_0,
    sum_result__398_carry_0,
    sum_result__398_carry_1,
    p01__86_carry_i_3_0,
    p01__86_carry_i_3_1,
    sum_result__398_carry_i_5_0,
    sum_result__398_carry_i_5_1,
    p01__86_carry__0_i_2,
    p01__86_carry__0_i_2_0,
    p01__86_carry_i_5_0,
    p01__86_carry_i_5_1,
    p01__86_carry__0_i_3,
    p01__86_carry__0_i_3_0,
    sum_result__398_carry__0_i_5,
    sum_result__398_carry__0_i_5_0,
    sum_result__98_carry__0_i_9_1,
    sum_result__152_carry__0_i_9_1,
    sum_result__209_carry__0_i_9_1,
    sum_result__269_carry__0_i_9_1,
    sum_result__332_carry__0_i_9_1,
    sum_result__398_carry__0_i_9_0,
    \conv_out_reg[15]_0 ,
    Q,
    s_axis_tdata,
    clear,
    m_axis_tready,
    m_axis_tvalid,
    \conv_out_reg[30]_0 );
  output pe_valid_out;
  output [0:0]CO;
  output [1:0]O;
  output [2:0]\k00_r_reg[6] ;
  output [0:0]\k00_r_reg[6]_0 ;
  output [2:0]p21__86_carry__0_i_5;
  output [0:0]\k21_r_reg[4] ;
  output [1:0]\k21_r_reg[4]_0 ;
  output [2:0]\k21_r_reg[6] ;
  output [0:0]\k21_r_reg[6]_0 ;
  output [2:0]p20__86_carry__0_i_5;
  output [0:0]\k20_r_reg[4] ;
  output [1:0]\k20_r_reg[4]_0 ;
  output [2:0]\k20_r_reg[6] ;
  output [0:0]\k20_r_reg[6]_0 ;
  output [2:0]p12__86_carry__0_i_5_0;
  output [0:0]\k12_r_reg[4] ;
  output [1:0]\k12_r_reg[4]_0 ;
  output [2:0]\k12_r_reg[6] ;
  output [0:0]\k12_r_reg[6]_0 ;
  output [2:0]p11__86_carry__0_i_5_0;
  output [0:0]\k11_r_reg[4] ;
  output [1:0]\k11_r_reg[4]_0 ;
  output [2:0]\k11_r_reg[6] ;
  output [0:0]\k11_r_reg[6]_0 ;
  output [2:0]p10__86_carry__0_i_5_0;
  output [0:0]\k10_r_reg[4] ;
  output [1:0]\k10_r_reg[4]_0 ;
  output [2:0]\k10_r_reg[6] ;
  output [0:0]\k10_r_reg[6]_0 ;
  output [2:0]p02__86_carry__0_i_5_0;
  output [0:0]\k02_r_reg[4] ;
  output [1:0]\k02_r_reg[4]_0 ;
  output [2:0]\k02_r_reg[6] ;
  output [0:0]\k02_r_reg[6]_0 ;
  output [2:0]p01__86_carry__0_i_5_0;
  output [0:0]\k01_r_reg[4] ;
  output [1:0]\k01_r_reg[4]_0 ;
  output [2:0]\k01_r_reg[6] ;
  output [0:0]\k01_r_reg[6]_0 ;
  output [2:0]sum_result_carry__0_i_9_0;
  output [2:0]sum_result__47_carry__0_i_9_0;
  output [2:0]sum_result__98_carry__0_i_9_0;
  output [2:0]sum_result__152_carry__0_i_9_0;
  output [2:0]sum_result__209_carry__0_i_9_0;
  output [2:0]sum_result__269_carry__0_i_9_0;
  output [2:0]sum_result__332_carry__0_i_9_0;
  output [22:0]sum_result;
  output [0:0]sum_result__398_carry__1_i_7_0;
  output [23:0]D;
  output m_axis_tready_0;
  output conv_valid_d1;
  output [0:0]E;
  input lb_valid_out;
  input clk;
  input out_valid_reg_0;
  input [6:0]DI;
  input [7:0]S;
  input [1:0]p00__85_carry_i_3_0;
  input [1:0]p00__85_carry_i_3_1;
  input [6:0]p00__85_carry_i_16_0;
  input [7:0]p00__85_carry_i_16_1;
  input [1:0]p00__85_carry__0_i_5;
  input [1:0]p00__85_carry__0_i_5_0;
  input [6:0]p00__85_carry_i_5_0;
  input [7:0]p00__85_carry_i_5_1;
  input [0:0]p00__85_carry__0_i_3;
  input [0:0]p00__85_carry__0_i_3_0;
  input [2:0]sum_result_carry__0_i_5_0;
  input [6:0]sum_result__47_carry_0;
  input [7:0]sum_result__47_carry_1;
  input [1:0]p21__86_carry_i_3_0;
  input [1:0]p21__86_carry_i_3_1;
  input [6:0]sum_result__47_carry_i_5_0;
  input [7:0]sum_result__47_carry_i_5_1;
  input [1:0]p21__86_carry__0_i_5_0;
  input [1:0]p21__86_carry__0_i_5_1;
  input [6:0]p21__86_carry_i_5_0;
  input [7:0]p21__86_carry_i_5_1;
  input [0:0]p21__86_carry__0_i_3;
  input [0:0]p21__86_carry__0_i_3_0;
  input [2:0]sum_result__47_carry__0_i_5;
  input [6:0]sum_result__98_carry_0;
  input [7:0]sum_result__98_carry_1;
  input [1:0]p20__86_carry_i_3_0;
  input [1:0]p20__86_carry_i_3_1;
  input [6:0]sum_result__98_carry_i_5_0;
  input [7:0]sum_result__98_carry_i_5_1;
  input [1:0]p20__86_carry__0_i_5_0;
  input [1:0]p20__86_carry__0_i_5_1;
  input [6:0]p20__86_carry_i_5_0;
  input [7:0]p20__86_carry_i_5_1;
  input [0:0]p20__86_carry__0_i_3;
  input [0:0]p20__86_carry__0_i_3_0;
  input [2:0]sum_result__98_carry__0_i_5;
  input [6:0]sum_result__152_carry_0;
  input [7:0]sum_result__152_carry_1;
  input [1:0]p12__86_carry_i_3_0;
  input [1:0]p12__86_carry_i_3_1;
  input [6:0]sum_result__152_carry_i_5_0;
  input [7:0]sum_result__152_carry_i_5_1;
  input [1:0]p12__86_carry__0_i_2;
  input [1:0]p12__86_carry__0_i_2_0;
  input [6:0]p12__86_carry_i_5_0;
  input [7:0]p12__86_carry_i_5_1;
  input [0:0]p12__86_carry__0_i_3;
  input [0:0]p12__86_carry__0_i_3_0;
  input [1:0]sum_result__152_carry__0_i_5;
  input [0:0]sum_result__152_carry__0_i_5_0;
  input [6:0]sum_result__209_carry_0;
  input [7:0]sum_result__209_carry_1;
  input [1:0]p11__86_carry_i_3_0;
  input [1:0]p11__86_carry_i_3_1;
  input [6:0]sum_result__209_carry_i_5_0;
  input [7:0]sum_result__209_carry_i_5_1;
  input [1:0]p11__86_carry__0_i_2;
  input [1:0]p11__86_carry__0_i_2_0;
  input [6:0]p11__86_carry_i_5_0;
  input [7:0]p11__86_carry_i_5_1;
  input [0:0]p11__86_carry__0_i_3;
  input [0:0]p11__86_carry__0_i_3_0;
  input [1:0]sum_result__209_carry__0_i_5;
  input [0:0]sum_result__209_carry__0_i_5_0;
  input [6:0]sum_result__269_carry_0;
  input [7:0]sum_result__269_carry_1;
  input [1:0]p10__86_carry_i_3_0;
  input [1:0]p10__86_carry_i_3_1;
  input [6:0]sum_result__269_carry_i_5_0;
  input [7:0]sum_result__269_carry_i_5_1;
  input [1:0]p10__86_carry__0_i_2;
  input [1:0]p10__86_carry__0_i_2_0;
  input [6:0]p10__86_carry_i_5_0;
  input [7:0]p10__86_carry_i_5_1;
  input [0:0]p10__86_carry__0_i_3;
  input [0:0]p10__86_carry__0_i_3_0;
  input [1:0]sum_result__269_carry__0_i_5;
  input [0:0]sum_result__269_carry__0_i_5_0;
  input [6:0]sum_result__332_carry_0;
  input [7:0]sum_result__332_carry_1;
  input [1:0]p02__86_carry_i_3_0;
  input [1:0]p02__86_carry_i_3_1;
  input [6:0]sum_result__332_carry_i_5_0;
  input [7:0]sum_result__332_carry_i_5_1;
  input [1:0]p02__86_carry__0_i_2;
  input [1:0]p02__86_carry__0_i_2_0;
  input [6:0]p02__86_carry_i_5_0;
  input [7:0]p02__86_carry_i_5_1;
  input [0:0]p02__86_carry__0_i_3;
  input [0:0]p02__86_carry__0_i_3_0;
  input [1:0]sum_result__332_carry__0_i_5;
  input [0:0]sum_result__332_carry__0_i_5_0;
  input [6:0]sum_result__398_carry_0;
  input [7:0]sum_result__398_carry_1;
  input [1:0]p01__86_carry_i_3_0;
  input [1:0]p01__86_carry_i_3_1;
  input [6:0]sum_result__398_carry_i_5_0;
  input [7:0]sum_result__398_carry_i_5_1;
  input [1:0]p01__86_carry__0_i_2;
  input [1:0]p01__86_carry__0_i_2_0;
  input [6:0]p01__86_carry_i_5_0;
  input [7:0]p01__86_carry_i_5_1;
  input [0:0]p01__86_carry__0_i_3;
  input [0:0]p01__86_carry__0_i_3_0;
  input [1:0]sum_result__398_carry__0_i_5;
  input [0:0]sum_result__398_carry__0_i_5_0;
  input [2:0]sum_result__98_carry__0_i_9_1;
  input [2:0]sum_result__152_carry__0_i_9_1;
  input [2:0]sum_result__209_carry__0_i_9_1;
  input [2:0]sum_result__269_carry__0_i_9_1;
  input [2:0]sum_result__332_carry__0_i_9_1;
  input [2:0]sum_result__398_carry__0_i_9_0;
  input [2:0]\conv_out_reg[15]_0 ;
  input [7:0]Q;
  input [7:0]s_axis_tdata;
  input clear;
  input m_axis_tready;
  input m_axis_tvalid;
  input [23:0]\conv_out_reg[30]_0 ;

  wire [21:0]C;
  wire [0:0]CO;
  wire [23:0]D;
  wire [6:0]DI;
  wire [0:0]E;
  wire [1:0]O;
  wire [7:0]Q;
  wire [7:0]S;
  wire clear;
  wire clk;
  wire [30:0]conv_out;
  wire [2:0]\conv_out_reg[15]_0 ;
  wire [23:0]\conv_out_reg[30]_0 ;
  wire conv_valid_d1;
  wire [2:0]\k00_r_reg[6] ;
  wire [0:0]\k00_r_reg[6]_0 ;
  wire [0:0]\k01_r_reg[4] ;
  wire [1:0]\k01_r_reg[4]_0 ;
  wire [2:0]\k01_r_reg[6] ;
  wire [0:0]\k01_r_reg[6]_0 ;
  wire [0:0]\k02_r_reg[4] ;
  wire [1:0]\k02_r_reg[4]_0 ;
  wire [2:0]\k02_r_reg[6] ;
  wire [0:0]\k02_r_reg[6]_0 ;
  wire [0:0]\k10_r_reg[4] ;
  wire [1:0]\k10_r_reg[4]_0 ;
  wire [2:0]\k10_r_reg[6] ;
  wire [0:0]\k10_r_reg[6]_0 ;
  wire [0:0]\k11_r_reg[4] ;
  wire [1:0]\k11_r_reg[4]_0 ;
  wire [2:0]\k11_r_reg[6] ;
  wire [0:0]\k11_r_reg[6]_0 ;
  wire [0:0]\k12_r_reg[4] ;
  wire [1:0]\k12_r_reg[4]_0 ;
  wire [2:0]\k12_r_reg[6] ;
  wire [0:0]\k12_r_reg[6]_0 ;
  wire [0:0]\k20_r_reg[4] ;
  wire [1:0]\k20_r_reg[4]_0 ;
  wire [2:0]\k20_r_reg[6] ;
  wire [0:0]\k20_r_reg[6]_0 ;
  wire [0:0]\k21_r_reg[4] ;
  wire [1:0]\k21_r_reg[4]_0 ;
  wire [2:0]\k21_r_reg[6] ;
  wire [0:0]\k21_r_reg[6]_0 ;
  wire lb_valid_out;
  wire m_axis_tready;
  wire m_axis_tready_0;
  wire m_axis_tvalid;
  wire out_valid_reg_0;
  wire [15:0]p00;
  wire p00__0_carry__0_n_14;
  wire p00__0_carry__0_n_15;
  wire p00__0_carry__0_n_6;
  wire p00__0_carry__0_n_7;
  wire p00__0_carry_n_0;
  wire p00__0_carry_n_1;
  wire p00__0_carry_n_10;
  wire p00__0_carry_n_11;
  wire p00__0_carry_n_12;
  wire p00__0_carry_n_2;
  wire p00__0_carry_n_3;
  wire p00__0_carry_n_4;
  wire p00__0_carry_n_5;
  wire p00__0_carry_n_6;
  wire p00__0_carry_n_7;
  wire p00__0_carry_n_8;
  wire p00__0_carry_n_9;
  wire p00__30_carry__0_n_7;
  wire p00__30_carry_n_0;
  wire p00__30_carry_n_1;
  wire p00__30_carry_n_10;
  wire p00__30_carry_n_11;
  wire p00__30_carry_n_12;
  wire p00__30_carry_n_13;
  wire p00__30_carry_n_14;
  wire p00__30_carry_n_15;
  wire p00__30_carry_n_2;
  wire p00__30_carry_n_3;
  wire p00__30_carry_n_4;
  wire p00__30_carry_n_5;
  wire p00__30_carry_n_6;
  wire p00__30_carry_n_7;
  wire p00__30_carry_n_8;
  wire p00__30_carry_n_9;
  wire p00__59_carry__0_n_14;
  wire p00__59_carry__0_n_7;
  wire p00__59_carry_n_0;
  wire p00__59_carry_n_1;
  wire p00__59_carry_n_11;
  wire p00__59_carry_n_12;
  wire p00__59_carry_n_13;
  wire p00__59_carry_n_14;
  wire p00__59_carry_n_15;
  wire p00__59_carry_n_2;
  wire p00__59_carry_n_3;
  wire p00__59_carry_n_4;
  wire p00__59_carry_n_5;
  wire p00__59_carry_n_6;
  wire p00__59_carry_n_7;
  wire p00__85_carry__0_i_1_n_0;
  wire p00__85_carry__0_i_2_n_0;
  wire [0:0]p00__85_carry__0_i_3;
  wire [0:0]p00__85_carry__0_i_3_0;
  wire [1:0]p00__85_carry__0_i_5;
  wire [1:0]p00__85_carry__0_i_5_0;
  wire p00__85_carry__0_n_5;
  wire p00__85_carry__0_n_6;
  wire p00__85_carry__0_n_7;
  wire p00__85_carry_i_10_n_0;
  wire p00__85_carry_i_11_n_0;
  wire p00__85_carry_i_12_n_0;
  wire p00__85_carry_i_13_n_0;
  wire p00__85_carry_i_14_n_0;
  wire p00__85_carry_i_15_n_0;
  wire [6:0]p00__85_carry_i_16_0;
  wire [7:0]p00__85_carry_i_16_1;
  wire p00__85_carry_i_16_n_0;
  wire p00__85_carry_i_1_n_0;
  wire p00__85_carry_i_2_n_0;
  wire [1:0]p00__85_carry_i_3_0;
  wire [1:0]p00__85_carry_i_3_1;
  wire p00__85_carry_i_3_n_0;
  wire p00__85_carry_i_4_n_0;
  wire [6:0]p00__85_carry_i_5_0;
  wire [7:0]p00__85_carry_i_5_1;
  wire p00__85_carry_i_5_n_0;
  wire p00__85_carry_i_6_n_0;
  wire p00__85_carry_i_7_n_0;
  wire p00__85_carry_i_8_n_0;
  wire p00__85_carry_i_9_n_0;
  wire p00__85_carry_n_0;
  wire p00__85_carry_n_1;
  wire p00__85_carry_n_2;
  wire p00__85_carry_n_3;
  wire p00__85_carry_n_4;
  wire p00__85_carry_n_5;
  wire p00__85_carry_n_6;
  wire p00__85_carry_n_7;
  wire [15:0]p01;
  wire p01__0_carry__0_n_14;
  wire p01__0_carry__0_n_15;
  wire p01__0_carry__0_n_6;
  wire p01__0_carry__0_n_7;
  wire p01__0_carry_n_0;
  wire p01__0_carry_n_1;
  wire p01__0_carry_n_10;
  wire p01__0_carry_n_11;
  wire p01__0_carry_n_12;
  wire p01__0_carry_n_2;
  wire p01__0_carry_n_3;
  wire p01__0_carry_n_4;
  wire p01__0_carry_n_5;
  wire p01__0_carry_n_6;
  wire p01__0_carry_n_7;
  wire p01__0_carry_n_8;
  wire p01__0_carry_n_9;
  wire p01__30_carry__0_n_7;
  wire p01__30_carry_n_0;
  wire p01__30_carry_n_1;
  wire p01__30_carry_n_10;
  wire p01__30_carry_n_11;
  wire p01__30_carry_n_12;
  wire p01__30_carry_n_13;
  wire p01__30_carry_n_14;
  wire p01__30_carry_n_15;
  wire p01__30_carry_n_2;
  wire p01__30_carry_n_3;
  wire p01__30_carry_n_4;
  wire p01__30_carry_n_5;
  wire p01__30_carry_n_6;
  wire p01__30_carry_n_7;
  wire p01__30_carry_n_8;
  wire p01__30_carry_n_9;
  wire p01__59_carry__0_n_14;
  wire p01__59_carry__0_n_7;
  wire p01__59_carry_n_0;
  wire p01__59_carry_n_1;
  wire p01__59_carry_n_11;
  wire p01__59_carry_n_12;
  wire p01__59_carry_n_13;
  wire p01__59_carry_n_14;
  wire p01__59_carry_n_15;
  wire p01__59_carry_n_2;
  wire p01__59_carry_n_3;
  wire p01__59_carry_n_4;
  wire p01__59_carry_n_5;
  wire p01__59_carry_n_6;
  wire p01__59_carry_n_7;
  wire [1:0]p01__86_carry__0_i_2;
  wire [1:0]p01__86_carry__0_i_2_0;
  wire [0:0]p01__86_carry__0_i_3;
  wire [0:0]p01__86_carry__0_i_3_0;
  wire p01__86_carry__0_i_4_n_0;
  wire [2:0]p01__86_carry__0_i_5_0;
  wire p01__86_carry__0_i_5_n_0;
  wire p01__86_carry__0_n_5;
  wire p01__86_carry__0_n_6;
  wire p01__86_carry__0_n_7;
  wire p01__86_carry_i_10_n_0;
  wire p01__86_carry_i_11_n_0;
  wire p01__86_carry_i_12_n_0;
  wire p01__86_carry_i_13_n_0;
  wire p01__86_carry_i_14_n_0;
  wire p01__86_carry_i_15_n_0;
  wire p01__86_carry_i_16_n_0;
  wire p01__86_carry_i_1_n_0;
  wire p01__86_carry_i_2_n_0;
  wire [1:0]p01__86_carry_i_3_0;
  wire [1:0]p01__86_carry_i_3_1;
  wire p01__86_carry_i_3_n_0;
  wire p01__86_carry_i_4_n_0;
  wire [6:0]p01__86_carry_i_5_0;
  wire [7:0]p01__86_carry_i_5_1;
  wire p01__86_carry_i_5_n_0;
  wire p01__86_carry_i_6_n_0;
  wire p01__86_carry_i_7_n_0;
  wire p01__86_carry_i_8_n_0;
  wire p01__86_carry_i_9_n_0;
  wire p01__86_carry_n_0;
  wire p01__86_carry_n_1;
  wire p01__86_carry_n_2;
  wire p01__86_carry_n_3;
  wire p01__86_carry_n_4;
  wire p01__86_carry_n_5;
  wire p01__86_carry_n_6;
  wire p01__86_carry_n_7;
  wire [15:0]p02;
  wire p02__0_carry__0_n_14;
  wire p02__0_carry__0_n_15;
  wire p02__0_carry__0_n_6;
  wire p02__0_carry__0_n_7;
  wire p02__0_carry_n_0;
  wire p02__0_carry_n_1;
  wire p02__0_carry_n_10;
  wire p02__0_carry_n_11;
  wire p02__0_carry_n_12;
  wire p02__0_carry_n_2;
  wire p02__0_carry_n_3;
  wire p02__0_carry_n_4;
  wire p02__0_carry_n_5;
  wire p02__0_carry_n_6;
  wire p02__0_carry_n_7;
  wire p02__0_carry_n_8;
  wire p02__0_carry_n_9;
  wire p02__30_carry__0_n_7;
  wire p02__30_carry_n_0;
  wire p02__30_carry_n_1;
  wire p02__30_carry_n_10;
  wire p02__30_carry_n_11;
  wire p02__30_carry_n_12;
  wire p02__30_carry_n_13;
  wire p02__30_carry_n_14;
  wire p02__30_carry_n_15;
  wire p02__30_carry_n_2;
  wire p02__30_carry_n_3;
  wire p02__30_carry_n_4;
  wire p02__30_carry_n_5;
  wire p02__30_carry_n_6;
  wire p02__30_carry_n_7;
  wire p02__30_carry_n_8;
  wire p02__30_carry_n_9;
  wire p02__59_carry__0_n_14;
  wire p02__59_carry__0_n_7;
  wire p02__59_carry_n_0;
  wire p02__59_carry_n_1;
  wire p02__59_carry_n_11;
  wire p02__59_carry_n_12;
  wire p02__59_carry_n_13;
  wire p02__59_carry_n_14;
  wire p02__59_carry_n_15;
  wire p02__59_carry_n_2;
  wire p02__59_carry_n_3;
  wire p02__59_carry_n_4;
  wire p02__59_carry_n_5;
  wire p02__59_carry_n_6;
  wire p02__59_carry_n_7;
  wire [1:0]p02__86_carry__0_i_2;
  wire [1:0]p02__86_carry__0_i_2_0;
  wire [0:0]p02__86_carry__0_i_3;
  wire [0:0]p02__86_carry__0_i_3_0;
  wire p02__86_carry__0_i_4_n_0;
  wire [2:0]p02__86_carry__0_i_5_0;
  wire p02__86_carry__0_i_5_n_0;
  wire p02__86_carry__0_n_5;
  wire p02__86_carry__0_n_6;
  wire p02__86_carry__0_n_7;
  wire p02__86_carry_i_10_n_0;
  wire p02__86_carry_i_11_n_0;
  wire p02__86_carry_i_12_n_0;
  wire p02__86_carry_i_13_n_0;
  wire p02__86_carry_i_14_n_0;
  wire p02__86_carry_i_15_n_0;
  wire p02__86_carry_i_16_n_0;
  wire p02__86_carry_i_1_n_0;
  wire p02__86_carry_i_2_n_0;
  wire [1:0]p02__86_carry_i_3_0;
  wire [1:0]p02__86_carry_i_3_1;
  wire p02__86_carry_i_3_n_0;
  wire p02__86_carry_i_4_n_0;
  wire [6:0]p02__86_carry_i_5_0;
  wire [7:0]p02__86_carry_i_5_1;
  wire p02__86_carry_i_5_n_0;
  wire p02__86_carry_i_6_n_0;
  wire p02__86_carry_i_7_n_0;
  wire p02__86_carry_i_8_n_0;
  wire p02__86_carry_i_9_n_0;
  wire p02__86_carry_n_0;
  wire p02__86_carry_n_1;
  wire p02__86_carry_n_2;
  wire p02__86_carry_n_3;
  wire p02__86_carry_n_4;
  wire p02__86_carry_n_5;
  wire p02__86_carry_n_6;
  wire p02__86_carry_n_7;
  wire [15:0]p10;
  wire p10__0_carry__0_n_14;
  wire p10__0_carry__0_n_15;
  wire p10__0_carry__0_n_6;
  wire p10__0_carry__0_n_7;
  wire p10__0_carry_n_0;
  wire p10__0_carry_n_1;
  wire p10__0_carry_n_10;
  wire p10__0_carry_n_11;
  wire p10__0_carry_n_12;
  wire p10__0_carry_n_2;
  wire p10__0_carry_n_3;
  wire p10__0_carry_n_4;
  wire p10__0_carry_n_5;
  wire p10__0_carry_n_6;
  wire p10__0_carry_n_7;
  wire p10__0_carry_n_8;
  wire p10__0_carry_n_9;
  wire p10__30_carry__0_n_7;
  wire p10__30_carry_n_0;
  wire p10__30_carry_n_1;
  wire p10__30_carry_n_10;
  wire p10__30_carry_n_11;
  wire p10__30_carry_n_12;
  wire p10__30_carry_n_13;
  wire p10__30_carry_n_14;
  wire p10__30_carry_n_15;
  wire p10__30_carry_n_2;
  wire p10__30_carry_n_3;
  wire p10__30_carry_n_4;
  wire p10__30_carry_n_5;
  wire p10__30_carry_n_6;
  wire p10__30_carry_n_7;
  wire p10__30_carry_n_8;
  wire p10__30_carry_n_9;
  wire p10__59_carry__0_n_14;
  wire p10__59_carry__0_n_7;
  wire p10__59_carry_n_0;
  wire p10__59_carry_n_1;
  wire p10__59_carry_n_11;
  wire p10__59_carry_n_12;
  wire p10__59_carry_n_13;
  wire p10__59_carry_n_14;
  wire p10__59_carry_n_15;
  wire p10__59_carry_n_2;
  wire p10__59_carry_n_3;
  wire p10__59_carry_n_4;
  wire p10__59_carry_n_5;
  wire p10__59_carry_n_6;
  wire p10__59_carry_n_7;
  wire [1:0]p10__86_carry__0_i_2;
  wire [1:0]p10__86_carry__0_i_2_0;
  wire [0:0]p10__86_carry__0_i_3;
  wire [0:0]p10__86_carry__0_i_3_0;
  wire p10__86_carry__0_i_4_n_0;
  wire [2:0]p10__86_carry__0_i_5_0;
  wire p10__86_carry__0_i_5_n_0;
  wire p10__86_carry__0_n_5;
  wire p10__86_carry__0_n_6;
  wire p10__86_carry__0_n_7;
  wire p10__86_carry_i_10_n_0;
  wire p10__86_carry_i_11_n_0;
  wire p10__86_carry_i_12_n_0;
  wire p10__86_carry_i_13_n_0;
  wire p10__86_carry_i_14_n_0;
  wire p10__86_carry_i_15_n_0;
  wire p10__86_carry_i_16_n_0;
  wire p10__86_carry_i_1_n_0;
  wire p10__86_carry_i_2_n_0;
  wire [1:0]p10__86_carry_i_3_0;
  wire [1:0]p10__86_carry_i_3_1;
  wire p10__86_carry_i_3_n_0;
  wire p10__86_carry_i_4_n_0;
  wire [6:0]p10__86_carry_i_5_0;
  wire [7:0]p10__86_carry_i_5_1;
  wire p10__86_carry_i_5_n_0;
  wire p10__86_carry_i_6_n_0;
  wire p10__86_carry_i_7_n_0;
  wire p10__86_carry_i_8_n_0;
  wire p10__86_carry_i_9_n_0;
  wire p10__86_carry_n_0;
  wire p10__86_carry_n_1;
  wire p10__86_carry_n_2;
  wire p10__86_carry_n_3;
  wire p10__86_carry_n_4;
  wire p10__86_carry_n_5;
  wire p10__86_carry_n_6;
  wire p10__86_carry_n_7;
  wire [15:0]p11;
  wire p11__0_carry__0_n_14;
  wire p11__0_carry__0_n_15;
  wire p11__0_carry__0_n_6;
  wire p11__0_carry__0_n_7;
  wire p11__0_carry_n_0;
  wire p11__0_carry_n_1;
  wire p11__0_carry_n_10;
  wire p11__0_carry_n_11;
  wire p11__0_carry_n_12;
  wire p11__0_carry_n_2;
  wire p11__0_carry_n_3;
  wire p11__0_carry_n_4;
  wire p11__0_carry_n_5;
  wire p11__0_carry_n_6;
  wire p11__0_carry_n_7;
  wire p11__0_carry_n_8;
  wire p11__0_carry_n_9;
  wire p11__30_carry__0_n_7;
  wire p11__30_carry_n_0;
  wire p11__30_carry_n_1;
  wire p11__30_carry_n_10;
  wire p11__30_carry_n_11;
  wire p11__30_carry_n_12;
  wire p11__30_carry_n_13;
  wire p11__30_carry_n_14;
  wire p11__30_carry_n_15;
  wire p11__30_carry_n_2;
  wire p11__30_carry_n_3;
  wire p11__30_carry_n_4;
  wire p11__30_carry_n_5;
  wire p11__30_carry_n_6;
  wire p11__30_carry_n_7;
  wire p11__30_carry_n_8;
  wire p11__30_carry_n_9;
  wire p11__59_carry__0_n_14;
  wire p11__59_carry__0_n_7;
  wire p11__59_carry_n_0;
  wire p11__59_carry_n_1;
  wire p11__59_carry_n_11;
  wire p11__59_carry_n_12;
  wire p11__59_carry_n_13;
  wire p11__59_carry_n_14;
  wire p11__59_carry_n_15;
  wire p11__59_carry_n_2;
  wire p11__59_carry_n_3;
  wire p11__59_carry_n_4;
  wire p11__59_carry_n_5;
  wire p11__59_carry_n_6;
  wire p11__59_carry_n_7;
  wire [1:0]p11__86_carry__0_i_2;
  wire [1:0]p11__86_carry__0_i_2_0;
  wire [0:0]p11__86_carry__0_i_3;
  wire [0:0]p11__86_carry__0_i_3_0;
  wire p11__86_carry__0_i_4_n_0;
  wire [2:0]p11__86_carry__0_i_5_0;
  wire p11__86_carry__0_i_5_n_0;
  wire p11__86_carry__0_n_5;
  wire p11__86_carry__0_n_6;
  wire p11__86_carry__0_n_7;
  wire p11__86_carry_i_10_n_0;
  wire p11__86_carry_i_11_n_0;
  wire p11__86_carry_i_12_n_0;
  wire p11__86_carry_i_13_n_0;
  wire p11__86_carry_i_14_n_0;
  wire p11__86_carry_i_15_n_0;
  wire p11__86_carry_i_16_n_0;
  wire p11__86_carry_i_1_n_0;
  wire p11__86_carry_i_2_n_0;
  wire [1:0]p11__86_carry_i_3_0;
  wire [1:0]p11__86_carry_i_3_1;
  wire p11__86_carry_i_3_n_0;
  wire p11__86_carry_i_4_n_0;
  wire [6:0]p11__86_carry_i_5_0;
  wire [7:0]p11__86_carry_i_5_1;
  wire p11__86_carry_i_5_n_0;
  wire p11__86_carry_i_6_n_0;
  wire p11__86_carry_i_7_n_0;
  wire p11__86_carry_i_8_n_0;
  wire p11__86_carry_i_9_n_0;
  wire p11__86_carry_n_0;
  wire p11__86_carry_n_1;
  wire p11__86_carry_n_2;
  wire p11__86_carry_n_3;
  wire p11__86_carry_n_4;
  wire p11__86_carry_n_5;
  wire p11__86_carry_n_6;
  wire p11__86_carry_n_7;
  wire [15:0]p12;
  wire p12__0_carry__0_n_14;
  wire p12__0_carry__0_n_15;
  wire p12__0_carry__0_n_6;
  wire p12__0_carry__0_n_7;
  wire p12__0_carry_n_0;
  wire p12__0_carry_n_1;
  wire p12__0_carry_n_10;
  wire p12__0_carry_n_11;
  wire p12__0_carry_n_12;
  wire p12__0_carry_n_2;
  wire p12__0_carry_n_3;
  wire p12__0_carry_n_4;
  wire p12__0_carry_n_5;
  wire p12__0_carry_n_6;
  wire p12__0_carry_n_7;
  wire p12__0_carry_n_8;
  wire p12__0_carry_n_9;
  wire p12__30_carry__0_n_7;
  wire p12__30_carry_n_0;
  wire p12__30_carry_n_1;
  wire p12__30_carry_n_10;
  wire p12__30_carry_n_11;
  wire p12__30_carry_n_12;
  wire p12__30_carry_n_13;
  wire p12__30_carry_n_14;
  wire p12__30_carry_n_15;
  wire p12__30_carry_n_2;
  wire p12__30_carry_n_3;
  wire p12__30_carry_n_4;
  wire p12__30_carry_n_5;
  wire p12__30_carry_n_6;
  wire p12__30_carry_n_7;
  wire p12__30_carry_n_8;
  wire p12__30_carry_n_9;
  wire p12__59_carry__0_n_14;
  wire p12__59_carry__0_n_7;
  wire p12__59_carry_n_0;
  wire p12__59_carry_n_1;
  wire p12__59_carry_n_11;
  wire p12__59_carry_n_12;
  wire p12__59_carry_n_13;
  wire p12__59_carry_n_14;
  wire p12__59_carry_n_15;
  wire p12__59_carry_n_2;
  wire p12__59_carry_n_3;
  wire p12__59_carry_n_4;
  wire p12__59_carry_n_5;
  wire p12__59_carry_n_6;
  wire p12__59_carry_n_7;
  wire [1:0]p12__86_carry__0_i_2;
  wire [1:0]p12__86_carry__0_i_2_0;
  wire [0:0]p12__86_carry__0_i_3;
  wire [0:0]p12__86_carry__0_i_3_0;
  wire p12__86_carry__0_i_4_n_0;
  wire [2:0]p12__86_carry__0_i_5_0;
  wire p12__86_carry__0_i_5_n_0;
  wire p12__86_carry__0_n_5;
  wire p12__86_carry__0_n_6;
  wire p12__86_carry__0_n_7;
  wire p12__86_carry_i_10_n_0;
  wire p12__86_carry_i_11_n_0;
  wire p12__86_carry_i_12_n_0;
  wire p12__86_carry_i_13_n_0;
  wire p12__86_carry_i_14_n_0;
  wire p12__86_carry_i_15_n_0;
  wire p12__86_carry_i_16_n_0;
  wire p12__86_carry_i_1_n_0;
  wire p12__86_carry_i_2_n_0;
  wire [1:0]p12__86_carry_i_3_0;
  wire [1:0]p12__86_carry_i_3_1;
  wire p12__86_carry_i_3_n_0;
  wire p12__86_carry_i_4_n_0;
  wire [6:0]p12__86_carry_i_5_0;
  wire [7:0]p12__86_carry_i_5_1;
  wire p12__86_carry_i_5_n_0;
  wire p12__86_carry_i_6_n_0;
  wire p12__86_carry_i_7_n_0;
  wire p12__86_carry_i_8_n_0;
  wire p12__86_carry_i_9_n_0;
  wire p12__86_carry_n_0;
  wire p12__86_carry_n_1;
  wire p12__86_carry_n_2;
  wire p12__86_carry_n_3;
  wire p12__86_carry_n_4;
  wire p12__86_carry_n_5;
  wire p12__86_carry_n_6;
  wire p12__86_carry_n_7;
  wire [15:0]p20;
  wire p20__0_carry__0_n_14;
  wire p20__0_carry__0_n_15;
  wire p20__0_carry__0_n_6;
  wire p20__0_carry__0_n_7;
  wire p20__0_carry_n_0;
  wire p20__0_carry_n_1;
  wire p20__0_carry_n_10;
  wire p20__0_carry_n_11;
  wire p20__0_carry_n_12;
  wire p20__0_carry_n_2;
  wire p20__0_carry_n_3;
  wire p20__0_carry_n_4;
  wire p20__0_carry_n_5;
  wire p20__0_carry_n_6;
  wire p20__0_carry_n_7;
  wire p20__0_carry_n_8;
  wire p20__0_carry_n_9;
  wire p20__30_carry__0_n_7;
  wire p20__30_carry_n_0;
  wire p20__30_carry_n_1;
  wire p20__30_carry_n_10;
  wire p20__30_carry_n_11;
  wire p20__30_carry_n_12;
  wire p20__30_carry_n_13;
  wire p20__30_carry_n_14;
  wire p20__30_carry_n_15;
  wire p20__30_carry_n_2;
  wire p20__30_carry_n_3;
  wire p20__30_carry_n_4;
  wire p20__30_carry_n_5;
  wire p20__30_carry_n_6;
  wire p20__30_carry_n_7;
  wire p20__30_carry_n_8;
  wire p20__30_carry_n_9;
  wire p20__59_carry__0_n_14;
  wire p20__59_carry__0_n_7;
  wire p20__59_carry_n_0;
  wire p20__59_carry_n_1;
  wire p20__59_carry_n_11;
  wire p20__59_carry_n_12;
  wire p20__59_carry_n_13;
  wire p20__59_carry_n_14;
  wire p20__59_carry_n_15;
  wire p20__59_carry_n_2;
  wire p20__59_carry_n_3;
  wire p20__59_carry_n_4;
  wire p20__59_carry_n_5;
  wire p20__59_carry_n_6;
  wire p20__59_carry_n_7;
  wire p20__86_carry__0_i_1_n_0;
  wire p20__86_carry__0_i_2_n_0;
  wire [0:0]p20__86_carry__0_i_3;
  wire [0:0]p20__86_carry__0_i_3_0;
  wire [2:0]p20__86_carry__0_i_5;
  wire [1:0]p20__86_carry__0_i_5_0;
  wire [1:0]p20__86_carry__0_i_5_1;
  wire p20__86_carry__0_n_5;
  wire p20__86_carry__0_n_6;
  wire p20__86_carry__0_n_7;
  wire p20__86_carry_i_10_n_0;
  wire p20__86_carry_i_11_n_0;
  wire p20__86_carry_i_12_n_0;
  wire p20__86_carry_i_13_n_0;
  wire p20__86_carry_i_14_n_0;
  wire p20__86_carry_i_15_n_0;
  wire p20__86_carry_i_16_n_0;
  wire p20__86_carry_i_1_n_0;
  wire p20__86_carry_i_2_n_0;
  wire [1:0]p20__86_carry_i_3_0;
  wire [1:0]p20__86_carry_i_3_1;
  wire p20__86_carry_i_3_n_0;
  wire p20__86_carry_i_4_n_0;
  wire [6:0]p20__86_carry_i_5_0;
  wire [7:0]p20__86_carry_i_5_1;
  wire p20__86_carry_i_5_n_0;
  wire p20__86_carry_i_6_n_0;
  wire p20__86_carry_i_7_n_0;
  wire p20__86_carry_i_8_n_0;
  wire p20__86_carry_i_9_n_0;
  wire p20__86_carry_n_0;
  wire p20__86_carry_n_1;
  wire p20__86_carry_n_2;
  wire p20__86_carry_n_3;
  wire p20__86_carry_n_4;
  wire p20__86_carry_n_5;
  wire p20__86_carry_n_6;
  wire p20__86_carry_n_7;
  wire [15:0]p21;
  wire p21__0_carry__0_n_14;
  wire p21__0_carry__0_n_15;
  wire p21__0_carry__0_n_6;
  wire p21__0_carry__0_n_7;
  wire p21__0_carry_n_0;
  wire p21__0_carry_n_1;
  wire p21__0_carry_n_10;
  wire p21__0_carry_n_11;
  wire p21__0_carry_n_12;
  wire p21__0_carry_n_2;
  wire p21__0_carry_n_3;
  wire p21__0_carry_n_4;
  wire p21__0_carry_n_5;
  wire p21__0_carry_n_6;
  wire p21__0_carry_n_7;
  wire p21__0_carry_n_8;
  wire p21__0_carry_n_9;
  wire p21__30_carry__0_n_7;
  wire p21__30_carry_n_0;
  wire p21__30_carry_n_1;
  wire p21__30_carry_n_10;
  wire p21__30_carry_n_11;
  wire p21__30_carry_n_12;
  wire p21__30_carry_n_13;
  wire p21__30_carry_n_14;
  wire p21__30_carry_n_15;
  wire p21__30_carry_n_2;
  wire p21__30_carry_n_3;
  wire p21__30_carry_n_4;
  wire p21__30_carry_n_5;
  wire p21__30_carry_n_6;
  wire p21__30_carry_n_7;
  wire p21__30_carry_n_8;
  wire p21__30_carry_n_9;
  wire p21__59_carry__0_n_14;
  wire p21__59_carry__0_n_7;
  wire p21__59_carry_n_0;
  wire p21__59_carry_n_1;
  wire p21__59_carry_n_11;
  wire p21__59_carry_n_12;
  wire p21__59_carry_n_13;
  wire p21__59_carry_n_14;
  wire p21__59_carry_n_15;
  wire p21__59_carry_n_2;
  wire p21__59_carry_n_3;
  wire p21__59_carry_n_4;
  wire p21__59_carry_n_5;
  wire p21__59_carry_n_6;
  wire p21__59_carry_n_7;
  wire p21__86_carry__0_i_1_n_0;
  wire p21__86_carry__0_i_2_n_0;
  wire [0:0]p21__86_carry__0_i_3;
  wire [0:0]p21__86_carry__0_i_3_0;
  wire [2:0]p21__86_carry__0_i_5;
  wire [1:0]p21__86_carry__0_i_5_0;
  wire [1:0]p21__86_carry__0_i_5_1;
  wire p21__86_carry__0_n_5;
  wire p21__86_carry__0_n_6;
  wire p21__86_carry__0_n_7;
  wire p21__86_carry_i_10_n_0;
  wire p21__86_carry_i_11_n_0;
  wire p21__86_carry_i_12_n_0;
  wire p21__86_carry_i_13_n_0;
  wire p21__86_carry_i_14_n_0;
  wire p21__86_carry_i_15_n_0;
  wire p21__86_carry_i_16_n_0;
  wire p21__86_carry_i_1_n_0;
  wire p21__86_carry_i_2_n_0;
  wire [1:0]p21__86_carry_i_3_0;
  wire [1:0]p21__86_carry_i_3_1;
  wire p21__86_carry_i_3_n_0;
  wire p21__86_carry_i_4_n_0;
  wire [6:0]p21__86_carry_i_5_0;
  wire [7:0]p21__86_carry_i_5_1;
  wire p21__86_carry_i_5_n_0;
  wire p21__86_carry_i_6_n_0;
  wire p21__86_carry_i_7_n_0;
  wire p21__86_carry_i_8_n_0;
  wire p21__86_carry_i_9_n_0;
  wire p21__86_carry_n_0;
  wire p21__86_carry_n_1;
  wire p21__86_carry_n_2;
  wire p21__86_carry_n_3;
  wire p21__86_carry_n_4;
  wire p21__86_carry_n_5;
  wire p21__86_carry_n_6;
  wire p21__86_carry_n_7;
  wire [15:0]p22;
  wire p22__0_carry__0_i_1_n_0;
  wire p22__0_carry__0_i_2_n_0;
  wire p22__0_carry__0_i_3_n_0;
  wire p22__0_carry__0_i_4_n_0;
  wire p22__0_carry__0_n_14;
  wire p22__0_carry__0_n_15;
  wire p22__0_carry__0_n_6;
  wire p22__0_carry__0_n_7;
  wire p22__0_carry_i_10_n_0;
  wire p22__0_carry_i_11_n_0;
  wire p22__0_carry_i_12_n_0;
  wire p22__0_carry_i_13_n_0;
  wire p22__0_carry_i_14_n_0;
  wire p22__0_carry_i_15_n_0;
  wire p22__0_carry_i_16_n_0;
  wire p22__0_carry_i_17_n_0;
  wire p22__0_carry_i_18_n_0;
  wire p22__0_carry_i_19_n_0;
  wire p22__0_carry_i_1_n_0;
  wire p22__0_carry_i_20_n_0;
  wire p22__0_carry_i_2_n_0;
  wire p22__0_carry_i_3_n_0;
  wire p22__0_carry_i_4_n_0;
  wire p22__0_carry_i_5_n_0;
  wire p22__0_carry_i_6_n_0;
  wire p22__0_carry_i_7_n_0;
  wire p22__0_carry_i_8_n_0;
  wire p22__0_carry_i_9_n_0;
  wire p22__0_carry_n_0;
  wire p22__0_carry_n_1;
  wire p22__0_carry_n_10;
  wire p22__0_carry_n_11;
  wire p22__0_carry_n_12;
  wire p22__0_carry_n_2;
  wire p22__0_carry_n_3;
  wire p22__0_carry_n_4;
  wire p22__0_carry_n_5;
  wire p22__0_carry_n_6;
  wire p22__0_carry_n_7;
  wire p22__0_carry_n_8;
  wire p22__0_carry_n_9;
  wire p22__30_carry__0_i_1_n_0;
  wire p22__30_carry__0_i_2_n_0;
  wire p22__30_carry__0_i_3_n_0;
  wire p22__30_carry__0_i_4_n_0;
  wire p22__30_carry__0_n_14;
  wire p22__30_carry__0_n_15;
  wire p22__30_carry__0_n_6;
  wire p22__30_carry__0_n_7;
  wire p22__30_carry_i_10_n_0;
  wire p22__30_carry_i_11_n_0;
  wire p22__30_carry_i_12_n_0;
  wire p22__30_carry_i_13_n_0;
  wire p22__30_carry_i_14_n_0;
  wire p22__30_carry_i_15_n_0;
  wire p22__30_carry_i_16_n_0;
  wire p22__30_carry_i_17_n_0;
  wire p22__30_carry_i_18_n_0;
  wire p22__30_carry_i_19_n_0;
  wire p22__30_carry_i_1_n_0;
  wire p22__30_carry_i_20_n_0;
  wire p22__30_carry_i_2_n_0;
  wire p22__30_carry_i_3_n_0;
  wire p22__30_carry_i_4_n_0;
  wire p22__30_carry_i_5_n_0;
  wire p22__30_carry_i_6_n_0;
  wire p22__30_carry_i_7_n_0;
  wire p22__30_carry_i_8_n_0;
  wire p22__30_carry_i_9_n_0;
  wire p22__30_carry_n_0;
  wire p22__30_carry_n_1;
  wire p22__30_carry_n_10;
  wire p22__30_carry_n_11;
  wire p22__30_carry_n_12;
  wire p22__30_carry_n_13;
  wire p22__30_carry_n_14;
  wire p22__30_carry_n_15;
  wire p22__30_carry_n_2;
  wire p22__30_carry_n_3;
  wire p22__30_carry_n_4;
  wire p22__30_carry_n_5;
  wire p22__30_carry_n_6;
  wire p22__30_carry_n_7;
  wire p22__30_carry_n_8;
  wire p22__30_carry_n_9;
  wire p22__59_carry__0_i_1_n_0;
  wire p22__59_carry__0_i_2_n_0;
  wire p22__59_carry__0_n_14;
  wire p22__59_carry__0_n_15;
  wire p22__59_carry__0_n_7;
  wire p22__59_carry_i_10_n_0;
  wire p22__59_carry_i_11_n_0;
  wire p22__59_carry_i_12_n_0;
  wire p22__59_carry_i_13_n_0;
  wire p22__59_carry_i_14_n_0;
  wire p22__59_carry_i_15_n_0;
  wire p22__59_carry_i_1_n_0;
  wire p22__59_carry_i_2_n_0;
  wire p22__59_carry_i_3_n_0;
  wire p22__59_carry_i_4_n_0;
  wire p22__59_carry_i_5_n_0;
  wire p22__59_carry_i_6_n_0;
  wire p22__59_carry_i_7_n_0;
  wire p22__59_carry_i_8_n_0;
  wire p22__59_carry_i_9_n_0;
  wire p22__59_carry_n_0;
  wire p22__59_carry_n_1;
  wire p22__59_carry_n_10;
  wire p22__59_carry_n_11;
  wire p22__59_carry_n_12;
  wire p22__59_carry_n_13;
  wire p22__59_carry_n_14;
  wire p22__59_carry_n_15;
  wire p22__59_carry_n_2;
  wire p22__59_carry_n_3;
  wire p22__59_carry_n_4;
  wire p22__59_carry_n_5;
  wire p22__59_carry_n_6;
  wire p22__59_carry_n_7;
  wire p22__59_carry_n_8;
  wire p22__59_carry_n_9;
  wire p22__86_carry__0_i_1_n_0;
  wire p22__86_carry__0_i_2_n_0;
  wire p22__86_carry__0_i_3_n_0;
  wire p22__86_carry__0_i_4_n_0;
  wire p22__86_carry__0_i_5_n_0;
  wire p22__86_carry__0_n_5;
  wire p22__86_carry__0_n_6;
  wire p22__86_carry__0_n_7;
  wire p22__86_carry_i_10_n_0;
  wire p22__86_carry_i_11_n_0;
  wire p22__86_carry_i_12_n_0;
  wire p22__86_carry_i_13_n_0;
  wire p22__86_carry_i_14_n_0;
  wire p22__86_carry_i_15_n_0;
  wire p22__86_carry_i_16_n_0;
  wire p22__86_carry_i_1_n_0;
  wire p22__86_carry_i_2_n_0;
  wire p22__86_carry_i_3_n_0;
  wire p22__86_carry_i_4_n_0;
  wire p22__86_carry_i_5_n_0;
  wire p22__86_carry_i_6_n_0;
  wire p22__86_carry_i_7_n_0;
  wire p22__86_carry_i_8_n_0;
  wire p22__86_carry_i_9_n_0;
  wire p22__86_carry_n_0;
  wire p22__86_carry_n_1;
  wire p22__86_carry_n_2;
  wire p22__86_carry_n_3;
  wire p22__86_carry_n_4;
  wire p22__86_carry_n_5;
  wire p22__86_carry_n_6;
  wire p22__86_carry_n_7;
  wire pe_valid_out;
  wire [7:0]s_axis_tdata;
  wire [22:0]sum_result;
  wire [6:0]sum_result__152_carry_0;
  wire [7:0]sum_result__152_carry_1;
  wire sum_result__152_carry__0_i_1_n_0;
  wire sum_result__152_carry__0_i_2_n_0;
  wire [1:0]sum_result__152_carry__0_i_5;
  wire [0:0]sum_result__152_carry__0_i_5_0;
  wire sum_result__152_carry__0_i_6_n_0;
  wire sum_result__152_carry__0_i_7_n_0;
  wire sum_result__152_carry__0_i_8_n_0;
  wire [2:0]sum_result__152_carry__0_i_9_0;
  wire [2:0]sum_result__152_carry__0_i_9_1;
  wire sum_result__152_carry__0_i_9_n_0;
  wire sum_result__152_carry__0_n_0;
  wire sum_result__152_carry__0_n_1;
  wire sum_result__152_carry__0_n_12;
  wire sum_result__152_carry__0_n_13;
  wire sum_result__152_carry__0_n_14;
  wire sum_result__152_carry__0_n_15;
  wire sum_result__152_carry__0_n_2;
  wire sum_result__152_carry__0_n_3;
  wire sum_result__152_carry__0_n_4;
  wire sum_result__152_carry__0_n_5;
  wire sum_result__152_carry__0_n_6;
  wire sum_result__152_carry__0_n_7;
  wire sum_result__152_carry__0_n_8;
  wire sum_result__152_carry__1_i_1_n_0;
  wire sum_result__152_carry__1_i_2_n_0;
  wire sum_result__152_carry__1_i_3_n_0;
  wire sum_result__152_carry__1_n_13;
  wire sum_result__152_carry__1_n_14;
  wire sum_result__152_carry__1_n_15;
  wire sum_result__152_carry__1_n_5;
  wire sum_result__152_carry__1_n_6;
  wire sum_result__152_carry__1_n_7;
  wire sum_result__152_carry_i_1_n_0;
  wire sum_result__152_carry_i_2_n_0;
  wire sum_result__152_carry_i_3_n_0;
  wire sum_result__152_carry_i_4_n_0;
  wire [6:0]sum_result__152_carry_i_5_0;
  wire [7:0]sum_result__152_carry_i_5_1;
  wire sum_result__152_carry_i_5_n_0;
  wire sum_result__152_carry_i_6_n_0;
  wire sum_result__152_carry_i_7_n_0;
  wire sum_result__152_carry_i_8_n_0;
  wire sum_result__152_carry_n_0;
  wire sum_result__152_carry_n_1;
  wire sum_result__152_carry_n_10;
  wire sum_result__152_carry_n_11;
  wire sum_result__152_carry_n_12;
  wire sum_result__152_carry_n_13;
  wire sum_result__152_carry_n_14;
  wire sum_result__152_carry_n_15;
  wire sum_result__152_carry_n_2;
  wire sum_result__152_carry_n_3;
  wire sum_result__152_carry_n_4;
  wire sum_result__152_carry_n_5;
  wire sum_result__152_carry_n_6;
  wire sum_result__152_carry_n_7;
  wire sum_result__152_carry_n_8;
  wire sum_result__152_carry_n_9;
  wire [6:0]sum_result__209_carry_0;
  wire [7:0]sum_result__209_carry_1;
  wire sum_result__209_carry__0_i_1_n_0;
  wire sum_result__209_carry__0_i_2_n_0;
  wire [1:0]sum_result__209_carry__0_i_5;
  wire [0:0]sum_result__209_carry__0_i_5_0;
  wire sum_result__209_carry__0_i_6_n_0;
  wire sum_result__209_carry__0_i_7_n_0;
  wire sum_result__209_carry__0_i_8_n_0;
  wire [2:0]sum_result__209_carry__0_i_9_0;
  wire [2:0]sum_result__209_carry__0_i_9_1;
  wire sum_result__209_carry__0_i_9_n_0;
  wire sum_result__209_carry__0_n_0;
  wire sum_result__209_carry__0_n_1;
  wire sum_result__209_carry__0_n_12;
  wire sum_result__209_carry__0_n_13;
  wire sum_result__209_carry__0_n_14;
  wire sum_result__209_carry__0_n_15;
  wire sum_result__209_carry__0_n_2;
  wire sum_result__209_carry__0_n_3;
  wire sum_result__209_carry__0_n_4;
  wire sum_result__209_carry__0_n_5;
  wire sum_result__209_carry__0_n_6;
  wire sum_result__209_carry__0_n_7;
  wire sum_result__209_carry__0_n_8;
  wire sum_result__209_carry__1_i_1_n_0;
  wire sum_result__209_carry__1_i_2_n_0;
  wire sum_result__209_carry__1_i_3_n_0;
  wire sum_result__209_carry__1_i_4_n_0;
  wire sum_result__209_carry__1_n_12;
  wire sum_result__209_carry__1_n_13;
  wire sum_result__209_carry__1_n_14;
  wire sum_result__209_carry__1_n_15;
  wire sum_result__209_carry__1_n_4;
  wire sum_result__209_carry__1_n_5;
  wire sum_result__209_carry__1_n_6;
  wire sum_result__209_carry__1_n_7;
  wire sum_result__209_carry_i_1_n_0;
  wire sum_result__209_carry_i_2_n_0;
  wire sum_result__209_carry_i_3_n_0;
  wire sum_result__209_carry_i_4_n_0;
  wire [6:0]sum_result__209_carry_i_5_0;
  wire [7:0]sum_result__209_carry_i_5_1;
  wire sum_result__209_carry_i_5_n_0;
  wire sum_result__209_carry_i_6_n_0;
  wire sum_result__209_carry_i_7_n_0;
  wire sum_result__209_carry_i_8_n_0;
  wire sum_result__209_carry_n_0;
  wire sum_result__209_carry_n_1;
  wire sum_result__209_carry_n_10;
  wire sum_result__209_carry_n_11;
  wire sum_result__209_carry_n_12;
  wire sum_result__209_carry_n_13;
  wire sum_result__209_carry_n_14;
  wire sum_result__209_carry_n_15;
  wire sum_result__209_carry_n_2;
  wire sum_result__209_carry_n_3;
  wire sum_result__209_carry_n_4;
  wire sum_result__209_carry_n_5;
  wire sum_result__209_carry_n_6;
  wire sum_result__209_carry_n_7;
  wire sum_result__209_carry_n_8;
  wire sum_result__209_carry_n_9;
  wire [6:0]sum_result__269_carry_0;
  wire [7:0]sum_result__269_carry_1;
  wire sum_result__269_carry__0_i_1_n_0;
  wire sum_result__269_carry__0_i_2_n_0;
  wire [1:0]sum_result__269_carry__0_i_5;
  wire [0:0]sum_result__269_carry__0_i_5_0;
  wire sum_result__269_carry__0_i_6_n_0;
  wire sum_result__269_carry__0_i_7_n_0;
  wire sum_result__269_carry__0_i_8_n_0;
  wire [2:0]sum_result__269_carry__0_i_9_0;
  wire [2:0]sum_result__269_carry__0_i_9_1;
  wire sum_result__269_carry__0_i_9_n_0;
  wire sum_result__269_carry__0_n_0;
  wire sum_result__269_carry__0_n_1;
  wire sum_result__269_carry__0_n_12;
  wire sum_result__269_carry__0_n_13;
  wire sum_result__269_carry__0_n_14;
  wire sum_result__269_carry__0_n_15;
  wire sum_result__269_carry__0_n_2;
  wire sum_result__269_carry__0_n_3;
  wire sum_result__269_carry__0_n_4;
  wire sum_result__269_carry__0_n_5;
  wire sum_result__269_carry__0_n_6;
  wire sum_result__269_carry__0_n_7;
  wire sum_result__269_carry__0_n_8;
  wire sum_result__269_carry__1_i_1_n_0;
  wire sum_result__269_carry__1_i_2_n_0;
  wire sum_result__269_carry__1_i_3_n_0;
  wire sum_result__269_carry__1_i_4_n_0;
  wire sum_result__269_carry__1_i_5_n_0;
  wire sum_result__269_carry__1_n_11;
  wire sum_result__269_carry__1_n_12;
  wire sum_result__269_carry__1_n_13;
  wire sum_result__269_carry__1_n_14;
  wire sum_result__269_carry__1_n_15;
  wire sum_result__269_carry__1_n_3;
  wire sum_result__269_carry__1_n_4;
  wire sum_result__269_carry__1_n_5;
  wire sum_result__269_carry__1_n_6;
  wire sum_result__269_carry__1_n_7;
  wire sum_result__269_carry_i_1_n_0;
  wire sum_result__269_carry_i_2_n_0;
  wire sum_result__269_carry_i_3_n_0;
  wire sum_result__269_carry_i_4_n_0;
  wire [6:0]sum_result__269_carry_i_5_0;
  wire [7:0]sum_result__269_carry_i_5_1;
  wire sum_result__269_carry_i_5_n_0;
  wire sum_result__269_carry_i_6_n_0;
  wire sum_result__269_carry_i_7_n_0;
  wire sum_result__269_carry_i_8_n_0;
  wire sum_result__269_carry_n_0;
  wire sum_result__269_carry_n_1;
  wire sum_result__269_carry_n_10;
  wire sum_result__269_carry_n_11;
  wire sum_result__269_carry_n_12;
  wire sum_result__269_carry_n_13;
  wire sum_result__269_carry_n_14;
  wire sum_result__269_carry_n_15;
  wire sum_result__269_carry_n_2;
  wire sum_result__269_carry_n_3;
  wire sum_result__269_carry_n_4;
  wire sum_result__269_carry_n_5;
  wire sum_result__269_carry_n_6;
  wire sum_result__269_carry_n_7;
  wire sum_result__269_carry_n_8;
  wire sum_result__269_carry_n_9;
  wire [6:0]sum_result__332_carry_0;
  wire [7:0]sum_result__332_carry_1;
  wire sum_result__332_carry__0_i_1_n_0;
  wire sum_result__332_carry__0_i_2_n_0;
  wire [1:0]sum_result__332_carry__0_i_5;
  wire [0:0]sum_result__332_carry__0_i_5_0;
  wire sum_result__332_carry__0_i_6_n_0;
  wire sum_result__332_carry__0_i_7_n_0;
  wire sum_result__332_carry__0_i_8_n_0;
  wire [2:0]sum_result__332_carry__0_i_9_0;
  wire [2:0]sum_result__332_carry__0_i_9_1;
  wire sum_result__332_carry__0_i_9_n_0;
  wire sum_result__332_carry__0_n_0;
  wire sum_result__332_carry__0_n_1;
  wire sum_result__332_carry__0_n_2;
  wire sum_result__332_carry__0_n_3;
  wire sum_result__332_carry__0_n_4;
  wire sum_result__332_carry__0_n_5;
  wire sum_result__332_carry__0_n_6;
  wire sum_result__332_carry__0_n_7;
  wire sum_result__332_carry__1_i_1_n_0;
  wire sum_result__332_carry__1_i_2_n_0;
  wire sum_result__332_carry__1_i_3_n_0;
  wire sum_result__332_carry__1_i_4_n_0;
  wire sum_result__332_carry__1_i_5_n_0;
  wire sum_result__332_carry__1_i_6_n_0;
  wire sum_result__332_carry__1_n_2;
  wire sum_result__332_carry__1_n_3;
  wire sum_result__332_carry__1_n_4;
  wire sum_result__332_carry__1_n_5;
  wire sum_result__332_carry__1_n_6;
  wire sum_result__332_carry__1_n_7;
  wire sum_result__332_carry_i_1_n_0;
  wire sum_result__332_carry_i_2_n_0;
  wire sum_result__332_carry_i_3_n_0;
  wire sum_result__332_carry_i_4_n_0;
  wire [6:0]sum_result__332_carry_i_5_0;
  wire [7:0]sum_result__332_carry_i_5_1;
  wire sum_result__332_carry_i_5_n_0;
  wire sum_result__332_carry_i_6_n_0;
  wire sum_result__332_carry_i_7_n_0;
  wire sum_result__332_carry_i_8_n_0;
  wire sum_result__332_carry_n_0;
  wire sum_result__332_carry_n_1;
  wire sum_result__332_carry_n_2;
  wire sum_result__332_carry_n_3;
  wire sum_result__332_carry_n_4;
  wire sum_result__332_carry_n_5;
  wire sum_result__332_carry_n_6;
  wire sum_result__332_carry_n_7;
  wire [6:0]sum_result__398_carry_0;
  wire [7:0]sum_result__398_carry_1;
  wire sum_result__398_carry__0_i_1_n_0;
  wire sum_result__398_carry__0_i_2_n_0;
  wire [1:0]sum_result__398_carry__0_i_5;
  wire [0:0]sum_result__398_carry__0_i_5_0;
  wire sum_result__398_carry__0_i_6_n_0;
  wire sum_result__398_carry__0_i_7_n_0;
  wire sum_result__398_carry__0_i_8_n_0;
  wire [2:0]sum_result__398_carry__0_i_9_0;
  wire sum_result__398_carry__0_i_9_n_0;
  wire sum_result__398_carry__0_n_0;
  wire sum_result__398_carry__0_n_1;
  wire sum_result__398_carry__0_n_2;
  wire sum_result__398_carry__0_n_3;
  wire sum_result__398_carry__0_n_4;
  wire sum_result__398_carry__0_n_5;
  wire sum_result__398_carry__0_n_6;
  wire sum_result__398_carry__0_n_7;
  wire sum_result__398_carry__1_i_1_n_0;
  wire sum_result__398_carry__1_i_2_n_0;
  wire sum_result__398_carry__1_i_3_n_0;
  wire sum_result__398_carry__1_i_4_n_0;
  wire sum_result__398_carry__1_i_5_n_0;
  wire sum_result__398_carry__1_i_6_n_0;
  wire [0:0]sum_result__398_carry__1_i_7_0;
  wire sum_result__398_carry__1_i_7_n_0;
  wire sum_result__398_carry__1_n_2;
  wire sum_result__398_carry__1_n_3;
  wire sum_result__398_carry__1_n_4;
  wire sum_result__398_carry__1_n_5;
  wire sum_result__398_carry__1_n_6;
  wire sum_result__398_carry__1_n_7;
  wire sum_result__398_carry_i_1_n_0;
  wire sum_result__398_carry_i_2_n_0;
  wire sum_result__398_carry_i_3_n_0;
  wire sum_result__398_carry_i_4_n_0;
  wire [6:0]sum_result__398_carry_i_5_0;
  wire [7:0]sum_result__398_carry_i_5_1;
  wire sum_result__398_carry_i_5_n_0;
  wire sum_result__398_carry_i_6_n_0;
  wire sum_result__398_carry_i_7_n_0;
  wire sum_result__398_carry_i_8_n_0;
  wire sum_result__398_carry_n_0;
  wire sum_result__398_carry_n_1;
  wire sum_result__398_carry_n_2;
  wire sum_result__398_carry_n_3;
  wire sum_result__398_carry_n_4;
  wire sum_result__398_carry_n_5;
  wire sum_result__398_carry_n_6;
  wire sum_result__398_carry_n_7;
  wire [6:0]sum_result__47_carry_0;
  wire [7:0]sum_result__47_carry_1;
  wire sum_result__47_carry__0_i_1_n_0;
  wire sum_result__47_carry__0_i_2_n_0;
  wire [2:0]sum_result__47_carry__0_i_5;
  wire sum_result__47_carry__0_i_6_n_0;
  wire sum_result__47_carry__0_i_7_n_0;
  wire sum_result__47_carry__0_i_8_n_0;
  wire [2:0]sum_result__47_carry__0_i_9_0;
  wire sum_result__47_carry__0_i_9_n_0;
  wire sum_result__47_carry__0_n_0;
  wire sum_result__47_carry__0_n_1;
  wire sum_result__47_carry__0_n_12;
  wire sum_result__47_carry__0_n_13;
  wire sum_result__47_carry__0_n_14;
  wire sum_result__47_carry__0_n_15;
  wire sum_result__47_carry__0_n_2;
  wire sum_result__47_carry__0_n_3;
  wire sum_result__47_carry__0_n_4;
  wire sum_result__47_carry__0_n_5;
  wire sum_result__47_carry__0_n_6;
  wire sum_result__47_carry__0_n_7;
  wire sum_result__47_carry__0_n_8;
  wire sum_result__47_carry__1_i_1_n_0;
  wire sum_result__47_carry__1_n_15;
  wire sum_result__47_carry__1_n_7;
  wire sum_result__47_carry_i_1_n_0;
  wire sum_result__47_carry_i_2_n_0;
  wire sum_result__47_carry_i_3_n_0;
  wire sum_result__47_carry_i_4_n_0;
  wire [6:0]sum_result__47_carry_i_5_0;
  wire [7:0]sum_result__47_carry_i_5_1;
  wire sum_result__47_carry_i_5_n_0;
  wire sum_result__47_carry_i_6_n_0;
  wire sum_result__47_carry_i_7_n_0;
  wire sum_result__47_carry_i_8_n_0;
  wire sum_result__47_carry_n_0;
  wire sum_result__47_carry_n_1;
  wire sum_result__47_carry_n_10;
  wire sum_result__47_carry_n_11;
  wire sum_result__47_carry_n_12;
  wire sum_result__47_carry_n_13;
  wire sum_result__47_carry_n_14;
  wire sum_result__47_carry_n_15;
  wire sum_result__47_carry_n_2;
  wire sum_result__47_carry_n_3;
  wire sum_result__47_carry_n_4;
  wire sum_result__47_carry_n_5;
  wire sum_result__47_carry_n_6;
  wire sum_result__47_carry_n_7;
  wire sum_result__47_carry_n_8;
  wire sum_result__47_carry_n_9;
  wire [6:0]sum_result__98_carry_0;
  wire [7:0]sum_result__98_carry_1;
  wire sum_result__98_carry__0_i_1_n_0;
  wire sum_result__98_carry__0_i_2_n_0;
  wire [2:0]sum_result__98_carry__0_i_5;
  wire sum_result__98_carry__0_i_6_n_0;
  wire sum_result__98_carry__0_i_7_n_0;
  wire sum_result__98_carry__0_i_8_n_0;
  wire [2:0]sum_result__98_carry__0_i_9_0;
  wire [2:0]sum_result__98_carry__0_i_9_1;
  wire sum_result__98_carry__0_i_9_n_0;
  wire sum_result__98_carry__0_n_0;
  wire sum_result__98_carry__0_n_1;
  wire sum_result__98_carry__0_n_12;
  wire sum_result__98_carry__0_n_13;
  wire sum_result__98_carry__0_n_14;
  wire sum_result__98_carry__0_n_15;
  wire sum_result__98_carry__0_n_2;
  wire sum_result__98_carry__0_n_3;
  wire sum_result__98_carry__0_n_4;
  wire sum_result__98_carry__0_n_5;
  wire sum_result__98_carry__0_n_6;
  wire sum_result__98_carry__0_n_7;
  wire sum_result__98_carry__0_n_8;
  wire sum_result__98_carry__1_i_1_n_0;
  wire sum_result__98_carry__1_i_2_n_0;
  wire sum_result__98_carry__1_n_14;
  wire sum_result__98_carry__1_n_15;
  wire sum_result__98_carry__1_n_6;
  wire sum_result__98_carry__1_n_7;
  wire sum_result__98_carry_i_1_n_0;
  wire sum_result__98_carry_i_2_n_0;
  wire sum_result__98_carry_i_3_n_0;
  wire sum_result__98_carry_i_4_n_0;
  wire [6:0]sum_result__98_carry_i_5_0;
  wire [7:0]sum_result__98_carry_i_5_1;
  wire sum_result__98_carry_i_5_n_0;
  wire sum_result__98_carry_i_6_n_0;
  wire sum_result__98_carry_i_7_n_0;
  wire sum_result__98_carry_i_8_n_0;
  wire sum_result__98_carry_n_0;
  wire sum_result__98_carry_n_1;
  wire sum_result__98_carry_n_10;
  wire sum_result__98_carry_n_11;
  wire sum_result__98_carry_n_12;
  wire sum_result__98_carry_n_13;
  wire sum_result__98_carry_n_14;
  wire sum_result__98_carry_n_15;
  wire sum_result__98_carry_n_2;
  wire sum_result__98_carry_n_3;
  wire sum_result__98_carry_n_4;
  wire sum_result__98_carry_n_5;
  wire sum_result__98_carry_n_6;
  wire sum_result__98_carry_n_7;
  wire sum_result__98_carry_n_8;
  wire sum_result__98_carry_n_9;
  wire sum_result_carry__0_i_1_n_0;
  wire sum_result_carry__0_i_2_n_0;
  wire sum_result_carry__0_i_3_n_0;
  wire sum_result_carry__0_i_4_n_0;
  wire [2:0]sum_result_carry__0_i_5_0;
  wire sum_result_carry__0_i_5_n_0;
  wire sum_result_carry__0_i_6_n_0;
  wire sum_result_carry__0_i_7_n_0;
  wire sum_result_carry__0_i_8_n_0;
  wire [2:0]sum_result_carry__0_i_9_0;
  wire sum_result_carry__0_i_9_n_0;
  wire sum_result_carry__0_n_0;
  wire sum_result_carry__0_n_1;
  wire sum_result_carry__0_n_12;
  wire sum_result_carry__0_n_13;
  wire sum_result_carry__0_n_14;
  wire sum_result_carry__0_n_15;
  wire sum_result_carry__0_n_2;
  wire sum_result_carry__0_n_3;
  wire sum_result_carry__0_n_4;
  wire sum_result_carry__0_n_5;
  wire sum_result_carry__0_n_6;
  wire sum_result_carry__0_n_7;
  wire sum_result_carry__0_n_8;
  wire sum_result_carry_i_2_n_0;
  wire sum_result_carry_i_3_n_0;
  wire sum_result_carry_i_4_n_0;
  wire sum_result_carry_i_5_n_0;
  wire sum_result_carry_i_6_n_0;
  wire sum_result_carry_i_7_n_0;
  wire sum_result_carry_i_8_n_0;
  wire sum_result_carry_i_9_n_0;
  wire sum_result_carry_n_0;
  wire sum_result_carry_n_1;
  wire sum_result_carry_n_10;
  wire sum_result_carry_n_11;
  wire sum_result_carry_n_12;
  wire sum_result_carry_n_13;
  wire sum_result_carry_n_14;
  wire sum_result_carry_n_15;
  wire sum_result_carry_n_2;
  wire sum_result_carry_n_3;
  wire sum_result_carry_n_4;
  wire sum_result_carry_n_5;
  wire sum_result_carry_n_6;
  wire sum_result_carry_n_7;
  wire sum_result_carry_n_8;
  wire sum_result_carry_n_9;
  wire [7:2]NLW_p00__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p00__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p00__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p00__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p00__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p00__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p00__85_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p00__85_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p01__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p01__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p01__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p01__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p01__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p01__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p01__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p01__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p02__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p02__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p02__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p02__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p02__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p02__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p02__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p02__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p10__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p10__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p10__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p10__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p10__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p10__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p10__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p10__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p11__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p11__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p11__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p11__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p11__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p11__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p11__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p11__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p12__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p12__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p12__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p12__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p12__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p12__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p12__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p12__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p20__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p20__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p20__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p20__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p20__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p20__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p20__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p20__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p21__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p21__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p21__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p21__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p21__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p21__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p21__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p21__86_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p22__0_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p22__0_carry__0_O_UNCONNECTED;
  wire [7:2]NLW_p22__30_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p22__30_carry__0_O_UNCONNECTED;
  wire [7:1]NLW_p22__59_carry__0_CO_UNCONNECTED;
  wire [7:2]NLW_p22__59_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_p22__86_carry__0_CO_UNCONNECTED;
  wire [7:4]NLW_p22__86_carry__0_O_UNCONNECTED;
  wire [7:3]NLW_sum_result__152_carry__1_CO_UNCONNECTED;
  wire [7:3]NLW_sum_result__152_carry__1_O_UNCONNECTED;
  wire [7:4]NLW_sum_result__209_carry__1_CO_UNCONNECTED;
  wire [7:4]NLW_sum_result__209_carry__1_O_UNCONNECTED;
  wire [7:5]NLW_sum_result__269_carry__1_CO_UNCONNECTED;
  wire [7:5]NLW_sum_result__269_carry__1_O_UNCONNECTED;
  wire [7:6]NLW_sum_result__332_carry__1_CO_UNCONNECTED;
  wire [7:6]NLW_sum_result__332_carry__1_O_UNCONNECTED;
  wire [7:7]NLW_sum_result__398_carry__1_CO_UNCONNECTED;
  wire [7:7]NLW_sum_result__398_carry__1_O_UNCONNECTED;
  wire [7:1]NLW_sum_result__47_carry__1_CO_UNCONNECTED;
  wire [7:1]NLW_sum_result__47_carry__1_O_UNCONNECTED;
  wire [7:2]NLW_sum_result__98_carry__1_CO_UNCONNECTED;
  wire [7:2]NLW_sum_result__98_carry__1_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[0]_i_1 
       (.I0(conv_out[0]),
        .I1(clear),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[10]_i_1 
       (.I0(conv_out[10]),
        .I1(clear),
        .O(D[10]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[11]_i_1 
       (.I0(conv_out[11]),
        .I1(clear),
        .O(D[11]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[12]_i_1 
       (.I0(conv_out[12]),
        .I1(clear),
        .O(D[12]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[13]_i_1 
       (.I0(conv_out[13]),
        .I1(clear),
        .O(D[13]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[14]_i_1 
       (.I0(conv_out[14]),
        .I1(clear),
        .O(D[14]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[15]_i_1 
       (.I0(conv_out[15]),
        .I1(clear),
        .O(D[15]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[16]_i_1 
       (.I0(conv_out[16]),
        .I1(clear),
        .O(D[16]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[17]_i_1 
       (.I0(conv_out[17]),
        .I1(clear),
        .O(D[17]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[18]_i_1 
       (.I0(conv_out[18]),
        .I1(clear),
        .O(D[18]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[19]_i_1 
       (.I0(conv_out[19]),
        .I1(clear),
        .O(D[19]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[1]_i_1 
       (.I0(conv_out[1]),
        .I1(clear),
        .O(D[1]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[20]_i_1 
       (.I0(conv_out[20]),
        .I1(clear),
        .O(D[20]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[21]_i_1 
       (.I0(conv_out[21]),
        .I1(clear),
        .O(D[21]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[22]_i_1 
       (.I0(conv_out[22]),
        .I1(clear),
        .O(D[22]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[2]_i_1 
       (.I0(conv_out[2]),
        .I1(clear),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[30]_i_1 
       (.I0(conv_out[30]),
        .I1(clear),
        .O(D[23]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[3]_i_1 
       (.I0(conv_out[3]),
        .I1(clear),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[4]_i_1 
       (.I0(conv_out[4]),
        .I1(clear),
        .O(D[4]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[5]_i_1 
       (.I0(conv_out[5]),
        .I1(clear),
        .O(D[5]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[6]_i_1 
       (.I0(conv_out[6]),
        .I1(clear),
        .O(D[6]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[7]_i_1 
       (.I0(conv_out[7]),
        .I1(clear),
        .O(D[7]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[8]_i_1 
       (.I0(conv_out[8]),
        .I1(clear),
        .O(D[8]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \conv_out_d1[9]_i_1 
       (.I0(conv_out[9]),
        .I1(clear),
        .O(D[9]));
  FDCE \conv_out_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [0]),
        .Q(conv_out[0]));
  FDCE \conv_out_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [10]),
        .Q(conv_out[10]));
  FDCE \conv_out_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [11]),
        .Q(conv_out[11]));
  FDCE \conv_out_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [12]),
        .Q(conv_out[12]));
  FDCE \conv_out_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [13]),
        .Q(conv_out[13]));
  FDCE \conv_out_reg[14] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [14]),
        .Q(conv_out[14]));
  FDCE \conv_out_reg[15] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [15]),
        .Q(conv_out[15]));
  FDCE \conv_out_reg[16] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [16]),
        .Q(conv_out[16]));
  FDCE \conv_out_reg[17] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [17]),
        .Q(conv_out[17]));
  FDCE \conv_out_reg[18] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [18]),
        .Q(conv_out[18]));
  FDCE \conv_out_reg[19] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [19]),
        .Q(conv_out[19]));
  FDCE \conv_out_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [1]),
        .Q(conv_out[1]));
  FDCE \conv_out_reg[20] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [20]),
        .Q(conv_out[20]));
  FDCE \conv_out_reg[21] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [21]),
        .Q(conv_out[21]));
  FDCE \conv_out_reg[22] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [22]),
        .Q(conv_out[22]));
  FDCE \conv_out_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [2]),
        .Q(conv_out[2]));
  FDCE \conv_out_reg[30] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [23]),
        .Q(conv_out[30]));
  FDCE \conv_out_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [3]),
        .Q(conv_out[3]));
  FDCE \conv_out_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [4]),
        .Q(conv_out[4]));
  FDCE \conv_out_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [5]),
        .Q(conv_out[5]));
  FDCE \conv_out_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [6]),
        .Q(conv_out[6]));
  FDCE \conv_out_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [7]),
        .Q(conv_out[7]));
  FDCE \conv_out_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [8]),
        .Q(conv_out[8]));
  FDCE \conv_out_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(\conv_out_reg[30]_0 [9]),
        .Q(conv_out[9]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    conv_valid_d1_i_1
       (.I0(pe_valid_out),
        .I1(clear),
        .O(conv_valid_d1));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    mem_reg_bram_0_i_1
       (.I0(m_axis_tready),
        .I1(pe_valid_out),
        .I2(m_axis_tvalid),
        .O(m_axis_tready_0));
  FDCE out_valid_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(out_valid_reg_0),
        .D(lb_valid_out),
        .Q(pe_valid_out));
  CARRY8 p00__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p00__0_carry_n_0,p00__0_carry_n_1,p00__0_carry_n_2,p00__0_carry_n_3,p00__0_carry_n_4,p00__0_carry_n_5,p00__0_carry_n_6,p00__0_carry_n_7}),
        .DI({DI,1'b0}),
        .O({p00__0_carry_n_8,p00__0_carry_n_9,p00__0_carry_n_10,p00__0_carry_n_11,p00__0_carry_n_12,p00[2:0]}),
        .S(S));
  CARRY8 p00__0_carry__0
       (.CI(p00__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p00__0_carry__0_CO_UNCONNECTED[7:2],p00__0_carry__0_n_6,p00__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p00__85_carry_i_3_0}),
        .O({NLW_p00__0_carry__0_O_UNCONNECTED[7:2],p00__0_carry__0_n_14,p00__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p00__85_carry_i_3_1}));
  CARRY8 p00__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p00__30_carry_n_0,p00__30_carry_n_1,p00__30_carry_n_2,p00__30_carry_n_3,p00__30_carry_n_4,p00__30_carry_n_5,p00__30_carry_n_6,p00__30_carry_n_7}),
        .DI({p00__85_carry_i_16_0,1'b0}),
        .O({p00__30_carry_n_8,p00__30_carry_n_9,p00__30_carry_n_10,p00__30_carry_n_11,p00__30_carry_n_12,p00__30_carry_n_13,p00__30_carry_n_14,p00__30_carry_n_15}),
        .S(p00__85_carry_i_16_1));
  CARRY8 p00__30_carry__0
       (.CI(p00__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p00__30_carry__0_CO_UNCONNECTED[7:2],CO,p00__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p00__85_carry__0_i_5}),
        .O({NLW_p00__30_carry__0_O_UNCONNECTED[7:2],O}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p00__85_carry__0_i_5_0}));
  CARRY8 p00__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p00__59_carry_n_0,p00__59_carry_n_1,p00__59_carry_n_2,p00__59_carry_n_3,p00__59_carry_n_4,p00__59_carry_n_5,p00__59_carry_n_6,p00__59_carry_n_7}),
        .DI({p00__85_carry_i_5_0,1'b0}),
        .O({\k00_r_reg[6] ,p00__59_carry_n_11,p00__59_carry_n_12,p00__59_carry_n_13,p00__59_carry_n_14,p00__59_carry_n_15}),
        .S(p00__85_carry_i_5_1));
  CARRY8 p00__59_carry__0
       (.CI(p00__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p00__59_carry__0_CO_UNCONNECTED[7:1],p00__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p00__85_carry__0_i_3}),
        .O({NLW_p00__59_carry__0_O_UNCONNECTED[7:2],p00__59_carry__0_n_14,\k00_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p00__85_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p00__85_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p00__85_carry_n_0,p00__85_carry_n_1,p00__85_carry_n_2,p00__85_carry_n_3,p00__85_carry_n_4,p00__85_carry_n_5,p00__85_carry_n_6,p00__85_carry_n_7}),
        .DI({p00__85_carry_i_1_n_0,p00__85_carry_i_2_n_0,p00__85_carry_i_3_n_0,p00__85_carry_i_4_n_0,p00__85_carry_i_5_n_0,p00__85_carry_i_6_n_0,p00__85_carry_i_7_n_0,p00__85_carry_i_8_n_0}),
        .O(p00[11:4]),
        .S({p00__85_carry_i_9_n_0,p00__85_carry_i_10_n_0,p00__85_carry_i_11_n_0,p00__85_carry_i_12_n_0,p00__85_carry_i_13_n_0,p00__85_carry_i_14_n_0,p00__85_carry_i_15_n_0,p00__85_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p00__85_carry__0
       (.CI(p00__85_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p00__85_carry__0_CO_UNCONNECTED[7:3],p00__85_carry__0_n_5,p00__85_carry__0_n_6,p00__85_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k00_r_reg[6]_0 ,p00__85_carry__0_i_1_n_0,p00__85_carry__0_i_2_n_0}),
        .O({NLW_p00__85_carry__0_O_UNCONNECTED[7:4],p00[15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,p00__59_carry__0_n_14,sum_result_carry__0_i_5_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p00__85_carry__0_i_1
       (.I0(\k00_r_reg[6] [1]),
        .I1(O[1]),
        .O(p00__85_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p00__85_carry__0_i_2
       (.I0(\k00_r_reg[6] [0]),
        .I1(O[0]),
        .O(p00__85_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p00__85_carry_i_1
       (.I0(p00__30_carry_n_8),
        .I1(p00__0_carry__0_n_6),
        .I2(p00__59_carry_n_11),
        .O(p00__85_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p00__85_carry_i_10
       (.I0(p00__85_carry_i_2_n_0),
        .I1(p00__30_carry_n_8),
        .I2(p00__59_carry_n_11),
        .I3(p00__0_carry__0_n_6),
        .O(p00__85_carry_i_10_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p00__85_carry_i_11
       (.I0(p00__30_carry_n_9),
        .I1(p00__0_carry__0_n_14),
        .I2(p00__59_carry_n_12),
        .I3(p00__85_carry_i_3_n_0),
        .O(p00__85_carry_i_11_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p00__85_carry_i_12
       (.I0(p00__30_carry_n_10),
        .I1(p00__0_carry__0_n_15),
        .I2(p00__59_carry_n_13),
        .I3(p00__85_carry_i_4_n_0),
        .O(p00__85_carry_i_12_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p00__85_carry_i_13
       (.I0(p00__30_carry_n_11),
        .I1(p00__0_carry_n_8),
        .I2(p00__59_carry_n_14),
        .I3(p00__85_carry_i_5_n_0),
        .O(p00__85_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p00__85_carry_i_14
       (.I0(p00__30_carry_n_12),
        .I1(p00__0_carry_n_9),
        .I2(p00__59_carry_n_15),
        .I3(p00__85_carry_i_6_n_0),
        .O(p00__85_carry_i_14_n_0));
  LUT4 #(
    .INIT(16'h9666)) 
    p00__85_carry_i_15
       (.I0(p00__30_carry_n_13),
        .I1(p00__0_carry_n_10),
        .I2(p00__0_carry_n_11),
        .I3(p00__30_carry_n_14),
        .O(p00__85_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p00__85_carry_i_16
       (.I0(p00__0_carry_n_12),
        .I1(p00__30_carry_n_15),
        .I2(p00__30_carry_n_14),
        .I3(p00__0_carry_n_11),
        .O(p00__85_carry_i_16_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p00__85_carry_i_2
       (.I0(p00__30_carry_n_9),
        .I1(p00__0_carry__0_n_14),
        .I2(p00__59_carry_n_12),
        .O(p00__85_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p00__85_carry_i_3
       (.I0(p00__30_carry_n_10),
        .I1(p00__0_carry__0_n_15),
        .I2(p00__59_carry_n_13),
        .O(p00__85_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p00__85_carry_i_4
       (.I0(p00__30_carry_n_11),
        .I1(p00__0_carry_n_8),
        .I2(p00__59_carry_n_14),
        .O(p00__85_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p00__85_carry_i_5
       (.I0(p00__30_carry_n_12),
        .I1(p00__0_carry_n_9),
        .I2(p00__59_carry_n_15),
        .O(p00__85_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p00__85_carry_i_6
       (.I0(p00__30_carry_n_13),
        .I1(p00__0_carry_n_10),
        .O(p00__85_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p00__85_carry_i_7
       (.I0(p00__30_carry_n_14),
        .I1(p00__0_carry_n_11),
        .O(p00__85_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p00__85_carry_i_8
       (.I0(p00__30_carry_n_15),
        .I1(p00__0_carry_n_12),
        .O(p00__85_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p00__85_carry_i_9
       (.I0(p00__59_carry_n_11),
        .I1(p00__0_carry__0_n_6),
        .I2(p00__30_carry_n_8),
        .I3(\k00_r_reg[6] [0]),
        .I4(O[0]),
        .O(p00__85_carry_i_9_n_0));
  CARRY8 p01__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p01__0_carry_n_0,p01__0_carry_n_1,p01__0_carry_n_2,p01__0_carry_n_3,p01__0_carry_n_4,p01__0_carry_n_5,p01__0_carry_n_6,p01__0_carry_n_7}),
        .DI({sum_result__398_carry_0,1'b0}),
        .O({p01__0_carry_n_8,p01__0_carry_n_9,p01__0_carry_n_10,p01__0_carry_n_11,p01__0_carry_n_12,p01[2:0]}),
        .S(sum_result__398_carry_1));
  CARRY8 p01__0_carry__0
       (.CI(p01__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p01__0_carry__0_CO_UNCONNECTED[7:2],p01__0_carry__0_n_6,p01__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p01__86_carry_i_3_0}),
        .O({NLW_p01__0_carry__0_O_UNCONNECTED[7:2],p01__0_carry__0_n_14,p01__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p01__86_carry_i_3_1}));
  CARRY8 p01__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p01__30_carry_n_0,p01__30_carry_n_1,p01__30_carry_n_2,p01__30_carry_n_3,p01__30_carry_n_4,p01__30_carry_n_5,p01__30_carry_n_6,p01__30_carry_n_7}),
        .DI({sum_result__398_carry_i_5_0,1'b0}),
        .O({p01__30_carry_n_8,p01__30_carry_n_9,p01__30_carry_n_10,p01__30_carry_n_11,p01__30_carry_n_12,p01__30_carry_n_13,p01__30_carry_n_14,p01__30_carry_n_15}),
        .S(sum_result__398_carry_i_5_1));
  CARRY8 p01__30_carry__0
       (.CI(p01__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p01__30_carry__0_CO_UNCONNECTED[7:2],\k01_r_reg[4] ,p01__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p01__86_carry__0_i_2}),
        .O({NLW_p01__30_carry__0_O_UNCONNECTED[7:2],\k01_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p01__86_carry__0_i_2_0}));
  CARRY8 p01__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p01__59_carry_n_0,p01__59_carry_n_1,p01__59_carry_n_2,p01__59_carry_n_3,p01__59_carry_n_4,p01__59_carry_n_5,p01__59_carry_n_6,p01__59_carry_n_7}),
        .DI({p01__86_carry_i_5_0,1'b0}),
        .O({\k01_r_reg[6] ,p01__59_carry_n_11,p01__59_carry_n_12,p01__59_carry_n_13,p01__59_carry_n_14,p01__59_carry_n_15}),
        .S(p01__86_carry_i_5_1));
  CARRY8 p01__59_carry__0
       (.CI(p01__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p01__59_carry__0_CO_UNCONNECTED[7:1],p01__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p01__86_carry__0_i_3}),
        .O({NLW_p01__59_carry__0_O_UNCONNECTED[7:2],p01__59_carry__0_n_14,\k01_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p01__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p01__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p01__86_carry_n_0,p01__86_carry_n_1,p01__86_carry_n_2,p01__86_carry_n_3,p01__86_carry_n_4,p01__86_carry_n_5,p01__86_carry_n_6,p01__86_carry_n_7}),
        .DI({p01__86_carry_i_1_n_0,p01__86_carry_i_2_n_0,p01__86_carry_i_3_n_0,p01__86_carry_i_4_n_0,p01__86_carry_i_5_n_0,p01__86_carry_i_6_n_0,p01__86_carry_i_7_n_0,p01__86_carry_i_8_n_0}),
        .O(p01[11:4]),
        .S({p01__86_carry_i_9_n_0,p01__86_carry_i_10_n_0,p01__86_carry_i_11_n_0,p01__86_carry_i_12_n_0,p01__86_carry_i_13_n_0,p01__86_carry_i_14_n_0,p01__86_carry_i_15_n_0,p01__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p01__86_carry__0
       (.CI(p01__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p01__86_carry__0_CO_UNCONNECTED[7:3],p01__86_carry__0_n_5,p01__86_carry__0_n_6,p01__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k01_r_reg[6]_0 ,sum_result__398_carry__0_i_5}),
        .O({NLW_p01__86_carry__0_O_UNCONNECTED[7:4],p01[15],p01__86_carry__0_i_5_0}),
        .S({1'b0,1'b0,1'b0,1'b0,p01__59_carry__0_n_14,sum_result__398_carry__0_i_5_0,p01__86_carry__0_i_4_n_0,p01__86_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h8778)) 
    p01__86_carry__0_i_4
       (.I0(\k01_r_reg[6] [1]),
        .I1(\k01_r_reg[4]_0 [1]),
        .I2(\k01_r_reg[6] [2]),
        .I3(\k01_r_reg[4] ),
        .O(p01__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p01__86_carry__0_i_5
       (.I0(\k01_r_reg[6] [0]),
        .I1(\k01_r_reg[4]_0 [0]),
        .I2(\k01_r_reg[6] [1]),
        .I3(\k01_r_reg[4]_0 [1]),
        .O(p01__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p01__86_carry_i_1
       (.I0(p01__0_carry__0_n_6),
        .I1(p01__30_carry_n_8),
        .I2(p01__59_carry_n_11),
        .O(p01__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p01__86_carry_i_10
       (.I0(p01__86_carry_i_2_n_0),
        .I1(p01__30_carry_n_8),
        .I2(p01__59_carry_n_11),
        .I3(p01__0_carry__0_n_6),
        .O(p01__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p01__86_carry_i_11
       (.I0(p01__0_carry__0_n_14),
        .I1(p01__30_carry_n_9),
        .I2(p01__59_carry_n_12),
        .I3(p01__86_carry_i_3_n_0),
        .O(p01__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair32" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p01__86_carry_i_12
       (.I0(p01__0_carry__0_n_15),
        .I1(p01__30_carry_n_10),
        .I2(p01__59_carry_n_13),
        .I3(p01__86_carry_i_4_n_0),
        .O(p01__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p01__86_carry_i_13
       (.I0(p01__0_carry_n_8),
        .I1(p01__30_carry_n_11),
        .I2(p01__59_carry_n_14),
        .I3(p01__86_carry_i_5_n_0),
        .O(p01__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair30" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p01__86_carry_i_14
       (.I0(p01__0_carry_n_9),
        .I1(p01__30_carry_n_12),
        .I2(p01__59_carry_n_15),
        .I3(p01__86_carry_i_6_n_0),
        .O(p01__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p01__86_carry_i_15
       (.I0(p01__0_carry_n_10),
        .I1(p01__30_carry_n_13),
        .I2(p01__30_carry_n_14),
        .I3(p01__0_carry_n_11),
        .O(p01__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p01__86_carry_i_16
       (.I0(p01__30_carry_n_15),
        .I1(p01__0_carry_n_12),
        .I2(p01__30_carry_n_14),
        .I3(p01__0_carry_n_11),
        .O(p01__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair33" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p01__86_carry_i_2
       (.I0(p01__0_carry__0_n_14),
        .I1(p01__30_carry_n_9),
        .I2(p01__59_carry_n_12),
        .O(p01__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair32" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p01__86_carry_i_3
       (.I0(p01__0_carry__0_n_15),
        .I1(p01__30_carry_n_10),
        .I2(p01__59_carry_n_13),
        .O(p01__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair31" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p01__86_carry_i_4
       (.I0(p01__0_carry_n_8),
        .I1(p01__30_carry_n_11),
        .I2(p01__59_carry_n_14),
        .O(p01__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair30" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p01__86_carry_i_5
       (.I0(p01__0_carry_n_9),
        .I1(p01__30_carry_n_12),
        .I2(p01__59_carry_n_15),
        .O(p01__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p01__86_carry_i_6
       (.I0(p01__0_carry_n_10),
        .I1(p01__30_carry_n_13),
        .O(p01__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p01__86_carry_i_7
       (.I0(p01__0_carry_n_11),
        .I1(p01__30_carry_n_14),
        .O(p01__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p01__86_carry_i_8
       (.I0(p01__0_carry_n_12),
        .I1(p01__30_carry_n_15),
        .O(p01__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p01__86_carry_i_9
       (.I0(p01__59_carry_n_11),
        .I1(p01__30_carry_n_8),
        .I2(p01__0_carry__0_n_6),
        .I3(\k01_r_reg[6] [0]),
        .I4(\k01_r_reg[4]_0 [0]),
        .O(p01__86_carry_i_9_n_0));
  CARRY8 p02__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p02__0_carry_n_0,p02__0_carry_n_1,p02__0_carry_n_2,p02__0_carry_n_3,p02__0_carry_n_4,p02__0_carry_n_5,p02__0_carry_n_6,p02__0_carry_n_7}),
        .DI({sum_result__332_carry_0,1'b0}),
        .O({p02__0_carry_n_8,p02__0_carry_n_9,p02__0_carry_n_10,p02__0_carry_n_11,p02__0_carry_n_12,p02[2:0]}),
        .S(sum_result__332_carry_1));
  CARRY8 p02__0_carry__0
       (.CI(p02__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p02__0_carry__0_CO_UNCONNECTED[7:2],p02__0_carry__0_n_6,p02__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p02__86_carry_i_3_0}),
        .O({NLW_p02__0_carry__0_O_UNCONNECTED[7:2],p02__0_carry__0_n_14,p02__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p02__86_carry_i_3_1}));
  CARRY8 p02__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p02__30_carry_n_0,p02__30_carry_n_1,p02__30_carry_n_2,p02__30_carry_n_3,p02__30_carry_n_4,p02__30_carry_n_5,p02__30_carry_n_6,p02__30_carry_n_7}),
        .DI({sum_result__332_carry_i_5_0,1'b0}),
        .O({p02__30_carry_n_8,p02__30_carry_n_9,p02__30_carry_n_10,p02__30_carry_n_11,p02__30_carry_n_12,p02__30_carry_n_13,p02__30_carry_n_14,p02__30_carry_n_15}),
        .S(sum_result__332_carry_i_5_1));
  CARRY8 p02__30_carry__0
       (.CI(p02__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p02__30_carry__0_CO_UNCONNECTED[7:2],\k02_r_reg[4] ,p02__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p02__86_carry__0_i_2}),
        .O({NLW_p02__30_carry__0_O_UNCONNECTED[7:2],\k02_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p02__86_carry__0_i_2_0}));
  CARRY8 p02__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p02__59_carry_n_0,p02__59_carry_n_1,p02__59_carry_n_2,p02__59_carry_n_3,p02__59_carry_n_4,p02__59_carry_n_5,p02__59_carry_n_6,p02__59_carry_n_7}),
        .DI({p02__86_carry_i_5_0,1'b0}),
        .O({\k02_r_reg[6] ,p02__59_carry_n_11,p02__59_carry_n_12,p02__59_carry_n_13,p02__59_carry_n_14,p02__59_carry_n_15}),
        .S(p02__86_carry_i_5_1));
  CARRY8 p02__59_carry__0
       (.CI(p02__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p02__59_carry__0_CO_UNCONNECTED[7:1],p02__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p02__86_carry__0_i_3}),
        .O({NLW_p02__59_carry__0_O_UNCONNECTED[7:2],p02__59_carry__0_n_14,\k02_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p02__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p02__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p02__86_carry_n_0,p02__86_carry_n_1,p02__86_carry_n_2,p02__86_carry_n_3,p02__86_carry_n_4,p02__86_carry_n_5,p02__86_carry_n_6,p02__86_carry_n_7}),
        .DI({p02__86_carry_i_1_n_0,p02__86_carry_i_2_n_0,p02__86_carry_i_3_n_0,p02__86_carry_i_4_n_0,p02__86_carry_i_5_n_0,p02__86_carry_i_6_n_0,p02__86_carry_i_7_n_0,p02__86_carry_i_8_n_0}),
        .O(p02[11:4]),
        .S({p02__86_carry_i_9_n_0,p02__86_carry_i_10_n_0,p02__86_carry_i_11_n_0,p02__86_carry_i_12_n_0,p02__86_carry_i_13_n_0,p02__86_carry_i_14_n_0,p02__86_carry_i_15_n_0,p02__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p02__86_carry__0
       (.CI(p02__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p02__86_carry__0_CO_UNCONNECTED[7:3],p02__86_carry__0_n_5,p02__86_carry__0_n_6,p02__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k02_r_reg[6]_0 ,sum_result__332_carry__0_i_5}),
        .O({NLW_p02__86_carry__0_O_UNCONNECTED[7:4],p02[15],p02__86_carry__0_i_5_0}),
        .S({1'b0,1'b0,1'b0,1'b0,p02__59_carry__0_n_14,sum_result__332_carry__0_i_5_0,p02__86_carry__0_i_4_n_0,p02__86_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h8778)) 
    p02__86_carry__0_i_4
       (.I0(\k02_r_reg[6] [1]),
        .I1(\k02_r_reg[4]_0 [1]),
        .I2(\k02_r_reg[6] [2]),
        .I3(\k02_r_reg[4] ),
        .O(p02__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p02__86_carry__0_i_5
       (.I0(\k02_r_reg[6] [0]),
        .I1(\k02_r_reg[4]_0 [0]),
        .I2(\k02_r_reg[6] [1]),
        .I3(\k02_r_reg[4]_0 [1]),
        .O(p02__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p02__86_carry_i_1
       (.I0(p02__0_carry__0_n_6),
        .I1(p02__30_carry_n_8),
        .I2(p02__59_carry_n_11),
        .O(p02__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p02__86_carry_i_10
       (.I0(p02__86_carry_i_2_n_0),
        .I1(p02__30_carry_n_8),
        .I2(p02__59_carry_n_11),
        .I3(p02__0_carry__0_n_6),
        .O(p02__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p02__86_carry_i_11
       (.I0(p02__0_carry__0_n_14),
        .I1(p02__30_carry_n_9),
        .I2(p02__59_carry_n_12),
        .I3(p02__86_carry_i_3_n_0),
        .O(p02__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p02__86_carry_i_12
       (.I0(p02__0_carry__0_n_15),
        .I1(p02__30_carry_n_10),
        .I2(p02__59_carry_n_13),
        .I3(p02__86_carry_i_4_n_0),
        .O(p02__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p02__86_carry_i_13
       (.I0(p02__0_carry_n_8),
        .I1(p02__30_carry_n_11),
        .I2(p02__59_carry_n_14),
        .I3(p02__86_carry_i_5_n_0),
        .O(p02__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p02__86_carry_i_14
       (.I0(p02__0_carry_n_9),
        .I1(p02__30_carry_n_12),
        .I2(p02__59_carry_n_15),
        .I3(p02__86_carry_i_6_n_0),
        .O(p02__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p02__86_carry_i_15
       (.I0(p02__0_carry_n_10),
        .I1(p02__30_carry_n_13),
        .I2(p02__30_carry_n_14),
        .I3(p02__0_carry_n_11),
        .O(p02__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p02__86_carry_i_16
       (.I0(p02__30_carry_n_15),
        .I1(p02__0_carry_n_12),
        .I2(p02__30_carry_n_14),
        .I3(p02__0_carry_n_11),
        .O(p02__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair28" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p02__86_carry_i_2
       (.I0(p02__0_carry__0_n_14),
        .I1(p02__30_carry_n_9),
        .I2(p02__59_carry_n_12),
        .O(p02__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair27" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p02__86_carry_i_3
       (.I0(p02__0_carry__0_n_15),
        .I1(p02__30_carry_n_10),
        .I2(p02__59_carry_n_13),
        .O(p02__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair26" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p02__86_carry_i_4
       (.I0(p02__0_carry_n_8),
        .I1(p02__30_carry_n_11),
        .I2(p02__59_carry_n_14),
        .O(p02__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair25" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p02__86_carry_i_5
       (.I0(p02__0_carry_n_9),
        .I1(p02__30_carry_n_12),
        .I2(p02__59_carry_n_15),
        .O(p02__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p02__86_carry_i_6
       (.I0(p02__0_carry_n_10),
        .I1(p02__30_carry_n_13),
        .O(p02__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p02__86_carry_i_7
       (.I0(p02__0_carry_n_11),
        .I1(p02__30_carry_n_14),
        .O(p02__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p02__86_carry_i_8
       (.I0(p02__0_carry_n_12),
        .I1(p02__30_carry_n_15),
        .O(p02__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p02__86_carry_i_9
       (.I0(p02__59_carry_n_11),
        .I1(p02__30_carry_n_8),
        .I2(p02__0_carry__0_n_6),
        .I3(\k02_r_reg[6] [0]),
        .I4(\k02_r_reg[4]_0 [0]),
        .O(p02__86_carry_i_9_n_0));
  CARRY8 p10__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p10__0_carry_n_0,p10__0_carry_n_1,p10__0_carry_n_2,p10__0_carry_n_3,p10__0_carry_n_4,p10__0_carry_n_5,p10__0_carry_n_6,p10__0_carry_n_7}),
        .DI({sum_result__269_carry_0,1'b0}),
        .O({p10__0_carry_n_8,p10__0_carry_n_9,p10__0_carry_n_10,p10__0_carry_n_11,p10__0_carry_n_12,p10[2:0]}),
        .S(sum_result__269_carry_1));
  CARRY8 p10__0_carry__0
       (.CI(p10__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p10__0_carry__0_CO_UNCONNECTED[7:2],p10__0_carry__0_n_6,p10__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p10__86_carry_i_3_0}),
        .O({NLW_p10__0_carry__0_O_UNCONNECTED[7:2],p10__0_carry__0_n_14,p10__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p10__86_carry_i_3_1}));
  CARRY8 p10__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p10__30_carry_n_0,p10__30_carry_n_1,p10__30_carry_n_2,p10__30_carry_n_3,p10__30_carry_n_4,p10__30_carry_n_5,p10__30_carry_n_6,p10__30_carry_n_7}),
        .DI({sum_result__269_carry_i_5_0,1'b0}),
        .O({p10__30_carry_n_8,p10__30_carry_n_9,p10__30_carry_n_10,p10__30_carry_n_11,p10__30_carry_n_12,p10__30_carry_n_13,p10__30_carry_n_14,p10__30_carry_n_15}),
        .S(sum_result__269_carry_i_5_1));
  CARRY8 p10__30_carry__0
       (.CI(p10__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p10__30_carry__0_CO_UNCONNECTED[7:2],\k10_r_reg[4] ,p10__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p10__86_carry__0_i_2}),
        .O({NLW_p10__30_carry__0_O_UNCONNECTED[7:2],\k10_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p10__86_carry__0_i_2_0}));
  CARRY8 p10__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p10__59_carry_n_0,p10__59_carry_n_1,p10__59_carry_n_2,p10__59_carry_n_3,p10__59_carry_n_4,p10__59_carry_n_5,p10__59_carry_n_6,p10__59_carry_n_7}),
        .DI({p10__86_carry_i_5_0,1'b0}),
        .O({\k10_r_reg[6] ,p10__59_carry_n_11,p10__59_carry_n_12,p10__59_carry_n_13,p10__59_carry_n_14,p10__59_carry_n_15}),
        .S(p10__86_carry_i_5_1));
  CARRY8 p10__59_carry__0
       (.CI(p10__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p10__59_carry__0_CO_UNCONNECTED[7:1],p10__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p10__86_carry__0_i_3}),
        .O({NLW_p10__59_carry__0_O_UNCONNECTED[7:2],p10__59_carry__0_n_14,\k10_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p10__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p10__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p10__86_carry_n_0,p10__86_carry_n_1,p10__86_carry_n_2,p10__86_carry_n_3,p10__86_carry_n_4,p10__86_carry_n_5,p10__86_carry_n_6,p10__86_carry_n_7}),
        .DI({p10__86_carry_i_1_n_0,p10__86_carry_i_2_n_0,p10__86_carry_i_3_n_0,p10__86_carry_i_4_n_0,p10__86_carry_i_5_n_0,p10__86_carry_i_6_n_0,p10__86_carry_i_7_n_0,p10__86_carry_i_8_n_0}),
        .O(p10[11:4]),
        .S({p10__86_carry_i_9_n_0,p10__86_carry_i_10_n_0,p10__86_carry_i_11_n_0,p10__86_carry_i_12_n_0,p10__86_carry_i_13_n_0,p10__86_carry_i_14_n_0,p10__86_carry_i_15_n_0,p10__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p10__86_carry__0
       (.CI(p10__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p10__86_carry__0_CO_UNCONNECTED[7:3],p10__86_carry__0_n_5,p10__86_carry__0_n_6,p10__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k10_r_reg[6]_0 ,sum_result__269_carry__0_i_5}),
        .O({NLW_p10__86_carry__0_O_UNCONNECTED[7:4],p10[15],p10__86_carry__0_i_5_0}),
        .S({1'b0,1'b0,1'b0,1'b0,p10__59_carry__0_n_14,sum_result__269_carry__0_i_5_0,p10__86_carry__0_i_4_n_0,p10__86_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h8778)) 
    p10__86_carry__0_i_4
       (.I0(\k10_r_reg[6] [1]),
        .I1(\k10_r_reg[4]_0 [1]),
        .I2(\k10_r_reg[6] [2]),
        .I3(\k10_r_reg[4] ),
        .O(p10__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p10__86_carry__0_i_5
       (.I0(\k10_r_reg[6] [0]),
        .I1(\k10_r_reg[4]_0 [0]),
        .I2(\k10_r_reg[6] [1]),
        .I3(\k10_r_reg[4]_0 [1]),
        .O(p10__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p10__86_carry_i_1
       (.I0(p10__0_carry__0_n_6),
        .I1(p10__30_carry_n_8),
        .I2(p10__59_carry_n_11),
        .O(p10__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p10__86_carry_i_10
       (.I0(p10__86_carry_i_2_n_0),
        .I1(p10__30_carry_n_8),
        .I2(p10__59_carry_n_11),
        .I3(p10__0_carry__0_n_6),
        .O(p10__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p10__86_carry_i_11
       (.I0(p10__0_carry__0_n_14),
        .I1(p10__30_carry_n_9),
        .I2(p10__59_carry_n_12),
        .I3(p10__86_carry_i_3_n_0),
        .O(p10__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p10__86_carry_i_12
       (.I0(p10__0_carry__0_n_15),
        .I1(p10__30_carry_n_10),
        .I2(p10__59_carry_n_13),
        .I3(p10__86_carry_i_4_n_0),
        .O(p10__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p10__86_carry_i_13
       (.I0(p10__0_carry_n_8),
        .I1(p10__30_carry_n_11),
        .I2(p10__59_carry_n_14),
        .I3(p10__86_carry_i_5_n_0),
        .O(p10__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p10__86_carry_i_14
       (.I0(p10__0_carry_n_9),
        .I1(p10__30_carry_n_12),
        .I2(p10__59_carry_n_15),
        .I3(p10__86_carry_i_6_n_0),
        .O(p10__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p10__86_carry_i_15
       (.I0(p10__0_carry_n_10),
        .I1(p10__30_carry_n_13),
        .I2(p10__30_carry_n_14),
        .I3(p10__0_carry_n_11),
        .O(p10__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p10__86_carry_i_16
       (.I0(p10__30_carry_n_15),
        .I1(p10__0_carry_n_12),
        .I2(p10__30_carry_n_14),
        .I3(p10__0_carry_n_11),
        .O(p10__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair23" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p10__86_carry_i_2
       (.I0(p10__0_carry__0_n_14),
        .I1(p10__30_carry_n_9),
        .I2(p10__59_carry_n_12),
        .O(p10__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p10__86_carry_i_3
       (.I0(p10__0_carry__0_n_15),
        .I1(p10__30_carry_n_10),
        .I2(p10__59_carry_n_13),
        .O(p10__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p10__86_carry_i_4
       (.I0(p10__0_carry_n_8),
        .I1(p10__30_carry_n_11),
        .I2(p10__59_carry_n_14),
        .O(p10__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p10__86_carry_i_5
       (.I0(p10__0_carry_n_9),
        .I1(p10__30_carry_n_12),
        .I2(p10__59_carry_n_15),
        .O(p10__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p10__86_carry_i_6
       (.I0(p10__0_carry_n_10),
        .I1(p10__30_carry_n_13),
        .O(p10__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p10__86_carry_i_7
       (.I0(p10__0_carry_n_11),
        .I1(p10__30_carry_n_14),
        .O(p10__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p10__86_carry_i_8
       (.I0(p10__0_carry_n_12),
        .I1(p10__30_carry_n_15),
        .O(p10__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p10__86_carry_i_9
       (.I0(p10__59_carry_n_11),
        .I1(p10__30_carry_n_8),
        .I2(p10__0_carry__0_n_6),
        .I3(\k10_r_reg[6] [0]),
        .I4(\k10_r_reg[4]_0 [0]),
        .O(p10__86_carry_i_9_n_0));
  CARRY8 p11__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p11__0_carry_n_0,p11__0_carry_n_1,p11__0_carry_n_2,p11__0_carry_n_3,p11__0_carry_n_4,p11__0_carry_n_5,p11__0_carry_n_6,p11__0_carry_n_7}),
        .DI({sum_result__209_carry_0,1'b0}),
        .O({p11__0_carry_n_8,p11__0_carry_n_9,p11__0_carry_n_10,p11__0_carry_n_11,p11__0_carry_n_12,p11[2:0]}),
        .S(sum_result__209_carry_1));
  CARRY8 p11__0_carry__0
       (.CI(p11__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p11__0_carry__0_CO_UNCONNECTED[7:2],p11__0_carry__0_n_6,p11__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p11__86_carry_i_3_0}),
        .O({NLW_p11__0_carry__0_O_UNCONNECTED[7:2],p11__0_carry__0_n_14,p11__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p11__86_carry_i_3_1}));
  CARRY8 p11__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p11__30_carry_n_0,p11__30_carry_n_1,p11__30_carry_n_2,p11__30_carry_n_3,p11__30_carry_n_4,p11__30_carry_n_5,p11__30_carry_n_6,p11__30_carry_n_7}),
        .DI({sum_result__209_carry_i_5_0,1'b0}),
        .O({p11__30_carry_n_8,p11__30_carry_n_9,p11__30_carry_n_10,p11__30_carry_n_11,p11__30_carry_n_12,p11__30_carry_n_13,p11__30_carry_n_14,p11__30_carry_n_15}),
        .S(sum_result__209_carry_i_5_1));
  CARRY8 p11__30_carry__0
       (.CI(p11__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p11__30_carry__0_CO_UNCONNECTED[7:2],\k11_r_reg[4] ,p11__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p11__86_carry__0_i_2}),
        .O({NLW_p11__30_carry__0_O_UNCONNECTED[7:2],\k11_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p11__86_carry__0_i_2_0}));
  CARRY8 p11__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p11__59_carry_n_0,p11__59_carry_n_1,p11__59_carry_n_2,p11__59_carry_n_3,p11__59_carry_n_4,p11__59_carry_n_5,p11__59_carry_n_6,p11__59_carry_n_7}),
        .DI({p11__86_carry_i_5_0,1'b0}),
        .O({\k11_r_reg[6] ,p11__59_carry_n_11,p11__59_carry_n_12,p11__59_carry_n_13,p11__59_carry_n_14,p11__59_carry_n_15}),
        .S(p11__86_carry_i_5_1));
  CARRY8 p11__59_carry__0
       (.CI(p11__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p11__59_carry__0_CO_UNCONNECTED[7:1],p11__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p11__86_carry__0_i_3}),
        .O({NLW_p11__59_carry__0_O_UNCONNECTED[7:2],p11__59_carry__0_n_14,\k11_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p11__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p11__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p11__86_carry_n_0,p11__86_carry_n_1,p11__86_carry_n_2,p11__86_carry_n_3,p11__86_carry_n_4,p11__86_carry_n_5,p11__86_carry_n_6,p11__86_carry_n_7}),
        .DI({p11__86_carry_i_1_n_0,p11__86_carry_i_2_n_0,p11__86_carry_i_3_n_0,p11__86_carry_i_4_n_0,p11__86_carry_i_5_n_0,p11__86_carry_i_6_n_0,p11__86_carry_i_7_n_0,p11__86_carry_i_8_n_0}),
        .O(p11[11:4]),
        .S({p11__86_carry_i_9_n_0,p11__86_carry_i_10_n_0,p11__86_carry_i_11_n_0,p11__86_carry_i_12_n_0,p11__86_carry_i_13_n_0,p11__86_carry_i_14_n_0,p11__86_carry_i_15_n_0,p11__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p11__86_carry__0
       (.CI(p11__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p11__86_carry__0_CO_UNCONNECTED[7:3],p11__86_carry__0_n_5,p11__86_carry__0_n_6,p11__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k11_r_reg[6]_0 ,sum_result__209_carry__0_i_5}),
        .O({NLW_p11__86_carry__0_O_UNCONNECTED[7:4],p11[15],p11__86_carry__0_i_5_0}),
        .S({1'b0,1'b0,1'b0,1'b0,p11__59_carry__0_n_14,sum_result__209_carry__0_i_5_0,p11__86_carry__0_i_4_n_0,p11__86_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h8778)) 
    p11__86_carry__0_i_4
       (.I0(\k11_r_reg[6] [1]),
        .I1(\k11_r_reg[4]_0 [1]),
        .I2(\k11_r_reg[6] [2]),
        .I3(\k11_r_reg[4] ),
        .O(p11__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p11__86_carry__0_i_5
       (.I0(\k11_r_reg[6] [0]),
        .I1(\k11_r_reg[4]_0 [0]),
        .I2(\k11_r_reg[6] [1]),
        .I3(\k11_r_reg[4]_0 [1]),
        .O(p11__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p11__86_carry_i_1
       (.I0(p11__0_carry__0_n_6),
        .I1(p11__30_carry_n_8),
        .I2(p11__59_carry_n_11),
        .O(p11__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p11__86_carry_i_10
       (.I0(p11__86_carry_i_2_n_0),
        .I1(p11__30_carry_n_8),
        .I2(p11__59_carry_n_11),
        .I3(p11__0_carry__0_n_6),
        .O(p11__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p11__86_carry_i_11
       (.I0(p11__0_carry__0_n_14),
        .I1(p11__30_carry_n_9),
        .I2(p11__59_carry_n_12),
        .I3(p11__86_carry_i_3_n_0),
        .O(p11__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p11__86_carry_i_12
       (.I0(p11__0_carry__0_n_15),
        .I1(p11__30_carry_n_10),
        .I2(p11__59_carry_n_13),
        .I3(p11__86_carry_i_4_n_0),
        .O(p11__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p11__86_carry_i_13
       (.I0(p11__0_carry_n_8),
        .I1(p11__30_carry_n_11),
        .I2(p11__59_carry_n_14),
        .I3(p11__86_carry_i_5_n_0),
        .O(p11__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p11__86_carry_i_14
       (.I0(p11__0_carry_n_9),
        .I1(p11__30_carry_n_12),
        .I2(p11__59_carry_n_15),
        .I3(p11__86_carry_i_6_n_0),
        .O(p11__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p11__86_carry_i_15
       (.I0(p11__0_carry_n_10),
        .I1(p11__30_carry_n_13),
        .I2(p11__30_carry_n_14),
        .I3(p11__0_carry_n_11),
        .O(p11__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p11__86_carry_i_16
       (.I0(p11__30_carry_n_15),
        .I1(p11__0_carry_n_12),
        .I2(p11__30_carry_n_14),
        .I3(p11__0_carry_n_11),
        .O(p11__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p11__86_carry_i_2
       (.I0(p11__0_carry__0_n_14),
        .I1(p11__30_carry_n_9),
        .I2(p11__59_carry_n_12),
        .O(p11__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p11__86_carry_i_3
       (.I0(p11__0_carry__0_n_15),
        .I1(p11__30_carry_n_10),
        .I2(p11__59_carry_n_13),
        .O(p11__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p11__86_carry_i_4
       (.I0(p11__0_carry_n_8),
        .I1(p11__30_carry_n_11),
        .I2(p11__59_carry_n_14),
        .O(p11__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p11__86_carry_i_5
       (.I0(p11__0_carry_n_9),
        .I1(p11__30_carry_n_12),
        .I2(p11__59_carry_n_15),
        .O(p11__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p11__86_carry_i_6
       (.I0(p11__0_carry_n_10),
        .I1(p11__30_carry_n_13),
        .O(p11__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p11__86_carry_i_7
       (.I0(p11__0_carry_n_11),
        .I1(p11__30_carry_n_14),
        .O(p11__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p11__86_carry_i_8
       (.I0(p11__0_carry_n_12),
        .I1(p11__30_carry_n_15),
        .O(p11__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p11__86_carry_i_9
       (.I0(p11__59_carry_n_11),
        .I1(p11__30_carry_n_8),
        .I2(p11__0_carry__0_n_6),
        .I3(\k11_r_reg[6] [0]),
        .I4(\k11_r_reg[4]_0 [0]),
        .O(p11__86_carry_i_9_n_0));
  CARRY8 p12__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p12__0_carry_n_0,p12__0_carry_n_1,p12__0_carry_n_2,p12__0_carry_n_3,p12__0_carry_n_4,p12__0_carry_n_5,p12__0_carry_n_6,p12__0_carry_n_7}),
        .DI({sum_result__152_carry_0,1'b0}),
        .O({p12__0_carry_n_8,p12__0_carry_n_9,p12__0_carry_n_10,p12__0_carry_n_11,p12__0_carry_n_12,p12[2:0]}),
        .S(sum_result__152_carry_1));
  CARRY8 p12__0_carry__0
       (.CI(p12__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p12__0_carry__0_CO_UNCONNECTED[7:2],p12__0_carry__0_n_6,p12__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p12__86_carry_i_3_0}),
        .O({NLW_p12__0_carry__0_O_UNCONNECTED[7:2],p12__0_carry__0_n_14,p12__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p12__86_carry_i_3_1}));
  CARRY8 p12__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p12__30_carry_n_0,p12__30_carry_n_1,p12__30_carry_n_2,p12__30_carry_n_3,p12__30_carry_n_4,p12__30_carry_n_5,p12__30_carry_n_6,p12__30_carry_n_7}),
        .DI({sum_result__152_carry_i_5_0,1'b0}),
        .O({p12__30_carry_n_8,p12__30_carry_n_9,p12__30_carry_n_10,p12__30_carry_n_11,p12__30_carry_n_12,p12__30_carry_n_13,p12__30_carry_n_14,p12__30_carry_n_15}),
        .S(sum_result__152_carry_i_5_1));
  CARRY8 p12__30_carry__0
       (.CI(p12__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p12__30_carry__0_CO_UNCONNECTED[7:2],\k12_r_reg[4] ,p12__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p12__86_carry__0_i_2}),
        .O({NLW_p12__30_carry__0_O_UNCONNECTED[7:2],\k12_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p12__86_carry__0_i_2_0}));
  CARRY8 p12__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p12__59_carry_n_0,p12__59_carry_n_1,p12__59_carry_n_2,p12__59_carry_n_3,p12__59_carry_n_4,p12__59_carry_n_5,p12__59_carry_n_6,p12__59_carry_n_7}),
        .DI({p12__86_carry_i_5_0,1'b0}),
        .O({\k12_r_reg[6] ,p12__59_carry_n_11,p12__59_carry_n_12,p12__59_carry_n_13,p12__59_carry_n_14,p12__59_carry_n_15}),
        .S(p12__86_carry_i_5_1));
  CARRY8 p12__59_carry__0
       (.CI(p12__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p12__59_carry__0_CO_UNCONNECTED[7:1],p12__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p12__86_carry__0_i_3}),
        .O({NLW_p12__59_carry__0_O_UNCONNECTED[7:2],p12__59_carry__0_n_14,\k12_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p12__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p12__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p12__86_carry_n_0,p12__86_carry_n_1,p12__86_carry_n_2,p12__86_carry_n_3,p12__86_carry_n_4,p12__86_carry_n_5,p12__86_carry_n_6,p12__86_carry_n_7}),
        .DI({p12__86_carry_i_1_n_0,p12__86_carry_i_2_n_0,p12__86_carry_i_3_n_0,p12__86_carry_i_4_n_0,p12__86_carry_i_5_n_0,p12__86_carry_i_6_n_0,p12__86_carry_i_7_n_0,p12__86_carry_i_8_n_0}),
        .O(p12[11:4]),
        .S({p12__86_carry_i_9_n_0,p12__86_carry_i_10_n_0,p12__86_carry_i_11_n_0,p12__86_carry_i_12_n_0,p12__86_carry_i_13_n_0,p12__86_carry_i_14_n_0,p12__86_carry_i_15_n_0,p12__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p12__86_carry__0
       (.CI(p12__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p12__86_carry__0_CO_UNCONNECTED[7:3],p12__86_carry__0_n_5,p12__86_carry__0_n_6,p12__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k12_r_reg[6]_0 ,sum_result__152_carry__0_i_5}),
        .O({NLW_p12__86_carry__0_O_UNCONNECTED[7:4],p12[15],p12__86_carry__0_i_5_0}),
        .S({1'b0,1'b0,1'b0,1'b0,p12__59_carry__0_n_14,sum_result__152_carry__0_i_5_0,p12__86_carry__0_i_4_n_0,p12__86_carry__0_i_5_n_0}));
  LUT4 #(
    .INIT(16'h8778)) 
    p12__86_carry__0_i_4
       (.I0(\k12_r_reg[6] [1]),
        .I1(\k12_r_reg[4]_0 [1]),
        .I2(\k12_r_reg[6] [2]),
        .I3(\k12_r_reg[4] ),
        .O(p12__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p12__86_carry__0_i_5
       (.I0(\k12_r_reg[6] [0]),
        .I1(\k12_r_reg[4]_0 [0]),
        .I2(\k12_r_reg[6] [1]),
        .I3(\k12_r_reg[4]_0 [1]),
        .O(p12__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p12__86_carry_i_1
       (.I0(p12__0_carry__0_n_6),
        .I1(p12__59_carry_n_11),
        .I2(p12__30_carry_n_8),
        .O(p12__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p12__86_carry_i_10
       (.I0(p12__86_carry_i_2_n_0),
        .I1(p12__30_carry_n_8),
        .I2(p12__59_carry_n_11),
        .I3(p12__0_carry__0_n_6),
        .O(p12__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p12__86_carry_i_11
       (.I0(p12__0_carry__0_n_14),
        .I1(p12__59_carry_n_12),
        .I2(p12__30_carry_n_9),
        .I3(p12__86_carry_i_3_n_0),
        .O(p12__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p12__86_carry_i_12
       (.I0(p12__0_carry__0_n_15),
        .I1(p12__59_carry_n_13),
        .I2(p12__30_carry_n_10),
        .I3(p12__86_carry_i_4_n_0),
        .O(p12__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p12__86_carry_i_13
       (.I0(p12__0_carry_n_8),
        .I1(p12__59_carry_n_14),
        .I2(p12__30_carry_n_11),
        .I3(p12__86_carry_i_5_n_0),
        .O(p12__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p12__86_carry_i_14
       (.I0(p12__0_carry_n_9),
        .I1(p12__59_carry_n_15),
        .I2(p12__30_carry_n_12),
        .I3(p12__86_carry_i_6_n_0),
        .O(p12__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p12__86_carry_i_15
       (.I0(p12__0_carry_n_10),
        .I1(p12__30_carry_n_13),
        .I2(p12__30_carry_n_14),
        .I3(p12__0_carry_n_11),
        .O(p12__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p12__86_carry_i_16
       (.I0(p12__30_carry_n_15),
        .I1(p12__0_carry_n_12),
        .I2(p12__30_carry_n_14),
        .I3(p12__0_carry_n_11),
        .O(p12__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p12__86_carry_i_2
       (.I0(p12__0_carry__0_n_14),
        .I1(p12__59_carry_n_12),
        .I2(p12__30_carry_n_9),
        .O(p12__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p12__86_carry_i_3
       (.I0(p12__0_carry__0_n_15),
        .I1(p12__59_carry_n_13),
        .I2(p12__30_carry_n_10),
        .O(p12__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p12__86_carry_i_4
       (.I0(p12__0_carry_n_8),
        .I1(p12__59_carry_n_14),
        .I2(p12__30_carry_n_11),
        .O(p12__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p12__86_carry_i_5
       (.I0(p12__0_carry_n_9),
        .I1(p12__59_carry_n_15),
        .I2(p12__30_carry_n_12),
        .O(p12__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p12__86_carry_i_6
       (.I0(p12__0_carry_n_10),
        .I1(p12__30_carry_n_13),
        .O(p12__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p12__86_carry_i_7
       (.I0(p12__0_carry_n_11),
        .I1(p12__30_carry_n_14),
        .O(p12__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p12__86_carry_i_8
       (.I0(p12__0_carry_n_12),
        .I1(p12__30_carry_n_15),
        .O(p12__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p12__86_carry_i_9
       (.I0(p12__30_carry_n_8),
        .I1(p12__59_carry_n_11),
        .I2(p12__0_carry__0_n_6),
        .I3(\k12_r_reg[6] [0]),
        .I4(\k12_r_reg[4]_0 [0]),
        .O(p12__86_carry_i_9_n_0));
  CARRY8 p20__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p20__0_carry_n_0,p20__0_carry_n_1,p20__0_carry_n_2,p20__0_carry_n_3,p20__0_carry_n_4,p20__0_carry_n_5,p20__0_carry_n_6,p20__0_carry_n_7}),
        .DI({sum_result__98_carry_0,1'b0}),
        .O({p20__0_carry_n_8,p20__0_carry_n_9,p20__0_carry_n_10,p20__0_carry_n_11,p20__0_carry_n_12,p20[2:0]}),
        .S(sum_result__98_carry_1));
  CARRY8 p20__0_carry__0
       (.CI(p20__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p20__0_carry__0_CO_UNCONNECTED[7:2],p20__0_carry__0_n_6,p20__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p20__86_carry_i_3_0}),
        .O({NLW_p20__0_carry__0_O_UNCONNECTED[7:2],p20__0_carry__0_n_14,p20__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p20__86_carry_i_3_1}));
  CARRY8 p20__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p20__30_carry_n_0,p20__30_carry_n_1,p20__30_carry_n_2,p20__30_carry_n_3,p20__30_carry_n_4,p20__30_carry_n_5,p20__30_carry_n_6,p20__30_carry_n_7}),
        .DI({sum_result__98_carry_i_5_0,1'b0}),
        .O({p20__30_carry_n_8,p20__30_carry_n_9,p20__30_carry_n_10,p20__30_carry_n_11,p20__30_carry_n_12,p20__30_carry_n_13,p20__30_carry_n_14,p20__30_carry_n_15}),
        .S(sum_result__98_carry_i_5_1));
  CARRY8 p20__30_carry__0
       (.CI(p20__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p20__30_carry__0_CO_UNCONNECTED[7:2],\k20_r_reg[4] ,p20__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p20__86_carry__0_i_5_0}),
        .O({NLW_p20__30_carry__0_O_UNCONNECTED[7:2],\k20_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p20__86_carry__0_i_5_1}));
  CARRY8 p20__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p20__59_carry_n_0,p20__59_carry_n_1,p20__59_carry_n_2,p20__59_carry_n_3,p20__59_carry_n_4,p20__59_carry_n_5,p20__59_carry_n_6,p20__59_carry_n_7}),
        .DI({p20__86_carry_i_5_0,1'b0}),
        .O({\k20_r_reg[6] ,p20__59_carry_n_11,p20__59_carry_n_12,p20__59_carry_n_13,p20__59_carry_n_14,p20__59_carry_n_15}),
        .S(p20__86_carry_i_5_1));
  CARRY8 p20__59_carry__0
       (.CI(p20__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p20__59_carry__0_CO_UNCONNECTED[7:1],p20__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p20__86_carry__0_i_3}),
        .O({NLW_p20__59_carry__0_O_UNCONNECTED[7:2],p20__59_carry__0_n_14,\k20_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p20__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p20__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p20__86_carry_n_0,p20__86_carry_n_1,p20__86_carry_n_2,p20__86_carry_n_3,p20__86_carry_n_4,p20__86_carry_n_5,p20__86_carry_n_6,p20__86_carry_n_7}),
        .DI({p20__86_carry_i_1_n_0,p20__86_carry_i_2_n_0,p20__86_carry_i_3_n_0,p20__86_carry_i_4_n_0,p20__86_carry_i_5_n_0,p20__86_carry_i_6_n_0,p20__86_carry_i_7_n_0,p20__86_carry_i_8_n_0}),
        .O(p20[11:4]),
        .S({p20__86_carry_i_9_n_0,p20__86_carry_i_10_n_0,p20__86_carry_i_11_n_0,p20__86_carry_i_12_n_0,p20__86_carry_i_13_n_0,p20__86_carry_i_14_n_0,p20__86_carry_i_15_n_0,p20__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p20__86_carry__0
       (.CI(p20__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p20__86_carry__0_CO_UNCONNECTED[7:3],p20__86_carry__0_n_5,p20__86_carry__0_n_6,p20__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k20_r_reg[6]_0 ,p20__86_carry__0_i_1_n_0,p20__86_carry__0_i_2_n_0}),
        .O({NLW_p20__86_carry__0_O_UNCONNECTED[7:4],p20[15],p20__86_carry__0_i_5}),
        .S({1'b0,1'b0,1'b0,1'b0,p20__59_carry__0_n_14,sum_result__98_carry__0_i_5}));
  LUT2 #(
    .INIT(4'h8)) 
    p20__86_carry__0_i_1
       (.I0(\k20_r_reg[6] [1]),
        .I1(\k20_r_reg[4]_0 [1]),
        .O(p20__86_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p20__86_carry__0_i_2
       (.I0(\k20_r_reg[6] [0]),
        .I1(\k20_r_reg[4]_0 [0]),
        .O(p20__86_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p20__86_carry_i_1
       (.I0(p20__30_carry_n_8),
        .I1(p20__0_carry__0_n_6),
        .I2(p20__59_carry_n_11),
        .O(p20__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p20__86_carry_i_10
       (.I0(p20__86_carry_i_2_n_0),
        .I1(p20__30_carry_n_8),
        .I2(p20__59_carry_n_11),
        .I3(p20__0_carry__0_n_6),
        .O(p20__86_carry_i_10_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p20__86_carry_i_11
       (.I0(p20__30_carry_n_9),
        .I1(p20__0_carry__0_n_14),
        .I2(p20__59_carry_n_12),
        .I3(p20__86_carry_i_3_n_0),
        .O(p20__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p20__86_carry_i_12
       (.I0(p20__30_carry_n_10),
        .I1(p20__0_carry__0_n_15),
        .I2(p20__59_carry_n_13),
        .I3(p20__86_carry_i_4_n_0),
        .O(p20__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p20__86_carry_i_13
       (.I0(p20__30_carry_n_11),
        .I1(p20__0_carry_n_8),
        .I2(p20__59_carry_n_14),
        .I3(p20__86_carry_i_5_n_0),
        .O(p20__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p20__86_carry_i_14
       (.I0(p20__30_carry_n_12),
        .I1(p20__0_carry_n_9),
        .I2(p20__59_carry_n_15),
        .I3(p20__86_carry_i_6_n_0),
        .O(p20__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p20__86_carry_i_15
       (.I0(p20__30_carry_n_13),
        .I1(p20__0_carry_n_10),
        .I2(p20__0_carry_n_11),
        .I3(p20__30_carry_n_14),
        .O(p20__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p20__86_carry_i_16
       (.I0(p20__0_carry_n_12),
        .I1(p20__30_carry_n_15),
        .I2(p20__30_carry_n_14),
        .I3(p20__0_carry_n_11),
        .O(p20__86_carry_i_16_n_0));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p20__86_carry_i_2
       (.I0(p20__30_carry_n_9),
        .I1(p20__0_carry__0_n_14),
        .I2(p20__59_carry_n_12),
        .O(p20__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p20__86_carry_i_3
       (.I0(p20__30_carry_n_10),
        .I1(p20__0_carry__0_n_15),
        .I2(p20__59_carry_n_13),
        .O(p20__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p20__86_carry_i_4
       (.I0(p20__30_carry_n_11),
        .I1(p20__0_carry_n_8),
        .I2(p20__59_carry_n_14),
        .O(p20__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p20__86_carry_i_5
       (.I0(p20__30_carry_n_12),
        .I1(p20__0_carry_n_9),
        .I2(p20__59_carry_n_15),
        .O(p20__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p20__86_carry_i_6
       (.I0(p20__30_carry_n_13),
        .I1(p20__0_carry_n_10),
        .O(p20__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p20__86_carry_i_7
       (.I0(p20__30_carry_n_14),
        .I1(p20__0_carry_n_11),
        .O(p20__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p20__86_carry_i_8
       (.I0(p20__30_carry_n_15),
        .I1(p20__0_carry_n_12),
        .O(p20__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p20__86_carry_i_9
       (.I0(p20__59_carry_n_11),
        .I1(p20__0_carry__0_n_6),
        .I2(p20__30_carry_n_8),
        .I3(\k20_r_reg[6] [0]),
        .I4(\k20_r_reg[4]_0 [0]),
        .O(p20__86_carry_i_9_n_0));
  CARRY8 p21__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p21__0_carry_n_0,p21__0_carry_n_1,p21__0_carry_n_2,p21__0_carry_n_3,p21__0_carry_n_4,p21__0_carry_n_5,p21__0_carry_n_6,p21__0_carry_n_7}),
        .DI({sum_result__47_carry_0,1'b0}),
        .O({p21__0_carry_n_8,p21__0_carry_n_9,p21__0_carry_n_10,p21__0_carry_n_11,p21__0_carry_n_12,p21[2:0]}),
        .S(sum_result__47_carry_1));
  CARRY8 p21__0_carry__0
       (.CI(p21__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p21__0_carry__0_CO_UNCONNECTED[7:2],p21__0_carry__0_n_6,p21__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p21__86_carry_i_3_0}),
        .O({NLW_p21__0_carry__0_O_UNCONNECTED[7:2],p21__0_carry__0_n_14,p21__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p21__86_carry_i_3_1}));
  CARRY8 p21__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p21__30_carry_n_0,p21__30_carry_n_1,p21__30_carry_n_2,p21__30_carry_n_3,p21__30_carry_n_4,p21__30_carry_n_5,p21__30_carry_n_6,p21__30_carry_n_7}),
        .DI({sum_result__47_carry_i_5_0,1'b0}),
        .O({p21__30_carry_n_8,p21__30_carry_n_9,p21__30_carry_n_10,p21__30_carry_n_11,p21__30_carry_n_12,p21__30_carry_n_13,p21__30_carry_n_14,p21__30_carry_n_15}),
        .S(sum_result__47_carry_i_5_1));
  CARRY8 p21__30_carry__0
       (.CI(p21__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p21__30_carry__0_CO_UNCONNECTED[7:2],\k21_r_reg[4] ,p21__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p21__86_carry__0_i_5_0}),
        .O({NLW_p21__30_carry__0_O_UNCONNECTED[7:2],\k21_r_reg[4]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p21__86_carry__0_i_5_1}));
  CARRY8 p21__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p21__59_carry_n_0,p21__59_carry_n_1,p21__59_carry_n_2,p21__59_carry_n_3,p21__59_carry_n_4,p21__59_carry_n_5,p21__59_carry_n_6,p21__59_carry_n_7}),
        .DI({p21__86_carry_i_5_0,1'b0}),
        .O({\k21_r_reg[6] ,p21__59_carry_n_11,p21__59_carry_n_12,p21__59_carry_n_13,p21__59_carry_n_14,p21__59_carry_n_15}),
        .S(p21__86_carry_i_5_1));
  CARRY8 p21__59_carry__0
       (.CI(p21__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p21__59_carry__0_CO_UNCONNECTED[7:1],p21__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p21__86_carry__0_i_3}),
        .O({NLW_p21__59_carry__0_O_UNCONNECTED[7:2],p21__59_carry__0_n_14,\k21_r_reg[6]_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p21__86_carry__0_i_3_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p21__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p21__86_carry_n_0,p21__86_carry_n_1,p21__86_carry_n_2,p21__86_carry_n_3,p21__86_carry_n_4,p21__86_carry_n_5,p21__86_carry_n_6,p21__86_carry_n_7}),
        .DI({p21__86_carry_i_1_n_0,p21__86_carry_i_2_n_0,p21__86_carry_i_3_n_0,p21__86_carry_i_4_n_0,p21__86_carry_i_5_n_0,p21__86_carry_i_6_n_0,p21__86_carry_i_7_n_0,p21__86_carry_i_8_n_0}),
        .O(p21[11:4]),
        .S({p21__86_carry_i_9_n_0,p21__86_carry_i_10_n_0,p21__86_carry_i_11_n_0,p21__86_carry_i_12_n_0,p21__86_carry_i_13_n_0,p21__86_carry_i_14_n_0,p21__86_carry_i_15_n_0,p21__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p21__86_carry__0
       (.CI(p21__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p21__86_carry__0_CO_UNCONNECTED[7:3],p21__86_carry__0_n_5,p21__86_carry__0_n_6,p21__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\k21_r_reg[6]_0 ,p21__86_carry__0_i_1_n_0,p21__86_carry__0_i_2_n_0}),
        .O({NLW_p21__86_carry__0_O_UNCONNECTED[7:4],p21[15],p21__86_carry__0_i_5}),
        .S({1'b0,1'b0,1'b0,1'b0,p21__59_carry__0_n_14,sum_result__47_carry__0_i_5}));
  LUT2 #(
    .INIT(4'h8)) 
    p21__86_carry__0_i_1
       (.I0(\k21_r_reg[6] [1]),
        .I1(\k21_r_reg[4]_0 [1]),
        .O(p21__86_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p21__86_carry__0_i_2
       (.I0(\k21_r_reg[6] [0]),
        .I1(\k21_r_reg[4]_0 [0]),
        .O(p21__86_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p21__86_carry_i_1
       (.I0(p21__30_carry_n_8),
        .I1(p21__0_carry__0_n_6),
        .I2(p21__59_carry_n_11),
        .O(p21__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p21__86_carry_i_10
       (.I0(p21__86_carry_i_2_n_0),
        .I1(p21__30_carry_n_8),
        .I2(p21__59_carry_n_11),
        .I3(p21__0_carry__0_n_6),
        .O(p21__86_carry_i_10_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p21__86_carry_i_11
       (.I0(p21__30_carry_n_9),
        .I1(p21__0_carry__0_n_14),
        .I2(p21__59_carry_n_12),
        .I3(p21__86_carry_i_3_n_0),
        .O(p21__86_carry_i_11_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p21__86_carry_i_12
       (.I0(p21__30_carry_n_10),
        .I1(p21__0_carry__0_n_15),
        .I2(p21__59_carry_n_13),
        .I3(p21__86_carry_i_4_n_0),
        .O(p21__86_carry_i_12_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p21__86_carry_i_13
       (.I0(p21__30_carry_n_11),
        .I1(p21__0_carry_n_8),
        .I2(p21__59_carry_n_14),
        .I3(p21__86_carry_i_5_n_0),
        .O(p21__86_carry_i_13_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    p21__86_carry_i_14
       (.I0(p21__30_carry_n_12),
        .I1(p21__0_carry_n_9),
        .I2(p21__59_carry_n_15),
        .I3(p21__86_carry_i_6_n_0),
        .O(p21__86_carry_i_14_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    p21__86_carry_i_15
       (.I0(p21__30_carry_n_13),
        .I1(p21__0_carry_n_10),
        .I2(p21__0_carry_n_11),
        .I3(p21__30_carry_n_14),
        .O(p21__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p21__86_carry_i_16
       (.I0(p21__0_carry_n_12),
        .I1(p21__30_carry_n_15),
        .I2(p21__30_carry_n_14),
        .I3(p21__0_carry_n_11),
        .O(p21__86_carry_i_16_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p21__86_carry_i_2
       (.I0(p21__30_carry_n_9),
        .I1(p21__0_carry__0_n_14),
        .I2(p21__59_carry_n_12),
        .O(p21__86_carry_i_2_n_0));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p21__86_carry_i_3
       (.I0(p21__30_carry_n_10),
        .I1(p21__0_carry__0_n_15),
        .I2(p21__59_carry_n_13),
        .O(p21__86_carry_i_3_n_0));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p21__86_carry_i_4
       (.I0(p21__30_carry_n_11),
        .I1(p21__0_carry_n_8),
        .I2(p21__59_carry_n_14),
        .O(p21__86_carry_i_4_n_0));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    p21__86_carry_i_5
       (.I0(p21__30_carry_n_12),
        .I1(p21__0_carry_n_9),
        .I2(p21__59_carry_n_15),
        .O(p21__86_carry_i_5_n_0));
  (* HLUTNM = "lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p21__86_carry_i_6
       (.I0(p21__30_carry_n_13),
        .I1(p21__0_carry_n_10),
        .O(p21__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p21__86_carry_i_7
       (.I0(p21__30_carry_n_14),
        .I1(p21__0_carry_n_11),
        .O(p21__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p21__86_carry_i_8
       (.I0(p21__30_carry_n_15),
        .I1(p21__0_carry_n_12),
        .O(p21__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p21__86_carry_i_9
       (.I0(p21__59_carry_n_11),
        .I1(p21__0_carry__0_n_6),
        .I2(p21__30_carry_n_8),
        .I3(\k21_r_reg[6] [0]),
        .I4(\k21_r_reg[4]_0 [0]),
        .O(p21__86_carry_i_9_n_0));
  CARRY8 p22__0_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p22__0_carry_n_0,p22__0_carry_n_1,p22__0_carry_n_2,p22__0_carry_n_3,p22__0_carry_n_4,p22__0_carry_n_5,p22__0_carry_n_6,p22__0_carry_n_7}),
        .DI({p22__0_carry_i_1_n_0,p22__0_carry_i_2_n_0,p22__0_carry_i_3_n_0,p22__0_carry_i_4_n_0,p22__0_carry_i_5_n_0,p22__0_carry_i_6_n_0,p22__0_carry_i_7_n_0,1'b0}),
        .O({p22__0_carry_n_8,p22__0_carry_n_9,p22__0_carry_n_10,p22__0_carry_n_11,p22__0_carry_n_12,p22[2:0]}),
        .S({p22__0_carry_i_8_n_0,p22__0_carry_i_9_n_0,p22__0_carry_i_10_n_0,p22__0_carry_i_11_n_0,p22__0_carry_i_12_n_0,p22__0_carry_i_13_n_0,p22__0_carry_i_14_n_0,p22__0_carry_i_15_n_0}));
  CARRY8 p22__0_carry__0
       (.CI(p22__0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p22__0_carry__0_CO_UNCONNECTED[7:2],p22__0_carry__0_n_6,p22__0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p22__0_carry__0_i_1_n_0,p22__0_carry__0_i_2_n_0}),
        .O({NLW_p22__0_carry__0_O_UNCONNECTED[7:2],p22__0_carry__0_n_14,p22__0_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p22__0_carry__0_i_3_n_0,p22__0_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'h7000)) 
    p22__0_carry__0_i_1
       (.I0(Q[1]),
        .I1(s_axis_tdata[7]),
        .I2(Q[2]),
        .I3(s_axis_tdata[6]),
        .O(p22__0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p22__0_carry__0_i_2
       (.I0(s_axis_tdata[5]),
        .I1(Q[2]),
        .I2(s_axis_tdata[7]),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(s_axis_tdata[6]),
        .O(p22__0_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p22__0_carry__0_i_3
       (.I0(s_axis_tdata[6]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(s_axis_tdata[7]),
        .O(p22__0_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p22__0_carry__0_i_4
       (.I0(Q[0]),
        .I1(s_axis_tdata[5]),
        .I2(s_axis_tdata[6]),
        .I3(Q[2]),
        .I4(s_axis_tdata[7]),
        .I5(Q[1]),
        .O(p22__0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p22__0_carry_i_1
       (.I0(s_axis_tdata[5]),
        .I1(s_axis_tdata[4]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(s_axis_tdata[6]),
        .O(p22__0_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p22__0_carry_i_10
       (.I0(Q[1]),
        .I1(s_axis_tdata[3]),
        .I2(p22__0_carry_i_18_n_0),
        .I3(Q[2]),
        .I4(s_axis_tdata[2]),
        .I5(p22__0_carry_i_19_n_0),
        .O(p22__0_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p22__0_carry_i_11
       (.I0(p22__0_carry_i_4_n_0),
        .I1(s_axis_tdata[3]),
        .I2(Q[1]),
        .I3(s_axis_tdata[2]),
        .I4(Q[2]),
        .I5(p22__0_carry_i_18_n_0),
        .O(p22__0_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p22__0_carry_i_12
       (.I0(s_axis_tdata[2]),
        .I1(p22__0_carry_i_20_n_0),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(s_axis_tdata[0]),
        .I5(s_axis_tdata[1]),
        .O(p22__0_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p22__0_carry_i_13
       (.I0(s_axis_tdata[0]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(s_axis_tdata[1]),
        .I4(Q[0]),
        .I5(s_axis_tdata[2]),
        .O(p22__0_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    p22__0_carry_i_14
       (.I0(s_axis_tdata[1]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(s_axis_tdata[0]),
        .O(p22__0_carry_i_14_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__0_carry_i_15
       (.I0(s_axis_tdata[0]),
        .I1(Q[0]),
        .O(p22__0_carry_i_15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__0_carry_i_16
       (.I0(s_axis_tdata[5]),
        .I1(Q[2]),
        .O(p22__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p22__0_carry_i_17
       (.I0(s_axis_tdata[5]),
        .I1(Q[1]),
        .O(p22__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__0_carry_i_18
       (.I0(s_axis_tdata[4]),
        .I1(Q[0]),
        .O(p22__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p22__0_carry_i_19
       (.I0(s_axis_tdata[5]),
        .I1(Q[0]),
        .I2(s_axis_tdata[3]),
        .I3(Q[2]),
        .I4(s_axis_tdata[4]),
        .I5(Q[1]),
        .O(p22__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p22__0_carry_i_2
       (.I0(s_axis_tdata[4]),
        .I1(s_axis_tdata[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(s_axis_tdata[5]),
        .I5(Q[0]),
        .O(p22__0_carry_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__0_carry_i_20
       (.I0(s_axis_tdata[3]),
        .I1(Q[0]),
        .O(p22__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p22__0_carry_i_3
       (.I0(s_axis_tdata[2]),
        .I1(Q[2]),
        .I2(s_axis_tdata[4]),
        .I3(Q[0]),
        .I4(s_axis_tdata[3]),
        .I5(Q[1]),
        .O(p22__0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p22__0_carry_i_4
       (.I0(s_axis_tdata[1]),
        .I1(Q[2]),
        .I2(s_axis_tdata[3]),
        .I3(Q[0]),
        .I4(s_axis_tdata[2]),
        .I5(Q[1]),
        .O(p22__0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p22__0_carry_i_5
       (.I0(s_axis_tdata[2]),
        .I1(Q[1]),
        .I2(s_axis_tdata[1]),
        .I3(Q[2]),
        .I4(s_axis_tdata[3]),
        .I5(Q[0]),
        .O(p22__0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    p22__0_carry_i_6
       (.I0(s_axis_tdata[1]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(s_axis_tdata[0]),
        .O(p22__0_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__0_carry_i_7
       (.I0(Q[0]),
        .I1(s_axis_tdata[1]),
        .O(p22__0_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p22__0_carry_i_8
       (.I0(p22__0_carry_i_1_n_0),
        .I1(Q[1]),
        .I2(s_axis_tdata[6]),
        .I3(p22__0_carry_i_16_n_0),
        .I4(s_axis_tdata[7]),
        .I5(Q[0]),
        .O(p22__0_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p22__0_carry_i_9
       (.I0(p22__0_carry_i_2_n_0),
        .I1(p22__0_carry_i_17_n_0),
        .I2(Q[2]),
        .I3(s_axis_tdata[4]),
        .I4(s_axis_tdata[6]),
        .I5(Q[0]),
        .O(p22__0_carry_i_9_n_0));
  CARRY8 p22__30_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p22__30_carry_n_0,p22__30_carry_n_1,p22__30_carry_n_2,p22__30_carry_n_3,p22__30_carry_n_4,p22__30_carry_n_5,p22__30_carry_n_6,p22__30_carry_n_7}),
        .DI({p22__30_carry_i_1_n_0,p22__30_carry_i_2_n_0,p22__30_carry_i_3_n_0,p22__30_carry_i_4_n_0,p22__30_carry_i_5_n_0,p22__30_carry_i_6_n_0,p22__30_carry_i_7_n_0,1'b0}),
        .O({p22__30_carry_n_8,p22__30_carry_n_9,p22__30_carry_n_10,p22__30_carry_n_11,p22__30_carry_n_12,p22__30_carry_n_13,p22__30_carry_n_14,p22__30_carry_n_15}),
        .S({p22__30_carry_i_8_n_0,p22__30_carry_i_9_n_0,p22__30_carry_i_10_n_0,p22__30_carry_i_11_n_0,p22__30_carry_i_12_n_0,p22__30_carry_i_13_n_0,p22__30_carry_i_14_n_0,p22__30_carry_i_15_n_0}));
  CARRY8 p22__30_carry__0
       (.CI(p22__30_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p22__30_carry__0_CO_UNCONNECTED[7:2],p22__30_carry__0_n_6,p22__30_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p22__30_carry__0_i_1_n_0,p22__30_carry__0_i_2_n_0}),
        .O({NLW_p22__30_carry__0_O_UNCONNECTED[7:2],p22__30_carry__0_n_14,p22__30_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p22__30_carry__0_i_3_n_0,p22__30_carry__0_i_4_n_0}));
  LUT4 #(
    .INIT(16'h7000)) 
    p22__30_carry__0_i_1
       (.I0(Q[4]),
        .I1(s_axis_tdata[7]),
        .I2(Q[5]),
        .I3(s_axis_tdata[6]),
        .O(p22__30_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p22__30_carry__0_i_2
       (.I0(s_axis_tdata[5]),
        .I1(Q[5]),
        .I2(s_axis_tdata[7]),
        .I3(Q[3]),
        .I4(Q[4]),
        .I5(s_axis_tdata[6]),
        .O(p22__30_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p22__30_carry__0_i_3
       (.I0(s_axis_tdata[6]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(s_axis_tdata[7]),
        .O(p22__30_carry__0_i_3_n_0));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p22__30_carry__0_i_4
       (.I0(Q[3]),
        .I1(s_axis_tdata[5]),
        .I2(s_axis_tdata[6]),
        .I3(Q[5]),
        .I4(s_axis_tdata[7]),
        .I5(Q[4]),
        .O(p22__30_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p22__30_carry_i_1
       (.I0(s_axis_tdata[5]),
        .I1(s_axis_tdata[4]),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(Q[3]),
        .I5(s_axis_tdata[6]),
        .O(p22__30_carry_i_1_n_0));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p22__30_carry_i_10
       (.I0(Q[4]),
        .I1(s_axis_tdata[3]),
        .I2(p22__30_carry_i_18_n_0),
        .I3(Q[5]),
        .I4(s_axis_tdata[2]),
        .I5(p22__30_carry_i_19_n_0),
        .O(p22__30_carry_i_10_n_0));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p22__30_carry_i_11
       (.I0(p22__30_carry_i_4_n_0),
        .I1(s_axis_tdata[3]),
        .I2(Q[4]),
        .I3(s_axis_tdata[2]),
        .I4(Q[5]),
        .I5(p22__30_carry_i_18_n_0),
        .O(p22__30_carry_i_11_n_0));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p22__30_carry_i_12
       (.I0(s_axis_tdata[2]),
        .I1(p22__30_carry_i_20_n_0),
        .I2(Q[4]),
        .I3(Q[5]),
        .I4(s_axis_tdata[0]),
        .I5(s_axis_tdata[1]),
        .O(p22__30_carry_i_12_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p22__30_carry_i_13
       (.I0(s_axis_tdata[0]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(s_axis_tdata[1]),
        .I4(Q[3]),
        .I5(s_axis_tdata[2]),
        .O(p22__30_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    p22__30_carry_i_14
       (.I0(s_axis_tdata[1]),
        .I1(Q[3]),
        .I2(Q[4]),
        .I3(s_axis_tdata[0]),
        .O(p22__30_carry_i_14_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__30_carry_i_15
       (.I0(s_axis_tdata[0]),
        .I1(Q[3]),
        .O(p22__30_carry_i_15_n_0));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__30_carry_i_16
       (.I0(s_axis_tdata[5]),
        .I1(Q[5]),
        .O(p22__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p22__30_carry_i_17
       (.I0(s_axis_tdata[5]),
        .I1(Q[4]),
        .O(p22__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__30_carry_i_18
       (.I0(s_axis_tdata[4]),
        .I1(Q[3]),
        .O(p22__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p22__30_carry_i_19
       (.I0(s_axis_tdata[5]),
        .I1(Q[3]),
        .I2(s_axis_tdata[3]),
        .I3(Q[5]),
        .I4(s_axis_tdata[4]),
        .I5(Q[4]),
        .O(p22__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p22__30_carry_i_2
       (.I0(s_axis_tdata[4]),
        .I1(s_axis_tdata[3]),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(s_axis_tdata[5]),
        .I5(Q[3]),
        .O(p22__30_carry_i_2_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p22__30_carry_i_20
       (.I0(s_axis_tdata[3]),
        .I1(Q[3]),
        .O(p22__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p22__30_carry_i_3
       (.I0(s_axis_tdata[2]),
        .I1(Q[5]),
        .I2(s_axis_tdata[4]),
        .I3(Q[3]),
        .I4(s_axis_tdata[3]),
        .I5(Q[4]),
        .O(p22__30_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p22__30_carry_i_4
       (.I0(s_axis_tdata[1]),
        .I1(Q[5]),
        .I2(s_axis_tdata[3]),
        .I3(Q[3]),
        .I4(s_axis_tdata[2]),
        .I5(Q[4]),
        .O(p22__30_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p22__30_carry_i_5
       (.I0(s_axis_tdata[2]),
        .I1(Q[4]),
        .I2(s_axis_tdata[1]),
        .I3(Q[5]),
        .I4(s_axis_tdata[3]),
        .I5(Q[3]),
        .O(p22__30_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    p22__30_carry_i_6
       (.I0(s_axis_tdata[1]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(s_axis_tdata[0]),
        .O(p22__30_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__30_carry_i_7
       (.I0(Q[3]),
        .I1(s_axis_tdata[1]),
        .O(p22__30_carry_i_7_n_0));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p22__30_carry_i_8
       (.I0(p22__30_carry_i_1_n_0),
        .I1(Q[4]),
        .I2(s_axis_tdata[6]),
        .I3(p22__30_carry_i_16_n_0),
        .I4(s_axis_tdata[7]),
        .I5(Q[3]),
        .O(p22__30_carry_i_8_n_0));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p22__30_carry_i_9
       (.I0(p22__30_carry_i_2_n_0),
        .I1(p22__30_carry_i_17_n_0),
        .I2(Q[5]),
        .I3(s_axis_tdata[4]),
        .I4(s_axis_tdata[6]),
        .I5(Q[3]),
        .O(p22__30_carry_i_9_n_0));
  CARRY8 p22__59_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p22__59_carry_n_0,p22__59_carry_n_1,p22__59_carry_n_2,p22__59_carry_n_3,p22__59_carry_n_4,p22__59_carry_n_5,p22__59_carry_n_6,p22__59_carry_n_7}),
        .DI({p22__59_carry_i_1_n_0,p22__59_carry_i_2_n_0,p22__59_carry_i_3_n_0,p22__59_carry_i_4_n_0,p22__59_carry_i_5_n_0,p22__59_carry_i_6_n_0,p22__59_carry_i_7_n_0,1'b0}),
        .O({p22__59_carry_n_8,p22__59_carry_n_9,p22__59_carry_n_10,p22__59_carry_n_11,p22__59_carry_n_12,p22__59_carry_n_13,p22__59_carry_n_14,p22__59_carry_n_15}),
        .S({p22__59_carry_i_8_n_0,p22__59_carry_i_9_n_0,p22__59_carry_i_10_n_0,p22__59_carry_i_11_n_0,p22__59_carry_i_12_n_0,p22__59_carry_i_13_n_0,p22__59_carry_i_14_n_0,p22__59_carry_i_15_n_0}));
  CARRY8 p22__59_carry__0
       (.CI(p22__59_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p22__59_carry__0_CO_UNCONNECTED[7:1],p22__59_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,p22__59_carry__0_i_1_n_0}),
        .O({NLW_p22__59_carry__0_O_UNCONNECTED[7:2],p22__59_carry__0_n_14,p22__59_carry__0_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,p22__59_carry__0_i_2_n_0}));
  LUT4 #(
    .INIT(16'h0777)) 
    p22__59_carry__0_i_1
       (.I0(Q[6]),
        .I1(s_axis_tdata[7]),
        .I2(Q[7]),
        .I3(s_axis_tdata[6]),
        .O(p22__59_carry__0_i_1_n_0));
  LUT4 #(
    .INIT(16'hE53F)) 
    p22__59_carry__0_i_2
       (.I0(s_axis_tdata[6]),
        .I1(Q[6]),
        .I2(s_axis_tdata[7]),
        .I3(Q[7]),
        .O(p22__59_carry__0_i_2_n_0));
  LUT4 #(
    .INIT(16'h0888)) 
    p22__59_carry_i_1
       (.I0(Q[6]),
        .I1(s_axis_tdata[6]),
        .I2(Q[7]),
        .I3(s_axis_tdata[5]),
        .O(p22__59_carry_i_1_n_0));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p22__59_carry_i_10
       (.I0(s_axis_tdata[3]),
        .I1(s_axis_tdata[4]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(s_axis_tdata[5]),
        .O(p22__59_carry_i_10_n_0));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p22__59_carry_i_11
       (.I0(s_axis_tdata[2]),
        .I1(s_axis_tdata[3]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(s_axis_tdata[4]),
        .O(p22__59_carry_i_11_n_0));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p22__59_carry_i_12
       (.I0(s_axis_tdata[1]),
        .I1(s_axis_tdata[2]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(s_axis_tdata[3]),
        .O(p22__59_carry_i_12_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    p22__59_carry_i_13
       (.I0(Q[7]),
        .I1(s_axis_tdata[1]),
        .I2(Q[6]),
        .I3(s_axis_tdata[2]),
        .O(p22__59_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'h8777)) 
    p22__59_carry_i_14
       (.I0(Q[7]),
        .I1(s_axis_tdata[0]),
        .I2(s_axis_tdata[1]),
        .I3(Q[6]),
        .O(p22__59_carry_i_14_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__59_carry_i_15
       (.I0(s_axis_tdata[0]),
        .I1(Q[6]),
        .O(p22__59_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h0888)) 
    p22__59_carry_i_2
       (.I0(Q[6]),
        .I1(s_axis_tdata[5]),
        .I2(Q[7]),
        .I3(s_axis_tdata[4]),
        .O(p22__59_carry_i_2_n_0));
  LUT4 #(
    .INIT(16'h0888)) 
    p22__59_carry_i_3
       (.I0(Q[6]),
        .I1(s_axis_tdata[4]),
        .I2(Q[7]),
        .I3(s_axis_tdata[3]),
        .O(p22__59_carry_i_3_n_0));
  LUT4 #(
    .INIT(16'h0888)) 
    p22__59_carry_i_4
       (.I0(Q[6]),
        .I1(s_axis_tdata[3]),
        .I2(Q[7]),
        .I3(s_axis_tdata[2]),
        .O(p22__59_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    p22__59_carry_i_5
       (.I0(Q[7]),
        .I1(s_axis_tdata[1]),
        .O(p22__59_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__59_carry_i_6
       (.I0(s_axis_tdata[1]),
        .I1(Q[7]),
        .O(p22__59_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    p22__59_carry_i_7
       (.I0(s_axis_tdata[0]),
        .I1(Q[7]),
        .O(p22__59_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p22__59_carry_i_8
       (.I0(s_axis_tdata[5]),
        .I1(s_axis_tdata[6]),
        .I2(Q[7]),
        .I3(s_axis_tdata[7]),
        .I4(Q[6]),
        .O(p22__59_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p22__59_carry_i_9
       (.I0(s_axis_tdata[4]),
        .I1(s_axis_tdata[5]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(s_axis_tdata[6]),
        .O(p22__59_carry_i_9_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p22__86_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({p22__86_carry_n_0,p22__86_carry_n_1,p22__86_carry_n_2,p22__86_carry_n_3,p22__86_carry_n_4,p22__86_carry_n_5,p22__86_carry_n_6,p22__86_carry_n_7}),
        .DI({p22__86_carry_i_1_n_0,p22__86_carry_i_2_n_0,p22__86_carry_i_3_n_0,p22__86_carry_i_4_n_0,p22__86_carry_i_5_n_0,p22__86_carry_i_6_n_0,p22__86_carry_i_7_n_0,p22__86_carry_i_8_n_0}),
        .O(p22[11:4]),
        .S({p22__86_carry_i_9_n_0,p22__86_carry_i_10_n_0,p22__86_carry_i_11_n_0,p22__86_carry_i_12_n_0,p22__86_carry_i_13_n_0,p22__86_carry_i_14_n_0,p22__86_carry_i_15_n_0,p22__86_carry_i_16_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 p22__86_carry__0
       (.CI(p22__86_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_p22__86_carry__0_CO_UNCONNECTED[7:3],p22__86_carry__0_n_5,p22__86_carry__0_n_6,p22__86_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,p22__59_carry__0_n_15,p22__86_carry__0_i_1_n_0,p22__86_carry__0_i_2_n_0}),
        .O({NLW_p22__86_carry__0_O_UNCONNECTED[7:4],p22[15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,p22__59_carry__0_n_14,p22__86_carry__0_i_3_n_0,p22__86_carry__0_i_4_n_0,p22__86_carry__0_i_5_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    p22__86_carry__0_i_1
       (.I0(p22__59_carry_n_9),
        .I1(p22__30_carry__0_n_14),
        .O(p22__86_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__86_carry__0_i_2
       (.I0(p22__59_carry_n_10),
        .I1(p22__30_carry__0_n_15),
        .O(p22__86_carry__0_i_2_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    p22__86_carry__0_i_3
       (.I0(p22__30_carry__0_n_6),
        .I1(p22__59_carry_n_8),
        .I2(p22__59_carry__0_n_15),
        .O(p22__86_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p22__86_carry__0_i_4
       (.I0(p22__30_carry__0_n_14),
        .I1(p22__59_carry_n_9),
        .I2(p22__59_carry_n_8),
        .I3(p22__30_carry__0_n_6),
        .O(p22__86_carry__0_i_4_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p22__86_carry__0_i_5
       (.I0(p22__30_carry__0_n_15),
        .I1(p22__59_carry_n_10),
        .I2(p22__59_carry_n_9),
        .I3(p22__30_carry__0_n_14),
        .O(p22__86_carry__0_i_5_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p22__86_carry_i_1
       (.I0(p22__30_carry_n_8),
        .I1(p22__0_carry__0_n_6),
        .I2(p22__59_carry_n_11),
        .O(p22__86_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p22__86_carry_i_10
       (.I0(p22__86_carry_i_2_n_0),
        .I1(p22__30_carry_n_8),
        .I2(p22__59_carry_n_11),
        .I3(p22__0_carry__0_n_6),
        .O(p22__86_carry_i_10_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p22__86_carry_i_11
       (.I0(p22__30_carry_n_9),
        .I1(p22__0_carry__0_n_14),
        .I2(p22__59_carry_n_12),
        .I3(p22__86_carry_i_3_n_0),
        .O(p22__86_carry_i_11_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p22__86_carry_i_12
       (.I0(p22__30_carry_n_10),
        .I1(p22__0_carry__0_n_15),
        .I2(p22__59_carry_n_13),
        .I3(p22__86_carry_i_4_n_0),
        .O(p22__86_carry_i_12_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p22__86_carry_i_13
       (.I0(p22__30_carry_n_11),
        .I1(p22__0_carry_n_8),
        .I2(p22__59_carry_n_14),
        .I3(p22__86_carry_i_5_n_0),
        .O(p22__86_carry_i_13_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    p22__86_carry_i_14
       (.I0(p22__30_carry_n_12),
        .I1(p22__0_carry_n_9),
        .I2(p22__59_carry_n_15),
        .I3(p22__86_carry_i_6_n_0),
        .O(p22__86_carry_i_14_n_0));
  LUT4 #(
    .INIT(16'h9666)) 
    p22__86_carry_i_15
       (.I0(p22__30_carry_n_13),
        .I1(p22__0_carry_n_10),
        .I2(p22__0_carry_n_11),
        .I3(p22__30_carry_n_14),
        .O(p22__86_carry_i_15_n_0));
  LUT4 #(
    .INIT(16'h8778)) 
    p22__86_carry_i_16
       (.I0(p22__0_carry_n_12),
        .I1(p22__30_carry_n_15),
        .I2(p22__30_carry_n_14),
        .I3(p22__0_carry_n_11),
        .O(p22__86_carry_i_16_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p22__86_carry_i_2
       (.I0(p22__30_carry_n_9),
        .I1(p22__0_carry__0_n_14),
        .I2(p22__59_carry_n_12),
        .O(p22__86_carry_i_2_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p22__86_carry_i_3
       (.I0(p22__30_carry_n_10),
        .I1(p22__0_carry__0_n_15),
        .I2(p22__59_carry_n_13),
        .O(p22__86_carry_i_3_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p22__86_carry_i_4
       (.I0(p22__30_carry_n_11),
        .I1(p22__0_carry_n_8),
        .I2(p22__59_carry_n_14),
        .O(p22__86_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'hE8)) 
    p22__86_carry_i_5
       (.I0(p22__30_carry_n_12),
        .I1(p22__0_carry_n_9),
        .I2(p22__59_carry_n_15),
        .O(p22__86_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__86_carry_i_6
       (.I0(p22__30_carry_n_13),
        .I1(p22__0_carry_n_10),
        .O(p22__86_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__86_carry_i_7
       (.I0(p22__30_carry_n_14),
        .I1(p22__0_carry_n_11),
        .O(p22__86_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    p22__86_carry_i_8
       (.I0(p22__30_carry_n_15),
        .I1(p22__0_carry_n_12),
        .O(p22__86_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    p22__86_carry_i_9
       (.I0(p22__59_carry_n_11),
        .I1(p22__0_carry__0_n_6),
        .I2(p22__30_carry_n_8),
        .I3(p22__59_carry_n_10),
        .I4(p22__30_carry__0_n_15),
        .O(p22__86_carry_i_9_n_0));
  CARRY8 sum_result__152_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__152_carry_n_0,sum_result__152_carry_n_1,sum_result__152_carry_n_2,sum_result__152_carry_n_3,sum_result__152_carry_n_4,sum_result__152_carry_n_5,sum_result__152_carry_n_6,sum_result__152_carry_n_7}),
        .DI({p12[7:4],sum_result__98_carry_n_12,p12[2:0]}),
        .O({sum_result__152_carry_n_8,sum_result__152_carry_n_9,sum_result__152_carry_n_10,sum_result__152_carry_n_11,sum_result__152_carry_n_12,sum_result__152_carry_n_13,sum_result__152_carry_n_14,sum_result__152_carry_n_15}),
        .S({sum_result__152_carry_i_1_n_0,sum_result__152_carry_i_2_n_0,sum_result__152_carry_i_3_n_0,sum_result__152_carry_i_4_n_0,sum_result__152_carry_i_5_n_0,sum_result__152_carry_i_6_n_0,sum_result__152_carry_i_7_n_0,sum_result__152_carry_i_8_n_0}));
  CARRY8 sum_result__152_carry__0
       (.CI(sum_result__152_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__152_carry__0_n_0,sum_result__152_carry__0_n_1,sum_result__152_carry__0_n_2,sum_result__152_carry__0_n_3,sum_result__152_carry__0_n_4,sum_result__152_carry__0_n_5,sum_result__152_carry__0_n_6,sum_result__152_carry__0_n_7}),
        .DI({sum_result__152_carry__0_i_1_n_0,p12__86_carry__0_i_5_0,p12[11:8]}),
        .O({sum_result__152_carry__0_n_8,sum_result__152_carry__0_i_9_0,sum_result__152_carry__0_n_12,sum_result__152_carry__0_n_13,sum_result__152_carry__0_n_14,sum_result__152_carry__0_n_15}),
        .S({sum_result__152_carry__0_i_2_n_0,sum_result__209_carry__0_i_9_1,sum_result__152_carry__0_i_6_n_0,sum_result__152_carry__0_i_7_n_0,sum_result__152_carry__0_i_8_n_0,sum_result__152_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__152_carry__0_i_1
       (.I0(sum_result__98_carry__0_n_8),
        .O(sum_result__152_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_2
       (.I0(sum_result__98_carry__0_n_8),
        .I1(p12[15]),
        .O(sum_result__152_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_6
       (.I0(p12[11]),
        .I1(sum_result__98_carry__0_n_12),
        .O(sum_result__152_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_7
       (.I0(p12[10]),
        .I1(sum_result__98_carry__0_n_13),
        .O(sum_result__152_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_8
       (.I0(p12[9]),
        .I1(sum_result__98_carry__0_n_14),
        .O(sum_result__152_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_9
       (.I0(p12[8]),
        .I1(sum_result__98_carry__0_n_15),
        .O(sum_result__152_carry__0_i_9_n_0));
  CARRY8 sum_result__152_carry__1
       (.CI(sum_result__152_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__152_carry__1_CO_UNCONNECTED[7:3],sum_result__152_carry__1_n_5,sum_result__152_carry__1_n_6,sum_result__152_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,sum_result__98_carry__1_n_14,sum_result__98_carry__1_n_15,sum_result__98_carry__0_n_8}),
        .O({NLW_sum_result__152_carry__1_O_UNCONNECTED[7:3],sum_result__152_carry__1_n_13,sum_result__152_carry__1_n_14,sum_result__152_carry__1_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,sum_result__152_carry__1_i_1_n_0,sum_result__152_carry__1_i_2_n_0,sum_result__152_carry__1_i_3_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__1_i_1
       (.I0(sum_result__98_carry__1_n_14),
        .I1(sum_result__98_carry__1_n_6),
        .O(sum_result__152_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__152_carry__1_i_2
       (.I0(sum_result__98_carry__1_n_15),
        .I1(sum_result__98_carry__1_n_14),
        .O(sum_result__152_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__152_carry__1_i_3
       (.I0(sum_result__98_carry__0_n_8),
        .I1(sum_result__98_carry__1_n_15),
        .O(sum_result__152_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_1
       (.I0(p12[7]),
        .I1(sum_result__98_carry_n_8),
        .O(sum_result__152_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_2
       (.I0(p12[6]),
        .I1(sum_result__98_carry_n_9),
        .O(sum_result__152_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_3
       (.I0(p12[5]),
        .I1(sum_result__98_carry_n_10),
        .O(sum_result__152_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_4
       (.I0(p12[4]),
        .I1(sum_result__98_carry_n_11),
        .O(sum_result__152_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__152_carry_i_5
       (.I0(p12__30_carry_n_15),
        .I1(p12__0_carry_n_12),
        .I2(sum_result__98_carry_n_12),
        .O(sum_result__152_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_6
       (.I0(p12[2]),
        .I1(sum_result__98_carry_n_13),
        .O(sum_result__152_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_7
       (.I0(p12[1]),
        .I1(sum_result__98_carry_n_14),
        .O(sum_result__152_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry_i_8
       (.I0(p12[0]),
        .I1(sum_result__98_carry_n_15),
        .O(sum_result__152_carry_i_8_n_0));
  CARRY8 sum_result__209_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__209_carry_n_0,sum_result__209_carry_n_1,sum_result__209_carry_n_2,sum_result__209_carry_n_3,sum_result__209_carry_n_4,sum_result__209_carry_n_5,sum_result__209_carry_n_6,sum_result__209_carry_n_7}),
        .DI({p11[7:4],sum_result__152_carry_n_12,p11[2:0]}),
        .O({sum_result__209_carry_n_8,sum_result__209_carry_n_9,sum_result__209_carry_n_10,sum_result__209_carry_n_11,sum_result__209_carry_n_12,sum_result__209_carry_n_13,sum_result__209_carry_n_14,sum_result__209_carry_n_15}),
        .S({sum_result__209_carry_i_1_n_0,sum_result__209_carry_i_2_n_0,sum_result__209_carry_i_3_n_0,sum_result__209_carry_i_4_n_0,sum_result__209_carry_i_5_n_0,sum_result__209_carry_i_6_n_0,sum_result__209_carry_i_7_n_0,sum_result__209_carry_i_8_n_0}));
  CARRY8 sum_result__209_carry__0
       (.CI(sum_result__209_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__209_carry__0_n_0,sum_result__209_carry__0_n_1,sum_result__209_carry__0_n_2,sum_result__209_carry__0_n_3,sum_result__209_carry__0_n_4,sum_result__209_carry__0_n_5,sum_result__209_carry__0_n_6,sum_result__209_carry__0_n_7}),
        .DI({sum_result__209_carry__0_i_1_n_0,p11__86_carry__0_i_5_0,p11[11:8]}),
        .O({sum_result__209_carry__0_n_8,sum_result__209_carry__0_i_9_0,sum_result__209_carry__0_n_12,sum_result__209_carry__0_n_13,sum_result__209_carry__0_n_14,sum_result__209_carry__0_n_15}),
        .S({sum_result__209_carry__0_i_2_n_0,sum_result__269_carry__0_i_9_1,sum_result__209_carry__0_i_6_n_0,sum_result__209_carry__0_i_7_n_0,sum_result__209_carry__0_i_8_n_0,sum_result__209_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__209_carry__0_i_1
       (.I0(sum_result__152_carry__0_n_8),
        .O(sum_result__209_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_2
       (.I0(sum_result__152_carry__0_n_8),
        .I1(p11[15]),
        .O(sum_result__209_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_6
       (.I0(p11[11]),
        .I1(sum_result__152_carry__0_n_12),
        .O(sum_result__209_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_7
       (.I0(p11[10]),
        .I1(sum_result__152_carry__0_n_13),
        .O(sum_result__209_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_8
       (.I0(p11[9]),
        .I1(sum_result__152_carry__0_n_14),
        .O(sum_result__209_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_9
       (.I0(p11[8]),
        .I1(sum_result__152_carry__0_n_15),
        .O(sum_result__209_carry__0_i_9_n_0));
  CARRY8 sum_result__209_carry__1
       (.CI(sum_result__209_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__209_carry__1_CO_UNCONNECTED[7:4],sum_result__209_carry__1_n_4,sum_result__209_carry__1_n_5,sum_result__209_carry__1_n_6,sum_result__209_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,sum_result__152_carry__1_n_13,sum_result__152_carry__1_n_14,sum_result__152_carry__1_n_15,sum_result__152_carry__0_n_8}),
        .O({NLW_sum_result__209_carry__1_O_UNCONNECTED[7:4],sum_result__209_carry__1_n_12,sum_result__209_carry__1_n_13,sum_result__209_carry__1_n_14,sum_result__209_carry__1_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,sum_result__209_carry__1_i_1_n_0,sum_result__209_carry__1_i_2_n_0,sum_result__209_carry__1_i_3_n_0,sum_result__209_carry__1_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__1_i_1
       (.I0(sum_result__152_carry__1_n_13),
        .I1(sum_result__152_carry__1_n_5),
        .O(sum_result__209_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__209_carry__1_i_2
       (.I0(sum_result__152_carry__1_n_14),
        .I1(sum_result__152_carry__1_n_13),
        .O(sum_result__209_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__209_carry__1_i_3
       (.I0(sum_result__152_carry__1_n_15),
        .I1(sum_result__152_carry__1_n_14),
        .O(sum_result__209_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__209_carry__1_i_4
       (.I0(sum_result__152_carry__0_n_8),
        .I1(sum_result__152_carry__1_n_15),
        .O(sum_result__209_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_1
       (.I0(p11[7]),
        .I1(sum_result__152_carry_n_8),
        .O(sum_result__209_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_2
       (.I0(p11[6]),
        .I1(sum_result__152_carry_n_9),
        .O(sum_result__209_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_3
       (.I0(p11[5]),
        .I1(sum_result__152_carry_n_10),
        .O(sum_result__209_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_4
       (.I0(p11[4]),
        .I1(sum_result__152_carry_n_11),
        .O(sum_result__209_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__209_carry_i_5
       (.I0(p11__30_carry_n_15),
        .I1(p11__0_carry_n_12),
        .I2(sum_result__152_carry_n_12),
        .O(sum_result__209_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_6
       (.I0(p11[2]),
        .I1(sum_result__152_carry_n_13),
        .O(sum_result__209_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_7
       (.I0(p11[1]),
        .I1(sum_result__152_carry_n_14),
        .O(sum_result__209_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry_i_8
       (.I0(p11[0]),
        .I1(sum_result__152_carry_n_15),
        .O(sum_result__209_carry_i_8_n_0));
  CARRY8 sum_result__269_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__269_carry_n_0,sum_result__269_carry_n_1,sum_result__269_carry_n_2,sum_result__269_carry_n_3,sum_result__269_carry_n_4,sum_result__269_carry_n_5,sum_result__269_carry_n_6,sum_result__269_carry_n_7}),
        .DI({p10[7:4],sum_result__209_carry_n_12,p10[2:0]}),
        .O({sum_result__269_carry_n_8,sum_result__269_carry_n_9,sum_result__269_carry_n_10,sum_result__269_carry_n_11,sum_result__269_carry_n_12,sum_result__269_carry_n_13,sum_result__269_carry_n_14,sum_result__269_carry_n_15}),
        .S({sum_result__269_carry_i_1_n_0,sum_result__269_carry_i_2_n_0,sum_result__269_carry_i_3_n_0,sum_result__269_carry_i_4_n_0,sum_result__269_carry_i_5_n_0,sum_result__269_carry_i_6_n_0,sum_result__269_carry_i_7_n_0,sum_result__269_carry_i_8_n_0}));
  CARRY8 sum_result__269_carry__0
       (.CI(sum_result__269_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__269_carry__0_n_0,sum_result__269_carry__0_n_1,sum_result__269_carry__0_n_2,sum_result__269_carry__0_n_3,sum_result__269_carry__0_n_4,sum_result__269_carry__0_n_5,sum_result__269_carry__0_n_6,sum_result__269_carry__0_n_7}),
        .DI({sum_result__269_carry__0_i_1_n_0,p10__86_carry__0_i_5_0,p10[11:8]}),
        .O({sum_result__269_carry__0_n_8,sum_result__269_carry__0_i_9_0,sum_result__269_carry__0_n_12,sum_result__269_carry__0_n_13,sum_result__269_carry__0_n_14,sum_result__269_carry__0_n_15}),
        .S({sum_result__269_carry__0_i_2_n_0,sum_result__332_carry__0_i_9_1,sum_result__269_carry__0_i_6_n_0,sum_result__269_carry__0_i_7_n_0,sum_result__269_carry__0_i_8_n_0,sum_result__269_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__269_carry__0_i_1
       (.I0(sum_result__209_carry__0_n_8),
        .O(sum_result__269_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_2
       (.I0(sum_result__209_carry__0_n_8),
        .I1(p10[15]),
        .O(sum_result__269_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_6
       (.I0(p10[11]),
        .I1(sum_result__209_carry__0_n_12),
        .O(sum_result__269_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_7
       (.I0(p10[10]),
        .I1(sum_result__209_carry__0_n_13),
        .O(sum_result__269_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_8
       (.I0(p10[9]),
        .I1(sum_result__209_carry__0_n_14),
        .O(sum_result__269_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_9
       (.I0(p10[8]),
        .I1(sum_result__209_carry__0_n_15),
        .O(sum_result__269_carry__0_i_9_n_0));
  CARRY8 sum_result__269_carry__1
       (.CI(sum_result__269_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__269_carry__1_CO_UNCONNECTED[7:5],sum_result__269_carry__1_n_3,sum_result__269_carry__1_n_4,sum_result__269_carry__1_n_5,sum_result__269_carry__1_n_6,sum_result__269_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,sum_result__209_carry__1_n_12,sum_result__209_carry__1_n_13,sum_result__209_carry__1_n_14,sum_result__209_carry__1_n_15,sum_result__209_carry__0_n_8}),
        .O({NLW_sum_result__269_carry__1_O_UNCONNECTED[7:5],sum_result__269_carry__1_n_11,sum_result__269_carry__1_n_12,sum_result__269_carry__1_n_13,sum_result__269_carry__1_n_14,sum_result__269_carry__1_n_15}),
        .S({1'b0,1'b0,1'b0,sum_result__269_carry__1_i_1_n_0,sum_result__269_carry__1_i_2_n_0,sum_result__269_carry__1_i_3_n_0,sum_result__269_carry__1_i_4_n_0,sum_result__269_carry__1_i_5_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__1_i_1
       (.I0(sum_result__209_carry__1_n_12),
        .I1(sum_result__209_carry__1_n_4),
        .O(sum_result__269_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__269_carry__1_i_2
       (.I0(sum_result__209_carry__1_n_13),
        .I1(sum_result__209_carry__1_n_12),
        .O(sum_result__269_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__269_carry__1_i_3
       (.I0(sum_result__209_carry__1_n_14),
        .I1(sum_result__209_carry__1_n_13),
        .O(sum_result__269_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__269_carry__1_i_4
       (.I0(sum_result__209_carry__1_n_15),
        .I1(sum_result__209_carry__1_n_14),
        .O(sum_result__269_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__269_carry__1_i_5
       (.I0(sum_result__209_carry__0_n_8),
        .I1(sum_result__209_carry__1_n_15),
        .O(sum_result__269_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_1
       (.I0(p10[7]),
        .I1(sum_result__209_carry_n_8),
        .O(sum_result__269_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_2
       (.I0(p10[6]),
        .I1(sum_result__209_carry_n_9),
        .O(sum_result__269_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_3
       (.I0(p10[5]),
        .I1(sum_result__209_carry_n_10),
        .O(sum_result__269_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_4
       (.I0(p10[4]),
        .I1(sum_result__209_carry_n_11),
        .O(sum_result__269_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__269_carry_i_5
       (.I0(p10__30_carry_n_15),
        .I1(p10__0_carry_n_12),
        .I2(sum_result__209_carry_n_12),
        .O(sum_result__269_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_6
       (.I0(p10[2]),
        .I1(sum_result__209_carry_n_13),
        .O(sum_result__269_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_7
       (.I0(p10[1]),
        .I1(sum_result__209_carry_n_14),
        .O(sum_result__269_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry_i_8
       (.I0(p10[0]),
        .I1(sum_result__209_carry_n_15),
        .O(sum_result__269_carry_i_8_n_0));
  CARRY8 sum_result__332_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__332_carry_n_0,sum_result__332_carry_n_1,sum_result__332_carry_n_2,sum_result__332_carry_n_3,sum_result__332_carry_n_4,sum_result__332_carry_n_5,sum_result__332_carry_n_6,sum_result__332_carry_n_7}),
        .DI({p02[7:4],sum_result__269_carry_n_12,p02[2:0]}),
        .O(C[7:0]),
        .S({sum_result__332_carry_i_1_n_0,sum_result__332_carry_i_2_n_0,sum_result__332_carry_i_3_n_0,sum_result__332_carry_i_4_n_0,sum_result__332_carry_i_5_n_0,sum_result__332_carry_i_6_n_0,sum_result__332_carry_i_7_n_0,sum_result__332_carry_i_8_n_0}));
  CARRY8 sum_result__332_carry__0
       (.CI(sum_result__332_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__332_carry__0_n_0,sum_result__332_carry__0_n_1,sum_result__332_carry__0_n_2,sum_result__332_carry__0_n_3,sum_result__332_carry__0_n_4,sum_result__332_carry__0_n_5,sum_result__332_carry__0_n_6,sum_result__332_carry__0_n_7}),
        .DI({sum_result__332_carry__0_i_1_n_0,p02__86_carry__0_i_5_0,p02[11:8]}),
        .O({C[15],sum_result__332_carry__0_i_9_0,C[11:8]}),
        .S({sum_result__332_carry__0_i_2_n_0,sum_result__398_carry__0_i_9_0,sum_result__332_carry__0_i_6_n_0,sum_result__332_carry__0_i_7_n_0,sum_result__332_carry__0_i_8_n_0,sum_result__332_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__332_carry__0_i_1
       (.I0(sum_result__269_carry__0_n_8),
        .O(sum_result__332_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_2
       (.I0(sum_result__269_carry__0_n_8),
        .I1(p02[15]),
        .O(sum_result__332_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_6
       (.I0(p02[11]),
        .I1(sum_result__269_carry__0_n_12),
        .O(sum_result__332_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_7
       (.I0(p02[10]),
        .I1(sum_result__269_carry__0_n_13),
        .O(sum_result__332_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_8
       (.I0(p02[9]),
        .I1(sum_result__269_carry__0_n_14),
        .O(sum_result__332_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_9
       (.I0(p02[8]),
        .I1(sum_result__269_carry__0_n_15),
        .O(sum_result__332_carry__0_i_9_n_0));
  CARRY8 sum_result__332_carry__1
       (.CI(sum_result__332_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__332_carry__1_CO_UNCONNECTED[7:6],sum_result__332_carry__1_n_2,sum_result__332_carry__1_n_3,sum_result__332_carry__1_n_4,sum_result__332_carry__1_n_5,sum_result__332_carry__1_n_6,sum_result__332_carry__1_n_7}),
        .DI({1'b0,1'b0,sum_result__269_carry__1_n_11,sum_result__269_carry__1_n_12,sum_result__269_carry__1_n_13,sum_result__269_carry__1_n_14,sum_result__269_carry__1_n_15,sum_result__269_carry__0_n_8}),
        .O({NLW_sum_result__332_carry__1_O_UNCONNECTED[7:6],C[21:16]}),
        .S({1'b0,1'b0,sum_result__332_carry__1_i_1_n_0,sum_result__332_carry__1_i_2_n_0,sum_result__332_carry__1_i_3_n_0,sum_result__332_carry__1_i_4_n_0,sum_result__332_carry__1_i_5_n_0,sum_result__332_carry__1_i_6_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__1_i_1
       (.I0(sum_result__269_carry__1_n_11),
        .I1(sum_result__269_carry__1_n_3),
        .O(sum_result__332_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__332_carry__1_i_2
       (.I0(sum_result__269_carry__1_n_12),
        .I1(sum_result__269_carry__1_n_11),
        .O(sum_result__332_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__332_carry__1_i_3
       (.I0(sum_result__269_carry__1_n_13),
        .I1(sum_result__269_carry__1_n_12),
        .O(sum_result__332_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__332_carry__1_i_4
       (.I0(sum_result__269_carry__1_n_14),
        .I1(sum_result__269_carry__1_n_13),
        .O(sum_result__332_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__332_carry__1_i_5
       (.I0(sum_result__269_carry__1_n_15),
        .I1(sum_result__269_carry__1_n_14),
        .O(sum_result__332_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__332_carry__1_i_6
       (.I0(sum_result__269_carry__0_n_8),
        .I1(sum_result__269_carry__1_n_15),
        .O(sum_result__332_carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_1
       (.I0(p02[7]),
        .I1(sum_result__269_carry_n_8),
        .O(sum_result__332_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_2
       (.I0(p02[6]),
        .I1(sum_result__269_carry_n_9),
        .O(sum_result__332_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_3
       (.I0(p02[5]),
        .I1(sum_result__269_carry_n_10),
        .O(sum_result__332_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_4
       (.I0(p02[4]),
        .I1(sum_result__269_carry_n_11),
        .O(sum_result__332_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__332_carry_i_5
       (.I0(p02__30_carry_n_15),
        .I1(p02__0_carry_n_12),
        .I2(sum_result__269_carry_n_12),
        .O(sum_result__332_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_6
       (.I0(p02[2]),
        .I1(sum_result__269_carry_n_13),
        .O(sum_result__332_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_7
       (.I0(p02[1]),
        .I1(sum_result__269_carry_n_14),
        .O(sum_result__332_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry_i_8
       (.I0(p02[0]),
        .I1(sum_result__269_carry_n_15),
        .O(sum_result__332_carry_i_8_n_0));
  CARRY8 sum_result__398_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__398_carry_n_0,sum_result__398_carry_n_1,sum_result__398_carry_n_2,sum_result__398_carry_n_3,sum_result__398_carry_n_4,sum_result__398_carry_n_5,sum_result__398_carry_n_6,sum_result__398_carry_n_7}),
        .DI({p01[7:4],C[3],p01[2:0]}),
        .O(sum_result[7:0]),
        .S({sum_result__398_carry_i_1_n_0,sum_result__398_carry_i_2_n_0,sum_result__398_carry_i_3_n_0,sum_result__398_carry_i_4_n_0,sum_result__398_carry_i_5_n_0,sum_result__398_carry_i_6_n_0,sum_result__398_carry_i_7_n_0,sum_result__398_carry_i_8_n_0}));
  CARRY8 sum_result__398_carry__0
       (.CI(sum_result__398_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__398_carry__0_n_0,sum_result__398_carry__0_n_1,sum_result__398_carry__0_n_2,sum_result__398_carry__0_n_3,sum_result__398_carry__0_n_4,sum_result__398_carry__0_n_5,sum_result__398_carry__0_n_6,sum_result__398_carry__0_n_7}),
        .DI({sum_result__398_carry__0_i_1_n_0,p01__86_carry__0_i_5_0,p01[11:8]}),
        .O(sum_result[15:8]),
        .S({sum_result__398_carry__0_i_2_n_0,\conv_out_reg[15]_0 ,sum_result__398_carry__0_i_6_n_0,sum_result__398_carry__0_i_7_n_0,sum_result__398_carry__0_i_8_n_0,sum_result__398_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__398_carry__0_i_1
       (.I0(C[15]),
        .O(sum_result__398_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_2
       (.I0(C[15]),
        .I1(p01[15]),
        .O(sum_result__398_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_6
       (.I0(p01[11]),
        .I1(C[11]),
        .O(sum_result__398_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_7
       (.I0(p01[10]),
        .I1(C[10]),
        .O(sum_result__398_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_8
       (.I0(p01[9]),
        .I1(C[9]),
        .O(sum_result__398_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_9
       (.I0(p01[8]),
        .I1(C[8]),
        .O(sum_result__398_carry__0_i_9_n_0));
  CARRY8 sum_result__398_carry__1
       (.CI(sum_result__398_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__398_carry__1_CO_UNCONNECTED[7],sum_result__398_carry__1_i_7_0,sum_result__398_carry__1_n_2,sum_result__398_carry__1_n_3,sum_result__398_carry__1_n_4,sum_result__398_carry__1_n_5,sum_result__398_carry__1_n_6,sum_result__398_carry__1_n_7}),
        .DI({1'b0,C[21:15]}),
        .O({NLW_sum_result__398_carry__1_O_UNCONNECTED[7],sum_result[22:16]}),
        .S({1'b0,sum_result__398_carry__1_i_1_n_0,sum_result__398_carry__1_i_2_n_0,sum_result__398_carry__1_i_3_n_0,sum_result__398_carry__1_i_4_n_0,sum_result__398_carry__1_i_5_n_0,sum_result__398_carry__1_i_6_n_0,sum_result__398_carry__1_i_7_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__1_i_1
       (.I0(C[21]),
        .I1(sum_result__332_carry__1_n_2),
        .O(sum_result__398_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_2
       (.I0(C[20]),
        .I1(C[21]),
        .O(sum_result__398_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_3
       (.I0(C[19]),
        .I1(C[20]),
        .O(sum_result__398_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_4
       (.I0(C[18]),
        .I1(C[19]),
        .O(sum_result__398_carry__1_i_4_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_5
       (.I0(C[17]),
        .I1(C[18]),
        .O(sum_result__398_carry__1_i_5_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_6
       (.I0(C[16]),
        .I1(C[17]),
        .O(sum_result__398_carry__1_i_6_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__398_carry__1_i_7
       (.I0(C[15]),
        .I1(C[16]),
        .O(sum_result__398_carry__1_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_1
       (.I0(p01[7]),
        .I1(C[7]),
        .O(sum_result__398_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_2
       (.I0(p01[6]),
        .I1(C[6]),
        .O(sum_result__398_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_3
       (.I0(p01[5]),
        .I1(C[5]),
        .O(sum_result__398_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_4
       (.I0(p01[4]),
        .I1(C[4]),
        .O(sum_result__398_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__398_carry_i_5
       (.I0(p01__30_carry_n_15),
        .I1(p01__0_carry_n_12),
        .I2(C[3]),
        .O(sum_result__398_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_6
       (.I0(p01[2]),
        .I1(C[2]),
        .O(sum_result__398_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_7
       (.I0(p01[1]),
        .I1(C[1]),
        .O(sum_result__398_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry_i_8
       (.I0(p01[0]),
        .I1(C[0]),
        .O(sum_result__398_carry_i_8_n_0));
  CARRY8 sum_result__47_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__47_carry_n_0,sum_result__47_carry_n_1,sum_result__47_carry_n_2,sum_result__47_carry_n_3,sum_result__47_carry_n_4,sum_result__47_carry_n_5,sum_result__47_carry_n_6,sum_result__47_carry_n_7}),
        .DI({p21[7:4],sum_result_carry_n_12,p21[2:0]}),
        .O({sum_result__47_carry_n_8,sum_result__47_carry_n_9,sum_result__47_carry_n_10,sum_result__47_carry_n_11,sum_result__47_carry_n_12,sum_result__47_carry_n_13,sum_result__47_carry_n_14,sum_result__47_carry_n_15}),
        .S({sum_result__47_carry_i_1_n_0,sum_result__47_carry_i_2_n_0,sum_result__47_carry_i_3_n_0,sum_result__47_carry_i_4_n_0,sum_result__47_carry_i_5_n_0,sum_result__47_carry_i_6_n_0,sum_result__47_carry_i_7_n_0,sum_result__47_carry_i_8_n_0}));
  CARRY8 sum_result__47_carry__0
       (.CI(sum_result__47_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__47_carry__0_n_0,sum_result__47_carry__0_n_1,sum_result__47_carry__0_n_2,sum_result__47_carry__0_n_3,sum_result__47_carry__0_n_4,sum_result__47_carry__0_n_5,sum_result__47_carry__0_n_6,sum_result__47_carry__0_n_7}),
        .DI({sum_result__47_carry__0_i_1_n_0,p21__86_carry__0_i_5,p21[11:8]}),
        .O({sum_result__47_carry__0_n_8,sum_result__47_carry__0_i_9_0,sum_result__47_carry__0_n_12,sum_result__47_carry__0_n_13,sum_result__47_carry__0_n_14,sum_result__47_carry__0_n_15}),
        .S({sum_result__47_carry__0_i_2_n_0,sum_result__98_carry__0_i_9_1,sum_result__47_carry__0_i_6_n_0,sum_result__47_carry__0_i_7_n_0,sum_result__47_carry__0_i_8_n_0,sum_result__47_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__47_carry__0_i_1
       (.I0(sum_result_carry__0_n_8),
        .O(sum_result__47_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_2
       (.I0(sum_result_carry__0_n_8),
        .I1(p21[15]),
        .O(sum_result__47_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_6
       (.I0(p21[11]),
        .I1(sum_result_carry__0_n_12),
        .O(sum_result__47_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_7
       (.I0(p21[10]),
        .I1(sum_result_carry__0_n_13),
        .O(sum_result__47_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_8
       (.I0(p21[9]),
        .I1(sum_result_carry__0_n_14),
        .O(sum_result__47_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_9
       (.I0(p21[8]),
        .I1(sum_result_carry__0_n_15),
        .O(sum_result__47_carry__0_i_9_n_0));
  CARRY8 sum_result__47_carry__1
       (.CI(sum_result__47_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__47_carry__1_CO_UNCONNECTED[7:1],sum_result__47_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sum_result_carry__0_n_8}),
        .O({NLW_sum_result__47_carry__1_O_UNCONNECTED[7:1],sum_result__47_carry__1_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sum_result__47_carry__1_i_1_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__1_i_1
       (.I0(sum_result_carry__0_n_8),
        .I1(sum_result_carry__0_n_0),
        .O(sum_result__47_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_1
       (.I0(p21[7]),
        .I1(sum_result_carry_n_8),
        .O(sum_result__47_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_2
       (.I0(p21[6]),
        .I1(sum_result_carry_n_9),
        .O(sum_result__47_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_3
       (.I0(p21[5]),
        .I1(sum_result_carry_n_10),
        .O(sum_result__47_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_4
       (.I0(p21[4]),
        .I1(sum_result_carry_n_11),
        .O(sum_result__47_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__47_carry_i_5
       (.I0(p21__30_carry_n_15),
        .I1(p21__0_carry_n_12),
        .I2(sum_result_carry_n_12),
        .O(sum_result__47_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_6
       (.I0(p21[2]),
        .I1(sum_result_carry_n_13),
        .O(sum_result__47_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_7
       (.I0(p21[1]),
        .I1(sum_result_carry_n_14),
        .O(sum_result__47_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry_i_8
       (.I0(p21[0]),
        .I1(sum_result_carry_n_15),
        .O(sum_result__47_carry_i_8_n_0));
  CARRY8 sum_result__98_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result__98_carry_n_0,sum_result__98_carry_n_1,sum_result__98_carry_n_2,sum_result__98_carry_n_3,sum_result__98_carry_n_4,sum_result__98_carry_n_5,sum_result__98_carry_n_6,sum_result__98_carry_n_7}),
        .DI({p20[7:4],sum_result__47_carry_n_12,p20[2:0]}),
        .O({sum_result__98_carry_n_8,sum_result__98_carry_n_9,sum_result__98_carry_n_10,sum_result__98_carry_n_11,sum_result__98_carry_n_12,sum_result__98_carry_n_13,sum_result__98_carry_n_14,sum_result__98_carry_n_15}),
        .S({sum_result__98_carry_i_1_n_0,sum_result__98_carry_i_2_n_0,sum_result__98_carry_i_3_n_0,sum_result__98_carry_i_4_n_0,sum_result__98_carry_i_5_n_0,sum_result__98_carry_i_6_n_0,sum_result__98_carry_i_7_n_0,sum_result__98_carry_i_8_n_0}));
  CARRY8 sum_result__98_carry__0
       (.CI(sum_result__98_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result__98_carry__0_n_0,sum_result__98_carry__0_n_1,sum_result__98_carry__0_n_2,sum_result__98_carry__0_n_3,sum_result__98_carry__0_n_4,sum_result__98_carry__0_n_5,sum_result__98_carry__0_n_6,sum_result__98_carry__0_n_7}),
        .DI({sum_result__98_carry__0_i_1_n_0,p20__86_carry__0_i_5,p20[11:8]}),
        .O({sum_result__98_carry__0_n_8,sum_result__98_carry__0_i_9_0,sum_result__98_carry__0_n_12,sum_result__98_carry__0_n_13,sum_result__98_carry__0_n_14,sum_result__98_carry__0_n_15}),
        .S({sum_result__98_carry__0_i_2_n_0,sum_result__152_carry__0_i_9_1,sum_result__98_carry__0_i_6_n_0,sum_result__98_carry__0_i_7_n_0,sum_result__98_carry__0_i_8_n_0,sum_result__98_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result__98_carry__0_i_1
       (.I0(sum_result__47_carry__0_n_8),
        .O(sum_result__98_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_2
       (.I0(sum_result__47_carry__0_n_8),
        .I1(p20[15]),
        .O(sum_result__98_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_6
       (.I0(p20[11]),
        .I1(sum_result__47_carry__0_n_12),
        .O(sum_result__98_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_7
       (.I0(p20[10]),
        .I1(sum_result__47_carry__0_n_13),
        .O(sum_result__98_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_8
       (.I0(p20[9]),
        .I1(sum_result__47_carry__0_n_14),
        .O(sum_result__98_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_9
       (.I0(p20[8]),
        .I1(sum_result__47_carry__0_n_15),
        .O(sum_result__98_carry__0_i_9_n_0));
  CARRY8 sum_result__98_carry__1
       (.CI(sum_result__98_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_sum_result__98_carry__1_CO_UNCONNECTED[7:2],sum_result__98_carry__1_n_6,sum_result__98_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sum_result__47_carry__1_n_15,sum_result__47_carry__0_n_8}),
        .O({NLW_sum_result__98_carry__1_O_UNCONNECTED[7:2],sum_result__98_carry__1_n_14,sum_result__98_carry__1_n_15}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,sum_result__98_carry__1_i_1_n_0,sum_result__98_carry__1_i_2_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__1_i_1
       (.I0(sum_result__47_carry__1_n_15),
        .I1(sum_result__47_carry__1_n_7),
        .O(sum_result__98_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h9)) 
    sum_result__98_carry__1_i_2
       (.I0(sum_result__47_carry__0_n_8),
        .I1(sum_result__47_carry__1_n_15),
        .O(sum_result__98_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_1
       (.I0(p20[7]),
        .I1(sum_result__47_carry_n_8),
        .O(sum_result__98_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_2
       (.I0(p20[6]),
        .I1(sum_result__47_carry_n_9),
        .O(sum_result__98_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_3
       (.I0(p20[5]),
        .I1(sum_result__47_carry_n_10),
        .O(sum_result__98_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_4
       (.I0(p20[4]),
        .I1(sum_result__47_carry_n_11),
        .O(sum_result__98_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h96)) 
    sum_result__98_carry_i_5
       (.I0(p20__30_carry_n_15),
        .I1(p20__0_carry_n_12),
        .I2(sum_result__47_carry_n_12),
        .O(sum_result__98_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_6
       (.I0(p20[2]),
        .I1(sum_result__47_carry_n_13),
        .O(sum_result__98_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_7
       (.I0(p20[1]),
        .I1(sum_result__47_carry_n_14),
        .O(sum_result__98_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry_i_8
       (.I0(p20[0]),
        .I1(sum_result__47_carry_n_15),
        .O(sum_result__98_carry_i_8_n_0));
  CARRY8 sum_result_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({sum_result_carry_n_0,sum_result_carry_n_1,sum_result_carry_n_2,sum_result_carry_n_3,sum_result_carry_n_4,sum_result_carry_n_5,sum_result_carry_n_6,sum_result_carry_n_7}),
        .DI(p22[7:0]),
        .O({sum_result_carry_n_8,sum_result_carry_n_9,sum_result_carry_n_10,sum_result_carry_n_11,sum_result_carry_n_12,sum_result_carry_n_13,sum_result_carry_n_14,sum_result_carry_n_15}),
        .S({sum_result_carry_i_2_n_0,sum_result_carry_i_3_n_0,sum_result_carry_i_4_n_0,sum_result_carry_i_5_n_0,sum_result_carry_i_6_n_0,sum_result_carry_i_7_n_0,sum_result_carry_i_8_n_0,sum_result_carry_i_9_n_0}));
  CARRY8 sum_result_carry__0
       (.CI(sum_result_carry_n_0),
        .CI_TOP(1'b0),
        .CO({sum_result_carry__0_n_0,sum_result_carry__0_n_1,sum_result_carry__0_n_2,sum_result_carry__0_n_3,sum_result_carry__0_n_4,sum_result_carry__0_n_5,sum_result_carry__0_n_6,sum_result_carry__0_n_7}),
        .DI({sum_result_carry__0_i_1_n_0,p22[14:8]}),
        .O({sum_result_carry__0_n_8,sum_result_carry__0_i_9_0,sum_result_carry__0_n_12,sum_result_carry__0_n_13,sum_result_carry__0_n_14,sum_result_carry__0_n_15}),
        .S({sum_result_carry__0_i_2_n_0,sum_result_carry__0_i_3_n_0,sum_result_carry__0_i_4_n_0,sum_result_carry__0_i_5_n_0,sum_result_carry__0_i_6_n_0,sum_result_carry__0_i_7_n_0,sum_result_carry__0_i_8_n_0,sum_result_carry__0_i_9_n_0}));
  LUT1 #(
    .INIT(2'h1)) 
    sum_result_carry__0_i_1
       (.I0(p22[15]),
        .O(sum_result_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_2
       (.I0(p22[15]),
        .I1(p00[15]),
        .O(sum_result_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_3
       (.I0(p22[14]),
        .I1(p00[14]),
        .O(sum_result_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_4
       (.I0(p22[13]),
        .I1(p00[13]),
        .O(sum_result_carry__0_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_5
       (.I0(p22[12]),
        .I1(p00[12]),
        .O(sum_result_carry__0_i_5_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_6
       (.I0(p22[11]),
        .I1(p00[11]),
        .O(sum_result_carry__0_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_7
       (.I0(p22[10]),
        .I1(p00[10]),
        .O(sum_result_carry__0_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_8
       (.I0(p22[9]),
        .I1(p00[9]),
        .O(sum_result_carry__0_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry__0_i_9
       (.I0(p22[8]),
        .I1(p00[8]),
        .O(sum_result_carry__0_i_9_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_1
       (.I0(p22__0_carry_n_12),
        .I1(p22__30_carry_n_15),
        .O(p22[3]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_2
       (.I0(p22[7]),
        .I1(p00[7]),
        .O(sum_result_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_3
       (.I0(p22[6]),
        .I1(p00[6]),
        .O(sum_result_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_4
       (.I0(p22[5]),
        .I1(p00[5]),
        .O(sum_result_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_5
       (.I0(p22[4]),
        .I1(p00[4]),
        .O(sum_result_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h6996)) 
    sum_result_carry_i_6
       (.I0(p22__30_carry_n_15),
        .I1(p22__0_carry_n_12),
        .I2(p00__30_carry_n_15),
        .I3(p00__0_carry_n_12),
        .O(sum_result_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_7
       (.I0(p22[2]),
        .I1(p00[2]),
        .O(sum_result_carry_i_7_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_8
       (.I0(p22[1]),
        .I1(p00[1]),
        .O(sum_result_carry_i_8_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result_carry_i_9
       (.I0(p22[0]),
        .I1(p00[0]),
        .O(sum_result_carry_i_9_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    \wr_addr[9]_i_1 
       (.I0(pe_valid_out),
        .I1(clear),
        .O(E));
endmodule

(* ORIG_REF_NAME = "line_buffer_3x3" *) 
module design_1_conv2d_tiling_wrapper_0_0_line_buffer_3x3
   (\r0_1_reg[6]_0 ,
    S,
    DI,
    \r0_1_reg[6]_1 ,
    \k00_r_reg[4] ,
    \r0_1_reg[5]_0 ,
    \r0_1_reg[5]_1 ,
    \r2_0_reg[6]_0 ,
    \k21_r_reg[1] ,
    \r2_0_reg[5]_0 ,
    \r2_0_reg[6]_1 ,
    \k21_r_reg[4] ,
    \r2_0_reg[5]_1 ,
    \r2_0_reg[5]_2 ,
    \r2_1_reg[6]_0 ,
    \k20_r_reg[1] ,
    \r2_1_reg[5]_0 ,
    \r2_1_reg[6]_1 ,
    \k20_r_reg[4] ,
    \r2_1_reg[5]_1 ,
    \r2_1_reg[5]_2 ,
    \line1_reg[31][6]__0_0 ,
    \k12_r_reg[1] ,
    \line1_reg[31][5]__0_0 ,
    \line1_reg[31][6]__0_1 ,
    \k12_r_reg[4] ,
    \line1_reg[31][5]__0_1 ,
    \line1_reg[31][5]__0_2 ,
    \r1_0_reg[6]_0 ,
    \k11_r_reg[1] ,
    \r1_0_reg[5]_0 ,
    \r1_0_reg[6]_1 ,
    \k11_r_reg[4] ,
    \r1_0_reg[5]_1 ,
    \r1_0_reg[5]_2 ,
    \r1_1_reg[6]_0 ,
    \k10_r_reg[1] ,
    \r1_1_reg[5]_0 ,
    \r1_1_reg[6]_1 ,
    \k10_r_reg[4] ,
    \r1_1_reg[5]_1 ,
    \r1_1_reg[5]_2 ,
    \line2_reg[31][6]__0_0 ,
    \k02_r_reg[1] ,
    \line2_reg[31][5]__0_0 ,
    \line2_reg[31][6]__0_1 ,
    \k02_r_reg[4] ,
    \line2_reg[31][5]__0_1 ,
    \line2_reg[31][5]__0_2 ,
    \r0_0_reg[6]_0 ,
    \k01_r_reg[1] ,
    \r0_0_reg[5]_0 ,
    \r0_0_reg[6]_1 ,
    \k01_r_reg[4] ,
    \r0_0_reg[5]_1 ,
    \r0_0_reg[5]_2 ,
    \k00_r_reg[6] ,
    \k21_r_reg[6] ,
    \k20_r_reg[6] ,
    \k12_r_reg[6] ,
    \k11_r_reg[6] ,
    \k10_r_reg[6] ,
    \k02_r_reg[6] ,
    \k01_r_reg[6] ,
    \col_cnt_reg[3]_0 ,
    rst_n_0,
    lb_valid_out,
    \col_cnt_reg[3]_1 ,
    \k00_r_reg[1] ,
    \k00_r_reg[4]_0 ,
    \k00_r_reg[6]_0 ,
    \k21_r_reg[1]_0 ,
    \k21_r_reg[4]_0 ,
    \k21_r_reg[6]_0 ,
    \k20_r_reg[1]_0 ,
    \k20_r_reg[4]_0 ,
    \k20_r_reg[6]_0 ,
    \k12_r_reg[1]_0 ,
    \k12_r_reg[4]_0 ,
    \k12_r_reg[6]_0 ,
    p12__59_carry,
    \k11_r_reg[1]_0 ,
    \k11_r_reg[4]_0 ,
    \k11_r_reg[6]_0 ,
    p11__59_carry,
    \k10_r_reg[1]_0 ,
    \k10_r_reg[4]_0 ,
    \k10_r_reg[6]_0 ,
    p10__59_carry,
    \k02_r_reg[1]_0 ,
    \k02_r_reg[4]_0 ,
    \k02_r_reg[6]_0 ,
    p02__59_carry,
    \k01_r_reg[1]_0 ,
    \k01_r_reg[4]_0 ,
    \k01_r_reg[6]_0 ,
    p01__59_carry,
    \r0_1_reg[6]_2 ,
    p00__59_carry__0,
    \r2_0_reg[6]_2 ,
    p21__59_carry__0,
    \r2_1_reg[6]_2 ,
    p20__59_carry__0,
    \line1_reg[31][6]__0_2 ,
    p12__59_carry__0,
    \r1_0_reg[6]_2 ,
    p11__59_carry__0,
    \r1_1_reg[6]_2 ,
    p10__59_carry__0,
    \line2_reg[31][6]__0_2 ,
    p02__59_carry__0,
    \r0_0_reg[6]_2 ,
    p01__59_carry__0,
    sum_result_carry__0,
    sum_result__47_carry__0,
    sum_result__98_carry__0,
    sum_result__152_carry__0,
    sum_result__209_carry__0,
    sum_result__269_carry__0,
    sum_result__332_carry__0,
    stream_in_accept,
    s_axis_tdata,
    clk,
    Q,
    p21__59_carry,
    p20__59_carry,
    p12__59_carry_0,
    p11__59_carry_0,
    p10__59_carry_0,
    p02__59_carry_0,
    p01__59_carry_0,
    clear,
    sum_result,
    \conv_out_reg[30] ,
    rst_n,
    \conv_out_reg[30]_0 ,
    s_axis_tvalid,
    p12__86_carry__0,
    p12__86_carry__0_0,
    p11__86_carry__0,
    p11__86_carry__0_0,
    p10__86_carry__0,
    p10__86_carry__0_0,
    p02__86_carry__0,
    p02__86_carry__0_0,
    p01__86_carry__0,
    p01__86_carry__0_0,
    O,
    p00__85_carry__0,
    CO,
    p00__85_carry__0_0,
    p21__86_carry__0,
    p21__86_carry__0_0,
    p21__86_carry__0_1,
    p21__86_carry__0_2,
    p20__86_carry__0,
    p20__86_carry__0_0,
    p20__86_carry__0_1,
    p20__86_carry__0_2,
    p12__86_carry__0_1,
    p12__86_carry__0_2,
    p11__86_carry__0_1,
    p11__86_carry__0_2,
    p10__86_carry__0_1,
    p10__86_carry__0_2,
    p02__86_carry__0_1,
    p02__86_carry__0_2,
    p01__86_carry__0_1,
    p01__86_carry__0_2,
    sum_result__47_carry__0_0,
    sum_result__47_carry__0_1,
    sum_result__98_carry__0_0,
    sum_result__98_carry__0_1,
    sum_result__152_carry__0_0,
    sum_result__152_carry__0_1,
    sum_result__209_carry__0_0,
    sum_result__209_carry__0_1,
    sum_result__269_carry__0_0,
    sum_result__269_carry__0_1,
    sum_result__332_carry__0_0,
    sum_result__332_carry__0_1,
    sum_result__398_carry__0,
    sum_result__398_carry__0_0,
    E,
    \row_cnt_reg[4]_0 ,
    D);
  output [1:0]\r0_1_reg[6]_0 ;
  output [7:0]S;
  output [6:0]DI;
  output [1:0]\r0_1_reg[6]_1 ;
  output [7:0]\k00_r_reg[4] ;
  output [6:0]\r0_1_reg[5]_0 ;
  output [7:0]\r0_1_reg[5]_1 ;
  output [1:0]\r2_0_reg[6]_0 ;
  output [7:0]\k21_r_reg[1] ;
  output [6:0]\r2_0_reg[5]_0 ;
  output [1:0]\r2_0_reg[6]_1 ;
  output [7:0]\k21_r_reg[4] ;
  output [6:0]\r2_0_reg[5]_1 ;
  output [7:0]\r2_0_reg[5]_2 ;
  output [1:0]\r2_1_reg[6]_0 ;
  output [7:0]\k20_r_reg[1] ;
  output [6:0]\r2_1_reg[5]_0 ;
  output [1:0]\r2_1_reg[6]_1 ;
  output [7:0]\k20_r_reg[4] ;
  output [6:0]\r2_1_reg[5]_1 ;
  output [7:0]\r2_1_reg[5]_2 ;
  output [1:0]\line1_reg[31][6]__0_0 ;
  output [7:0]\k12_r_reg[1] ;
  output [6:0]\line1_reg[31][5]__0_0 ;
  output [1:0]\line1_reg[31][6]__0_1 ;
  output [7:0]\k12_r_reg[4] ;
  output [6:0]\line1_reg[31][5]__0_1 ;
  output [7:0]\line1_reg[31][5]__0_2 ;
  output [1:0]\r1_0_reg[6]_0 ;
  output [7:0]\k11_r_reg[1] ;
  output [6:0]\r1_0_reg[5]_0 ;
  output [1:0]\r1_0_reg[6]_1 ;
  output [7:0]\k11_r_reg[4] ;
  output [6:0]\r1_0_reg[5]_1 ;
  output [7:0]\r1_0_reg[5]_2 ;
  output [1:0]\r1_1_reg[6]_0 ;
  output [7:0]\k10_r_reg[1] ;
  output [6:0]\r1_1_reg[5]_0 ;
  output [1:0]\r1_1_reg[6]_1 ;
  output [7:0]\k10_r_reg[4] ;
  output [6:0]\r1_1_reg[5]_1 ;
  output [7:0]\r1_1_reg[5]_2 ;
  output [1:0]\line2_reg[31][6]__0_0 ;
  output [7:0]\k02_r_reg[1] ;
  output [6:0]\line2_reg[31][5]__0_0 ;
  output [1:0]\line2_reg[31][6]__0_1 ;
  output [7:0]\k02_r_reg[4] ;
  output [6:0]\line2_reg[31][5]__0_1 ;
  output [7:0]\line2_reg[31][5]__0_2 ;
  output [1:0]\r0_0_reg[6]_0 ;
  output [7:0]\k01_r_reg[1] ;
  output [6:0]\r0_0_reg[5]_0 ;
  output [1:0]\r0_0_reg[6]_1 ;
  output [7:0]\k01_r_reg[4] ;
  output [6:0]\r0_0_reg[5]_1 ;
  output [7:0]\r0_0_reg[5]_2 ;
  output [6:0]\k00_r_reg[6] ;
  output [6:0]\k21_r_reg[6] ;
  output [6:0]\k20_r_reg[6] ;
  output [6:0]\k12_r_reg[6] ;
  output [6:0]\k11_r_reg[6] ;
  output [6:0]\k10_r_reg[6] ;
  output [6:0]\k02_r_reg[6] ;
  output [6:0]\k01_r_reg[6] ;
  output [23:0]\col_cnt_reg[3]_0 ;
  output rst_n_0;
  output lb_valid_out;
  output \col_cnt_reg[3]_1 ;
  output [1:0]\k00_r_reg[1] ;
  output [1:0]\k00_r_reg[4]_0 ;
  output [0:0]\k00_r_reg[6]_0 ;
  output [1:0]\k21_r_reg[1]_0 ;
  output [1:0]\k21_r_reg[4]_0 ;
  output [0:0]\k21_r_reg[6]_0 ;
  output [1:0]\k20_r_reg[1]_0 ;
  output [1:0]\k20_r_reg[4]_0 ;
  output [0:0]\k20_r_reg[6]_0 ;
  output [1:0]\k12_r_reg[1]_0 ;
  output [1:0]\k12_r_reg[4]_0 ;
  output [0:0]\k12_r_reg[6]_0 ;
  output [1:0]p12__59_carry;
  output [1:0]\k11_r_reg[1]_0 ;
  output [1:0]\k11_r_reg[4]_0 ;
  output [0:0]\k11_r_reg[6]_0 ;
  output [1:0]p11__59_carry;
  output [1:0]\k10_r_reg[1]_0 ;
  output [1:0]\k10_r_reg[4]_0 ;
  output [0:0]\k10_r_reg[6]_0 ;
  output [1:0]p10__59_carry;
  output [1:0]\k02_r_reg[1]_0 ;
  output [1:0]\k02_r_reg[4]_0 ;
  output [0:0]\k02_r_reg[6]_0 ;
  output [1:0]p02__59_carry;
  output [1:0]\k01_r_reg[1]_0 ;
  output [1:0]\k01_r_reg[4]_0 ;
  output [0:0]\k01_r_reg[6]_0 ;
  output [1:0]p01__59_carry;
  output [0:0]\r0_1_reg[6]_2 ;
  output [2:0]p00__59_carry__0;
  output [0:0]\r2_0_reg[6]_2 ;
  output [2:0]p21__59_carry__0;
  output [0:0]\r2_1_reg[6]_2 ;
  output [2:0]p20__59_carry__0;
  output [0:0]\line1_reg[31][6]__0_2 ;
  output [0:0]p12__59_carry__0;
  output [0:0]\r1_0_reg[6]_2 ;
  output [0:0]p11__59_carry__0;
  output [0:0]\r1_1_reg[6]_2 ;
  output [0:0]p10__59_carry__0;
  output [0:0]\line2_reg[31][6]__0_2 ;
  output [0:0]p02__59_carry__0;
  output [0:0]\r0_0_reg[6]_2 ;
  output [0:0]p01__59_carry__0;
  output [2:0]sum_result_carry__0;
  output [2:0]sum_result__47_carry__0;
  output [2:0]sum_result__98_carry__0;
  output [2:0]sum_result__152_carry__0;
  output [2:0]sum_result__209_carry__0;
  output [2:0]sum_result__269_carry__0;
  output [2:0]sum_result__332_carry__0;
  input stream_in_accept;
  input [7:0]s_axis_tdata;
  input clk;
  input [7:0]Q;
  input [7:0]p21__59_carry;
  input [7:0]p20__59_carry;
  input [7:0]p12__59_carry_0;
  input [7:0]p11__59_carry_0;
  input [7:0]p10__59_carry_0;
  input [7:0]p02__59_carry_0;
  input [7:0]p01__59_carry_0;
  input clear;
  input [22:0]sum_result;
  input [0:0]\conv_out_reg[30] ;
  input rst_n;
  input \conv_out_reg[30]_0 ;
  input s_axis_tvalid;
  input [1:0]p12__86_carry__0;
  input [2:0]p12__86_carry__0_0;
  input [1:0]p11__86_carry__0;
  input [2:0]p11__86_carry__0_0;
  input [1:0]p10__86_carry__0;
  input [2:0]p10__86_carry__0_0;
  input [1:0]p02__86_carry__0;
  input [2:0]p02__86_carry__0_0;
  input [1:0]p01__86_carry__0;
  input [2:0]p01__86_carry__0_0;
  input [1:0]O;
  input [2:0]p00__85_carry__0;
  input [0:0]CO;
  input [0:0]p00__85_carry__0_0;
  input [1:0]p21__86_carry__0;
  input [2:0]p21__86_carry__0_0;
  input [0:0]p21__86_carry__0_1;
  input [0:0]p21__86_carry__0_2;
  input [1:0]p20__86_carry__0;
  input [2:0]p20__86_carry__0_0;
  input [0:0]p20__86_carry__0_1;
  input [0:0]p20__86_carry__0_2;
  input [0:0]p12__86_carry__0_1;
  input [0:0]p12__86_carry__0_2;
  input [0:0]p11__86_carry__0_1;
  input [0:0]p11__86_carry__0_2;
  input [0:0]p10__86_carry__0_1;
  input [0:0]p10__86_carry__0_2;
  input [0:0]p02__86_carry__0_1;
  input [0:0]p02__86_carry__0_2;
  input [0:0]p01__86_carry__0_1;
  input [0:0]p01__86_carry__0_2;
  input [2:0]sum_result__47_carry__0_0;
  input [2:0]sum_result__47_carry__0_1;
  input [2:0]sum_result__98_carry__0_0;
  input [2:0]sum_result__98_carry__0_1;
  input [2:0]sum_result__152_carry__0_0;
  input [2:0]sum_result__152_carry__0_1;
  input [2:0]sum_result__209_carry__0_0;
  input [2:0]sum_result__209_carry__0_1;
  input [2:0]sum_result__269_carry__0_0;
  input [2:0]sum_result__269_carry__0_1;
  input [2:0]sum_result__332_carry__0_0;
  input [2:0]sum_result__332_carry__0_1;
  input [2:0]sum_result__398_carry__0;
  input [2:0]sum_result__398_carry__0_0;
  input [0:0]E;
  input [0:0]\row_cnt_reg[4]_0 ;
  input [7:0]D;

  wire [0:0]CO;
  wire [7:0]D;
  wire [6:0]DI;
  wire [0:0]E;
  wire [1:0]O;
  wire [7:0]Q;
  wire [7:0]S;
  wire clear;
  wire clk;
  wire [4:0]col_cnt;
  wire \col_cnt[0]_i_1_n_0 ;
  wire \col_cnt[1]_i_1_n_0 ;
  wire \col_cnt[2]_i_1_n_0 ;
  wire \col_cnt[3]_i_1_n_0 ;
  wire \col_cnt[4]_i_2_n_0 ;
  wire [23:0]\col_cnt_reg[3]_0 ;
  wire \col_cnt_reg[3]_1 ;
  wire \conv_out[30]_i_2_n_0 ;
  wire [0:0]\conv_out_reg[30] ;
  wire \conv_out_reg[30]_0 ;
  wire [1:0]\k00_r_reg[1] ;
  wire [7:0]\k00_r_reg[4] ;
  wire [1:0]\k00_r_reg[4]_0 ;
  wire [6:0]\k00_r_reg[6] ;
  wire [0:0]\k00_r_reg[6]_0 ;
  wire [7:0]\k01_r_reg[1] ;
  wire [1:0]\k01_r_reg[1]_0 ;
  wire [7:0]\k01_r_reg[4] ;
  wire [1:0]\k01_r_reg[4]_0 ;
  wire [6:0]\k01_r_reg[6] ;
  wire [0:0]\k01_r_reg[6]_0 ;
  wire [7:0]\k02_r_reg[1] ;
  wire [1:0]\k02_r_reg[1]_0 ;
  wire [7:0]\k02_r_reg[4] ;
  wire [1:0]\k02_r_reg[4]_0 ;
  wire [6:0]\k02_r_reg[6] ;
  wire [0:0]\k02_r_reg[6]_0 ;
  wire [7:0]\k10_r_reg[1] ;
  wire [1:0]\k10_r_reg[1]_0 ;
  wire [7:0]\k10_r_reg[4] ;
  wire [1:0]\k10_r_reg[4]_0 ;
  wire [6:0]\k10_r_reg[6] ;
  wire [0:0]\k10_r_reg[6]_0 ;
  wire [7:0]\k11_r_reg[1] ;
  wire [1:0]\k11_r_reg[1]_0 ;
  wire [7:0]\k11_r_reg[4] ;
  wire [1:0]\k11_r_reg[4]_0 ;
  wire [6:0]\k11_r_reg[6] ;
  wire [0:0]\k11_r_reg[6]_0 ;
  wire [7:0]\k12_r_reg[1] ;
  wire [1:0]\k12_r_reg[1]_0 ;
  wire [7:0]\k12_r_reg[4] ;
  wire [1:0]\k12_r_reg[4]_0 ;
  wire [6:0]\k12_r_reg[6] ;
  wire [0:0]\k12_r_reg[6]_0 ;
  wire [7:0]\k20_r_reg[1] ;
  wire [1:0]\k20_r_reg[1]_0 ;
  wire [7:0]\k20_r_reg[4] ;
  wire [1:0]\k20_r_reg[4]_0 ;
  wire [6:0]\k20_r_reg[6] ;
  wire [0:0]\k20_r_reg[6]_0 ;
  wire [7:0]\k21_r_reg[1] ;
  wire [1:0]\k21_r_reg[1]_0 ;
  wire [7:0]\k21_r_reg[4] ;
  wire [1:0]\k21_r_reg[4]_0 ;
  wire [6:0]\k21_r_reg[6] ;
  wire [0:0]\k21_r_reg[6]_0 ;
  wire lb_valid_out;
  wire \line1_reg[30][0]_srl31_n_0 ;
  wire \line1_reg[30][1]_srl31_n_0 ;
  wire \line1_reg[30][2]_srl31_n_0 ;
  wire \line1_reg[30][3]_srl31_n_0 ;
  wire \line1_reg[30][4]_srl31_n_0 ;
  wire \line1_reg[30][5]_srl31_n_0 ;
  wire \line1_reg[30][6]_srl31_n_0 ;
  wire \line1_reg[30][7]_srl31_n_0 ;
  wire [7:0]\line1_reg[31] ;
  wire [6:0]\line1_reg[31][5]__0_0 ;
  wire [6:0]\line1_reg[31][5]__0_1 ;
  wire [7:0]\line1_reg[31][5]__0_2 ;
  wire [1:0]\line1_reg[31][6]__0_0 ;
  wire [1:0]\line1_reg[31][6]__0_1 ;
  wire [0:0]\line1_reg[31][6]__0_2 ;
  wire \line2_reg[30][0]_srl31_n_0 ;
  wire \line2_reg[30][1]_srl31_n_0 ;
  wire \line2_reg[30][2]_srl31_n_0 ;
  wire \line2_reg[30][3]_srl31_n_0 ;
  wire \line2_reg[30][4]_srl31_n_0 ;
  wire \line2_reg[30][5]_srl31_n_0 ;
  wire \line2_reg[30][6]_srl31_n_0 ;
  wire \line2_reg[30][7]_srl31_n_0 ;
  wire [7:0]\line2_reg[31] ;
  wire [6:0]\line2_reg[31][5]__0_0 ;
  wire [6:0]\line2_reg[31][5]__0_1 ;
  wire [7:0]\line2_reg[31][5]__0_2 ;
  wire [1:0]\line2_reg[31][6]__0_0 ;
  wire [1:0]\line2_reg[31][6]__0_1 ;
  wire [0:0]\line2_reg[31][6]__0_2 ;
  wire p00__0_carry_i_16_n_0;
  wire p00__0_carry_i_17_n_0;
  wire p00__0_carry_i_18_n_0;
  wire p00__0_carry_i_19_n_0;
  wire p00__0_carry_i_20_n_0;
  wire p00__30_carry_i_16_n_0;
  wire p00__30_carry_i_17_n_0;
  wire p00__30_carry_i_18_n_0;
  wire p00__30_carry_i_19_n_0;
  wire p00__30_carry_i_20_n_0;
  wire [2:0]p00__59_carry__0;
  wire [2:0]p00__85_carry__0;
  wire [0:0]p00__85_carry__0_0;
  wire p01__0_carry_i_16_n_0;
  wire p01__0_carry_i_17_n_0;
  wire p01__0_carry_i_18_n_0;
  wire p01__0_carry_i_19_n_0;
  wire p01__0_carry_i_20_n_0;
  wire p01__30_carry_i_16_n_0;
  wire p01__30_carry_i_17_n_0;
  wire p01__30_carry_i_18_n_0;
  wire p01__30_carry_i_19_n_0;
  wire p01__30_carry_i_20_n_0;
  wire [1:0]p01__59_carry;
  wire [7:0]p01__59_carry_0;
  wire [0:0]p01__59_carry__0;
  wire [1:0]p01__86_carry__0;
  wire [2:0]p01__86_carry__0_0;
  wire [0:0]p01__86_carry__0_1;
  wire [0:0]p01__86_carry__0_2;
  wire p02__0_carry_i_16_n_0;
  wire p02__0_carry_i_17_n_0;
  wire p02__0_carry_i_18_n_0;
  wire p02__0_carry_i_19_n_0;
  wire p02__0_carry_i_20_n_0;
  wire p02__30_carry_i_16_n_0;
  wire p02__30_carry_i_17_n_0;
  wire p02__30_carry_i_18_n_0;
  wire p02__30_carry_i_19_n_0;
  wire p02__30_carry_i_20_n_0;
  wire [1:0]p02__59_carry;
  wire [7:0]p02__59_carry_0;
  wire [0:0]p02__59_carry__0;
  wire [1:0]p02__86_carry__0;
  wire [2:0]p02__86_carry__0_0;
  wire [0:0]p02__86_carry__0_1;
  wire [0:0]p02__86_carry__0_2;
  wire p10__0_carry_i_16_n_0;
  wire p10__0_carry_i_17_n_0;
  wire p10__0_carry_i_18_n_0;
  wire p10__0_carry_i_19_n_0;
  wire p10__0_carry_i_20_n_0;
  wire p10__30_carry_i_16_n_0;
  wire p10__30_carry_i_17_n_0;
  wire p10__30_carry_i_18_n_0;
  wire p10__30_carry_i_19_n_0;
  wire p10__30_carry_i_20_n_0;
  wire [1:0]p10__59_carry;
  wire [7:0]p10__59_carry_0;
  wire [0:0]p10__59_carry__0;
  wire [1:0]p10__86_carry__0;
  wire [2:0]p10__86_carry__0_0;
  wire [0:0]p10__86_carry__0_1;
  wire [0:0]p10__86_carry__0_2;
  wire p11__0_carry_i_16_n_0;
  wire p11__0_carry_i_17_n_0;
  wire p11__0_carry_i_18_n_0;
  wire p11__0_carry_i_19_n_0;
  wire p11__0_carry_i_20_n_0;
  wire p11__30_carry_i_16_n_0;
  wire p11__30_carry_i_17_n_0;
  wire p11__30_carry_i_18_n_0;
  wire p11__30_carry_i_19_n_0;
  wire p11__30_carry_i_20_n_0;
  wire [1:0]p11__59_carry;
  wire [7:0]p11__59_carry_0;
  wire [0:0]p11__59_carry__0;
  wire [1:0]p11__86_carry__0;
  wire [2:0]p11__86_carry__0_0;
  wire [0:0]p11__86_carry__0_1;
  wire [0:0]p11__86_carry__0_2;
  wire p12__0_carry_i_16_n_0;
  wire p12__0_carry_i_17_n_0;
  wire p12__0_carry_i_18_n_0;
  wire p12__0_carry_i_19_n_0;
  wire p12__0_carry_i_20_n_0;
  wire p12__30_carry_i_16_n_0;
  wire p12__30_carry_i_17_n_0;
  wire p12__30_carry_i_18_n_0;
  wire p12__30_carry_i_19_n_0;
  wire p12__30_carry_i_20_n_0;
  wire [1:0]p12__59_carry;
  wire [7:0]p12__59_carry_0;
  wire [0:0]p12__59_carry__0;
  wire [1:0]p12__86_carry__0;
  wire [2:0]p12__86_carry__0_0;
  wire [0:0]p12__86_carry__0_1;
  wire [0:0]p12__86_carry__0_2;
  wire p20__0_carry_i_16_n_0;
  wire p20__0_carry_i_17_n_0;
  wire p20__0_carry_i_18_n_0;
  wire p20__0_carry_i_19_n_0;
  wire p20__0_carry_i_20_n_0;
  wire p20__30_carry_i_16_n_0;
  wire p20__30_carry_i_17_n_0;
  wire p20__30_carry_i_18_n_0;
  wire p20__30_carry_i_19_n_0;
  wire p20__30_carry_i_20_n_0;
  wire [7:0]p20__59_carry;
  wire [2:0]p20__59_carry__0;
  wire [1:0]p20__86_carry__0;
  wire [2:0]p20__86_carry__0_0;
  wire [0:0]p20__86_carry__0_1;
  wire [0:0]p20__86_carry__0_2;
  wire p21__0_carry_i_16_n_0;
  wire p21__0_carry_i_17_n_0;
  wire p21__0_carry_i_18_n_0;
  wire p21__0_carry_i_19_n_0;
  wire p21__0_carry_i_20_n_0;
  wire p21__30_carry_i_16_n_0;
  wire p21__30_carry_i_17_n_0;
  wire p21__30_carry_i_18_n_0;
  wire p21__30_carry_i_19_n_0;
  wire p21__30_carry_i_20_n_0;
  wire [7:0]p21__59_carry;
  wire [2:0]p21__59_carry__0;
  wire [1:0]p21__86_carry__0;
  wire [2:0]p21__86_carry__0_0;
  wire [0:0]p21__86_carry__0_1;
  wire [0:0]p21__86_carry__0_2;
  wire [7:0]r0_0;
  wire \r0_0[0]_i_1_n_0 ;
  wire \r0_0[1]_i_1_n_0 ;
  wire \r0_0[2]_i_1_n_0 ;
  wire \r0_0[3]_i_1_n_0 ;
  wire \r0_0[4]_i_1_n_0 ;
  wire \r0_0[5]_i_1_n_0 ;
  wire \r0_0[6]_i_1_n_0 ;
  wire \r0_0[7]_i_1_n_0 ;
  wire [6:0]\r0_0_reg[5]_0 ;
  wire [6:0]\r0_0_reg[5]_1 ;
  wire [7:0]\r0_0_reg[5]_2 ;
  wire [1:0]\r0_0_reg[6]_0 ;
  wire [1:0]\r0_0_reg[6]_1 ;
  wire [0:0]\r0_0_reg[6]_2 ;
  wire [7:0]r0_1;
  wire \r0_1[0]_i_1_n_0 ;
  wire \r0_1[1]_i_1_n_0 ;
  wire \r0_1[2]_i_1_n_0 ;
  wire \r0_1[3]_i_1_n_0 ;
  wire \r0_1[4]_i_1_n_0 ;
  wire \r0_1[5]_i_1_n_0 ;
  wire \r0_1[6]_i_1_n_0 ;
  wire \r0_1[7]_i_1_n_0 ;
  wire [6:0]\r0_1_reg[5]_0 ;
  wire [7:0]\r0_1_reg[5]_1 ;
  wire [1:0]\r0_1_reg[6]_0 ;
  wire [1:0]\r0_1_reg[6]_1 ;
  wire [0:0]\r0_1_reg[6]_2 ;
  wire [7:0]r1_0;
  wire \r1_0[0]_i_1_n_0 ;
  wire \r1_0[1]_i_1_n_0 ;
  wire \r1_0[2]_i_1_n_0 ;
  wire \r1_0[3]_i_1_n_0 ;
  wire \r1_0[4]_i_1_n_0 ;
  wire \r1_0[5]_i_1_n_0 ;
  wire \r1_0[6]_i_1_n_0 ;
  wire \r1_0[7]_i_1_n_0 ;
  wire [6:0]\r1_0_reg[5]_0 ;
  wire [6:0]\r1_0_reg[5]_1 ;
  wire [7:0]\r1_0_reg[5]_2 ;
  wire [1:0]\r1_0_reg[6]_0 ;
  wire [1:0]\r1_0_reg[6]_1 ;
  wire [0:0]\r1_0_reg[6]_2 ;
  wire [7:0]r1_1;
  wire \r1_1[0]_i_1_n_0 ;
  wire \r1_1[1]_i_1_n_0 ;
  wire \r1_1[2]_i_1_n_0 ;
  wire \r1_1[3]_i_1_n_0 ;
  wire \r1_1[4]_i_1_n_0 ;
  wire \r1_1[5]_i_1_n_0 ;
  wire \r1_1[6]_i_1_n_0 ;
  wire \r1_1[7]_i_1_n_0 ;
  wire [6:0]\r1_1_reg[5]_0 ;
  wire [6:0]\r1_1_reg[5]_1 ;
  wire [7:0]\r1_1_reg[5]_2 ;
  wire [1:0]\r1_1_reg[6]_0 ;
  wire [1:0]\r1_1_reg[6]_1 ;
  wire [0:0]\r1_1_reg[6]_2 ;
  wire [7:0]r2_0;
  wire [6:0]\r2_0_reg[5]_0 ;
  wire [6:0]\r2_0_reg[5]_1 ;
  wire [7:0]\r2_0_reg[5]_2 ;
  wire [1:0]\r2_0_reg[6]_0 ;
  wire [1:0]\r2_0_reg[6]_1 ;
  wire [0:0]\r2_0_reg[6]_2 ;
  wire [7:0]r2_1;
  wire \r2_1[0]_i_1_n_0 ;
  wire \r2_1[1]_i_1_n_0 ;
  wire \r2_1[2]_i_1_n_0 ;
  wire \r2_1[3]_i_1_n_0 ;
  wire \r2_1[4]_i_1_n_0 ;
  wire \r2_1[5]_i_1_n_0 ;
  wire \r2_1[6]_i_1_n_0 ;
  wire \r2_1[7]_i_1_n_0 ;
  wire [6:0]\r2_1_reg[5]_0 ;
  wire [6:0]\r2_1_reg[5]_1 ;
  wire [7:0]\r2_1_reg[5]_2 ;
  wire [1:0]\r2_1_reg[6]_0 ;
  wire [1:0]\r2_1_reg[6]_1 ;
  wire [0:0]\r2_1_reg[6]_2 ;
  wire \row_cnt[0]_i_1_n_0 ;
  wire \row_cnt[1]_i_1_n_0 ;
  wire \row_cnt[2]_i_1_n_0 ;
  wire \row_cnt[3]_i_1_n_0 ;
  wire \row_cnt[4]_i_2_n_0 ;
  wire [0:0]\row_cnt_reg[4]_0 ;
  wire \row_cnt_reg_n_0_[0] ;
  wire \row_cnt_reg_n_0_[1] ;
  wire \row_cnt_reg_n_0_[2] ;
  wire \row_cnt_reg_n_0_[3] ;
  wire \row_cnt_reg_n_0_[4] ;
  wire rst_n;
  wire rst_n_0;
  wire [7:0]s_axis_tdata;
  wire s_axis_tvalid;
  wire stream_in_accept;
  wire [22:0]sum_result;
  wire [2:0]sum_result__152_carry__0;
  wire [2:0]sum_result__152_carry__0_0;
  wire [2:0]sum_result__152_carry__0_1;
  wire [2:0]sum_result__209_carry__0;
  wire [2:0]sum_result__209_carry__0_0;
  wire [2:0]sum_result__209_carry__0_1;
  wire [2:0]sum_result__269_carry__0;
  wire [2:0]sum_result__269_carry__0_0;
  wire [2:0]sum_result__269_carry__0_1;
  wire [2:0]sum_result__332_carry__0;
  wire [2:0]sum_result__332_carry__0_0;
  wire [2:0]sum_result__332_carry__0_1;
  wire [2:0]sum_result__398_carry__0;
  wire [2:0]sum_result__398_carry__0_0;
  wire [2:0]sum_result__47_carry__0;
  wire [2:0]sum_result__47_carry__0_0;
  wire [2:0]sum_result__47_carry__0_1;
  wire [2:0]sum_result__98_carry__0;
  wire [2:0]sum_result__98_carry__0_0;
  wire [2:0]sum_result__98_carry__0_1;
  wire [2:0]sum_result_carry__0;
  wire \NLW_line1_reg[30][0]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][1]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][2]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][3]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][4]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][5]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][6]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line1_reg[30][7]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][0]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][1]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][2]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][3]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][4]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][5]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][6]_srl31_Q31_UNCONNECTED ;
  wire \NLW_line2_reg[30][7]_srl31_Q31_UNCONNECTED ;

  LUT1 #(
    .INIT(2'h1)) 
    awready_r_i_2
       (.I0(rst_n),
        .O(rst_n_0));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \col_cnt[0]_i_1 
       (.I0(col_cnt[0]),
        .I1(clear),
        .O(\col_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \col_cnt[1]_i_1 
       (.I0(clear),
        .I1(col_cnt[1]),
        .I2(col_cnt[0]),
        .O(\col_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h1444)) 
    \col_cnt[2]_i_1 
       (.I0(clear),
        .I1(col_cnt[2]),
        .I2(col_cnt[0]),
        .I3(col_cnt[1]),
        .O(\col_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT5 #(
    .INIT(32'h14444444)) 
    \col_cnt[3]_i_1 
       (.I0(clear),
        .I1(col_cnt[3]),
        .I2(col_cnt[1]),
        .I3(col_cnt[0]),
        .I4(col_cnt[2]),
        .O(\col_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1444444444444444)) 
    \col_cnt[4]_i_2 
       (.I0(clear),
        .I1(col_cnt[4]),
        .I2(col_cnt[2]),
        .I3(col_cnt[0]),
        .I4(col_cnt[1]),
        .I5(col_cnt[3]),
        .O(\col_cnt[4]_i_2_n_0 ));
  FDCE \col_cnt_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\col_cnt[0]_i_1_n_0 ),
        .Q(col_cnt[0]));
  FDCE \col_cnt_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\col_cnt[1]_i_1_n_0 ),
        .Q(col_cnt[1]));
  FDCE \col_cnt_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\col_cnt[2]_i_1_n_0 ),
        .Q(col_cnt[2]));
  FDCE \col_cnt_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\col_cnt[3]_i_1_n_0 ),
        .Q(col_cnt[3]));
  FDCE \col_cnt_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\col_cnt[4]_i_2_n_0 ),
        .Q(col_cnt[4]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[0]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[0]),
        .O(\col_cnt_reg[3]_0 [0]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[10]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[10]),
        .O(\col_cnt_reg[3]_0 [10]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[11]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[11]),
        .O(\col_cnt_reg[3]_0 [11]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[12]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[12]),
        .O(\col_cnt_reg[3]_0 [12]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[13]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[13]),
        .O(\col_cnt_reg[3]_0 [13]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[14]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[14]),
        .O(\col_cnt_reg[3]_0 [14]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[15]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[15]),
        .O(\col_cnt_reg[3]_0 [15]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[16]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[16]),
        .O(\col_cnt_reg[3]_0 [16]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[17]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[17]),
        .O(\col_cnt_reg[3]_0 [17]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[18]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[18]),
        .O(\col_cnt_reg[3]_0 [18]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[19]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[19]),
        .O(\col_cnt_reg[3]_0 [19]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[1]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[1]),
        .O(\col_cnt_reg[3]_0 [1]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[20]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[20]),
        .O(\col_cnt_reg[3]_0 [20]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[21]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[21]),
        .O(\col_cnt_reg[3]_0 [21]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[22]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[22]),
        .O(\col_cnt_reg[3]_0 [22]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[2]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[2]),
        .O(\col_cnt_reg[3]_0 [2]));
  LUT6 #(
    .INIT(64'h00000000AAAAAAA8)) 
    \conv_out[30]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(\conv_out_reg[30] ),
        .O(\col_cnt_reg[3]_0 [23]));
  LUT6 #(
    .INIT(64'hFFFE000000000000)) 
    \conv_out[30]_i_2 
       (.I0(\row_cnt_reg_n_0_[3] ),
        .I1(\row_cnt_reg_n_0_[4] ),
        .I2(\row_cnt_reg_n_0_[1] ),
        .I3(\row_cnt_reg_n_0_[2] ),
        .I4(\conv_out_reg[30]_0 ),
        .I5(s_axis_tvalid),
        .O(\conv_out[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[3]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[3]),
        .O(\col_cnt_reg[3]_0 [3]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[4]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[4]),
        .O(\col_cnt_reg[3]_0 [4]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[5]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[5]),
        .O(\col_cnt_reg[3]_0 [5]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[6]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[6]),
        .O(\col_cnt_reg[3]_0 [6]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[7]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[7]),
        .O(\col_cnt_reg[3]_0 [7]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[8]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[8]),
        .O(\col_cnt_reg[3]_0 [8]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    \conv_out[9]_i_1 
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .I5(sum_result[9]),
        .O(\col_cnt_reg[3]_0 [9]));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][0]_srl31 " *) 
  SRLC32E \line1_reg[30][0]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[0]),
        .Q(\line1_reg[30][0]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][0]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][1]_srl31 " *) 
  SRLC32E \line1_reg[30][1]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[1]),
        .Q(\line1_reg[30][1]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][1]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][2]_srl31 " *) 
  SRLC32E \line1_reg[30][2]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[2]),
        .Q(\line1_reg[30][2]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][2]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][3]_srl31 " *) 
  SRLC32E \line1_reg[30][3]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[3]),
        .Q(\line1_reg[30][3]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][3]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][4]_srl31 " *) 
  SRLC32E \line1_reg[30][4]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[4]),
        .Q(\line1_reg[30][4]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][4]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][5]_srl31 " *) 
  SRLC32E \line1_reg[30][5]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[5]),
        .Q(\line1_reg[30][5]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][5]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][6]_srl31 " *) 
  SRLC32E \line1_reg[30][6]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[6]),
        .Q(\line1_reg[30][6]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][6]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line1_reg[30][7]_srl31 " *) 
  SRLC32E \line1_reg[30][7]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(s_axis_tdata[7]),
        .Q(\line1_reg[30][7]_srl31_n_0 ),
        .Q31(\NLW_line1_reg[30][7]_srl31_Q31_UNCONNECTED ));
  FDRE \line1_reg[31][0]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][0]_srl31_n_0 ),
        .Q(\line1_reg[31] [0]),
        .R(1'b0));
  FDRE \line1_reg[31][1]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][1]_srl31_n_0 ),
        .Q(\line1_reg[31] [1]),
        .R(1'b0));
  FDRE \line1_reg[31][2]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][2]_srl31_n_0 ),
        .Q(\line1_reg[31] [2]),
        .R(1'b0));
  FDRE \line1_reg[31][3]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][3]_srl31_n_0 ),
        .Q(\line1_reg[31] [3]),
        .R(1'b0));
  FDRE \line1_reg[31][4]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][4]_srl31_n_0 ),
        .Q(\line1_reg[31] [4]),
        .R(1'b0));
  FDRE \line1_reg[31][5]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][5]_srl31_n_0 ),
        .Q(\line1_reg[31] [5]),
        .R(1'b0));
  FDRE \line1_reg[31][6]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][6]_srl31_n_0 ),
        .Q(\line1_reg[31] [6]),
        .R(1'b0));
  FDRE \line1_reg[31][7]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line1_reg[30][7]_srl31_n_0 ),
        .Q(\line1_reg[31] [7]),
        .R(1'b0));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][0]_srl31 " *) 
  SRLC32E \line2_reg[30][0]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [0]),
        .Q(\line2_reg[30][0]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][0]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][1]_srl31 " *) 
  SRLC32E \line2_reg[30][1]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [1]),
        .Q(\line2_reg[30][1]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][1]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][2]_srl31 " *) 
  SRLC32E \line2_reg[30][2]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [2]),
        .Q(\line2_reg[30][2]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][2]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][3]_srl31 " *) 
  SRLC32E \line2_reg[30][3]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [3]),
        .Q(\line2_reg[30][3]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][3]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][4]_srl31 " *) 
  SRLC32E \line2_reg[30][4]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [4]),
        .Q(\line2_reg[30][4]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][4]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][5]_srl31 " *) 
  SRLC32E \line2_reg[30][5]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [5]),
        .Q(\line2_reg[30][5]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][5]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][6]_srl31 " *) 
  SRLC32E \line2_reg[30][6]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [6]),
        .Q(\line2_reg[30][6]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][6]_srl31_Q31_UNCONNECTED ));
  (* srl_bus_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30] " *) 
  (* srl_name = "\\inst/u_conv2d_tiling_top/u_line_buffer/line2_reg[30][7]_srl31 " *) 
  SRLC32E \line2_reg[30][7]_srl31 
       (.A({1'b1,1'b1,1'b1,1'b1,1'b0}),
        .CE(stream_in_accept),
        .CLK(clk),
        .D(\line1_reg[31] [7]),
        .Q(\line2_reg[30][7]_srl31_n_0 ),
        .Q31(\NLW_line2_reg[30][7]_srl31_Q31_UNCONNECTED ));
  FDRE \line2_reg[31][0]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][0]_srl31_n_0 ),
        .Q(\line2_reg[31] [0]),
        .R(1'b0));
  FDRE \line2_reg[31][1]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][1]_srl31_n_0 ),
        .Q(\line2_reg[31] [1]),
        .R(1'b0));
  FDRE \line2_reg[31][2]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][2]_srl31_n_0 ),
        .Q(\line2_reg[31] [2]),
        .R(1'b0));
  FDRE \line2_reg[31][3]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][3]_srl31_n_0 ),
        .Q(\line2_reg[31] [3]),
        .R(1'b0));
  FDRE \line2_reg[31][4]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][4]_srl31_n_0 ),
        .Q(\line2_reg[31] [4]),
        .R(1'b0));
  FDRE \line2_reg[31][5]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][5]_srl31_n_0 ),
        .Q(\line2_reg[31] [5]),
        .R(1'b0));
  FDRE \line2_reg[31][6]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][6]_srl31_n_0 ),
        .Q(\line2_reg[31] [6]),
        .R(1'b0));
  FDRE \line2_reg[31][7]__0 
       (.C(clk),
        .CE(stream_in_accept),
        .D(\line2_reg[30][7]_srl31_n_0 ),
        .Q(\line2_reg[31] [7]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    out_valid_i_1
       (.I0(\conv_out[30]_i_2_n_0 ),
        .I1(col_cnt[3]),
        .I2(col_cnt[4]),
        .I3(col_cnt[1]),
        .I4(col_cnt[2]),
        .O(lb_valid_out));
  LUT4 #(
    .INIT(16'h7000)) 
    p00__0_carry__0_i_1
       (.I0(Q[1]),
        .I1(r0_1[7]),
        .I2(Q[2]),
        .I3(r0_1[6]),
        .O(\k00_r_reg[1] [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p00__0_carry__0_i_2
       (.I0(r0_1[5]),
        .I1(Q[2]),
        .I2(r0_1[7]),
        .I3(Q[0]),
        .I4(Q[1]),
        .I5(r0_1[6]),
        .O(\k00_r_reg[1] [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p00__0_carry__0_i_3
       (.I0(r0_1[6]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(r0_1[7]),
        .O(\r0_1_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p00__0_carry__0_i_4
       (.I0(Q[0]),
        .I1(r0_1[5]),
        .I2(r0_1[6]),
        .I3(Q[2]),
        .I4(r0_1[7]),
        .I5(Q[1]),
        .O(\r0_1_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p00__0_carry_i_1
       (.I0(r0_1[5]),
        .I1(r0_1[4]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(r0_1[6]),
        .O(DI[6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p00__0_carry_i_10
       (.I0(Q[1]),
        .I1(r0_1[3]),
        .I2(p00__0_carry_i_18_n_0),
        .I3(Q[2]),
        .I4(r0_1[2]),
        .I5(p00__0_carry_i_19_n_0),
        .O(S[5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p00__0_carry_i_11
       (.I0(DI[3]),
        .I1(r0_1[3]),
        .I2(Q[1]),
        .I3(r0_1[2]),
        .I4(Q[2]),
        .I5(p00__0_carry_i_18_n_0),
        .O(S[4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p00__0_carry_i_12
       (.I0(r0_1[2]),
        .I1(p00__0_carry_i_20_n_0),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(r0_1[0]),
        .I5(r0_1[1]),
        .O(S[3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p00__0_carry_i_13
       (.I0(r0_1[0]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(r0_1[1]),
        .I4(Q[0]),
        .I5(r0_1[2]),
        .O(S[2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p00__0_carry_i_14
       (.I0(r0_1[1]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(r0_1[0]),
        .O(S[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__0_carry_i_15
       (.I0(r0_1[0]),
        .I1(Q[0]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__0_carry_i_16
       (.I0(r0_1[5]),
        .I1(Q[2]),
        .O(p00__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p00__0_carry_i_17
       (.I0(r0_1[5]),
        .I1(Q[1]),
        .O(p00__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__0_carry_i_18
       (.I0(r0_1[4]),
        .I1(Q[0]),
        .O(p00__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p00__0_carry_i_19
       (.I0(r0_1[5]),
        .I1(Q[0]),
        .I2(r0_1[3]),
        .I3(Q[2]),
        .I4(r0_1[4]),
        .I5(Q[1]),
        .O(p00__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p00__0_carry_i_2
       (.I0(r0_1[4]),
        .I1(r0_1[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(r0_1[5]),
        .I5(Q[0]),
        .O(DI[5]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__0_carry_i_20
       (.I0(r0_1[3]),
        .I1(Q[0]),
        .O(p00__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p00__0_carry_i_3
       (.I0(r0_1[2]),
        .I1(Q[2]),
        .I2(r0_1[4]),
        .I3(Q[0]),
        .I4(r0_1[3]),
        .I5(Q[1]),
        .O(DI[4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p00__0_carry_i_4
       (.I0(r0_1[1]),
        .I1(Q[2]),
        .I2(r0_1[3]),
        .I3(Q[0]),
        .I4(r0_1[2]),
        .I5(Q[1]),
        .O(DI[3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p00__0_carry_i_5
       (.I0(r0_1[2]),
        .I1(Q[1]),
        .I2(r0_1[1]),
        .I3(Q[2]),
        .I4(r0_1[3]),
        .I5(Q[0]),
        .O(DI[2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p00__0_carry_i_6
       (.I0(r0_1[1]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(r0_1[0]),
        .O(DI[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__0_carry_i_7
       (.I0(Q[0]),
        .I1(r0_1[1]),
        .O(DI[0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p00__0_carry_i_8
       (.I0(DI[6]),
        .I1(Q[1]),
        .I2(r0_1[6]),
        .I3(p00__0_carry_i_16_n_0),
        .I4(r0_1[7]),
        .I5(Q[0]),
        .O(S[7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p00__0_carry_i_9
       (.I0(DI[5]),
        .I1(p00__0_carry_i_17_n_0),
        .I2(Q[2]),
        .I3(r0_1[4]),
        .I4(r0_1[6]),
        .I5(Q[0]),
        .O(S[6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p00__30_carry__0_i_1
       (.I0(Q[4]),
        .I1(r0_1[7]),
        .I2(Q[5]),
        .I3(r0_1[6]),
        .O(\k00_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p00__30_carry__0_i_2
       (.I0(r0_1[5]),
        .I1(Q[5]),
        .I2(r0_1[7]),
        .I3(Q[3]),
        .I4(Q[4]),
        .I5(r0_1[6]),
        .O(\k00_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p00__30_carry__0_i_3
       (.I0(r0_1[6]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(r0_1[7]),
        .O(\r0_1_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p00__30_carry__0_i_4
       (.I0(Q[3]),
        .I1(r0_1[5]),
        .I2(r0_1[6]),
        .I3(Q[5]),
        .I4(r0_1[7]),
        .I5(Q[4]),
        .O(\r0_1_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p00__30_carry_i_1
       (.I0(r0_1[5]),
        .I1(r0_1[4]),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(Q[3]),
        .I5(r0_1[6]),
        .O(\r0_1_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p00__30_carry_i_10
       (.I0(Q[4]),
        .I1(r0_1[3]),
        .I2(p00__30_carry_i_18_n_0),
        .I3(Q[5]),
        .I4(r0_1[2]),
        .I5(p00__30_carry_i_19_n_0),
        .O(\k00_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p00__30_carry_i_11
       (.I0(\r0_1_reg[5]_0 [3]),
        .I1(r0_1[3]),
        .I2(Q[4]),
        .I3(r0_1[2]),
        .I4(Q[5]),
        .I5(p00__30_carry_i_18_n_0),
        .O(\k00_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p00__30_carry_i_12
       (.I0(r0_1[2]),
        .I1(p00__30_carry_i_20_n_0),
        .I2(Q[4]),
        .I3(Q[5]),
        .I4(r0_1[0]),
        .I5(r0_1[1]),
        .O(\k00_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p00__30_carry_i_13
       (.I0(r0_1[0]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(r0_1[1]),
        .I4(Q[3]),
        .I5(r0_1[2]),
        .O(\k00_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p00__30_carry_i_14
       (.I0(r0_1[1]),
        .I1(Q[3]),
        .I2(Q[4]),
        .I3(r0_1[0]),
        .O(\k00_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__30_carry_i_15
       (.I0(r0_1[0]),
        .I1(Q[3]),
        .O(\k00_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__30_carry_i_16
       (.I0(r0_1[5]),
        .I1(Q[5]),
        .O(p00__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p00__30_carry_i_17
       (.I0(r0_1[5]),
        .I1(Q[4]),
        .O(p00__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__30_carry_i_18
       (.I0(r0_1[4]),
        .I1(Q[3]),
        .O(p00__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p00__30_carry_i_19
       (.I0(r0_1[5]),
        .I1(Q[3]),
        .I2(r0_1[3]),
        .I3(Q[5]),
        .I4(r0_1[4]),
        .I5(Q[4]),
        .O(p00__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p00__30_carry_i_2
       (.I0(r0_1[4]),
        .I1(r0_1[3]),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(r0_1[5]),
        .I5(Q[3]),
        .O(\r0_1_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p00__30_carry_i_20
       (.I0(r0_1[3]),
        .I1(Q[3]),
        .O(p00__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p00__30_carry_i_3
       (.I0(r0_1[2]),
        .I1(Q[5]),
        .I2(r0_1[4]),
        .I3(Q[3]),
        .I4(r0_1[3]),
        .I5(Q[4]),
        .O(\r0_1_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p00__30_carry_i_4
       (.I0(r0_1[1]),
        .I1(Q[5]),
        .I2(r0_1[3]),
        .I3(Q[3]),
        .I4(r0_1[2]),
        .I5(Q[4]),
        .O(\r0_1_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p00__30_carry_i_5
       (.I0(r0_1[2]),
        .I1(Q[4]),
        .I2(r0_1[1]),
        .I3(Q[5]),
        .I4(r0_1[3]),
        .I5(Q[3]),
        .O(\r0_1_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p00__30_carry_i_6
       (.I0(r0_1[1]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(r0_1[0]),
        .O(\r0_1_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__30_carry_i_7
       (.I0(Q[3]),
        .I1(r0_1[1]),
        .O(\r0_1_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p00__30_carry_i_8
       (.I0(\r0_1_reg[5]_0 [6]),
        .I1(Q[4]),
        .I2(r0_1[6]),
        .I3(p00__30_carry_i_16_n_0),
        .I4(r0_1[7]),
        .I5(Q[3]),
        .O(\k00_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p00__30_carry_i_9
       (.I0(\r0_1_reg[5]_0 [5]),
        .I1(p00__30_carry_i_17_n_0),
        .I2(Q[5]),
        .I3(r0_1[4]),
        .I4(r0_1[6]),
        .I5(Q[3]),
        .O(\k00_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p00__59_carry__0_i_1
       (.I0(Q[6]),
        .I1(r0_1[7]),
        .I2(Q[7]),
        .I3(r0_1[6]),
        .O(\k00_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p00__59_carry__0_i_2
       (.I0(r0_1[6]),
        .I1(Q[6]),
        .I2(r0_1[7]),
        .I3(Q[7]),
        .O(\r0_1_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p00__59_carry_i_1
       (.I0(Q[6]),
        .I1(r0_1[6]),
        .I2(Q[7]),
        .I3(r0_1[5]),
        .O(\k00_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p00__59_carry_i_10
       (.I0(r0_1[3]),
        .I1(r0_1[4]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(r0_1[5]),
        .O(\r0_1_reg[5]_1 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p00__59_carry_i_11
       (.I0(r0_1[2]),
        .I1(r0_1[3]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(r0_1[4]),
        .O(\r0_1_reg[5]_1 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p00__59_carry_i_12
       (.I0(r0_1[1]),
        .I1(r0_1[2]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(r0_1[3]),
        .O(\r0_1_reg[5]_1 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p00__59_carry_i_13
       (.I0(Q[7]),
        .I1(r0_1[1]),
        .I2(Q[6]),
        .I3(r0_1[2]),
        .O(\r0_1_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p00__59_carry_i_14
       (.I0(Q[7]),
        .I1(r0_1[0]),
        .I2(r0_1[1]),
        .I3(Q[6]),
        .O(\r0_1_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__59_carry_i_15
       (.I0(r0_1[0]),
        .I1(Q[6]),
        .O(\r0_1_reg[5]_1 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p00__59_carry_i_2
       (.I0(Q[6]),
        .I1(r0_1[5]),
        .I2(Q[7]),
        .I3(r0_1[4]),
        .O(\k00_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p00__59_carry_i_3
       (.I0(Q[6]),
        .I1(r0_1[4]),
        .I2(Q[7]),
        .I3(r0_1[3]),
        .O(\k00_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p00__59_carry_i_4
       (.I0(Q[6]),
        .I1(r0_1[3]),
        .I2(Q[7]),
        .I3(r0_1[2]),
        .O(\k00_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p00__59_carry_i_5
       (.I0(Q[7]),
        .I1(r0_1[1]),
        .O(\k00_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p00__59_carry_i_6
       (.I0(r0_1[1]),
        .I1(Q[7]),
        .O(\k00_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p00__59_carry_i_7
       (.I0(r0_1[0]),
        .I1(Q[7]),
        .O(\k00_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p00__59_carry_i_8
       (.I0(r0_1[5]),
        .I1(r0_1[6]),
        .I2(Q[7]),
        .I3(r0_1[7]),
        .I4(Q[6]),
        .O(\r0_1_reg[5]_1 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p00__59_carry_i_9
       (.I0(r0_1[4]),
        .I1(r0_1[5]),
        .I2(Q[7]),
        .I3(Q[6]),
        .I4(r0_1[6]),
        .O(\r0_1_reg[5]_1 [6]));
  LUT3 #(
    .INIT(8'h78)) 
    p00__85_carry__0_i_3
       (.I0(CO),
        .I1(p00__85_carry__0[2]),
        .I2(p00__85_carry__0_0),
        .O(p00__59_carry__0[2]));
  LUT4 #(
    .INIT(16'h8778)) 
    p00__85_carry__0_i_4
       (.I0(O[1]),
        .I1(p00__85_carry__0[1]),
        .I2(p00__85_carry__0[2]),
        .I3(CO),
        .O(p00__59_carry__0[1]));
  LUT4 #(
    .INIT(16'h8778)) 
    p00__85_carry__0_i_5
       (.I0(O[0]),
        .I1(p00__85_carry__0[0]),
        .I2(p00__85_carry__0[1]),
        .I3(O[1]),
        .O(p00__59_carry__0[0]));
  LUT4 #(
    .INIT(16'h7000)) 
    p01__0_carry__0_i_1
       (.I0(p01__59_carry_0[1]),
        .I1(r0_0[7]),
        .I2(p01__59_carry_0[2]),
        .I3(r0_0[6]),
        .O(\k01_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p01__0_carry__0_i_2
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[2]),
        .I2(r0_0[7]),
        .I3(p01__59_carry_0[0]),
        .I4(p01__59_carry_0[1]),
        .I5(r0_0[6]),
        .O(\k01_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p01__0_carry__0_i_3
       (.I0(r0_0[6]),
        .I1(p01__59_carry_0[1]),
        .I2(p01__59_carry_0[2]),
        .I3(r0_0[7]),
        .O(\r0_0_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p01__0_carry__0_i_4
       (.I0(p01__59_carry_0[0]),
        .I1(r0_0[5]),
        .I2(r0_0[6]),
        .I3(p01__59_carry_0[2]),
        .I4(r0_0[7]),
        .I5(p01__59_carry_0[1]),
        .O(\r0_0_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p01__0_carry_i_1
       (.I0(r0_0[5]),
        .I1(r0_0[4]),
        .I2(p01__59_carry_0[2]),
        .I3(p01__59_carry_0[1]),
        .I4(p01__59_carry_0[0]),
        .I5(r0_0[6]),
        .O(\r0_0_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p01__0_carry_i_10
       (.I0(p01__59_carry_0[1]),
        .I1(r0_0[3]),
        .I2(p01__0_carry_i_18_n_0),
        .I3(p01__59_carry_0[2]),
        .I4(r0_0[2]),
        .I5(p01__0_carry_i_19_n_0),
        .O(\k01_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p01__0_carry_i_11
       (.I0(\r0_0_reg[5]_0 [3]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[1]),
        .I3(r0_0[2]),
        .I4(p01__59_carry_0[2]),
        .I5(p01__0_carry_i_18_n_0),
        .O(\k01_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p01__0_carry_i_12
       (.I0(r0_0[2]),
        .I1(p01__0_carry_i_20_n_0),
        .I2(p01__59_carry_0[1]),
        .I3(p01__59_carry_0[2]),
        .I4(r0_0[0]),
        .I5(r0_0[1]),
        .O(\k01_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p01__0_carry_i_13
       (.I0(r0_0[0]),
        .I1(p01__59_carry_0[2]),
        .I2(p01__59_carry_0[1]),
        .I3(r0_0[1]),
        .I4(p01__59_carry_0[0]),
        .I5(r0_0[2]),
        .O(\k01_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p01__0_carry_i_14
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[0]),
        .I2(p01__59_carry_0[1]),
        .I3(r0_0[0]),
        .O(\k01_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__0_carry_i_15
       (.I0(r0_0[0]),
        .I1(p01__59_carry_0[0]),
        .O(\k01_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p01__0_carry_i_16
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[2]),
        .O(p01__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p01__0_carry_i_17
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[1]),
        .O(p01__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p01__0_carry_i_18
       (.I0(r0_0[4]),
        .I1(p01__59_carry_0[0]),
        .O(p01__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p01__0_carry_i_19
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[0]),
        .I2(r0_0[3]),
        .I3(p01__59_carry_0[2]),
        .I4(r0_0[4]),
        .I5(p01__59_carry_0[1]),
        .O(p01__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p01__0_carry_i_2
       (.I0(r0_0[4]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[2]),
        .I3(p01__59_carry_0[1]),
        .I4(r0_0[5]),
        .I5(p01__59_carry_0[0]),
        .O(\r0_0_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p01__0_carry_i_20
       (.I0(r0_0[3]),
        .I1(p01__59_carry_0[0]),
        .O(p01__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p01__0_carry_i_3
       (.I0(r0_0[2]),
        .I1(p01__59_carry_0[2]),
        .I2(r0_0[4]),
        .I3(p01__59_carry_0[0]),
        .I4(r0_0[3]),
        .I5(p01__59_carry_0[1]),
        .O(\r0_0_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p01__0_carry_i_4
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[2]),
        .I2(r0_0[3]),
        .I3(p01__59_carry_0[0]),
        .I4(r0_0[2]),
        .I5(p01__59_carry_0[1]),
        .O(\r0_0_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p01__0_carry_i_5
       (.I0(r0_0[2]),
        .I1(p01__59_carry_0[1]),
        .I2(r0_0[1]),
        .I3(p01__59_carry_0[2]),
        .I4(r0_0[3]),
        .I5(p01__59_carry_0[0]),
        .O(\r0_0_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p01__0_carry_i_6
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[1]),
        .I2(p01__59_carry_0[2]),
        .I3(r0_0[0]),
        .O(\r0_0_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__0_carry_i_7
       (.I0(p01__59_carry_0[0]),
        .I1(r0_0[1]),
        .O(\r0_0_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p01__0_carry_i_8
       (.I0(\r0_0_reg[5]_0 [6]),
        .I1(p01__59_carry_0[1]),
        .I2(r0_0[6]),
        .I3(p01__0_carry_i_16_n_0),
        .I4(r0_0[7]),
        .I5(p01__59_carry_0[0]),
        .O(\k01_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p01__0_carry_i_9
       (.I0(\r0_0_reg[5]_0 [5]),
        .I1(p01__0_carry_i_17_n_0),
        .I2(p01__59_carry_0[2]),
        .I3(r0_0[4]),
        .I4(r0_0[6]),
        .I5(p01__59_carry_0[0]),
        .O(\k01_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p01__30_carry__0_i_1
       (.I0(p01__59_carry_0[4]),
        .I1(r0_0[7]),
        .I2(p01__59_carry_0[5]),
        .I3(r0_0[6]),
        .O(\k01_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p01__30_carry__0_i_2
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[5]),
        .I2(r0_0[7]),
        .I3(p01__59_carry_0[3]),
        .I4(p01__59_carry_0[4]),
        .I5(r0_0[6]),
        .O(\k01_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p01__30_carry__0_i_3
       (.I0(r0_0[6]),
        .I1(p01__59_carry_0[4]),
        .I2(p01__59_carry_0[5]),
        .I3(r0_0[7]),
        .O(\r0_0_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p01__30_carry__0_i_4
       (.I0(p01__59_carry_0[3]),
        .I1(r0_0[5]),
        .I2(r0_0[6]),
        .I3(p01__59_carry_0[5]),
        .I4(r0_0[7]),
        .I5(p01__59_carry_0[4]),
        .O(\r0_0_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p01__30_carry_i_1
       (.I0(r0_0[5]),
        .I1(r0_0[4]),
        .I2(p01__59_carry_0[5]),
        .I3(p01__59_carry_0[4]),
        .I4(p01__59_carry_0[3]),
        .I5(r0_0[6]),
        .O(\r0_0_reg[5]_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p01__30_carry_i_10
       (.I0(p01__59_carry_0[4]),
        .I1(r0_0[3]),
        .I2(p01__30_carry_i_18_n_0),
        .I3(p01__59_carry_0[5]),
        .I4(r0_0[2]),
        .I5(p01__30_carry_i_19_n_0),
        .O(\k01_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p01__30_carry_i_11
       (.I0(\r0_0_reg[5]_1 [3]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[4]),
        .I3(r0_0[2]),
        .I4(p01__59_carry_0[5]),
        .I5(p01__30_carry_i_18_n_0),
        .O(\k01_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p01__30_carry_i_12
       (.I0(r0_0[2]),
        .I1(p01__30_carry_i_20_n_0),
        .I2(p01__59_carry_0[4]),
        .I3(p01__59_carry_0[5]),
        .I4(r0_0[0]),
        .I5(r0_0[1]),
        .O(\k01_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p01__30_carry_i_13
       (.I0(r0_0[0]),
        .I1(p01__59_carry_0[5]),
        .I2(p01__59_carry_0[4]),
        .I3(r0_0[1]),
        .I4(p01__59_carry_0[3]),
        .I5(r0_0[2]),
        .O(\k01_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p01__30_carry_i_14
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[3]),
        .I2(p01__59_carry_0[4]),
        .I3(r0_0[0]),
        .O(\k01_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__30_carry_i_15
       (.I0(p01__59_carry_0[3]),
        .I1(r0_0[0]),
        .O(\k01_r_reg[4] [0]));
  LUT2 #(
    .INIT(4'h7)) 
    p01__30_carry_i_16
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[5]),
        .O(p01__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p01__30_carry_i_17
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[4]),
        .O(p01__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p01__30_carry_i_18
       (.I0(r0_0[4]),
        .I1(p01__59_carry_0[3]),
        .O(p01__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p01__30_carry_i_19
       (.I0(r0_0[5]),
        .I1(p01__59_carry_0[3]),
        .I2(r0_0[3]),
        .I3(p01__59_carry_0[5]),
        .I4(r0_0[4]),
        .I5(p01__59_carry_0[4]),
        .O(p01__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p01__30_carry_i_2
       (.I0(r0_0[4]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[5]),
        .I3(p01__59_carry_0[4]),
        .I4(r0_0[5]),
        .I5(p01__59_carry_0[3]),
        .O(\r0_0_reg[5]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p01__30_carry_i_20
       (.I0(r0_0[3]),
        .I1(p01__59_carry_0[3]),
        .O(p01__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p01__30_carry_i_3
       (.I0(r0_0[2]),
        .I1(p01__59_carry_0[5]),
        .I2(r0_0[4]),
        .I3(p01__59_carry_0[3]),
        .I4(r0_0[3]),
        .I5(p01__59_carry_0[4]),
        .O(\r0_0_reg[5]_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p01__30_carry_i_4
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[5]),
        .I2(r0_0[3]),
        .I3(p01__59_carry_0[3]),
        .I4(r0_0[2]),
        .I5(p01__59_carry_0[4]),
        .O(\r0_0_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p01__30_carry_i_5
       (.I0(r0_0[2]),
        .I1(p01__59_carry_0[4]),
        .I2(r0_0[1]),
        .I3(p01__59_carry_0[5]),
        .I4(r0_0[3]),
        .I5(p01__59_carry_0[3]),
        .O(\r0_0_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p01__30_carry_i_6
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[4]),
        .I2(p01__59_carry_0[5]),
        .I3(r0_0[0]),
        .O(\r0_0_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__30_carry_i_7
       (.I0(p01__59_carry_0[3]),
        .I1(r0_0[1]),
        .O(\r0_0_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p01__30_carry_i_8
       (.I0(\r0_0_reg[5]_1 [6]),
        .I1(p01__59_carry_0[4]),
        .I2(r0_0[6]),
        .I3(p01__30_carry_i_16_n_0),
        .I4(r0_0[7]),
        .I5(p01__59_carry_0[3]),
        .O(\k01_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p01__30_carry_i_9
       (.I0(\r0_0_reg[5]_1 [5]),
        .I1(p01__30_carry_i_17_n_0),
        .I2(p01__59_carry_0[5]),
        .I3(r0_0[4]),
        .I4(r0_0[6]),
        .I5(p01__59_carry_0[3]),
        .O(\k01_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p01__59_carry__0_i_1
       (.I0(p01__59_carry_0[6]),
        .I1(r0_0[7]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[6]),
        .O(\k01_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p01__59_carry__0_i_2
       (.I0(r0_0[6]),
        .I1(p01__59_carry_0[6]),
        .I2(r0_0[7]),
        .I3(p01__59_carry_0[7]),
        .O(\r0_0_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p01__59_carry_i_1
       (.I0(p01__59_carry_0[6]),
        .I1(r0_0[6]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[5]),
        .O(\k01_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p01__59_carry_i_10
       (.I0(r0_0[3]),
        .I1(r0_0[4]),
        .I2(p01__59_carry_0[7]),
        .I3(p01__59_carry_0[6]),
        .I4(r0_0[5]),
        .O(\r0_0_reg[5]_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p01__59_carry_i_11
       (.I0(r0_0[2]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[7]),
        .I3(p01__59_carry_0[6]),
        .I4(r0_0[4]),
        .O(\r0_0_reg[5]_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p01__59_carry_i_12
       (.I0(r0_0[1]),
        .I1(r0_0[2]),
        .I2(p01__59_carry_0[7]),
        .I3(p01__59_carry_0[6]),
        .I4(r0_0[3]),
        .O(\r0_0_reg[5]_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p01__59_carry_i_13
       (.I0(p01__59_carry_0[7]),
        .I1(r0_0[1]),
        .I2(p01__59_carry_0[6]),
        .I3(r0_0[2]),
        .O(\r0_0_reg[5]_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p01__59_carry_i_14
       (.I0(r0_0[0]),
        .I1(p01__59_carry_0[7]),
        .I2(r0_0[1]),
        .I3(p01__59_carry_0[6]),
        .O(\r0_0_reg[5]_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__59_carry_i_15
       (.I0(r0_0[0]),
        .I1(p01__59_carry_0[6]),
        .O(\r0_0_reg[5]_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p01__59_carry_i_2
       (.I0(p01__59_carry_0[6]),
        .I1(r0_0[5]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[4]),
        .O(\k01_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p01__59_carry_i_3
       (.I0(p01__59_carry_0[6]),
        .I1(r0_0[4]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[3]),
        .O(\k01_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p01__59_carry_i_4
       (.I0(p01__59_carry_0[6]),
        .I1(r0_0[3]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[2]),
        .O(\k01_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p01__59_carry_i_5
       (.I0(p01__59_carry_0[7]),
        .I1(r0_0[1]),
        .O(\k01_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__59_carry_i_6
       (.I0(r0_0[1]),
        .I1(p01__59_carry_0[7]),
        .O(\k01_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p01__59_carry_i_7
       (.I0(p01__59_carry_0[7]),
        .I1(r0_0[0]),
        .O(\k01_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p01__59_carry_i_8
       (.I0(r0_0[5]),
        .I1(r0_0[6]),
        .I2(p01__59_carry_0[7]),
        .I3(r0_0[7]),
        .I4(p01__59_carry_0[6]),
        .O(\r0_0_reg[5]_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p01__59_carry_i_9
       (.I0(r0_0[4]),
        .I1(r0_0[5]),
        .I2(p01__59_carry_0[7]),
        .I3(p01__59_carry_0[6]),
        .I4(r0_0[6]),
        .O(\r0_0_reg[5]_2 [6]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__86_carry__0_i_1
       (.I0(p01__86_carry__0[1]),
        .I1(p01__86_carry__0_0[1]),
        .O(p01__59_carry[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p01__86_carry__0_i_2
       (.I0(p01__86_carry__0[0]),
        .I1(p01__86_carry__0_0[0]),
        .O(p01__59_carry[0]));
  LUT3 #(
    .INIT(8'h78)) 
    p01__86_carry__0_i_3
       (.I0(p01__86_carry__0_0[2]),
        .I1(p01__86_carry__0_1),
        .I2(p01__86_carry__0_2),
        .O(p01__59_carry__0));
  LUT4 #(
    .INIT(16'h7000)) 
    p02__0_carry__0_i_1
       (.I0(p02__59_carry_0[1]),
        .I1(\line2_reg[31] [7]),
        .I2(p02__59_carry_0[2]),
        .I3(\line2_reg[31] [6]),
        .O(\k02_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p02__0_carry__0_i_2
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[2]),
        .I2(\line2_reg[31] [7]),
        .I3(p02__59_carry_0[0]),
        .I4(p02__59_carry_0[1]),
        .I5(\line2_reg[31] [6]),
        .O(\k02_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p02__0_carry__0_i_3
       (.I0(\line2_reg[31] [6]),
        .I1(p02__59_carry_0[1]),
        .I2(p02__59_carry_0[2]),
        .I3(\line2_reg[31] [7]),
        .O(\line2_reg[31][6]__0_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p02__0_carry__0_i_4
       (.I0(p02__59_carry_0[0]),
        .I1(\line2_reg[31] [5]),
        .I2(\line2_reg[31] [6]),
        .I3(p02__59_carry_0[2]),
        .I4(\line2_reg[31] [7]),
        .I5(p02__59_carry_0[1]),
        .O(\line2_reg[31][6]__0_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p02__0_carry_i_1
       (.I0(\line2_reg[31] [5]),
        .I1(\line2_reg[31] [4]),
        .I2(p02__59_carry_0[2]),
        .I3(p02__59_carry_0[1]),
        .I4(p02__59_carry_0[0]),
        .I5(\line2_reg[31] [6]),
        .O(\line2_reg[31][5]__0_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p02__0_carry_i_10
       (.I0(p02__59_carry_0[1]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__0_carry_i_18_n_0),
        .I3(p02__59_carry_0[2]),
        .I4(\line2_reg[31] [2]),
        .I5(p02__0_carry_i_19_n_0),
        .O(\k02_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p02__0_carry_i_11
       (.I0(\line2_reg[31][5]__0_0 [3]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[1]),
        .I3(\line2_reg[31] [2]),
        .I4(p02__59_carry_0[2]),
        .I5(p02__0_carry_i_18_n_0),
        .O(\k02_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p02__0_carry_i_12
       (.I0(\line2_reg[31] [2]),
        .I1(p02__0_carry_i_20_n_0),
        .I2(p02__59_carry_0[1]),
        .I3(p02__59_carry_0[2]),
        .I4(\line2_reg[31] [0]),
        .I5(\line2_reg[31] [1]),
        .O(\k02_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p02__0_carry_i_13
       (.I0(\line2_reg[31] [0]),
        .I1(p02__59_carry_0[2]),
        .I2(p02__59_carry_0[1]),
        .I3(\line2_reg[31] [1]),
        .I4(p02__59_carry_0[0]),
        .I5(\line2_reg[31] [2]),
        .O(\k02_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p02__0_carry_i_14
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[0]),
        .I2(p02__59_carry_0[1]),
        .I3(\line2_reg[31] [0]),
        .O(\k02_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__0_carry_i_15
       (.I0(\line2_reg[31] [0]),
        .I1(p02__59_carry_0[0]),
        .O(\k02_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p02__0_carry_i_16
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[2]),
        .O(p02__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p02__0_carry_i_17
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[1]),
        .O(p02__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p02__0_carry_i_18
       (.I0(\line2_reg[31] [4]),
        .I1(p02__59_carry_0[0]),
        .O(p02__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p02__0_carry_i_19
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[0]),
        .I2(\line2_reg[31] [3]),
        .I3(p02__59_carry_0[2]),
        .I4(\line2_reg[31] [4]),
        .I5(p02__59_carry_0[1]),
        .O(p02__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p02__0_carry_i_2
       (.I0(\line2_reg[31] [4]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[2]),
        .I3(p02__59_carry_0[1]),
        .I4(\line2_reg[31] [5]),
        .I5(p02__59_carry_0[0]),
        .O(\line2_reg[31][5]__0_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p02__0_carry_i_20
       (.I0(\line2_reg[31] [3]),
        .I1(p02__59_carry_0[0]),
        .O(p02__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p02__0_carry_i_3
       (.I0(\line2_reg[31] [2]),
        .I1(p02__59_carry_0[2]),
        .I2(\line2_reg[31] [4]),
        .I3(p02__59_carry_0[0]),
        .I4(\line2_reg[31] [3]),
        .I5(p02__59_carry_0[1]),
        .O(\line2_reg[31][5]__0_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p02__0_carry_i_4
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[2]),
        .I2(\line2_reg[31] [3]),
        .I3(p02__59_carry_0[0]),
        .I4(\line2_reg[31] [2]),
        .I5(p02__59_carry_0[1]),
        .O(\line2_reg[31][5]__0_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p02__0_carry_i_5
       (.I0(\line2_reg[31] [2]),
        .I1(p02__59_carry_0[1]),
        .I2(\line2_reg[31] [1]),
        .I3(p02__59_carry_0[2]),
        .I4(\line2_reg[31] [3]),
        .I5(p02__59_carry_0[0]),
        .O(\line2_reg[31][5]__0_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p02__0_carry_i_6
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[1]),
        .I2(p02__59_carry_0[2]),
        .I3(\line2_reg[31] [0]),
        .O(\line2_reg[31][5]__0_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__0_carry_i_7
       (.I0(p02__59_carry_0[0]),
        .I1(\line2_reg[31] [1]),
        .O(\line2_reg[31][5]__0_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p02__0_carry_i_8
       (.I0(\line2_reg[31][5]__0_0 [6]),
        .I1(p02__59_carry_0[1]),
        .I2(\line2_reg[31] [6]),
        .I3(p02__0_carry_i_16_n_0),
        .I4(\line2_reg[31] [7]),
        .I5(p02__59_carry_0[0]),
        .O(\k02_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p02__0_carry_i_9
       (.I0(\line2_reg[31][5]__0_0 [5]),
        .I1(p02__0_carry_i_17_n_0),
        .I2(p02__59_carry_0[2]),
        .I3(\line2_reg[31] [4]),
        .I4(\line2_reg[31] [6]),
        .I5(p02__59_carry_0[0]),
        .O(\k02_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p02__30_carry__0_i_1
       (.I0(p02__59_carry_0[4]),
        .I1(\line2_reg[31] [7]),
        .I2(p02__59_carry_0[5]),
        .I3(\line2_reg[31] [6]),
        .O(\k02_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p02__30_carry__0_i_2
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[5]),
        .I2(\line2_reg[31] [7]),
        .I3(p02__59_carry_0[3]),
        .I4(p02__59_carry_0[4]),
        .I5(\line2_reg[31] [6]),
        .O(\k02_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p02__30_carry__0_i_3
       (.I0(\line2_reg[31] [6]),
        .I1(p02__59_carry_0[4]),
        .I2(p02__59_carry_0[5]),
        .I3(\line2_reg[31] [7]),
        .O(\line2_reg[31][6]__0_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p02__30_carry__0_i_4
       (.I0(p02__59_carry_0[3]),
        .I1(\line2_reg[31] [5]),
        .I2(\line2_reg[31] [6]),
        .I3(p02__59_carry_0[5]),
        .I4(\line2_reg[31] [7]),
        .I5(p02__59_carry_0[4]),
        .O(\line2_reg[31][6]__0_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p02__30_carry_i_1
       (.I0(\line2_reg[31] [5]),
        .I1(\line2_reg[31] [4]),
        .I2(p02__59_carry_0[5]),
        .I3(p02__59_carry_0[4]),
        .I4(p02__59_carry_0[3]),
        .I5(\line2_reg[31] [6]),
        .O(\line2_reg[31][5]__0_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p02__30_carry_i_10
       (.I0(p02__59_carry_0[4]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__30_carry_i_18_n_0),
        .I3(p02__59_carry_0[5]),
        .I4(\line2_reg[31] [2]),
        .I5(p02__30_carry_i_19_n_0),
        .O(\k02_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p02__30_carry_i_11
       (.I0(\line2_reg[31][5]__0_1 [3]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[4]),
        .I3(\line2_reg[31] [2]),
        .I4(p02__59_carry_0[5]),
        .I5(p02__30_carry_i_18_n_0),
        .O(\k02_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p02__30_carry_i_12
       (.I0(\line2_reg[31] [2]),
        .I1(p02__30_carry_i_20_n_0),
        .I2(p02__59_carry_0[4]),
        .I3(p02__59_carry_0[5]),
        .I4(\line2_reg[31] [0]),
        .I5(\line2_reg[31] [1]),
        .O(\k02_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p02__30_carry_i_13
       (.I0(\line2_reg[31] [0]),
        .I1(p02__59_carry_0[5]),
        .I2(p02__59_carry_0[4]),
        .I3(\line2_reg[31] [1]),
        .I4(p02__59_carry_0[3]),
        .I5(\line2_reg[31] [2]),
        .O(\k02_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p02__30_carry_i_14
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[3]),
        .I2(p02__59_carry_0[4]),
        .I3(\line2_reg[31] [0]),
        .O(\k02_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__30_carry_i_15
       (.I0(p02__59_carry_0[3]),
        .I1(\line2_reg[31] [0]),
        .O(\k02_r_reg[4] [0]));
  LUT2 #(
    .INIT(4'h7)) 
    p02__30_carry_i_16
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[5]),
        .O(p02__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p02__30_carry_i_17
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[4]),
        .O(p02__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p02__30_carry_i_18
       (.I0(\line2_reg[31] [4]),
        .I1(p02__59_carry_0[3]),
        .O(p02__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p02__30_carry_i_19
       (.I0(\line2_reg[31] [5]),
        .I1(p02__59_carry_0[3]),
        .I2(\line2_reg[31] [3]),
        .I3(p02__59_carry_0[5]),
        .I4(\line2_reg[31] [4]),
        .I5(p02__59_carry_0[4]),
        .O(p02__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p02__30_carry_i_2
       (.I0(\line2_reg[31] [4]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[5]),
        .I3(p02__59_carry_0[4]),
        .I4(\line2_reg[31] [5]),
        .I5(p02__59_carry_0[3]),
        .O(\line2_reg[31][5]__0_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p02__30_carry_i_20
       (.I0(\line2_reg[31] [3]),
        .I1(p02__59_carry_0[3]),
        .O(p02__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p02__30_carry_i_3
       (.I0(\line2_reg[31] [2]),
        .I1(p02__59_carry_0[5]),
        .I2(\line2_reg[31] [4]),
        .I3(p02__59_carry_0[3]),
        .I4(\line2_reg[31] [3]),
        .I5(p02__59_carry_0[4]),
        .O(\line2_reg[31][5]__0_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p02__30_carry_i_4
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[5]),
        .I2(\line2_reg[31] [3]),
        .I3(p02__59_carry_0[3]),
        .I4(\line2_reg[31] [2]),
        .I5(p02__59_carry_0[4]),
        .O(\line2_reg[31][5]__0_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p02__30_carry_i_5
       (.I0(\line2_reg[31] [2]),
        .I1(p02__59_carry_0[4]),
        .I2(\line2_reg[31] [1]),
        .I3(p02__59_carry_0[5]),
        .I4(\line2_reg[31] [3]),
        .I5(p02__59_carry_0[3]),
        .O(\line2_reg[31][5]__0_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p02__30_carry_i_6
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[4]),
        .I2(p02__59_carry_0[5]),
        .I3(\line2_reg[31] [0]),
        .O(\line2_reg[31][5]__0_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__30_carry_i_7
       (.I0(p02__59_carry_0[3]),
        .I1(\line2_reg[31] [1]),
        .O(\line2_reg[31][5]__0_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p02__30_carry_i_8
       (.I0(\line2_reg[31][5]__0_1 [6]),
        .I1(p02__59_carry_0[4]),
        .I2(\line2_reg[31] [6]),
        .I3(p02__30_carry_i_16_n_0),
        .I4(\line2_reg[31] [7]),
        .I5(p02__59_carry_0[3]),
        .O(\k02_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p02__30_carry_i_9
       (.I0(\line2_reg[31][5]__0_1 [5]),
        .I1(p02__30_carry_i_17_n_0),
        .I2(p02__59_carry_0[5]),
        .I3(\line2_reg[31] [4]),
        .I4(\line2_reg[31] [6]),
        .I5(p02__59_carry_0[3]),
        .O(\k02_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p02__59_carry__0_i_1
       (.I0(p02__59_carry_0[6]),
        .I1(\line2_reg[31] [7]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [6]),
        .O(\k02_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p02__59_carry__0_i_2
       (.I0(\line2_reg[31] [6]),
        .I1(p02__59_carry_0[6]),
        .I2(\line2_reg[31] [7]),
        .I3(p02__59_carry_0[7]),
        .O(\line2_reg[31][6]__0_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p02__59_carry_i_1
       (.I0(p02__59_carry_0[6]),
        .I1(\line2_reg[31] [6]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [5]),
        .O(\k02_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p02__59_carry_i_10
       (.I0(\line2_reg[31] [3]),
        .I1(\line2_reg[31] [4]),
        .I2(p02__59_carry_0[7]),
        .I3(p02__59_carry_0[6]),
        .I4(\line2_reg[31] [5]),
        .O(\line2_reg[31][5]__0_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p02__59_carry_i_11
       (.I0(\line2_reg[31] [2]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[7]),
        .I3(p02__59_carry_0[6]),
        .I4(\line2_reg[31] [4]),
        .O(\line2_reg[31][5]__0_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p02__59_carry_i_12
       (.I0(\line2_reg[31] [1]),
        .I1(\line2_reg[31] [2]),
        .I2(p02__59_carry_0[7]),
        .I3(p02__59_carry_0[6]),
        .I4(\line2_reg[31] [3]),
        .O(\line2_reg[31][5]__0_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p02__59_carry_i_13
       (.I0(p02__59_carry_0[7]),
        .I1(\line2_reg[31] [1]),
        .I2(p02__59_carry_0[6]),
        .I3(\line2_reg[31] [2]),
        .O(\line2_reg[31][5]__0_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p02__59_carry_i_14
       (.I0(\line2_reg[31] [0]),
        .I1(p02__59_carry_0[7]),
        .I2(\line2_reg[31] [1]),
        .I3(p02__59_carry_0[6]),
        .O(\line2_reg[31][5]__0_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__59_carry_i_15
       (.I0(\line2_reg[31] [0]),
        .I1(p02__59_carry_0[6]),
        .O(\line2_reg[31][5]__0_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p02__59_carry_i_2
       (.I0(p02__59_carry_0[6]),
        .I1(\line2_reg[31] [5]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [4]),
        .O(\k02_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p02__59_carry_i_3
       (.I0(p02__59_carry_0[6]),
        .I1(\line2_reg[31] [4]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [3]),
        .O(\k02_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p02__59_carry_i_4
       (.I0(p02__59_carry_0[6]),
        .I1(\line2_reg[31] [3]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [2]),
        .O(\k02_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p02__59_carry_i_5
       (.I0(p02__59_carry_0[7]),
        .I1(\line2_reg[31] [1]),
        .O(\k02_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__59_carry_i_6
       (.I0(\line2_reg[31] [1]),
        .I1(p02__59_carry_0[7]),
        .O(\k02_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p02__59_carry_i_7
       (.I0(p02__59_carry_0[7]),
        .I1(\line2_reg[31] [0]),
        .O(\k02_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p02__59_carry_i_8
       (.I0(\line2_reg[31] [5]),
        .I1(\line2_reg[31] [6]),
        .I2(p02__59_carry_0[7]),
        .I3(\line2_reg[31] [7]),
        .I4(p02__59_carry_0[6]),
        .O(\line2_reg[31][5]__0_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p02__59_carry_i_9
       (.I0(\line2_reg[31] [4]),
        .I1(\line2_reg[31] [5]),
        .I2(p02__59_carry_0[7]),
        .I3(p02__59_carry_0[6]),
        .I4(\line2_reg[31] [6]),
        .O(\line2_reg[31][5]__0_2 [6]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__86_carry__0_i_1
       (.I0(p02__86_carry__0[1]),
        .I1(p02__86_carry__0_0[1]),
        .O(p02__59_carry[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p02__86_carry__0_i_2
       (.I0(p02__86_carry__0[0]),
        .I1(p02__86_carry__0_0[0]),
        .O(p02__59_carry[0]));
  LUT3 #(
    .INIT(8'h78)) 
    p02__86_carry__0_i_3
       (.I0(p02__86_carry__0_0[2]),
        .I1(p02__86_carry__0_1),
        .I2(p02__86_carry__0_2),
        .O(p02__59_carry__0));
  LUT4 #(
    .INIT(16'h7000)) 
    p10__0_carry__0_i_1
       (.I0(p10__59_carry_0[1]),
        .I1(r1_1[7]),
        .I2(p10__59_carry_0[2]),
        .I3(r1_1[6]),
        .O(\k10_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p10__0_carry__0_i_2
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[2]),
        .I2(r1_1[7]),
        .I3(p10__59_carry_0[0]),
        .I4(p10__59_carry_0[1]),
        .I5(r1_1[6]),
        .O(\k10_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p10__0_carry__0_i_3
       (.I0(r1_1[6]),
        .I1(p10__59_carry_0[1]),
        .I2(p10__59_carry_0[2]),
        .I3(r1_1[7]),
        .O(\r1_1_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p10__0_carry__0_i_4
       (.I0(p10__59_carry_0[0]),
        .I1(r1_1[5]),
        .I2(r1_1[6]),
        .I3(p10__59_carry_0[2]),
        .I4(r1_1[7]),
        .I5(p10__59_carry_0[1]),
        .O(\r1_1_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p10__0_carry_i_1
       (.I0(r1_1[5]),
        .I1(r1_1[4]),
        .I2(p10__59_carry_0[2]),
        .I3(p10__59_carry_0[1]),
        .I4(p10__59_carry_0[0]),
        .I5(r1_1[6]),
        .O(\r1_1_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p10__0_carry_i_10
       (.I0(p10__59_carry_0[1]),
        .I1(r1_1[3]),
        .I2(p10__0_carry_i_18_n_0),
        .I3(p10__59_carry_0[2]),
        .I4(r1_1[2]),
        .I5(p10__0_carry_i_19_n_0),
        .O(\k10_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p10__0_carry_i_11
       (.I0(\r1_1_reg[5]_0 [3]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[1]),
        .I3(r1_1[2]),
        .I4(p10__59_carry_0[2]),
        .I5(p10__0_carry_i_18_n_0),
        .O(\k10_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p10__0_carry_i_12
       (.I0(r1_1[2]),
        .I1(p10__0_carry_i_20_n_0),
        .I2(p10__59_carry_0[1]),
        .I3(p10__59_carry_0[2]),
        .I4(r1_1[0]),
        .I5(r1_1[1]),
        .O(\k10_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p10__0_carry_i_13
       (.I0(r1_1[0]),
        .I1(p10__59_carry_0[2]),
        .I2(p10__59_carry_0[1]),
        .I3(r1_1[1]),
        .I4(p10__59_carry_0[0]),
        .I5(r1_1[2]),
        .O(\k10_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p10__0_carry_i_14
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[0]),
        .I2(p10__59_carry_0[1]),
        .I3(r1_1[0]),
        .O(\k10_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__0_carry_i_15
       (.I0(r1_1[0]),
        .I1(p10__59_carry_0[0]),
        .O(\k10_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__0_carry_i_16
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[2]),
        .O(p10__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p10__0_carry_i_17
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[1]),
        .O(p10__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__0_carry_i_18
       (.I0(r1_1[4]),
        .I1(p10__59_carry_0[0]),
        .O(p10__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p10__0_carry_i_19
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[0]),
        .I2(r1_1[3]),
        .I3(p10__59_carry_0[2]),
        .I4(r1_1[4]),
        .I5(p10__59_carry_0[1]),
        .O(p10__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p10__0_carry_i_2
       (.I0(r1_1[4]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[2]),
        .I3(p10__59_carry_0[1]),
        .I4(r1_1[5]),
        .I5(p10__59_carry_0[0]),
        .O(\r1_1_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__0_carry_i_20
       (.I0(r1_1[3]),
        .I1(p10__59_carry_0[0]),
        .O(p10__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p10__0_carry_i_3
       (.I0(r1_1[2]),
        .I1(p10__59_carry_0[2]),
        .I2(r1_1[4]),
        .I3(p10__59_carry_0[0]),
        .I4(r1_1[3]),
        .I5(p10__59_carry_0[1]),
        .O(\r1_1_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p10__0_carry_i_4
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[2]),
        .I2(r1_1[3]),
        .I3(p10__59_carry_0[0]),
        .I4(r1_1[2]),
        .I5(p10__59_carry_0[1]),
        .O(\r1_1_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p10__0_carry_i_5
       (.I0(r1_1[2]),
        .I1(p10__59_carry_0[1]),
        .I2(r1_1[1]),
        .I3(p10__59_carry_0[2]),
        .I4(r1_1[3]),
        .I5(p10__59_carry_0[0]),
        .O(\r1_1_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p10__0_carry_i_6
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[1]),
        .I2(p10__59_carry_0[2]),
        .I3(r1_1[0]),
        .O(\r1_1_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__0_carry_i_7
       (.I0(p10__59_carry_0[0]),
        .I1(r1_1[1]),
        .O(\r1_1_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p10__0_carry_i_8
       (.I0(\r1_1_reg[5]_0 [6]),
        .I1(p10__59_carry_0[1]),
        .I2(r1_1[6]),
        .I3(p10__0_carry_i_16_n_0),
        .I4(r1_1[7]),
        .I5(p10__59_carry_0[0]),
        .O(\k10_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p10__0_carry_i_9
       (.I0(\r1_1_reg[5]_0 [5]),
        .I1(p10__0_carry_i_17_n_0),
        .I2(p10__59_carry_0[2]),
        .I3(r1_1[4]),
        .I4(r1_1[6]),
        .I5(p10__59_carry_0[0]),
        .O(\k10_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p10__30_carry__0_i_1
       (.I0(p10__59_carry_0[4]),
        .I1(r1_1[7]),
        .I2(p10__59_carry_0[5]),
        .I3(r1_1[6]),
        .O(\k10_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p10__30_carry__0_i_2
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[5]),
        .I2(r1_1[7]),
        .I3(p10__59_carry_0[3]),
        .I4(p10__59_carry_0[4]),
        .I5(r1_1[6]),
        .O(\k10_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p10__30_carry__0_i_3
       (.I0(r1_1[6]),
        .I1(p10__59_carry_0[4]),
        .I2(p10__59_carry_0[5]),
        .I3(r1_1[7]),
        .O(\r1_1_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p10__30_carry__0_i_4
       (.I0(p10__59_carry_0[3]),
        .I1(r1_1[5]),
        .I2(r1_1[6]),
        .I3(p10__59_carry_0[5]),
        .I4(r1_1[7]),
        .I5(p10__59_carry_0[4]),
        .O(\r1_1_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p10__30_carry_i_1
       (.I0(r1_1[5]),
        .I1(r1_1[4]),
        .I2(p10__59_carry_0[5]),
        .I3(p10__59_carry_0[4]),
        .I4(p10__59_carry_0[3]),
        .I5(r1_1[6]),
        .O(\r1_1_reg[5]_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p10__30_carry_i_10
       (.I0(p10__59_carry_0[4]),
        .I1(r1_1[3]),
        .I2(p10__30_carry_i_18_n_0),
        .I3(p10__59_carry_0[5]),
        .I4(r1_1[2]),
        .I5(p10__30_carry_i_19_n_0),
        .O(\k10_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p10__30_carry_i_11
       (.I0(\r1_1_reg[5]_1 [3]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[4]),
        .I3(r1_1[2]),
        .I4(p10__59_carry_0[5]),
        .I5(p10__30_carry_i_18_n_0),
        .O(\k10_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p10__30_carry_i_12
       (.I0(r1_1[2]),
        .I1(p10__30_carry_i_20_n_0),
        .I2(p10__59_carry_0[4]),
        .I3(p10__59_carry_0[5]),
        .I4(r1_1[0]),
        .I5(r1_1[1]),
        .O(\k10_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p10__30_carry_i_13
       (.I0(r1_1[0]),
        .I1(p10__59_carry_0[5]),
        .I2(p10__59_carry_0[4]),
        .I3(r1_1[1]),
        .I4(p10__59_carry_0[3]),
        .I5(r1_1[2]),
        .O(\k10_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p10__30_carry_i_14
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[3]),
        .I2(p10__59_carry_0[4]),
        .I3(r1_1[0]),
        .O(\k10_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__30_carry_i_15
       (.I0(p10__59_carry_0[3]),
        .I1(r1_1[0]),
        .O(\k10_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__30_carry_i_16
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[5]),
        .O(p10__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p10__30_carry_i_17
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[4]),
        .O(p10__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__30_carry_i_18
       (.I0(r1_1[4]),
        .I1(p10__59_carry_0[3]),
        .O(p10__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p10__30_carry_i_19
       (.I0(r1_1[5]),
        .I1(p10__59_carry_0[3]),
        .I2(r1_1[3]),
        .I3(p10__59_carry_0[5]),
        .I4(r1_1[4]),
        .I5(p10__59_carry_0[4]),
        .O(p10__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p10__30_carry_i_2
       (.I0(r1_1[4]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[5]),
        .I3(p10__59_carry_0[4]),
        .I4(r1_1[5]),
        .I5(p10__59_carry_0[3]),
        .O(\r1_1_reg[5]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p10__30_carry_i_20
       (.I0(r1_1[3]),
        .I1(p10__59_carry_0[3]),
        .O(p10__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p10__30_carry_i_3
       (.I0(r1_1[2]),
        .I1(p10__59_carry_0[5]),
        .I2(r1_1[4]),
        .I3(p10__59_carry_0[3]),
        .I4(r1_1[3]),
        .I5(p10__59_carry_0[4]),
        .O(\r1_1_reg[5]_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p10__30_carry_i_4
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[5]),
        .I2(r1_1[3]),
        .I3(p10__59_carry_0[3]),
        .I4(r1_1[2]),
        .I5(p10__59_carry_0[4]),
        .O(\r1_1_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p10__30_carry_i_5
       (.I0(r1_1[2]),
        .I1(p10__59_carry_0[4]),
        .I2(r1_1[1]),
        .I3(p10__59_carry_0[5]),
        .I4(r1_1[3]),
        .I5(p10__59_carry_0[3]),
        .O(\r1_1_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p10__30_carry_i_6
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[4]),
        .I2(p10__59_carry_0[5]),
        .I3(r1_1[0]),
        .O(\r1_1_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__30_carry_i_7
       (.I0(p10__59_carry_0[3]),
        .I1(r1_1[1]),
        .O(\r1_1_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p10__30_carry_i_8
       (.I0(\r1_1_reg[5]_1 [6]),
        .I1(p10__59_carry_0[4]),
        .I2(r1_1[6]),
        .I3(p10__30_carry_i_16_n_0),
        .I4(r1_1[7]),
        .I5(p10__59_carry_0[3]),
        .O(\k10_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p10__30_carry_i_9
       (.I0(\r1_1_reg[5]_1 [5]),
        .I1(p10__30_carry_i_17_n_0),
        .I2(p10__59_carry_0[5]),
        .I3(r1_1[4]),
        .I4(r1_1[6]),
        .I5(p10__59_carry_0[3]),
        .O(\k10_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p10__59_carry__0_i_1
       (.I0(p10__59_carry_0[6]),
        .I1(r1_1[7]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[6]),
        .O(\k10_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p10__59_carry__0_i_2
       (.I0(r1_1[6]),
        .I1(p10__59_carry_0[6]),
        .I2(r1_1[7]),
        .I3(p10__59_carry_0[7]),
        .O(\r1_1_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p10__59_carry_i_1
       (.I0(p10__59_carry_0[6]),
        .I1(r1_1[6]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[5]),
        .O(\k10_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p10__59_carry_i_10
       (.I0(r1_1[3]),
        .I1(r1_1[4]),
        .I2(p10__59_carry_0[7]),
        .I3(p10__59_carry_0[6]),
        .I4(r1_1[5]),
        .O(\r1_1_reg[5]_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p10__59_carry_i_11
       (.I0(r1_1[2]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[7]),
        .I3(p10__59_carry_0[6]),
        .I4(r1_1[4]),
        .O(\r1_1_reg[5]_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p10__59_carry_i_12
       (.I0(r1_1[1]),
        .I1(r1_1[2]),
        .I2(p10__59_carry_0[7]),
        .I3(p10__59_carry_0[6]),
        .I4(r1_1[3]),
        .O(\r1_1_reg[5]_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p10__59_carry_i_13
       (.I0(p10__59_carry_0[7]),
        .I1(r1_1[1]),
        .I2(p10__59_carry_0[6]),
        .I3(r1_1[2]),
        .O(\r1_1_reg[5]_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p10__59_carry_i_14
       (.I0(r1_1[0]),
        .I1(p10__59_carry_0[7]),
        .I2(r1_1[1]),
        .I3(p10__59_carry_0[6]),
        .O(\r1_1_reg[5]_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__59_carry_i_15
       (.I0(r1_1[0]),
        .I1(p10__59_carry_0[6]),
        .O(\r1_1_reg[5]_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p10__59_carry_i_2
       (.I0(p10__59_carry_0[6]),
        .I1(r1_1[5]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[4]),
        .O(\k10_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p10__59_carry_i_3
       (.I0(p10__59_carry_0[6]),
        .I1(r1_1[4]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[3]),
        .O(\k10_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p10__59_carry_i_4
       (.I0(p10__59_carry_0[6]),
        .I1(r1_1[3]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[2]),
        .O(\k10_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p10__59_carry_i_5
       (.I0(p10__59_carry_0[7]),
        .I1(r1_1[1]),
        .O(\k10_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__59_carry_i_6
       (.I0(r1_1[1]),
        .I1(p10__59_carry_0[7]),
        .O(\k10_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p10__59_carry_i_7
       (.I0(p10__59_carry_0[7]),
        .I1(r1_1[0]),
        .O(\k10_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p10__59_carry_i_8
       (.I0(r1_1[5]),
        .I1(r1_1[6]),
        .I2(p10__59_carry_0[7]),
        .I3(r1_1[7]),
        .I4(p10__59_carry_0[6]),
        .O(\r1_1_reg[5]_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p10__59_carry_i_9
       (.I0(r1_1[4]),
        .I1(r1_1[5]),
        .I2(p10__59_carry_0[7]),
        .I3(p10__59_carry_0[6]),
        .I4(r1_1[6]),
        .O(\r1_1_reg[5]_2 [6]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__86_carry__0_i_1
       (.I0(p10__86_carry__0[1]),
        .I1(p10__86_carry__0_0[1]),
        .O(p10__59_carry[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p10__86_carry__0_i_2
       (.I0(p10__86_carry__0[0]),
        .I1(p10__86_carry__0_0[0]),
        .O(p10__59_carry[0]));
  LUT3 #(
    .INIT(8'h78)) 
    p10__86_carry__0_i_3
       (.I0(p10__86_carry__0_0[2]),
        .I1(p10__86_carry__0_1),
        .I2(p10__86_carry__0_2),
        .O(p10__59_carry__0));
  LUT4 #(
    .INIT(16'h7000)) 
    p11__0_carry__0_i_1
       (.I0(p11__59_carry_0[1]),
        .I1(r1_0[7]),
        .I2(p11__59_carry_0[2]),
        .I3(r1_0[6]),
        .O(\k11_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p11__0_carry__0_i_2
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[2]),
        .I2(r1_0[7]),
        .I3(p11__59_carry_0[0]),
        .I4(p11__59_carry_0[1]),
        .I5(r1_0[6]),
        .O(\k11_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p11__0_carry__0_i_3
       (.I0(r1_0[6]),
        .I1(p11__59_carry_0[1]),
        .I2(p11__59_carry_0[2]),
        .I3(r1_0[7]),
        .O(\r1_0_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p11__0_carry__0_i_4
       (.I0(p11__59_carry_0[0]),
        .I1(r1_0[5]),
        .I2(r1_0[6]),
        .I3(p11__59_carry_0[2]),
        .I4(r1_0[7]),
        .I5(p11__59_carry_0[1]),
        .O(\r1_0_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p11__0_carry_i_1
       (.I0(r1_0[5]),
        .I1(r1_0[4]),
        .I2(p11__59_carry_0[2]),
        .I3(p11__59_carry_0[1]),
        .I4(p11__59_carry_0[0]),
        .I5(r1_0[6]),
        .O(\r1_0_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p11__0_carry_i_10
       (.I0(p11__59_carry_0[1]),
        .I1(r1_0[3]),
        .I2(p11__0_carry_i_18_n_0),
        .I3(p11__59_carry_0[2]),
        .I4(r1_0[2]),
        .I5(p11__0_carry_i_19_n_0),
        .O(\k11_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p11__0_carry_i_11
       (.I0(\r1_0_reg[5]_0 [3]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[1]),
        .I3(r1_0[2]),
        .I4(p11__59_carry_0[2]),
        .I5(p11__0_carry_i_18_n_0),
        .O(\k11_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p11__0_carry_i_12
       (.I0(r1_0[2]),
        .I1(p11__0_carry_i_20_n_0),
        .I2(p11__59_carry_0[1]),
        .I3(p11__59_carry_0[2]),
        .I4(r1_0[0]),
        .I5(r1_0[1]),
        .O(\k11_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p11__0_carry_i_13
       (.I0(r1_0[0]),
        .I1(p11__59_carry_0[2]),
        .I2(p11__59_carry_0[1]),
        .I3(r1_0[1]),
        .I4(p11__59_carry_0[0]),
        .I5(r1_0[2]),
        .O(\k11_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p11__0_carry_i_14
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[0]),
        .I2(p11__59_carry_0[1]),
        .I3(r1_0[0]),
        .O(\k11_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__0_carry_i_15
       (.I0(p11__59_carry_0[0]),
        .I1(r1_0[0]),
        .O(\k11_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__0_carry_i_16
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[2]),
        .O(p11__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p11__0_carry_i_17
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[1]),
        .O(p11__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__0_carry_i_18
       (.I0(r1_0[4]),
        .I1(p11__59_carry_0[0]),
        .O(p11__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p11__0_carry_i_19
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[0]),
        .I2(r1_0[3]),
        .I3(p11__59_carry_0[2]),
        .I4(r1_0[4]),
        .I5(p11__59_carry_0[1]),
        .O(p11__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p11__0_carry_i_2
       (.I0(r1_0[4]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[2]),
        .I3(p11__59_carry_0[1]),
        .I4(r1_0[5]),
        .I5(p11__59_carry_0[0]),
        .O(\r1_0_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__0_carry_i_20
       (.I0(r1_0[3]),
        .I1(p11__59_carry_0[0]),
        .O(p11__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p11__0_carry_i_3
       (.I0(r1_0[2]),
        .I1(p11__59_carry_0[2]),
        .I2(r1_0[4]),
        .I3(p11__59_carry_0[0]),
        .I4(r1_0[3]),
        .I5(p11__59_carry_0[1]),
        .O(\r1_0_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p11__0_carry_i_4
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[2]),
        .I2(r1_0[3]),
        .I3(p11__59_carry_0[0]),
        .I4(r1_0[2]),
        .I5(p11__59_carry_0[1]),
        .O(\r1_0_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p11__0_carry_i_5
       (.I0(r1_0[2]),
        .I1(p11__59_carry_0[1]),
        .I2(r1_0[1]),
        .I3(p11__59_carry_0[2]),
        .I4(r1_0[3]),
        .I5(p11__59_carry_0[0]),
        .O(\r1_0_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p11__0_carry_i_6
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[1]),
        .I2(p11__59_carry_0[2]),
        .I3(r1_0[0]),
        .O(\r1_0_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__0_carry_i_7
       (.I0(p11__59_carry_0[0]),
        .I1(r1_0[1]),
        .O(\r1_0_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p11__0_carry_i_8
       (.I0(\r1_0_reg[5]_0 [6]),
        .I1(p11__59_carry_0[1]),
        .I2(r1_0[6]),
        .I3(p11__0_carry_i_16_n_0),
        .I4(r1_0[7]),
        .I5(p11__59_carry_0[0]),
        .O(\k11_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p11__0_carry_i_9
       (.I0(\r1_0_reg[5]_0 [5]),
        .I1(p11__0_carry_i_17_n_0),
        .I2(p11__59_carry_0[2]),
        .I3(r1_0[4]),
        .I4(r1_0[6]),
        .I5(p11__59_carry_0[0]),
        .O(\k11_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p11__30_carry__0_i_1
       (.I0(p11__59_carry_0[4]),
        .I1(r1_0[7]),
        .I2(p11__59_carry_0[5]),
        .I3(r1_0[6]),
        .O(\k11_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p11__30_carry__0_i_2
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[5]),
        .I2(r1_0[7]),
        .I3(p11__59_carry_0[3]),
        .I4(p11__59_carry_0[4]),
        .I5(r1_0[6]),
        .O(\k11_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p11__30_carry__0_i_3
       (.I0(r1_0[6]),
        .I1(p11__59_carry_0[4]),
        .I2(p11__59_carry_0[5]),
        .I3(r1_0[7]),
        .O(\r1_0_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p11__30_carry__0_i_4
       (.I0(p11__59_carry_0[3]),
        .I1(r1_0[5]),
        .I2(r1_0[6]),
        .I3(p11__59_carry_0[5]),
        .I4(r1_0[7]),
        .I5(p11__59_carry_0[4]),
        .O(\r1_0_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p11__30_carry_i_1
       (.I0(r1_0[5]),
        .I1(r1_0[4]),
        .I2(p11__59_carry_0[5]),
        .I3(p11__59_carry_0[4]),
        .I4(p11__59_carry_0[3]),
        .I5(r1_0[6]),
        .O(\r1_0_reg[5]_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p11__30_carry_i_10
       (.I0(p11__59_carry_0[4]),
        .I1(r1_0[3]),
        .I2(p11__30_carry_i_18_n_0),
        .I3(p11__59_carry_0[5]),
        .I4(r1_0[2]),
        .I5(p11__30_carry_i_19_n_0),
        .O(\k11_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p11__30_carry_i_11
       (.I0(\r1_0_reg[5]_1 [3]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[4]),
        .I3(r1_0[2]),
        .I4(p11__59_carry_0[5]),
        .I5(p11__30_carry_i_18_n_0),
        .O(\k11_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p11__30_carry_i_12
       (.I0(r1_0[2]),
        .I1(p11__30_carry_i_20_n_0),
        .I2(p11__59_carry_0[4]),
        .I3(p11__59_carry_0[5]),
        .I4(r1_0[0]),
        .I5(r1_0[1]),
        .O(\k11_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p11__30_carry_i_13
       (.I0(r1_0[0]),
        .I1(p11__59_carry_0[5]),
        .I2(p11__59_carry_0[4]),
        .I3(r1_0[1]),
        .I4(p11__59_carry_0[3]),
        .I5(r1_0[2]),
        .O(\k11_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p11__30_carry_i_14
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[3]),
        .I2(p11__59_carry_0[4]),
        .I3(r1_0[0]),
        .O(\k11_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__30_carry_i_15
       (.I0(p11__59_carry_0[3]),
        .I1(r1_0[0]),
        .O(\k11_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__30_carry_i_16
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[5]),
        .O(p11__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p11__30_carry_i_17
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[4]),
        .O(p11__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__30_carry_i_18
       (.I0(r1_0[4]),
        .I1(p11__59_carry_0[3]),
        .O(p11__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p11__30_carry_i_19
       (.I0(r1_0[5]),
        .I1(p11__59_carry_0[3]),
        .I2(r1_0[3]),
        .I3(p11__59_carry_0[5]),
        .I4(r1_0[4]),
        .I5(p11__59_carry_0[4]),
        .O(p11__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p11__30_carry_i_2
       (.I0(r1_0[4]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[5]),
        .I3(p11__59_carry_0[4]),
        .I4(r1_0[5]),
        .I5(p11__59_carry_0[3]),
        .O(\r1_0_reg[5]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p11__30_carry_i_20
       (.I0(r1_0[3]),
        .I1(p11__59_carry_0[3]),
        .O(p11__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p11__30_carry_i_3
       (.I0(r1_0[2]),
        .I1(p11__59_carry_0[5]),
        .I2(r1_0[4]),
        .I3(p11__59_carry_0[3]),
        .I4(r1_0[3]),
        .I5(p11__59_carry_0[4]),
        .O(\r1_0_reg[5]_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p11__30_carry_i_4
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[5]),
        .I2(r1_0[3]),
        .I3(p11__59_carry_0[3]),
        .I4(r1_0[2]),
        .I5(p11__59_carry_0[4]),
        .O(\r1_0_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p11__30_carry_i_5
       (.I0(r1_0[2]),
        .I1(p11__59_carry_0[4]),
        .I2(r1_0[1]),
        .I3(p11__59_carry_0[5]),
        .I4(r1_0[3]),
        .I5(p11__59_carry_0[3]),
        .O(\r1_0_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p11__30_carry_i_6
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[4]),
        .I2(p11__59_carry_0[5]),
        .I3(r1_0[0]),
        .O(\r1_0_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__30_carry_i_7
       (.I0(p11__59_carry_0[3]),
        .I1(r1_0[1]),
        .O(\r1_0_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p11__30_carry_i_8
       (.I0(\r1_0_reg[5]_1 [6]),
        .I1(p11__59_carry_0[4]),
        .I2(r1_0[6]),
        .I3(p11__30_carry_i_16_n_0),
        .I4(r1_0[7]),
        .I5(p11__59_carry_0[3]),
        .O(\k11_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p11__30_carry_i_9
       (.I0(\r1_0_reg[5]_1 [5]),
        .I1(p11__30_carry_i_17_n_0),
        .I2(p11__59_carry_0[5]),
        .I3(r1_0[4]),
        .I4(r1_0[6]),
        .I5(p11__59_carry_0[3]),
        .O(\k11_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p11__59_carry__0_i_1
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[7]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[6]),
        .O(\k11_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p11__59_carry__0_i_2
       (.I0(r1_0[6]),
        .I1(p11__59_carry_0[6]),
        .I2(r1_0[7]),
        .I3(p11__59_carry_0[7]),
        .O(\r1_0_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p11__59_carry_i_1
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[6]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[5]),
        .O(\k11_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p11__59_carry_i_10
       (.I0(r1_0[3]),
        .I1(r1_0[4]),
        .I2(p11__59_carry_0[7]),
        .I3(p11__59_carry_0[6]),
        .I4(r1_0[5]),
        .O(\r1_0_reg[5]_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p11__59_carry_i_11
       (.I0(r1_0[2]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[7]),
        .I3(p11__59_carry_0[6]),
        .I4(r1_0[4]),
        .O(\r1_0_reg[5]_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p11__59_carry_i_12
       (.I0(r1_0[1]),
        .I1(r1_0[2]),
        .I2(p11__59_carry_0[7]),
        .I3(p11__59_carry_0[6]),
        .I4(r1_0[3]),
        .O(\r1_0_reg[5]_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p11__59_carry_i_13
       (.I0(p11__59_carry_0[7]),
        .I1(r1_0[1]),
        .I2(p11__59_carry_0[6]),
        .I3(r1_0[2]),
        .O(\r1_0_reg[5]_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p11__59_carry_i_14
       (.I0(r1_0[0]),
        .I1(p11__59_carry_0[7]),
        .I2(r1_0[1]),
        .I3(p11__59_carry_0[6]),
        .O(\r1_0_reg[5]_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__59_carry_i_15
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[0]),
        .O(\r1_0_reg[5]_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p11__59_carry_i_2
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[5]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[4]),
        .O(\k11_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p11__59_carry_i_3
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[4]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[3]),
        .O(\k11_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p11__59_carry_i_4
       (.I0(p11__59_carry_0[6]),
        .I1(r1_0[3]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[2]),
        .O(\k11_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p11__59_carry_i_5
       (.I0(p11__59_carry_0[7]),
        .I1(r1_0[1]),
        .O(\k11_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__59_carry_i_6
       (.I0(r1_0[1]),
        .I1(p11__59_carry_0[7]),
        .O(\k11_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p11__59_carry_i_7
       (.I0(p11__59_carry_0[7]),
        .I1(r1_0[0]),
        .O(\k11_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p11__59_carry_i_8
       (.I0(r1_0[5]),
        .I1(r1_0[6]),
        .I2(p11__59_carry_0[7]),
        .I3(r1_0[7]),
        .I4(p11__59_carry_0[6]),
        .O(\r1_0_reg[5]_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p11__59_carry_i_9
       (.I0(r1_0[4]),
        .I1(r1_0[5]),
        .I2(p11__59_carry_0[7]),
        .I3(p11__59_carry_0[6]),
        .I4(r1_0[6]),
        .O(\r1_0_reg[5]_2 [6]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__86_carry__0_i_1
       (.I0(p11__86_carry__0[1]),
        .I1(p11__86_carry__0_0[1]),
        .O(p11__59_carry[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p11__86_carry__0_i_2
       (.I0(p11__86_carry__0[0]),
        .I1(p11__86_carry__0_0[0]),
        .O(p11__59_carry[0]));
  LUT3 #(
    .INIT(8'h78)) 
    p11__86_carry__0_i_3
       (.I0(p11__86_carry__0_0[2]),
        .I1(p11__86_carry__0_1),
        .I2(p11__86_carry__0_2),
        .O(p11__59_carry__0));
  LUT4 #(
    .INIT(16'h7000)) 
    p12__0_carry__0_i_1
       (.I0(p12__59_carry_0[1]),
        .I1(\line1_reg[31] [7]),
        .I2(p12__59_carry_0[2]),
        .I3(\line1_reg[31] [6]),
        .O(\k12_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p12__0_carry__0_i_2
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[2]),
        .I2(\line1_reg[31] [7]),
        .I3(p12__59_carry_0[0]),
        .I4(p12__59_carry_0[1]),
        .I5(\line1_reg[31] [6]),
        .O(\k12_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p12__0_carry__0_i_3
       (.I0(\line1_reg[31] [6]),
        .I1(p12__59_carry_0[1]),
        .I2(p12__59_carry_0[2]),
        .I3(\line1_reg[31] [7]),
        .O(\line1_reg[31][6]__0_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p12__0_carry__0_i_4
       (.I0(p12__59_carry_0[0]),
        .I1(\line1_reg[31] [5]),
        .I2(\line1_reg[31] [6]),
        .I3(p12__59_carry_0[2]),
        .I4(\line1_reg[31] [7]),
        .I5(p12__59_carry_0[1]),
        .O(\line1_reg[31][6]__0_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p12__0_carry_i_1
       (.I0(\line1_reg[31] [5]),
        .I1(\line1_reg[31] [4]),
        .I2(p12__59_carry_0[2]),
        .I3(p12__59_carry_0[1]),
        .I4(p12__59_carry_0[0]),
        .I5(\line1_reg[31] [6]),
        .O(\line1_reg[31][5]__0_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p12__0_carry_i_10
       (.I0(p12__59_carry_0[1]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__0_carry_i_18_n_0),
        .I3(p12__59_carry_0[2]),
        .I4(\line1_reg[31] [2]),
        .I5(p12__0_carry_i_19_n_0),
        .O(\k12_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p12__0_carry_i_11
       (.I0(\line1_reg[31][5]__0_0 [3]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[1]),
        .I3(\line1_reg[31] [2]),
        .I4(p12__59_carry_0[2]),
        .I5(p12__0_carry_i_18_n_0),
        .O(\k12_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p12__0_carry_i_12
       (.I0(\line1_reg[31] [2]),
        .I1(p12__0_carry_i_20_n_0),
        .I2(p12__59_carry_0[1]),
        .I3(p12__59_carry_0[2]),
        .I4(\line1_reg[31] [0]),
        .I5(\line1_reg[31] [1]),
        .O(\k12_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p12__0_carry_i_13
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[2]),
        .I2(p12__59_carry_0[1]),
        .I3(\line1_reg[31] [1]),
        .I4(p12__59_carry_0[0]),
        .I5(\line1_reg[31] [2]),
        .O(\k12_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p12__0_carry_i_14
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[0]),
        .I2(p12__59_carry_0[1]),
        .I3(\line1_reg[31] [0]),
        .O(\k12_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__0_carry_i_15
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[0]),
        .O(\k12_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__0_carry_i_16
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[2]),
        .O(p12__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p12__0_carry_i_17
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[1]),
        .O(p12__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__0_carry_i_18
       (.I0(\line1_reg[31] [4]),
        .I1(p12__59_carry_0[0]),
        .O(p12__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p12__0_carry_i_19
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[0]),
        .I2(\line1_reg[31] [3]),
        .I3(p12__59_carry_0[2]),
        .I4(\line1_reg[31] [4]),
        .I5(p12__59_carry_0[1]),
        .O(p12__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p12__0_carry_i_2
       (.I0(\line1_reg[31] [4]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[2]),
        .I3(p12__59_carry_0[1]),
        .I4(\line1_reg[31] [5]),
        .I5(p12__59_carry_0[0]),
        .O(\line1_reg[31][5]__0_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__0_carry_i_20
       (.I0(\line1_reg[31] [3]),
        .I1(p12__59_carry_0[0]),
        .O(p12__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p12__0_carry_i_3
       (.I0(\line1_reg[31] [2]),
        .I1(p12__59_carry_0[2]),
        .I2(\line1_reg[31] [4]),
        .I3(p12__59_carry_0[0]),
        .I4(\line1_reg[31] [3]),
        .I5(p12__59_carry_0[1]),
        .O(\line1_reg[31][5]__0_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p12__0_carry_i_4
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[2]),
        .I2(\line1_reg[31] [3]),
        .I3(p12__59_carry_0[0]),
        .I4(\line1_reg[31] [2]),
        .I5(p12__59_carry_0[1]),
        .O(\line1_reg[31][5]__0_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p12__0_carry_i_5
       (.I0(\line1_reg[31] [2]),
        .I1(p12__59_carry_0[1]),
        .I2(\line1_reg[31] [1]),
        .I3(p12__59_carry_0[2]),
        .I4(\line1_reg[31] [3]),
        .I5(p12__59_carry_0[0]),
        .O(\line1_reg[31][5]__0_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p12__0_carry_i_6
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[1]),
        .I2(p12__59_carry_0[2]),
        .I3(\line1_reg[31] [0]),
        .O(\line1_reg[31][5]__0_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__0_carry_i_7
       (.I0(p12__59_carry_0[0]),
        .I1(\line1_reg[31] [1]),
        .O(\line1_reg[31][5]__0_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p12__0_carry_i_8
       (.I0(\line1_reg[31][5]__0_0 [6]),
        .I1(p12__59_carry_0[1]),
        .I2(\line1_reg[31] [6]),
        .I3(p12__0_carry_i_16_n_0),
        .I4(\line1_reg[31] [7]),
        .I5(p12__59_carry_0[0]),
        .O(\k12_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p12__0_carry_i_9
       (.I0(\line1_reg[31][5]__0_0 [5]),
        .I1(p12__0_carry_i_17_n_0),
        .I2(p12__59_carry_0[2]),
        .I3(\line1_reg[31] [4]),
        .I4(\line1_reg[31] [6]),
        .I5(p12__59_carry_0[0]),
        .O(\k12_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p12__30_carry__0_i_1
       (.I0(p12__59_carry_0[4]),
        .I1(\line1_reg[31] [7]),
        .I2(p12__59_carry_0[5]),
        .I3(\line1_reg[31] [6]),
        .O(\k12_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p12__30_carry__0_i_2
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[5]),
        .I2(\line1_reg[31] [7]),
        .I3(p12__59_carry_0[3]),
        .I4(p12__59_carry_0[4]),
        .I5(\line1_reg[31] [6]),
        .O(\k12_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p12__30_carry__0_i_3
       (.I0(\line1_reg[31] [6]),
        .I1(p12__59_carry_0[4]),
        .I2(p12__59_carry_0[5]),
        .I3(\line1_reg[31] [7]),
        .O(\line1_reg[31][6]__0_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p12__30_carry__0_i_4
       (.I0(p12__59_carry_0[3]),
        .I1(\line1_reg[31] [5]),
        .I2(\line1_reg[31] [6]),
        .I3(p12__59_carry_0[5]),
        .I4(\line1_reg[31] [7]),
        .I5(p12__59_carry_0[4]),
        .O(\line1_reg[31][6]__0_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p12__30_carry_i_1
       (.I0(\line1_reg[31] [5]),
        .I1(\line1_reg[31] [4]),
        .I2(p12__59_carry_0[5]),
        .I3(p12__59_carry_0[4]),
        .I4(p12__59_carry_0[3]),
        .I5(\line1_reg[31] [6]),
        .O(\line1_reg[31][5]__0_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p12__30_carry_i_10
       (.I0(p12__59_carry_0[4]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__30_carry_i_18_n_0),
        .I3(p12__59_carry_0[5]),
        .I4(\line1_reg[31] [2]),
        .I5(p12__30_carry_i_19_n_0),
        .O(\k12_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p12__30_carry_i_11
       (.I0(\line1_reg[31][5]__0_1 [3]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[4]),
        .I3(\line1_reg[31] [2]),
        .I4(p12__59_carry_0[5]),
        .I5(p12__30_carry_i_18_n_0),
        .O(\k12_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p12__30_carry_i_12
       (.I0(\line1_reg[31] [2]),
        .I1(p12__30_carry_i_20_n_0),
        .I2(p12__59_carry_0[4]),
        .I3(p12__59_carry_0[5]),
        .I4(\line1_reg[31] [0]),
        .I5(\line1_reg[31] [1]),
        .O(\k12_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p12__30_carry_i_13
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[5]),
        .I2(p12__59_carry_0[4]),
        .I3(\line1_reg[31] [1]),
        .I4(p12__59_carry_0[3]),
        .I5(\line1_reg[31] [2]),
        .O(\k12_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p12__30_carry_i_14
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[3]),
        .I2(p12__59_carry_0[4]),
        .I3(\line1_reg[31] [0]),
        .O(\k12_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__30_carry_i_15
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[3]),
        .O(\k12_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__30_carry_i_16
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[5]),
        .O(p12__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p12__30_carry_i_17
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[4]),
        .O(p12__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__30_carry_i_18
       (.I0(\line1_reg[31] [4]),
        .I1(p12__59_carry_0[3]),
        .O(p12__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p12__30_carry_i_19
       (.I0(\line1_reg[31] [5]),
        .I1(p12__59_carry_0[3]),
        .I2(\line1_reg[31] [3]),
        .I3(p12__59_carry_0[5]),
        .I4(\line1_reg[31] [4]),
        .I5(p12__59_carry_0[4]),
        .O(p12__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p12__30_carry_i_2
       (.I0(\line1_reg[31] [4]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[5]),
        .I3(p12__59_carry_0[4]),
        .I4(\line1_reg[31] [5]),
        .I5(p12__59_carry_0[3]),
        .O(\line1_reg[31][5]__0_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p12__30_carry_i_20
       (.I0(\line1_reg[31] [3]),
        .I1(p12__59_carry_0[3]),
        .O(p12__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p12__30_carry_i_3
       (.I0(\line1_reg[31] [2]),
        .I1(p12__59_carry_0[5]),
        .I2(\line1_reg[31] [4]),
        .I3(p12__59_carry_0[3]),
        .I4(\line1_reg[31] [3]),
        .I5(p12__59_carry_0[4]),
        .O(\line1_reg[31][5]__0_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p12__30_carry_i_4
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[5]),
        .I2(\line1_reg[31] [3]),
        .I3(p12__59_carry_0[3]),
        .I4(\line1_reg[31] [2]),
        .I5(p12__59_carry_0[4]),
        .O(\line1_reg[31][5]__0_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p12__30_carry_i_5
       (.I0(\line1_reg[31] [2]),
        .I1(p12__59_carry_0[4]),
        .I2(\line1_reg[31] [1]),
        .I3(p12__59_carry_0[5]),
        .I4(\line1_reg[31] [3]),
        .I5(p12__59_carry_0[3]),
        .O(\line1_reg[31][5]__0_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p12__30_carry_i_6
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[4]),
        .I2(p12__59_carry_0[5]),
        .I3(\line1_reg[31] [0]),
        .O(\line1_reg[31][5]__0_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__30_carry_i_7
       (.I0(p12__59_carry_0[3]),
        .I1(\line1_reg[31] [1]),
        .O(\line1_reg[31][5]__0_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p12__30_carry_i_8
       (.I0(\line1_reg[31][5]__0_1 [6]),
        .I1(p12__59_carry_0[4]),
        .I2(\line1_reg[31] [6]),
        .I3(p12__30_carry_i_16_n_0),
        .I4(\line1_reg[31] [7]),
        .I5(p12__59_carry_0[3]),
        .O(\k12_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p12__30_carry_i_9
       (.I0(\line1_reg[31][5]__0_1 [5]),
        .I1(p12__30_carry_i_17_n_0),
        .I2(p12__59_carry_0[5]),
        .I3(\line1_reg[31] [4]),
        .I4(\line1_reg[31] [6]),
        .I5(p12__59_carry_0[3]),
        .O(\k12_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p12__59_carry__0_i_1
       (.I0(p12__59_carry_0[6]),
        .I1(\line1_reg[31] [7]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [6]),
        .O(\k12_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p12__59_carry__0_i_2
       (.I0(\line1_reg[31] [6]),
        .I1(p12__59_carry_0[6]),
        .I2(\line1_reg[31] [7]),
        .I3(p12__59_carry_0[7]),
        .O(\line1_reg[31][6]__0_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p12__59_carry_i_1
       (.I0(p12__59_carry_0[6]),
        .I1(\line1_reg[31] [6]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [5]),
        .O(\k12_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p12__59_carry_i_10
       (.I0(\line1_reg[31] [3]),
        .I1(\line1_reg[31] [4]),
        .I2(p12__59_carry_0[7]),
        .I3(p12__59_carry_0[6]),
        .I4(\line1_reg[31] [5]),
        .O(\line1_reg[31][5]__0_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p12__59_carry_i_11
       (.I0(\line1_reg[31] [2]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[7]),
        .I3(p12__59_carry_0[6]),
        .I4(\line1_reg[31] [4]),
        .O(\line1_reg[31][5]__0_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p12__59_carry_i_12
       (.I0(\line1_reg[31] [1]),
        .I1(\line1_reg[31] [2]),
        .I2(p12__59_carry_0[7]),
        .I3(p12__59_carry_0[6]),
        .I4(\line1_reg[31] [3]),
        .O(\line1_reg[31][5]__0_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p12__59_carry_i_13
       (.I0(p12__59_carry_0[7]),
        .I1(\line1_reg[31] [1]),
        .I2(p12__59_carry_0[6]),
        .I3(\line1_reg[31] [2]),
        .O(\line1_reg[31][5]__0_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p12__59_carry_i_14
       (.I0(p12__59_carry_0[7]),
        .I1(\line1_reg[31] [0]),
        .I2(\line1_reg[31] [1]),
        .I3(p12__59_carry_0[6]),
        .O(\line1_reg[31][5]__0_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__59_carry_i_15
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[6]),
        .O(\line1_reg[31][5]__0_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p12__59_carry_i_2
       (.I0(p12__59_carry_0[6]),
        .I1(\line1_reg[31] [5]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [4]),
        .O(\k12_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p12__59_carry_i_3
       (.I0(p12__59_carry_0[6]),
        .I1(\line1_reg[31] [4]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [3]),
        .O(\k12_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p12__59_carry_i_4
       (.I0(p12__59_carry_0[6]),
        .I1(\line1_reg[31] [3]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [2]),
        .O(\k12_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p12__59_carry_i_5
       (.I0(p12__59_carry_0[7]),
        .I1(\line1_reg[31] [1]),
        .O(\k12_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__59_carry_i_6
       (.I0(\line1_reg[31] [1]),
        .I1(p12__59_carry_0[7]),
        .O(\k12_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p12__59_carry_i_7
       (.I0(\line1_reg[31] [0]),
        .I1(p12__59_carry_0[7]),
        .O(\k12_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p12__59_carry_i_8
       (.I0(\line1_reg[31] [5]),
        .I1(\line1_reg[31] [6]),
        .I2(p12__59_carry_0[7]),
        .I3(\line1_reg[31] [7]),
        .I4(p12__59_carry_0[6]),
        .O(\line1_reg[31][5]__0_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p12__59_carry_i_9
       (.I0(\line1_reg[31] [4]),
        .I1(\line1_reg[31] [5]),
        .I2(p12__59_carry_0[7]),
        .I3(p12__59_carry_0[6]),
        .I4(\line1_reg[31] [6]),
        .O(\line1_reg[31][5]__0_2 [6]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__86_carry__0_i_1
       (.I0(p12__86_carry__0[1]),
        .I1(p12__86_carry__0_0[1]),
        .O(p12__59_carry[1]));
  LUT2 #(
    .INIT(4'h8)) 
    p12__86_carry__0_i_2
       (.I0(p12__86_carry__0[0]),
        .I1(p12__86_carry__0_0[0]),
        .O(p12__59_carry[0]));
  LUT3 #(
    .INIT(8'h78)) 
    p12__86_carry__0_i_3
       (.I0(p12__86_carry__0_0[2]),
        .I1(p12__86_carry__0_1),
        .I2(p12__86_carry__0_2),
        .O(p12__59_carry__0));
  LUT4 #(
    .INIT(16'h7000)) 
    p20__0_carry__0_i_1
       (.I0(p20__59_carry[1]),
        .I1(r2_1[7]),
        .I2(p20__59_carry[2]),
        .I3(r2_1[6]),
        .O(\k20_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p20__0_carry__0_i_2
       (.I0(r2_1[5]),
        .I1(p20__59_carry[2]),
        .I2(r2_1[7]),
        .I3(p20__59_carry[0]),
        .I4(p20__59_carry[1]),
        .I5(r2_1[6]),
        .O(\k20_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p20__0_carry__0_i_3
       (.I0(r2_1[6]),
        .I1(p20__59_carry[1]),
        .I2(p20__59_carry[2]),
        .I3(r2_1[7]),
        .O(\r2_1_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p20__0_carry__0_i_4
       (.I0(p20__59_carry[0]),
        .I1(r2_1[5]),
        .I2(r2_1[6]),
        .I3(p20__59_carry[2]),
        .I4(r2_1[7]),
        .I5(p20__59_carry[1]),
        .O(\r2_1_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p20__0_carry_i_1
       (.I0(r2_1[5]),
        .I1(r2_1[4]),
        .I2(p20__59_carry[2]),
        .I3(p20__59_carry[1]),
        .I4(p20__59_carry[0]),
        .I5(r2_1[6]),
        .O(\r2_1_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p20__0_carry_i_10
       (.I0(p20__59_carry[1]),
        .I1(r2_1[3]),
        .I2(p20__0_carry_i_18_n_0),
        .I3(p20__59_carry[2]),
        .I4(r2_1[2]),
        .I5(p20__0_carry_i_19_n_0),
        .O(\k20_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p20__0_carry_i_11
       (.I0(\r2_1_reg[5]_0 [3]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[1]),
        .I3(r2_1[2]),
        .I4(p20__59_carry[2]),
        .I5(p20__0_carry_i_18_n_0),
        .O(\k20_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p20__0_carry_i_12
       (.I0(r2_1[2]),
        .I1(p20__0_carry_i_20_n_0),
        .I2(p20__59_carry[1]),
        .I3(p20__59_carry[2]),
        .I4(r2_1[0]),
        .I5(r2_1[1]),
        .O(\k20_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p20__0_carry_i_13
       (.I0(r2_1[0]),
        .I1(p20__59_carry[2]),
        .I2(p20__59_carry[1]),
        .I3(r2_1[1]),
        .I4(p20__59_carry[0]),
        .I5(r2_1[2]),
        .O(\k20_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p20__0_carry_i_14
       (.I0(r2_1[1]),
        .I1(p20__59_carry[0]),
        .I2(p20__59_carry[1]),
        .I3(r2_1[0]),
        .O(\k20_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__0_carry_i_15
       (.I0(r2_1[0]),
        .I1(p20__59_carry[0]),
        .O(\k20_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__0_carry_i_16
       (.I0(r2_1[5]),
        .I1(p20__59_carry[2]),
        .O(p20__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p20__0_carry_i_17
       (.I0(r2_1[5]),
        .I1(p20__59_carry[1]),
        .O(p20__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__0_carry_i_18
       (.I0(r2_1[4]),
        .I1(p20__59_carry[0]),
        .O(p20__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p20__0_carry_i_19
       (.I0(r2_1[5]),
        .I1(p20__59_carry[0]),
        .I2(r2_1[3]),
        .I3(p20__59_carry[2]),
        .I4(r2_1[4]),
        .I5(p20__59_carry[1]),
        .O(p20__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p20__0_carry_i_2
       (.I0(r2_1[4]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[2]),
        .I3(p20__59_carry[1]),
        .I4(r2_1[5]),
        .I5(p20__59_carry[0]),
        .O(\r2_1_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__0_carry_i_20
       (.I0(r2_1[3]),
        .I1(p20__59_carry[0]),
        .O(p20__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p20__0_carry_i_3
       (.I0(r2_1[2]),
        .I1(p20__59_carry[2]),
        .I2(r2_1[4]),
        .I3(p20__59_carry[0]),
        .I4(r2_1[3]),
        .I5(p20__59_carry[1]),
        .O(\r2_1_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p20__0_carry_i_4
       (.I0(r2_1[1]),
        .I1(p20__59_carry[2]),
        .I2(r2_1[3]),
        .I3(p20__59_carry[0]),
        .I4(r2_1[2]),
        .I5(p20__59_carry[1]),
        .O(\r2_1_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p20__0_carry_i_5
       (.I0(r2_1[2]),
        .I1(p20__59_carry[1]),
        .I2(r2_1[1]),
        .I3(p20__59_carry[2]),
        .I4(r2_1[3]),
        .I5(p20__59_carry[0]),
        .O(\r2_1_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p20__0_carry_i_6
       (.I0(r2_1[1]),
        .I1(p20__59_carry[1]),
        .I2(p20__59_carry[2]),
        .I3(r2_1[0]),
        .O(\r2_1_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__0_carry_i_7
       (.I0(p20__59_carry[0]),
        .I1(r2_1[1]),
        .O(\r2_1_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p20__0_carry_i_8
       (.I0(\r2_1_reg[5]_0 [6]),
        .I1(p20__59_carry[1]),
        .I2(r2_1[6]),
        .I3(p20__0_carry_i_16_n_0),
        .I4(r2_1[7]),
        .I5(p20__59_carry[0]),
        .O(\k20_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p20__0_carry_i_9
       (.I0(\r2_1_reg[5]_0 [5]),
        .I1(p20__0_carry_i_17_n_0),
        .I2(p20__59_carry[2]),
        .I3(r2_1[4]),
        .I4(r2_1[6]),
        .I5(p20__59_carry[0]),
        .O(\k20_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p20__30_carry__0_i_1
       (.I0(p20__59_carry[4]),
        .I1(r2_1[7]),
        .I2(p20__59_carry[5]),
        .I3(r2_1[6]),
        .O(\k20_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p20__30_carry__0_i_2
       (.I0(r2_1[5]),
        .I1(p20__59_carry[5]),
        .I2(r2_1[7]),
        .I3(p20__59_carry[3]),
        .I4(p20__59_carry[4]),
        .I5(r2_1[6]),
        .O(\k20_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p20__30_carry__0_i_3
       (.I0(r2_1[6]),
        .I1(p20__59_carry[4]),
        .I2(p20__59_carry[5]),
        .I3(r2_1[7]),
        .O(\r2_1_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p20__30_carry__0_i_4
       (.I0(p20__59_carry[3]),
        .I1(r2_1[5]),
        .I2(r2_1[6]),
        .I3(p20__59_carry[5]),
        .I4(r2_1[7]),
        .I5(p20__59_carry[4]),
        .O(\r2_1_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p20__30_carry_i_1
       (.I0(r2_1[5]),
        .I1(r2_1[4]),
        .I2(p20__59_carry[5]),
        .I3(p20__59_carry[4]),
        .I4(p20__59_carry[3]),
        .I5(r2_1[6]),
        .O(\r2_1_reg[5]_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p20__30_carry_i_10
       (.I0(p20__59_carry[4]),
        .I1(r2_1[3]),
        .I2(p20__30_carry_i_18_n_0),
        .I3(p20__59_carry[5]),
        .I4(r2_1[2]),
        .I5(p20__30_carry_i_19_n_0),
        .O(\k20_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p20__30_carry_i_11
       (.I0(\r2_1_reg[5]_1 [3]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[4]),
        .I3(r2_1[2]),
        .I4(p20__59_carry[5]),
        .I5(p20__30_carry_i_18_n_0),
        .O(\k20_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p20__30_carry_i_12
       (.I0(r2_1[2]),
        .I1(p20__30_carry_i_20_n_0),
        .I2(p20__59_carry[4]),
        .I3(p20__59_carry[5]),
        .I4(r2_1[0]),
        .I5(r2_1[1]),
        .O(\k20_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p20__30_carry_i_13
       (.I0(r2_1[0]),
        .I1(p20__59_carry[5]),
        .I2(p20__59_carry[4]),
        .I3(r2_1[1]),
        .I4(p20__59_carry[3]),
        .I5(r2_1[2]),
        .O(\k20_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p20__30_carry_i_14
       (.I0(r2_1[1]),
        .I1(p20__59_carry[3]),
        .I2(p20__59_carry[4]),
        .I3(r2_1[0]),
        .O(\k20_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__30_carry_i_15
       (.I0(r2_1[0]),
        .I1(p20__59_carry[3]),
        .O(\k20_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__30_carry_i_16
       (.I0(r2_1[5]),
        .I1(p20__59_carry[5]),
        .O(p20__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p20__30_carry_i_17
       (.I0(r2_1[5]),
        .I1(p20__59_carry[4]),
        .O(p20__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__30_carry_i_18
       (.I0(r2_1[4]),
        .I1(p20__59_carry[3]),
        .O(p20__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p20__30_carry_i_19
       (.I0(r2_1[5]),
        .I1(p20__59_carry[3]),
        .I2(r2_1[3]),
        .I3(p20__59_carry[5]),
        .I4(r2_1[4]),
        .I5(p20__59_carry[4]),
        .O(p20__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p20__30_carry_i_2
       (.I0(r2_1[4]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[5]),
        .I3(p20__59_carry[4]),
        .I4(r2_1[5]),
        .I5(p20__59_carry[3]),
        .O(\r2_1_reg[5]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p20__30_carry_i_20
       (.I0(r2_1[3]),
        .I1(p20__59_carry[3]),
        .O(p20__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p20__30_carry_i_3
       (.I0(r2_1[2]),
        .I1(p20__59_carry[5]),
        .I2(r2_1[4]),
        .I3(p20__59_carry[3]),
        .I4(r2_1[3]),
        .I5(p20__59_carry[4]),
        .O(\r2_1_reg[5]_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p20__30_carry_i_4
       (.I0(r2_1[1]),
        .I1(p20__59_carry[5]),
        .I2(r2_1[3]),
        .I3(p20__59_carry[3]),
        .I4(r2_1[2]),
        .I5(p20__59_carry[4]),
        .O(\r2_1_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p20__30_carry_i_5
       (.I0(r2_1[2]),
        .I1(p20__59_carry[4]),
        .I2(r2_1[1]),
        .I3(p20__59_carry[5]),
        .I4(r2_1[3]),
        .I5(p20__59_carry[3]),
        .O(\r2_1_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p20__30_carry_i_6
       (.I0(r2_1[1]),
        .I1(p20__59_carry[4]),
        .I2(p20__59_carry[5]),
        .I3(r2_1[0]),
        .O(\r2_1_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__30_carry_i_7
       (.I0(p20__59_carry[3]),
        .I1(r2_1[1]),
        .O(\r2_1_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p20__30_carry_i_8
       (.I0(\r2_1_reg[5]_1 [6]),
        .I1(p20__59_carry[4]),
        .I2(r2_1[6]),
        .I3(p20__30_carry_i_16_n_0),
        .I4(r2_1[7]),
        .I5(p20__59_carry[3]),
        .O(\k20_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p20__30_carry_i_9
       (.I0(\r2_1_reg[5]_1 [5]),
        .I1(p20__30_carry_i_17_n_0),
        .I2(p20__59_carry[5]),
        .I3(r2_1[4]),
        .I4(r2_1[6]),
        .I5(p20__59_carry[3]),
        .O(\k20_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p20__59_carry__0_i_1
       (.I0(p20__59_carry[6]),
        .I1(r2_1[7]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[6]),
        .O(\k20_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p20__59_carry__0_i_2
       (.I0(r2_1[6]),
        .I1(p20__59_carry[6]),
        .I2(r2_1[7]),
        .I3(p20__59_carry[7]),
        .O(\r2_1_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p20__59_carry_i_1
       (.I0(p20__59_carry[6]),
        .I1(r2_1[6]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[5]),
        .O(\k20_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p20__59_carry_i_10
       (.I0(r2_1[3]),
        .I1(r2_1[4]),
        .I2(p20__59_carry[7]),
        .I3(p20__59_carry[6]),
        .I4(r2_1[5]),
        .O(\r2_1_reg[5]_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p20__59_carry_i_11
       (.I0(r2_1[2]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[7]),
        .I3(p20__59_carry[6]),
        .I4(r2_1[4]),
        .O(\r2_1_reg[5]_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p20__59_carry_i_12
       (.I0(r2_1[1]),
        .I1(r2_1[2]),
        .I2(p20__59_carry[7]),
        .I3(p20__59_carry[6]),
        .I4(r2_1[3]),
        .O(\r2_1_reg[5]_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p20__59_carry_i_13
       (.I0(p20__59_carry[7]),
        .I1(r2_1[1]),
        .I2(p20__59_carry[6]),
        .I3(r2_1[2]),
        .O(\r2_1_reg[5]_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p20__59_carry_i_14
       (.I0(p20__59_carry[7]),
        .I1(r2_1[0]),
        .I2(r2_1[1]),
        .I3(p20__59_carry[6]),
        .O(\r2_1_reg[5]_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__59_carry_i_15
       (.I0(r2_1[0]),
        .I1(p20__59_carry[6]),
        .O(\r2_1_reg[5]_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p20__59_carry_i_2
       (.I0(p20__59_carry[6]),
        .I1(r2_1[5]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[4]),
        .O(\k20_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p20__59_carry_i_3
       (.I0(p20__59_carry[6]),
        .I1(r2_1[4]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[3]),
        .O(\k20_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p20__59_carry_i_4
       (.I0(p20__59_carry[6]),
        .I1(r2_1[3]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[2]),
        .O(\k20_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p20__59_carry_i_5
       (.I0(p20__59_carry[7]),
        .I1(r2_1[1]),
        .O(\k20_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p20__59_carry_i_6
       (.I0(r2_1[1]),
        .I1(p20__59_carry[7]),
        .O(\k20_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p20__59_carry_i_7
       (.I0(r2_1[0]),
        .I1(p20__59_carry[7]),
        .O(\k20_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p20__59_carry_i_8
       (.I0(r2_1[5]),
        .I1(r2_1[6]),
        .I2(p20__59_carry[7]),
        .I3(r2_1[7]),
        .I4(p20__59_carry[6]),
        .O(\r2_1_reg[5]_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p20__59_carry_i_9
       (.I0(r2_1[4]),
        .I1(r2_1[5]),
        .I2(p20__59_carry[7]),
        .I3(p20__59_carry[6]),
        .I4(r2_1[6]),
        .O(\r2_1_reg[5]_2 [6]));
  LUT3 #(
    .INIT(8'h78)) 
    p20__86_carry__0_i_3
       (.I0(p20__86_carry__0_1),
        .I1(p20__86_carry__0_0[2]),
        .I2(p20__86_carry__0_2),
        .O(p20__59_carry__0[2]));
  LUT4 #(
    .INIT(16'h8778)) 
    p20__86_carry__0_i_4
       (.I0(p20__86_carry__0[1]),
        .I1(p20__86_carry__0_0[1]),
        .I2(p20__86_carry__0_0[2]),
        .I3(p20__86_carry__0_1),
        .O(p20__59_carry__0[1]));
  LUT4 #(
    .INIT(16'h8778)) 
    p20__86_carry__0_i_5
       (.I0(p20__86_carry__0[0]),
        .I1(p20__86_carry__0_0[0]),
        .I2(p20__86_carry__0_0[1]),
        .I3(p20__86_carry__0[1]),
        .O(p20__59_carry__0[0]));
  LUT4 #(
    .INIT(16'h7000)) 
    p21__0_carry__0_i_1
       (.I0(p21__59_carry[1]),
        .I1(r2_0[7]),
        .I2(p21__59_carry[2]),
        .I3(r2_0[6]),
        .O(\k21_r_reg[1]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p21__0_carry__0_i_2
       (.I0(r2_0[5]),
        .I1(p21__59_carry[2]),
        .I2(r2_0[7]),
        .I3(p21__59_carry[0]),
        .I4(p21__59_carry[1]),
        .I5(r2_0[6]),
        .O(\k21_r_reg[1]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p21__0_carry__0_i_3
       (.I0(r2_0[6]),
        .I1(p21__59_carry[1]),
        .I2(p21__59_carry[2]),
        .I3(r2_0[7]),
        .O(\r2_0_reg[6]_0 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p21__0_carry__0_i_4
       (.I0(p21__59_carry[0]),
        .I1(r2_0[5]),
        .I2(r2_0[6]),
        .I3(p21__59_carry[2]),
        .I4(r2_0[7]),
        .I5(p21__59_carry[1]),
        .O(\r2_0_reg[6]_0 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p21__0_carry_i_1
       (.I0(r2_0[5]),
        .I1(r2_0[4]),
        .I2(p21__59_carry[2]),
        .I3(p21__59_carry[1]),
        .I4(p21__59_carry[0]),
        .I5(r2_0[6]),
        .O(\r2_0_reg[5]_0 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p21__0_carry_i_10
       (.I0(p21__59_carry[1]),
        .I1(r2_0[3]),
        .I2(p21__0_carry_i_18_n_0),
        .I3(p21__59_carry[2]),
        .I4(r2_0[2]),
        .I5(p21__0_carry_i_19_n_0),
        .O(\k21_r_reg[1] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p21__0_carry_i_11
       (.I0(\r2_0_reg[5]_0 [3]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[1]),
        .I3(r2_0[2]),
        .I4(p21__59_carry[2]),
        .I5(p21__0_carry_i_18_n_0),
        .O(\k21_r_reg[1] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p21__0_carry_i_12
       (.I0(r2_0[2]),
        .I1(p21__0_carry_i_20_n_0),
        .I2(p21__59_carry[1]),
        .I3(p21__59_carry[2]),
        .I4(r2_0[0]),
        .I5(r2_0[1]),
        .O(\k21_r_reg[1] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p21__0_carry_i_13
       (.I0(r2_0[0]),
        .I1(p21__59_carry[2]),
        .I2(p21__59_carry[1]),
        .I3(r2_0[1]),
        .I4(p21__59_carry[0]),
        .I5(r2_0[2]),
        .O(\k21_r_reg[1] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p21__0_carry_i_14
       (.I0(r2_0[1]),
        .I1(p21__59_carry[0]),
        .I2(p21__59_carry[1]),
        .I3(r2_0[0]),
        .O(\k21_r_reg[1] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__0_carry_i_15
       (.I0(r2_0[0]),
        .I1(p21__59_carry[0]),
        .O(\k21_r_reg[1] [0]));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__0_carry_i_16
       (.I0(r2_0[5]),
        .I1(p21__59_carry[2]),
        .O(p21__0_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p21__0_carry_i_17
       (.I0(r2_0[5]),
        .I1(p21__59_carry[1]),
        .O(p21__0_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__0_carry_i_18
       (.I0(r2_0[4]),
        .I1(p21__59_carry[0]),
        .O(p21__0_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p21__0_carry_i_19
       (.I0(r2_0[5]),
        .I1(p21__59_carry[0]),
        .I2(r2_0[3]),
        .I3(p21__59_carry[2]),
        .I4(r2_0[4]),
        .I5(p21__59_carry[1]),
        .O(p21__0_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p21__0_carry_i_2
       (.I0(r2_0[4]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[2]),
        .I3(p21__59_carry[1]),
        .I4(r2_0[5]),
        .I5(p21__59_carry[0]),
        .O(\r2_0_reg[5]_0 [5]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__0_carry_i_20
       (.I0(r2_0[3]),
        .I1(p21__59_carry[0]),
        .O(p21__0_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p21__0_carry_i_3
       (.I0(r2_0[2]),
        .I1(p21__59_carry[2]),
        .I2(r2_0[4]),
        .I3(p21__59_carry[0]),
        .I4(r2_0[3]),
        .I5(p21__59_carry[1]),
        .O(\r2_0_reg[5]_0 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p21__0_carry_i_4
       (.I0(r2_0[1]),
        .I1(p21__59_carry[2]),
        .I2(r2_0[3]),
        .I3(p21__59_carry[0]),
        .I4(r2_0[2]),
        .I5(p21__59_carry[1]),
        .O(\r2_0_reg[5]_0 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p21__0_carry_i_5
       (.I0(r2_0[2]),
        .I1(p21__59_carry[1]),
        .I2(r2_0[1]),
        .I3(p21__59_carry[2]),
        .I4(r2_0[3]),
        .I5(p21__59_carry[0]),
        .O(\r2_0_reg[5]_0 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p21__0_carry_i_6
       (.I0(r2_0[1]),
        .I1(p21__59_carry[1]),
        .I2(p21__59_carry[2]),
        .I3(r2_0[0]),
        .O(\r2_0_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__0_carry_i_7
       (.I0(p21__59_carry[0]),
        .I1(r2_0[1]),
        .O(\r2_0_reg[5]_0 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p21__0_carry_i_8
       (.I0(\r2_0_reg[5]_0 [6]),
        .I1(p21__59_carry[1]),
        .I2(r2_0[6]),
        .I3(p21__0_carry_i_16_n_0),
        .I4(r2_0[7]),
        .I5(p21__59_carry[0]),
        .O(\k21_r_reg[1] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p21__0_carry_i_9
       (.I0(\r2_0_reg[5]_0 [5]),
        .I1(p21__0_carry_i_17_n_0),
        .I2(p21__59_carry[2]),
        .I3(r2_0[4]),
        .I4(r2_0[6]),
        .I5(p21__59_carry[0]),
        .O(\k21_r_reg[1] [6]));
  LUT4 #(
    .INIT(16'h7000)) 
    p21__30_carry__0_i_1
       (.I0(p21__59_carry[4]),
        .I1(r2_0[7]),
        .I2(p21__59_carry[5]),
        .I3(r2_0[6]),
        .O(\k21_r_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h8FFF088808880888)) 
    p21__30_carry__0_i_2
       (.I0(r2_0[5]),
        .I1(p21__59_carry[5]),
        .I2(r2_0[7]),
        .I3(p21__59_carry[3]),
        .I4(p21__59_carry[4]),
        .I5(r2_0[6]),
        .O(\k21_r_reg[4]_0 [0]));
  LUT4 #(
    .INIT(16'h2F5F)) 
    p21__30_carry__0_i_3
       (.I0(r2_0[6]),
        .I1(p21__59_carry[4]),
        .I2(p21__59_carry[5]),
        .I3(r2_0[7]),
        .O(\r2_0_reg[6]_1 [1]));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    p21__30_carry__0_i_4
       (.I0(p21__59_carry[3]),
        .I1(r2_0[5]),
        .I2(r2_0[6]),
        .I3(p21__59_carry[5]),
        .I4(r2_0[7]),
        .I5(p21__59_carry[4]),
        .O(\r2_0_reg[6]_1 [0]));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p21__30_carry_i_1
       (.I0(r2_0[5]),
        .I1(r2_0[4]),
        .I2(p21__59_carry[5]),
        .I3(p21__59_carry[4]),
        .I4(p21__59_carry[3]),
        .I5(r2_0[6]),
        .O(\r2_0_reg[5]_1 [6]));
  LUT6 #(
    .INIT(64'h8F08080870F7F7F7)) 
    p21__30_carry_i_10
       (.I0(p21__59_carry[4]),
        .I1(r2_0[3]),
        .I2(p21__30_carry_i_18_n_0),
        .I3(p21__59_carry[5]),
        .I4(r2_0[2]),
        .I5(p21__30_carry_i_19_n_0),
        .O(\k21_r_reg[4] [5]));
  LUT6 #(
    .INIT(64'h956A6A6A6A959595)) 
    p21__30_carry_i_11
       (.I0(\r2_0_reg[5]_1 [3]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[4]),
        .I3(r2_0[2]),
        .I4(p21__59_carry[5]),
        .I5(p21__30_carry_i_18_n_0),
        .O(\k21_r_reg[4] [4]));
  LUT6 #(
    .INIT(64'h9C936C9393939393)) 
    p21__30_carry_i_12
       (.I0(r2_0[2]),
        .I1(p21__30_carry_i_20_n_0),
        .I2(p21__59_carry[4]),
        .I3(p21__59_carry[5]),
        .I4(r2_0[0]),
        .I5(r2_0[1]),
        .O(\k21_r_reg[4] [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p21__30_carry_i_13
       (.I0(r2_0[0]),
        .I1(p21__59_carry[5]),
        .I2(p21__59_carry[4]),
        .I3(r2_0[1]),
        .I4(p21__59_carry[3]),
        .I5(r2_0[2]),
        .O(\k21_r_reg[4] [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p21__30_carry_i_14
       (.I0(r2_0[1]),
        .I1(p21__59_carry[3]),
        .I2(p21__59_carry[4]),
        .I3(r2_0[0]),
        .O(\k21_r_reg[4] [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__30_carry_i_15
       (.I0(r2_0[0]),
        .I1(p21__59_carry[3]),
        .O(\k21_r_reg[4] [0]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__30_carry_i_16
       (.I0(r2_0[5]),
        .I1(p21__59_carry[5]),
        .O(p21__30_carry_i_16_n_0));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h8)) 
    p21__30_carry_i_17
       (.I0(r2_0[5]),
        .I1(p21__59_carry[4]),
        .O(p21__30_carry_i_17_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__30_carry_i_18
       (.I0(r2_0[4]),
        .I1(p21__59_carry[3]),
        .O(p21__30_carry_i_18_n_0));
  LUT6 #(
    .INIT(64'h7888877787778777)) 
    p21__30_carry_i_19
       (.I0(r2_0[5]),
        .I1(p21__59_carry[3]),
        .I2(r2_0[3]),
        .I3(p21__59_carry[5]),
        .I4(r2_0[4]),
        .I5(p21__59_carry[4]),
        .O(p21__30_carry_i_19_n_0));
  LUT6 #(
    .INIT(64'hEAC0800080008000)) 
    p21__30_carry_i_2
       (.I0(r2_0[4]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[5]),
        .I3(p21__59_carry[4]),
        .I4(r2_0[5]),
        .I5(p21__59_carry[3]),
        .O(\r2_0_reg[5]_1 [5]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h7)) 
    p21__30_carry_i_20
       (.I0(r2_0[3]),
        .I1(p21__59_carry[3]),
        .O(p21__30_carry_i_20_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p21__30_carry_i_3
       (.I0(r2_0[2]),
        .I1(p21__59_carry[5]),
        .I2(r2_0[4]),
        .I3(p21__59_carry[3]),
        .I4(r2_0[3]),
        .I5(p21__59_carry[4]),
        .O(\r2_0_reg[5]_1 [4]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    p21__30_carry_i_4
       (.I0(r2_0[1]),
        .I1(p21__59_carry[5]),
        .I2(r2_0[3]),
        .I3(p21__59_carry[3]),
        .I4(r2_0[2]),
        .I5(p21__59_carry[4]),
        .O(\r2_0_reg[5]_1 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    p21__30_carry_i_5
       (.I0(r2_0[2]),
        .I1(p21__59_carry[4]),
        .I2(r2_0[1]),
        .I3(p21__59_carry[5]),
        .I4(r2_0[3]),
        .I5(p21__59_carry[3]),
        .O(\r2_0_reg[5]_1 [2]));
  LUT4 #(
    .INIT(16'h7888)) 
    p21__30_carry_i_6
       (.I0(r2_0[1]),
        .I1(p21__59_carry[4]),
        .I2(p21__59_carry[5]),
        .I3(r2_0[0]),
        .O(\r2_0_reg[5]_1 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__30_carry_i_7
       (.I0(p21__59_carry[3]),
        .I1(r2_0[1]),
        .O(\r2_0_reg[5]_1 [0]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    p21__30_carry_i_8
       (.I0(\r2_0_reg[5]_1 [6]),
        .I1(p21__59_carry[4]),
        .I2(r2_0[6]),
        .I3(p21__30_carry_i_16_n_0),
        .I4(r2_0[7]),
        .I5(p21__59_carry[3]),
        .O(\k21_r_reg[4] [7]));
  LUT6 #(
    .INIT(64'h6999966696669666)) 
    p21__30_carry_i_9
       (.I0(\r2_0_reg[5]_1 [5]),
        .I1(p21__30_carry_i_17_n_0),
        .I2(p21__59_carry[5]),
        .I3(r2_0[4]),
        .I4(r2_0[6]),
        .I5(p21__59_carry[3]),
        .O(\k21_r_reg[4] [6]));
  LUT4 #(
    .INIT(16'h0777)) 
    p21__59_carry__0_i_1
       (.I0(p21__59_carry[6]),
        .I1(r2_0[7]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[6]),
        .O(\k21_r_reg[6]_0 ));
  LUT4 #(
    .INIT(16'hE53F)) 
    p21__59_carry__0_i_2
       (.I0(r2_0[6]),
        .I1(p21__59_carry[6]),
        .I2(r2_0[7]),
        .I3(p21__59_carry[7]),
        .O(\r2_0_reg[6]_2 ));
  LUT4 #(
    .INIT(16'h0888)) 
    p21__59_carry_i_1
       (.I0(p21__59_carry[6]),
        .I1(r2_0[6]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[5]),
        .O(\k21_r_reg[6] [6]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p21__59_carry_i_10
       (.I0(r2_0[3]),
        .I1(r2_0[4]),
        .I2(p21__59_carry[7]),
        .I3(p21__59_carry[6]),
        .I4(r2_0[5]),
        .O(\r2_0_reg[5]_2 [5]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p21__59_carry_i_11
       (.I0(r2_0[2]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[7]),
        .I3(p21__59_carry[6]),
        .I4(r2_0[4]),
        .O(\r2_0_reg[5]_2 [4]));
  LUT5 #(
    .INIT(32'h9F606060)) 
    p21__59_carry_i_12
       (.I0(r2_0[1]),
        .I1(r2_0[2]),
        .I2(p21__59_carry[7]),
        .I3(p21__59_carry[6]),
        .I4(r2_0[3]),
        .O(\r2_0_reg[5]_2 [3]));
  LUT4 #(
    .INIT(16'h7888)) 
    p21__59_carry_i_13
       (.I0(p21__59_carry[7]),
        .I1(r2_0[1]),
        .I2(p21__59_carry[6]),
        .I3(r2_0[2]),
        .O(\r2_0_reg[5]_2 [2]));
  LUT4 #(
    .INIT(16'h8777)) 
    p21__59_carry_i_14
       (.I0(p21__59_carry[7]),
        .I1(r2_0[0]),
        .I2(r2_0[1]),
        .I3(p21__59_carry[6]),
        .O(\r2_0_reg[5]_2 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__59_carry_i_15
       (.I0(r2_0[0]),
        .I1(p21__59_carry[6]),
        .O(\r2_0_reg[5]_2 [0]));
  LUT4 #(
    .INIT(16'h0888)) 
    p21__59_carry_i_2
       (.I0(p21__59_carry[6]),
        .I1(r2_0[5]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[4]),
        .O(\k21_r_reg[6] [5]));
  LUT4 #(
    .INIT(16'h0888)) 
    p21__59_carry_i_3
       (.I0(p21__59_carry[6]),
        .I1(r2_0[4]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[3]),
        .O(\k21_r_reg[6] [4]));
  LUT4 #(
    .INIT(16'h0888)) 
    p21__59_carry_i_4
       (.I0(p21__59_carry[6]),
        .I1(r2_0[3]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[2]),
        .O(\k21_r_reg[6] [3]));
  LUT2 #(
    .INIT(4'h7)) 
    p21__59_carry_i_5
       (.I0(p21__59_carry[7]),
        .I1(r2_0[1]),
        .O(\k21_r_reg[6] [2]));
  LUT2 #(
    .INIT(4'h8)) 
    p21__59_carry_i_6
       (.I0(r2_0[1]),
        .I1(p21__59_carry[7]),
        .O(\k21_r_reg[6] [1]));
  LUT2 #(
    .INIT(4'h7)) 
    p21__59_carry_i_7
       (.I0(r2_0[0]),
        .I1(p21__59_carry[7]),
        .O(\k21_r_reg[6] [0]));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    p21__59_carry_i_8
       (.I0(r2_0[5]),
        .I1(r2_0[6]),
        .I2(p21__59_carry[7]),
        .I3(r2_0[7]),
        .I4(p21__59_carry[6]),
        .O(\r2_0_reg[5]_2 [7]));
  LUT5 #(
    .INIT(32'h8C3F733F)) 
    p21__59_carry_i_9
       (.I0(r2_0[4]),
        .I1(r2_0[5]),
        .I2(p21__59_carry[7]),
        .I3(p21__59_carry[6]),
        .I4(r2_0[6]),
        .O(\r2_0_reg[5]_2 [6]));
  LUT3 #(
    .INIT(8'h78)) 
    p21__86_carry__0_i_3
       (.I0(p21__86_carry__0_1),
        .I1(p21__86_carry__0_0[2]),
        .I2(p21__86_carry__0_2),
        .O(p21__59_carry__0[2]));
  LUT4 #(
    .INIT(16'h8778)) 
    p21__86_carry__0_i_4
       (.I0(p21__86_carry__0[1]),
        .I1(p21__86_carry__0_0[1]),
        .I2(p21__86_carry__0_0[2]),
        .I3(p21__86_carry__0_1),
        .O(p21__59_carry__0[1]));
  LUT4 #(
    .INIT(16'h8778)) 
    p21__86_carry__0_i_5
       (.I0(p21__86_carry__0[0]),
        .I1(p21__86_carry__0_0[0]),
        .I2(p21__86_carry__0_0[1]),
        .I3(p21__86_carry__0[1]),
        .O(p21__59_carry__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[0]_i_1 
       (.I0(\line2_reg[31] [0]),
        .I1(clear),
        .O(\r0_0[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[1]_i_1 
       (.I0(\line2_reg[31] [1]),
        .I1(clear),
        .O(\r0_0[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[2]_i_1 
       (.I0(\line2_reg[31] [2]),
        .I1(clear),
        .O(\r0_0[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[3]_i_1 
       (.I0(\line2_reg[31] [3]),
        .I1(clear),
        .O(\r0_0[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[4]_i_1 
       (.I0(\line2_reg[31] [4]),
        .I1(clear),
        .O(\r0_0[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[5]_i_1 
       (.I0(\line2_reg[31] [5]),
        .I1(clear),
        .O(\r0_0[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[6]_i_1 
       (.I0(\line2_reg[31] [6]),
        .I1(clear),
        .O(\r0_0[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_0[7]_i_1 
       (.I0(\line2_reg[31] [7]),
        .I1(clear),
        .O(\r0_0[7]_i_1_n_0 ));
  FDCE \r0_0_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[0]_i_1_n_0 ),
        .Q(r0_0[0]));
  FDCE \r0_0_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[1]_i_1_n_0 ),
        .Q(r0_0[1]));
  FDCE \r0_0_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[2]_i_1_n_0 ),
        .Q(r0_0[2]));
  FDCE \r0_0_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[3]_i_1_n_0 ),
        .Q(r0_0[3]));
  FDCE \r0_0_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[4]_i_1_n_0 ),
        .Q(r0_0[4]));
  FDCE \r0_0_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[5]_i_1_n_0 ),
        .Q(r0_0[5]));
  FDCE \r0_0_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[6]_i_1_n_0 ),
        .Q(r0_0[6]));
  FDCE \r0_0_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_0[7]_i_1_n_0 ),
        .Q(r0_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[0]_i_1 
       (.I0(r0_0[0]),
        .I1(clear),
        .O(\r0_1[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[1]_i_1 
       (.I0(r0_0[1]),
        .I1(clear),
        .O(\r0_1[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[2]_i_1 
       (.I0(r0_0[2]),
        .I1(clear),
        .O(\r0_1[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[3]_i_1 
       (.I0(r0_0[3]),
        .I1(clear),
        .O(\r0_1[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[4]_i_1 
       (.I0(r0_0[4]),
        .I1(clear),
        .O(\r0_1[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[5]_i_1 
       (.I0(r0_0[5]),
        .I1(clear),
        .O(\r0_1[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[6]_i_1 
       (.I0(r0_0[6]),
        .I1(clear),
        .O(\r0_1[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r0_1[7]_i_1 
       (.I0(r0_0[7]),
        .I1(clear),
        .O(\r0_1[7]_i_1_n_0 ));
  FDCE \r0_1_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[0]_i_1_n_0 ),
        .Q(r0_1[0]));
  FDCE \r0_1_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[1]_i_1_n_0 ),
        .Q(r0_1[1]));
  FDCE \r0_1_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[2]_i_1_n_0 ),
        .Q(r0_1[2]));
  FDCE \r0_1_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[3]_i_1_n_0 ),
        .Q(r0_1[3]));
  FDCE \r0_1_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[4]_i_1_n_0 ),
        .Q(r0_1[4]));
  FDCE \r0_1_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[5]_i_1_n_0 ),
        .Q(r0_1[5]));
  FDCE \r0_1_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[6]_i_1_n_0 ),
        .Q(r0_1[6]));
  FDCE \r0_1_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r0_1[7]_i_1_n_0 ),
        .Q(r0_1[7]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[0]_i_1 
       (.I0(\line1_reg[31] [0]),
        .I1(clear),
        .O(\r1_0[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[1]_i_1 
       (.I0(\line1_reg[31] [1]),
        .I1(clear),
        .O(\r1_0[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[2]_i_1 
       (.I0(\line1_reg[31] [2]),
        .I1(clear),
        .O(\r1_0[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[3]_i_1 
       (.I0(\line1_reg[31] [3]),
        .I1(clear),
        .O(\r1_0[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[4]_i_1 
       (.I0(\line1_reg[31] [4]),
        .I1(clear),
        .O(\r1_0[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[5]_i_1 
       (.I0(\line1_reg[31] [5]),
        .I1(clear),
        .O(\r1_0[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[6]_i_1 
       (.I0(\line1_reg[31] [6]),
        .I1(clear),
        .O(\r1_0[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_0[7]_i_1 
       (.I0(\line1_reg[31] [7]),
        .I1(clear),
        .O(\r1_0[7]_i_1_n_0 ));
  FDCE \r1_0_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[0]_i_1_n_0 ),
        .Q(r1_0[0]));
  FDCE \r1_0_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[1]_i_1_n_0 ),
        .Q(r1_0[1]));
  FDCE \r1_0_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[2]_i_1_n_0 ),
        .Q(r1_0[2]));
  FDCE \r1_0_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[3]_i_1_n_0 ),
        .Q(r1_0[3]));
  FDCE \r1_0_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[4]_i_1_n_0 ),
        .Q(r1_0[4]));
  FDCE \r1_0_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[5]_i_1_n_0 ),
        .Q(r1_0[5]));
  FDCE \r1_0_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[6]_i_1_n_0 ),
        .Q(r1_0[6]));
  FDCE \r1_0_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_0[7]_i_1_n_0 ),
        .Q(r1_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[0]_i_1 
       (.I0(r1_0[0]),
        .I1(clear),
        .O(\r1_1[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[1]_i_1 
       (.I0(r1_0[1]),
        .I1(clear),
        .O(\r1_1[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[2]_i_1 
       (.I0(r1_0[2]),
        .I1(clear),
        .O(\r1_1[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[3]_i_1 
       (.I0(r1_0[3]),
        .I1(clear),
        .O(\r1_1[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[4]_i_1 
       (.I0(r1_0[4]),
        .I1(clear),
        .O(\r1_1[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[5]_i_1 
       (.I0(r1_0[5]),
        .I1(clear),
        .O(\r1_1[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[6]_i_1 
       (.I0(r1_0[6]),
        .I1(clear),
        .O(\r1_1[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r1_1[7]_i_1 
       (.I0(r1_0[7]),
        .I1(clear),
        .O(\r1_1[7]_i_1_n_0 ));
  FDCE \r1_1_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[0]_i_1_n_0 ),
        .Q(r1_1[0]));
  FDCE \r1_1_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[1]_i_1_n_0 ),
        .Q(r1_1[1]));
  FDCE \r1_1_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[2]_i_1_n_0 ),
        .Q(r1_1[2]));
  FDCE \r1_1_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[3]_i_1_n_0 ),
        .Q(r1_1[3]));
  FDCE \r1_1_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[4]_i_1_n_0 ),
        .Q(r1_1[4]));
  FDCE \r1_1_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[5]_i_1_n_0 ),
        .Q(r1_1[5]));
  FDCE \r1_1_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[6]_i_1_n_0 ),
        .Q(r1_1[6]));
  FDCE \r1_1_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r1_1[7]_i_1_n_0 ),
        .Q(r1_1[7]));
  FDCE \r2_0_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[0]),
        .Q(r2_0[0]));
  FDCE \r2_0_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[1]),
        .Q(r2_0[1]));
  FDCE \r2_0_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[2]),
        .Q(r2_0[2]));
  FDCE \r2_0_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[3]),
        .Q(r2_0[3]));
  FDCE \r2_0_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[4]),
        .Q(r2_0[4]));
  FDCE \r2_0_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[5]),
        .Q(r2_0[5]));
  FDCE \r2_0_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[6]),
        .Q(r2_0[6]));
  FDCE \r2_0_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(D[7]),
        .Q(r2_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[0]_i_1 
       (.I0(r2_0[0]),
        .I1(clear),
        .O(\r2_1[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[1]_i_1 
       (.I0(r2_0[1]),
        .I1(clear),
        .O(\r2_1[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[2]_i_1 
       (.I0(r2_0[2]),
        .I1(clear),
        .O(\r2_1[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[3]_i_1 
       (.I0(r2_0[3]),
        .I1(clear),
        .O(\r2_1[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[4]_i_1 
       (.I0(r2_0[4]),
        .I1(clear),
        .O(\r2_1[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[5]_i_1 
       (.I0(r2_0[5]),
        .I1(clear),
        .O(\r2_1[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[6]_i_1 
       (.I0(r2_0[6]),
        .I1(clear),
        .O(\r2_1[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \r2_1[7]_i_1 
       (.I0(r2_0[7]),
        .I1(clear),
        .O(\r2_1[7]_i_1_n_0 ));
  FDCE \r2_1_reg[0] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[0]_i_1_n_0 ),
        .Q(r2_1[0]));
  FDCE \r2_1_reg[1] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[1]_i_1_n_0 ),
        .Q(r2_1[1]));
  FDCE \r2_1_reg[2] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[2]_i_1_n_0 ),
        .Q(r2_1[2]));
  FDCE \r2_1_reg[3] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[3]_i_1_n_0 ),
        .Q(r2_1[3]));
  FDCE \r2_1_reg[4] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[4]_i_1_n_0 ),
        .Q(r2_1[4]));
  FDCE \r2_1_reg[5] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[5]_i_1_n_0 ),
        .Q(r2_1[5]));
  FDCE \r2_1_reg[6] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[6]_i_1_n_0 ),
        .Q(r2_1[6]));
  FDCE \r2_1_reg[7] 
       (.C(clk),
        .CE(E),
        .CLR(rst_n_0),
        .D(\r2_1[7]_i_1_n_0 ),
        .Q(r2_1[7]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \row_cnt[0]_i_1 
       (.I0(\row_cnt_reg_n_0_[0] ),
        .I1(clear),
        .O(\row_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \row_cnt[1]_i_1 
       (.I0(clear),
        .I1(\row_cnt_reg_n_0_[1] ),
        .I2(\row_cnt_reg_n_0_[0] ),
        .O(\row_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h1444)) 
    \row_cnt[2]_i_1 
       (.I0(clear),
        .I1(\row_cnt_reg_n_0_[2] ),
        .I2(\row_cnt_reg_n_0_[0] ),
        .I3(\row_cnt_reg_n_0_[1] ),
        .O(\row_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT5 #(
    .INIT(32'h14444444)) 
    \row_cnt[3]_i_1 
       (.I0(clear),
        .I1(\row_cnt_reg_n_0_[3] ),
        .I2(\row_cnt_reg_n_0_[1] ),
        .I3(\row_cnt_reg_n_0_[0] ),
        .I4(\row_cnt_reg_n_0_[2] ),
        .O(\row_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1444444444444444)) 
    \row_cnt[4]_i_2 
       (.I0(clear),
        .I1(\row_cnt_reg_n_0_[4] ),
        .I2(\row_cnt_reg_n_0_[2] ),
        .I3(\row_cnt_reg_n_0_[0] ),
        .I4(\row_cnt_reg_n_0_[1] ),
        .I5(\row_cnt_reg_n_0_[3] ),
        .O(\row_cnt[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \row_cnt[4]_i_3 
       (.I0(col_cnt[3]),
        .I1(col_cnt[1]),
        .I2(col_cnt[0]),
        .I3(col_cnt[2]),
        .I4(col_cnt[4]),
        .O(\col_cnt_reg[3]_1 ));
  FDCE \row_cnt_reg[0] 
       (.C(clk),
        .CE(\row_cnt_reg[4]_0 ),
        .CLR(rst_n_0),
        .D(\row_cnt[0]_i_1_n_0 ),
        .Q(\row_cnt_reg_n_0_[0] ));
  FDCE \row_cnt_reg[1] 
       (.C(clk),
        .CE(\row_cnt_reg[4]_0 ),
        .CLR(rst_n_0),
        .D(\row_cnt[1]_i_1_n_0 ),
        .Q(\row_cnt_reg_n_0_[1] ));
  FDCE \row_cnt_reg[2] 
       (.C(clk),
        .CE(\row_cnt_reg[4]_0 ),
        .CLR(rst_n_0),
        .D(\row_cnt[2]_i_1_n_0 ),
        .Q(\row_cnt_reg_n_0_[2] ));
  FDCE \row_cnt_reg[3] 
       (.C(clk),
        .CE(\row_cnt_reg[4]_0 ),
        .CLR(rst_n_0),
        .D(\row_cnt[3]_i_1_n_0 ),
        .Q(\row_cnt_reg_n_0_[3] ));
  FDCE \row_cnt_reg[4] 
       (.C(clk),
        .CE(\row_cnt_reg[4]_0 ),
        .CLR(rst_n_0),
        .D(\row_cnt[4]_i_2_n_0 ),
        .Q(\row_cnt_reg_n_0_[4] ));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_3
       (.I0(sum_result__152_carry__0_0[2]),
        .I1(sum_result__152_carry__0_1[2]),
        .O(sum_result__98_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_4
       (.I0(sum_result__152_carry__0_0[1]),
        .I1(sum_result__152_carry__0_1[1]),
        .O(sum_result__98_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__152_carry__0_i_5
       (.I0(sum_result__152_carry__0_0[0]),
        .I1(sum_result__152_carry__0_1[0]),
        .O(sum_result__98_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_3
       (.I0(sum_result__209_carry__0_0[2]),
        .I1(sum_result__209_carry__0_1[2]),
        .O(sum_result__152_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_4
       (.I0(sum_result__209_carry__0_0[1]),
        .I1(sum_result__209_carry__0_1[1]),
        .O(sum_result__152_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__209_carry__0_i_5
       (.I0(sum_result__209_carry__0_0[0]),
        .I1(sum_result__209_carry__0_1[0]),
        .O(sum_result__152_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_3
       (.I0(sum_result__269_carry__0_0[2]),
        .I1(sum_result__269_carry__0_1[2]),
        .O(sum_result__209_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_4
       (.I0(sum_result__269_carry__0_0[1]),
        .I1(sum_result__269_carry__0_1[1]),
        .O(sum_result__209_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__269_carry__0_i_5
       (.I0(sum_result__269_carry__0_0[0]),
        .I1(sum_result__269_carry__0_1[0]),
        .O(sum_result__209_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_3
       (.I0(sum_result__332_carry__0_0[2]),
        .I1(sum_result__332_carry__0_1[2]),
        .O(sum_result__269_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_4
       (.I0(sum_result__332_carry__0_0[1]),
        .I1(sum_result__332_carry__0_1[1]),
        .O(sum_result__269_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__332_carry__0_i_5
       (.I0(sum_result__332_carry__0_0[0]),
        .I1(sum_result__332_carry__0_1[0]),
        .O(sum_result__269_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_3
       (.I0(sum_result__398_carry__0[2]),
        .I1(sum_result__398_carry__0_0[2]),
        .O(sum_result__332_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_4
       (.I0(sum_result__398_carry__0[1]),
        .I1(sum_result__398_carry__0_0[1]),
        .O(sum_result__332_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__398_carry__0_i_5
       (.I0(sum_result__398_carry__0[0]),
        .I1(sum_result__398_carry__0_0[0]),
        .O(sum_result__332_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_3
       (.I0(sum_result__47_carry__0_0[2]),
        .I1(sum_result__47_carry__0_1[2]),
        .O(sum_result_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_4
       (.I0(sum_result__47_carry__0_0[1]),
        .I1(sum_result__47_carry__0_1[1]),
        .O(sum_result_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__47_carry__0_i_5
       (.I0(sum_result__47_carry__0_0[0]),
        .I1(sum_result__47_carry__0_1[0]),
        .O(sum_result_carry__0[0]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_3
       (.I0(sum_result__98_carry__0_0[2]),
        .I1(sum_result__98_carry__0_1[2]),
        .O(sum_result__47_carry__0[2]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_4
       (.I0(sum_result__98_carry__0_0[1]),
        .I1(sum_result__98_carry__0_1[1]),
        .O(sum_result__47_carry__0[1]));
  LUT2 #(
    .INIT(4'h6)) 
    sum_result__98_carry__0_i_5
       (.I0(sum_result__98_carry__0_0[0]),
        .I1(sum_result__98_carry__0_1[0]),
        .O(sum_result__47_carry__0[0]));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
