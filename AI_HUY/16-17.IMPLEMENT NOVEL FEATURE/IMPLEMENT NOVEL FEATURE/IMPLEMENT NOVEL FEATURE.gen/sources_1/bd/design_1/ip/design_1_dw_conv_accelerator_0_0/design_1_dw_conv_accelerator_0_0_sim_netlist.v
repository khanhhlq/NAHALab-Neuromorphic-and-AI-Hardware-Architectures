// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Sun Oct 25 20:36:45 2026
// Host        : MSI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {d:/_Workspace/Research/AI_HUY/16-17.IMPLEMENT NOVEL FEATURE/IMPLEMENT
//               NOVEL FEATURE/IMPLEMENT NOVEL
//               FEATURE.gen/sources_1/bd/design_1/ip/design_1_dw_conv_accelerator_0_0/design_1_dw_conv_accelerator_0_0_sim_netlist.v}
// Design      : design_1_dw_conv_accelerator_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_dw_conv_accelerator_0_0,cnn_accel_axi,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "cnn_accel_axi,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_dw_conv_accelerator_0_0
   (aclk,
    aresetn,
    s_axi_awaddr,
    s_axi_awprot,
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
    s_axi_arprot,
    s_axi_arvalid,
    s_axi_arready,
    s_axi_rdata,
    s_axi_rresp,
    s_axi_rvalid,
    s_axi_rready,
    s_axis_tdata,
    s_axis_tkeep,
    s_axis_tlast,
    s_axis_tvalid,
    s_axis_tready,
    m_axis_tdata,
    m_axis_tkeep,
    m_axis_tlast,
    m_axis_tvalid,
    m_axis_tready,
    irq);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axi:s_axis:m_axis, ASSOCIATED_RESET aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 99999001, ID_WIDTH 0, ADDR_WIDTH 6, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [5:0]s_axi_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWPROT" *) input [2:0]s_axi_awprot;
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARPROT" *) input [2:0]s_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TKEEP" *) input [3:0]s_axis_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TKEEP" *) output [3:0]m_axis_tkeep;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME irq, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output irq;

  wire \<const0> ;
  wire \<const1> ;
  wire aclk;
  wire aresetn;
  wire irq;
  wire [31:0]m_axis_tdata;
  wire m_axis_tlast;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [5:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [5:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire [3:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire [31:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;

  assign m_axis_tkeep[3] = \<const1> ;
  assign m_axis_tkeep[2] = \<const1> ;
  assign m_axis_tkeep[1] = \<const1> ;
  assign m_axis_tkeep[0] = \<const1> ;
  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_wready = s_axi_awready;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  design_1_dw_conv_accelerator_0_0_cnn_accel_axi inst
       (.E(s_axi_arready),
        .aclk(aclk),
        .aresetn(aresetn),
        .bvalid_r_reg_0(s_axi_bvalid),
        .irq(irq),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_tlast_r_reg_0(m_axis_tlast),
        .m_tvalid_r_reg_0(m_axis_tvalid),
        .s_axi_araddr(s_axi_araddr[5:2]),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[5:2]),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata({s_axi_wdata[4],s_axi_wdata[2:0]}),
        .s_axi_wstrb(s_axi_wstrb[0]),
        .s_axi_wvalid(s_axi_wvalid),
        .s_axis_tdata(s_axis_tdata),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "cnn_accel_axi" *) 
module design_1_dw_conv_accelerator_0_0_cnn_accel_axi
   (s_axi_rdata,
    E,
    m_axis_tdata,
    irq,
    bvalid_r_reg_0,
    s_axi_awready,
    s_axis_tready,
    m_tlast_r_reg_0,
    m_tvalid_r_reg_0,
    s_axi_rvalid,
    aclk,
    s_axi_wdata,
    s_axis_tdata,
    s_axi_awaddr,
    s_axi_wstrb,
    s_axi_wvalid,
    s_axi_awvalid,
    aresetn,
    s_axis_tvalid,
    s_axis_tlast,
    m_axis_tready,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_bready,
    s_axi_rready);
  output [31:0]s_axi_rdata;
  output [0:0]E;
  output [31:0]m_axis_tdata;
  output irq;
  output bvalid_r_reg_0;
  output s_axi_awready;
  output s_axis_tready;
  output m_tlast_r_reg_0;
  output m_tvalid_r_reg_0;
  output s_axi_rvalid;
  input aclk;
  input [3:0]s_axi_wdata;
  input [31:0]s_axis_tdata;
  input [3:0]s_axi_awaddr;
  input [0:0]s_axi_wstrb;
  input s_axi_wvalid;
  input s_axi_awvalid;
  input aresetn;
  input s_axis_tvalid;
  input s_axis_tlast;
  input m_axis_tready;
  input [3:0]s_axi_araddr;
  input s_axi_arvalid;
  input s_axi_bready;
  input s_axi_rready;

  wire [0:0]E;
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[4]_i_2_n_0 ;
  wire \FSM_onehot_state[4]_i_4_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  wire \FSM_onehot_state_reg_n_0_[4] ;
  wire \ab[0]_i_1_n_0 ;
  wire \ab[1]_i_2_n_0 ;
  wire \ab_reg_n_0_[0] ;
  wire \ab_reg_n_0_[1] ;
  wire aclk;
  wire aresetn;
  wire [23:0]asm_w;
  wire \asm_w[15]_i_1_n_0 ;
  wire \asm_w[23]_i_1_n_0 ;
  wire \asm_w[7]_i_1_n_0 ;
  wire auto_run_i_1_n_0;
  wire bvalid_r_i_1_n_0;
  wire bvalid_r_i_2_n_0;
  wire bvalid_r_reg_0;
  wire drop;
  wire drop_10;
  wire drop_i_1_n_0;
  wire h_we;
  wire [1:0]ier;
  wire ier0;
  wire \ier[1]_i_2_n_0 ;
  wire \inst/ ;
  wire irq;
  wire irq_r_i_1_n_0;
  wire \isr_reg_n_0_[0] ;
  wire \isr_reg_n_0_[1] ;
  wire [31:0]lat_cnt;
  wire lat_cnt0_carry__0_n_0;
  wire lat_cnt0_carry__0_n_1;
  wire lat_cnt0_carry__0_n_10;
  wire lat_cnt0_carry__0_n_11;
  wire lat_cnt0_carry__0_n_12;
  wire lat_cnt0_carry__0_n_13;
  wire lat_cnt0_carry__0_n_14;
  wire lat_cnt0_carry__0_n_15;
  wire lat_cnt0_carry__0_n_2;
  wire lat_cnt0_carry__0_n_3;
  wire lat_cnt0_carry__0_n_4;
  wire lat_cnt0_carry__0_n_5;
  wire lat_cnt0_carry__0_n_6;
  wire lat_cnt0_carry__0_n_7;
  wire lat_cnt0_carry__0_n_8;
  wire lat_cnt0_carry__0_n_9;
  wire lat_cnt0_carry__1_n_0;
  wire lat_cnt0_carry__1_n_1;
  wire lat_cnt0_carry__1_n_10;
  wire lat_cnt0_carry__1_n_11;
  wire lat_cnt0_carry__1_n_12;
  wire lat_cnt0_carry__1_n_13;
  wire lat_cnt0_carry__1_n_14;
  wire lat_cnt0_carry__1_n_15;
  wire lat_cnt0_carry__1_n_2;
  wire lat_cnt0_carry__1_n_3;
  wire lat_cnt0_carry__1_n_4;
  wire lat_cnt0_carry__1_n_5;
  wire lat_cnt0_carry__1_n_6;
  wire lat_cnt0_carry__1_n_7;
  wire lat_cnt0_carry__1_n_8;
  wire lat_cnt0_carry__1_n_9;
  wire lat_cnt0_carry__2_n_10;
  wire lat_cnt0_carry__2_n_11;
  wire lat_cnt0_carry__2_n_12;
  wire lat_cnt0_carry__2_n_13;
  wire lat_cnt0_carry__2_n_14;
  wire lat_cnt0_carry__2_n_15;
  wire lat_cnt0_carry__2_n_2;
  wire lat_cnt0_carry__2_n_3;
  wire lat_cnt0_carry__2_n_4;
  wire lat_cnt0_carry__2_n_5;
  wire lat_cnt0_carry__2_n_6;
  wire lat_cnt0_carry__2_n_7;
  wire lat_cnt0_carry__2_n_9;
  wire lat_cnt0_carry_n_0;
  wire lat_cnt0_carry_n_1;
  wire lat_cnt0_carry_n_10;
  wire lat_cnt0_carry_n_11;
  wire lat_cnt0_carry_n_12;
  wire lat_cnt0_carry_n_13;
  wire lat_cnt0_carry_n_14;
  wire lat_cnt0_carry_n_15;
  wire lat_cnt0_carry_n_2;
  wire lat_cnt0_carry_n_3;
  wire lat_cnt0_carry_n_4;
  wire lat_cnt0_carry_n_5;
  wire lat_cnt0_carry_n_6;
  wire lat_cnt0_carry_n_7;
  wire lat_cnt0_carry_n_8;
  wire lat_cnt0_carry_n_9;
  wire \lat_cnt[0]_i_1_n_0 ;
  wire \lat_cnt[10]_i_1_n_0 ;
  wire \lat_cnt[11]_i_1_n_0 ;
  wire \lat_cnt[12]_i_1_n_0 ;
  wire \lat_cnt[13]_i_1_n_0 ;
  wire \lat_cnt[14]_i_1_n_0 ;
  wire \lat_cnt[15]_i_1_n_0 ;
  wire \lat_cnt[16]_i_1_n_0 ;
  wire \lat_cnt[17]_i_1_n_0 ;
  wire \lat_cnt[18]_i_1_n_0 ;
  wire \lat_cnt[19]_i_1_n_0 ;
  wire \lat_cnt[1]_i_1_n_0 ;
  wire \lat_cnt[20]_i_1_n_0 ;
  wire \lat_cnt[21]_i_1_n_0 ;
  wire \lat_cnt[22]_i_1_n_0 ;
  wire \lat_cnt[23]_i_1_n_0 ;
  wire \lat_cnt[24]_i_1_n_0 ;
  wire \lat_cnt[25]_i_1_n_0 ;
  wire \lat_cnt[26]_i_1_n_0 ;
  wire \lat_cnt[27]_i_1_n_0 ;
  wire \lat_cnt[28]_i_1_n_0 ;
  wire \lat_cnt[29]_i_1_n_0 ;
  wire \lat_cnt[2]_i_1_n_0 ;
  wire \lat_cnt[30]_i_1_n_0 ;
  wire \lat_cnt[31]_i_1_n_0 ;
  wire \lat_cnt[31]_i_2_n_0 ;
  wire \lat_cnt[3]_i_1_n_0 ;
  wire \lat_cnt[4]_i_1_n_0 ;
  wire \lat_cnt[5]_i_1_n_0 ;
  wire \lat_cnt[6]_i_1_n_0 ;
  wire \lat_cnt[7]_i_1_n_0 ;
  wire \lat_cnt[8]_i_1_n_0 ;
  wire \lat_cnt[9]_i_1_n_0 ;
  wire [31:0]lat_reg;
  wire \lat_reg[0]_i_1_n_0 ;
  wire [0:0]lat_reg_11;
  wire [2:0]ld_b;
  wire \ld_b[1]_i_2_n_0 ;
  wire \ld_b[1]_i_3_n_0 ;
  wire \ld_b[2]_i_1_n_0 ;
  wire \ld_b[2]_i_4_n_0 ;
  wire \ld_b[2]_i_6_n_0 ;
  wire \ld_b_reg_n_0_[0] ;
  wire \ld_b_reg_n_0_[1] ;
  wire \ld_b_reg_n_0_[2] ;
  wire [6:0]ld_widx;
  wire [0:0]ld_word;
  wire \ld_word_reg_n_0_[0] ;
  wire \ld_word_reg_n_0_[10] ;
  wire \ld_word_reg_n_0_[11] ;
  wire \ld_word_reg_n_0_[12] ;
  wire \ld_word_reg_n_0_[13] ;
  wire \ld_word_reg_n_0_[14] ;
  wire \ld_word_reg_n_0_[15] ;
  wire \ld_word_reg_n_0_[16] ;
  wire \ld_word_reg_n_0_[17] ;
  wire \ld_word_reg_n_0_[18] ;
  wire \ld_word_reg_n_0_[19] ;
  wire \ld_word_reg_n_0_[1] ;
  wire \ld_word_reg_n_0_[20] ;
  wire \ld_word_reg_n_0_[21] ;
  wire \ld_word_reg_n_0_[22] ;
  wire \ld_word_reg_n_0_[23] ;
  wire \ld_word_reg_n_0_[24] ;
  wire \ld_word_reg_n_0_[25] ;
  wire \ld_word_reg_n_0_[26] ;
  wire \ld_word_reg_n_0_[27] ;
  wire \ld_word_reg_n_0_[28] ;
  wire \ld_word_reg_n_0_[29] ;
  wire \ld_word_reg_n_0_[2] ;
  wire \ld_word_reg_n_0_[30] ;
  wire \ld_word_reg_n_0_[31] ;
  wire \ld_word_reg_n_0_[3] ;
  wire \ld_word_reg_n_0_[4] ;
  wire \ld_word_reg_n_0_[5] ;
  wire \ld_word_reg_n_0_[6] ;
  wire \ld_word_reg_n_0_[7] ;
  wire \ld_word_reg_n_0_[8] ;
  wire \ld_word_reg_n_0_[9] ;
  wire [31:0]m_axis_tdata;
  wire m_axis_tready;
  wire [0:0]m_tdata_r;
  wire m_tlast_r_i_2_n_0;
  wire m_tlast_r_reg_0;
  wire m_tvalid_r_i_1_n_0;
  wire m_tvalid_r_i_2_n_0;
  wire m_tvalid_r_i_3_n_0;
  wire m_tvalid_r_reg_0;
  wire [7:0]o_data;
  wire o_fin;
  wire o_fin_reg_n_0;
  wire [6:0]p_0_in;
  wire p_0_in_8;
  wire p_1_in;
  wire p_1_in_9;
  wire p_2_in;
  wire [1:0]p_3_out;
  wire [1:1]p_4_in;
  wire [1:0]ph_sel;
  wire pk_bad_i_1_n_0;
  wire pk_bad_i_2_n_0;
  wire pk_bad_i_3_n_0;
  wire pk_bad_reg_n_0;
  wire pkt_end_i_1_n_0;
  wire pkt_end_reg_n_0;
  wire \rd0_addr[5]_i_4_n_0 ;
  wire \rd_idx[0]_i_1_n_0 ;
  wire \rd_idx[10]_i_1_n_0 ;
  wire \rd_idx[11]_i_2_n_0 ;
  wire \rd_idx[11]_i_3_n_0 ;
  wire \rd_idx[11]_i_5_n_0 ;
  wire \rd_idx[11]_i_6_n_0 ;
  wire \rd_idx[1]_i_1_n_0 ;
  wire \rd_idx[2]_i_1_n_0 ;
  wire \rd_idx[3]_i_1_n_0 ;
  wire \rd_idx[4]_i_1_n_0 ;
  wire \rd_idx[5]_i_1_n_0 ;
  wire \rd_idx[5]_i_2_n_0 ;
  wire \rd_idx[6]_i_1_n_0 ;
  wire \rd_idx[7]_i_1_n_0 ;
  wire \rd_idx[8]_i_1_n_0 ;
  wire \rd_idx[9]_i_1_n_0 ;
  wire \rd_idx[9]_i_2_n_0 ;
  wire \rd_idx_reg_n_0_[0] ;
  wire \rd_idx_reg_n_0_[10] ;
  wire \rd_idx_reg_n_0_[11] ;
  wire \rd_idx_reg_n_0_[1] ;
  wire \rd_idx_reg_n_0_[2] ;
  wire \rd_idx_reg_n_0_[3] ;
  wire \rd_idx_reg_n_0_[4] ;
  wire \rd_idx_reg_n_0_[5] ;
  wire \rd_idx_reg_n_0_[6] ;
  wire \rd_idx_reg_n_0_[7] ;
  wire \rd_idx_reg_n_0_[8] ;
  wire \rd_idx_reg_n_0_[9] ;
  wire \rdata_r[0]_i_1_n_0 ;
  wire \rdata_r[0]_i_2_n_0 ;
  wire \rdata_r[0]_i_3_n_0 ;
  wire \rdata_r[10]_i_1_n_0 ;
  wire \rdata_r[11]_i_1_n_0 ;
  wire \rdata_r[12]_i_1_n_0 ;
  wire \rdata_r[13]_i_1_n_0 ;
  wire \rdata_r[14]_i_1_n_0 ;
  wire \rdata_r[15]_i_1_n_0 ;
  wire \rdata_r[16]_i_1_n_0 ;
  wire \rdata_r[17]_i_1_n_0 ;
  wire \rdata_r[18]_i_1_n_0 ;
  wire \rdata_r[19]_i_1_n_0 ;
  wire \rdata_r[1]_i_1_n_0 ;
  wire \rdata_r[1]_i_2_n_0 ;
  wire \rdata_r[1]_i_3_n_0 ;
  wire \rdata_r[1]_i_4_n_0 ;
  wire \rdata_r[20]_i_1_n_0 ;
  wire \rdata_r[21]_i_1_n_0 ;
  wire \rdata_r[22]_i_1_n_0 ;
  wire \rdata_r[23]_i_1_n_0 ;
  wire \rdata_r[24]_i_1_n_0 ;
  wire \rdata_r[25]_i_1_n_0 ;
  wire \rdata_r[26]_i_1_n_0 ;
  wire \rdata_r[27]_i_1_n_0 ;
  wire \rdata_r[28]_i_1_n_0 ;
  wire \rdata_r[29]_i_1_n_0 ;
  wire \rdata_r[2]_i_1_n_0 ;
  wire \rdata_r[30]_i_1_n_0 ;
  wire \rdata_r[31]_i_1_n_0 ;
  wire \rdata_r[3]_i_1_n_0 ;
  wire \rdata_r[3]_i_2_n_0 ;
  wire \rdata_r[3]_i_3_n_0 ;
  wire \rdata_r[3]_i_4_n_0 ;
  wire \rdata_r[4]_i_1_n_0 ;
  wire \rdata_r[5]_i_1_n_0 ;
  wire \rdata_r[6]_i_1_n_0 ;
  wire \rdata_r[7]_i_1_n_0 ;
  wire \rdata_r[8]_i_1_n_0 ;
  wire \rdata_r[9]_i_1_n_0 ;
  wire rvalid_r_i_1_n_0;
  wire [6:6]rx_words;
  wire \rx_words[6]_i_1_n_0 ;
  wire [3:0]s_axi_araddr;
  wire s_axi_arvalid;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [3:0]s_axi_wdata;
  wire [0:0]s_axi_wstrb;
  wire s_axi_wvalid;
  wire [31:0]s_axis_tdata;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire soft_rst;
  wire [1:0]srst_cnt0;
  wire srst_cnt1;
  wire \srst_cnt[1]_i_1_n_0 ;
  wire \srst_cnt[1]_i_4_n_0 ;
  wire \srst_cnt[2]_i_1_n_0 ;
  wire \srst_cnt_reg_n_0_[0] ;
  wire \srst_cnt_reg_n_0_[1] ;
  wire \srst_cnt_reg_n_0_[2] ;
  wire start_pulse;
  wire start_pulse0;
  wire [0:0]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire \state[2]_i_1_n_0 ;
  wire \state_reg_n_0_[0] ;
  wire \state_reg_n_0_[1] ;
  wire \state_reg_n_0_[2] ;
  wire sts_done;
  wire sts_done0;
  wire sts_err;
  wire sts_err0;
  wire u_core_n_11;
  wire u_core_n_12;
  wire u_core_n_2;
  wire u_core_n_4;
  wire u_core_n_9;
  wire [1:1]\u_ctrl/data0 ;
  wire [0:0]wcnt;
  wire \wcnt[5]_i_2_n_0 ;
  wire \wcnt[6]_i_3_n_0 ;
  wire \wcnt[6]_i_4_n_0 ;
  wire [6:0]wcnt_reg;
  wire [7:6]NLW_lat_cnt0_carry__2_CO_UNCONNECTED;
  wire [7:7]NLW_lat_cnt0_carry__2_O_UNCONNECTED;

  (* SOFT_HLUTNM = "soft_lutpair201" *) 
  LUT3 #(
    .INIT(8'hF8)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(p_1_in_9),
        .I1(p_4_in),
        .I2(\FSM_onehot_state_reg_n_0_[4] ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair201" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_state[4]_i_2 
       (.I0(p_1_in_9),
        .I1(p_4_in),
        .O(\FSM_onehot_state[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT5 #(
    .INIT(32'h00000008)) 
    \FSM_onehot_state[4]_i_4 
       (.I0(p_1_in_9),
        .I1(pkt_end_reg_n_0),
        .I2(\ld_b_reg_n_0_[1] ),
        .I3(\ld_b_reg_n_0_[0] ),
        .I4(\ld_b_reg_n_0_[2] ),
        .O(\FSM_onehot_state[4]_i_4_n_0 ));
  (* FSM_ENCODED_STATES = "W_LOAD:00001,W_RUN:00100,W_OUT:00010,W_WAITSTART:10000,W_START:01000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(aclk),
        .CE(state),
        .D(p_2_in),
        .Q(p_1_in_9),
        .S(u_core_n_4));
  (* FSM_ENCODED_STATES = "W_LOAD:00001,W_RUN:00100,W_OUT:00010,W_WAITSTART:10000,W_START:01000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(aclk),
        .CE(state),
        .D(p_0_in_8),
        .Q(p_2_in),
        .R(u_core_n_4));
  (* FSM_ENCODED_STATES = "W_LOAD:00001,W_RUN:00100,W_OUT:00010,W_WAITSTART:10000,W_START:01000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(aclk),
        .CE(state),
        .D(\FSM_onehot_state_reg_n_0_[3] ),
        .Q(p_0_in_8),
        .R(u_core_n_4));
  (* FSM_ENCODED_STATES = "W_LOAD:00001,W_RUN:00100,W_OUT:00010,W_WAITSTART:10000,W_START:01000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(aclk),
        .CE(state),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ),
        .R(u_core_n_4));
  (* FSM_ENCODED_STATES = "W_LOAD:00001,W_RUN:00100,W_OUT:00010,W_WAITSTART:10000,W_START:01000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(aclk),
        .CE(state),
        .D(\FSM_onehot_state[4]_i_2_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[4] ),
        .R(u_core_n_4));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT5 #(
    .INIT(32'h00002AAA)) 
    \ab[0]_i_1 
       (.I0(p_2_in),
        .I1(m_tvalid_r_reg_0),
        .I2(m_axis_tready),
        .I3(m_tlast_r_reg_0),
        .I4(\ab_reg_n_0_[0] ),
        .O(\ab[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00007F007F000000)) 
    \ab[1]_i_2 
       (.I0(m_tlast_r_reg_0),
        .I1(m_axis_tready),
        .I2(m_tvalid_r_reg_0),
        .I3(p_2_in),
        .I4(\ab_reg_n_0_[0] ),
        .I5(\ab_reg_n_0_[1] ),
        .O(\ab[1]_i_2_n_0 ));
  FDRE \ab_reg[0] 
       (.C(aclk),
        .CE(\inst/ ),
        .D(\ab[0]_i_1_n_0 ),
        .Q(\ab_reg_n_0_[0] ),
        .R(u_core_n_4));
  FDRE \ab_reg[1] 
       (.C(aclk),
        .CE(\inst/ ),
        .D(\ab[1]_i_2_n_0 ),
        .Q(\ab_reg_n_0_[1] ),
        .R(u_core_n_4));
  LUT4 #(
    .INIT(16'h0400)) 
    \asm_w[15]_i_1 
       (.I0(\ab_reg_n_0_[1] ),
        .I1(\ab_reg_n_0_[0] ),
        .I2(o_fin_reg_n_0),
        .I3(p_2_in),
        .O(\asm_w[15]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0400)) 
    \asm_w[23]_i_1 
       (.I0(\ab_reg_n_0_[0] ),
        .I1(\ab_reg_n_0_[1] ),
        .I2(o_fin_reg_n_0),
        .I3(p_2_in),
        .O(\asm_w[23]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0100)) 
    \asm_w[7]_i_1 
       (.I0(\ab_reg_n_0_[1] ),
        .I1(\ab_reg_n_0_[0] ),
        .I2(o_fin_reg_n_0),
        .I3(p_2_in),
        .O(\asm_w[7]_i_1_n_0 ));
  FDRE \asm_w_reg[0] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[0]),
        .Q(asm_w[0]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[10] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[2]),
        .Q(asm_w[10]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[11] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[3]),
        .Q(asm_w[11]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[12] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[4]),
        .Q(asm_w[12]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[13] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[5]),
        .Q(asm_w[13]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[14] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[6]),
        .Q(asm_w[14]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[15] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[7]),
        .Q(asm_w[15]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[16] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[0]),
        .Q(asm_w[16]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[17] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[1]),
        .Q(asm_w[17]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[18] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[2]),
        .Q(asm_w[18]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[19] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[3]),
        .Q(asm_w[19]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[1] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[1]),
        .Q(asm_w[1]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[20] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[4]),
        .Q(asm_w[20]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[21] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[5]),
        .Q(asm_w[21]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[22] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[6]),
        .Q(asm_w[22]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[23] 
       (.C(aclk),
        .CE(\asm_w[23]_i_1_n_0 ),
        .D(o_data[7]),
        .Q(asm_w[23]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[2] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[2]),
        .Q(asm_w[2]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[3] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[3]),
        .Q(asm_w[3]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[4] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[4]),
        .Q(asm_w[4]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[5] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[5]),
        .Q(asm_w[5]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[6] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[6]),
        .Q(asm_w[6]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[7] 
       (.C(aclk),
        .CE(\asm_w[7]_i_1_n_0 ),
        .D(o_data[7]),
        .Q(asm_w[7]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[8] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[0]),
        .Q(asm_w[8]),
        .R(u_core_n_4));
  FDRE \asm_w_reg[9] 
       (.C(aclk),
        .CE(\asm_w[15]_i_1_n_0 ),
        .D(o_data[1]),
        .Q(asm_w[9]),
        .R(u_core_n_4));
  LUT5 #(
    .INIT(32'hFFEF0020)) 
    auto_run_i_1
       (.I0(s_axi_wdata[1]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_wstrb),
        .I3(\srst_cnt[1]_i_4_n_0 ),
        .I4(p_4_in),
        .O(auto_run_i_1_n_0));
  FDSE auto_run_reg
       (.C(aclk),
        .CE(1'b1),
        .D(auto_run_i_1_n_0),
        .Q(p_4_in),
        .S(bvalid_r_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    bvalid_r_i_1
       (.I0(aresetn),
        .O(bvalid_r_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair200" *) 
  LUT4 #(
    .INIT(16'h7444)) 
    bvalid_r_i_2
       (.I0(s_axi_bready),
        .I1(bvalid_r_reg_0),
        .I2(s_axi_awvalid),
        .I3(s_axi_wvalid),
        .O(bvalid_r_i_2_n_0));
  FDRE bvalid_r_reg
       (.C(aclk),
        .CE(1'b1),
        .D(bvalid_r_i_2_n_0),
        .Q(bvalid_r_reg_0),
        .R(bvalid_r_i_1_n_0));
  LUT6 #(
    .INIT(64'hF0FFFFFF00080000)) 
    drop_i_1
       (.I0(\ld_b[2]_i_4_n_0 ),
        .I1(s_axis_tvalid),
        .I2(h_we),
        .I3(pkt_end_reg_n_0),
        .I4(p_1_in_9),
        .I5(drop),
        .O(drop_i_1_n_0));
  FDRE drop_reg
       (.C(aclk),
        .CE(1'b1),
        .D(drop_i_1_n_0),
        .Q(drop),
        .R(u_core_n_4));
  LUT2 #(
    .INIT(4'h6)) 
    dw_w_reg_r2_0_63_0_6_i_2
       (.I0(u_core_n_2),
        .I1(ph_sel[1]),
        .O(\u_ctrl/data0 ));
  LUT3 #(
    .INIT(8'h04)) 
    \ier[1]_i_1 
       (.I0(s_axi_awaddr[0]),
        .I1(s_axi_wstrb),
        .I2(\ier[1]_i_2_n_0 ),
        .O(ier0));
  LUT6 #(
    .INIT(64'hFFFFFFF7FFFFFFFF)) 
    \ier[1]_i_2 
       (.I0(s_axi_wvalid),
        .I1(s_axi_awvalid),
        .I2(bvalid_r_reg_0),
        .I3(s_axi_awaddr[1]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_awaddr[2]),
        .O(\ier[1]_i_2_n_0 ));
  FDRE \ier_reg[0] 
       (.C(aclk),
        .CE(ier0),
        .D(s_axi_wdata[0]),
        .Q(ier[0]),
        .R(bvalid_r_i_1_n_0));
  FDRE \ier_reg[1] 
       (.C(aclk),
        .CE(ier0),
        .D(s_axi_wdata[1]),
        .Q(ier[1]),
        .R(bvalid_r_i_1_n_0));
  LUT4 #(
    .INIT(16'hF888)) 
    irq_r_i_1
       (.I0(\isr_reg_n_0_[0] ),
        .I1(ier[0]),
        .I2(\isr_reg_n_0_[1] ),
        .I3(ier[1]),
        .O(irq_r_i_1_n_0));
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 irq INTERRUPT" *) 
  (* X_INTERFACE_PARAMETER = "SENSITIVITY LEVEL_HIGH" *) 
  FDRE irq_r_reg
       (.C(aclk),
        .CE(1'b1),
        .D(irq_r_i_1_n_0),
        .Q(irq),
        .R(bvalid_r_i_1_n_0));
  LUT6 #(
    .INIT(64'hFFFFF000F777F000)) 
    \isr[1]_i_1 
       (.I0(s_axi_wdata[1]),
        .I1(s_axi_awaddr[0]),
        .I2(\FSM_onehot_state[4]_i_4_n_0 ),
        .I3(pk_bad_reg_n_0),
        .I4(\isr_reg_n_0_[1] ),
        .I5(\ier[1]_i_2_n_0 ),
        .O(p_3_out[1]));
  FDRE \isr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[0]),
        .Q(\isr_reg_n_0_[0] ),
        .R(bvalid_r_i_1_n_0));
  FDRE \isr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(p_3_out[1]),
        .Q(\isr_reg_n_0_[1] ),
        .R(bvalid_r_i_1_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 lat_cnt0_carry
       (.CI(lat_cnt[0]),
        .CI_TOP(1'b0),
        .CO({lat_cnt0_carry_n_0,lat_cnt0_carry_n_1,lat_cnt0_carry_n_2,lat_cnt0_carry_n_3,lat_cnt0_carry_n_4,lat_cnt0_carry_n_5,lat_cnt0_carry_n_6,lat_cnt0_carry_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({lat_cnt0_carry_n_8,lat_cnt0_carry_n_9,lat_cnt0_carry_n_10,lat_cnt0_carry_n_11,lat_cnt0_carry_n_12,lat_cnt0_carry_n_13,lat_cnt0_carry_n_14,lat_cnt0_carry_n_15}),
        .S(lat_cnt[8:1]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 lat_cnt0_carry__0
       (.CI(lat_cnt0_carry_n_0),
        .CI_TOP(1'b0),
        .CO({lat_cnt0_carry__0_n_0,lat_cnt0_carry__0_n_1,lat_cnt0_carry__0_n_2,lat_cnt0_carry__0_n_3,lat_cnt0_carry__0_n_4,lat_cnt0_carry__0_n_5,lat_cnt0_carry__0_n_6,lat_cnt0_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({lat_cnt0_carry__0_n_8,lat_cnt0_carry__0_n_9,lat_cnt0_carry__0_n_10,lat_cnt0_carry__0_n_11,lat_cnt0_carry__0_n_12,lat_cnt0_carry__0_n_13,lat_cnt0_carry__0_n_14,lat_cnt0_carry__0_n_15}),
        .S(lat_cnt[16:9]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 lat_cnt0_carry__1
       (.CI(lat_cnt0_carry__0_n_0),
        .CI_TOP(1'b0),
        .CO({lat_cnt0_carry__1_n_0,lat_cnt0_carry__1_n_1,lat_cnt0_carry__1_n_2,lat_cnt0_carry__1_n_3,lat_cnt0_carry__1_n_4,lat_cnt0_carry__1_n_5,lat_cnt0_carry__1_n_6,lat_cnt0_carry__1_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({lat_cnt0_carry__1_n_8,lat_cnt0_carry__1_n_9,lat_cnt0_carry__1_n_10,lat_cnt0_carry__1_n_11,lat_cnt0_carry__1_n_12,lat_cnt0_carry__1_n_13,lat_cnt0_carry__1_n_14,lat_cnt0_carry__1_n_15}),
        .S(lat_cnt[24:17]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 lat_cnt0_carry__2
       (.CI(lat_cnt0_carry__1_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_lat_cnt0_carry__2_CO_UNCONNECTED[7:6],lat_cnt0_carry__2_n_2,lat_cnt0_carry__2_n_3,lat_cnt0_carry__2_n_4,lat_cnt0_carry__2_n_5,lat_cnt0_carry__2_n_6,lat_cnt0_carry__2_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({NLW_lat_cnt0_carry__2_O_UNCONNECTED[7],lat_cnt0_carry__2_n_9,lat_cnt0_carry__2_n_10,lat_cnt0_carry__2_n_11,lat_cnt0_carry__2_n_12,lat_cnt0_carry__2_n_13,lat_cnt0_carry__2_n_14,lat_cnt0_carry__2_n_15}),
        .S({1'b0,lat_cnt[31:25]}));
  (* SOFT_HLUTNM = "soft_lutpair202" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \lat_cnt[0]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt[0]),
        .O(\lat_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair214" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[10]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_14),
        .O(\lat_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair213" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[11]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_13),
        .O(\lat_cnt[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair213" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[12]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_12),
        .O(\lat_cnt[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair212" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[13]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_11),
        .O(\lat_cnt[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair212" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[14]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_10),
        .O(\lat_cnt[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair211" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[15]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_9),
        .O(\lat_cnt[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair211" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[16]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_8),
        .O(\lat_cnt[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair210" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[17]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_15),
        .O(\lat_cnt[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair210" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[18]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_14),
        .O(\lat_cnt[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair209" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[19]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_13),
        .O(\lat_cnt[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair218" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[1]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_15),
        .O(\lat_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair209" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[20]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_12),
        .O(\lat_cnt[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair208" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[21]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_11),
        .O(\lat_cnt[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair208" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[22]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_10),
        .O(\lat_cnt[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair207" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[23]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_9),
        .O(\lat_cnt[23]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair207" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[24]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__1_n_8),
        .O(\lat_cnt[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair206" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[25]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_15),
        .O(\lat_cnt[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair206" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[26]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_14),
        .O(\lat_cnt[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair205" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[27]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_13),
        .O(\lat_cnt[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair205" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[28]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_12),
        .O(\lat_cnt[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair204" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[29]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_11),
        .O(\lat_cnt[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair218" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[2]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_14),
        .O(\lat_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair204" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[30]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_10),
        .O(\lat_cnt[30]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \lat_cnt[31]_i_1 
       (.I0(p_0_in_8),
        .I1(\FSM_onehot_state_reg_n_0_[3] ),
        .O(\lat_cnt[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair202" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[31]_i_2 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__2_n_9),
        .O(\lat_cnt[31]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair217" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[3]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_13),
        .O(\lat_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair217" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[4]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_12),
        .O(\lat_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair216" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[5]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_11),
        .O(\lat_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair216" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[6]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_10),
        .O(\lat_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair215" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[7]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_9),
        .O(\lat_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair215" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[8]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry_n_8),
        .O(\lat_cnt[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair214" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \lat_cnt[9]_i_1 
       (.I0(p_0_in_8),
        .I1(lat_cnt0_carry__0_n_15),
        .O(\lat_cnt[9]_i_1_n_0 ));
  FDRE \lat_cnt_reg[0] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[0]_i_1_n_0 ),
        .Q(lat_cnt[0]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[10] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[10]_i_1_n_0 ),
        .Q(lat_cnt[10]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[11] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[11]_i_1_n_0 ),
        .Q(lat_cnt[11]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[12] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[12]_i_1_n_0 ),
        .Q(lat_cnt[12]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[13] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[13]_i_1_n_0 ),
        .Q(lat_cnt[13]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[14] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[14]_i_1_n_0 ),
        .Q(lat_cnt[14]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[15] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[15]_i_1_n_0 ),
        .Q(lat_cnt[15]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[16] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[16]_i_1_n_0 ),
        .Q(lat_cnt[16]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[17] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[17]_i_1_n_0 ),
        .Q(lat_cnt[17]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[18] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[18]_i_1_n_0 ),
        .Q(lat_cnt[18]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[19] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[19]_i_1_n_0 ),
        .Q(lat_cnt[19]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[1] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[1]_i_1_n_0 ),
        .Q(lat_cnt[1]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[20] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[20]_i_1_n_0 ),
        .Q(lat_cnt[20]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[21] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[21]_i_1_n_0 ),
        .Q(lat_cnt[21]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[22] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[22]_i_1_n_0 ),
        .Q(lat_cnt[22]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[23] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[23]_i_1_n_0 ),
        .Q(lat_cnt[23]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[24] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[24]_i_1_n_0 ),
        .Q(lat_cnt[24]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[25] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[25]_i_1_n_0 ),
        .Q(lat_cnt[25]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[26] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[26]_i_1_n_0 ),
        .Q(lat_cnt[26]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[27] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[27]_i_1_n_0 ),
        .Q(lat_cnt[27]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[28] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[28]_i_1_n_0 ),
        .Q(lat_cnt[28]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[29] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[29]_i_1_n_0 ),
        .Q(lat_cnt[29]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[2] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[2]_i_1_n_0 ),
        .Q(lat_cnt[2]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[30] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[30]_i_1_n_0 ),
        .Q(lat_cnt[30]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[31] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[31]_i_2_n_0 ),
        .Q(lat_cnt[31]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[3] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[3]_i_1_n_0 ),
        .Q(lat_cnt[3]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[4] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[4]_i_1_n_0 ),
        .Q(lat_cnt[4]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[5] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[5]_i_1_n_0 ),
        .Q(lat_cnt[5]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[6] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[6]_i_1_n_0 ),
        .Q(lat_cnt[6]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[7] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[7]_i_1_n_0 ),
        .Q(lat_cnt[7]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[8] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[8]_i_1_n_0 ),
        .Q(lat_cnt[8]),
        .R(u_core_n_4));
  FDRE \lat_cnt_reg[9] 
       (.C(aclk),
        .CE(\lat_cnt[31]_i_1_n_0 ),
        .D(\lat_cnt[9]_i_1_n_0 ),
        .Q(lat_cnt[9]),
        .R(u_core_n_4));
  LUT1 #(
    .INIT(2'h1)) 
    \lat_reg[0]_i_1 
       (.I0(lat_cnt[0]),
        .O(\lat_reg[0]_i_1_n_0 ));
  FDRE \lat_reg_reg[0] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(\lat_reg[0]_i_1_n_0 ),
        .Q(lat_reg[0]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[10] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_14),
        .Q(lat_reg[10]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[11] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_13),
        .Q(lat_reg[11]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[12] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_12),
        .Q(lat_reg[12]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[13] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_11),
        .Q(lat_reg[13]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[14] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_10),
        .Q(lat_reg[14]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[15] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_9),
        .Q(lat_reg[15]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[16] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_8),
        .Q(lat_reg[16]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[17] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_15),
        .Q(lat_reg[17]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[18] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_14),
        .Q(lat_reg[18]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[19] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_13),
        .Q(lat_reg[19]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[1] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_15),
        .Q(lat_reg[1]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[20] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_12),
        .Q(lat_reg[20]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[21] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_11),
        .Q(lat_reg[21]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[22] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_10),
        .Q(lat_reg[22]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[23] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_9),
        .Q(lat_reg[23]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[24] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__1_n_8),
        .Q(lat_reg[24]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[25] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_15),
        .Q(lat_reg[25]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[26] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_14),
        .Q(lat_reg[26]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[27] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_13),
        .Q(lat_reg[27]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[28] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_12),
        .Q(lat_reg[28]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[29] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_11),
        .Q(lat_reg[29]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[2] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_14),
        .Q(lat_reg[2]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[30] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_10),
        .Q(lat_reg[30]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[31] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__2_n_9),
        .Q(lat_reg[31]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[3] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_13),
        .Q(lat_reg[3]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[4] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_12),
        .Q(lat_reg[4]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[5] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_11),
        .Q(lat_reg[5]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[6] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_10),
        .Q(lat_reg[6]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[7] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_9),
        .Q(lat_reg[7]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[8] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry_n_8),
        .Q(lat_reg[8]),
        .R(u_core_n_4));
  FDRE \lat_reg_reg[9] 
       (.C(aclk),
        .CE(lat_reg_11),
        .D(lat_cnt0_carry__0_n_15),
        .Q(lat_reg[9]),
        .R(u_core_n_4));
  LUT5 #(
    .INIT(32'h00FF00A8)) 
    \ld_b[0]_i_1 
       (.I0(p_1_in_9),
        .I1(\ld_b[2]_i_4_n_0 ),
        .I2(\ld_b_reg_n_0_[1] ),
        .I3(\ld_b_reg_n_0_[0] ),
        .I4(\ld_b[1]_i_2_n_0 ),
        .O(ld_b[0]));
  LUT6 #(
    .INIT(64'hF00000FFF0000088)) 
    \ld_b[1]_i_1 
       (.I0(p_1_in_9),
        .I1(\ld_b[2]_i_4_n_0 ),
        .I2(m_tvalid_r_i_2_n_0),
        .I3(\ld_b_reg_n_0_[0] ),
        .I4(\ld_b_reg_n_0_[1] ),
        .I5(\ld_b[1]_i_2_n_0 ),
        .O(ld_b[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFA8)) 
    \ld_b[1]_i_2 
       (.I0(p_1_in_9),
        .I1(\ld_b[1]_i_3_n_0 ),
        .I2(\ld_b_reg_n_0_[2] ),
        .I3(\lat_cnt[31]_i_1_n_0 ),
        .I4(p_2_in),
        .I5(\FSM_onehot_state_reg_n_0_[4] ),
        .O(\ld_b[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \ld_b[1]_i_3 
       (.I0(pkt_end_reg_n_0),
        .I1(s_axis_tvalid),
        .O(\ld_b[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h888888888F888888)) 
    \ld_b[2]_i_1 
       (.I0(h_we),
        .I1(m_tvalid_r_i_2_n_0),
        .I2(\ld_b[2]_i_4_n_0 ),
        .I3(p_1_in_9),
        .I4(s_axis_tvalid),
        .I5(pkt_end_reg_n_0),
        .O(\ld_b[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h9999999999999990)) 
    \ld_b[2]_i_2 
       (.I0(u_core_n_9),
        .I1(\ld_b_reg_n_0_[2] ),
        .I2(\lat_cnt[31]_i_1_n_0 ),
        .I3(p_2_in),
        .I4(\FSM_onehot_state_reg_n_0_[4] ),
        .I5(p_1_in_9),
        .O(ld_b[2]));
  LUT3 #(
    .INIT(8'hEA)) 
    \ld_b[2]_i_4 
       (.I0(drop),
        .I1(wcnt_reg[6]),
        .I2(\ld_b[2]_i_6_n_0 ),
        .O(\ld_b[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFEEEEEEEEEEEEE)) 
    \ld_b[2]_i_6 
       (.I0(wcnt_reg[5]),
        .I1(wcnt_reg[4]),
        .I2(wcnt_reg[0]),
        .I3(wcnt_reg[1]),
        .I4(wcnt_reg[2]),
        .I5(wcnt_reg[3]),
        .O(\ld_b[2]_i_6_n_0 ));
  FDRE \ld_b_reg[0] 
       (.C(aclk),
        .CE(\ld_b[2]_i_1_n_0 ),
        .D(ld_b[0]),
        .Q(\ld_b_reg_n_0_[0] ),
        .R(u_core_n_4));
  FDRE \ld_b_reg[1] 
       (.C(aclk),
        .CE(\ld_b[2]_i_1_n_0 ),
        .D(ld_b[1]),
        .Q(\ld_b_reg_n_0_[1] ),
        .R(u_core_n_4));
  FDRE \ld_b_reg[2] 
       (.C(aclk),
        .CE(\ld_b[2]_i_1_n_0 ),
        .D(ld_b[2]),
        .Q(\ld_b_reg_n_0_[2] ),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'h0000000000000040)) 
    \ld_widx[6]_i_1 
       (.I0(pkt_end_reg_n_0),
        .I1(s_axis_tvalid),
        .I2(p_1_in_9),
        .I3(\ld_b_reg_n_0_[2] ),
        .I4(u_core_n_9),
        .I5(\ld_b[2]_i_4_n_0 ),
        .O(ld_word));
  FDRE \ld_widx_reg[0] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[0]),
        .Q(ld_widx[0]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[1] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[1]),
        .Q(ld_widx[1]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[2] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[2]),
        .Q(ld_widx[2]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[3] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[3]),
        .Q(ld_widx[3]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[4] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[4]),
        .Q(ld_widx[4]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[5] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[5]),
        .Q(ld_widx[5]),
        .R(u_core_n_4));
  FDRE \ld_widx_reg[6] 
       (.C(aclk),
        .CE(ld_word),
        .D(wcnt_reg[6]),
        .Q(ld_widx[6]),
        .R(u_core_n_4));
  FDRE \ld_word_reg[0] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[0]),
        .Q(\ld_word_reg_n_0_[0] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[10] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[10]),
        .Q(\ld_word_reg_n_0_[10] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[11] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[11]),
        .Q(\ld_word_reg_n_0_[11] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[12] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[12]),
        .Q(\ld_word_reg_n_0_[12] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[13] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[13]),
        .Q(\ld_word_reg_n_0_[13] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[14] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[14]),
        .Q(\ld_word_reg_n_0_[14] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[15] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[15]),
        .Q(\ld_word_reg_n_0_[15] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[16] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[16]),
        .Q(\ld_word_reg_n_0_[16] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[17] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[17]),
        .Q(\ld_word_reg_n_0_[17] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[18] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[18]),
        .Q(\ld_word_reg_n_0_[18] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[19] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[19]),
        .Q(\ld_word_reg_n_0_[19] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[1] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[1]),
        .Q(\ld_word_reg_n_0_[1] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[20] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[20]),
        .Q(\ld_word_reg_n_0_[20] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[21] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[21]),
        .Q(\ld_word_reg_n_0_[21] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[22] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[22]),
        .Q(\ld_word_reg_n_0_[22] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[23] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[23]),
        .Q(\ld_word_reg_n_0_[23] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[24] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[24]),
        .Q(\ld_word_reg_n_0_[24] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[25] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[25]),
        .Q(\ld_word_reg_n_0_[25] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[26] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[26]),
        .Q(\ld_word_reg_n_0_[26] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[27] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[27]),
        .Q(\ld_word_reg_n_0_[27] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[28] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[28]),
        .Q(\ld_word_reg_n_0_[28] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[29] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[29]),
        .Q(\ld_word_reg_n_0_[29] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[2] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[2]),
        .Q(\ld_word_reg_n_0_[2] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[30] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[30]),
        .Q(\ld_word_reg_n_0_[30] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[31] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[31]),
        .Q(\ld_word_reg_n_0_[31] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[3] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[3]),
        .Q(\ld_word_reg_n_0_[3] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[4] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[4]),
        .Q(\ld_word_reg_n_0_[4] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[5] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[5]),
        .Q(\ld_word_reg_n_0_[5] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[6] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[6]),
        .Q(\ld_word_reg_n_0_[6] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[7] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[7]),
        .Q(\ld_word_reg_n_0_[7] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[8] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[8]),
        .Q(\ld_word_reg_n_0_[8] ),
        .R(u_core_n_4));
  FDRE \ld_word_reg[9] 
       (.C(aclk),
        .CE(ld_word),
        .D(s_axis_tdata[9]),
        .Q(\ld_word_reg_n_0_[9] ),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'h00B0000000000000)) 
    \m_tdata_r[31]_i_2 
       (.I0(m_axis_tready),
        .I1(m_tvalid_r_reg_0),
        .I2(p_2_in),
        .I3(o_fin_reg_n_0),
        .I4(\ab_reg_n_0_[1] ),
        .I5(\ab_reg_n_0_[0] ),
        .O(m_tdata_r));
  FDRE \m_tdata_r_reg[0] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[0]),
        .Q(m_axis_tdata[0]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[10] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[10]),
        .Q(m_axis_tdata[10]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[11] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[11]),
        .Q(m_axis_tdata[11]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[12] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[12]),
        .Q(m_axis_tdata[12]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[13] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[13]),
        .Q(m_axis_tdata[13]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[14] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[14]),
        .Q(m_axis_tdata[14]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[15] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[15]),
        .Q(m_axis_tdata[15]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[16] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[16]),
        .Q(m_axis_tdata[16]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[17] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[17]),
        .Q(m_axis_tdata[17]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[18] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[18]),
        .Q(m_axis_tdata[18]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[19] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[19]),
        .Q(m_axis_tdata[19]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[1] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[1]),
        .Q(m_axis_tdata[1]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[20] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[20]),
        .Q(m_axis_tdata[20]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[21] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[21]),
        .Q(m_axis_tdata[21]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[22] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[22]),
        .Q(m_axis_tdata[22]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[23] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[23]),
        .Q(m_axis_tdata[23]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[24] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[0]),
        .Q(m_axis_tdata[24]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[25] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[1]),
        .Q(m_axis_tdata[25]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[26] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[2]),
        .Q(m_axis_tdata[26]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[27] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[3]),
        .Q(m_axis_tdata[27]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[28] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[4]),
        .Q(m_axis_tdata[28]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[29] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[5]),
        .Q(m_axis_tdata[29]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[2] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[2]),
        .Q(m_axis_tdata[2]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[30] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[6]),
        .Q(m_axis_tdata[30]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[31] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(o_data[7]),
        .Q(m_axis_tdata[31]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[3] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[3]),
        .Q(m_axis_tdata[3]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[4] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[4]),
        .Q(m_axis_tdata[4]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[5] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[5]),
        .Q(m_axis_tdata[5]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[6] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[6]),
        .Q(m_axis_tdata[6]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[7] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[7]),
        .Q(m_axis_tdata[7]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[8] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[8]),
        .Q(m_axis_tdata[8]),
        .R(u_core_n_4));
  FDRE \m_tdata_r_reg[9] 
       (.C(aclk),
        .CE(m_tdata_r),
        .D(asm_w[9]),
        .Q(m_axis_tdata[9]),
        .R(u_core_n_4));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    m_tlast_r_i_1
       (.I0(m_tlast_r_i_2_n_0),
        .I1(\rd_idx_reg_n_0_[8] ),
        .I2(\rd_idx_reg_n_0_[11] ),
        .I3(\rd_idx_reg_n_0_[10] ),
        .I4(\rd_idx_reg_n_0_[9] ),
        .O(p_1_in));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    m_tlast_r_i_2
       (.I0(\rd_idx_reg_n_0_[6] ),
        .I1(\rd_idx[9]_i_2_n_0 ),
        .I2(\rd_idx_reg_n_0_[7] ),
        .O(m_tlast_r_i_2_n_0));
  FDRE m_tlast_r_reg
       (.C(aclk),
        .CE(m_tdata_r),
        .D(p_1_in),
        .Q(m_tlast_r_reg_0),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'hF7777777F0000000)) 
    m_tvalid_r_i_1
       (.I0(m_axis_tready),
        .I1(m_tvalid_r_i_2_n_0),
        .I2(\ab_reg_n_0_[0] ),
        .I3(\ab_reg_n_0_[1] ),
        .I4(m_tvalid_r_i_3_n_0),
        .I5(m_tvalid_r_reg_0),
        .O(m_tvalid_r_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    m_tvalid_r_i_2
       (.I0(p_0_in_8),
        .I1(\FSM_onehot_state_reg_n_0_[3] ),
        .I2(p_2_in),
        .I3(\FSM_onehot_state_reg_n_0_[4] ),
        .I4(p_1_in_9),
        .O(m_tvalid_r_i_2_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    m_tvalid_r_i_3
       (.I0(p_2_in),
        .I1(o_fin_reg_n_0),
        .O(m_tvalid_r_i_3_n_0));
  FDRE m_tvalid_r_reg
       (.C(aclk),
        .CE(1'b1),
        .D(m_tvalid_r_i_1_n_0),
        .Q(m_tvalid_r_reg_0),
        .R(u_core_n_4));
  (* SOFT_HLUTNM = "soft_lutpair186" *) 
  LUT4 #(
    .INIT(16'h2F00)) 
    o_fin_i_2
       (.I0(m_axis_tready),
        .I1(m_tlast_r_reg_0),
        .I2(m_tvalid_r_reg_0),
        .I3(p_2_in),
        .O(o_fin));
  FDRE o_fin_reg
       (.C(aclk),
        .CE(1'b1),
        .D(u_core_n_12),
        .Q(o_fin_reg_n_0),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'h40407FFF40404000)) 
    pk_bad_i_1
       (.I0(pkt_end_reg_n_0),
        .I1(pk_bad_i_2_n_0),
        .I2(s_axis_tvalid),
        .I3(pk_bad_i_3_n_0),
        .I4(drop_10),
        .I5(pk_bad_reg_n_0),
        .O(pk_bad_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair198" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    pk_bad_i_2
       (.I0(p_1_in_9),
        .I1(\ld_b_reg_n_0_[2] ),
        .I2(\ld_b_reg_n_0_[0] ),
        .I3(\ld_b_reg_n_0_[1] ),
        .O(pk_bad_i_2_n_0));
  LUT4 #(
    .INIT(16'h7F00)) 
    pk_bad_i_3
       (.I0(wcnt_reg[6]),
        .I1(wcnt_reg[2]),
        .I2(wcnt_reg[3]),
        .I3(s_axis_tlast),
        .O(pk_bad_i_3_n_0));
  LUT6 #(
    .INIT(64'h000F000800000000)) 
    pk_bad_i_4
       (.I0(\ld_b[2]_i_4_n_0 ),
        .I1(s_axis_tvalid),
        .I2(\ld_b_reg_n_0_[2] ),
        .I3(u_core_n_9),
        .I4(pkt_end_reg_n_0),
        .I5(p_1_in_9),
        .O(drop_10));
  FDRE pk_bad_reg
       (.C(aclk),
        .CE(1'b1),
        .D(pk_bad_i_1_n_0),
        .Q(pk_bad_reg_n_0),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'hFFF00008FFFF0000)) 
    pkt_end_i_1
       (.I0(s_axis_tlast),
        .I1(s_axis_tvalid),
        .I2(\ld_b_reg_n_0_[2] ),
        .I3(u_core_n_9),
        .I4(pkt_end_reg_n_0),
        .I5(p_1_in_9),
        .O(pkt_end_i_1_n_0));
  FDRE pkt_end_reg
       (.C(aclk),
        .CE(1'b1),
        .D(pkt_end_i_1_n_0),
        .Q(pkt_end_reg_n_0),
        .R(u_core_n_4));
  LUT2 #(
    .INIT(4'h2)) 
    \rd0_addr[5]_i_4 
       (.I0(ph_sel[0]),
        .I1(ph_sel[1]),
        .O(\rd0_addr[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT5 #(
    .INIT(32'h00002AAA)) 
    \rd_idx[0]_i_1 
       (.I0(p_2_in),
        .I1(m_tvalid_r_reg_0),
        .I2(m_axis_tready),
        .I3(m_tlast_r_reg_0),
        .I4(\rd_idx_reg_n_0_[0] ),
        .O(\rd_idx[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0888888804444444)) 
    \rd_idx[10]_i_1 
       (.I0(\rd_idx[11]_i_5_n_0 ),
        .I1(p_2_in),
        .I2(m_tvalid_r_reg_0),
        .I3(m_axis_tready),
        .I4(m_tlast_r_reg_0),
        .I5(\rd_idx_reg_n_0_[10] ),
        .O(\rd_idx[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB040)) 
    \rd_idx[11]_i_2 
       (.I0(\rd_idx[11]_i_5_n_0 ),
        .I1(\rd_idx_reg_n_0_[10] ),
        .I2(\rd_idx[11]_i_6_n_0 ),
        .I3(\rd_idx_reg_n_0_[11] ),
        .O(\rd_idx[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair191" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \rd_idx[11]_i_3 
       (.I0(\rd_idx_reg_n_0_[9] ),
        .I1(\rd_idx_reg_n_0_[10] ),
        .I2(\rd_idx_reg_n_0_[11] ),
        .I3(\rd_idx_reg_n_0_[8] ),
        .I4(m_tlast_r_i_2_n_0),
        .O(\rd_idx[11]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair190" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \rd_idx[11]_i_5 
       (.I0(\rd_idx_reg_n_0_[8] ),
        .I1(\rd_idx_reg_n_0_[6] ),
        .I2(\rd_idx[9]_i_2_n_0 ),
        .I3(\rd_idx_reg_n_0_[7] ),
        .I4(\rd_idx_reg_n_0_[9] ),
        .O(\rd_idx[11]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair187" *) 
  LUT4 #(
    .INIT(16'h7F00)) 
    \rd_idx[11]_i_6 
       (.I0(m_tlast_r_reg_0),
        .I1(m_axis_tready),
        .I2(m_tvalid_r_reg_0),
        .I3(p_2_in),
        .O(\rd_idx[11]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00007F007F000000)) 
    \rd_idx[1]_i_1 
       (.I0(m_tlast_r_reg_0),
        .I1(m_axis_tready),
        .I2(m_tvalid_r_reg_0),
        .I3(p_2_in),
        .I4(\rd_idx_reg_n_0_[0] ),
        .I5(\rd_idx_reg_n_0_[1] ),
        .O(\rd_idx[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \rd_idx[2]_i_1 
       (.I0(\rd_idx[11]_i_6_n_0 ),
        .I1(\rd_idx_reg_n_0_[1] ),
        .I2(\rd_idx_reg_n_0_[0] ),
        .I3(\rd_idx_reg_n_0_[2] ),
        .O(\rd_idx[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair188" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \rd_idx[3]_i_1 
       (.I0(\rd_idx[11]_i_6_n_0 ),
        .I1(\rd_idx_reg_n_0_[2] ),
        .I2(\rd_idx_reg_n_0_[0] ),
        .I3(\rd_idx_reg_n_0_[1] ),
        .I4(\rd_idx_reg_n_0_[3] ),
        .O(\rd_idx[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \rd_idx[4]_i_1 
       (.I0(\rd_idx[11]_i_6_n_0 ),
        .I1(\rd_idx_reg_n_0_[3] ),
        .I2(\rd_idx_reg_n_0_[1] ),
        .I3(\rd_idx_reg_n_0_[0] ),
        .I4(\rd_idx_reg_n_0_[2] ),
        .I5(\rd_idx_reg_n_0_[4] ),
        .O(\rd_idx[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0888888804444444)) 
    \rd_idx[5]_i_1 
       (.I0(\rd_idx[5]_i_2_n_0 ),
        .I1(p_2_in),
        .I2(m_tvalid_r_reg_0),
        .I3(m_axis_tready),
        .I4(m_tlast_r_reg_0),
        .I5(\rd_idx_reg_n_0_[5] ),
        .O(\rd_idx[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \rd_idx[5]_i_2 
       (.I0(\rd_idx_reg_n_0_[3] ),
        .I1(\rd_idx_reg_n_0_[1] ),
        .I2(\rd_idx_reg_n_0_[0] ),
        .I3(\rd_idx_reg_n_0_[2] ),
        .I4(\rd_idx_reg_n_0_[4] ),
        .O(\rd_idx[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0888888804444444)) 
    \rd_idx[6]_i_1 
       (.I0(\rd_idx[9]_i_2_n_0 ),
        .I1(p_2_in),
        .I2(m_tvalid_r_reg_0),
        .I3(m_axis_tready),
        .I4(m_tlast_r_reg_0),
        .I5(\rd_idx_reg_n_0_[6] ),
        .O(\rd_idx[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT4 #(
    .INIT(16'hB040)) 
    \rd_idx[7]_i_1 
       (.I0(\rd_idx[9]_i_2_n_0 ),
        .I1(\rd_idx_reg_n_0_[6] ),
        .I2(\rd_idx[11]_i_6_n_0 ),
        .I3(\rd_idx_reg_n_0_[7] ),
        .O(\rd_idx[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair189" *) 
  LUT5 #(
    .INIT(32'hDF200000)) 
    \rd_idx[8]_i_1 
       (.I0(\rd_idx_reg_n_0_[7] ),
        .I1(\rd_idx[9]_i_2_n_0 ),
        .I2(\rd_idx_reg_n_0_[6] ),
        .I3(\rd_idx_reg_n_0_[8] ),
        .I4(\rd_idx[11]_i_6_n_0 ),
        .O(\rd_idx[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hDFFF000020000000)) 
    \rd_idx[9]_i_1 
       (.I0(\rd_idx_reg_n_0_[7] ),
        .I1(\rd_idx[9]_i_2_n_0 ),
        .I2(\rd_idx_reg_n_0_[6] ),
        .I3(\rd_idx_reg_n_0_[8] ),
        .I4(\rd_idx[11]_i_6_n_0 ),
        .I5(\rd_idx_reg_n_0_[9] ),
        .O(\rd_idx[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \rd_idx[9]_i_2 
       (.I0(\rd_idx_reg_n_0_[4] ),
        .I1(\rd_idx_reg_n_0_[2] ),
        .I2(\rd_idx_reg_n_0_[0] ),
        .I3(\rd_idx_reg_n_0_[1] ),
        .I4(\rd_idx_reg_n_0_[3] ),
        .I5(\rd_idx_reg_n_0_[5] ),
        .O(\rd_idx[9]_i_2_n_0 ));
  FDRE \rd_idx_reg[0] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[0]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[0] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[10] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[10]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[10] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[11] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[11]_i_2_n_0 ),
        .Q(\rd_idx_reg_n_0_[11] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[1] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[1]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[1] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[2] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[2]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[2] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[3] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[3]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[3] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[4] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[4]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[4] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[5] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[5]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[5] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[6] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[6]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[6] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[7] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[7]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[7] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[8] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[8]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[8] ),
        .R(u_core_n_4));
  FDRE \rd_idx_reg[9] 
       (.C(aclk),
        .CE(u_core_n_11),
        .D(\rd_idx[9]_i_1_n_0 ),
        .Q(\rd_idx_reg_n_0_[9] ),
        .R(u_core_n_4));
  LUT6 #(
    .INIT(64'hFFFFFFFFAAEAAAAA)) 
    \rdata_r[0]_i_1 
       (.I0(\rdata_r[0]_i_2_n_0 ),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(lat_reg[0]),
        .I5(\rdata_r[0]_i_3_n_0 ),
        .O(\rdata_r[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00F0004400000000)) 
    \rdata_r[0]_i_2 
       (.I0(s_axi_araddr[1]),
        .I1(ier[0]),
        .I2(\isr_reg_n_0_[0] ),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000FA0000000FC0)) 
    \rdata_r[0]_i_3 
       (.I0(rx_words),
        .I1(\lat_cnt[31]_i_1_n_0 ),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000AFC0)) 
    \rdata_r[10]_i_1 
       (.I0(lat_reg[10]),
        .I1(\state_reg_n_0_[2] ),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair194" *) 
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[11]_i_1 
       (.I0(lat_reg[11]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[11]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[12]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[12]),
        .O(\rdata_r[12]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[13]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[13]),
        .O(\rdata_r[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair195" *) 
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[14]_i_1 
       (.I0(lat_reg[14]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[15]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[15]),
        .O(\rdata_r[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[16]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[16]),
        .O(\rdata_r[16]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[17]_i_1 
       (.I0(lat_reg[17]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[17]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[18]_i_1 
       (.I0(lat_reg[18]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[18]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[19]_i_1 
       (.I0(lat_reg[19]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[19]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFEAEAEA)) 
    \rdata_r[1]_i_1 
       (.I0(\rdata_r[1]_i_2_n_0 ),
        .I1(\rdata_r[3]_i_2_n_0 ),
        .I2(sts_done),
        .I3(lat_reg[1]),
        .I4(\rdata_r[1]_i_3_n_0 ),
        .O(\rdata_r[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF0A000C000A000C0)) 
    \rdata_r[1]_i_2 
       (.I0(ier[1]),
        .I1(p_4_in),
        .I2(\rdata_r[1]_i_4_n_0 ),
        .I3(s_axi_araddr[0]),
        .I4(s_axi_araddr[2]),
        .I5(\isr_reg_n_0_[1] ),
        .O(\rdata_r[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \rdata_r[1]_i_3 
       (.I0(s_axi_araddr[2]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[0]),
        .O(\rdata_r[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair195" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rdata_r[1]_i_4 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[3]),
        .O(\rdata_r[1]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[20]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[20]),
        .O(\rdata_r[20]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[21]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[21]),
        .O(\rdata_r[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair193" *) 
  LUT5 #(
    .INIT(32'h00E00030)) 
    \rdata_r[22]_i_1 
       (.I0(lat_reg[22]),
        .I1(s_axi_araddr[2]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[3]),
        .I4(s_axi_araddr[0]),
        .O(\rdata_r[22]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[23]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[23]),
        .O(\rdata_r[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[24]_i_1 
       (.I0(lat_reg[24]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[24]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[25]_i_1 
       (.I0(lat_reg[25]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[25]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[26]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[26]),
        .O(\rdata_r[26]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[27]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[27]),
        .O(\rdata_r[27]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[28]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[28]),
        .O(\rdata_r[28]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[29]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[29]),
        .O(\rdata_r[29]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFF8F8F8)) 
    \rdata_r[2]_i_1 
       (.I0(\rdata_r[3]_i_2_n_0 ),
        .I1(p_1_in_9),
        .I2(\rdata_r[3]_i_3_n_0 ),
        .I3(lat_reg[2]),
        .I4(\rdata_r[3]_i_4_n_0 ),
        .O(\rdata_r[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000B00)) 
    \rdata_r[30]_i_1 
       (.I0(lat_reg[30]),
        .I1(s_axi_araddr[0]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[31]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[31]),
        .O(\rdata_r[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFF8F8F8)) 
    \rdata_r[3]_i_1 
       (.I0(\rdata_r[3]_i_2_n_0 ),
        .I1(p_2_in),
        .I2(\rdata_r[3]_i_3_n_0 ),
        .I3(lat_reg[3]),
        .I4(\rdata_r[3]_i_4_n_0 ),
        .O(\rdata_r[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair193" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    \rdata_r[3]_i_2 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[3]),
        .I3(s_axi_araddr[2]),
        .O(\rdata_r[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair192" *) 
  LUT5 #(
    .INIT(32'h44400000)) 
    \rdata_r[3]_i_3 
       (.I0(s_axi_araddr[3]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .I3(rx_words),
        .I4(s_axi_araddr[2]),
        .O(\rdata_r[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair194" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \rdata_r[3]_i_4 
       (.I0(s_axi_araddr[3]),
        .I1(s_axi_araddr[1]),
        .I2(s_axi_araddr[0]),
        .O(\rdata_r[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000AFC0)) 
    \rdata_r[4]_i_1 
       (.I0(lat_reg[4]),
        .I1(sts_err),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000AFC0)) 
    \rdata_r[5]_i_1 
       (.I0(lat_reg[5]),
        .I1(\FSM_onehot_state_reg_n_0_[4] ),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00000000EEC00000)) 
    \rdata_r[6]_i_1 
       (.I0(lat_reg[6]),
        .I1(s_axi_araddr[2]),
        .I2(rx_words),
        .I3(s_axi_araddr[0]),
        .I4(s_axi_araddr[1]),
        .I5(s_axi_araddr[3]),
        .O(\rdata_r[6]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00200000)) 
    \rdata_r[7]_i_1 
       (.I0(s_axi_araddr[0]),
        .I1(s_axi_araddr[3]),
        .I2(s_axi_araddr[1]),
        .I3(s_axi_araddr[2]),
        .I4(lat_reg[7]),
        .O(\rdata_r[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000A0C0)) 
    \rdata_r[8]_i_1 
       (.I0(lat_reg[8]),
        .I1(\state_reg_n_0_[0] ),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000AFC0)) 
    \rdata_r[9]_i_1 
       (.I0(lat_reg[9]),
        .I1(\state_reg_n_0_[1] ),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .I4(s_axi_araddr[3]),
        .I5(s_axi_araddr[2]),
        .O(\rdata_r[9]_i_1_n_0 ));
  FDRE \rdata_r_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[0]_i_1_n_0 ),
        .Q(s_axi_rdata[0]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[10] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[10]_i_1_n_0 ),
        .Q(s_axi_rdata[10]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[11] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[11]_i_1_n_0 ),
        .Q(s_axi_rdata[11]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[12] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[12]_i_1_n_0 ),
        .Q(s_axi_rdata[12]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[13] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[13]_i_1_n_0 ),
        .Q(s_axi_rdata[13]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[14] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[14]_i_1_n_0 ),
        .Q(s_axi_rdata[14]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[15] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[15]_i_1_n_0 ),
        .Q(s_axi_rdata[15]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[16] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[16]_i_1_n_0 ),
        .Q(s_axi_rdata[16]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[17] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[17]_i_1_n_0 ),
        .Q(s_axi_rdata[17]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[18] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[18]_i_1_n_0 ),
        .Q(s_axi_rdata[18]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[19] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[19]_i_1_n_0 ),
        .Q(s_axi_rdata[19]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[1]_i_1_n_0 ),
        .Q(s_axi_rdata[1]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[20] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[20]_i_1_n_0 ),
        .Q(s_axi_rdata[20]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[21] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[21]_i_1_n_0 ),
        .Q(s_axi_rdata[21]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[22] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[22]_i_1_n_0 ),
        .Q(s_axi_rdata[22]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[23] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[23]_i_1_n_0 ),
        .Q(s_axi_rdata[23]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[24] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[24]_i_1_n_0 ),
        .Q(s_axi_rdata[24]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[25] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[25]_i_1_n_0 ),
        .Q(s_axi_rdata[25]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[26] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[26]_i_1_n_0 ),
        .Q(s_axi_rdata[26]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[27] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[27]_i_1_n_0 ),
        .Q(s_axi_rdata[27]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[28] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[28]_i_1_n_0 ),
        .Q(s_axi_rdata[28]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[29] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[29]_i_1_n_0 ),
        .Q(s_axi_rdata[29]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[2]_i_1_n_0 ),
        .Q(s_axi_rdata[2]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[30] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[30]_i_1_n_0 ),
        .Q(s_axi_rdata[30]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[31] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[31]_i_1_n_0 ),
        .Q(s_axi_rdata[31]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[3]_i_1_n_0 ),
        .Q(s_axi_rdata[3]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[4] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[4]_i_1_n_0 ),
        .Q(s_axi_rdata[4]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[5] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[5]_i_1_n_0 ),
        .Q(s_axi_rdata[5]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[6] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[6]_i_1_n_0 ),
        .Q(s_axi_rdata[6]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[7] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[7]_i_1_n_0 ),
        .Q(s_axi_rdata[7]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[8] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[8]_i_1_n_0 ),
        .Q(s_axi_rdata[8]),
        .R(bvalid_r_i_1_n_0));
  FDRE \rdata_r_reg[9] 
       (.C(aclk),
        .CE(E),
        .D(\rdata_r[9]_i_1_n_0 ),
        .Q(s_axi_rdata[9]),
        .R(bvalid_r_i_1_n_0));
  LUT3 #(
    .INIT(8'h4E)) 
    rvalid_r_i_1
       (.I0(s_axi_rvalid),
        .I1(s_axi_arvalid),
        .I2(s_axi_rready),
        .O(rvalid_r_i_1_n_0));
  FDRE rvalid_r_reg
       (.C(aclk),
        .CE(1'b1),
        .D(rvalid_r_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(bvalid_r_i_1_n_0));
  LUT4 #(
    .INIT(16'hFF04)) 
    \rx_words[6]_i_1 
       (.I0(pk_bad_reg_n_0),
        .I1(p_1_in_9),
        .I2(\wcnt[6]_i_4_n_0 ),
        .I3(rx_words),
        .O(\rx_words[6]_i_1_n_0 ));
  FDRE \rx_words_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\rx_words[6]_i_1_n_0 ),
        .Q(rx_words),
        .R(u_core_n_4));
  LUT2 #(
    .INIT(4'h2)) 
    s_axi_arready_INST_0
       (.I0(s_axi_arvalid),
        .I1(s_axi_rvalid),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair200" *) 
  LUT3 #(
    .INIT(8'h40)) 
    s_axi_wready_INST_0
       (.I0(bvalid_r_reg_0),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .O(s_axi_awready));
  (* SOFT_HLUTNM = "soft_lutpair184" *) 
  LUT5 #(
    .INIT(32'h00000100)) 
    s_axis_tready_INST_0
       (.I0(\ld_b_reg_n_0_[1] ),
        .I1(\ld_b_reg_n_0_[0] ),
        .I2(\ld_b_reg_n_0_[2] ),
        .I3(p_1_in_9),
        .I4(pkt_end_reg_n_0),
        .O(s_axis_tready));
  (* SOFT_HLUTNM = "soft_lutpair203" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \srst_cnt[0]_i_1 
       (.I0(\srst_cnt_reg_n_0_[0] ),
        .O(srst_cnt0[0]));
  LUT5 #(
    .INIT(32'h0020FFFF)) 
    \srst_cnt[1]_i_1 
       (.I0(s_axi_wdata[2]),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_wstrb),
        .I3(\srst_cnt[1]_i_4_n_0 ),
        .I4(aresetn),
        .O(\srst_cnt[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \srst_cnt[1]_i_2 
       (.I0(\srst_cnt_reg_n_0_[1] ),
        .I1(\srst_cnt_reg_n_0_[0] ),
        .I2(\srst_cnt_reg_n_0_[2] ),
        .O(soft_rst));
  (* SOFT_HLUTNM = "soft_lutpair203" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \srst_cnt[1]_i_3 
       (.I0(\srst_cnt_reg_n_0_[1] ),
        .I1(\srst_cnt_reg_n_0_[0] ),
        .O(srst_cnt0[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFF7)) 
    \srst_cnt[1]_i_4 
       (.I0(s_axi_wvalid),
        .I1(s_axi_awvalid),
        .I2(bvalid_r_reg_0),
        .I3(s_axi_awaddr[1]),
        .I4(s_axi_awaddr[3]),
        .I5(s_axi_awaddr[2]),
        .O(\srst_cnt[1]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFA8)) 
    \srst_cnt[2]_i_1 
       (.I0(\srst_cnt_reg_n_0_[2] ),
        .I1(\srst_cnt_reg_n_0_[0] ),
        .I2(\srst_cnt_reg_n_0_[1] ),
        .I3(srst_cnt1),
        .O(\srst_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair197" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    \srst_cnt[2]_i_2 
       (.I0(\srst_cnt[1]_i_4_n_0 ),
        .I1(s_axi_wstrb),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_wdata[2]),
        .O(srst_cnt1));
  FDRE \srst_cnt_reg[0] 
       (.C(aclk),
        .CE(soft_rst),
        .D(srst_cnt0[0]),
        .Q(\srst_cnt_reg_n_0_[0] ),
        .R(\srst_cnt[1]_i_1_n_0 ));
  FDRE \srst_cnt_reg[1] 
       (.C(aclk),
        .CE(soft_rst),
        .D(srst_cnt0[1]),
        .Q(\srst_cnt_reg_n_0_[1] ),
        .R(\srst_cnt[1]_i_1_n_0 ));
  FDRE \srst_cnt_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\srst_cnt[2]_i_1_n_0 ),
        .Q(\srst_cnt_reg_n_0_[2] ),
        .R(bvalid_r_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair197" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    start_pulse_i_1
       (.I0(\srst_cnt[1]_i_4_n_0 ),
        .I1(s_axi_wstrb),
        .I2(s_axi_awaddr[0]),
        .I3(s_axi_wdata[0]),
        .O(start_pulse0));
  FDRE start_pulse_reg
       (.C(aclk),
        .CE(1'b1),
        .D(start_pulse0),
        .Q(start_pulse),
        .R(bvalid_r_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair199" *) 
  LUT4 #(
    .INIT(16'h000D)) 
    \state[0]_i_1 
       (.I0(p_4_in),
        .I1(\state_reg_n_0_[1] ),
        .I2(\state_reg_n_0_[0] ),
        .I3(\state_reg_n_0_[2] ),
        .O(\state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair199" *) 
  LUT4 #(
    .INIT(16'h005E)) 
    \state[1]_i_1 
       (.I0(\state_reg_n_0_[1] ),
        .I1(p_4_in),
        .I2(\state_reg_n_0_[0] ),
        .I3(\state_reg_n_0_[2] ),
        .O(\state[1]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \state[2]_i_1 
       (.I0(\state_reg_n_0_[2] ),
        .I1(\state_reg_n_0_[1] ),
        .I2(\state_reg_n_0_[0] ),
        .O(\state[2]_i_1_n_0 ));
  FDRE \state_reg[0] 
       (.C(aclk),
        .CE(state),
        .D(\state[0]_i_1_n_0 ),
        .Q(\state_reg_n_0_[0] ),
        .R(u_core_n_4));
  FDRE \state_reg[1] 
       (.C(aclk),
        .CE(state),
        .D(\state[1]_i_1_n_0 ),
        .Q(\state_reg_n_0_[1] ),
        .R(u_core_n_4));
  FDRE \state_reg[2] 
       (.C(aclk),
        .CE(state),
        .D(\state[2]_i_1_n_0 ),
        .Q(\state_reg_n_0_[2] ),
        .R(u_core_n_4));
  FDRE sts_done_reg
       (.C(aclk),
        .CE(1'b1),
        .D(sts_done0),
        .Q(sts_done),
        .R(bvalid_r_i_1_n_0));
  LUT6 #(
    .INIT(64'hF888FF88FF88FF88)) 
    sts_err_i_1
       (.I0(\FSM_onehot_state[4]_i_4_n_0 ),
        .I1(pk_bad_reg_n_0),
        .I2(\srst_cnt[1]_i_4_n_0 ),
        .I3(sts_err),
        .I4(s_axi_wdata[3]),
        .I5(s_axi_awaddr[0]),
        .O(sts_err0));
  FDRE sts_err_reg
       (.C(aclk),
        .CE(1'b1),
        .D(sts_err0),
        .Q(sts_err),
        .R(bvalid_r_i_1_n_0));
  design_1_dw_conv_accelerator_0_0_dw_conv_top u_core
       (.ADDRB(u_core_n_2),
        .D(p_3_out[0]),
        .E(lat_reg_11),
        .\FSM_onehot_state_reg[4] (state),
        .Q(ph_sel),
        .\ab_reg[0] ({\ab_reg_n_0_[1] ,\ab_reg_n_0_[0] }),
        .\ab_reg[0]_0 (m_tvalid_r_reg_0),
        .\ab_reg[0]_1 (m_tvalid_r_i_3_n_0),
        .\ab_reg[0]_2 (m_tlast_r_reg_0),
        .\ab_reg[1] (\inst/ ),
        .aclk(aclk),
        .aresetn(aresetn),
        .\asm_w_reg[7] ({\rd_idx_reg_n_0_[11] ,\rd_idx_reg_n_0_[10] ,\rd_idx_reg_n_0_[9] ,\rd_idx_reg_n_0_[8] ,\rd_idx_reg_n_0_[7] ,\rd_idx_reg_n_0_[6] ,\rd_idx_reg_n_0_[5] ,\rd_idx_reg_n_0_[4] ,\rd_idx_reg_n_0_[3] ,\rd_idx_reg_n_0_[2] ,\rd_idx_reg_n_0_[1] ,\rd_idx_reg_n_0_[0] }),
        .data0(\u_ctrl/data0 ),
        .h_we(h_we),
        .\isr_reg[0] (\ier[1]_i_2_n_0 ),
        .\isr_reg[0]_0 (\isr_reg_n_0_[0] ),
        .\ld_b_reg[0] (u_core_n_9),
        .\ld_b_reg[0]_0 ({\ld_b_reg_n_0_[2] ,\ld_b_reg_n_0_[1] ,\ld_b_reg_n_0_[0] }),
        .m_axis_tready(m_axis_tready),
        .o_fin(o_fin),
        .o_fin_reg(u_core_n_11),
        .o_fin_reg_0(u_core_n_12),
        .o_fin_reg_1(m_tdata_r),
        .\ph_reg[0]_rep__0 (\srst_cnt_reg_n_0_[2] ),
        .\ph_reg[0]_rep__0_0 ({\srst_cnt_reg_n_0_[1] ,\srst_cnt_reg_n_0_[0] }),
        .pw_w_reg_r8_0_15_0_7_0({\ld_word_reg_n_0_[31] ,\ld_word_reg_n_0_[30] ,\ld_word_reg_n_0_[29] ,\ld_word_reg_n_0_[28] ,\ld_word_reg_n_0_[27] ,\ld_word_reg_n_0_[26] ,\ld_word_reg_n_0_[25] ,\ld_word_reg_n_0_[24] ,\ld_word_reg_n_0_[23] ,\ld_word_reg_n_0_[22] ,\ld_word_reg_n_0_[21] ,\ld_word_reg_n_0_[20] ,\ld_word_reg_n_0_[19] ,\ld_word_reg_n_0_[18] ,\ld_word_reg_n_0_[17] ,\ld_word_reg_n_0_[16] ,\ld_word_reg_n_0_[15] ,\ld_word_reg_n_0_[14] ,\ld_word_reg_n_0_[13] ,\ld_word_reg_n_0_[12] ,\ld_word_reg_n_0_[11] ,\ld_word_reg_n_0_[10] ,\ld_word_reg_n_0_[9] ,\ld_word_reg_n_0_[8] ,\ld_word_reg_n_0_[7] ,\ld_word_reg_n_0_[6] ,\ld_word_reg_n_0_[5] ,\ld_word_reg_n_0_[4] ,\ld_word_reg_n_0_[3] ,\ld_word_reg_n_0_[2] ,\ld_word_reg_n_0_[1] ,\ld_word_reg_n_0_[0] }),
        .\rd0_addr_reg[0] (\rd0_addr[5]_i_4_n_0 ),
        .\rd_idx_reg[0] (o_fin_reg_n_0),
        .\rd_idx_reg[0]_0 (\rd_idx[11]_i_3_n_0 ),
        .\rd_idx_reg[8] (o_data),
        .\rdata_reg[31] (ld_widx),
        .s_axi_awaddr(s_axi_awaddr[0]),
        .s_axi_wdata(s_axi_wdata[1:0]),
        .\srst_cnt_reg[2] (u_core_n_4),
        .start_pulse(start_pulse),
        .\state_reg[0] ({\FSM_onehot_state_reg_n_0_[4] ,\FSM_onehot_state_reg_n_0_[3] ,p_0_in_8,p_2_in}),
        .\state_reg[0]_0 (pk_bad_reg_n_0),
        .\state_reg[0]_1 (\FSM_onehot_state[4]_i_4_n_0 ),
        .sts_done(sts_done),
        .sts_done0(sts_done0),
        .sts_done_reg(\srst_cnt[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair196" *) 
  LUT4 #(
    .INIT(16'h00FD)) 
    \wcnt[0]_i_1 
       (.I0(pkt_end_reg_n_0),
        .I1(\ld_b_reg_n_0_[1] ),
        .I2(\ld_b_reg_n_0_[0] ),
        .I3(wcnt_reg[0]),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair196" *) 
  LUT5 #(
    .INIT(32'h00EFEF00)) 
    \wcnt[1]_i_1 
       (.I0(\ld_b_reg_n_0_[0] ),
        .I1(\ld_b_reg_n_0_[1] ),
        .I2(pkt_end_reg_n_0),
        .I3(wcnt_reg[0]),
        .I4(wcnt_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \wcnt[2]_i_1 
       (.I0(\wcnt[6]_i_4_n_0 ),
        .I1(wcnt_reg[1]),
        .I2(wcnt_reg[0]),
        .I3(wcnt_reg[2]),
        .O(p_0_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair183" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \wcnt[3]_i_1 
       (.I0(\wcnt[6]_i_4_n_0 ),
        .I1(wcnt_reg[2]),
        .I2(wcnt_reg[0]),
        .I3(wcnt_reg[1]),
        .I4(wcnt_reg[3]),
        .O(p_0_in[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \wcnt[4]_i_1 
       (.I0(\wcnt[6]_i_4_n_0 ),
        .I1(wcnt_reg[2]),
        .I2(wcnt_reg[3]),
        .I3(wcnt_reg[0]),
        .I4(wcnt_reg[1]),
        .I5(wcnt_reg[4]),
        .O(p_0_in[4]));
  LUT6 #(
    .INIT(64'hF7FF000008000000)) 
    \wcnt[5]_i_1 
       (.I0(wcnt_reg[2]),
        .I1(wcnt_reg[3]),
        .I2(\wcnt[5]_i_2_n_0 ),
        .I3(wcnt_reg[4]),
        .I4(\wcnt[6]_i_4_n_0 ),
        .I5(wcnt_reg[5]),
        .O(p_0_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \wcnt[5]_i_2 
       (.I0(wcnt_reg[0]),
        .I1(wcnt_reg[1]),
        .O(\wcnt[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000F000400000000)) 
    \wcnt[6]_i_1 
       (.I0(\ld_b[2]_i_4_n_0 ),
        .I1(s_axis_tvalid),
        .I2(\ld_b_reg_n_0_[2] ),
        .I3(u_core_n_9),
        .I4(pkt_end_reg_n_0),
        .I5(p_1_in_9),
        .O(wcnt));
  LUT4 #(
    .INIT(16'hB040)) 
    \wcnt[6]_i_2 
       (.I0(\wcnt[6]_i_3_n_0 ),
        .I1(wcnt_reg[5]),
        .I2(\wcnt[6]_i_4_n_0 ),
        .I3(wcnt_reg[6]),
        .O(p_0_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair185" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \wcnt[6]_i_3 
       (.I0(wcnt_reg[2]),
        .I1(wcnt_reg[3]),
        .I2(wcnt_reg[0]),
        .I3(wcnt_reg[1]),
        .I4(wcnt_reg[4]),
        .O(\wcnt[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair198" *) 
  LUT4 #(
    .INIT(16'hFEFF)) 
    \wcnt[6]_i_4 
       (.I0(\ld_b_reg_n_0_[2] ),
        .I1(\ld_b_reg_n_0_[0] ),
        .I2(\ld_b_reg_n_0_[1] ),
        .I3(pkt_end_reg_n_0),
        .O(\wcnt[6]_i_4_n_0 ));
  FDRE \wcnt_reg[0] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[0]),
        .Q(wcnt_reg[0]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[1] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[1]),
        .Q(wcnt_reg[1]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[2] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[2]),
        .Q(wcnt_reg[2]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[3] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[3]),
        .Q(wcnt_reg[3]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[4] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[4]),
        .Q(wcnt_reg[4]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[5] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[5]),
        .Q(wcnt_reg[5]),
        .R(u_core_n_4));
  FDRE \wcnt_reg[6] 
       (.C(aclk),
        .CE(wcnt),
        .D(p_0_in[6]),
        .Q(wcnt_reg[6]),
        .R(u_core_n_4));
endmodule

(* ORIG_REF_NAME = "controller" *) 
module design_1_dw_conv_accelerator_0_0_controller
   (mode_sel,
    aclk_0,
    S,
    DI,
    aclk_1,
    aclk_2,
    mem_reg,
    aclk_3,
    aclk_4,
    aclk_5,
    mem_reg_0,
    aclk_6,
    aclk_7,
    aclk_8,
    aclk_9,
    mem_reg_1,
    aclk_10,
    aclk_11,
    mem_reg_2,
    aclk_12,
    aclk_13,
    aclk_14,
    aclk_15,
    aclk_16,
    mem_reg_3,
    aclk_17,
    aclk_18,
    aclk_19,
    mem_reg_4,
    aclk_20,
    aclk_21,
    aclk_22,
    mem_reg_5,
    mem_reg_6,
    aclk_23,
    aclk_24,
    aclk_25,
    aclk_26,
    aclk_27,
    mem_reg_7,
    aclk_28,
    aclk_29,
    mem_reg_8,
    aclk_30,
    aclk_31,
    aclk_32,
    aclk_33,
    aclk_34,
    \g_mul[8].pr[3]_i_19_0 ,
    \g_mul[8].pr[2]_i_19_0 ,
    ADDRG,
    ADDRA,
    SR,
    \srst_cnt_reg[2] ,
    D,
    sts_done0,
    E,
    \FSM_onehot_state_reg[4] ,
    \ab_reg[1] ,
    o_fin_reg,
    o_fin_reg_0,
    p_17_in,
    idle,
    p_15_in,
    wa0,
    wd0,
    \ph_reg[1]_0 ,
    \ph_reg[0]_rep_0 ,
    p_2_in,
    z2_reg_0,
    sh_en,
    aclk_35,
    aclk_36,
    aclk_37,
    aclk_38,
    \g_mul[4].pr[15]_i_7_0 ,
    \g_mul[7].pr[15]_i_7_0 ,
    \g_mul[5].pr[15]_i_7_0 ,
    \g_mul[0].pr[15]_i_7_0 ,
    \g_mul[6].pr[15]_i_10_0 ,
    \g_mul[3].pr[15]_i_10_0 ,
    \g_mul[2].pr[15]_i_10_0 ,
    \g_mul[1].pr[15]_i_10_0 ,
    ph_sel,
    \ph_reg[0]_rep__0_0 ,
    pix_idx,
    rd0_addr,
    rd1_addr,
    op_valid,
    DOA,
    w_flat0,
    x_flat,
    DOB,
    DOC,
    DOD,
    \g_mul[1].pr_reg[2] ,
    w_flat02_out,
    \g_mul[1].pr[15]_i_32_0 ,
    \g_mul[1].pr[15]_i_31 ,
    \g_mul[1].pr[15]_i_19 ,
    \g_mul[2].pr_reg[2] ,
    w_flat04_out,
    \g_mul[2].pr[3]_i_15 ,
    \g_mul[2].pr[15]_i_33 ,
    \g_mul[2].pr[15]_i_19 ,
    \g_mul[3].pr_reg[2] ,
    w_flat06_out,
    \g_mul[3].pr[15]_i_32_0 ,
    \g_mul[3].pr[15]_i_31 ,
    \g_mul[3].pr[15]_i_19 ,
    \g_mul[4].pr[15]_i_19 ,
    w_flat08_out,
    A,
    \g_mul[5].pr_reg[2] ,
    w_flat010_out,
    \g_mul[5].pr_reg[2]_0 ,
    \g_mul[5].pr_reg[2]_1 ,
    \g_mul[5].pr_reg[2]_2 ,
    \g_mul[5].pr_reg[2]_3 ,
    \g_mul[5].pr_reg[2]_4 ,
    \g_mul[5].pr[3]_i_15 ,
    \g_mul[5].pr[15]_i_31 ,
    \g_mul[5].pr[15]_i_19 ,
    \g_mul[5].pr_reg[2]_5 ,
    \g_mul[5].pr_reg[2]_6 ,
    \g_mul[5].pr_reg[2]_7 ,
    \g_mul[6].pr_reg[2] ,
    w_flat012_out,
    \g_mul[6].pr_reg[2]_0 ,
    \g_mul[6].pr_reg[2]_1 ,
    \g_mul[6].pr_reg[11]_i_18 ,
    \g_mul[6].pr_reg[15]_i_2_0 ,
    \g_mul[6].pr_reg[15]_i_2_1 ,
    \g_mul[6].pr[3]_i_15 ,
    \g_mul[6].pr_reg[15]_i_11 ,
    \g_mul[6].pr[15]_i_33 ,
    \g_mul[6].pr[15]_i_19 ,
    \g_mul[6].pr_reg[15]_i_8 ,
    \g_mul[6].pr_reg[15]_i_8_0 ,
    \g_mul[6].pr_reg[15]_i_8_1 ,
    \g_mul[6].pr_reg[15]_i_8_2 ,
    \g_mul[7].pr_reg[2] ,
    w_flat014_out,
    \g_mul[7].pr_reg[2]_0 ,
    \g_mul[7].pr_reg[2]_1 ,
    \g_mul[7].pr_reg[2]_2 ,
    \g_mul[7].pr_reg[2]_3 ,
    \g_mul[7].pr_reg[2]_4 ,
    \g_mul[7].pr[3]_i_15 ,
    \g_mul[7].pr[15]_i_31 ,
    \g_mul[7].pr[15]_i_19 ,
    \g_mul[7].pr_reg[2]_5 ,
    \g_mul[7].pr_reg[2]_6 ,
    \g_mul[7].pr_reg[2]_7 ,
    O,
    \g_mul[7].pr_reg[15] ,
    \g_mul[5].pr_reg[15] ,
    \g_mul[0].pr_reg[15] ,
    \isr_reg[0] ,
    s_axi_awaddr,
    \isr_reg[0]_0 ,
    s_axi_wdata,
    \state_reg[0] ,
    sts_done_reg,
    sts_done,
    \ph_reg[0]_rep__0_1 ,
    \ph_reg[0]_rep__0_2 ,
    aresetn,
    start_pulse,
    \state_reg[0]_0 ,
    \state_reg[0]_1 ,
    \ab_reg[0] ,
    m_axis_tready,
    \ab_reg[0]_0 ,
    \ab_reg[0]_1 ,
    \rd_idx_reg[0] ,
    \rd_idx_reg[0]_0 ,
    \ab_reg[0]_2 ,
    o_fin,
    o_fin_reg_1,
    pw_w_reg_r8_0_15_0_7,
    \rdata_reg[31] ,
    dw_w_reg_r9_0_63_0_6,
    dw_w_reg_r9_0_63_0_6_0,
    pw_w_reg_r8_0_15_0_7_0,
    \rdata_reg[31]_0 ,
    \rdata_reg[31]_1 ,
    ADDRBWRADDR,
    h_data,
    DINADIN,
    \g_mul[4].pr[11]_i_21 ,
    \g_mul[4].pr[15]_i_31 ,
    w_flat016_out,
    \g_mul[4].pr[3]_i_11_0 ,
    DOUTADOUT,
    \g_mul[4].pr[3]_i_13_0 ,
    \g_mul[4].pr[3]_i_14 ,
    \g_mul[4].pr[3]_i_11_1 ,
    \g_mul[4].pr[3]_i_13_1 ,
    \g_mul[4].pr[3]_i_13_2 ,
    \g_mul[4].pr_reg[2] ,
    \g_mul[4].pr[11]_i_4_0 ,
    \g_mul[4].pr_reg[3] ,
    \g_mul[4].pr[11]_i_10_0 ,
    CO,
    \g_mul[7].pr_reg[2]_8 ,
    \g_mul[7].pr[11]_i_4_0 ,
    \g_mul[7].pr_reg[3] ,
    \g_mul[7].pr[11]_i_10_0 ,
    \g_mul[7].pr_reg[15]_0 ,
    \g_mul[6].pr_reg[15] ,
    \g_mul[5].pr_reg[2]_8 ,
    \g_mul[5].pr[11]_i_4_0 ,
    \g_mul[5].pr_reg[3] ,
    \g_mul[5].pr[11]_i_10_0 ,
    \g_mul[5].pr_reg[15]_0 ,
    \g_mul[0].pr_reg[2] ,
    \g_mul[0].pr[11]_i_4_0 ,
    \g_mul[0].pr_reg[3] ,
    \g_mul[0].pr[11]_i_10_0 ,
    \g_mul[0].pr_reg[15]_0 ,
    \g_mul[3].pr_reg[15] ,
    \g_mul[2].pr_reg[15] ,
    \g_mul[1].pr_reg[15] ,
    \g_mul[0].pr_reg[2]_0 ,
    \g_mul[0].pr_reg[3]_i_2_0 ,
    \g_mul[5].pr_reg[2]_9 ,
    \g_mul[5].pr_reg[3]_i_2_0 ,
    \g_mul[7].pr_reg[2]_9 ,
    \g_mul[7].pr_reg[3]_i_2_0 ,
    aclk,
    \rd0_addr_reg[0]_0 );
  output mode_sel;
  output [65:0]aclk_0;
  output [1:0]S;
  output [4:0]DI;
  output [1:0]aclk_1;
  output [1:0]aclk_2;
  output [0:0]mem_reg;
  output [0:0]aclk_3;
  output [1:0]aclk_4;
  output [1:0]aclk_5;
  output [0:0]mem_reg_0;
  output [0:0]aclk_6;
  output [0:0]aclk_7;
  output [3:0]aclk_8;
  output [0:0]aclk_9;
  output [0:0]mem_reg_1;
  output [0:0]aclk_10;
  output [0:0]aclk_11;
  output [0:0]mem_reg_2;
  output [0:0]aclk_12;
  output [0:0]aclk_13;
  output [3:0]aclk_14;
  output [1:0]aclk_15;
  output [1:0]aclk_16;
  output [0:0]mem_reg_3;
  output [0:0]aclk_17;
  output [1:0]aclk_18;
  output [1:0]aclk_19;
  output [0:0]mem_reg_4;
  output [0:0]aclk_20;
  output [0:0]aclk_21;
  output [3:0]aclk_22;
  output mem_reg_5;
  output mem_reg_6;
  output [1:0]aclk_23;
  output [4:0]aclk_24;
  output [1:0]aclk_25;
  output [4:0]aclk_26;
  output [0:0]aclk_27;
  output [0:0]mem_reg_7;
  output [0:0]aclk_28;
  output [0:0]aclk_29;
  output [0:0]mem_reg_8;
  output [0:0]aclk_30;
  output [0:0]aclk_31;
  output [3:0]aclk_32;
  output [1:0]aclk_33;
  output [4:0]aclk_34;
  output [0:0]\g_mul[8].pr[3]_i_19_0 ;
  output [0:0]\g_mul[8].pr[2]_i_19_0 ;
  output [4:0]ADDRG;
  output [2:0]ADDRA;
  output [0:0]SR;
  output [0:0]\srst_cnt_reg[2] ;
  output [0:0]D;
  output sts_done0;
  output [0:0]E;
  output [0:0]\FSM_onehot_state_reg[4] ;
  output [0:0]\ab_reg[1] ;
  output [0:0]o_fin_reg;
  output o_fin_reg_0;
  output p_17_in;
  output idle;
  output p_15_in;
  output [5:0]wa0;
  output [7:0]wd0;
  output [0:0]\ph_reg[1]_0 ;
  output [2:0]\ph_reg[0]_rep_0 ;
  output [1:0]p_2_in;
  output z2_reg_0;
  output sh_en;
  output [1:0]aclk_35;
  output [1:0]aclk_36;
  output [1:0]aclk_37;
  output [1:0]aclk_38;
  output [15:0]\g_mul[4].pr[15]_i_7_0 ;
  output [15:0]\g_mul[7].pr[15]_i_7_0 ;
  output [15:0]\g_mul[5].pr[15]_i_7_0 ;
  output [15:0]\g_mul[0].pr[15]_i_7_0 ;
  output [1:0]\g_mul[6].pr[15]_i_10_0 ;
  output [1:0]\g_mul[3].pr[15]_i_10_0 ;
  output [1:0]\g_mul[2].pr[15]_i_10_0 ;
  output [1:0]\g_mul[1].pr[15]_i_10_0 ;
  output [0:0]ph_sel;
  output [0:0]\ph_reg[0]_rep__0_0 ;
  output [5:0]pix_idx;
  output [5:0]rd0_addr;
  output [5:0]rd1_addr;
  output op_valid;
  input [1:0]DOA;
  input [7:0]w_flat0;
  input [34:0]x_flat;
  input [1:0]DOB;
  input [1:0]DOC;
  input [1:0]DOD;
  input [1:0]\g_mul[1].pr_reg[2] ;
  input [7:0]w_flat02_out;
  input [1:0]\g_mul[1].pr[15]_i_32_0 ;
  input [1:0]\g_mul[1].pr[15]_i_31 ;
  input [1:0]\g_mul[1].pr[15]_i_19 ;
  input [1:0]\g_mul[2].pr_reg[2] ;
  input [7:0]w_flat04_out;
  input [1:0]\g_mul[2].pr[3]_i_15 ;
  input [1:0]\g_mul[2].pr[15]_i_33 ;
  input [1:0]\g_mul[2].pr[15]_i_19 ;
  input [1:0]\g_mul[3].pr_reg[2] ;
  input [7:0]w_flat06_out;
  input [1:0]\g_mul[3].pr[15]_i_32_0 ;
  input [1:0]\g_mul[3].pr[15]_i_31 ;
  input [1:0]\g_mul[3].pr[15]_i_19 ;
  input [5:0]\g_mul[4].pr[15]_i_19 ;
  input [7:0]w_flat08_out;
  input [7:0]A;
  input [1:0]\g_mul[5].pr_reg[2] ;
  input [7:0]w_flat010_out;
  input \g_mul[5].pr_reg[2]_0 ;
  input \g_mul[5].pr_reg[2]_1 ;
  input \g_mul[5].pr_reg[2]_2 ;
  input \g_mul[5].pr_reg[2]_3 ;
  input \g_mul[5].pr_reg[2]_4 ;
  input [1:0]\g_mul[5].pr[3]_i_15 ;
  input [1:0]\g_mul[5].pr[15]_i_31 ;
  input [1:0]\g_mul[5].pr[15]_i_19 ;
  input \g_mul[5].pr_reg[2]_5 ;
  input \g_mul[5].pr_reg[2]_6 ;
  input \g_mul[5].pr_reg[2]_7 ;
  input [1:0]\g_mul[6].pr_reg[2] ;
  input [7:0]w_flat012_out;
  input \g_mul[6].pr_reg[2]_0 ;
  input \g_mul[6].pr_reg[2]_1 ;
  input \g_mul[6].pr_reg[11]_i_18 ;
  input \g_mul[6].pr_reg[15]_i_2_0 ;
  input \g_mul[6].pr_reg[15]_i_2_1 ;
  input [1:0]\g_mul[6].pr[3]_i_15 ;
  input \g_mul[6].pr_reg[15]_i_11 ;
  input [1:0]\g_mul[6].pr[15]_i_33 ;
  input [1:0]\g_mul[6].pr[15]_i_19 ;
  input \g_mul[6].pr_reg[15]_i_8 ;
  input \g_mul[6].pr_reg[15]_i_8_0 ;
  input \g_mul[6].pr_reg[15]_i_8_1 ;
  input \g_mul[6].pr_reg[15]_i_8_2 ;
  input [1:0]\g_mul[7].pr_reg[2] ;
  input [7:0]w_flat014_out;
  input \g_mul[7].pr_reg[2]_0 ;
  input \g_mul[7].pr_reg[2]_1 ;
  input \g_mul[7].pr_reg[2]_2 ;
  input \g_mul[7].pr_reg[2]_3 ;
  input \g_mul[7].pr_reg[2]_4 ;
  input [1:0]\g_mul[7].pr[3]_i_15 ;
  input [1:0]\g_mul[7].pr[15]_i_31 ;
  input [1:0]\g_mul[7].pr[15]_i_19 ;
  input \g_mul[7].pr_reg[2]_5 ;
  input \g_mul[7].pr_reg[2]_6 ;
  input \g_mul[7].pr_reg[2]_7 ;
  input [7:0]O;
  input [7:0]\g_mul[7].pr_reg[15] ;
  input [7:0]\g_mul[5].pr_reg[15] ;
  input [7:0]\g_mul[0].pr_reg[15] ;
  input \isr_reg[0] ;
  input [0:0]s_axi_awaddr;
  input [0:0]\isr_reg[0]_0 ;
  input [1:0]s_axi_wdata;
  input [3:0]\state_reg[0] ;
  input sts_done_reg;
  input sts_done;
  input \ph_reg[0]_rep__0_1 ;
  input [1:0]\ph_reg[0]_rep__0_2 ;
  input aresetn;
  input start_pulse;
  input \state_reg[0]_0 ;
  input \state_reg[0]_1 ;
  input [1:0]\ab_reg[0] ;
  input m_axis_tready;
  input \ab_reg[0]_0 ;
  input \ab_reg[0]_1 ;
  input \rd_idx_reg[0] ;
  input \rd_idx_reg[0]_0 ;
  input \ab_reg[0]_2 ;
  input o_fin;
  input [0:0]o_fin_reg_1;
  input pw_w_reg_r8_0_15_0_7;
  input [4:0]\rdata_reg[31] ;
  input dw_w_reg_r9_0_63_0_6;
  input dw_w_reg_r9_0_63_0_6_0;
  input pw_w_reg_r8_0_15_0_7_0;
  input \rdata_reg[31]_0 ;
  input [1:0]\rdata_reg[31]_1 ;
  input [5:0]ADDRBWRADDR;
  input [7:0]h_data;
  input [7:0]DINADIN;
  input [0:0]\g_mul[4].pr[11]_i_21 ;
  input [0:0]\g_mul[4].pr[15]_i_31 ;
  input [5:0]w_flat016_out;
  input \g_mul[4].pr[3]_i_11_0 ;
  input [5:0]DOUTADOUT;
  input \g_mul[4].pr[3]_i_13_0 ;
  input \g_mul[4].pr[3]_i_14 ;
  input \g_mul[4].pr[3]_i_11_1 ;
  input \g_mul[4].pr[3]_i_13_1 ;
  input \g_mul[4].pr[3]_i_13_2 ;
  input [2:0]\g_mul[4].pr_reg[2] ;
  input [0:0]\g_mul[4].pr[11]_i_4_0 ;
  input [2:0]\g_mul[4].pr_reg[3] ;
  input [0:0]\g_mul[4].pr[11]_i_10_0 ;
  input [0:0]CO;
  input [5:0]\g_mul[7].pr_reg[2]_8 ;
  input [0:0]\g_mul[7].pr[11]_i_4_0 ;
  input [5:0]\g_mul[7].pr_reg[3] ;
  input [0:0]\g_mul[7].pr[11]_i_10_0 ;
  input [0:0]\g_mul[7].pr_reg[15]_0 ;
  input [0:0]\g_mul[6].pr_reg[15] ;
  input [5:0]\g_mul[5].pr_reg[2]_8 ;
  input [0:0]\g_mul[5].pr[11]_i_4_0 ;
  input [5:0]\g_mul[5].pr_reg[3] ;
  input [0:0]\g_mul[5].pr[11]_i_10_0 ;
  input [0:0]\g_mul[5].pr_reg[15]_0 ;
  input [5:0]\g_mul[0].pr_reg[2] ;
  input [0:0]\g_mul[0].pr[11]_i_4_0 ;
  input [5:0]\g_mul[0].pr_reg[3] ;
  input [0:0]\g_mul[0].pr[11]_i_10_0 ;
  input [0:0]\g_mul[0].pr_reg[15]_0 ;
  input [0:0]\g_mul[3].pr_reg[15] ;
  input [0:0]\g_mul[2].pr_reg[15] ;
  input [0:0]\g_mul[1].pr_reg[15] ;
  input \g_mul[0].pr_reg[2]_0 ;
  input \g_mul[0].pr_reg[3]_i_2_0 ;
  input \g_mul[5].pr_reg[2]_9 ;
  input \g_mul[5].pr_reg[3]_i_2_0 ;
  input \g_mul[7].pr_reg[2]_9 ;
  input \g_mul[7].pr_reg[3]_i_2_0 ;
  input aclk;
  input \rd0_addr_reg[0]_0 ;

  wire [7:0]A;
  wire [2:0]ADDRA;
  wire [5:0]ADDRBWRADDR;
  wire [4:0]ADDRG;
  wire [0:0]CO;
  wire [0:0]D;
  wire [4:0]DI;
  wire [7:0]DINADIN;
  wire [1:0]DOA;
  wire [1:0]DOB;
  wire [1:0]DOC;
  wire [1:0]DOD;
  wire [5:0]DOUTADOUT;
  wire [0:0]E;
  wire \FSM_onehot_state[4]_i_3_n_0 ;
  wire [0:0]\FSM_onehot_state_reg[4] ;
  wire \FSM_sequential_state[2]_i_1_n_0 ;
  wire \FSM_sequential_state[2]_i_2_n_0 ;
  wire \FSM_sequential_state[2]_i_3_n_0 ;
  wire \FSM_sequential_state[2]_i_4_n_0 ;
  wire \FSM_sequential_state[2]_i_5_n_0 ;
  wire \FSM_sequential_state[2]_i_6_n_0 ;
  wire \FSM_sequential_state[2]_i_7_n_0 ;
  wire [7:0]O;
  wire [1:0]S;
  wire [0:0]SR;
  wire [1:0]\ab_reg[0] ;
  wire \ab_reg[0]_0 ;
  wire \ab_reg[0]_1 ;
  wire \ab_reg[0]_2 ;
  wire [0:0]\ab_reg[1] ;
  wire aclk;
  wire [65:0]aclk_0;
  wire [1:0]aclk_1;
  wire [0:0]aclk_10;
  wire [0:0]aclk_11;
  wire [0:0]aclk_12;
  wire [0:0]aclk_13;
  wire [3:0]aclk_14;
  wire [1:0]aclk_15;
  wire [1:0]aclk_16;
  wire [0:0]aclk_17;
  wire [1:0]aclk_18;
  wire [1:0]aclk_19;
  wire [1:0]aclk_2;
  wire [0:0]aclk_20;
  wire [0:0]aclk_21;
  wire [3:0]aclk_22;
  wire [1:0]aclk_23;
  wire [4:0]aclk_24;
  wire [1:0]aclk_25;
  wire [4:0]aclk_26;
  wire [0:0]aclk_27;
  wire [0:0]aclk_28;
  wire [0:0]aclk_29;
  wire [0:0]aclk_3;
  wire [0:0]aclk_30;
  wire [0:0]aclk_31;
  wire [3:0]aclk_32;
  wire [1:0]aclk_33;
  wire [4:0]aclk_34;
  wire [1:0]aclk_35;
  wire [1:0]aclk_36;
  wire [1:0]aclk_37;
  wire [1:0]aclk_38;
  wire [1:0]aclk_4;
  wire [1:0]aclk_5;
  wire [0:0]aclk_6;
  wire [0:0]aclk_7;
  wire [3:0]aclk_8;
  wire [0:0]aclk_9;
  wire aresetn;
  wire c_done;
  wire done_i_1_n_0;
  wire dw_w_reg_r9_0_63_0_6;
  wire dw_w_reg_r9_0_63_0_6_0;
  wire [0:0]\g_mul[0].pr[11]_i_10_0 ;
  wire \g_mul[0].pr[11]_i_10_n_0 ;
  wire \g_mul[0].pr[11]_i_11_n_0 ;
  wire \g_mul[0].pr[11]_i_12_n_0 ;
  wire \g_mul[0].pr[11]_i_13_n_0 ;
  wire \g_mul[0].pr[11]_i_14_n_0 ;
  wire \g_mul[0].pr[11]_i_15_n_0 ;
  wire \g_mul[0].pr[11]_i_16_n_0 ;
  wire \g_mul[0].pr[11]_i_17_n_0 ;
  wire \g_mul[0].pr[11]_i_19_n_0 ;
  wire \g_mul[0].pr[11]_i_20_n_0 ;
  wire \g_mul[0].pr[11]_i_22_n_0 ;
  wire \g_mul[0].pr[11]_i_2_n_0 ;
  wire \g_mul[0].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[0].pr[11]_i_4_0 ;
  wire \g_mul[0].pr[11]_i_4_n_0 ;
  wire \g_mul[0].pr[11]_i_5_n_0 ;
  wire \g_mul[0].pr[11]_i_6_n_0 ;
  wire \g_mul[0].pr[11]_i_7_n_0 ;
  wire \g_mul[0].pr[11]_i_8_n_0 ;
  wire \g_mul[0].pr[11]_i_9_n_0 ;
  wire \g_mul[0].pr[15]_i_10_n_0 ;
  wire \g_mul[0].pr[15]_i_29_n_0 ;
  wire \g_mul[0].pr[15]_i_30_n_0 ;
  wire \g_mul[0].pr[15]_i_32_n_0 ;
  wire \g_mul[0].pr[15]_i_3_n_0 ;
  wire \g_mul[0].pr[15]_i_4_n_0 ;
  wire \g_mul[0].pr[15]_i_5_n_0 ;
  wire \g_mul[0].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[0].pr[15]_i_7_0 ;
  wire \g_mul[0].pr[15]_i_7_n_0 ;
  wire \g_mul[0].pr[15]_i_9_n_0 ;
  wire \g_mul[0].pr[2]_i_15_n_0 ;
  wire \g_mul[0].pr[2]_i_2_n_0 ;
  wire \g_mul[0].pr[2]_i_3_n_0 ;
  wire \g_mul[0].pr[2]_i_4_n_0 ;
  wire \g_mul[0].pr[2]_i_5_n_0 ;
  wire \g_mul[0].pr[2]_i_6_n_0 ;
  wire \g_mul[0].pr[2]_i_7_n_0 ;
  wire \g_mul[0].pr[2]_i_8_n_0 ;
  wire \g_mul[0].pr[2]_i_9_n_0 ;
  wire \g_mul[0].pr[3]_i_10_n_0 ;
  wire \g_mul[0].pr[3]_i_16_n_0 ;
  wire \g_mul[0].pr[3]_i_3_n_0 ;
  wire \g_mul[0].pr[3]_i_4_n_0 ;
  wire \g_mul[0].pr[3]_i_5_n_0 ;
  wire \g_mul[0].pr[3]_i_6_n_0 ;
  wire \g_mul[0].pr[3]_i_7_n_0 ;
  wire \g_mul[0].pr[3]_i_8_n_0 ;
  wire \g_mul[0].pr[3]_i_9_n_0 ;
  wire \g_mul[0].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[0].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[0].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[0].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[0].pr_reg[11]_i_1_n_7 ;
  wire [7:0]\g_mul[0].pr_reg[15] ;
  wire [0:0]\g_mul[0].pr_reg[15]_0 ;
  wire \g_mul[0].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[0].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[0].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[0].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[0].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[0].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[0].pr_reg[15]_i_1_n_7 ;
  wire \g_mul[0].pr_reg[15]_i_2_n_14 ;
  wire \g_mul[0].pr_reg[15]_i_2_n_15 ;
  wire \g_mul[0].pr_reg[15]_i_2_n_7 ;
  wire [5:0]\g_mul[0].pr_reg[2] ;
  wire \g_mul[0].pr_reg[2]_0 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[0].pr_reg[2]_i_1_n_9 ;
  wire [5:0]\g_mul[0].pr_reg[3] ;
  wire \g_mul[0].pr_reg[3]_i_2_0 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[0].pr_reg[3]_i_2_n_9 ;
  wire [1:0]\g_mul[1].pr[15]_i_10_0 ;
  wire \g_mul[1].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[1].pr[15]_i_19 ;
  wire [1:0]\g_mul[1].pr[15]_i_31 ;
  wire [1:0]\g_mul[1].pr[15]_i_32_0 ;
  wire \g_mul[1].pr[15]_i_9_n_0 ;
  wire [0:0]\g_mul[1].pr_reg[15] ;
  wire \g_mul[1].pr_reg[15]_i_2_n_7 ;
  wire [1:0]\g_mul[1].pr_reg[2] ;
  wire [1:0]\g_mul[2].pr[15]_i_10_0 ;
  wire \g_mul[2].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[2].pr[15]_i_19 ;
  wire [1:0]\g_mul[2].pr[15]_i_33 ;
  wire \g_mul[2].pr[15]_i_9_n_0 ;
  wire [1:0]\g_mul[2].pr[3]_i_15 ;
  wire [0:0]\g_mul[2].pr_reg[15] ;
  wire \g_mul[2].pr_reg[15]_i_2_n_7 ;
  wire [1:0]\g_mul[2].pr_reg[2] ;
  wire [1:0]\g_mul[3].pr[15]_i_10_0 ;
  wire \g_mul[3].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[3].pr[15]_i_19 ;
  wire [1:0]\g_mul[3].pr[15]_i_31 ;
  wire [1:0]\g_mul[3].pr[15]_i_32_0 ;
  wire \g_mul[3].pr[15]_i_9_n_0 ;
  wire [0:0]\g_mul[3].pr_reg[15] ;
  wire \g_mul[3].pr_reg[15]_i_2_n_7 ;
  wire [1:0]\g_mul[3].pr_reg[2] ;
  wire [0:0]\g_mul[4].pr[11]_i_10_0 ;
  wire \g_mul[4].pr[11]_i_10_n_0 ;
  wire \g_mul[4].pr[11]_i_11_n_0 ;
  wire \g_mul[4].pr[11]_i_12_n_0 ;
  wire \g_mul[4].pr[11]_i_13_n_0 ;
  wire \g_mul[4].pr[11]_i_14_n_0 ;
  wire \g_mul[4].pr[11]_i_15_n_0 ;
  wire \g_mul[4].pr[11]_i_16_n_0 ;
  wire \g_mul[4].pr[11]_i_17_n_0 ;
  wire \g_mul[4].pr[11]_i_19_n_0 ;
  wire \g_mul[4].pr[11]_i_20_n_0 ;
  wire [0:0]\g_mul[4].pr[11]_i_21 ;
  wire \g_mul[4].pr[11]_i_22_n_0 ;
  wire \g_mul[4].pr[11]_i_2_n_0 ;
  wire \g_mul[4].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[4].pr[11]_i_4_0 ;
  wire \g_mul[4].pr[11]_i_4_n_0 ;
  wire \g_mul[4].pr[11]_i_5_n_0 ;
  wire \g_mul[4].pr[11]_i_6_n_0 ;
  wire \g_mul[4].pr[11]_i_7_n_0 ;
  wire \g_mul[4].pr[11]_i_8_n_0 ;
  wire \g_mul[4].pr[11]_i_9_n_0 ;
  wire \g_mul[4].pr[15]_i_10_n_0 ;
  wire [5:0]\g_mul[4].pr[15]_i_19 ;
  wire \g_mul[4].pr[15]_i_29_n_0 ;
  wire \g_mul[4].pr[15]_i_30_n_0 ;
  wire [0:0]\g_mul[4].pr[15]_i_31 ;
  wire \g_mul[4].pr[15]_i_32_n_0 ;
  wire \g_mul[4].pr[15]_i_3_n_0 ;
  wire \g_mul[4].pr[15]_i_4_n_0 ;
  wire \g_mul[4].pr[15]_i_5_n_0 ;
  wire \g_mul[4].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[4].pr[15]_i_7_0 ;
  wire \g_mul[4].pr[15]_i_7_n_0 ;
  wire \g_mul[4].pr[15]_i_9_n_0 ;
  wire \g_mul[4].pr[2]_i_10_n_0 ;
  wire \g_mul[4].pr[2]_i_11_n_0 ;
  wire \g_mul[4].pr[2]_i_12_n_0 ;
  wire \g_mul[4].pr[2]_i_15_n_0 ;
  wire \g_mul[4].pr[2]_i_27_n_0 ;
  wire \g_mul[4].pr[2]_i_29_n_0 ;
  wire \g_mul[4].pr[2]_i_2_n_0 ;
  wire \g_mul[4].pr[2]_i_30_n_0 ;
  wire \g_mul[4].pr[2]_i_31_n_0 ;
  wire \g_mul[4].pr[2]_i_32_n_0 ;
  wire \g_mul[4].pr[2]_i_33_n_0 ;
  wire \g_mul[4].pr[2]_i_34_n_0 ;
  wire \g_mul[4].pr[2]_i_35_n_0 ;
  wire \g_mul[4].pr[2]_i_36_n_0 ;
  wire \g_mul[4].pr[2]_i_37_n_0 ;
  wire \g_mul[4].pr[2]_i_39_n_0 ;
  wire \g_mul[4].pr[2]_i_3_n_0 ;
  wire \g_mul[4].pr[2]_i_40_n_0 ;
  wire \g_mul[4].pr[2]_i_4_n_0 ;
  wire \g_mul[4].pr[2]_i_5_n_0 ;
  wire \g_mul[4].pr[2]_i_6_n_0 ;
  wire \g_mul[4].pr[2]_i_7_n_0 ;
  wire \g_mul[4].pr[2]_i_8_n_0 ;
  wire \g_mul[4].pr[2]_i_9_n_0 ;
  wire \g_mul[4].pr[3]_i_10_n_0 ;
  wire \g_mul[4].pr[3]_i_11_0 ;
  wire \g_mul[4].pr[3]_i_11_1 ;
  wire \g_mul[4].pr[3]_i_11_n_0 ;
  wire \g_mul[4].pr[3]_i_12_n_0 ;
  wire \g_mul[4].pr[3]_i_13_0 ;
  wire \g_mul[4].pr[3]_i_13_1 ;
  wire \g_mul[4].pr[3]_i_13_2 ;
  wire \g_mul[4].pr[3]_i_13_n_0 ;
  wire \g_mul[4].pr[3]_i_14 ;
  wire \g_mul[4].pr[3]_i_16_n_0 ;
  wire \g_mul[4].pr[3]_i_21_n_0 ;
  wire \g_mul[4].pr[3]_i_22_n_0 ;
  wire \g_mul[4].pr[3]_i_23_n_0 ;
  wire \g_mul[4].pr[3]_i_24_n_0 ;
  wire \g_mul[4].pr[3]_i_25_n_0 ;
  wire \g_mul[4].pr[3]_i_26_n_0 ;
  wire \g_mul[4].pr[3]_i_27_n_0 ;
  wire \g_mul[4].pr[3]_i_28_n_0 ;
  wire \g_mul[4].pr[3]_i_29_n_0 ;
  wire \g_mul[4].pr[3]_i_30_n_0 ;
  wire \g_mul[4].pr[3]_i_32_n_0 ;
  wire \g_mul[4].pr[3]_i_33_n_0 ;
  wire \g_mul[4].pr[3]_i_3_n_0 ;
  wire \g_mul[4].pr[3]_i_4_n_0 ;
  wire \g_mul[4].pr[3]_i_5_n_0 ;
  wire \g_mul[4].pr[3]_i_6_n_0 ;
  wire \g_mul[4].pr[3]_i_7_n_0 ;
  wire \g_mul[4].pr[3]_i_8_n_0 ;
  wire \g_mul[4].pr[3]_i_9_n_0 ;
  wire \g_mul[4].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[4].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[4].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[4].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[4].pr_reg[11]_i_1_n_7 ;
  wire \g_mul[4].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[4].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[4].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[4].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[4].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[4].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[4].pr_reg[15]_i_1_n_7 ;
  wire \g_mul[4].pr_reg[15]_i_2_n_14 ;
  wire \g_mul[4].pr_reg[15]_i_2_n_15 ;
  wire \g_mul[4].pr_reg[15]_i_2_n_7 ;
  wire [2:0]\g_mul[4].pr_reg[2] ;
  wire \g_mul[4].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[4].pr_reg[2]_i_1_n_9 ;
  wire [2:0]\g_mul[4].pr_reg[3] ;
  wire \g_mul[4].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[4].pr_reg[3]_i_2_n_9 ;
  wire [0:0]\g_mul[5].pr[11]_i_10_0 ;
  wire \g_mul[5].pr[11]_i_10_n_0 ;
  wire \g_mul[5].pr[11]_i_11_n_0 ;
  wire \g_mul[5].pr[11]_i_12_n_0 ;
  wire \g_mul[5].pr[11]_i_13_n_0 ;
  wire \g_mul[5].pr[11]_i_14_n_0 ;
  wire \g_mul[5].pr[11]_i_15_n_0 ;
  wire \g_mul[5].pr[11]_i_16_n_0 ;
  wire \g_mul[5].pr[11]_i_17_n_0 ;
  wire \g_mul[5].pr[11]_i_19_n_0 ;
  wire \g_mul[5].pr[11]_i_20_n_0 ;
  wire \g_mul[5].pr[11]_i_22_n_0 ;
  wire \g_mul[5].pr[11]_i_2_n_0 ;
  wire \g_mul[5].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[5].pr[11]_i_4_0 ;
  wire \g_mul[5].pr[11]_i_4_n_0 ;
  wire \g_mul[5].pr[11]_i_5_n_0 ;
  wire \g_mul[5].pr[11]_i_6_n_0 ;
  wire \g_mul[5].pr[11]_i_7_n_0 ;
  wire \g_mul[5].pr[11]_i_8_n_0 ;
  wire \g_mul[5].pr[11]_i_9_n_0 ;
  wire \g_mul[5].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[5].pr[15]_i_19 ;
  wire \g_mul[5].pr[15]_i_29_n_0 ;
  wire \g_mul[5].pr[15]_i_30_n_0 ;
  wire [1:0]\g_mul[5].pr[15]_i_31 ;
  wire \g_mul[5].pr[15]_i_32_n_0 ;
  wire \g_mul[5].pr[15]_i_3_n_0 ;
  wire \g_mul[5].pr[15]_i_4_n_0 ;
  wire \g_mul[5].pr[15]_i_5_n_0 ;
  wire \g_mul[5].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[5].pr[15]_i_7_0 ;
  wire \g_mul[5].pr[15]_i_7_n_0 ;
  wire \g_mul[5].pr[15]_i_9_n_0 ;
  wire \g_mul[5].pr[2]_i_15_n_0 ;
  wire \g_mul[5].pr[2]_i_2_n_0 ;
  wire \g_mul[5].pr[2]_i_3_n_0 ;
  wire \g_mul[5].pr[2]_i_4_n_0 ;
  wire \g_mul[5].pr[2]_i_5_n_0 ;
  wire \g_mul[5].pr[2]_i_6_n_0 ;
  wire \g_mul[5].pr[2]_i_7_n_0 ;
  wire \g_mul[5].pr[2]_i_8_n_0 ;
  wire \g_mul[5].pr[2]_i_9_n_0 ;
  wire \g_mul[5].pr[3]_i_10_n_0 ;
  wire [1:0]\g_mul[5].pr[3]_i_15 ;
  wire \g_mul[5].pr[3]_i_16_n_0 ;
  wire \g_mul[5].pr[3]_i_3_n_0 ;
  wire \g_mul[5].pr[3]_i_4_n_0 ;
  wire \g_mul[5].pr[3]_i_5_n_0 ;
  wire \g_mul[5].pr[3]_i_6_n_0 ;
  wire \g_mul[5].pr[3]_i_7_n_0 ;
  wire \g_mul[5].pr[3]_i_8_n_0 ;
  wire \g_mul[5].pr[3]_i_9_n_0 ;
  wire \g_mul[5].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[5].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[5].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[5].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[5].pr_reg[11]_i_1_n_7 ;
  wire [7:0]\g_mul[5].pr_reg[15] ;
  wire [0:0]\g_mul[5].pr_reg[15]_0 ;
  wire \g_mul[5].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[5].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[5].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[5].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[5].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[5].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[5].pr_reg[15]_i_1_n_7 ;
  wire \g_mul[5].pr_reg[15]_i_2_n_14 ;
  wire \g_mul[5].pr_reg[15]_i_2_n_15 ;
  wire \g_mul[5].pr_reg[15]_i_2_n_7 ;
  wire [1:0]\g_mul[5].pr_reg[2] ;
  wire \g_mul[5].pr_reg[2]_0 ;
  wire \g_mul[5].pr_reg[2]_1 ;
  wire \g_mul[5].pr_reg[2]_2 ;
  wire \g_mul[5].pr_reg[2]_3 ;
  wire \g_mul[5].pr_reg[2]_4 ;
  wire \g_mul[5].pr_reg[2]_5 ;
  wire \g_mul[5].pr_reg[2]_6 ;
  wire \g_mul[5].pr_reg[2]_7 ;
  wire [5:0]\g_mul[5].pr_reg[2]_8 ;
  wire \g_mul[5].pr_reg[2]_9 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[5].pr_reg[2]_i_1_n_9 ;
  wire [5:0]\g_mul[5].pr_reg[3] ;
  wire \g_mul[5].pr_reg[3]_i_2_0 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[5].pr_reg[3]_i_2_n_9 ;
  wire [1:0]\g_mul[6].pr[15]_i_10_0 ;
  wire \g_mul[6].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[6].pr[15]_i_19 ;
  wire [1:0]\g_mul[6].pr[15]_i_33 ;
  wire \g_mul[6].pr[15]_i_9_n_0 ;
  wire [1:0]\g_mul[6].pr[3]_i_15 ;
  wire \g_mul[6].pr_reg[11]_i_18 ;
  wire [0:0]\g_mul[6].pr_reg[15] ;
  wire \g_mul[6].pr_reg[15]_i_11 ;
  wire \g_mul[6].pr_reg[15]_i_2_0 ;
  wire \g_mul[6].pr_reg[15]_i_2_1 ;
  wire \g_mul[6].pr_reg[15]_i_2_n_7 ;
  wire \g_mul[6].pr_reg[15]_i_8 ;
  wire \g_mul[6].pr_reg[15]_i_8_0 ;
  wire \g_mul[6].pr_reg[15]_i_8_1 ;
  wire \g_mul[6].pr_reg[15]_i_8_2 ;
  wire [1:0]\g_mul[6].pr_reg[2] ;
  wire \g_mul[6].pr_reg[2]_0 ;
  wire \g_mul[6].pr_reg[2]_1 ;
  wire [0:0]\g_mul[7].pr[11]_i_10_0 ;
  wire \g_mul[7].pr[11]_i_10_n_0 ;
  wire \g_mul[7].pr[11]_i_11_n_0 ;
  wire \g_mul[7].pr[11]_i_12_n_0 ;
  wire \g_mul[7].pr[11]_i_13_n_0 ;
  wire \g_mul[7].pr[11]_i_14_n_0 ;
  wire \g_mul[7].pr[11]_i_15_n_0 ;
  wire \g_mul[7].pr[11]_i_16_n_0 ;
  wire \g_mul[7].pr[11]_i_17_n_0 ;
  wire \g_mul[7].pr[11]_i_19_n_0 ;
  wire \g_mul[7].pr[11]_i_20_n_0 ;
  wire \g_mul[7].pr[11]_i_22_n_0 ;
  wire \g_mul[7].pr[11]_i_2_n_0 ;
  wire \g_mul[7].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[7].pr[11]_i_4_0 ;
  wire \g_mul[7].pr[11]_i_4_n_0 ;
  wire \g_mul[7].pr[11]_i_5_n_0 ;
  wire \g_mul[7].pr[11]_i_6_n_0 ;
  wire \g_mul[7].pr[11]_i_7_n_0 ;
  wire \g_mul[7].pr[11]_i_8_n_0 ;
  wire \g_mul[7].pr[11]_i_9_n_0 ;
  wire \g_mul[7].pr[15]_i_10_n_0 ;
  wire [1:0]\g_mul[7].pr[15]_i_19 ;
  wire \g_mul[7].pr[15]_i_29_n_0 ;
  wire \g_mul[7].pr[15]_i_30_n_0 ;
  wire [1:0]\g_mul[7].pr[15]_i_31 ;
  wire \g_mul[7].pr[15]_i_32_n_0 ;
  wire \g_mul[7].pr[15]_i_3_n_0 ;
  wire \g_mul[7].pr[15]_i_4_n_0 ;
  wire \g_mul[7].pr[15]_i_5_n_0 ;
  wire \g_mul[7].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[7].pr[15]_i_7_0 ;
  wire \g_mul[7].pr[15]_i_7_n_0 ;
  wire \g_mul[7].pr[15]_i_9_n_0 ;
  wire \g_mul[7].pr[2]_i_15_n_0 ;
  wire \g_mul[7].pr[2]_i_2_n_0 ;
  wire \g_mul[7].pr[2]_i_3_n_0 ;
  wire \g_mul[7].pr[2]_i_4_n_0 ;
  wire \g_mul[7].pr[2]_i_5_n_0 ;
  wire \g_mul[7].pr[2]_i_6_n_0 ;
  wire \g_mul[7].pr[2]_i_7_n_0 ;
  wire \g_mul[7].pr[2]_i_8_n_0 ;
  wire \g_mul[7].pr[2]_i_9_n_0 ;
  wire \g_mul[7].pr[3]_i_10_n_0 ;
  wire [1:0]\g_mul[7].pr[3]_i_15 ;
  wire \g_mul[7].pr[3]_i_16_n_0 ;
  wire \g_mul[7].pr[3]_i_3_n_0 ;
  wire \g_mul[7].pr[3]_i_4_n_0 ;
  wire \g_mul[7].pr[3]_i_5_n_0 ;
  wire \g_mul[7].pr[3]_i_6_n_0 ;
  wire \g_mul[7].pr[3]_i_7_n_0 ;
  wire \g_mul[7].pr[3]_i_8_n_0 ;
  wire \g_mul[7].pr[3]_i_9_n_0 ;
  wire \g_mul[7].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[7].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[7].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[7].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[7].pr_reg[11]_i_1_n_7 ;
  wire [7:0]\g_mul[7].pr_reg[15] ;
  wire [0:0]\g_mul[7].pr_reg[15]_0 ;
  wire \g_mul[7].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[7].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[7].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[7].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[7].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[7].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[7].pr_reg[15]_i_1_n_7 ;
  wire \g_mul[7].pr_reg[15]_i_2_n_14 ;
  wire \g_mul[7].pr_reg[15]_i_2_n_15 ;
  wire \g_mul[7].pr_reg[15]_i_2_n_7 ;
  wire [1:0]\g_mul[7].pr_reg[2] ;
  wire \g_mul[7].pr_reg[2]_0 ;
  wire \g_mul[7].pr_reg[2]_1 ;
  wire \g_mul[7].pr_reg[2]_2 ;
  wire \g_mul[7].pr_reg[2]_3 ;
  wire \g_mul[7].pr_reg[2]_4 ;
  wire \g_mul[7].pr_reg[2]_5 ;
  wire \g_mul[7].pr_reg[2]_6 ;
  wire \g_mul[7].pr_reg[2]_7 ;
  wire [5:0]\g_mul[7].pr_reg[2]_8 ;
  wire \g_mul[7].pr_reg[2]_9 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[7].pr_reg[2]_i_1_n_9 ;
  wire [5:0]\g_mul[7].pr_reg[3] ;
  wire \g_mul[7].pr_reg[3]_i_2_0 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[7].pr_reg[3]_i_2_n_9 ;
  wire [0:0]\g_mul[8].pr[2]_i_19_0 ;
  wire [0:0]\g_mul[8].pr[3]_i_19_0 ;
  wire [7:0]h_data;
  wire idle;
  wire \isr_reg[0] ;
  wire [0:0]\isr_reg[0]_0 ;
  wire lb_clear;
  wire lb_clear_i_1_n_0;
  wire [0:0]lc;
  wire \lc[0]_i_1_n_0 ;
  wire \lc[10]_i_1_n_0 ;
  wire \lc[11]_i_1_n_0 ;
  wire \lc[11]_i_2_n_0 ;
  wire \lc[12]_i_1_n_0 ;
  wire \lc[13]_i_1_n_0 ;
  wire \lc[14]_i_1_n_0 ;
  wire \lc[15]_i_2_n_0 ;
  wire \lc[15]_i_3_n_0 ;
  wire \lc[1]_i_1_n_0 ;
  wire \lc[2]_i_1_n_0 ;
  wire \lc[3]_i_1_n_0 ;
  wire \lc[4]_i_1_n_0 ;
  wire \lc[5]_i_1_n_0 ;
  wire \lc[6]_i_1_n_0 ;
  wire \lc[7]_i_1_n_0 ;
  wire \lc[8]_i_1_n_0 ;
  wire \lc[9]_i_1_n_0 ;
  wire \lc[9]_i_2_n_0 ;
  wire \lc_reg_n_0_[0] ;
  wire \lc_reg_n_0_[10] ;
  wire \lc_reg_n_0_[11] ;
  wire \lc_reg_n_0_[12] ;
  wire \lc_reg_n_0_[13] ;
  wire \lc_reg_n_0_[14] ;
  wire \lc_reg_n_0_[15] ;
  wire \lc_reg_n_0_[1] ;
  wire \lc_reg_n_0_[2] ;
  wire \lc_reg_n_0_[3] ;
  wire \lc_reg_n_0_[4] ;
  wire \lc_reg_n_0_[5] ;
  wire \lc_reg_n_0_[6] ;
  wire \lc_reg_n_0_[7] ;
  wire \lc_reg_n_0_[8] ;
  wire \lc_reg_n_0_[9] ;
  wire m_axis_tready;
  wire [0:0]mem_reg;
  wire [0:0]mem_reg_0;
  wire [0:0]mem_reg_1;
  wire [0:0]mem_reg_2;
  wire [0:0]mem_reg_3;
  wire [0:0]mem_reg_4;
  wire mem_reg_5;
  wire mem_reg_6;
  wire [0:0]mem_reg_7;
  wire [0:0]mem_reg_8;
  wire mode_sel;
  wire o_fin;
  wire [0:0]o_fin_reg;
  wire o_fin_reg_0;
  wire [0:0]o_fin_reg_1;
  wire op_valid;
  wire p_15_in;
  wire p_17_in;
  wire [1:0]p_2_in;
  wire [0:0]ph;
  wire \ph[0]_i_1_n_0 ;
  wire \ph[0]_rep__0_i_1_n_0 ;
  wire \ph[0]_rep_i_1_n_0 ;
  wire \ph[1]_i_2_n_0 ;
  wire \ph[1]_i_3_n_0 ;
  wire \ph[1]_i_4_n_0 ;
  wire \ph[1]_i_5_n_0 ;
  wire \ph[1]_i_6_n_0 ;
  wire \ph[1]_i_7_n_0 ;
  wire \ph[1]_i_8_n_0 ;
  wire [2:0]\ph_reg[0]_rep_0 ;
  wire [0:0]\ph_reg[0]_rep__0_0 ;
  wire \ph_reg[0]_rep__0_1 ;
  wire [1:0]\ph_reg[0]_rep__0_2 ;
  wire [0:0]\ph_reg[1]_0 ;
  wire [0:0]ph_sel;
  wire [0:0]pix;
  wire \pix[0]_i_1_n_0 ;
  wire \pix[1]_i_1_n_0 ;
  wire \pix[2]_i_1_n_0 ;
  wire \pix[3]_i_1_n_0 ;
  wire \pix[4]_i_1_n_0 ;
  wire \pix[4]_i_2_n_0 ;
  wire \pix[5]_i_2_n_0 ;
  wire \pix[5]_i_3_n_0 ;
  wire \pix[5]_i_4_n_0 ;
  wire [5:0]pix_idx;
  wire [0:0]pre;
  wire \pre[0]_i_1_n_0 ;
  wire \pre[1]_i_2_n_0 ;
  wire \pre[1]_i_3_n_0 ;
  wire \pre[1]_i_4_n_0 ;
  wire \pre_reg_n_0_[0] ;
  wire \pre_reg_n_0_[1] ;
  wire pw_w_reg_r8_0_15_0_7;
  wire pw_w_reg_r8_0_15_0_7_0;
  wire [5:0]rd0_addr;
  wire \rd0_addr[0]_i_1_n_0 ;
  wire \rd0_addr[1]_i_1_n_0 ;
  wire \rd0_addr[1]_i_2_n_0 ;
  wire \rd0_addr[2]_i_1_n_0 ;
  wire \rd0_addr[3]_i_1_n_0 ;
  wire \rd0_addr[3]_i_2_n_0 ;
  wire \rd0_addr[3]_i_3_n_0 ;
  wire \rd0_addr[3]_i_4_n_0 ;
  wire \rd0_addr[4]_i_1_n_0 ;
  wire \rd0_addr[5]_i_2_n_0 ;
  wire \rd0_addr[5]_i_3_n_0 ;
  wire \rd0_addr[5]_i_5_n_0 ;
  wire \rd0_addr_reg[0]_0 ;
  wire [5:0]rd1_addr;
  wire \rd1_addr[0]_i_1_n_0 ;
  wire \rd1_addr[1]_i_1_n_0 ;
  wire \rd1_addr[2]_i_1_n_0 ;
  wire \rd1_addr[3]_i_1_n_0 ;
  wire \rd1_addr[4]_i_1_n_0 ;
  wire \rd1_addr[5]_i_1_n_0 ;
  wire \rd1_addr[5]_i_2_n_0 ;
  wire \rd1_addr[5]_i_3_n_0 ;
  wire \rd1_addr[5]_i_4_n_0 ;
  wire \rd_idx[11]_i_4_n_0 ;
  wire \rd_idx_reg[0] ;
  wire \rd_idx_reg[0]_0 ;
  wire [4:0]\rdata_reg[31] ;
  wire \rdata_reg[31]_0 ;
  wire [1:0]\rdata_reg[31]_1 ;
  wire [0:0]s_axi_awaddr;
  wire [1:0]s_axi_wdata;
  wire sh_en;
  wire sh_zero;
  wire [0:0]\srst_cnt_reg[2] ;
  wire start_pulse;
  wire [2:0]state;
  wire [1:0]state__0;
  wire [3:0]\state_reg[0] ;
  wire \state_reg[0]_0 ;
  wire \state_reg[0]_1 ;
  wire sts_done;
  wire sts_done0;
  wire sts_done_reg;
  wire v1;
  wire v1_reg_n_0;
  wire [27:8]w_flat;
  wire [7:0]w_flat0;
  wire [7:0]w_flat010_out;
  wire [7:0]w_flat012_out;
  wire [7:0]w_flat014_out;
  wire [5:0]w_flat016_out;
  wire [7:0]w_flat02_out;
  wire [7:0]w_flat04_out;
  wire [7:0]w_flat06_out;
  wire [7:0]w_flat08_out;
  wire [5:0]wa0;
  wire [0:0]wbc;
  wire \wbc[0]_i_1_n_0 ;
  wire \wbc[1]_i_1_n_0 ;
  wire \wbc[2]_i_1_n_0 ;
  wire \wbc[3]_i_2_n_0 ;
  wire \wbc_reg_n_0_[0] ;
  wire \wbc_reg_n_0_[1] ;
  wire \wbc_reg_n_0_[2] ;
  wire \wbc_reg_n_0_[3] ;
  wire [7:0]wd0;
  wire [34:0]x_flat;
  wire z1;
  wire z1_reg_n_0;
  wire z2_reg_0;
  wire [7:2]\NLW_g_mul[0].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[0].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[0].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[0].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[0].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[0].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[0].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[0].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[1].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[1].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[2].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[2].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[3].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[3].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[4].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[4].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[4].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[4].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[4].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[4].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[4].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[4].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[5].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[5].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[5].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[5].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[5].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[5].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[5].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[5].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[6].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[6].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[7].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[7].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[7].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[7].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[7].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[7].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[7].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[7].pr_reg[15]_i_2_O_UNCONNECTED ;

  LUT6 #(
    .INIT(64'hFFEAFFFFFFEAFFEA)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(\state_reg[0] [3]),
        .I2(start_pulse),
        .I3(\state_reg[0] [2]),
        .I4(\state_reg[0]_0 ),
        .I5(\state_reg[0]_1 ),
        .O(\FSM_onehot_state_reg[4] ));
  LUT6 #(
    .INIT(64'hF888888888888888)) 
    \FSM_onehot_state[4]_i_3 
       (.I0(\state_reg[0] [1]),
        .I1(c_done),
        .I2(\ab_reg[0]_0 ),
        .I3(m_axis_tready),
        .I4(\ab_reg[0]_2 ),
        .I5(\state_reg[0] [0]),
        .O(\FSM_onehot_state[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h07)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .O(state__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hFF02)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(mode_sel),
        .O(state__0[1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF0080)) 
    \FSM_sequential_state[2]_i_1 
       (.I0(\FSM_sequential_state[2]_i_3_n_0 ),
        .I1(\wbc_reg_n_0_[0] ),
        .I2(\wbc_reg_n_0_[1] ),
        .I3(\wbc_reg_n_0_[2] ),
        .I4(\FSM_sequential_state[2]_i_4_n_0 ),
        .I5(\FSM_sequential_state[2]_i_5_n_0 ),
        .O(\FSM_sequential_state[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h41)) 
    \FSM_sequential_state[2]_i_2 
       (.I0(state[1]),
        .I1(state[2]),
        .I2(state[0]),
        .O(\FSM_sequential_state[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'h0100)) 
    \FSM_sequential_state[2]_i_3 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(\wbc_reg_n_0_[3] ),
        .I3(state[1]),
        .O(\FSM_sequential_state[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0500C50005000500)) 
    \FSM_sequential_state[2]_i_4 
       (.I0(\FSM_sequential_state[2]_i_6_n_0 ),
        .I1(\ph[1]_i_4_n_0 ),
        .I2(state[0]),
        .I3(state[2]),
        .I4(\lc_reg_n_0_[2] ),
        .I5(\ph[1]_i_6_n_0 ),
        .O(\FSM_sequential_state[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000022FF00F0)) 
    \FSM_sequential_state[2]_i_5 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\FSM_sequential_state[2]_i_7_n_0 ),
        .I2(\state_reg[0] [2]),
        .I3(state[1]),
        .I4(state[0]),
        .I5(state[2]),
        .O(\FSM_sequential_state[2]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \FSM_sequential_state[2]_i_6 
       (.I0(ph_sel),
        .I1(\pre[1]_i_3_n_0 ),
        .I2(ADDRA[1]),
        .O(\FSM_sequential_state[2]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \FSM_sequential_state[2]_i_7 
       (.I0(\pre[1]_i_3_n_0 ),
        .I1(ph_sel),
        .O(\FSM_sequential_state[2]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_LOAD:101,S_DW:100,S_PW:011,S_WB:010,S_DONE:001," *) 
  FDRE \FSM_sequential_state_reg[0] 
       (.C(aclk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .D(state__0[0]),
        .Q(state[0]),
        .R(\srst_cnt_reg[2] ));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_LOAD:101,S_DW:100,S_PW:011,S_WB:010,S_DONE:001," *) 
  FDRE \FSM_sequential_state_reg[1] 
       (.C(aclk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .D(state__0[1]),
        .Q(state[1]),
        .R(\srst_cnt_reg[2] ));
  (* FSM_ENCODED_STATES = "S_IDLE:000,S_LOAD:101,S_DW:100,S_PW:011,S_WB:010,S_DONE:001," *) 
  FDRE \FSM_sequential_state_reg[2] 
       (.C(aclk),
        .CE(\FSM_sequential_state[2]_i_1_n_0 ),
        .D(\FSM_sequential_state[2]_i_2_n_0 ),
        .Q(state[2]),
        .R(\srst_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'hFFBFFFFFAAAAAAAA)) 
    \ab[1]_i_1 
       (.I0(\FSM_onehot_state[4]_i_3_n_0 ),
        .I1(\ab_reg[0] [1]),
        .I2(\ab_reg[0] [0]),
        .I3(m_axis_tready),
        .I4(\ab_reg[0]_0 ),
        .I5(\ab_reg[0]_1 ),
        .O(\ab_reg[1] ));
  LUT2 #(
    .INIT(4'hE)) 
    \cx[15]_i_1 
       (.I0(lb_clear),
        .I1(\srst_cnt_reg[2] ),
        .O(SR));
  LUT2 #(
    .INIT(4'h8)) 
    \dl1[0][31]_i_1 
       (.I0(sh_zero),
        .I1(sh_en),
        .O(z2_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT3 #(
    .INIT(8'h04)) 
    done_i_1
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(done_i_1_n_0));
  FDRE done_reg
       (.C(aclk),
        .CE(1'b1),
        .D(done_i_1_n_0),
        .Q(c_done),
        .R(\srst_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'h2E22000000000000)) 
    dw_w_reg_r1_0_63_0_6_i_13
       (.I0(pw_w_reg_r8_0_15_0_7),
        .I1(\rdata_reg[31] [3]),
        .I2(\rdata_reg[31] [2]),
        .I3(dw_w_reg_r9_0_63_0_6),
        .I4(idle),
        .I5(dw_w_reg_r9_0_63_0_6_0),
        .O(p_17_in));
  LUT2 #(
    .INIT(4'h8)) 
    dw_w_reg_r2_0_63_0_6_i_1
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(ADDRA[2]));
  LUT1 #(
    .INIT(2'h1)) 
    dw_w_reg_r2_0_63_0_6_i_3
       (.I0(ADDRA[0]),
        .O(ADDRG[0]));
  LUT1 #(
    .INIT(2'h1)) 
    dw_w_reg_r3_0_63_0_6_i_1
       (.I0(ADDRA[1]),
        .O(p_2_in[0]));
  LUT2 #(
    .INIT(4'hE)) 
    dw_w_reg_r4_0_63_0_6_i_1
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(\ph_reg[1]_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    dw_w_reg_r4_0_63_0_6_i_2
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(ADDRG[1]));
  LUT2 #(
    .INIT(4'h4)) 
    dw_w_reg_r6_0_63_0_6_i_1
       (.I0(ADDRA[0]),
        .I1(ADDRA[1]),
        .O(\ph_reg[0]_rep_0 [2]));
  LUT2 #(
    .INIT(4'h4)) 
    dw_w_reg_r6_0_63_0_6_i_2
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(\ph_reg[0]_rep_0 [1]));
  LUT2 #(
    .INIT(4'h7)) 
    dw_w_reg_r6_0_63_0_6_i_3
       (.I0(ADDRA[0]),
        .I1(ADDRA[1]),
        .O(\ph_reg[0]_rep_0 [0]));
  LUT2 #(
    .INIT(4'h6)) 
    dw_w_reg_r7_0_63_0_6_i_1
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(p_2_in[1]));
  LUT2 #(
    .INIT(4'h8)) 
    dw_w_reg_r8_0_63_0_6_i_1
       (.I0(ADDRA[0]),
        .I1(ADDRA[1]),
        .O(ADDRG[4]));
  LUT2 #(
    .INIT(4'h2)) 
    dw_w_reg_r8_0_63_0_6_i_2
       (.I0(ADDRA[1]),
        .I1(ADDRA[0]),
        .O(ADDRG[3]));
  LUT2 #(
    .INIT(4'h1)) 
    dw_w_reg_r8_0_63_0_6_i_3
       (.I0(ADDRA[0]),
        .I1(ADDRA[1]),
        .O(ADDRG[2]));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[0].pr[11]_i_10 
       (.I0(\g_mul[0].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[0].pr_reg[15] [4]),
        .I3(\g_mul[0].pr_reg[15] [5]),
        .I4(\g_mul[0].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[0].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[0].pr[11]_i_11 
       (.I0(\g_mul[0].pr[11]_i_3_n_0 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[0].pr_reg[15] [4]),
        .I3(\g_mul[0].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[0].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[0].pr[11]_i_12 
       (.I0(\g_mul[0].pr_reg[15] [3]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[0].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[0].pr[11]_i_4_n_0 ),
        .O(\g_mul[0].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[0].pr[11]_i_13 
       (.I0(\g_mul[0].pr_reg[15] [2]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[0].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[0].pr[11]_i_5_n_0 ),
        .O(\g_mul[0].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[0].pr[11]_i_14 
       (.I0(\g_mul[0].pr_reg[15] [1]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[0].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[0].pr[11]_i_6_n_0 ),
        .O(\g_mul[0].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[0].pr[11]_i_15 
       (.I0(\g_mul[0].pr_reg[15] [0]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[0].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[0].pr[11]_i_7_n_0 ),
        .O(\g_mul[0].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair43" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[0].pr[11]_i_16 
       (.I0(\g_mul[0].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[0].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[0].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[0].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[0].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[0].pr[11]_i_17 
       (.I0(\g_mul[0].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[0].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[0].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[0].pr[11]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[11]_i_19 
       (.I0(DOA[1]),
        .I1(mode_sel),
        .I2(w_flat0[1]),
        .I3(x_flat[7]),
        .I4(aclk_0[2]),
        .I5(x_flat[6]),
        .O(\g_mul[0].pr[11]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[0].pr[11]_i_2 
       (.I0(\g_mul[0].pr_reg[15] [4]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[0].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[0].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[0].pr[11]_i_20 
       (.I0(aclk_0[2]),
        .I1(x_flat[5]),
        .I2(aclk_0[1]),
        .I3(x_flat[6]),
        .I4(aclk_0[0]),
        .I5(x_flat[7]),
        .O(\g_mul[0].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[0].pr[11]_i_22 
       (.I0(aclk_0[0]),
        .I1(x_flat[5]),
        .I2(x_flat[6]),
        .I3(aclk_0[2]),
        .I4(x_flat[7]),
        .I5(aclk_0[1]),
        .O(\g_mul[0].pr[11]_i_22_n_0 ));
  (* HLUTNM = "lutpair23" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[0].pr[11]_i_3 
       (.I0(\g_mul[0].pr_reg[15] [3]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[0].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[0].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair22" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[0].pr[11]_i_4 
       (.I0(\g_mul[0].pr_reg[15] [2]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[0].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[0].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair21" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[0].pr[11]_i_5 
       (.I0(\g_mul[0].pr_reg[15] [1]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[0].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[0].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair20" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[0].pr[11]_i_6 
       (.I0(\g_mul[0].pr_reg[15] [0]),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[0].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[0].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair43" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[0].pr[11]_i_7 
       (.I0(\g_mul[0].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[0].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[0].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[0].pr[11]_i_8 
       (.I0(\g_mul[0].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[0].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[0].pr[11]_i_9 
       (.I0(\g_mul[0].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[0].pr[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[0].pr[15]_i_10 
       (.I0(w_flat0[6]),
        .I1(mode_sel),
        .I2(DOD[0]),
        .I3(x_flat[6]),
        .I4(aclk_0[7]),
        .I5(x_flat[7]),
        .O(\g_mul[0].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[15]_i_12 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[5]),
        .I4(aclk_0[6]),
        .I5(x_flat[6]),
        .O(DI[4]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[15]_i_13 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[4]),
        .I4(aclk_0[6]),
        .I5(x_flat[5]),
        .O(DI[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[15]_i_14 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[3]),
        .I4(aclk_0[6]),
        .I5(x_flat[4]),
        .O(DI[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[15]_i_15 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[2]),
        .I4(aclk_0[6]),
        .I5(x_flat[3]),
        .O(DI[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[0].pr[15]_i_17 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[1]),
        .O(DI[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[0].pr[15]_i_24 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[1]),
        .I4(aclk_0[6]),
        .I5(x_flat[2]),
        .O(S[1]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[0].pr[15]_i_25 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[0]),
        .I4(aclk_0[6]),
        .I5(x_flat[1]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[15]_i_27 
       (.I0(DOD[0]),
        .I1(mode_sel),
        .I2(w_flat0[6]),
        .O(aclk_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[15]_i_28 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .O(aclk_0[7]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[0].pr[15]_i_29 
       (.I0(DOC[0]),
        .I1(mode_sel),
        .I2(w_flat0[4]),
        .I3(x_flat[7]),
        .I4(aclk_0[5]),
        .I5(x_flat[6]),
        .O(\g_mul[0].pr[15]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[0].pr[15]_i_3 
       (.I0(\g_mul[0].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[0].pr_reg[15] [6]),
        .O(\g_mul[0].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[0].pr[15]_i_30 
       (.I0(aclk_0[5]),
        .I1(x_flat[5]),
        .I2(aclk_0[4]),
        .I3(x_flat[6]),
        .I4(aclk_0[3]),
        .I5(x_flat[7]),
        .O(\g_mul[0].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[0].pr[15]_i_32 
       (.I0(aclk_0[3]),
        .I1(x_flat[5]),
        .I2(x_flat[6]),
        .I3(aclk_0[5]),
        .I4(x_flat[7]),
        .I5(aclk_0[4]),
        .O(\g_mul[0].pr[15]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[0].pr[15]_i_4 
       (.I0(\g_mul[0].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[0].pr_reg[15] [5]),
        .O(\g_mul[0].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[0].pr[15]_i_5 
       (.I0(\g_mul[0].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[0].pr_reg[15] [7]),
        .I2(\g_mul[0].pr_reg[15]_i_2_n_15 ),
        .O(\g_mul[0].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[0].pr[15]_i_6 
       (.I0(\g_mul[0].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[0].pr_reg[15] [6]),
        .I2(\g_mul[0].pr_reg[15] [7]),
        .I3(\g_mul[0].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[0].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[0].pr[15]_i_7 
       (.I0(\g_mul[0].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[0].pr_reg[15] [5]),
        .I2(\g_mul[0].pr_reg[15] [6]),
        .I3(\g_mul[0].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[0].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[0].pr[15]_i_9 
       (.I0(DOD[1]),
        .I1(mode_sel),
        .I2(w_flat0[7]),
        .I3(x_flat[6]),
        .I4(aclk_0[6]),
        .I5(x_flat[7]),
        .O(\g_mul[0].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[0].pr[2]_i_15 
       (.I0(DOA[0]),
        .I1(mode_sel),
        .I2(w_flat0[0]),
        .I3(x_flat[1]),
        .I4(aclk_0[1]),
        .I5(x_flat[0]),
        .O(\g_mul[0].pr[2]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[2]_i_17 
       (.I0(DOB[0]),
        .I1(mode_sel),
        .I2(w_flat0[2]),
        .O(aclk_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[2]_i_19 
       (.I0(DOA[1]),
        .I1(mode_sel),
        .I2(w_flat0[1]),
        .O(aclk_0[1]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[2]_i_2 
       (.I0(aclk_0[2]),
        .I1(x_flat[4]),
        .I2(aclk_0[1]),
        .I3(x_flat[5]),
        .I4(aclk_0[0]),
        .I5(x_flat[6]),
        .O(\g_mul[0].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[2]_i_21 
       (.I0(DOA[0]),
        .I1(mode_sel),
        .I2(w_flat0[0]),
        .O(aclk_0[0]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[2]_i_3 
       (.I0(aclk_0[2]),
        .I1(x_flat[3]),
        .I2(aclk_0[1]),
        .I3(x_flat[4]),
        .I4(aclk_0[0]),
        .I5(x_flat[5]),
        .O(\g_mul[0].pr[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[2]_i_4 
       (.I0(aclk_0[2]),
        .I1(x_flat[2]),
        .I2(aclk_0[1]),
        .I3(x_flat[3]),
        .I4(aclk_0[0]),
        .I5(x_flat[4]),
        .O(\g_mul[0].pr[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[2]_i_5 
       (.I0(aclk_0[2]),
        .I1(x_flat[1]),
        .I2(aclk_0[1]),
        .I3(x_flat[2]),
        .I4(aclk_0[0]),
        .I5(x_flat[3]),
        .O(\g_mul[0].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[0].pr[2]_i_6 
       (.I0(aclk_0[1]),
        .I1(x_flat[2]),
        .I2(aclk_0[2]),
        .I3(x_flat[1]),
        .I4(x_flat[3]),
        .I5(aclk_0[0]),
        .O(\g_mul[0].pr[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[0].pr[2]_i_7 
       (.I0(DOA[1]),
        .I1(mode_sel),
        .I2(w_flat0[1]),
        .I3(x_flat[1]),
        .I4(aclk_0[2]),
        .I5(x_flat[0]),
        .O(\g_mul[0].pr[2]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[0].pr[2]_i_8 
       (.I0(DOA[0]),
        .I1(mode_sel),
        .I2(w_flat0[0]),
        .I3(x_flat[1]),
        .O(\g_mul[0].pr[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[0].pr[2]_i_9 
       (.I0(\g_mul[0].pr[2]_i_2_n_0 ),
        .I1(aclk_0[1]),
        .I2(x_flat[6]),
        .I3(\g_mul[0].pr_reg[2]_0 ),
        .I4(x_flat[7]),
        .I5(aclk_0[0]),
        .O(\g_mul[0].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[0].pr[3]_i_1 
       (.I0(\g_mul[0].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[0].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[0].pr[15]_i_7_0 [3]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[0].pr[3]_i_10 
       (.I0(\g_mul[0].pr[3]_i_3_n_0 ),
        .I1(aclk_0[4]),
        .I2(x_flat[6]),
        .I3(\g_mul[0].pr_reg[3]_i_2_0 ),
        .I4(x_flat[7]),
        .I5(aclk_0[3]),
        .O(\g_mul[0].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[0].pr[3]_i_16 
       (.I0(DOB[1]),
        .I1(mode_sel),
        .I2(w_flat0[3]),
        .I3(x_flat[1]),
        .I4(aclk_0[4]),
        .I5(x_flat[0]),
        .O(\g_mul[0].pr[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[3]_i_18 
       (.I0(DOC[1]),
        .I1(mode_sel),
        .I2(w_flat0[5]),
        .O(aclk_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[3]_i_19 
       (.I0(DOC[0]),
        .I1(mode_sel),
        .I2(w_flat0[4]),
        .O(aclk_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[0].pr[3]_i_20 
       (.I0(DOB[1]),
        .I1(mode_sel),
        .I2(w_flat0[3]),
        .O(aclk_0[3]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[3]_i_3 
       (.I0(aclk_0[5]),
        .I1(x_flat[4]),
        .I2(aclk_0[4]),
        .I3(x_flat[5]),
        .I4(aclk_0[3]),
        .I5(x_flat[6]),
        .O(\g_mul[0].pr[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[3]_i_4 
       (.I0(aclk_0[5]),
        .I1(x_flat[3]),
        .I2(aclk_0[4]),
        .I3(x_flat[4]),
        .I4(aclk_0[3]),
        .I5(x_flat[5]),
        .O(\g_mul[0].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[3]_i_5 
       (.I0(aclk_0[5]),
        .I1(x_flat[2]),
        .I2(aclk_0[4]),
        .I3(x_flat[3]),
        .I4(aclk_0[3]),
        .I5(x_flat[4]),
        .O(\g_mul[0].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[0].pr[3]_i_6 
       (.I0(aclk_0[5]),
        .I1(x_flat[1]),
        .I2(aclk_0[4]),
        .I3(x_flat[2]),
        .I4(aclk_0[3]),
        .I5(x_flat[3]),
        .O(\g_mul[0].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[0].pr[3]_i_7 
       (.I0(aclk_0[4]),
        .I1(x_flat[2]),
        .I2(aclk_0[5]),
        .I3(x_flat[1]),
        .I4(x_flat[3]),
        .I5(aclk_0[3]),
        .O(\g_mul[0].pr[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[0].pr[3]_i_8 
       (.I0(DOC[0]),
        .I1(mode_sel),
        .I2(w_flat0[4]),
        .I3(x_flat[1]),
        .I4(aclk_0[5]),
        .I5(x_flat[0]),
        .O(\g_mul[0].pr[3]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[0].pr[3]_i_9 
       (.I0(DOB[1]),
        .I1(mode_sel),
        .I2(w_flat0[3]),
        .I3(x_flat[1]),
        .O(\g_mul[0].pr[3]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[0].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[0].pr_reg[11]_i_1_n_0 ,\g_mul[0].pr_reg[11]_i_1_n_1 ,\g_mul[0].pr_reg[11]_i_1_n_2 ,\g_mul[0].pr_reg[11]_i_1_n_3 ,\g_mul[0].pr_reg[11]_i_1_n_4 ,\g_mul[0].pr_reg[11]_i_1_n_5 ,\g_mul[0].pr_reg[11]_i_1_n_6 ,\g_mul[0].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[0].pr[11]_i_2_n_0 ,\g_mul[0].pr[11]_i_3_n_0 ,\g_mul[0].pr[11]_i_4_n_0 ,\g_mul[0].pr[11]_i_5_n_0 ,\g_mul[0].pr[11]_i_6_n_0 ,\g_mul[0].pr[11]_i_7_n_0 ,\g_mul[0].pr[11]_i_8_n_0 ,\g_mul[0].pr[11]_i_9_n_0 }),
        .O(\g_mul[0].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[0].pr[11]_i_10_n_0 ,\g_mul[0].pr[11]_i_11_n_0 ,\g_mul[0].pr[11]_i_12_n_0 ,\g_mul[0].pr[11]_i_13_n_0 ,\g_mul[0].pr[11]_i_14_n_0 ,\g_mul[0].pr[11]_i_15_n_0 ,\g_mul[0].pr[11]_i_16_n_0 ,\g_mul[0].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[0].pr_reg[11]_i_18 
       (.CI(\g_mul[0].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[0].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[0].pr_reg[11]_i_18_n_6 ,\g_mul[0].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr[11]_i_19_n_0 ,\g_mul[0].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[0].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[0].pr_reg[11]_i_18_n_14 ,\g_mul[0].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr[11]_i_4_0 ,\g_mul[0].pr[11]_i_22_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[0].pr_reg[15]_i_1 
       (.CI(\g_mul[0].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[0].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[0].pr_reg[15]_i_1_n_5 ,\g_mul[0].pr_reg[15]_i_1_n_6 ,\g_mul[0].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr_reg[15]_i_2_n_15 ,\g_mul[0].pr[15]_i_3_n_0 ,\g_mul[0].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[0].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[0].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr_reg[15]_i_2_n_14 ,\g_mul[0].pr[15]_i_5_n_0 ,\g_mul[0].pr[15]_i_6_n_0 ,\g_mul[0].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[0].pr_reg[15]_i_11 
       (.CI(\g_mul[0].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[0].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[0].pr_reg[15]_i_11_n_6 ,\g_mul[0].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr[15]_i_29_n_0 ,\g_mul[0].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[0].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[0].pr_reg[15]_i_11_n_14 ,\g_mul[0].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr[11]_i_10_0 ,\g_mul[0].pr[15]_i_32_n_0 }));
  CARRY8 \g_mul[0].pr_reg[15]_i_2 
       (.CI(\g_mul[0].pr_reg[15]_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[0].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[0].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[0].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[0].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[0].pr_reg[15]_i_2_n_14 ,\g_mul[0].pr_reg[15]_i_2_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[0].pr[15]_i_10_n_0 }));
  CARRY8 \g_mul[0].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[0].pr_reg[2]_i_1_n_0 ,\g_mul[0].pr_reg[2]_i_1_n_1 ,\g_mul[0].pr_reg[2]_i_1_n_2 ,\g_mul[0].pr_reg[2]_i_1_n_3 ,\g_mul[0].pr_reg[2]_i_1_n_4 ,\g_mul[0].pr_reg[2]_i_1_n_5 ,\g_mul[0].pr_reg[2]_i_1_n_6 ,\g_mul[0].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[0].pr[2]_i_2_n_0 ,\g_mul[0].pr[2]_i_3_n_0 ,\g_mul[0].pr[2]_i_4_n_0 ,\g_mul[0].pr[2]_i_5_n_0 ,\g_mul[0].pr[2]_i_6_n_0 ,\g_mul[0].pr[2]_i_7_n_0 ,\g_mul[0].pr[2]_i_8_n_0 ,1'b0}),
        .O({\g_mul[0].pr_reg[2]_i_1_n_8 ,\g_mul[0].pr_reg[2]_i_1_n_9 ,\g_mul[0].pr_reg[2]_i_1_n_10 ,\g_mul[0].pr_reg[2]_i_1_n_11 ,\g_mul[0].pr_reg[2]_i_1_n_12 ,\g_mul[0].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[0].pr[2]_i_9_n_0 ,\g_mul[0].pr_reg[2] [5:1],\g_mul[0].pr[2]_i_15_n_0 ,\g_mul[0].pr_reg[2] [0]}));
  CARRY8 \g_mul[0].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[0].pr_reg[3]_i_2_n_0 ,\g_mul[0].pr_reg[3]_i_2_n_1 ,\g_mul[0].pr_reg[3]_i_2_n_2 ,\g_mul[0].pr_reg[3]_i_2_n_3 ,\g_mul[0].pr_reg[3]_i_2_n_4 ,\g_mul[0].pr_reg[3]_i_2_n_5 ,\g_mul[0].pr_reg[3]_i_2_n_6 ,\g_mul[0].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[0].pr[3]_i_3_n_0 ,\g_mul[0].pr[3]_i_4_n_0 ,\g_mul[0].pr[3]_i_5_n_0 ,\g_mul[0].pr[3]_i_6_n_0 ,\g_mul[0].pr[3]_i_7_n_0 ,\g_mul[0].pr[3]_i_8_n_0 ,\g_mul[0].pr[3]_i_9_n_0 ,1'b0}),
        .O({\g_mul[0].pr_reg[3]_i_2_n_8 ,\g_mul[0].pr_reg[3]_i_2_n_9 ,\g_mul[0].pr_reg[3]_i_2_n_10 ,\g_mul[0].pr_reg[3]_i_2_n_11 ,\g_mul[0].pr_reg[3]_i_2_n_12 ,\g_mul[0].pr_reg[3]_i_2_n_13 ,\g_mul[0].pr_reg[3]_i_2_n_14 ,\g_mul[0].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[0].pr[3]_i_10_n_0 ,\g_mul[0].pr_reg[3] [5:1],\g_mul[0].pr[3]_i_16_n_0 ,\g_mul[0].pr_reg[3] [0]}));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[11]_i_19 
       (.I0(\g_mul[1].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[1]),
        .I3(x_flat[15]),
        .I4(aclk_0[9]),
        .I5(x_flat[14]),
        .O(aclk_3));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[1].pr[11]_i_22 
       (.I0(w_flat[8]),
        .I1(x_flat[13]),
        .I2(x_flat[14]),
        .I3(aclk_0[9]),
        .I4(x_flat[15]),
        .I5(aclk_0[8]),
        .O(mem_reg));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[11]_i_23 
       (.I0(\g_mul[1].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[0]),
        .O(w_flat[8]));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[1].pr[15]_i_10 
       (.I0(w_flat02_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[15]_i_19 [0]),
        .I3(x_flat[14]),
        .I4(aclk_0[13]),
        .I5(x_flat[15]),
        .O(\g_mul[1].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[15]_i_12 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[13]),
        .I4(aclk_0[12]),
        .I5(x_flat[14]),
        .O(aclk_8[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[15]_i_13 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[12]),
        .I4(aclk_0[12]),
        .I5(x_flat[13]),
        .O(aclk_8[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[15]_i_14 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[11]),
        .I4(aclk_0[12]),
        .I5(x_flat[12]),
        .O(aclk_8[1]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[15]_i_15 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[10]),
        .I4(aclk_0[12]),
        .I5(x_flat[11]),
        .O(aclk_8[0]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[1].pr[15]_i_25 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[8]),
        .I4(aclk_0[12]),
        .I5(x_flat[9]),
        .O(aclk_7));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[15]_i_27 
       (.I0(\g_mul[1].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[6]),
        .O(aclk_0[12]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[15]_i_28 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .O(aclk_0[13]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[1].pr[15]_i_29 
       (.I0(\g_mul[1].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[4]),
        .I3(x_flat[15]),
        .I4(aclk_0[11]),
        .I5(x_flat[14]),
        .O(aclk_6));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[1].pr[15]_i_32 
       (.I0(w_flat[11]),
        .I1(x_flat[13]),
        .I2(x_flat[14]),
        .I3(aclk_0[11]),
        .I4(x_flat[15]),
        .I5(aclk_0[10]),
        .O(mem_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[15]_i_33 
       (.I0(\g_mul[1].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[3]),
        .O(w_flat[11]));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[1].pr[15]_i_9 
       (.I0(\g_mul[1].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[7]),
        .I3(x_flat[14]),
        .I4(aclk_0[12]),
        .I5(x_flat[15]),
        .O(\g_mul[1].pr[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h656AAAAA)) 
    \g_mul[1].pr[2]_i_14 
       (.I0(aclk_2[1]),
        .I1(\g_mul[1].pr_reg[2] [0]),
        .I2(mode_sel),
        .I3(w_flat02_out[0]),
        .I4(x_flat[10]),
        .O(aclk_1[1]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[1].pr[2]_i_15 
       (.I0(\g_mul[1].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[0]),
        .I3(x_flat[9]),
        .I4(aclk_0[8]),
        .I5(x_flat[8]),
        .O(aclk_1[0]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[2]_i_30 
       (.I0(\g_mul[1].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .O(aclk_0[9]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[2]_i_38 
       (.I0(\g_mul[1].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[1]),
        .O(aclk_0[8]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[1].pr[2]_i_7 
       (.I0(\g_mul[1].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[1]),
        .I3(x_flat[9]),
        .I4(aclk_0[9]),
        .I5(x_flat[8]),
        .O(aclk_2[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[1].pr[2]_i_8 
       (.I0(\g_mul[1].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[0]),
        .I3(x_flat[9]),
        .O(aclk_2[0]));
  LUT5 #(
    .INIT(32'h656AAAAA)) 
    \g_mul[1].pr[3]_i_15 
       (.I0(aclk_5[1]),
        .I1(\g_mul[1].pr[15]_i_32_0 [1]),
        .I2(mode_sel),
        .I3(w_flat02_out[3]),
        .I4(x_flat[10]),
        .O(aclk_4[1]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[1].pr[3]_i_16 
       (.I0(\g_mul[1].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[3]),
        .I3(x_flat[9]),
        .I4(aclk_0[10]),
        .I5(x_flat[8]),
        .O(aclk_4[0]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[3]_i_27 
       (.I0(\g_mul[1].pr[15]_i_31 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .O(aclk_0[11]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[1].pr[3]_i_34 
       (.I0(\g_mul[1].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[4]),
        .O(aclk_0[10]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[1].pr[3]_i_8 
       (.I0(\g_mul[1].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[4]),
        .I3(x_flat[9]),
        .I4(aclk_0[11]),
        .I5(x_flat[8]),
        .O(aclk_5[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[1].pr[3]_i_9 
       (.I0(\g_mul[1].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[3]),
        .I3(x_flat[9]),
        .O(aclk_5[0]));
  CARRY8 \g_mul[1].pr_reg[15]_i_2 
       (.CI(\g_mul[1].pr_reg[15] ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[1].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[1].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[1].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[1].pr[15]_i_10_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[1].pr[15]_i_10_n_0 }));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[11]_i_19 
       (.I0(\g_mul[2].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[1]),
        .I3(x_flat[23]),
        .I4(aclk_0[16]),
        .I5(x_flat[22]),
        .O(aclk_10));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[2].pr[11]_i_22 
       (.I0(aclk_0[14]),
        .I1(x_flat[21]),
        .I2(x_flat[22]),
        .I3(aclk_0[16]),
        .I4(x_flat[23]),
        .I5(aclk_0[15]),
        .O(mem_reg_1));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[2].pr[15]_i_10 
       (.I0(w_flat04_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[15]_i_19 [0]),
        .I3(x_flat[22]),
        .I4(aclk_0[21]),
        .I5(x_flat[23]),
        .O(\g_mul[2].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[15]_i_12 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[21]),
        .I4(aclk_0[20]),
        .I5(x_flat[22]),
        .O(aclk_14[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[15]_i_13 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[20]),
        .I4(aclk_0[20]),
        .I5(x_flat[21]),
        .O(aclk_14[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[15]_i_14 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[19]),
        .I4(aclk_0[20]),
        .I5(x_flat[20]),
        .O(aclk_14[1]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[15]_i_15 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[18]),
        .I4(aclk_0[20]),
        .I5(x_flat[19]),
        .O(aclk_14[0]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[2].pr[15]_i_25 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[16]),
        .I4(aclk_0[20]),
        .I5(x_flat[17]),
        .O(aclk_13));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[15]_i_28 
       (.I0(\g_mul[2].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[6]),
        .O(aclk_0[20]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[15]_i_30 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .O(aclk_0[21]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[2].pr[15]_i_31 
       (.I0(\g_mul[2].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[4]),
        .I3(x_flat[23]),
        .I4(aclk_0[19]),
        .I5(x_flat[22]),
        .O(aclk_12));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[2].pr[15]_i_34 
       (.I0(aclk_0[17]),
        .I1(x_flat[21]),
        .I2(x_flat[22]),
        .I3(aclk_0[19]),
        .I4(x_flat[23]),
        .I5(aclk_0[18]),
        .O(mem_reg_2));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[2].pr[15]_i_9 
       (.I0(\g_mul[2].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[7]),
        .I3(x_flat[22]),
        .I4(aclk_0[20]),
        .I5(x_flat[23]),
        .O(\g_mul[2].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[2].pr[2]_i_15 
       (.I0(\g_mul[2].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[0]),
        .I3(x_flat[17]),
        .I4(aclk_0[15]),
        .I5(x_flat[16]),
        .O(aclk_9));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[2]_i_30 
       (.I0(\g_mul[2].pr[3]_i_15 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .O(aclk_0[16]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[2]_i_38 
       (.I0(\g_mul[2].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[1]),
        .O(aclk_0[15]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[2]_i_39 
       (.I0(\g_mul[2].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[0]),
        .O(aclk_0[14]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[2].pr[2]_i_7 
       (.I0(\g_mul[2].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[1]),
        .I3(x_flat[17]),
        .I4(aclk_0[16]),
        .I5(x_flat[16]),
        .O(aclk_35[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[2].pr[2]_i_8 
       (.I0(\g_mul[2].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[0]),
        .I3(x_flat[17]),
        .O(aclk_35[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[2].pr[3]_i_16 
       (.I0(\g_mul[2].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[3]),
        .I3(x_flat[17]),
        .I4(aclk_0[18]),
        .I5(x_flat[16]),
        .O(aclk_11));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[3]_i_27 
       (.I0(\g_mul[2].pr[15]_i_33 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .O(aclk_0[19]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[3]_i_34 
       (.I0(\g_mul[2].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[4]),
        .O(aclk_0[18]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[2].pr[3]_i_35 
       (.I0(\g_mul[2].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[3]),
        .O(aclk_0[17]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[2].pr[3]_i_8 
       (.I0(\g_mul[2].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[4]),
        .I3(x_flat[17]),
        .I4(aclk_0[19]),
        .I5(x_flat[16]),
        .O(aclk_36[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[2].pr[3]_i_9 
       (.I0(\g_mul[2].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[3]),
        .I3(x_flat[17]),
        .O(aclk_36[0]));
  CARRY8 \g_mul[2].pr_reg[15]_i_2 
       (.CI(\g_mul[2].pr_reg[15] ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[2].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[2].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[2].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[2].pr[15]_i_10_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[2].pr[15]_i_10_n_0 }));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[11]_i_19 
       (.I0(\g_mul[3].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[1]),
        .I3(x_flat[31]),
        .I4(aclk_0[23]),
        .I5(x_flat[30]),
        .O(aclk_17));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[3].pr[11]_i_22 
       (.I0(w_flat[24]),
        .I1(x_flat[29]),
        .I2(x_flat[30]),
        .I3(aclk_0[23]),
        .I4(x_flat[31]),
        .I5(aclk_0[22]),
        .O(mem_reg_3));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[11]_i_23 
       (.I0(\g_mul[3].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[0]),
        .O(w_flat[24]));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[3].pr[15]_i_10 
       (.I0(w_flat06_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[15]_i_19 [0]),
        .I3(x_flat[30]),
        .I4(aclk_0[27]),
        .I5(x_flat[31]),
        .O(\g_mul[3].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[15]_i_12 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[29]),
        .I4(aclk_0[26]),
        .I5(x_flat[30]),
        .O(aclk_22[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[15]_i_13 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[28]),
        .I4(aclk_0[26]),
        .I5(x_flat[29]),
        .O(aclk_22[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[15]_i_14 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[27]),
        .I4(aclk_0[26]),
        .I5(x_flat[28]),
        .O(aclk_22[1]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[15]_i_15 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[26]),
        .I4(aclk_0[26]),
        .I5(x_flat[27]),
        .O(aclk_22[0]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[3].pr[15]_i_25 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[24]),
        .I4(aclk_0[26]),
        .I5(x_flat[25]),
        .O(aclk_21));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[15]_i_27 
       (.I0(\g_mul[3].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[6]),
        .O(aclk_0[26]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[15]_i_28 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .O(aclk_0[27]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[3].pr[15]_i_29 
       (.I0(\g_mul[3].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[4]),
        .I3(x_flat[31]),
        .I4(aclk_0[25]),
        .I5(x_flat[30]),
        .O(aclk_20));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[3].pr[15]_i_32 
       (.I0(w_flat[27]),
        .I1(x_flat[29]),
        .I2(x_flat[30]),
        .I3(aclk_0[25]),
        .I4(x_flat[31]),
        .I5(aclk_0[24]),
        .O(mem_reg_4));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[15]_i_33 
       (.I0(\g_mul[3].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[3]),
        .O(w_flat[27]));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[3].pr[15]_i_9 
       (.I0(\g_mul[3].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[7]),
        .I3(x_flat[30]),
        .I4(aclk_0[26]),
        .I5(x_flat[31]),
        .O(\g_mul[3].pr[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h656AAAAA)) 
    \g_mul[3].pr[2]_i_14 
       (.I0(aclk_16[1]),
        .I1(\g_mul[3].pr_reg[2] [0]),
        .I2(mode_sel),
        .I3(w_flat06_out[0]),
        .I4(x_flat[26]),
        .O(aclk_15[1]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[3].pr[2]_i_15 
       (.I0(\g_mul[3].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[0]),
        .I3(x_flat[25]),
        .I4(aclk_0[22]),
        .I5(x_flat[24]),
        .O(aclk_15[0]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[2]_i_30 
       (.I0(\g_mul[3].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .O(aclk_0[23]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[2]_i_38 
       (.I0(\g_mul[3].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[1]),
        .O(aclk_0[22]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[3].pr[2]_i_7 
       (.I0(\g_mul[3].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[1]),
        .I3(x_flat[25]),
        .I4(aclk_0[23]),
        .I5(x_flat[24]),
        .O(aclk_16[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[3].pr[2]_i_8 
       (.I0(\g_mul[3].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[0]),
        .I3(x_flat[25]),
        .O(aclk_16[0]));
  LUT5 #(
    .INIT(32'h656AAAAA)) 
    \g_mul[3].pr[3]_i_15 
       (.I0(aclk_19[1]),
        .I1(\g_mul[3].pr[15]_i_32_0 [1]),
        .I2(mode_sel),
        .I3(w_flat06_out[3]),
        .I4(x_flat[26]),
        .O(aclk_18[1]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[3].pr[3]_i_16 
       (.I0(\g_mul[3].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[3]),
        .I3(x_flat[25]),
        .I4(aclk_0[24]),
        .I5(x_flat[24]),
        .O(aclk_18[0]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[3]_i_27 
       (.I0(\g_mul[3].pr[15]_i_31 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .O(aclk_0[25]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[3].pr[3]_i_34 
       (.I0(\g_mul[3].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[4]),
        .O(aclk_0[24]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[3].pr[3]_i_8 
       (.I0(\g_mul[3].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[4]),
        .I3(x_flat[25]),
        .I4(aclk_0[25]),
        .I5(x_flat[24]),
        .O(aclk_19[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[3].pr[3]_i_9 
       (.I0(\g_mul[3].pr[15]_i_32_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[3]),
        .I3(x_flat[25]),
        .O(aclk_19[0]));
  CARRY8 \g_mul[3].pr_reg[15]_i_2 
       (.CI(\g_mul[3].pr_reg[15] ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[3].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[3].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[3].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[3].pr[15]_i_10_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[3].pr[15]_i_10_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[4].pr[11]_i_10 
       (.I0(\g_mul[4].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_8 ),
        .I2(O[4]),
        .I3(O[5]),
        .I4(\g_mul[4].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[4].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[4].pr[11]_i_11 
       (.I0(\g_mul[4].pr[11]_i_3_n_0 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_8 ),
        .I2(O[4]),
        .I3(\g_mul[4].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[4].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[4].pr[11]_i_12 
       (.I0(O[3]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[4].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[4].pr[11]_i_4_n_0 ),
        .O(\g_mul[4].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[4].pr[11]_i_13 
       (.I0(O[2]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[4].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[4].pr[11]_i_5_n_0 ),
        .O(\g_mul[4].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[4].pr[11]_i_14 
       (.I0(O[1]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[4].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[4].pr[11]_i_6_n_0 ),
        .O(\g_mul[4].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[4].pr[11]_i_15 
       (.I0(O[0]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[4].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[4].pr[11]_i_7_n_0 ),
        .O(\g_mul[4].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair39" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[4].pr[11]_i_16 
       (.I0(\g_mul[4].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[4].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[4].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[4].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[4].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[4].pr[11]_i_17 
       (.I0(\g_mul[4].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[4].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[4].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[4].pr[11]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[11]_i_19 
       (.I0(\g_mul[4].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat08_out[1]),
        .I3(A[7]),
        .I4(aclk_0[30]),
        .I5(A[6]),
        .O(\g_mul[4].pr[11]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[4].pr[11]_i_2 
       (.I0(O[4]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[4].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[4].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[4].pr[11]_i_20 
       (.I0(aclk_0[30]),
        .I1(A[5]),
        .I2(aclk_0[29]),
        .I3(A[6]),
        .I4(aclk_0[28]),
        .I5(A[7]),
        .O(\g_mul[4].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[4].pr[11]_i_22 
       (.I0(aclk_0[28]),
        .I1(A[5]),
        .I2(A[6]),
        .I3(aclk_0[30]),
        .I4(A[7]),
        .I5(aclk_0[29]),
        .O(\g_mul[4].pr[11]_i_22_n_0 ));
  (* HLUTNM = "lutpair7" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[4].pr[11]_i_3 
       (.I0(O[3]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[4].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[4].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair6" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[4].pr[11]_i_4 
       (.I0(O[2]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[4].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[4].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair5" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[4].pr[11]_i_5 
       (.I0(O[1]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[4].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[4].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair4" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[4].pr[11]_i_6 
       (.I0(O[0]),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[4].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[4].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[4].pr[11]_i_7 
       (.I0(\g_mul[4].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[4].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[4].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[4].pr[11]_i_8 
       (.I0(\g_mul[4].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[4].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[4].pr[11]_i_9 
       (.I0(\g_mul[4].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[4].pr[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[4].pr[15]_i_10 
       (.I0(w_flat08_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_19 [4]),
        .I3(A[6]),
        .I4(aclk_0[35]),
        .I5(A[7]),
        .O(\g_mul[4].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[15]_i_12 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[5]),
        .I4(aclk_0[34]),
        .I5(A[6]),
        .O(aclk_24[4]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[15]_i_13 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[4]),
        .I4(aclk_0[34]),
        .I5(A[5]),
        .O(aclk_24[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[15]_i_14 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[3]),
        .I4(aclk_0[34]),
        .I5(A[4]),
        .O(aclk_24[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[15]_i_15 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[2]),
        .I4(aclk_0[34]),
        .I5(A[3]),
        .O(aclk_24[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[4].pr[15]_i_17 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[1]),
        .O(aclk_24[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[4].pr[15]_i_24 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[1]),
        .I4(aclk_0[34]),
        .I5(A[2]),
        .O(aclk_23[1]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[4].pr[15]_i_25 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[0]),
        .I4(aclk_0[34]),
        .I5(A[1]),
        .O(aclk_23[0]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[15]_i_27 
       (.I0(\g_mul[4].pr[15]_i_19 [4]),
        .I1(mode_sel),
        .I2(w_flat08_out[6]),
        .O(aclk_0[34]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[15]_i_28 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .O(aclk_0[35]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[4].pr[15]_i_29 
       (.I0(\g_mul[4].pr[15]_i_19 [3]),
        .I1(mode_sel),
        .I2(w_flat08_out[4]),
        .I3(A[7]),
        .I4(aclk_0[33]),
        .I5(A[6]),
        .O(\g_mul[4].pr[15]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[4].pr[15]_i_3 
       (.I0(\g_mul[4].pr_reg[15]_i_11_n_14 ),
        .I1(O[6]),
        .O(\g_mul[4].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[4].pr[15]_i_30 
       (.I0(aclk_0[33]),
        .I1(A[5]),
        .I2(aclk_0[32]),
        .I3(A[6]),
        .I4(aclk_0[31]),
        .I5(A[7]),
        .O(\g_mul[4].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[4].pr[15]_i_32 
       (.I0(aclk_0[31]),
        .I1(A[5]),
        .I2(A[6]),
        .I3(aclk_0[33]),
        .I4(A[7]),
        .I5(aclk_0[32]),
        .O(\g_mul[4].pr[15]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[4].pr[15]_i_4 
       (.I0(\g_mul[4].pr_reg[15]_i_11_n_15 ),
        .I1(O[5]),
        .O(\g_mul[4].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[4].pr[15]_i_5 
       (.I0(\g_mul[4].pr_reg[15]_i_11_n_6 ),
        .I1(O[7]),
        .I2(\g_mul[4].pr_reg[15]_i_2_n_15 ),
        .O(\g_mul[4].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[4].pr[15]_i_6 
       (.I0(\g_mul[4].pr_reg[15]_i_11_n_14 ),
        .I1(O[6]),
        .I2(O[7]),
        .I3(\g_mul[4].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[4].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[4].pr[15]_i_7 
       (.I0(\g_mul[4].pr_reg[15]_i_11_n_15 ),
        .I1(O[5]),
        .I2(O[6]),
        .I3(\g_mul[4].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[4].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[4].pr[15]_i_9 
       (.I0(\g_mul[4].pr[15]_i_19 [5]),
        .I1(mode_sel),
        .I2(w_flat08_out[7]),
        .I3(A[6]),
        .I4(aclk_0[34]),
        .I5(A[7]),
        .O(\g_mul[4].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[2]_i_10 
       (.I0(\g_mul[4].pr[2]_i_29_n_0 ),
        .I1(\g_mul[4].pr[2]_i_30_n_0 ),
        .I2(\g_mul[4].pr[2]_i_31_n_0 ),
        .I3(\g_mul[4].pr[2]_i_32_n_0 ),
        .I4(\g_mul[4].pr[2]_i_33_n_0 ),
        .I5(\g_mul[4].pr[2]_i_34_n_0 ),
        .O(\g_mul[4].pr[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[2]_i_11 
       (.I0(\g_mul[4].pr[2]_i_35_n_0 ),
        .I1(\g_mul[4].pr[2]_i_36_n_0 ),
        .I2(\g_mul[4].pr[2]_i_37_n_0 ),
        .I3(\g_mul[4].pr[2]_i_30_n_0 ),
        .I4(\g_mul[4].pr[2]_i_31_n_0 ),
        .I5(\g_mul[4].pr[2]_i_29_n_0 ),
        .O(\g_mul[4].pr[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[2]_i_12 
       (.I0(mem_reg_5),
        .I1(\g_mul[4].pr[2]_i_39_n_0 ),
        .I2(\g_mul[4].pr[2]_i_40_n_0 ),
        .I3(\g_mul[4].pr[2]_i_36_n_0 ),
        .I4(\g_mul[4].pr[2]_i_37_n_0 ),
        .I5(\g_mul[4].pr[2]_i_35_n_0 ),
        .O(\g_mul[4].pr[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[4].pr[2]_i_15 
       (.I0(\g_mul[4].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat08_out[0]),
        .I3(A[1]),
        .I4(aclk_0[29]),
        .I5(A[0]),
        .O(\g_mul[4].pr[2]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_17 
       (.I0(\g_mul[4].pr[11]_i_21 ),
        .I1(mode_sel),
        .I2(w_flat08_out[2]),
        .O(aclk_0[30]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_19 
       (.I0(\g_mul[4].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat08_out[1]),
        .O(aclk_0[29]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[2]_i_2 
       (.I0(aclk_0[30]),
        .I1(A[4]),
        .I2(aclk_0[29]),
        .I3(A[5]),
        .I4(aclk_0[28]),
        .I5(A[6]),
        .O(\g_mul[4].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_21 
       (.I0(\g_mul[4].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat08_out[0]),
        .O(aclk_0[28]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_27 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[30]),
        .O(\g_mul[4].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_29 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[28]),
        .O(\g_mul[4].pr[2]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[2]_i_3 
       (.I0(aclk_0[30]),
        .I1(A[3]),
        .I2(aclk_0[29]),
        .I3(A[4]),
        .I4(aclk_0[28]),
        .I5(A[5]),
        .O(\g_mul[4].pr[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_30 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[29]),
        .O(\g_mul[4].pr[2]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_31 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[30]),
        .O(\g_mul[4].pr[2]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_32 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[29]),
        .O(\g_mul[4].pr[2]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_33 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[30]),
        .O(\g_mul[4].pr[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_34 
       (.I0(\g_mul[4].pr[3]_i_11_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[5]),
        .I3(aclk_0[28]),
        .O(\g_mul[4].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_35 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[28]),
        .O(\g_mul[4].pr[2]_i_35_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_36 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[29]),
        .O(\g_mul[4].pr[2]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_37 
       (.I0(\g_mul[4].pr[3]_i_13_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[1]),
        .I3(aclk_0[30]),
        .O(\g_mul[4].pr[2]_i_37_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_38 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[28]),
        .O(mem_reg_5));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_39 
       (.I0(\g_mul[4].pr[3]_i_13_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[1]),
        .I3(aclk_0[29]),
        .O(\g_mul[4].pr[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[2]_i_4 
       (.I0(aclk_0[30]),
        .I1(A[2]),
        .I2(aclk_0[29]),
        .I3(A[3]),
        .I4(aclk_0[28]),
        .I5(A[4]),
        .O(\g_mul[4].pr[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[2]_i_40 
       (.I0(\g_mul[4].pr[3]_i_13_2 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[0]),
        .I3(aclk_0[30]),
        .O(\g_mul[4].pr[2]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[2]_i_5 
       (.I0(aclk_0[30]),
        .I1(A[1]),
        .I2(aclk_0[29]),
        .I3(A[2]),
        .I4(aclk_0[28]),
        .I5(A[3]),
        .O(\g_mul[4].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[4].pr[2]_i_6 
       (.I0(aclk_0[29]),
        .I1(A[2]),
        .I2(aclk_0[30]),
        .I3(A[1]),
        .I4(A[3]),
        .I5(aclk_0[28]),
        .O(\g_mul[4].pr[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[4].pr[2]_i_7 
       (.I0(\g_mul[4].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat08_out[1]),
        .I3(A[1]),
        .I4(aclk_0[30]),
        .I5(A[0]),
        .O(\g_mul[4].pr[2]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[4].pr[2]_i_8 
       (.I0(\g_mul[4].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat08_out[0]),
        .I3(A[1]),
        .O(\g_mul[4].pr[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[4].pr[2]_i_9 
       (.I0(\g_mul[4].pr[2]_i_2_n_0 ),
        .I1(aclk_0[29]),
        .I2(A[6]),
        .I3(\g_mul[4].pr[2]_i_27_n_0 ),
        .I4(A[7]),
        .I5(aclk_0[28]),
        .O(\g_mul[4].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[4].pr[3]_i_1 
       (.I0(\g_mul[4].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[4].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[4].pr[15]_i_7_0 [3]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[4].pr[3]_i_10 
       (.I0(\g_mul[4].pr[3]_i_3_n_0 ),
        .I1(aclk_0[32]),
        .I2(A[6]),
        .I3(\g_mul[4].pr[3]_i_21_n_0 ),
        .I4(A[7]),
        .I5(aclk_0[31]),
        .O(\g_mul[4].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[3]_i_11 
       (.I0(\g_mul[4].pr[3]_i_22_n_0 ),
        .I1(\g_mul[4].pr[3]_i_23_n_0 ),
        .I2(\g_mul[4].pr[3]_i_24_n_0 ),
        .I3(\g_mul[4].pr[3]_i_25_n_0 ),
        .I4(\g_mul[4].pr[3]_i_26_n_0 ),
        .I5(\g_mul[4].pr[3]_i_27_n_0 ),
        .O(\g_mul[4].pr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[3]_i_12 
       (.I0(\g_mul[4].pr[3]_i_28_n_0 ),
        .I1(\g_mul[4].pr[3]_i_29_n_0 ),
        .I2(\g_mul[4].pr[3]_i_30_n_0 ),
        .I3(\g_mul[4].pr[3]_i_23_n_0 ),
        .I4(\g_mul[4].pr[3]_i_24_n_0 ),
        .I5(\g_mul[4].pr[3]_i_22_n_0 ),
        .O(\g_mul[4].pr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[4].pr[3]_i_13 
       (.I0(mem_reg_6),
        .I1(\g_mul[4].pr[3]_i_32_n_0 ),
        .I2(\g_mul[4].pr[3]_i_33_n_0 ),
        .I3(\g_mul[4].pr[3]_i_29_n_0 ),
        .I4(\g_mul[4].pr[3]_i_30_n_0 ),
        .I5(\g_mul[4].pr[3]_i_28_n_0 ),
        .O(\g_mul[4].pr[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[4].pr[3]_i_16 
       (.I0(\g_mul[4].pr[15]_i_19 [2]),
        .I1(mode_sel),
        .I2(w_flat08_out[3]),
        .I3(A[1]),
        .I4(aclk_0[32]),
        .I5(A[0]),
        .O(\g_mul[4].pr[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[3]_i_18 
       (.I0(\g_mul[4].pr[15]_i_31 ),
        .I1(mode_sel),
        .I2(w_flat08_out[5]),
        .O(aclk_0[33]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[3]_i_19 
       (.I0(\g_mul[4].pr[15]_i_19 [3]),
        .I1(mode_sel),
        .I2(w_flat08_out[4]),
        .O(aclk_0[32]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[3]_i_20 
       (.I0(\g_mul[4].pr[15]_i_19 [2]),
        .I1(mode_sel),
        .I2(w_flat08_out[3]),
        .O(aclk_0[31]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_21 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[33]),
        .O(\g_mul[4].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_22 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[31]),
        .O(\g_mul[4].pr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_23 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[32]),
        .O(\g_mul[4].pr[3]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_24 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[33]),
        .O(\g_mul[4].pr[3]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_25 
       (.I0(\g_mul[4].pr[3]_i_11_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[4]),
        .I3(aclk_0[32]),
        .O(\g_mul[4].pr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_26 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[33]),
        .O(\g_mul[4].pr[3]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_27 
       (.I0(\g_mul[4].pr[3]_i_11_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[5]),
        .I3(aclk_0[31]),
        .O(\g_mul[4].pr[3]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_28 
       (.I0(\g_mul[4].pr[3]_i_13_0 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[3]),
        .I3(aclk_0[31]),
        .O(\g_mul[4].pr[3]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_29 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[32]),
        .O(\g_mul[4].pr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[3]_i_3 
       (.I0(aclk_0[33]),
        .I1(A[4]),
        .I2(aclk_0[32]),
        .I3(A[5]),
        .I4(aclk_0[31]),
        .I5(A[6]),
        .O(\g_mul[4].pr[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_30 
       (.I0(\g_mul[4].pr[3]_i_13_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[1]),
        .I3(aclk_0[33]),
        .O(\g_mul[4].pr[3]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_31 
       (.I0(\g_mul[4].pr[3]_i_14 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[2]),
        .I3(aclk_0[31]),
        .O(mem_reg_6));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_32 
       (.I0(\g_mul[4].pr[3]_i_13_1 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[1]),
        .I3(aclk_0[32]),
        .O(\g_mul[4].pr[3]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h1DFF)) 
    \g_mul[4].pr[3]_i_33 
       (.I0(\g_mul[4].pr[3]_i_13_2 ),
        .I1(mode_sel),
        .I2(DOUTADOUT[0]),
        .I3(aclk_0[33]),
        .O(\g_mul[4].pr[3]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[3]_i_4 
       (.I0(aclk_0[33]),
        .I1(A[3]),
        .I2(aclk_0[32]),
        .I3(A[4]),
        .I4(aclk_0[31]),
        .I5(A[5]),
        .O(\g_mul[4].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[3]_i_5 
       (.I0(aclk_0[33]),
        .I1(A[2]),
        .I2(aclk_0[32]),
        .I3(A[3]),
        .I4(aclk_0[31]),
        .I5(A[4]),
        .O(\g_mul[4].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[4].pr[3]_i_6 
       (.I0(aclk_0[33]),
        .I1(A[1]),
        .I2(aclk_0[32]),
        .I3(A[2]),
        .I4(aclk_0[31]),
        .I5(A[3]),
        .O(\g_mul[4].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[4].pr[3]_i_7 
       (.I0(aclk_0[32]),
        .I1(A[2]),
        .I2(aclk_0[33]),
        .I3(A[1]),
        .I4(A[3]),
        .I5(aclk_0[31]),
        .O(\g_mul[4].pr[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[4].pr[3]_i_8 
       (.I0(\g_mul[4].pr[15]_i_19 [3]),
        .I1(mode_sel),
        .I2(w_flat08_out[4]),
        .I3(A[1]),
        .I4(aclk_0[33]),
        .I5(A[0]),
        .O(\g_mul[4].pr[3]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[4].pr[3]_i_9 
       (.I0(\g_mul[4].pr[15]_i_19 [2]),
        .I1(mode_sel),
        .I2(w_flat08_out[3]),
        .I3(A[1]),
        .O(\g_mul[4].pr[3]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[4].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[4].pr_reg[11]_i_1_n_0 ,\g_mul[4].pr_reg[11]_i_1_n_1 ,\g_mul[4].pr_reg[11]_i_1_n_2 ,\g_mul[4].pr_reg[11]_i_1_n_3 ,\g_mul[4].pr_reg[11]_i_1_n_4 ,\g_mul[4].pr_reg[11]_i_1_n_5 ,\g_mul[4].pr_reg[11]_i_1_n_6 ,\g_mul[4].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[4].pr[11]_i_2_n_0 ,\g_mul[4].pr[11]_i_3_n_0 ,\g_mul[4].pr[11]_i_4_n_0 ,\g_mul[4].pr[11]_i_5_n_0 ,\g_mul[4].pr[11]_i_6_n_0 ,\g_mul[4].pr[11]_i_7_n_0 ,\g_mul[4].pr[11]_i_8_n_0 ,\g_mul[4].pr[11]_i_9_n_0 }),
        .O(\g_mul[4].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[4].pr[11]_i_10_n_0 ,\g_mul[4].pr[11]_i_11_n_0 ,\g_mul[4].pr[11]_i_12_n_0 ,\g_mul[4].pr[11]_i_13_n_0 ,\g_mul[4].pr[11]_i_14_n_0 ,\g_mul[4].pr[11]_i_15_n_0 ,\g_mul[4].pr[11]_i_16_n_0 ,\g_mul[4].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[4].pr_reg[11]_i_18 
       (.CI(\g_mul[4].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[4].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[4].pr_reg[11]_i_18_n_6 ,\g_mul[4].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr[11]_i_19_n_0 ,\g_mul[4].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[4].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[4].pr_reg[11]_i_18_n_14 ,\g_mul[4].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr[11]_i_4_0 ,\g_mul[4].pr[11]_i_22_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[4].pr_reg[15]_i_1 
       (.CI(\g_mul[4].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[4].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[4].pr_reg[15]_i_1_n_5 ,\g_mul[4].pr_reg[15]_i_1_n_6 ,\g_mul[4].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr_reg[15]_i_2_n_15 ,\g_mul[4].pr[15]_i_3_n_0 ,\g_mul[4].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[4].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[4].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr_reg[15]_i_2_n_14 ,\g_mul[4].pr[15]_i_5_n_0 ,\g_mul[4].pr[15]_i_6_n_0 ,\g_mul[4].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[4].pr_reg[15]_i_11 
       (.CI(\g_mul[4].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[4].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[4].pr_reg[15]_i_11_n_6 ,\g_mul[4].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr[15]_i_29_n_0 ,\g_mul[4].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[4].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[4].pr_reg[15]_i_11_n_14 ,\g_mul[4].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr[11]_i_10_0 ,\g_mul[4].pr[15]_i_32_n_0 }));
  CARRY8 \g_mul[4].pr_reg[15]_i_2 
       (.CI(CO),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[4].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[4].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[4].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[4].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[4].pr_reg[15]_i_2_n_14 ,\g_mul[4].pr_reg[15]_i_2_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[4].pr[15]_i_10_n_0 }));
  CARRY8 \g_mul[4].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[4].pr_reg[2]_i_1_n_0 ,\g_mul[4].pr_reg[2]_i_1_n_1 ,\g_mul[4].pr_reg[2]_i_1_n_2 ,\g_mul[4].pr_reg[2]_i_1_n_3 ,\g_mul[4].pr_reg[2]_i_1_n_4 ,\g_mul[4].pr_reg[2]_i_1_n_5 ,\g_mul[4].pr_reg[2]_i_1_n_6 ,\g_mul[4].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[4].pr[2]_i_2_n_0 ,\g_mul[4].pr[2]_i_3_n_0 ,\g_mul[4].pr[2]_i_4_n_0 ,\g_mul[4].pr[2]_i_5_n_0 ,\g_mul[4].pr[2]_i_6_n_0 ,\g_mul[4].pr[2]_i_7_n_0 ,\g_mul[4].pr[2]_i_8_n_0 ,1'b0}),
        .O({\g_mul[4].pr_reg[2]_i_1_n_8 ,\g_mul[4].pr_reg[2]_i_1_n_9 ,\g_mul[4].pr_reg[2]_i_1_n_10 ,\g_mul[4].pr_reg[2]_i_1_n_11 ,\g_mul[4].pr_reg[2]_i_1_n_12 ,\g_mul[4].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[4].pr[2]_i_9_n_0 ,\g_mul[4].pr[2]_i_10_n_0 ,\g_mul[4].pr[2]_i_11_n_0 ,\g_mul[4].pr[2]_i_12_n_0 ,\g_mul[4].pr_reg[2] [2:1],\g_mul[4].pr[2]_i_15_n_0 ,\g_mul[4].pr_reg[2] [0]}));
  CARRY8 \g_mul[4].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[4].pr_reg[3]_i_2_n_0 ,\g_mul[4].pr_reg[3]_i_2_n_1 ,\g_mul[4].pr_reg[3]_i_2_n_2 ,\g_mul[4].pr_reg[3]_i_2_n_3 ,\g_mul[4].pr_reg[3]_i_2_n_4 ,\g_mul[4].pr_reg[3]_i_2_n_5 ,\g_mul[4].pr_reg[3]_i_2_n_6 ,\g_mul[4].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[4].pr[3]_i_3_n_0 ,\g_mul[4].pr[3]_i_4_n_0 ,\g_mul[4].pr[3]_i_5_n_0 ,\g_mul[4].pr[3]_i_6_n_0 ,\g_mul[4].pr[3]_i_7_n_0 ,\g_mul[4].pr[3]_i_8_n_0 ,\g_mul[4].pr[3]_i_9_n_0 ,1'b0}),
        .O({\g_mul[4].pr_reg[3]_i_2_n_8 ,\g_mul[4].pr_reg[3]_i_2_n_9 ,\g_mul[4].pr_reg[3]_i_2_n_10 ,\g_mul[4].pr_reg[3]_i_2_n_11 ,\g_mul[4].pr_reg[3]_i_2_n_12 ,\g_mul[4].pr_reg[3]_i_2_n_13 ,\g_mul[4].pr_reg[3]_i_2_n_14 ,\g_mul[4].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[4].pr[3]_i_10_n_0 ,\g_mul[4].pr[3]_i_11_n_0 ,\g_mul[4].pr[3]_i_12_n_0 ,\g_mul[4].pr[3]_i_13_n_0 ,\g_mul[4].pr_reg[3] [2:1],\g_mul[4].pr[3]_i_16_n_0 ,\g_mul[4].pr_reg[3] [0]}));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[5].pr[11]_i_10 
       (.I0(\g_mul[5].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[5].pr_reg[15] [4]),
        .I3(\g_mul[5].pr_reg[15] [5]),
        .I4(\g_mul[5].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[5].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[5].pr[11]_i_11 
       (.I0(\g_mul[5].pr[11]_i_3_n_0 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[5].pr_reg[15] [4]),
        .I3(\g_mul[5].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[5].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[5].pr[11]_i_12 
       (.I0(\g_mul[5].pr_reg[15] [3]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[5].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[5].pr[11]_i_4_n_0 ),
        .O(\g_mul[5].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[5].pr[11]_i_13 
       (.I0(\g_mul[5].pr_reg[15] [2]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[5].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[5].pr[11]_i_5_n_0 ),
        .O(\g_mul[5].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[5].pr[11]_i_14 
       (.I0(\g_mul[5].pr_reg[15] [1]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[5].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[5].pr[11]_i_6_n_0 ),
        .O(\g_mul[5].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[5].pr[11]_i_15 
       (.I0(\g_mul[5].pr_reg[15] [0]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[5].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[5].pr[11]_i_7_n_0 ),
        .O(\g_mul[5].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair42" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[5].pr[11]_i_16 
       (.I0(\g_mul[5].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[5].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[5].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[5].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[5].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[5].pr[11]_i_17 
       (.I0(\g_mul[5].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[5].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[5].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[5].pr[11]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[11]_i_19 
       (.I0(\g_mul[5].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[1]),
        .I3(\g_mul[5].pr_reg[2]_4 ),
        .I4(aclk_0[38]),
        .I5(\g_mul[5].pr_reg[2]_3 ),
        .O(\g_mul[5].pr[11]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[5].pr[11]_i_2 
       (.I0(\g_mul[5].pr_reg[15] [4]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[5].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[5].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[5].pr[11]_i_20 
       (.I0(aclk_0[38]),
        .I1(\g_mul[5].pr_reg[2]_2 ),
        .I2(aclk_0[37]),
        .I3(\g_mul[5].pr_reg[2]_3 ),
        .I4(aclk_0[36]),
        .I5(\g_mul[5].pr_reg[2]_4 ),
        .O(\g_mul[5].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[5].pr[11]_i_22 
       (.I0(aclk_0[36]),
        .I1(\g_mul[5].pr_reg[2]_2 ),
        .I2(\g_mul[5].pr_reg[2]_3 ),
        .I3(aclk_0[38]),
        .I4(\g_mul[5].pr_reg[2]_4 ),
        .I5(aclk_0[37]),
        .O(\g_mul[5].pr[11]_i_22_n_0 ));
  (* HLUTNM = "lutpair19" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[5].pr[11]_i_3 
       (.I0(\g_mul[5].pr_reg[15] [3]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[5].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[5].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair18" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[5].pr[11]_i_4 
       (.I0(\g_mul[5].pr_reg[15] [2]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[5].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[5].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair17" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[5].pr[11]_i_5 
       (.I0(\g_mul[5].pr_reg[15] [1]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[5].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[5].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair16" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[5].pr[11]_i_6 
       (.I0(\g_mul[5].pr_reg[15] [0]),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[5].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[5].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[5].pr[11]_i_7 
       (.I0(\g_mul[5].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[5].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[5].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[5].pr[11]_i_8 
       (.I0(\g_mul[5].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[5].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[5].pr[11]_i_9 
       (.I0(\g_mul[5].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[5].pr[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[5].pr[15]_i_10 
       (.I0(w_flat010_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[15]_i_19 [0]),
        .I3(\g_mul[5].pr_reg[2]_3 ),
        .I4(aclk_0[43]),
        .I5(\g_mul[5].pr_reg[2]_4 ),
        .O(\g_mul[5].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[15]_i_12 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_2 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_3 ),
        .O(aclk_26[4]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[15]_i_13 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_7 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_2 ),
        .O(aclk_26[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[15]_i_14 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_6 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_7 ),
        .O(aclk_26[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[15]_i_15 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_5 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_6 ),
        .O(aclk_26[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[5].pr[15]_i_17 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .O(aclk_26[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[5].pr[15]_i_24 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_5 ),
        .O(aclk_25[1]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[5].pr[15]_i_25 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_1 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_0 ),
        .O(aclk_25[0]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[15]_i_27 
       (.I0(\g_mul[5].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[6]),
        .O(aclk_0[42]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[15]_i_28 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .O(aclk_0[43]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[5].pr[15]_i_29 
       (.I0(\g_mul[5].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[4]),
        .I3(\g_mul[5].pr_reg[2]_4 ),
        .I4(aclk_0[41]),
        .I5(\g_mul[5].pr_reg[2]_3 ),
        .O(\g_mul[5].pr[15]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[5].pr[15]_i_3 
       (.I0(\g_mul[5].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[5].pr_reg[15] [6]),
        .O(\g_mul[5].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[5].pr[15]_i_30 
       (.I0(aclk_0[41]),
        .I1(\g_mul[5].pr_reg[2]_2 ),
        .I2(aclk_0[40]),
        .I3(\g_mul[5].pr_reg[2]_3 ),
        .I4(aclk_0[39]),
        .I5(\g_mul[5].pr_reg[2]_4 ),
        .O(\g_mul[5].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[5].pr[15]_i_32 
       (.I0(aclk_0[39]),
        .I1(\g_mul[5].pr_reg[2]_2 ),
        .I2(\g_mul[5].pr_reg[2]_3 ),
        .I3(aclk_0[41]),
        .I4(\g_mul[5].pr_reg[2]_4 ),
        .I5(aclk_0[40]),
        .O(\g_mul[5].pr[15]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[5].pr[15]_i_4 
       (.I0(\g_mul[5].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[5].pr_reg[15] [5]),
        .O(\g_mul[5].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[5].pr[15]_i_5 
       (.I0(\g_mul[5].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[5].pr_reg[15] [7]),
        .I2(\g_mul[5].pr_reg[15]_i_2_n_15 ),
        .O(\g_mul[5].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[5].pr[15]_i_6 
       (.I0(\g_mul[5].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[5].pr_reg[15] [6]),
        .I2(\g_mul[5].pr_reg[15] [7]),
        .I3(\g_mul[5].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[5].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[5].pr[15]_i_7 
       (.I0(\g_mul[5].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[5].pr_reg[15] [5]),
        .I2(\g_mul[5].pr_reg[15] [6]),
        .I3(\g_mul[5].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[5].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[5].pr[15]_i_9 
       (.I0(\g_mul[5].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[7]),
        .I3(\g_mul[5].pr_reg[2]_3 ),
        .I4(aclk_0[42]),
        .I5(\g_mul[5].pr_reg[2]_4 ),
        .O(\g_mul[5].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[5].pr[2]_i_15 
       (.I0(\g_mul[5].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[0]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(aclk_0[37]),
        .I5(\g_mul[5].pr_reg[2]_1 ),
        .O(\g_mul[5].pr[2]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_17 
       (.I0(\g_mul[5].pr[3]_i_15 [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[2]),
        .O(aclk_0[38]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_19 
       (.I0(\g_mul[5].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[1]),
        .O(aclk_0[37]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[2]_i_2 
       (.I0(aclk_0[38]),
        .I1(\g_mul[5].pr_reg[2]_7 ),
        .I2(aclk_0[37]),
        .I3(\g_mul[5].pr_reg[2]_2 ),
        .I4(aclk_0[36]),
        .I5(\g_mul[5].pr_reg[2]_3 ),
        .O(\g_mul[5].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_21 
       (.I0(\g_mul[5].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[0]),
        .O(aclk_0[36]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[2]_i_3 
       (.I0(aclk_0[38]),
        .I1(\g_mul[5].pr_reg[2]_6 ),
        .I2(aclk_0[37]),
        .I3(\g_mul[5].pr_reg[2]_7 ),
        .I4(aclk_0[36]),
        .I5(\g_mul[5].pr_reg[2]_2 ),
        .O(\g_mul[5].pr[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[2]_i_4 
       (.I0(aclk_0[38]),
        .I1(\g_mul[5].pr_reg[2]_5 ),
        .I2(aclk_0[37]),
        .I3(\g_mul[5].pr_reg[2]_6 ),
        .I4(aclk_0[36]),
        .I5(\g_mul[5].pr_reg[2]_7 ),
        .O(\g_mul[5].pr[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[2]_i_5 
       (.I0(aclk_0[38]),
        .I1(\g_mul[5].pr_reg[2]_0 ),
        .I2(aclk_0[37]),
        .I3(\g_mul[5].pr_reg[2]_5 ),
        .I4(aclk_0[36]),
        .I5(\g_mul[5].pr_reg[2]_6 ),
        .O(\g_mul[5].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[5].pr[2]_i_6 
       (.I0(aclk_0[37]),
        .I1(\g_mul[5].pr_reg[2]_5 ),
        .I2(aclk_0[38]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(\g_mul[5].pr_reg[2]_6 ),
        .I5(aclk_0[36]),
        .O(\g_mul[5].pr[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[5].pr[2]_i_7 
       (.I0(\g_mul[5].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[1]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(aclk_0[38]),
        .I5(\g_mul[5].pr_reg[2]_1 ),
        .O(\g_mul[5].pr[2]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[5].pr[2]_i_8 
       (.I0(\g_mul[5].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[0]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .O(\g_mul[5].pr[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[5].pr[2]_i_9 
       (.I0(\g_mul[5].pr[2]_i_2_n_0 ),
        .I1(aclk_0[37]),
        .I2(\g_mul[5].pr_reg[2]_3 ),
        .I3(\g_mul[5].pr_reg[2]_9 ),
        .I4(\g_mul[5].pr_reg[2]_4 ),
        .I5(aclk_0[36]),
        .O(\g_mul[5].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[5].pr[3]_i_1 
       (.I0(\g_mul[5].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[5].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[5].pr[15]_i_7_0 [3]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[5].pr[3]_i_10 
       (.I0(\g_mul[5].pr[3]_i_3_n_0 ),
        .I1(aclk_0[40]),
        .I2(\g_mul[5].pr_reg[2]_3 ),
        .I3(\g_mul[5].pr_reg[3]_i_2_0 ),
        .I4(\g_mul[5].pr_reg[2]_4 ),
        .I5(aclk_0[39]),
        .O(\g_mul[5].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[5].pr[3]_i_16 
       (.I0(\g_mul[5].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[3]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(aclk_0[40]),
        .I5(\g_mul[5].pr_reg[2]_1 ),
        .O(\g_mul[5].pr[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[3]_i_18 
       (.I0(\g_mul[5].pr[15]_i_31 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[5]),
        .O(aclk_0[41]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[3]_i_19 
       (.I0(\g_mul[5].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[4]),
        .O(aclk_0[40]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[3]_i_20 
       (.I0(\g_mul[5].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[3]),
        .O(aclk_0[39]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[3]_i_3 
       (.I0(aclk_0[41]),
        .I1(\g_mul[5].pr_reg[2]_7 ),
        .I2(aclk_0[40]),
        .I3(\g_mul[5].pr_reg[2]_2 ),
        .I4(aclk_0[39]),
        .I5(\g_mul[5].pr_reg[2]_3 ),
        .O(\g_mul[5].pr[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[3]_i_4 
       (.I0(aclk_0[41]),
        .I1(\g_mul[5].pr_reg[2]_6 ),
        .I2(aclk_0[40]),
        .I3(\g_mul[5].pr_reg[2]_7 ),
        .I4(aclk_0[39]),
        .I5(\g_mul[5].pr_reg[2]_2 ),
        .O(\g_mul[5].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[3]_i_5 
       (.I0(aclk_0[41]),
        .I1(\g_mul[5].pr_reg[2]_5 ),
        .I2(aclk_0[40]),
        .I3(\g_mul[5].pr_reg[2]_6 ),
        .I4(aclk_0[39]),
        .I5(\g_mul[5].pr_reg[2]_7 ),
        .O(\g_mul[5].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[5].pr[3]_i_6 
       (.I0(aclk_0[41]),
        .I1(\g_mul[5].pr_reg[2]_0 ),
        .I2(aclk_0[40]),
        .I3(\g_mul[5].pr_reg[2]_5 ),
        .I4(aclk_0[39]),
        .I5(\g_mul[5].pr_reg[2]_6 ),
        .O(\g_mul[5].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[5].pr[3]_i_7 
       (.I0(aclk_0[40]),
        .I1(\g_mul[5].pr_reg[2]_5 ),
        .I2(aclk_0[41]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(\g_mul[5].pr_reg[2]_6 ),
        .I5(aclk_0[39]),
        .O(\g_mul[5].pr[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[5].pr[3]_i_8 
       (.I0(\g_mul[5].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat010_out[4]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .I4(aclk_0[41]),
        .I5(\g_mul[5].pr_reg[2]_1 ),
        .O(\g_mul[5].pr[3]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[5].pr[3]_i_9 
       (.I0(\g_mul[5].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat010_out[3]),
        .I3(\g_mul[5].pr_reg[2]_0 ),
        .O(\g_mul[5].pr[3]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[5].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[5].pr_reg[11]_i_1_n_0 ,\g_mul[5].pr_reg[11]_i_1_n_1 ,\g_mul[5].pr_reg[11]_i_1_n_2 ,\g_mul[5].pr_reg[11]_i_1_n_3 ,\g_mul[5].pr_reg[11]_i_1_n_4 ,\g_mul[5].pr_reg[11]_i_1_n_5 ,\g_mul[5].pr_reg[11]_i_1_n_6 ,\g_mul[5].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[5].pr[11]_i_2_n_0 ,\g_mul[5].pr[11]_i_3_n_0 ,\g_mul[5].pr[11]_i_4_n_0 ,\g_mul[5].pr[11]_i_5_n_0 ,\g_mul[5].pr[11]_i_6_n_0 ,\g_mul[5].pr[11]_i_7_n_0 ,\g_mul[5].pr[11]_i_8_n_0 ,\g_mul[5].pr[11]_i_9_n_0 }),
        .O(\g_mul[5].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[5].pr[11]_i_10_n_0 ,\g_mul[5].pr[11]_i_11_n_0 ,\g_mul[5].pr[11]_i_12_n_0 ,\g_mul[5].pr[11]_i_13_n_0 ,\g_mul[5].pr[11]_i_14_n_0 ,\g_mul[5].pr[11]_i_15_n_0 ,\g_mul[5].pr[11]_i_16_n_0 ,\g_mul[5].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[5].pr_reg[11]_i_18 
       (.CI(\g_mul[5].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[5].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[5].pr_reg[11]_i_18_n_6 ,\g_mul[5].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr[11]_i_19_n_0 ,\g_mul[5].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[5].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[5].pr_reg[11]_i_18_n_14 ,\g_mul[5].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr[11]_i_4_0 ,\g_mul[5].pr[11]_i_22_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[5].pr_reg[15]_i_1 
       (.CI(\g_mul[5].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[5].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[5].pr_reg[15]_i_1_n_5 ,\g_mul[5].pr_reg[15]_i_1_n_6 ,\g_mul[5].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr_reg[15]_i_2_n_15 ,\g_mul[5].pr[15]_i_3_n_0 ,\g_mul[5].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[5].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[5].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr_reg[15]_i_2_n_14 ,\g_mul[5].pr[15]_i_5_n_0 ,\g_mul[5].pr[15]_i_6_n_0 ,\g_mul[5].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[5].pr_reg[15]_i_11 
       (.CI(\g_mul[5].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[5].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[5].pr_reg[15]_i_11_n_6 ,\g_mul[5].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr[15]_i_29_n_0 ,\g_mul[5].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[5].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[5].pr_reg[15]_i_11_n_14 ,\g_mul[5].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr[11]_i_10_0 ,\g_mul[5].pr[15]_i_32_n_0 }));
  CARRY8 \g_mul[5].pr_reg[15]_i_2 
       (.CI(\g_mul[5].pr_reg[15]_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[5].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[5].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[5].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[5].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[5].pr_reg[15]_i_2_n_14 ,\g_mul[5].pr_reg[15]_i_2_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[5].pr[15]_i_10_n_0 }));
  CARRY8 \g_mul[5].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[5].pr_reg[2]_i_1_n_0 ,\g_mul[5].pr_reg[2]_i_1_n_1 ,\g_mul[5].pr_reg[2]_i_1_n_2 ,\g_mul[5].pr_reg[2]_i_1_n_3 ,\g_mul[5].pr_reg[2]_i_1_n_4 ,\g_mul[5].pr_reg[2]_i_1_n_5 ,\g_mul[5].pr_reg[2]_i_1_n_6 ,\g_mul[5].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[5].pr[2]_i_2_n_0 ,\g_mul[5].pr[2]_i_3_n_0 ,\g_mul[5].pr[2]_i_4_n_0 ,\g_mul[5].pr[2]_i_5_n_0 ,\g_mul[5].pr[2]_i_6_n_0 ,\g_mul[5].pr[2]_i_7_n_0 ,\g_mul[5].pr[2]_i_8_n_0 ,1'b0}),
        .O({\g_mul[5].pr_reg[2]_i_1_n_8 ,\g_mul[5].pr_reg[2]_i_1_n_9 ,\g_mul[5].pr_reg[2]_i_1_n_10 ,\g_mul[5].pr_reg[2]_i_1_n_11 ,\g_mul[5].pr_reg[2]_i_1_n_12 ,\g_mul[5].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[5].pr[2]_i_9_n_0 ,\g_mul[5].pr_reg[2]_8 [5:1],\g_mul[5].pr[2]_i_15_n_0 ,\g_mul[5].pr_reg[2]_8 [0]}));
  CARRY8 \g_mul[5].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[5].pr_reg[3]_i_2_n_0 ,\g_mul[5].pr_reg[3]_i_2_n_1 ,\g_mul[5].pr_reg[3]_i_2_n_2 ,\g_mul[5].pr_reg[3]_i_2_n_3 ,\g_mul[5].pr_reg[3]_i_2_n_4 ,\g_mul[5].pr_reg[3]_i_2_n_5 ,\g_mul[5].pr_reg[3]_i_2_n_6 ,\g_mul[5].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[5].pr[3]_i_3_n_0 ,\g_mul[5].pr[3]_i_4_n_0 ,\g_mul[5].pr[3]_i_5_n_0 ,\g_mul[5].pr[3]_i_6_n_0 ,\g_mul[5].pr[3]_i_7_n_0 ,\g_mul[5].pr[3]_i_8_n_0 ,\g_mul[5].pr[3]_i_9_n_0 ,1'b0}),
        .O({\g_mul[5].pr_reg[3]_i_2_n_8 ,\g_mul[5].pr_reg[3]_i_2_n_9 ,\g_mul[5].pr_reg[3]_i_2_n_10 ,\g_mul[5].pr_reg[3]_i_2_n_11 ,\g_mul[5].pr_reg[3]_i_2_n_12 ,\g_mul[5].pr_reg[3]_i_2_n_13 ,\g_mul[5].pr_reg[3]_i_2_n_14 ,\g_mul[5].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[5].pr[3]_i_10_n_0 ,\g_mul[5].pr_reg[3] [5:1],\g_mul[5].pr[3]_i_16_n_0 ,\g_mul[5].pr_reg[3] [0]}));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[11]_i_19 
       (.I0(\g_mul[6].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[1]),
        .I3(\g_mul[6].pr_reg[15]_i_2_1 ),
        .I4(aclk_0[46]),
        .I5(\g_mul[6].pr_reg[15]_i_2_0 ),
        .O(aclk_28));
  LUT6 #(
    .INIT(64'h8171FC0C1EEE3CCC)) 
    \g_mul[6].pr[11]_i_22 
       (.I0(aclk_0[44]),
        .I1(\g_mul[6].pr_reg[11]_i_18 ),
        .I2(\g_mul[6].pr_reg[15]_i_2_0 ),
        .I3(aclk_0[46]),
        .I4(\g_mul[6].pr_reg[15]_i_2_1 ),
        .I5(aclk_0[45]),
        .O(mem_reg_7));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[6].pr[15]_i_10 
       (.I0(w_flat012_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[15]_i_19 [0]),
        .I3(\g_mul[6].pr_reg[15]_i_2_0 ),
        .I4(aclk_0[51]),
        .I5(\g_mul[6].pr_reg[15]_i_2_1 ),
        .O(\g_mul[6].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[15]_i_12 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[15]_i_8_2 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[15]_i_2_0 ),
        .O(aclk_32[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[15]_i_13 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[15]_i_8_1 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[15]_i_8_2 ),
        .O(aclk_32[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[15]_i_14 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[15]_i_8_0 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[15]_i_8_1 ),
        .O(aclk_32[1]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[15]_i_15 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[15]_i_8 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[15]_i_8_0 ),
        .O(aclk_32[0]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[6].pr[15]_i_25 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[2]_1 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[2]_0 ),
        .O(aclk_31));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[15]_i_28 
       (.I0(\g_mul[6].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[6]),
        .O(aclk_0[50]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[15]_i_30 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .O(aclk_0[51]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[6].pr[15]_i_31 
       (.I0(\g_mul[6].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[4]),
        .I3(\g_mul[6].pr_reg[15]_i_2_1 ),
        .I4(aclk_0[49]),
        .I5(\g_mul[6].pr_reg[15]_i_2_0 ),
        .O(aclk_30));
  LUT6 #(
    .INIT(64'h8171FC0C1EEE3CCC)) 
    \g_mul[6].pr[15]_i_34 
       (.I0(aclk_0[47]),
        .I1(\g_mul[6].pr_reg[15]_i_11 ),
        .I2(\g_mul[6].pr_reg[15]_i_2_0 ),
        .I3(aclk_0[49]),
        .I4(\g_mul[6].pr_reg[15]_i_2_1 ),
        .I5(aclk_0[48]),
        .O(mem_reg_8));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[6].pr[15]_i_9 
       (.I0(\g_mul[6].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[7]),
        .I3(\g_mul[6].pr_reg[15]_i_2_0 ),
        .I4(aclk_0[50]),
        .I5(\g_mul[6].pr_reg[15]_i_2_1 ),
        .O(\g_mul[6].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[6].pr[2]_i_15 
       (.I0(\g_mul[6].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[0]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .I4(aclk_0[45]),
        .I5(\g_mul[6].pr_reg[2]_1 ),
        .O(aclk_27));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[2]_i_30 
       (.I0(\g_mul[6].pr[3]_i_15 [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[2]),
        .O(aclk_0[46]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[2]_i_35 
       (.I0(\g_mul[6].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[1]),
        .O(aclk_0[45]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[2]_i_36 
       (.I0(\g_mul[6].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[0]),
        .O(aclk_0[44]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[6].pr[2]_i_7 
       (.I0(\g_mul[6].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[1]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .I4(aclk_0[46]),
        .I5(\g_mul[6].pr_reg[2]_1 ),
        .O(aclk_37[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[6].pr[2]_i_8 
       (.I0(\g_mul[6].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[0]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .O(aclk_37[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[6].pr[3]_i_16 
       (.I0(\g_mul[6].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[3]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .I4(aclk_0[48]),
        .I5(\g_mul[6].pr_reg[2]_1 ),
        .O(aclk_29));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[3]_i_30 
       (.I0(\g_mul[6].pr[15]_i_33 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[5]),
        .O(aclk_0[49]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[3]_i_34 
       (.I0(\g_mul[6].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[4]),
        .O(aclk_0[48]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[6].pr[3]_i_35 
       (.I0(\g_mul[6].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[3]),
        .O(aclk_0[47]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[6].pr[3]_i_8 
       (.I0(\g_mul[6].pr[15]_i_33 [0]),
        .I1(mode_sel),
        .I2(w_flat012_out[4]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .I4(aclk_0[49]),
        .I5(\g_mul[6].pr_reg[2]_1 ),
        .O(aclk_38[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[6].pr[3]_i_9 
       (.I0(\g_mul[6].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat012_out[3]),
        .I3(\g_mul[6].pr_reg[2]_0 ),
        .O(aclk_38[0]));
  CARRY8 \g_mul[6].pr_reg[15]_i_2 
       (.CI(\g_mul[6].pr_reg[15] ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[6].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[6].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[6].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[6].pr[15]_i_10_0 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[6].pr[15]_i_10_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[7].pr[11]_i_10 
       (.I0(\g_mul[7].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[7].pr_reg[15] [4]),
        .I3(\g_mul[7].pr_reg[15] [5]),
        .I4(\g_mul[7].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[7].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[7].pr[11]_i_11 
       (.I0(\g_mul[7].pr[11]_i_3_n_0 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[7].pr_reg[15] [4]),
        .I3(\g_mul[7].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[7].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[7].pr[11]_i_12 
       (.I0(\g_mul[7].pr_reg[15] [3]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[7].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[7].pr[11]_i_4_n_0 ),
        .O(\g_mul[7].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[7].pr[11]_i_13 
       (.I0(\g_mul[7].pr_reg[15] [2]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[7].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[7].pr[11]_i_5_n_0 ),
        .O(\g_mul[7].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[7].pr[11]_i_14 
       (.I0(\g_mul[7].pr_reg[15] [1]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[7].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[7].pr[11]_i_6_n_0 ),
        .O(\g_mul[7].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[7].pr[11]_i_15 
       (.I0(\g_mul[7].pr_reg[15] [0]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[7].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[7].pr[11]_i_7_n_0 ),
        .O(\g_mul[7].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair40" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[7].pr[11]_i_16 
       (.I0(\g_mul[7].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[7].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[7].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[7].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[7].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[7].pr[11]_i_17 
       (.I0(\g_mul[7].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[7].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[7].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[7].pr[11]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[11]_i_19 
       (.I0(\g_mul[7].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[1]),
        .I3(\g_mul[7].pr_reg[2]_4 ),
        .I4(aclk_0[54]),
        .I5(\g_mul[7].pr_reg[2]_3 ),
        .O(\g_mul[7].pr[11]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[7].pr[11]_i_2 
       (.I0(\g_mul[7].pr_reg[15] [4]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[7].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[7].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[7].pr[11]_i_20 
       (.I0(aclk_0[54]),
        .I1(\g_mul[7].pr_reg[2]_2 ),
        .I2(aclk_0[53]),
        .I3(\g_mul[7].pr_reg[2]_3 ),
        .I4(aclk_0[52]),
        .I5(\g_mul[7].pr_reg[2]_4 ),
        .O(\g_mul[7].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[7].pr[11]_i_22 
       (.I0(aclk_0[52]),
        .I1(\g_mul[7].pr_reg[2]_2 ),
        .I2(\g_mul[7].pr_reg[2]_3 ),
        .I3(aclk_0[54]),
        .I4(\g_mul[7].pr_reg[2]_4 ),
        .I5(aclk_0[53]),
        .O(\g_mul[7].pr[11]_i_22_n_0 ));
  (* HLUTNM = "lutpair11" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[7].pr[11]_i_3 
       (.I0(\g_mul[7].pr_reg[15] [3]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[7].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[7].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair10" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[7].pr[11]_i_4 
       (.I0(\g_mul[7].pr_reg[15] [2]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[7].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[7].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair9" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[7].pr[11]_i_5 
       (.I0(\g_mul[7].pr_reg[15] [1]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[7].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[7].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair8" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[7].pr[11]_i_6 
       (.I0(\g_mul[7].pr_reg[15] [0]),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[7].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[7].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[7].pr[11]_i_7 
       (.I0(\g_mul[7].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[7].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[7].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[7].pr[11]_i_8 
       (.I0(\g_mul[7].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[7].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[7].pr[11]_i_9 
       (.I0(\g_mul[7].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[7].pr[11]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'hFFE21D1D00FFFFFF)) 
    \g_mul[7].pr[15]_i_10 
       (.I0(w_flat014_out[6]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[15]_i_19 [0]),
        .I3(\g_mul[7].pr_reg[2]_3 ),
        .I4(aclk_0[59]),
        .I5(\g_mul[7].pr_reg[2]_4 ),
        .O(\g_mul[7].pr[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[15]_i_12 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_2 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_3 ),
        .O(aclk_34[4]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[15]_i_13 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_7 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_2 ),
        .O(aclk_34[3]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[15]_i_14 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_6 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_7 ),
        .O(aclk_34[2]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[15]_i_15 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_5 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_6 ),
        .O(aclk_34[1]));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[7].pr[15]_i_17 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .O(aclk_34[0]));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[7].pr[15]_i_24 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_5 ),
        .O(aclk_33[1]));
  LUT6 #(
    .INIT(64'hB80047FF47FF47FF)) 
    \g_mul[7].pr[15]_i_25 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_1 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_0 ),
        .O(aclk_33[0]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[15]_i_27 
       (.I0(\g_mul[7].pr[15]_i_19 [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[6]),
        .O(aclk_0[58]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[15]_i_28 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .O(aclk_0[59]));
  LUT6 #(
    .INIT(64'h47FF000000000000)) 
    \g_mul[7].pr[15]_i_29 
       (.I0(\g_mul[7].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[4]),
        .I3(\g_mul[7].pr_reg[2]_4 ),
        .I4(aclk_0[57]),
        .I5(\g_mul[7].pr_reg[2]_3 ),
        .O(\g_mul[7].pr[15]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[7].pr[15]_i_3 
       (.I0(\g_mul[7].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[7].pr_reg[15] [6]),
        .O(\g_mul[7].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[7].pr[15]_i_30 
       (.I0(aclk_0[57]),
        .I1(\g_mul[7].pr_reg[2]_2 ),
        .I2(aclk_0[56]),
        .I3(\g_mul[7].pr_reg[2]_3 ),
        .I4(aclk_0[55]),
        .I5(\g_mul[7].pr_reg[2]_4 ),
        .O(\g_mul[7].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[7].pr[15]_i_32 
       (.I0(aclk_0[55]),
        .I1(\g_mul[7].pr_reg[2]_2 ),
        .I2(\g_mul[7].pr_reg[2]_3 ),
        .I3(aclk_0[57]),
        .I4(\g_mul[7].pr_reg[2]_4 ),
        .I5(aclk_0[56]),
        .O(\g_mul[7].pr[15]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[7].pr[15]_i_4 
       (.I0(\g_mul[7].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[7].pr_reg[15] [5]),
        .O(\g_mul[7].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[7].pr[15]_i_5 
       (.I0(\g_mul[7].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[7].pr_reg[15] [7]),
        .I2(\g_mul[7].pr_reg[15]_i_2_n_15 ),
        .O(\g_mul[7].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[7].pr[15]_i_6 
       (.I0(\g_mul[7].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[7].pr_reg[15] [6]),
        .I2(\g_mul[7].pr_reg[15] [7]),
        .I3(\g_mul[7].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[7].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[7].pr[15]_i_7 
       (.I0(\g_mul[7].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[7].pr_reg[15] [5]),
        .I2(\g_mul[7].pr_reg[15] [6]),
        .I3(\g_mul[7].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[7].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h000047FF47FF47FF)) 
    \g_mul[7].pr[15]_i_9 
       (.I0(\g_mul[7].pr[15]_i_19 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[7]),
        .I3(\g_mul[7].pr_reg[2]_3 ),
        .I4(aclk_0[58]),
        .I5(\g_mul[7].pr_reg[2]_4 ),
        .O(\g_mul[7].pr[15]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[7].pr[2]_i_15 
       (.I0(\g_mul[7].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[0]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(aclk_0[53]),
        .I5(\g_mul[7].pr_reg[2]_1 ),
        .O(\g_mul[7].pr[2]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_17 
       (.I0(\g_mul[7].pr[3]_i_15 [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[2]),
        .O(aclk_0[54]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_19 
       (.I0(\g_mul[7].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[1]),
        .O(aclk_0[53]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[2]_i_2 
       (.I0(aclk_0[54]),
        .I1(\g_mul[7].pr_reg[2]_7 ),
        .I2(aclk_0[53]),
        .I3(\g_mul[7].pr_reg[2]_2 ),
        .I4(aclk_0[52]),
        .I5(\g_mul[7].pr_reg[2]_3 ),
        .O(\g_mul[7].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_21 
       (.I0(\g_mul[7].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[0]),
        .O(aclk_0[52]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[2]_i_3 
       (.I0(aclk_0[54]),
        .I1(\g_mul[7].pr_reg[2]_6 ),
        .I2(aclk_0[53]),
        .I3(\g_mul[7].pr_reg[2]_7 ),
        .I4(aclk_0[52]),
        .I5(\g_mul[7].pr_reg[2]_2 ),
        .O(\g_mul[7].pr[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[2]_i_4 
       (.I0(aclk_0[54]),
        .I1(\g_mul[7].pr_reg[2]_5 ),
        .I2(aclk_0[53]),
        .I3(\g_mul[7].pr_reg[2]_6 ),
        .I4(aclk_0[52]),
        .I5(\g_mul[7].pr_reg[2]_7 ),
        .O(\g_mul[7].pr[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[2]_i_5 
       (.I0(aclk_0[54]),
        .I1(\g_mul[7].pr_reg[2]_0 ),
        .I2(aclk_0[53]),
        .I3(\g_mul[7].pr_reg[2]_5 ),
        .I4(aclk_0[52]),
        .I5(\g_mul[7].pr_reg[2]_6 ),
        .O(\g_mul[7].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[7].pr[2]_i_6 
       (.I0(aclk_0[53]),
        .I1(\g_mul[7].pr_reg[2]_5 ),
        .I2(aclk_0[54]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(\g_mul[7].pr_reg[2]_6 ),
        .I5(aclk_0[52]),
        .O(\g_mul[7].pr[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[7].pr[2]_i_7 
       (.I0(\g_mul[7].pr_reg[2] [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[1]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(aclk_0[54]),
        .I5(\g_mul[7].pr_reg[2]_1 ),
        .O(\g_mul[7].pr[2]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[7].pr[2]_i_8 
       (.I0(\g_mul[7].pr_reg[2] [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[0]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .O(\g_mul[7].pr[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[7].pr[2]_i_9 
       (.I0(\g_mul[7].pr[2]_i_2_n_0 ),
        .I1(aclk_0[53]),
        .I2(\g_mul[7].pr_reg[2]_3 ),
        .I3(\g_mul[7].pr_reg[2]_9 ),
        .I4(\g_mul[7].pr_reg[2]_4 ),
        .I5(aclk_0[52]),
        .O(\g_mul[7].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[7].pr[3]_i_1 
       (.I0(\g_mul[7].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[7].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[7].pr[15]_i_7_0 [3]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[7].pr[3]_i_10 
       (.I0(\g_mul[7].pr[3]_i_3_n_0 ),
        .I1(aclk_0[56]),
        .I2(\g_mul[7].pr_reg[2]_3 ),
        .I3(\g_mul[7].pr_reg[3]_i_2_0 ),
        .I4(\g_mul[7].pr_reg[2]_4 ),
        .I5(aclk_0[55]),
        .O(\g_mul[7].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[7].pr[3]_i_16 
       (.I0(\g_mul[7].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[3]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(aclk_0[56]),
        .I5(\g_mul[7].pr_reg[2]_1 ),
        .O(\g_mul[7].pr[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[3]_i_18 
       (.I0(\g_mul[7].pr[15]_i_31 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[5]),
        .O(aclk_0[57]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[3]_i_19 
       (.I0(\g_mul[7].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[4]),
        .O(aclk_0[56]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[3]_i_20 
       (.I0(\g_mul[7].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[3]),
        .O(aclk_0[55]));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[3]_i_3 
       (.I0(aclk_0[57]),
        .I1(\g_mul[7].pr_reg[2]_7 ),
        .I2(aclk_0[56]),
        .I3(\g_mul[7].pr_reg[2]_2 ),
        .I4(aclk_0[55]),
        .I5(\g_mul[7].pr_reg[2]_3 ),
        .O(\g_mul[7].pr[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[3]_i_4 
       (.I0(aclk_0[57]),
        .I1(\g_mul[7].pr_reg[2]_6 ),
        .I2(aclk_0[56]),
        .I3(\g_mul[7].pr_reg[2]_7 ),
        .I4(aclk_0[55]),
        .I5(\g_mul[7].pr_reg[2]_2 ),
        .O(\g_mul[7].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[3]_i_5 
       (.I0(aclk_0[57]),
        .I1(\g_mul[7].pr_reg[2]_5 ),
        .I2(aclk_0[56]),
        .I3(\g_mul[7].pr_reg[2]_6 ),
        .I4(aclk_0[55]),
        .I5(\g_mul[7].pr_reg[2]_7 ),
        .O(\g_mul[7].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[7].pr[3]_i_6 
       (.I0(aclk_0[57]),
        .I1(\g_mul[7].pr_reg[2]_0 ),
        .I2(aclk_0[56]),
        .I3(\g_mul[7].pr_reg[2]_5 ),
        .I4(aclk_0[55]),
        .I5(\g_mul[7].pr_reg[2]_6 ),
        .O(\g_mul[7].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[7].pr[3]_i_7 
       (.I0(aclk_0[56]),
        .I1(\g_mul[7].pr_reg[2]_5 ),
        .I2(aclk_0[57]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(\g_mul[7].pr_reg[2]_6 ),
        .I5(aclk_0[55]),
        .O(\g_mul[7].pr[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h47FFB800B800B800)) 
    \g_mul[7].pr[3]_i_8 
       (.I0(\g_mul[7].pr[15]_i_31 [0]),
        .I1(mode_sel),
        .I2(w_flat014_out[4]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .I4(aclk_0[57]),
        .I5(\g_mul[7].pr_reg[2]_1 ),
        .O(\g_mul[7].pr[3]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hB800)) 
    \g_mul[7].pr[3]_i_9 
       (.I0(\g_mul[7].pr[3]_i_15 [1]),
        .I1(mode_sel),
        .I2(w_flat014_out[3]),
        .I3(\g_mul[7].pr_reg[2]_0 ),
        .O(\g_mul[7].pr[3]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[7].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[7].pr_reg[11]_i_1_n_0 ,\g_mul[7].pr_reg[11]_i_1_n_1 ,\g_mul[7].pr_reg[11]_i_1_n_2 ,\g_mul[7].pr_reg[11]_i_1_n_3 ,\g_mul[7].pr_reg[11]_i_1_n_4 ,\g_mul[7].pr_reg[11]_i_1_n_5 ,\g_mul[7].pr_reg[11]_i_1_n_6 ,\g_mul[7].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[7].pr[11]_i_2_n_0 ,\g_mul[7].pr[11]_i_3_n_0 ,\g_mul[7].pr[11]_i_4_n_0 ,\g_mul[7].pr[11]_i_5_n_0 ,\g_mul[7].pr[11]_i_6_n_0 ,\g_mul[7].pr[11]_i_7_n_0 ,\g_mul[7].pr[11]_i_8_n_0 ,\g_mul[7].pr[11]_i_9_n_0 }),
        .O(\g_mul[7].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[7].pr[11]_i_10_n_0 ,\g_mul[7].pr[11]_i_11_n_0 ,\g_mul[7].pr[11]_i_12_n_0 ,\g_mul[7].pr[11]_i_13_n_0 ,\g_mul[7].pr[11]_i_14_n_0 ,\g_mul[7].pr[11]_i_15_n_0 ,\g_mul[7].pr[11]_i_16_n_0 ,\g_mul[7].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[7].pr_reg[11]_i_18 
       (.CI(\g_mul[7].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[7].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[7].pr_reg[11]_i_18_n_6 ,\g_mul[7].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr[11]_i_19_n_0 ,\g_mul[7].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[7].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[7].pr_reg[11]_i_18_n_14 ,\g_mul[7].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr[11]_i_4_0 ,\g_mul[7].pr[11]_i_22_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[7].pr_reg[15]_i_1 
       (.CI(\g_mul[7].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[7].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[7].pr_reg[15]_i_1_n_5 ,\g_mul[7].pr_reg[15]_i_1_n_6 ,\g_mul[7].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr_reg[15]_i_2_n_15 ,\g_mul[7].pr[15]_i_3_n_0 ,\g_mul[7].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[7].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[7].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr_reg[15]_i_2_n_14 ,\g_mul[7].pr[15]_i_5_n_0 ,\g_mul[7].pr[15]_i_6_n_0 ,\g_mul[7].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[7].pr_reg[15]_i_11 
       (.CI(\g_mul[7].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[7].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[7].pr_reg[15]_i_11_n_6 ,\g_mul[7].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr[15]_i_29_n_0 ,\g_mul[7].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[7].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[7].pr_reg[15]_i_11_n_14 ,\g_mul[7].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr[11]_i_10_0 ,\g_mul[7].pr[15]_i_32_n_0 }));
  CARRY8 \g_mul[7].pr_reg[15]_i_2 
       (.CI(\g_mul[7].pr_reg[15]_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[7].pr_reg[15]_i_2_CO_UNCONNECTED [7:1],\g_mul[7].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[7].pr[15]_i_9_n_0 }),
        .O({\NLW_g_mul[7].pr_reg[15]_i_2_O_UNCONNECTED [7:2],\g_mul[7].pr_reg[15]_i_2_n_14 ,\g_mul[7].pr_reg[15]_i_2_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\g_mul[7].pr[15]_i_10_n_0 }));
  CARRY8 \g_mul[7].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[7].pr_reg[2]_i_1_n_0 ,\g_mul[7].pr_reg[2]_i_1_n_1 ,\g_mul[7].pr_reg[2]_i_1_n_2 ,\g_mul[7].pr_reg[2]_i_1_n_3 ,\g_mul[7].pr_reg[2]_i_1_n_4 ,\g_mul[7].pr_reg[2]_i_1_n_5 ,\g_mul[7].pr_reg[2]_i_1_n_6 ,\g_mul[7].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[7].pr[2]_i_2_n_0 ,\g_mul[7].pr[2]_i_3_n_0 ,\g_mul[7].pr[2]_i_4_n_0 ,\g_mul[7].pr[2]_i_5_n_0 ,\g_mul[7].pr[2]_i_6_n_0 ,\g_mul[7].pr[2]_i_7_n_0 ,\g_mul[7].pr[2]_i_8_n_0 ,1'b0}),
        .O({\g_mul[7].pr_reg[2]_i_1_n_8 ,\g_mul[7].pr_reg[2]_i_1_n_9 ,\g_mul[7].pr_reg[2]_i_1_n_10 ,\g_mul[7].pr_reg[2]_i_1_n_11 ,\g_mul[7].pr_reg[2]_i_1_n_12 ,\g_mul[7].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[7].pr[2]_i_9_n_0 ,\g_mul[7].pr_reg[2]_8 [5:1],\g_mul[7].pr[2]_i_15_n_0 ,\g_mul[7].pr_reg[2]_8 [0]}));
  CARRY8 \g_mul[7].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[7].pr_reg[3]_i_2_n_0 ,\g_mul[7].pr_reg[3]_i_2_n_1 ,\g_mul[7].pr_reg[3]_i_2_n_2 ,\g_mul[7].pr_reg[3]_i_2_n_3 ,\g_mul[7].pr_reg[3]_i_2_n_4 ,\g_mul[7].pr_reg[3]_i_2_n_5 ,\g_mul[7].pr_reg[3]_i_2_n_6 ,\g_mul[7].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[7].pr[3]_i_3_n_0 ,\g_mul[7].pr[3]_i_4_n_0 ,\g_mul[7].pr[3]_i_5_n_0 ,\g_mul[7].pr[3]_i_6_n_0 ,\g_mul[7].pr[3]_i_7_n_0 ,\g_mul[7].pr[3]_i_8_n_0 ,\g_mul[7].pr[3]_i_9_n_0 ,1'b0}),
        .O({\g_mul[7].pr_reg[3]_i_2_n_8 ,\g_mul[7].pr_reg[3]_i_2_n_9 ,\g_mul[7].pr_reg[3]_i_2_n_10 ,\g_mul[7].pr_reg[3]_i_2_n_11 ,\g_mul[7].pr_reg[3]_i_2_n_12 ,\g_mul[7].pr_reg[3]_i_2_n_13 ,\g_mul[7].pr_reg[3]_i_2_n_14 ,\g_mul[7].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[7].pr[3]_i_10_n_0 ,\g_mul[7].pr_reg[3] [5:1],\g_mul[7].pr[3]_i_16_n_0 ,\g_mul[7].pr_reg[3] [0]}));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[8].pr[11]_i_22 
       (.I0(aclk_0[60]),
        .I1(x_flat[32]),
        .I2(x_flat[33]),
        .I3(aclk_0[62]),
        .I4(x_flat[34]),
        .I5(aclk_0[61]),
        .O(\g_mul[8].pr[2]_i_19_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \g_mul[8].pr[15]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .O(mode_sel));
  LUT6 #(
    .INIT(64'h2450F30F4BFFC3FF)) 
    \g_mul[8].pr[15]_i_31 
       (.I0(aclk_0[63]),
        .I1(x_flat[32]),
        .I2(x_flat[33]),
        .I3(aclk_0[65]),
        .I4(x_flat[34]),
        .I5(aclk_0[64]),
        .O(\g_mul[8].pr[3]_i_19_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[2]_i_17 
       (.I0(w_flat016_out[2]),
        .I1(mode_sel),
        .O(aclk_0[62]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[2]_i_19 
       (.I0(w_flat016_out[1]),
        .I1(mode_sel),
        .O(aclk_0[61]));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[2]_i_21 
       (.I0(w_flat016_out[0]),
        .I1(mode_sel),
        .O(aclk_0[60]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[3]_i_18 
       (.I0(w_flat016_out[5]),
        .I1(mode_sel),
        .O(aclk_0[65]));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[3]_i_19 
       (.I0(w_flat016_out[4]),
        .I1(mode_sel),
        .O(aclk_0[64]));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \g_mul[8].pr[3]_i_20 
       (.I0(w_flat016_out[3]),
        .I1(mode_sel),
        .O(aclk_0[63]));
  LUT6 #(
    .INIT(64'hFFFFB0F0B0F0B0F0)) 
    \isr[0]_i_1 
       (.I0(\isr_reg[0] ),
        .I1(s_axi_awaddr),
        .I2(\isr_reg[0]_0 ),
        .I3(s_axi_wdata[0]),
        .I4(c_done),
        .I5(\state_reg[0] [1]),
        .O(D));
  LUT2 #(
    .INIT(4'h8)) 
    \lat_reg[31]_i_1 
       (.I0(c_done),
        .I1(\state_reg[0] [1]),
        .O(E));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    lb_clear_i_1
       (.I0(state[2]),
        .I1(\state_reg[0] [2]),
        .I2(state[1]),
        .I3(state[0]),
        .O(lb_clear_i_1_n_0));
  FDRE lb_clear_reg
       (.C(aclk),
        .CE(1'b1),
        .D(lb_clear_i_1_n_0),
        .Q(lb_clear),
        .R(\srst_cnt_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \lc[0]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[0] ),
        .O(\lc[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h28888888)) 
    \lc[10]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[10] ),
        .I2(\lc_reg_n_0_[8] ),
        .I3(\lc[11]_i_2_n_0 ),
        .I4(\lc_reg_n_0_[9] ),
        .O(\lc[10]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \lc[11]_i_1 
       (.I0(\ph[1]_i_5_n_0 ),
        .I1(\lc_reg_n_0_[11] ),
        .I2(\lc_reg_n_0_[9] ),
        .I3(\lc[11]_i_2_n_0 ),
        .I4(\lc_reg_n_0_[8] ),
        .I5(\lc_reg_n_0_[10] ),
        .O(\lc[11]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \lc[11]_i_2 
       (.I0(\lc_reg_n_0_[6] ),
        .I1(\lc_reg_n_0_[4] ),
        .I2(\ph[1]_i_6_n_0 ),
        .I3(\lc_reg_n_0_[2] ),
        .I4(\lc_reg_n_0_[5] ),
        .I5(\lc_reg_n_0_[7] ),
        .O(\lc[11]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \lc[12]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[12] ),
        .I2(\lc[15]_i_3_n_0 ),
        .O(\lc[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \lc[13]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[13] ),
        .I2(\lc[15]_i_3_n_0 ),
        .I3(\lc_reg_n_0_[12] ),
        .O(\lc[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \lc[14]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[14] ),
        .I2(\lc_reg_n_0_[13] ),
        .I3(\lc_reg_n_0_[12] ),
        .I4(\lc[15]_i_3_n_0 ),
        .O(\lc[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h2210)) 
    \lc[15]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(\state_reg[0] [2]),
        .I3(state[2]),
        .O(lc));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \lc[15]_i_2 
       (.I0(\ph[1]_i_5_n_0 ),
        .I1(\lc_reg_n_0_[15] ),
        .I2(\lc_reg_n_0_[12] ),
        .I3(\lc_reg_n_0_[13] ),
        .I4(\lc_reg_n_0_[14] ),
        .I5(\lc[15]_i_3_n_0 ),
        .O(\lc[15]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \lc[15]_i_3 
       (.I0(\lc_reg_n_0_[10] ),
        .I1(\lc_reg_n_0_[8] ),
        .I2(\lc[11]_i_2_n_0 ),
        .I3(\lc_reg_n_0_[9] ),
        .I4(\lc_reg_n_0_[11] ),
        .O(\lc[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \lc[1]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[1] ),
        .I2(\lc_reg_n_0_[0] ),
        .O(\lc[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \lc[2]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[2] ),
        .I2(\lc_reg_n_0_[0] ),
        .I3(\lc_reg_n_0_[1] ),
        .O(\lc[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \lc[3]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[3] ),
        .I2(\lc_reg_n_0_[1] ),
        .I3(\lc_reg_n_0_[0] ),
        .I4(\lc_reg_n_0_[2] ),
        .O(\lc[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \lc[4]_i_1 
       (.I0(\ph[1]_i_5_n_0 ),
        .I1(\lc_reg_n_0_[4] ),
        .I2(\lc_reg_n_0_[3] ),
        .I3(\lc_reg_n_0_[0] ),
        .I4(\lc_reg_n_0_[1] ),
        .I5(\lc_reg_n_0_[2] ),
        .O(\lc[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h28888888)) 
    \lc[5]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[5] ),
        .I2(\lc_reg_n_0_[2] ),
        .I3(\ph[1]_i_6_n_0 ),
        .I4(\lc_reg_n_0_[4] ),
        .O(\lc[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \lc[6]_i_1 
       (.I0(\ph[1]_i_5_n_0 ),
        .I1(\lc_reg_n_0_[6] ),
        .I2(\lc_reg_n_0_[4] ),
        .I3(\ph[1]_i_6_n_0 ),
        .I4(\lc_reg_n_0_[2] ),
        .I5(\lc_reg_n_0_[5] ),
        .O(\lc[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \lc[7]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[7] ),
        .I2(\lc[9]_i_2_n_0 ),
        .I3(\lc_reg_n_0_[6] ),
        .O(\lc[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \lc[8]_i_1 
       (.I0(state[2]),
        .I1(\lc_reg_n_0_[8] ),
        .I2(\lc_reg_n_0_[6] ),
        .I3(\lc[9]_i_2_n_0 ),
        .I4(\lc_reg_n_0_[7] ),
        .O(\lc[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \lc[9]_i_1 
       (.I0(\ph[1]_i_5_n_0 ),
        .I1(\lc_reg_n_0_[9] ),
        .I2(\lc_reg_n_0_[7] ),
        .I3(\lc[9]_i_2_n_0 ),
        .I4(\lc_reg_n_0_[6] ),
        .I5(\lc_reg_n_0_[8] ),
        .O(\lc[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \lc[9]_i_2 
       (.I0(\lc_reg_n_0_[4] ),
        .I1(\lc_reg_n_0_[3] ),
        .I2(\lc_reg_n_0_[0] ),
        .I3(\lc_reg_n_0_[1] ),
        .I4(\lc_reg_n_0_[2] ),
        .I5(\lc_reg_n_0_[5] ),
        .O(\lc[9]_i_2_n_0 ));
  FDRE \lc_reg[0] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[0]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[0] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[10] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[10]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[10] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[11] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[11]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[11] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[12] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[12]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[12] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[13] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[13]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[13] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[14] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[14]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[14] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[15] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[15]_i_2_n_0 ),
        .Q(\lc_reg_n_0_[15] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[1] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[1]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[1] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[2] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[2]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[2] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[3] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[3]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[3] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[4] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[4]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[4] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[5] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[5]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[5] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[6] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[6]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[6] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[7] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[7]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[7] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[8] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[8]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[8] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \lc_reg[9] 
       (.C(aclk),
        .CE(lc),
        .D(\lc[9]_i_1_n_0 ),
        .Q(\lc_reg_n_0_[9] ),
        .R(\srst_cnt_reg[2] ));
  LUT4 #(
    .INIT(16'hFEFF)) 
    \m_tdata_r[31]_i_1 
       (.I0(\ph_reg[0]_rep__0_1 ),
        .I1(\ph_reg[0]_rep__0_2 [0]),
        .I2(\ph_reg[0]_rep__0_2 [1]),
        .I3(aresetn),
        .O(\srst_cnt_reg[2] ));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_1
       (.I0(h_data[0]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[0]),
        .O(wd0[0]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h01)) 
    mem_reg_r1_0_63_0_0_i_10
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(idle));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_3
       (.I0(\rdata_reg[31] [0]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(ADDRBWRADDR[0]),
        .O(wa0[0]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_4
       (.I0(\rdata_reg[31] [1]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(ADDRBWRADDR[1]),
        .O(wa0[1]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_5
       (.I0(\rdata_reg[31] [2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(ADDRBWRADDR[2]),
        .O(wa0[2]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_6
       (.I0(\rdata_reg[31] [3]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(ADDRBWRADDR[3]),
        .O(wa0[3]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_0_0_i_7
       (.I0(\rdata_reg[31] [4]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(ADDRBWRADDR[4]),
        .O(wa0[4]));
  LUT5 #(
    .INIT(32'h98FF9800)) 
    mem_reg_r1_0_63_0_0_i_8
       (.I0(\rdata_reg[31]_0 ),
        .I1(\rdata_reg[31]_1 [0]),
        .I2(\rdata_reg[31]_1 [1]),
        .I3(idle),
        .I4(ADDRBWRADDR[5]),
        .O(wa0[5]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_1_1_i_1
       (.I0(h_data[1]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[1]),
        .O(wd0[1]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_2_2_i_1
       (.I0(h_data[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[2]),
        .O(wd0[2]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_3_3_i_1
       (.I0(h_data[3]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[3]),
        .O(wd0[3]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_4_4_i_1
       (.I0(h_data[4]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[4]),
        .O(wd0[4]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_5_5_i_1
       (.I0(h_data[5]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[5]),
        .O(wd0[5]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_6_6_i_1
       (.I0(h_data[6]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[6]),
        .O(wd0[6]));
  LUT5 #(
    .INIT(32'hFFFE0002)) 
    mem_reg_r1_0_63_7_7_i_1
       (.I0(h_data[7]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(state[2]),
        .I4(DINADIN[7]),
        .O(wd0[7]));
  LUT5 #(
    .INIT(32'hAAEFAA20)) 
    o_fin_i_1
       (.I0(o_fin),
        .I1(\rd_idx_reg[0]_0 ),
        .I2(o_fin_reg_1),
        .I3(\FSM_onehot_state[4]_i_3_n_0 ),
        .I4(\rd_idx_reg[0] ),
        .O(o_fin_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'h0057)) 
    \ph[0]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(ph_sel),
        .O(\ph[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0057)) 
    \ph[0]_rep__0_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(ph_sel),
        .O(\ph[0]_rep__0_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0057)) 
    \ph[0]_rep_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(ph_sel),
        .O(\ph[0]_rep_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEEFEEEEEEEEEEEEE)) 
    \ph[1]_i_1 
       (.I0(\ph[1]_i_3_n_0 ),
        .I1(\pre[1]_i_4_n_0 ),
        .I2(\ph[1]_i_4_n_0 ),
        .I3(\lc_reg_n_0_[2] ),
        .I4(\ph[1]_i_5_n_0 ),
        .I5(\ph[1]_i_6_n_0 ),
        .O(ph));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h0110)) 
    \ph[1]_i_2 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .O(\ph[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \ph[1]_i_3 
       (.I0(mode_sel),
        .I1(\pre_reg_n_0_[1] ),
        .O(\ph[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \ph[1]_i_4 
       (.I0(\ph[1]_i_7_n_0 ),
        .I1(\lc_reg_n_0_[7] ),
        .I2(\lc_reg_n_0_[6] ),
        .I3(\lc_reg_n_0_[5] ),
        .I4(\lc_reg_n_0_[4] ),
        .I5(\ph[1]_i_8_n_0 ),
        .O(\ph[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \ph[1]_i_5 
       (.I0(state[2]),
        .I1(state[1]),
        .O(\ph[1]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \ph[1]_i_6 
       (.I0(\lc_reg_n_0_[1] ),
        .I1(\lc_reg_n_0_[0] ),
        .I2(\lc_reg_n_0_[3] ),
        .O(\ph[1]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \ph[1]_i_7 
       (.I0(\lc_reg_n_0_[11] ),
        .I1(\lc_reg_n_0_[10] ),
        .I2(\lc_reg_n_0_[9] ),
        .I3(\lc_reg_n_0_[8] ),
        .O(\ph[1]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \ph[1]_i_8 
       (.I0(\lc_reg_n_0_[15] ),
        .I1(\lc_reg_n_0_[14] ),
        .I2(\lc_reg_n_0_[13] ),
        .I3(\lc_reg_n_0_[12] ),
        .O(\ph[1]_i_8_n_0 ));
  (* ORIG_CELL_NAME = "ph_reg[0]" *) 
  FDRE \ph_reg[0] 
       (.C(aclk),
        .CE(ph),
        .D(\ph[0]_i_1_n_0 ),
        .Q(ph_sel),
        .R(\srst_cnt_reg[2] ));
  (* ORIG_CELL_NAME = "ph_reg[0]" *) 
  FDRE \ph_reg[0]_rep 
       (.C(aclk),
        .CE(ph),
        .D(\ph[0]_rep_i_1_n_0 ),
        .Q(ADDRA[0]),
        .R(\srst_cnt_reg[2] ));
  (* ORIG_CELL_NAME = "ph_reg[0]" *) 
  FDRE \ph_reg[0]_rep__0 
       (.C(aclk),
        .CE(ph),
        .D(\ph[0]_rep__0_i_1_n_0 ),
        .Q(\ph_reg[0]_rep__0_0 ),
        .R(\srst_cnt_reg[2] ));
  FDRE \ph_reg[1] 
       (.C(aclk),
        .CE(ph),
        .D(\ph[1]_i_2_n_0 ),
        .Q(ADDRA[1]),
        .R(\srst_cnt_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h0057)) 
    \pix[0]_i_1 
       (.I0(state[2]),
        .I1(state[0]),
        .I2(state[1]),
        .I3(pix_idx[0]),
        .O(\pix[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000575557550000)) 
    \pix[1]_i_1 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(\pre[1]_i_3_n_0 ),
        .I4(pix_idx[1]),
        .I5(pix_idx[0]),
        .O(\pix[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \pix[2]_i_1 
       (.I0(\pix[4]_i_2_n_0 ),
        .I1(pix_idx[2]),
        .I2(pix_idx[0]),
        .I3(pix_idx[1]),
        .O(\pix[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \pix[3]_i_1 
       (.I0(\pix[4]_i_2_n_0 ),
        .I1(pix_idx[3]),
        .I2(pix_idx[0]),
        .I3(pix_idx[2]),
        .I4(pix_idx[1]),
        .O(\pix[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \pix[4]_i_1 
       (.I0(\pix[4]_i_2_n_0 ),
        .I1(pix_idx[4]),
        .I2(pix_idx[3]),
        .I3(pix_idx[0]),
        .I4(pix_idx[2]),
        .I5(pix_idx[1]),
        .O(\pix[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h02FF)) 
    \pix[4]_i_2 
       (.I0(\pre[1]_i_3_n_0 ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(state[2]),
        .O(\pix[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFEAEAEAAAAAAAAA)) 
    \pix[5]_i_1 
       (.I0(\pix[5]_i_3_n_0 ),
        .I1(ADDRA[1]),
        .I2(\pre[1]_i_4_n_0 ),
        .I3(\ph[1]_i_3_n_0 ),
        .I4(\pre[1]_i_3_n_0 ),
        .I5(ph_sel),
        .O(pix));
  LUT6 #(
    .INIT(64'h5700570000575700)) 
    \pix[5]_i_2 
       (.I0(state[2]),
        .I1(state[1]),
        .I2(state[0]),
        .I3(pix_idx[5]),
        .I4(pix_idx[4]),
        .I5(\pix[5]_i_4_n_0 ),
        .O(\pix[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \pix[5]_i_3 
       (.I0(\ph[1]_i_6_n_0 ),
        .I1(\lc_reg_n_0_[2] ),
        .I2(state[0]),
        .I3(state[1]),
        .I4(state[2]),
        .I5(\ph[1]_i_4_n_0 ),
        .O(\pix[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \pix[5]_i_4 
       (.I0(pix_idx[3]),
        .I1(pix_idx[0]),
        .I2(pix_idx[2]),
        .I3(pix_idx[1]),
        .O(\pix[5]_i_4_n_0 ));
  FDRE \pix_reg[0] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[0]_i_1_n_0 ),
        .Q(pix_idx[0]),
        .R(\srst_cnt_reg[2] ));
  FDRE \pix_reg[1] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[1]_i_1_n_0 ),
        .Q(pix_idx[1]),
        .R(\srst_cnt_reg[2] ));
  FDRE \pix_reg[2] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[2]_i_1_n_0 ),
        .Q(pix_idx[2]),
        .R(\srst_cnt_reg[2] ));
  FDRE \pix_reg[3] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[3]_i_1_n_0 ),
        .Q(pix_idx[3]),
        .R(\srst_cnt_reg[2] ));
  FDRE \pix_reg[4] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[4]_i_1_n_0 ),
        .Q(pix_idx[4]),
        .R(\srst_cnt_reg[2] ));
  FDRE \pix_reg[5] 
       (.C(aclk),
        .CE(pix),
        .D(\pix[5]_i_2_n_0 ),
        .Q(pix_idx[5]),
        .R(\srst_cnt_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \pre[0]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(state[2]),
        .O(\pre[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h44F4444444444444)) 
    \pre[1]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(mode_sel),
        .I2(ph_sel),
        .I3(\pre[1]_i_3_n_0 ),
        .I4(ADDRA[1]),
        .I5(\pre[1]_i_4_n_0 ),
        .O(pre));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \pre[1]_i_2 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(state[2]),
        .O(\pre[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \pre[1]_i_3 
       (.I0(pix_idx[1]),
        .I1(pix_idx[2]),
        .I2(pix_idx[0]),
        .I3(pix_idx[3]),
        .I4(pix_idx[5]),
        .I5(pix_idx[4]),
        .O(\pre[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \pre[1]_i_4 
       (.I0(state[1]),
        .I1(state[0]),
        .I2(state[2]),
        .O(\pre[1]_i_4_n_0 ));
  FDRE \pre_reg[0] 
       (.C(aclk),
        .CE(pre),
        .D(\pre[0]_i_1_n_0 ),
        .Q(\pre_reg_n_0_[0] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \pre_reg[1] 
       (.C(aclk),
        .CE(pre),
        .D(\pre[1]_i_2_n_0 ),
        .Q(\pre_reg_n_0_[1] ),
        .R(\srst_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'h0000000004000000)) 
    pw_w_reg_r1_0_15_0_7_i_1
       (.I0(\rdata_reg[31] [3]),
        .I1(pw_w_reg_r8_0_15_0_7),
        .I2(\rdata_reg[31] [2]),
        .I3(idle),
        .I4(pw_w_reg_r8_0_15_0_7_0),
        .I5(\srst_cnt_reg[2] ),
        .O(p_15_in));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hFF080808)) 
    \rd0_addr[0]_i_1 
       (.I0(\lc_reg_n_0_[0] ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(pix_idx[0]),
        .I4(\rd0_addr[3]_i_3_n_0 ),
        .O(\rd0_addr[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00AA000000AA00CF)) 
    \rd0_addr[1]_i_1 
       (.I0(\lc_reg_n_0_[1] ),
        .I1(\rd0_addr[1]_i_2_n_0 ),
        .I2(pix_idx[3]),
        .I3(state[1]),
        .I4(state[0]),
        .I5(pix_idx[1]),
        .O(\rd0_addr[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rd0_addr[1]_i_2 
       (.I0(pix_idx[4]),
        .I1(pix_idx[5]),
        .O(\rd0_addr[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h08FFFF0808080808)) 
    \rd0_addr[2]_i_1 
       (.I0(\lc_reg_n_0_[2] ),
        .I1(state[0]),
        .I2(state[1]),
        .I3(pix_idx[1]),
        .I4(pix_idx[2]),
        .I5(\rd0_addr[3]_i_3_n_0 ),
        .O(\rd0_addr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF8888FFF88888888)) 
    \rd0_addr[3]_i_1 
       (.I0(\lc_reg_n_0_[3] ),
        .I1(\rd0_addr[3]_i_2_n_0 ),
        .I2(pix_idx[2]),
        .I3(pix_idx[1]),
        .I4(pix_idx[3]),
        .I5(\rd0_addr[3]_i_3_n_0 ),
        .O(\rd0_addr[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \rd0_addr[3]_i_2 
       (.I0(state[0]),
        .I1(state[1]),
        .O(\rd0_addr[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h77777FFF00000000)) 
    \rd0_addr[3]_i_3 
       (.I0(pix_idx[4]),
        .I1(pix_idx[5]),
        .I2(pix_idx[2]),
        .I3(pix_idx[1]),
        .I4(pix_idx[3]),
        .I5(\rd0_addr[3]_i_4_n_0 ),
        .O(\rd0_addr[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \rd0_addr[3]_i_4 
       (.I0(state[0]),
        .I1(state[1]),
        .O(\rd0_addr[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h00AA00C3)) 
    \rd0_addr[4]_i_1 
       (.I0(\lc_reg_n_0_[4] ),
        .I1(\rd0_addr[5]_i_5_n_0 ),
        .I2(pix_idx[4]),
        .I3(state[1]),
        .I4(state[0]),
        .O(\rd0_addr[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAEAAA)) 
    \rd0_addr[5]_i_1 
       (.I0(\rd0_addr[5]_i_3_n_0 ),
        .I1(\pre[1]_i_3_n_0 ),
        .I2(\rd0_addr_reg[0]_0 ),
        .I3(state[2]),
        .I4(state[0]),
        .I5(state[1]),
        .O(v1));
  LUT6 #(
    .INIT(64'h0000AAAA0000CF30)) 
    \rd0_addr[5]_i_2 
       (.I0(\lc_reg_n_0_[5] ),
        .I1(\rd0_addr[5]_i_5_n_0 ),
        .I2(pix_idx[4]),
        .I3(pix_idx[5]),
        .I4(state[1]),
        .I5(state[0]),
        .O(\rd0_addr[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h1F00000000000000)) 
    \rd0_addr[5]_i_3 
       (.I0(\lc_reg_n_0_[2] ),
        .I1(\lc_reg_n_0_[1] ),
        .I2(\lc_reg_n_0_[3] ),
        .I3(\ph[1]_i_5_n_0 ),
        .I4(state[0]),
        .I5(\ph[1]_i_4_n_0 ),
        .O(\rd0_addr[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'h07)) 
    \rd0_addr[5]_i_5 
       (.I0(pix_idx[2]),
        .I1(pix_idx[1]),
        .I2(pix_idx[3]),
        .O(\rd0_addr[5]_i_5_n_0 ));
  FDRE \rd0_addr_reg[0] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[0]_i_1_n_0 ),
        .Q(rd0_addr[0]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd0_addr_reg[1] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[1]_i_1_n_0 ),
        .Q(rd0_addr[1]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd0_addr_reg[2] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[2]_i_1_n_0 ),
        .Q(rd0_addr[2]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd0_addr_reg[3] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[3]_i_1_n_0 ),
        .Q(rd0_addr[3]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd0_addr_reg[4] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[4]_i_1_n_0 ),
        .Q(rd0_addr[4]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd0_addr_reg[5] 
       (.C(aclk),
        .CE(v1),
        .D(\rd0_addr[5]_i_2_n_0 ),
        .Q(rd0_addr[5]),
        .R(\srst_cnt_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \rd1_addr[0]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(pix_idx[0]),
        .O(\rd1_addr[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h0EE0)) 
    \rd1_addr[1]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(pix_idx[1]),
        .I3(pix_idx[0]),
        .O(\rd1_addr[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h0EE0E0E0)) 
    \rd1_addr[2]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(pix_idx[2]),
        .I3(pix_idx[0]),
        .I4(pix_idx[1]),
        .O(\rd1_addr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0EE0E0E0E0E0E0E0)) 
    \rd1_addr[3]_i_1 
       (.I0(\pre_reg_n_0_[1] ),
        .I1(\pre_reg_n_0_[0] ),
        .I2(pix_idx[3]),
        .I3(pix_idx[0]),
        .I4(pix_idx[2]),
        .I5(pix_idx[1]),
        .O(\rd1_addr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \rd1_addr[4]_i_1 
       (.I0(\rd1_addr[5]_i_3_n_0 ),
        .I1(pix_idx[4]),
        .I2(pix_idx[3]),
        .I3(pix_idx[0]),
        .I4(pix_idx[2]),
        .I5(pix_idx[1]),
        .O(\rd1_addr[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h0404C404)) 
    \rd1_addr[5]_i_1 
       (.I0(\pre_reg_n_0_[0] ),
        .I1(mode_sel),
        .I2(\pre_reg_n_0_[1] ),
        .I3(\pre[1]_i_3_n_0 ),
        .I4(ph_sel),
        .O(\rd1_addr[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8828888888888888)) 
    \rd1_addr[5]_i_2 
       (.I0(\rd1_addr[5]_i_3_n_0 ),
        .I1(pix_idx[5]),
        .I2(pix_idx[4]),
        .I3(\rd1_addr[5]_i_4_n_0 ),
        .I4(pix_idx[0]),
        .I5(pix_idx[3]),
        .O(\rd1_addr[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \rd1_addr[5]_i_3 
       (.I0(\pre_reg_n_0_[0] ),
        .I1(\pre_reg_n_0_[1] ),
        .O(\rd1_addr[5]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \rd1_addr[5]_i_4 
       (.I0(pix_idx[1]),
        .I1(pix_idx[2]),
        .O(\rd1_addr[5]_i_4_n_0 ));
  FDRE \rd1_addr_reg[0] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[0]_i_1_n_0 ),
        .Q(rd1_addr[0]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd1_addr_reg[1] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[1]_i_1_n_0 ),
        .Q(rd1_addr[1]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd1_addr_reg[2] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[2]_i_1_n_0 ),
        .Q(rd1_addr[2]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd1_addr_reg[3] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[3]_i_1_n_0 ),
        .Q(rd1_addr[3]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd1_addr_reg[4] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[4]_i_1_n_0 ),
        .Q(rd1_addr[4]),
        .R(\srst_cnt_reg[2] ));
  FDRE \rd1_addr_reg[5] 
       (.C(aclk),
        .CE(\rd1_addr[5]_i_1_n_0 ),
        .D(\rd1_addr[5]_i_2_n_0 ),
        .Q(rd1_addr[5]),
        .R(\srst_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'hFFFFFFFF44040000)) 
    \rd_idx[11]_i_1 
       (.I0(\rd_idx_reg[0] ),
        .I1(\state_reg[0] [0]),
        .I2(\ab_reg[0]_0 ),
        .I3(m_axis_tready),
        .I4(\rd_idx_reg[0]_0 ),
        .I5(\rd_idx[11]_i_4_n_0 ),
        .O(o_fin_reg));
  LUT5 #(
    .INIT(32'hFFFF0222)) 
    \rd_idx[11]_i_4 
       (.I0(\state_reg[0] [0]),
        .I1(\rd_idx_reg[0] ),
        .I2(\ab_reg[0] [0]),
        .I3(\ab_reg[0] [1]),
        .I4(\FSM_onehot_state[4]_i_3_n_0 ),
        .O(\rd_idx[11]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAFFBFAAAA)) 
    sts_done_i_1
       (.I0(E),
        .I1(s_axi_wdata[1]),
        .I2(s_axi_awaddr),
        .I3(sts_done_reg),
        .I4(sts_done),
        .I5(\state_reg[0] [2]),
        .O(sts_done0));
  LUT6 #(
    .INIT(64'h404040404040FF40)) 
    v1_i_1
       (.I0(\pre_reg_n_0_[0] ),
        .I1(mode_sel),
        .I2(\pre_reg_n_0_[1] ),
        .I3(state[2]),
        .I4(state[0]),
        .I5(state[1]),
        .O(op_valid));
  FDRE v1_reg
       (.C(aclk),
        .CE(1'b1),
        .D(v1),
        .Q(v1_reg_n_0),
        .R(\srst_cnt_reg[2] ));
  FDRE v2_reg
       (.C(aclk),
        .CE(1'b1),
        .D(v1_reg_n_0),
        .Q(sh_en),
        .R(\srst_cnt_reg[2] ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \wbc[0]_i_1 
       (.I0(state[0]),
        .I1(\wbc_reg_n_0_[0] ),
        .O(\wbc[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'h14)) 
    \wbc[1]_i_1 
       (.I0(state[0]),
        .I1(\wbc_reg_n_0_[1] ),
        .I2(\wbc_reg_n_0_[0] ),
        .O(\wbc[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'h1444)) 
    \wbc[2]_i_1 
       (.I0(state[0]),
        .I1(\wbc_reg_n_0_[2] ),
        .I2(\wbc_reg_n_0_[0] ),
        .I3(\wbc_reg_n_0_[1] ),
        .O(\wbc[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0075005500000000)) 
    \wbc[3]_i_1 
       (.I0(state[0]),
        .I1(\pre[1]_i_3_n_0 ),
        .I2(ph_sel),
        .I3(state[2]),
        .I4(\pre_reg_n_0_[1] ),
        .I5(state[1]),
        .O(wbc));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h14444444)) 
    \wbc[3]_i_2 
       (.I0(state[0]),
        .I1(\wbc_reg_n_0_[3] ),
        .I2(\wbc_reg_n_0_[2] ),
        .I3(\wbc_reg_n_0_[1] ),
        .I4(\wbc_reg_n_0_[0] ),
        .O(\wbc[3]_i_2_n_0 ));
  FDRE \wbc_reg[0] 
       (.C(aclk),
        .CE(wbc),
        .D(\wbc[0]_i_1_n_0 ),
        .Q(\wbc_reg_n_0_[0] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \wbc_reg[1] 
       (.C(aclk),
        .CE(wbc),
        .D(\wbc[1]_i_1_n_0 ),
        .Q(\wbc_reg_n_0_[1] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \wbc_reg[2] 
       (.C(aclk),
        .CE(wbc),
        .D(\wbc[2]_i_1_n_0 ),
        .Q(\wbc_reg_n_0_[2] ),
        .R(\srst_cnt_reg[2] ));
  FDRE \wbc_reg[3] 
       (.C(aclk),
        .CE(wbc),
        .D(\wbc[3]_i_2_n_0 ),
        .Q(\wbc_reg_n_0_[3] ),
        .R(\srst_cnt_reg[2] ));
  LUT6 #(
    .INIT(64'h0800080000080808)) 
    z1_i_1
       (.I0(\pre[1]_i_4_n_0 ),
        .I1(\rd0_addr_reg[0]_0 ),
        .I2(\rd0_addr[1]_i_2_n_0 ),
        .I3(pix_idx[3]),
        .I4(pix_idx[0]),
        .I5(\rd1_addr[5]_i_4_n_0 ),
        .O(z1));
  FDRE z1_reg
       (.C(aclk),
        .CE(1'b1),
        .D(z1),
        .Q(z1_reg_n_0),
        .R(\srst_cnt_reg[2] ));
  FDRE z2_reg
       (.C(aclk),
        .CE(1'b1),
        .D(z1_reg_n_0),
        .Q(sh_zero),
        .R(\srst_cnt_reg[2] ));
endmodule

(* ORIG_REF_NAME = "dw_conv_top" *) 
module design_1_dw_conv_accelerator_0_0_dw_conv_top
   (Q,
    ADDRB,
    h_we,
    \srst_cnt_reg[2] ,
    D,
    sts_done0,
    E,
    \FSM_onehot_state_reg[4] ,
    \ld_b_reg[0] ,
    \ab_reg[1] ,
    o_fin_reg,
    o_fin_reg_0,
    \rd_idx_reg[8] ,
    aclk,
    \ld_b_reg[0]_0 ,
    data0,
    \rdata_reg[31] ,
    \isr_reg[0] ,
    s_axi_awaddr,
    \isr_reg[0]_0 ,
    s_axi_wdata,
    \state_reg[0] ,
    sts_done_reg,
    sts_done,
    \ph_reg[0]_rep__0 ,
    \ph_reg[0]_rep__0_0 ,
    aresetn,
    pw_w_reg_r8_0_15_0_7_0,
    start_pulse,
    \state_reg[0]_0 ,
    \state_reg[0]_1 ,
    \ab_reg[0] ,
    m_axis_tready,
    \ab_reg[0]_0 ,
    \ab_reg[0]_1 ,
    \rd_idx_reg[0] ,
    \rd_idx_reg[0]_0 ,
    \ab_reg[0]_2 ,
    o_fin,
    o_fin_reg_1,
    \asm_w_reg[7] ,
    \rd0_addr_reg[0] );
  output [1:0]Q;
  output [0:0]ADDRB;
  output h_we;
  output \srst_cnt_reg[2] ;
  output [0:0]D;
  output sts_done0;
  output [0:0]E;
  output [0:0]\FSM_onehot_state_reg[4] ;
  output \ld_b_reg[0] ;
  output [0:0]\ab_reg[1] ;
  output [0:0]o_fin_reg;
  output o_fin_reg_0;
  output [7:0]\rd_idx_reg[8] ;
  input aclk;
  input [2:0]\ld_b_reg[0]_0 ;
  input [0:0]data0;
  input [6:0]\rdata_reg[31] ;
  input \isr_reg[0] ;
  input [0:0]s_axi_awaddr;
  input [0:0]\isr_reg[0]_0 ;
  input [1:0]s_axi_wdata;
  input [3:0]\state_reg[0] ;
  input sts_done_reg;
  input sts_done;
  input \ph_reg[0]_rep__0 ;
  input [1:0]\ph_reg[0]_rep__0_0 ;
  input aresetn;
  input [31:0]pw_w_reg_r8_0_15_0_7_0;
  input start_pulse;
  input \state_reg[0]_0 ;
  input \state_reg[0]_1 ;
  input [1:0]\ab_reg[0] ;
  input m_axis_tready;
  input \ab_reg[0]_0 ;
  input \ab_reg[0]_1 ;
  input \rd_idx_reg[0] ;
  input \rd_idx_reg[0]_0 ;
  input \ab_reg[0]_2 ;
  input o_fin;
  input [0:0]o_fin_reg_1;
  input [11:0]\asm_w_reg[7] ;
  input \rd0_addr_reg[0] ;

  wire [7:0]A;
  wire [0:0]ADDRB;
  wire [0:0]D;
  wire [0:0]E;
  wire [0:0]\FSM_onehot_state_reg[4] ;
  wire [1:0]Q;
  wire [1:0]\ab_reg[0] ;
  wire \ab_reg[0]_0 ;
  wire \ab_reg[0]_1 ;
  wire \ab_reg[0]_2 ;
  wire [0:0]\ab_reg[1] ;
  wire aclk;
  wire aresetn;
  wire [11:0]\asm_w_reg[7] ;
  wire [0:0]data0;
  wire dw_w_reg_r1_0_63_0_6_i_15_n_0;
  wire dw_w_reg_r1_0_63_0_6_i_16_n_0;
  wire dw_w_reg_r1_0_63_0_6_i_17_n_0;
  wire dw_w_reg_r1_0_63_0_6_i_18_n_0;
  wire [15:0]\g_mul[0].pm ;
  wire [15:0]\g_mul[1].pm ;
  wire [15:0]\g_mul[2].pm ;
  wire [15:0]\g_mul[3].pm ;
  wire [15:0]\g_mul[4].pm ;
  wire [15:0]\g_mul[5].pm ;
  wire [15:0]\g_mul[6].pm ;
  wire [15:0]\g_mul[7].pm ;
  wire [6:2]h_addr;
  wire [7:0]h_data;
  wire h_we;
  wire idle;
  wire \isr_reg[0] ;
  wire [0:0]\isr_reg[0]_0 ;
  wire \ld_b_reg[0] ;
  wire [2:0]\ld_b_reg[0]_0 ;
  wire m_axis_tready;
  wire mode_sel;
  wire o_fin;
  wire [0:0]o_fin_reg;
  wire o_fin_reg_0;
  wire [0:0]o_fin_reg_1;
  wire op_valid;
  wire p_15_in;
  wire p_17_in;
  wire [3:2]p_2_in;
  wire [31:31]pe_s0;
  wire [31:31]pe_s1;
  wire [8:8]pe_tag;
  wire \ph_reg[0]_rep__0 ;
  wire [1:0]\ph_reg[0]_rep__0_0 ;
  wire [5:0]pix_idx;
  wire pw_w_reg_r1_0_15_0_7_i_3_n_0;
  wire pw_w_reg_r1_0_15_0_7_n_0;
  wire pw_w_reg_r1_0_15_0_7_n_1;
  wire pw_w_reg_r1_0_15_0_7_n_2;
  wire pw_w_reg_r1_0_15_0_7_n_3;
  wire pw_w_reg_r1_0_15_0_7_n_4;
  wire pw_w_reg_r1_0_15_0_7_n_5;
  wire pw_w_reg_r1_0_15_0_7_n_6;
  wire pw_w_reg_r1_0_15_0_7_n_7;
  wire pw_w_reg_r2_0_15_0_7_n_0;
  wire pw_w_reg_r2_0_15_0_7_n_1;
  wire pw_w_reg_r2_0_15_0_7_n_2;
  wire pw_w_reg_r2_0_15_0_7_n_3;
  wire pw_w_reg_r2_0_15_0_7_n_4;
  wire pw_w_reg_r2_0_15_0_7_n_5;
  wire pw_w_reg_r2_0_15_0_7_n_6;
  wire pw_w_reg_r2_0_15_0_7_n_7;
  wire pw_w_reg_r3_0_15_0_7_n_0;
  wire pw_w_reg_r3_0_15_0_7_n_1;
  wire pw_w_reg_r3_0_15_0_7_n_2;
  wire pw_w_reg_r3_0_15_0_7_n_3;
  wire pw_w_reg_r3_0_15_0_7_n_4;
  wire pw_w_reg_r3_0_15_0_7_n_5;
  wire pw_w_reg_r3_0_15_0_7_n_6;
  wire pw_w_reg_r3_0_15_0_7_n_7;
  wire pw_w_reg_r4_0_15_0_7_n_0;
  wire pw_w_reg_r4_0_15_0_7_n_1;
  wire pw_w_reg_r4_0_15_0_7_n_2;
  wire pw_w_reg_r4_0_15_0_7_n_3;
  wire pw_w_reg_r4_0_15_0_7_n_4;
  wire pw_w_reg_r4_0_15_0_7_n_5;
  wire pw_w_reg_r4_0_15_0_7_n_6;
  wire pw_w_reg_r4_0_15_0_7_n_7;
  wire pw_w_reg_r5_0_15_0_7_n_0;
  wire pw_w_reg_r5_0_15_0_7_n_1;
  wire pw_w_reg_r5_0_15_0_7_n_2;
  wire pw_w_reg_r5_0_15_0_7_n_3;
  wire pw_w_reg_r5_0_15_0_7_n_4;
  wire pw_w_reg_r5_0_15_0_7_n_5;
  wire pw_w_reg_r5_0_15_0_7_n_6;
  wire pw_w_reg_r5_0_15_0_7_n_7;
  wire pw_w_reg_r6_0_15_0_7_n_0;
  wire pw_w_reg_r6_0_15_0_7_n_1;
  wire pw_w_reg_r6_0_15_0_7_n_2;
  wire pw_w_reg_r6_0_15_0_7_n_3;
  wire pw_w_reg_r6_0_15_0_7_n_4;
  wire pw_w_reg_r6_0_15_0_7_n_5;
  wire pw_w_reg_r6_0_15_0_7_n_6;
  wire pw_w_reg_r6_0_15_0_7_n_7;
  wire pw_w_reg_r7_0_15_0_7_n_0;
  wire pw_w_reg_r7_0_15_0_7_n_1;
  wire pw_w_reg_r7_0_15_0_7_n_2;
  wire pw_w_reg_r7_0_15_0_7_n_3;
  wire pw_w_reg_r7_0_15_0_7_n_4;
  wire pw_w_reg_r7_0_15_0_7_n_5;
  wire pw_w_reg_r7_0_15_0_7_n_6;
  wire pw_w_reg_r7_0_15_0_7_n_7;
  wire [31:0]pw_w_reg_r8_0_15_0_7_0;
  wire pw_w_reg_r8_0_15_0_7_n_0;
  wire pw_w_reg_r8_0_15_0_7_n_1;
  wire pw_w_reg_r8_0_15_0_7_n_2;
  wire pw_w_reg_r8_0_15_0_7_n_3;
  wire pw_w_reg_r8_0_15_0_7_n_4;
  wire pw_w_reg_r8_0_15_0_7_n_5;
  wire pw_w_reg_r8_0_15_0_7_n_6;
  wire pw_w_reg_r8_0_15_0_7_n_7;
  wire [7:0]q_d0;
  wire [7:0]q_d1;
  wire [5:0]q_tag;
  wire [5:0]rd0_addr;
  wire \rd0_addr_reg[0] ;
  wire [5:0]rd1_addr;
  wire \rd_idx_reg[0] ;
  wire \rd_idx_reg[0]_0 ;
  wire [7:0]\rd_idx_reg[8] ;
  wire [31:0]rdata;
  wire [6:0]\rdata_reg[31] ;
  wire [0:0]s_axi_awaddr;
  wire [1:0]s_axi_wdata;
  wire sh_en;
  wire \srst_cnt_reg[2] ;
  wire start_pulse;
  wire [3:0]\state_reg[0] ;
  wire \state_reg[0]_0 ;
  wire \state_reg[0]_1 ;
  wire sts_done;
  wire sts_done0;
  wire sts_done_reg;
  wire u_bank0_n_10;
  wire u_bank0_n_11;
  wire u_bank0_n_17;
  wire u_bank0_n_18;
  wire u_bank0_n_19;
  wire u_bank0_n_9;
  wire u_bank1_n_0;
  wire u_bank1_n_1;
  wire u_bank1_n_10;
  wire u_bank1_n_11;
  wire u_bank1_n_12;
  wire u_bank1_n_13;
  wire u_bank1_n_14;
  wire u_bank1_n_15;
  wire u_bank1_n_16;
  wire u_bank1_n_17;
  wire u_bank1_n_18;
  wire u_bank1_n_19;
  wire u_bank1_n_2;
  wire u_bank1_n_20;
  wire u_bank1_n_21;
  wire u_bank1_n_22;
  wire u_bank1_n_23;
  wire u_bank1_n_24;
  wire u_bank1_n_25;
  wire u_bank1_n_26;
  wire u_bank1_n_27;
  wire u_bank1_n_28;
  wire u_bank1_n_29;
  wire u_bank1_n_3;
  wire u_bank1_n_30;
  wire u_bank1_n_31;
  wire u_bank1_n_32;
  wire u_bank1_n_33;
  wire u_bank1_n_34;
  wire u_bank1_n_4;
  wire u_bank1_n_43;
  wire u_bank1_n_44;
  wire u_bank1_n_45;
  wire u_bank1_n_46;
  wire u_bank1_n_47;
  wire u_bank1_n_48;
  wire u_bank1_n_49;
  wire u_bank1_n_5;
  wire u_bank1_n_50;
  wire u_bank1_n_51;
  wire u_bank1_n_52;
  wire u_bank1_n_53;
  wire u_bank1_n_54;
  wire u_bank1_n_55;
  wire u_bank1_n_56;
  wire u_bank1_n_6;
  wire u_bank1_n_7;
  wire u_bank1_n_8;
  wire u_bank1_n_9;
  wire u_ctrl_n_100;
  wire u_ctrl_n_101;
  wire u_ctrl_n_102;
  wire u_ctrl_n_103;
  wire u_ctrl_n_104;
  wire u_ctrl_n_105;
  wire u_ctrl_n_106;
  wire u_ctrl_n_107;
  wire u_ctrl_n_108;
  wire u_ctrl_n_109;
  wire u_ctrl_n_110;
  wire u_ctrl_n_111;
  wire u_ctrl_n_112;
  wire u_ctrl_n_113;
  wire u_ctrl_n_114;
  wire u_ctrl_n_115;
  wire u_ctrl_n_116;
  wire u_ctrl_n_117;
  wire u_ctrl_n_118;
  wire u_ctrl_n_119;
  wire u_ctrl_n_120;
  wire u_ctrl_n_121;
  wire u_ctrl_n_122;
  wire u_ctrl_n_123;
  wire u_ctrl_n_124;
  wire u_ctrl_n_125;
  wire u_ctrl_n_126;
  wire u_ctrl_n_127;
  wire u_ctrl_n_128;
  wire u_ctrl_n_129;
  wire u_ctrl_n_130;
  wire u_ctrl_n_131;
  wire u_ctrl_n_132;
  wire u_ctrl_n_133;
  wire u_ctrl_n_134;
  wire u_ctrl_n_135;
  wire u_ctrl_n_136;
  wire u_ctrl_n_137;
  wire u_ctrl_n_138;
  wire u_ctrl_n_139;
  wire u_ctrl_n_140;
  wire u_ctrl_n_141;
  wire u_ctrl_n_142;
  wire u_ctrl_n_143;
  wire u_ctrl_n_144;
  wire u_ctrl_n_145;
  wire u_ctrl_n_146;
  wire u_ctrl_n_147;
  wire u_ctrl_n_148;
  wire u_ctrl_n_149;
  wire u_ctrl_n_150;
  wire u_ctrl_n_151;
  wire u_ctrl_n_152;
  wire u_ctrl_n_153;
  wire u_ctrl_n_154;
  wire u_ctrl_n_155;
  wire u_ctrl_n_156;
  wire u_ctrl_n_157;
  wire u_ctrl_n_158;
  wire u_ctrl_n_159;
  wire u_ctrl_n_160;
  wire u_ctrl_n_163;
  wire u_ctrl_n_189;
  wire u_ctrl_n_190;
  wire u_ctrl_n_191;
  wire u_ctrl_n_192;
  wire u_ctrl_n_195;
  wire u_ctrl_n_197;
  wire u_ctrl_n_198;
  wire u_ctrl_n_199;
  wire u_ctrl_n_200;
  wire u_ctrl_n_201;
  wire u_ctrl_n_202;
  wire u_ctrl_n_203;
  wire u_ctrl_n_204;
  wire u_ctrl_n_269;
  wire u_ctrl_n_270;
  wire u_ctrl_n_271;
  wire u_ctrl_n_272;
  wire u_ctrl_n_273;
  wire u_ctrl_n_274;
  wire u_ctrl_n_275;
  wire u_ctrl_n_276;
  wire u_ctrl_n_278;
  wire u_ctrl_n_67;
  wire u_ctrl_n_68;
  wire u_ctrl_n_69;
  wire u_ctrl_n_70;
  wire u_ctrl_n_71;
  wire u_ctrl_n_72;
  wire u_ctrl_n_73;
  wire u_ctrl_n_74;
  wire u_ctrl_n_75;
  wire u_ctrl_n_76;
  wire u_ctrl_n_77;
  wire u_ctrl_n_78;
  wire u_ctrl_n_79;
  wire u_ctrl_n_80;
  wire u_ctrl_n_81;
  wire u_ctrl_n_82;
  wire u_ctrl_n_83;
  wire u_ctrl_n_84;
  wire u_ctrl_n_85;
  wire u_ctrl_n_86;
  wire u_ctrl_n_87;
  wire u_ctrl_n_88;
  wire u_ctrl_n_89;
  wire u_ctrl_n_90;
  wire u_ctrl_n_91;
  wire u_ctrl_n_92;
  wire u_ctrl_n_93;
  wire u_ctrl_n_94;
  wire u_ctrl_n_95;
  wire u_ctrl_n_96;
  wire u_ctrl_n_97;
  wire u_ctrl_n_98;
  wire u_ctrl_n_99;
  wire u_lb_n_0;
  wire u_lb_n_1;
  wire u_lb_n_100;
  wire u_lb_n_101;
  wire u_lb_n_102;
  wire u_lb_n_103;
  wire u_lb_n_104;
  wire u_lb_n_105;
  wire u_lb_n_106;
  wire u_lb_n_107;
  wire u_lb_n_108;
  wire u_lb_n_109;
  wire u_lb_n_110;
  wire u_lb_n_111;
  wire u_lb_n_112;
  wire u_lb_n_113;
  wire u_lb_n_114;
  wire u_lb_n_115;
  wire u_lb_n_116;
  wire u_lb_n_117;
  wire u_lb_n_118;
  wire u_lb_n_119;
  wire u_lb_n_120;
  wire u_lb_n_121;
  wire u_lb_n_122;
  wire u_lb_n_123;
  wire u_lb_n_124;
  wire u_lb_n_125;
  wire u_lb_n_126;
  wire u_lb_n_127;
  wire u_lb_n_128;
  wire u_lb_n_129;
  wire u_lb_n_130;
  wire u_lb_n_131;
  wire u_lb_n_132;
  wire u_lb_n_133;
  wire u_lb_n_134;
  wire u_lb_n_135;
  wire u_lb_n_136;
  wire u_lb_n_137;
  wire u_lb_n_138;
  wire u_lb_n_139;
  wire u_lb_n_140;
  wire u_lb_n_141;
  wire u_lb_n_142;
  wire u_lb_n_143;
  wire u_lb_n_144;
  wire u_lb_n_145;
  wire u_lb_n_146;
  wire u_lb_n_147;
  wire u_lb_n_148;
  wire u_lb_n_149;
  wire u_lb_n_150;
  wire u_lb_n_151;
  wire u_lb_n_152;
  wire u_lb_n_153;
  wire u_lb_n_154;
  wire u_lb_n_155;
  wire u_lb_n_156;
  wire u_lb_n_157;
  wire u_lb_n_158;
  wire u_lb_n_2;
  wire u_lb_n_223;
  wire u_lb_n_224;
  wire u_lb_n_225;
  wire u_lb_n_226;
  wire u_lb_n_227;
  wire u_lb_n_228;
  wire u_lb_n_229;
  wire u_lb_n_230;
  wire u_lb_n_231;
  wire u_lb_n_232;
  wire u_lb_n_233;
  wire u_lb_n_234;
  wire u_lb_n_235;
  wire u_lb_n_236;
  wire u_lb_n_237;
  wire u_lb_n_238;
  wire u_lb_n_239;
  wire u_lb_n_240;
  wire u_lb_n_241;
  wire u_lb_n_242;
  wire u_lb_n_243;
  wire u_lb_n_244;
  wire u_lb_n_245;
  wire u_lb_n_246;
  wire u_lb_n_247;
  wire u_lb_n_248;
  wire u_lb_n_249;
  wire u_lb_n_250;
  wire u_lb_n_251;
  wire u_lb_n_252;
  wire u_lb_n_253;
  wire u_lb_n_254;
  wire u_lb_n_255;
  wire u_lb_n_256;
  wire u_lb_n_257;
  wire u_lb_n_258;
  wire u_lb_n_259;
  wire u_lb_n_3;
  wire u_lb_n_4;
  wire u_lb_n_46;
  wire u_lb_n_47;
  wire u_lb_n_48;
  wire u_lb_n_49;
  wire u_lb_n_5;
  wire u_lb_n_50;
  wire u_lb_n_51;
  wire u_lb_n_52;
  wire u_lb_n_53;
  wire u_lb_n_54;
  wire u_lb_n_55;
  wire u_lb_n_56;
  wire u_lb_n_57;
  wire u_lb_n_58;
  wire u_lb_n_59;
  wire u_lb_n_60;
  wire u_lb_n_61;
  wire u_lb_n_62;
  wire u_lb_n_63;
  wire u_lb_n_64;
  wire u_lb_n_65;
  wire u_lb_n_66;
  wire u_lb_n_67;
  wire u_lb_n_68;
  wire u_lb_n_69;
  wire u_lb_n_70;
  wire u_lb_n_71;
  wire u_lb_n_72;
  wire u_lb_n_73;
  wire u_lb_n_74;
  wire u_lb_n_75;
  wire u_lb_n_76;
  wire u_lb_n_77;
  wire u_lb_n_78;
  wire u_lb_n_79;
  wire u_lb_n_80;
  wire u_lb_n_81;
  wire u_lb_n_82;
  wire u_lb_n_83;
  wire u_lb_n_84;
  wire u_lb_n_85;
  wire u_lb_n_86;
  wire u_lb_n_87;
  wire u_lb_n_88;
  wire u_lb_n_89;
  wire u_lb_n_90;
  wire u_lb_n_91;
  wire u_lb_n_92;
  wire u_lb_n_93;
  wire u_lb_n_94;
  wire u_lb_n_95;
  wire u_lb_n_96;
  wire u_lb_n_97;
  wire u_lb_n_98;
  wire u_lb_n_99;
  wire u_pe_n_0;
  wire u_pe_n_1;
  wire u_pe_n_12;
  wire u_pe_n_13;
  wire u_pe_n_14;
  wire u_pe_n_15;
  wire u_pe_n_16;
  wire u_pe_n_17;
  wire u_pe_n_18;
  wire u_pe_n_19;
  wire u_pe_n_2;
  wire u_pe_n_20;
  wire u_pe_n_21;
  wire u_pe_n_22;
  wire u_pe_n_23;
  wire u_pe_n_24;
  wire u_pe_n_25;
  wire u_pe_n_26;
  wire u_pe_n_27;
  wire u_pe_n_28;
  wire u_pe_n_29;
  wire u_pe_n_3;
  wire u_pe_n_30;
  wire u_pe_n_31;
  wire u_pe_n_32;
  wire u_pe_n_33;
  wire u_pe_n_34;
  wire u_pe_n_35;
  wire u_pe_n_36;
  wire u_pe_n_37;
  wire u_pe_n_38;
  wire u_pe_n_39;
  wire u_pe_n_4;
  wire u_pe_n_40;
  wire u_pe_n_41;
  wire u_pe_n_42;
  wire u_pe_n_43;
  wire u_pe_n_44;
  wire u_pe_n_45;
  wire u_pe_n_46;
  wire u_pe_n_47;
  wire u_pe_n_48;
  wire u_pe_n_49;
  wire u_pe_n_5;
  wire u_pe_n_50;
  wire u_pe_n_51;
  wire u_pe_n_52;
  wire u_pe_n_53;
  wire u_pe_n_54;
  wire u_pe_n_55;
  wire u_pe_n_56;
  wire u_pe_n_57;
  wire u_pe_n_58;
  wire u_pe_n_6;
  wire u_pe_n_7;
  wire u_pe_n_9;
  wire u_q0_n_10;
  wire u_q0_n_11;
  wire u_q0_n_12;
  wire u_q0_n_13;
  wire u_q0_n_6;
  wire u_q0_n_7;
  wire u_q0_n_8;
  wire u_q0_n_9;
  wire [69:0]w_flat;
  wire [7:0]w_flat0;
  wire [7:0]w_flat010_out;
  wire [7:0]w_flat012_out;
  wire [7:0]w_flat014_out;
  wire [7:0]w_flat016_out;
  wire [7:0]w_flat02_out;
  wire [7:0]w_flat04_out;
  wire [7:0]w_flat06_out;
  wire [7:0]w_flat08_out;
  wire [5:0]wa0;
  wire [31:16]wd0;
  wire [3:0]we0;
  wire [3:0]we1;
  wire [71:0]x_flat;
  wire NLW_dw_w_reg_r1_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r1_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r2_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r2_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r3_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r3_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r4_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r4_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r5_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r5_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r6_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r6_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r7_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r7_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r8_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r8_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_dw_w_reg_r9_0_63_0_6_DOH_UNCONNECTED;
  wire NLW_dw_w_reg_r9_0_63_7_7_SPO_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r1_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r1_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r1_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r1_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r2_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r2_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r2_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r2_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r3_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r3_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r3_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r3_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r4_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r4_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r4_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r4_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r5_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r5_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r5_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r5_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r6_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r6_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r6_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r6_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r7_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r7_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r7_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r7_0_15_0_7_DOH_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r8_0_15_0_7_DOE_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r8_0_15_0_7_DOF_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r8_0_15_0_7_DOG_UNCONNECTED;
  wire [1:0]NLW_pw_w_reg_r8_0_15_0_7_DOH_UNCONNECTED;

  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r1_0_63_0_6
       (.ADDRA({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRB({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRC({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRD({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRE({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRF({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRG({1'b0,Q[1],u_ctrl_n_278,1'b0,Q[1],u_ctrl_n_278}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat0[0]),
        .DOB(w_flat0[1]),
        .DOC(w_flat0[2]),
        .DOD(w_flat0[3]),
        .DOE(w_flat0[4]),
        .DOF(w_flat0[5]),
        .DOG(w_flat0[6]),
        .DOH(NLW_dw_w_reg_r1_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  LUT6 #(
    .INIT(64'h0000000015555555)) 
    dw_w_reg_r1_0_63_0_6_i_15
       (.I0(\rdata_reg[31] [6]),
        .I1(\rdata_reg[31] [2]),
        .I2(u_bank0_n_18),
        .I3(\rdata_reg[31] [3]),
        .I4(\rdata_reg[31] [4]),
        .I5(\rdata_reg[31] [5]),
        .O(dw_w_reg_r1_0_63_0_6_i_15_n_0));
  LUT6 #(
    .INIT(64'h0000000001000101)) 
    dw_w_reg_r1_0_63_0_6_i_16
       (.I0(h_addr[3]),
        .I1(h_addr[2]),
        .I2(\rdata_reg[31] [6]),
        .I3(dw_w_reg_r1_0_63_0_6_i_18_n_0),
        .I4(\rdata_reg[31] [4]),
        .I5(\rdata_reg[31] [5]),
        .O(dw_w_reg_r1_0_63_0_6_i_16_n_0));
  LUT6 #(
    .INIT(64'h00000000000002AA)) 
    dw_w_reg_r1_0_63_0_6_i_17
       (.I0(h_we),
        .I1(u_bank0_n_18),
        .I2(\rdata_reg[31] [2]),
        .I3(\rdata_reg[31] [3]),
        .I4(u_bank0_n_17),
        .I5(\srst_cnt_reg[2] ),
        .O(dw_w_reg_r1_0_63_0_6_i_17_n_0));
  LUT4 #(
    .INIT(16'h57FF)) 
    dw_w_reg_r1_0_63_0_6_i_18
       (.I0(\rdata_reg[31] [2]),
        .I1(\rdata_reg[31] [0]),
        .I2(\rdata_reg[31] [1]),
        .I3(\rdata_reg[31] [3]),
        .O(dw_w_reg_r1_0_63_0_6_i_18_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r1_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r1_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat0[7]),
        .DPRA0(u_ctrl_n_278),
        .DPRA1(Q[1]),
        .DPRA2(1'b0),
        .DPRA3(u_ctrl_n_278),
        .DPRA4(Q[1]),
        .DPRA5(1'b0),
        .SPO(NLW_dw_w_reg_r1_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r2_0_63_0_6
       (.ADDRA({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRB({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRC({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRD({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRE({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRF({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRG({1'b0,Q[1],ADDRB,u_ctrl_n_160,data0,u_ctrl_n_159}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat02_out[0]),
        .DOB(w_flat02_out[1]),
        .DOC(w_flat02_out[2]),
        .DOD(w_flat02_out[3]),
        .DOE(w_flat02_out[4]),
        .DOF(w_flat02_out[5]),
        .DOG(w_flat02_out[6]),
        .DOH(NLW_dw_w_reg_r2_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r2_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r2_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat02_out[7]),
        .DPRA0(u_ctrl_n_159),
        .DPRA1(data0),
        .DPRA2(u_ctrl_n_160),
        .DPRA3(ADDRB),
        .DPRA4(Q[1]),
        .DPRA5(1'b0),
        .SPO(NLW_dw_w_reg_r2_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r3_0_63_0_6
       (.ADDRA({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRB({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRC({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRD({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRE({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRF({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRG({1'b0,Q[1],u_ctrl_n_278,Q[1],p_2_in[2],u_ctrl_n_278}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat04_out[0]),
        .DOB(w_flat04_out[1]),
        .DOC(w_flat04_out[2]),
        .DOD(w_flat04_out[3]),
        .DOE(w_flat04_out[4]),
        .DOF(w_flat04_out[5]),
        .DOG(w_flat04_out[6]),
        .DOH(NLW_dw_w_reg_r3_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r3_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r3_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat04_out[7]),
        .DPRA0(Q[0]),
        .DPRA1(p_2_in[2]),
        .DPRA2(Q[1]),
        .DPRA3(u_ctrl_n_278),
        .DPRA4(Q[1]),
        .DPRA5(1'b0),
        .SPO(NLW_dw_w_reg_r3_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r4_0_63_0_6
       (.ADDRA({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRB({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRC({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRD({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRE({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRF({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRG({1'b0,Q[1],ADDRB,u_ctrl_n_189,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat06_out[0]),
        .DOB(w_flat06_out[1]),
        .DOC(w_flat06_out[2]),
        .DOD(w_flat06_out[3]),
        .DOE(w_flat06_out[4]),
        .DOF(w_flat06_out[5]),
        .DOG(w_flat06_out[6]),
        .DOH(NLW_dw_w_reg_r4_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r4_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r4_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat06_out[7]),
        .DPRA0(u_ctrl_n_159),
        .DPRA1(u_ctrl_n_158),
        .DPRA2(u_ctrl_n_189),
        .DPRA3(ADDRB),
        .DPRA4(Q[1]),
        .DPRA5(1'b0),
        .SPO(NLW_dw_w_reg_r4_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r5_0_63_0_6
       (.ADDRA({1'b0,Q[1],ADDRB,1'b1,Q[1],ADDRB}),
        .ADDRB({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],ADDRB}),
        .ADDRC({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],u_ctrl_n_278}),
        .ADDRD({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],u_ctrl_n_278}),
        .ADDRE({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],u_ctrl_n_278}),
        .ADDRF({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],u_ctrl_n_278}),
        .ADDRG({1'b0,Q[1],u_ctrl_n_278,1'b1,Q[1],u_ctrl_n_278}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat08_out[0]),
        .DOB(w_flat08_out[1]),
        .DOC(w_flat08_out[2]),
        .DOD(w_flat08_out[3]),
        .DOE(w_flat08_out[4]),
        .DOF(w_flat08_out[5]),
        .DOG(w_flat08_out[6]),
        .DOH(NLW_dw_w_reg_r5_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r5_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r5_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat08_out[7]),
        .DPRA0(u_ctrl_n_278),
        .DPRA1(Q[1]),
        .DPRA2(1'b1),
        .DPRA3(u_ctrl_n_278),
        .DPRA4(Q[1]),
        .DPRA5(1'b0),
        .SPO(NLW_dw_w_reg_r5_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r6_0_63_0_6
       (.ADDRA({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRB({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRC({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRD({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRE({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRF({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRG({u_ctrl_n_160,u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192,data0,u_ctrl_n_159}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat010_out[0]),
        .DOB(w_flat010_out[1]),
        .DOC(w_flat010_out[2]),
        .DOD(w_flat010_out[3]),
        .DOE(w_flat010_out[4]),
        .DOF(w_flat010_out[5]),
        .DOG(w_flat010_out[6]),
        .DOH(NLW_dw_w_reg_r6_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r6_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r6_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat010_out[7]),
        .DPRA0(u_ctrl_n_159),
        .DPRA1(data0),
        .DPRA2(u_ctrl_n_192),
        .DPRA3(u_ctrl_n_191),
        .DPRA4(u_ctrl_n_190),
        .DPRA5(u_ctrl_n_160),
        .SPO(NLW_dw_w_reg_r6_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r7_0_63_0_6
       (.ADDRA({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRB({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRC({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRD({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRE({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRF({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRG({u_ctrl_n_160,u_ctrl_n_190,p_2_in,p_2_in[2],ADDRB}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat012_out[0]),
        .DOB(w_flat012_out[1]),
        .DOC(w_flat012_out[2]),
        .DOD(w_flat012_out[3]),
        .DOE(w_flat012_out[4]),
        .DOF(w_flat012_out[5]),
        .DOG(w_flat012_out[6]),
        .DOH(NLW_dw_w_reg_r7_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r7_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r7_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat012_out[7]),
        .DPRA0(ADDRB),
        .DPRA1(p_2_in[2]),
        .DPRA2(p_2_in[2]),
        .DPRA3(p_2_in[3]),
        .DPRA4(u_ctrl_n_190),
        .DPRA5(u_ctrl_n_160),
        .SPO(NLW_dw_w_reg_r7_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r8_0_63_0_6
       (.ADDRA({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRB({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRC({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRD({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRE({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRF({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRG({u_ctrl_n_155,data0,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat014_out[0]),
        .DOB(w_flat014_out[1]),
        .DOC(w_flat014_out[2]),
        .DOD(w_flat014_out[3]),
        .DOE(w_flat014_out[4]),
        .DOF(w_flat014_out[5]),
        .DOG(w_flat014_out[6]),
        .DOH(NLW_dw_w_reg_r8_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r8_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r8_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat014_out[7]),
        .DPRA0(u_ctrl_n_159),
        .DPRA1(u_ctrl_n_158),
        .DPRA2(u_ctrl_n_157),
        .DPRA3(u_ctrl_n_156),
        .DPRA4(data0),
        .DPRA5(u_ctrl_n_155),
        .SPO(NLW_dw_w_reg_r8_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "dw_conv_top/dw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "6" *) 
  RAM64M8 dw_w_reg_r9_0_63_0_6
       (.ADDRA({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRB({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRC({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRD({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRE({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRF({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRG({u_ctrl_n_160,data0,u_ctrl_n_159,1'b0,Q[1],ADDRB}),
        .ADDRH({h_addr[5:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[0]),
        .DIB(h_data[1]),
        .DIC(h_data[2]),
        .DID(h_data[3]),
        .DIE(h_data[4]),
        .DIF(h_data[5]),
        .DIG(h_data[6]),
        .DIH(1'b0),
        .DOA(w_flat016_out[0]),
        .DOB(w_flat016_out[1]),
        .DOC(w_flat016_out[2]),
        .DOD(w_flat016_out[3]),
        .DOE(w_flat016_out[4]),
        .DOF(w_flat016_out[5]),
        .DOG(w_flat016_out[6]),
        .DOH(NLW_dw_w_reg_r9_0_63_0_6_DOH_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "288" *) 
  (* RTL_RAM_NAME = "design_1_dw_conv_accelerator_0_0/inst/u_core/dw_w_reg_r9_0_63_7_7" *) 
  (* RTL_RAM_STYLE = "NONE" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "35" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D dw_w_reg_r9_0_63_7_7
       (.A0(\ld_b_reg[0]_0 [0]),
        .A1(u_bank0_n_9),
        .A2(h_addr[2]),
        .A3(h_addr[3]),
        .A4(h_addr[4]),
        .A5(h_addr[5]),
        .D(h_data[7]),
        .DPO(w_flat016_out[7]),
        .DPRA0(ADDRB),
        .DPRA1(Q[1]),
        .DPRA2(1'b0),
        .DPRA3(u_ctrl_n_159),
        .DPRA4(data0),
        .DPRA5(u_ctrl_n_160),
        .SPO(NLW_dw_w_reg_r9_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(p_17_in));
  LUT3 #(
    .INIT(8'hFE)) 
    \ld_b[2]_i_3 
       (.I0(\ld_b_reg[0]_0 [1]),
        .I1(\ld_b_reg[0]_0 [0]),
        .I2(\ld_b_reg[0]_0 [2]),
        .O(h_we));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r1_0_15_0_7
       (.ADDRA({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRB({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRC({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRD({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRE({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRF({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRG({1'b0,u_ctrl_n_278,1'b0,1'b0,1'b0}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r1_0_15_0_7_n_0,pw_w_reg_r1_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r1_0_15_0_7_n_2,pw_w_reg_r1_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r1_0_15_0_7_n_4,pw_w_reg_r1_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r1_0_15_0_7_n_6,pw_w_reg_r1_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r1_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r1_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r1_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r1_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  LUT6 #(
    .INIT(64'h00001E0000000000)) 
    pw_w_reg_r1_0_15_0_7_i_3
       (.I0(\rdata_reg[31] [1]),
        .I1(\rdata_reg[31] [0]),
        .I2(\rdata_reg[31] [2]),
        .I3(\rdata_reg[31] [3]),
        .I4(u_bank0_n_17),
        .I5(h_we),
        .O(pw_w_reg_r1_0_15_0_7_i_3_n_0));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r2_0_15_0_7
       (.ADDRA({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRB({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRC({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRD({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRE({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRF({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRG({1'b0,u_ctrl_n_278,1'b1,1'b0,1'b0}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r2_0_15_0_7_n_0,pw_w_reg_r2_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r2_0_15_0_7_n_2,pw_w_reg_r2_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r2_0_15_0_7_n_4,pw_w_reg_r2_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r2_0_15_0_7_n_6,pw_w_reg_r2_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r2_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r2_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r2_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r2_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r3_0_15_0_7
       (.ADDRA({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRB({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRC({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRD({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRE({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRF({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRG({1'b0,ADDRB,1'b0,1'b0,1'b1}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r3_0_15_0_7_n_0,pw_w_reg_r3_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r3_0_15_0_7_n_2,pw_w_reg_r3_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r3_0_15_0_7_n_4,pw_w_reg_r3_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r3_0_15_0_7_n_6,pw_w_reg_r3_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r3_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r3_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r3_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r3_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r4_0_15_0_7
       (.ADDRA({1'b0,ADDRB,1'b1,1'b0,1'b1}),
        .ADDRB({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRC({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRD({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRE({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRF({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRG({1'b0,Q[0],1'b1,1'b0,1'b1}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r4_0_15_0_7_n_0,pw_w_reg_r4_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r4_0_15_0_7_n_2,pw_w_reg_r4_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r4_0_15_0_7_n_4,pw_w_reg_r4_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r4_0_15_0_7_n_6,pw_w_reg_r4_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r4_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r4_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r4_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r4_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r5_0_15_0_7
       (.ADDRA({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRB({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRC({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRD({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRE({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRF({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRG({1'b0,u_ctrl_n_278,1'b0,1'b1,1'b0}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r5_0_15_0_7_n_0,pw_w_reg_r5_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r5_0_15_0_7_n_2,pw_w_reg_r5_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r5_0_15_0_7_n_4,pw_w_reg_r5_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r5_0_15_0_7_n_6,pw_w_reg_r5_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r5_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r5_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r5_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r5_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r6_0_15_0_7
       (.ADDRA({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRB({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRC({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRD({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRE({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRF({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRG({1'b0,ADDRB,1'b1,1'b1,1'b0}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r6_0_15_0_7_n_0,pw_w_reg_r6_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r6_0_15_0_7_n_2,pw_w_reg_r6_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r6_0_15_0_7_n_4,pw_w_reg_r6_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r6_0_15_0_7_n_6,pw_w_reg_r6_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r6_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r6_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r6_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r6_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r7_0_15_0_7
       (.ADDRA({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRB({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRC({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRD({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRE({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRF({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRG({1'b0,ADDRB,1'b0,1'b1,1'b1}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r7_0_15_0_7_n_0,pw_w_reg_r7_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r7_0_15_0_7_n_2,pw_w_reg_r7_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r7_0_15_0_7_n_4,pw_w_reg_r7_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r7_0_15_0_7_n_6,pw_w_reg_r7_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r7_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r7_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r7_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r7_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  (* METHODOLOGY_DRC_VIOS = "" *) 
  (* RTL_RAM_BITS = "128" *) 
  (* RTL_RAM_NAME = "dw_conv_top/pw_w_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "15" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAM32M16 pw_w_reg_r8_0_15_0_7
       (.ADDRA({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRB({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRC({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRD({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRE({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRF({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRG({1'b0,Q[0],1'b1,1'b1,1'b1}),
        .ADDRH({1'b0,h_addr[3:2],u_bank0_n_9,\ld_b_reg[0]_0 [0]}),
        .DIA(h_data[1:0]),
        .DIB(h_data[3:2]),
        .DIC(h_data[5:4]),
        .DID(h_data[7:6]),
        .DIE({1'b0,1'b0}),
        .DIF({1'b0,1'b0}),
        .DIG({1'b0,1'b0}),
        .DIH({1'b0,1'b0}),
        .DOA({pw_w_reg_r8_0_15_0_7_n_0,pw_w_reg_r8_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r8_0_15_0_7_n_2,pw_w_reg_r8_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r8_0_15_0_7_n_4,pw_w_reg_r8_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r8_0_15_0_7_n_6,pw_w_reg_r8_0_15_0_7_n_7}),
        .DOE(NLW_pw_w_reg_r8_0_15_0_7_DOE_UNCONNECTED[1:0]),
        .DOF(NLW_pw_w_reg_r8_0_15_0_7_DOF_UNCONNECTED[1:0]),
        .DOG(NLW_pw_w_reg_r8_0_15_0_7_DOG_UNCONNECTED[1:0]),
        .DOH(NLW_pw_w_reg_r8_0_15_0_7_DOH_UNCONNECTED[1:0]),
        .WCLK(aclk),
        .WE(p_15_in));
  design_1_dw_conv_accelerator_0_0_pp_bram u_bank0
       (.Q(rd0_addr),
        .SR(\srst_cnt_reg[2] ),
        .aclk(aclk),
        .\asm_w_reg[7] (\asm_w_reg[7] ),
        .h_data(h_data),
        .\ld_b_reg[0] (\ld_b_reg[0] ),
        .\ld_b_reg[0]_0 (u_bank0_n_9),
        .\ld_b_reg[0]_1 (u_bank0_n_10),
        .\ld_b_reg[0]_2 (u_bank0_n_11),
        .\ld_widx_reg[0] (u_bank0_n_18),
        .\ld_widx_reg[4] (h_addr),
        .\ld_widx_reg[4]_0 (u_bank0_n_19),
        .\ld_widx_reg[6] (u_bank0_n_17),
        .mem_reg_r1_0_63_0_0_i_7(\rdata_reg[31] ),
        .mem_reg_r1_0_63_8_8_i_3_0(\ld_b_reg[0]_0 ),
        .pw_w_reg_r8_0_15_0_7(pw_w_reg_r8_0_15_0_7_0),
        .\rd_idx_reg[8] (\rd_idx_reg[8] ),
        .rdata(rdata),
        .wa0(wa0),
        .wd0(wd0),
        .we0(we0));
  design_1_dw_conv_accelerator_0_0_pp_bram_0 u_bank1
       (.A(A),
        .ADDRBWRADDR(q_tag),
        .CO(u_bank1_n_46),
        .DI({u_ctrl_n_123,u_ctrl_n_124,u_ctrl_n_125,u_ctrl_n_126,u_ctrl_n_127}),
        .DINADIN({u_q0_n_6,u_q0_n_7,u_q0_n_8,u_q0_n_9,u_q0_n_10,u_q0_n_11,u_q0_n_12,u_q0_n_13,q_d0}),
        .DOUTADOUT({u_bank1_n_0,u_bank1_n_1,u_bank1_n_2,u_bank1_n_3,u_bank1_n_4,u_bank1_n_5,u_bank1_n_6,u_bank1_n_7,u_bank1_n_8,u_bank1_n_9,u_bank1_n_10,u_bank1_n_11,u_bank1_n_12,u_bank1_n_13,u_bank1_n_14,u_bank1_n_15}),
        .DOUTBDOUT({u_bank1_n_16,u_bank1_n_17,u_bank1_n_18,u_bank1_n_19,u_bank1_n_20,u_bank1_n_21,u_bank1_n_22,u_bank1_n_23,u_bank1_n_24,u_bank1_n_25,u_bank1_n_26,u_bank1_n_27,u_bank1_n_28,u_bank1_n_29,u_bank1_n_30,u_bank1_n_31}),
        .O({u_bank1_n_47,u_bank1_n_48,u_bank1_n_49,u_bank1_n_50,u_bank1_n_51,u_bank1_n_52,u_bank1_n_53,u_bank1_n_54}),
        .Q(rd1_addr),
        .S({u_bank1_n_32,u_bank1_n_33,u_bank1_n_34}),
        .WEBWE(we1),
        .aclk(aclk),
        .\g_mul[4].pr[11]_i_15 ({u_ctrl_n_121,u_ctrl_n_122}),
        .\g_mul[4].pr[15]_i_12 (u_lb_n_142),
        .\g_mul[4].pr[15]_i_13 (u_lb_n_143),
        .\g_mul[4].pr[15]_i_14 (u_lb_n_144),
        .\g_mul[4].pr[15]_i_15 (u_lb_n_145),
        .\g_mul[4].pr[15]_i_17 (u_lb_n_146),
        .\g_mul[4].pr[15]_i_25 (u_lb_n_147),
        .\g_mul[4].pr[15]_i_9 (u_lb_n_141),
        .\g_mul[4].pr[15]_i_9_0 (u_lb_n_140),
        .\g_mul[4].pr_reg[2] (u_ctrl_n_119),
        .\g_mul[4].pr_reg[3]_i_2 (u_ctrl_n_120),
        .mem_reg_0({u_bank1_n_43,u_bank1_n_44,u_bank1_n_45}),
        .mem_reg_1(u_bank1_n_55),
        .mem_reg_2(u_bank1_n_56),
        .mode_sel(mode_sel),
        .w_flat(w_flat[39:32]),
        .w_flat02_out({pw_w_reg_r2_0_15_0_7_n_6,pw_w_reg_r2_0_15_0_7_n_7,pw_w_reg_r2_0_15_0_7_n_5,pw_w_reg_r2_0_15_0_7_n_2,pw_w_reg_r2_0_15_0_7_n_0,pw_w_reg_r2_0_15_0_7_n_1}),
        .w_flat08_out({w_flat08_out[7:6],w_flat08_out[4:3],w_flat08_out[1:0]}));
  design_1_dw_conv_accelerator_0_0_controller u_ctrl
       (.A(A),
        .ADDRA({u_ctrl_n_160,Q[1],ADDRB}),
        .ADDRBWRADDR(q_tag),
        .ADDRG({u_ctrl_n_155,u_ctrl_n_156,u_ctrl_n_157,u_ctrl_n_158,u_ctrl_n_159}),
        .CO(u_bank1_n_46),
        .D(D),
        .DI({u_ctrl_n_69,u_ctrl_n_70,u_ctrl_n_71,u_ctrl_n_72,u_ctrl_n_73}),
        .DINADIN(q_d0),
        .DOA({pw_w_reg_r1_0_15_0_7_n_0,pw_w_reg_r1_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r1_0_15_0_7_n_2,pw_w_reg_r1_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r1_0_15_0_7_n_4,pw_w_reg_r1_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r1_0_15_0_7_n_6,pw_w_reg_r1_0_15_0_7_n_7}),
        .DOUTADOUT({u_bank1_n_9,u_bank1_n_10,u_bank1_n_11,u_bank1_n_12,u_bank1_n_13,u_bank1_n_14}),
        .E(E),
        .\FSM_onehot_state_reg[4] (\FSM_onehot_state_reg[4] ),
        .O({u_bank1_n_47,u_bank1_n_48,u_bank1_n_49,u_bank1_n_50,u_bank1_n_51,u_bank1_n_52,u_bank1_n_53,u_bank1_n_54}),
        .S({u_ctrl_n_67,u_ctrl_n_68}),
        .SR(u_ctrl_n_163),
        .\ab_reg[0] (\ab_reg[0] ),
        .\ab_reg[0]_0 (\ab_reg[0]_0 ),
        .\ab_reg[0]_1 (\ab_reg[0]_1 ),
        .\ab_reg[0]_2 (\ab_reg[0]_2 ),
        .\ab_reg[1] (\ab_reg[1] ),
        .aclk(aclk),
        .aclk_0({w_flat[69:28],w_flat[26:25],w_flat[23:12],w_flat[10:9],w_flat[7:0]}),
        .aclk_1({u_ctrl_n_74,u_ctrl_n_75}),
        .aclk_10(u_ctrl_n_93),
        .aclk_11(u_ctrl_n_94),
        .aclk_12(u_ctrl_n_96),
        .aclk_13(u_ctrl_n_97),
        .aclk_14({u_ctrl_n_98,u_ctrl_n_99,u_ctrl_n_100,u_ctrl_n_101}),
        .aclk_15({u_ctrl_n_102,u_ctrl_n_103}),
        .aclk_16({u_ctrl_n_104,u_ctrl_n_105}),
        .aclk_17(u_ctrl_n_107),
        .aclk_18({u_ctrl_n_108,u_ctrl_n_109}),
        .aclk_19({u_ctrl_n_110,u_ctrl_n_111}),
        .aclk_2({u_ctrl_n_76,u_ctrl_n_77}),
        .aclk_20(u_ctrl_n_113),
        .aclk_21(u_ctrl_n_114),
        .aclk_22({u_ctrl_n_115,u_ctrl_n_116,u_ctrl_n_117,u_ctrl_n_118}),
        .aclk_23({u_ctrl_n_121,u_ctrl_n_122}),
        .aclk_24({u_ctrl_n_123,u_ctrl_n_124,u_ctrl_n_125,u_ctrl_n_126,u_ctrl_n_127}),
        .aclk_25({u_ctrl_n_128,u_ctrl_n_129}),
        .aclk_26({u_ctrl_n_130,u_ctrl_n_131,u_ctrl_n_132,u_ctrl_n_133,u_ctrl_n_134}),
        .aclk_27(u_ctrl_n_135),
        .aclk_28(u_ctrl_n_137),
        .aclk_29(u_ctrl_n_138),
        .aclk_3(u_ctrl_n_79),
        .aclk_30(u_ctrl_n_140),
        .aclk_31(u_ctrl_n_141),
        .aclk_32({u_ctrl_n_142,u_ctrl_n_143,u_ctrl_n_144,u_ctrl_n_145}),
        .aclk_33({u_ctrl_n_146,u_ctrl_n_147}),
        .aclk_34({u_ctrl_n_148,u_ctrl_n_149,u_ctrl_n_150,u_ctrl_n_151,u_ctrl_n_152}),
        .aclk_35({u_ctrl_n_197,u_ctrl_n_198}),
        .aclk_36({u_ctrl_n_199,u_ctrl_n_200}),
        .aclk_37({u_ctrl_n_201,u_ctrl_n_202}),
        .aclk_38({u_ctrl_n_203,u_ctrl_n_204}),
        .aclk_4({u_ctrl_n_80,u_ctrl_n_81}),
        .aclk_5({u_ctrl_n_82,u_ctrl_n_83}),
        .aclk_6(u_ctrl_n_85),
        .aclk_7(u_ctrl_n_86),
        .aclk_8({u_ctrl_n_87,u_ctrl_n_88,u_ctrl_n_89,u_ctrl_n_90}),
        .aclk_9(u_ctrl_n_91),
        .aresetn(aresetn),
        .dw_w_reg_r9_0_63_0_6(dw_w_reg_r1_0_63_0_6_i_16_n_0),
        .dw_w_reg_r9_0_63_0_6_0(dw_w_reg_r1_0_63_0_6_i_17_n_0),
        .\g_mul[0].pr[11]_i_10_0 (u_lb_n_255),
        .\g_mul[0].pr[11]_i_4_0 (u_lb_n_254),
        .\g_mul[0].pr[15]_i_7_0 (\g_mul[0].pm ),
        .\g_mul[0].pr_reg[15] ({u_lb_n_243,u_lb_n_244,u_lb_n_245,u_lb_n_246,u_lb_n_247,u_lb_n_248,u_lb_n_249,u_lb_n_250}),
        .\g_mul[0].pr_reg[15]_0 (u_lb_n_242),
        .\g_mul[0].pr_reg[2] ({u_lb_n_0,u_lb_n_1,u_lb_n_2,u_lb_n_3,u_lb_n_4,u_lb_n_5}),
        .\g_mul[0].pr_reg[2]_0 (u_lb_n_148),
        .\g_mul[0].pr_reg[3] ({u_lb_n_46,u_lb_n_47,u_lb_n_48,u_lb_n_49,u_lb_n_50,u_lb_n_51}),
        .\g_mul[0].pr_reg[3]_i_2_0 (u_lb_n_149),
        .\g_mul[1].pr[15]_i_10_0 ({u_ctrl_n_275,u_ctrl_n_276}),
        .\g_mul[1].pr[15]_i_19 ({pw_w_reg_r3_0_15_0_7_n_6,pw_w_reg_r3_0_15_0_7_n_7}),
        .\g_mul[1].pr[15]_i_31 ({pw_w_reg_r3_0_15_0_7_n_4,pw_w_reg_r3_0_15_0_7_n_5}),
        .\g_mul[1].pr[15]_i_32_0 ({pw_w_reg_r3_0_15_0_7_n_2,pw_w_reg_r3_0_15_0_7_n_3}),
        .\g_mul[1].pr_reg[15] (u_lb_n_253),
        .\g_mul[1].pr_reg[2] ({pw_w_reg_r3_0_15_0_7_n_0,pw_w_reg_r3_0_15_0_7_n_1}),
        .\g_mul[2].pr[15]_i_10_0 ({u_ctrl_n_273,u_ctrl_n_274}),
        .\g_mul[2].pr[15]_i_19 ({pw_w_reg_r5_0_15_0_7_n_6,pw_w_reg_r5_0_15_0_7_n_7}),
        .\g_mul[2].pr[15]_i_33 ({pw_w_reg_r5_0_15_0_7_n_4,pw_w_reg_r5_0_15_0_7_n_5}),
        .\g_mul[2].pr[3]_i_15 ({pw_w_reg_r5_0_15_0_7_n_2,pw_w_reg_r5_0_15_0_7_n_3}),
        .\g_mul[2].pr_reg[15] (u_lb_n_252),
        .\g_mul[2].pr_reg[2] ({pw_w_reg_r5_0_15_0_7_n_0,pw_w_reg_r5_0_15_0_7_n_1}),
        .\g_mul[3].pr[15]_i_10_0 ({u_ctrl_n_271,u_ctrl_n_272}),
        .\g_mul[3].pr[15]_i_19 ({pw_w_reg_r7_0_15_0_7_n_6,pw_w_reg_r7_0_15_0_7_n_7}),
        .\g_mul[3].pr[15]_i_31 ({pw_w_reg_r7_0_15_0_7_n_4,pw_w_reg_r7_0_15_0_7_n_5}),
        .\g_mul[3].pr[15]_i_32_0 ({pw_w_reg_r7_0_15_0_7_n_2,pw_w_reg_r7_0_15_0_7_n_3}),
        .\g_mul[3].pr_reg[15] (u_lb_n_251),
        .\g_mul[3].pr_reg[2] ({pw_w_reg_r7_0_15_0_7_n_0,pw_w_reg_r7_0_15_0_7_n_1}),
        .\g_mul[4].pr[11]_i_10_0 (u_bank1_n_56),
        .\g_mul[4].pr[11]_i_21 (pw_w_reg_r2_0_15_0_7_n_3),
        .\g_mul[4].pr[11]_i_4_0 (u_bank1_n_55),
        .\g_mul[4].pr[15]_i_19 ({pw_w_reg_r2_0_15_0_7_n_6,pw_w_reg_r2_0_15_0_7_n_7,pw_w_reg_r2_0_15_0_7_n_5,pw_w_reg_r2_0_15_0_7_n_2,pw_w_reg_r2_0_15_0_7_n_0,pw_w_reg_r2_0_15_0_7_n_1}),
        .\g_mul[4].pr[15]_i_31 (pw_w_reg_r2_0_15_0_7_n_4),
        .\g_mul[4].pr[15]_i_7_0 (\g_mul[4].pm ),
        .\g_mul[4].pr[3]_i_11_0 (u_lb_n_142),
        .\g_mul[4].pr[3]_i_11_1 (u_lb_n_141),
        .\g_mul[4].pr[3]_i_13_0 (u_lb_n_143),
        .\g_mul[4].pr[3]_i_13_1 (u_lb_n_145),
        .\g_mul[4].pr[3]_i_13_2 (u_lb_n_146),
        .\g_mul[4].pr[3]_i_14 (u_lb_n_144),
        .\g_mul[4].pr_reg[2] ({u_bank1_n_32,u_bank1_n_33,u_bank1_n_34}),
        .\g_mul[4].pr_reg[3] ({u_bank1_n_43,u_bank1_n_44,u_bank1_n_45}),
        .\g_mul[5].pr[11]_i_10_0 (u_lb_n_257),
        .\g_mul[5].pr[11]_i_4_0 (u_lb_n_256),
        .\g_mul[5].pr[15]_i_19 ({pw_w_reg_r4_0_15_0_7_n_6,pw_w_reg_r4_0_15_0_7_n_7}),
        .\g_mul[5].pr[15]_i_31 ({pw_w_reg_r4_0_15_0_7_n_4,pw_w_reg_r4_0_15_0_7_n_5}),
        .\g_mul[5].pr[15]_i_7_0 (\g_mul[5].pm ),
        .\g_mul[5].pr[3]_i_15 ({pw_w_reg_r4_0_15_0_7_n_2,pw_w_reg_r4_0_15_0_7_n_3}),
        .\g_mul[5].pr_reg[15] ({u_lb_n_234,u_lb_n_235,u_lb_n_236,u_lb_n_237,u_lb_n_238,u_lb_n_239,u_lb_n_240,u_lb_n_241}),
        .\g_mul[5].pr_reg[15]_0 (u_lb_n_233),
        .\g_mul[5].pr_reg[2] ({pw_w_reg_r4_0_15_0_7_n_0,pw_w_reg_r4_0_15_0_7_n_1}),
        .\g_mul[5].pr_reg[2]_0 (u_lb_n_59),
        .\g_mul[5].pr_reg[2]_1 (u_lb_n_58),
        .\g_mul[5].pr_reg[2]_2 (u_lb_n_69),
        .\g_mul[5].pr_reg[2]_3 (u_lb_n_70),
        .\g_mul[5].pr_reg[2]_4 (u_lb_n_157),
        .\g_mul[5].pr_reg[2]_5 (u_lb_n_60),
        .\g_mul[5].pr_reg[2]_6 (u_lb_n_67),
        .\g_mul[5].pr_reg[2]_7 (u_lb_n_68),
        .\g_mul[5].pr_reg[2]_8 ({u_lb_n_52,u_lb_n_53,u_lb_n_54,u_lb_n_55,u_lb_n_56,u_lb_n_57}),
        .\g_mul[5].pr_reg[2]_9 (u_lb_n_150),
        .\g_mul[5].pr_reg[3] ({u_lb_n_61,u_lb_n_62,u_lb_n_63,u_lb_n_64,u_lb_n_65,u_lb_n_66}),
        .\g_mul[5].pr_reg[3]_i_2_0 (u_lb_n_151),
        .\g_mul[6].pr[15]_i_10_0 ({u_ctrl_n_269,u_ctrl_n_270}),
        .\g_mul[6].pr[15]_i_19 ({pw_w_reg_r6_0_15_0_7_n_6,pw_w_reg_r6_0_15_0_7_n_7}),
        .\g_mul[6].pr[15]_i_33 ({pw_w_reg_r6_0_15_0_7_n_4,pw_w_reg_r6_0_15_0_7_n_5}),
        .\g_mul[6].pr[3]_i_15 ({pw_w_reg_r6_0_15_0_7_n_2,pw_w_reg_r6_0_15_0_7_n_3}),
        .\g_mul[6].pr_reg[11]_i_18 (u_lb_n_152),
        .\g_mul[6].pr_reg[15] (u_lb_n_232),
        .\g_mul[6].pr_reg[15]_i_11 (u_lb_n_154),
        .\g_mul[6].pr_reg[15]_i_2_0 (u_lb_n_77),
        .\g_mul[6].pr_reg[15]_i_2_1 (u_lb_n_153),
        .\g_mul[6].pr_reg[15]_i_8 (u_lb_n_73),
        .\g_mul[6].pr_reg[15]_i_8_0 (u_lb_n_74),
        .\g_mul[6].pr_reg[15]_i_8_1 (u_lb_n_75),
        .\g_mul[6].pr_reg[15]_i_8_2 (u_lb_n_76),
        .\g_mul[6].pr_reg[2] ({pw_w_reg_r6_0_15_0_7_n_0,pw_w_reg_r6_0_15_0_7_n_1}),
        .\g_mul[6].pr_reg[2]_0 (u_lb_n_72),
        .\g_mul[6].pr_reg[2]_1 (u_lb_n_71),
        .\g_mul[7].pr[11]_i_10_0 (u_lb_n_259),
        .\g_mul[7].pr[11]_i_4_0 (u_lb_n_258),
        .\g_mul[7].pr[15]_i_19 ({pw_w_reg_r8_0_15_0_7_n_6,pw_w_reg_r8_0_15_0_7_n_7}),
        .\g_mul[7].pr[15]_i_31 ({pw_w_reg_r8_0_15_0_7_n_4,pw_w_reg_r8_0_15_0_7_n_5}),
        .\g_mul[7].pr[15]_i_7_0 (\g_mul[7].pm ),
        .\g_mul[7].pr[3]_i_15 ({pw_w_reg_r8_0_15_0_7_n_2,pw_w_reg_r8_0_15_0_7_n_3}),
        .\g_mul[7].pr_reg[15] ({u_lb_n_224,u_lb_n_225,u_lb_n_226,u_lb_n_227,u_lb_n_228,u_lb_n_229,u_lb_n_230,u_lb_n_231}),
        .\g_mul[7].pr_reg[15]_0 (u_lb_n_223),
        .\g_mul[7].pr_reg[2] ({pw_w_reg_r8_0_15_0_7_n_0,pw_w_reg_r8_0_15_0_7_n_1}),
        .\g_mul[7].pr_reg[2]_0 (u_lb_n_85),
        .\g_mul[7].pr_reg[2]_1 (u_lb_n_84),
        .\g_mul[7].pr_reg[2]_2 (u_lb_n_95),
        .\g_mul[7].pr_reg[2]_3 (u_lb_n_96),
        .\g_mul[7].pr_reg[2]_4 (u_lb_n_158),
        .\g_mul[7].pr_reg[2]_5 (u_lb_n_86),
        .\g_mul[7].pr_reg[2]_6 (u_lb_n_93),
        .\g_mul[7].pr_reg[2]_7 (u_lb_n_94),
        .\g_mul[7].pr_reg[2]_8 ({u_lb_n_78,u_lb_n_79,u_lb_n_80,u_lb_n_81,u_lb_n_82,u_lb_n_83}),
        .\g_mul[7].pr_reg[2]_9 (u_lb_n_155),
        .\g_mul[7].pr_reg[3] ({u_lb_n_87,u_lb_n_88,u_lb_n_89,u_lb_n_90,u_lb_n_91,u_lb_n_92}),
        .\g_mul[7].pr_reg[3]_i_2_0 (u_lb_n_156),
        .\g_mul[8].pr[2]_i_19_0 (u_ctrl_n_154),
        .\g_mul[8].pr[3]_i_19_0 (u_ctrl_n_153),
        .h_data(h_data),
        .idle(idle),
        .\isr_reg[0] (\isr_reg[0] ),
        .\isr_reg[0]_0 (\isr_reg[0]_0 ),
        .m_axis_tready(m_axis_tready),
        .mem_reg(u_ctrl_n_78),
        .mem_reg_0(u_ctrl_n_84),
        .mem_reg_1(u_ctrl_n_92),
        .mem_reg_2(u_ctrl_n_95),
        .mem_reg_3(u_ctrl_n_106),
        .mem_reg_4(u_ctrl_n_112),
        .mem_reg_5(u_ctrl_n_119),
        .mem_reg_6(u_ctrl_n_120),
        .mem_reg_7(u_ctrl_n_136),
        .mem_reg_8(u_ctrl_n_139),
        .mode_sel(mode_sel),
        .o_fin(o_fin),
        .o_fin_reg(o_fin_reg),
        .o_fin_reg_0(o_fin_reg_0),
        .o_fin_reg_1(o_fin_reg_1),
        .op_valid(op_valid),
        .p_15_in(p_15_in),
        .p_17_in(p_17_in),
        .p_2_in(p_2_in),
        .\ph_reg[0]_rep_0 ({u_ctrl_n_190,u_ctrl_n_191,u_ctrl_n_192}),
        .\ph_reg[0]_rep__0_0 (u_ctrl_n_278),
        .\ph_reg[0]_rep__0_1 (\ph_reg[0]_rep__0 ),
        .\ph_reg[0]_rep__0_2 (\ph_reg[0]_rep__0_0 ),
        .\ph_reg[1]_0 (u_ctrl_n_189),
        .ph_sel(Q[0]),
        .pix_idx(pix_idx),
        .pw_w_reg_r8_0_15_0_7(dw_w_reg_r1_0_63_0_6_i_15_n_0),
        .pw_w_reg_r8_0_15_0_7_0(pw_w_reg_r1_0_15_0_7_i_3_n_0),
        .rd0_addr(rd0_addr),
        .\rd0_addr_reg[0]_0 (\rd0_addr_reg[0] ),
        .rd1_addr(rd1_addr),
        .\rd_idx_reg[0] (\rd_idx_reg[0] ),
        .\rd_idx_reg[0]_0 (\rd_idx_reg[0]_0 ),
        .\rdata_reg[31] (h_addr),
        .\rdata_reg[31]_0 (u_bank0_n_19),
        .\rdata_reg[31]_1 (\rdata_reg[31] [6:5]),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_wdata(s_axi_wdata),
        .sh_en(sh_en),
        .\srst_cnt_reg[2] (\srst_cnt_reg[2] ),
        .start_pulse(start_pulse),
        .\state_reg[0] (\state_reg[0] ),
        .\state_reg[0]_0 (\state_reg[0]_0 ),
        .\state_reg[0]_1 (\state_reg[0]_1 ),
        .sts_done(sts_done),
        .sts_done0(sts_done0),
        .sts_done_reg(sts_done_reg),
        .w_flat0(w_flat0),
        .w_flat010_out(w_flat010_out),
        .w_flat012_out(w_flat012_out),
        .w_flat014_out(w_flat014_out),
        .w_flat016_out(w_flat016_out[5:0]),
        .w_flat02_out(w_flat02_out),
        .w_flat04_out(w_flat04_out),
        .w_flat06_out(w_flat06_out),
        .w_flat08_out(w_flat08_out),
        .wa0(wa0),
        .wd0(wd0[23:16]),
        .x_flat({x_flat[71:69],x_flat[31:0]}),
        .z2_reg_0(u_ctrl_n_195));
  design_1_dw_conv_accelerator_0_0_line_buffer u_lb
       (.ADDRA({Q[1],ADDRB}),
        .CO(u_pe_n_26),
        .D(\g_mul[6].pm ),
        .DI({u_lb_n_98,u_lb_n_99,u_lb_n_100,u_lb_n_101}),
        .DOA({pw_w_reg_r1_0_15_0_7_n_0,pw_w_reg_r1_0_15_0_7_n_1}),
        .DOB({pw_w_reg_r1_0_15_0_7_n_2,pw_w_reg_r1_0_15_0_7_n_3}),
        .DOC({pw_w_reg_r1_0_15_0_7_n_4,pw_w_reg_r1_0_15_0_7_n_5}),
        .DOD({pw_w_reg_r1_0_15_0_7_n_6,pw_w_reg_r1_0_15_0_7_n_7}),
        .DOUTADOUT({u_bank1_n_0,u_bank1_n_1,u_bank1_n_2,u_bank1_n_3,u_bank1_n_4,u_bank1_n_5,u_bank1_n_6,u_bank1_n_7,u_bank1_n_8,u_bank1_n_9,u_bank1_n_10,u_bank1_n_11,u_bank1_n_12,u_bank1_n_13,u_bank1_n_14,u_bank1_n_15}),
        .DOUTBDOUT({u_bank1_n_16,u_bank1_n_17,u_bank1_n_18,u_bank1_n_19,u_bank1_n_20,u_bank1_n_21,u_bank1_n_22,u_bank1_n_23,u_bank1_n_24,u_bank1_n_25,u_bank1_n_26,u_bank1_n_27,u_bank1_n_28,u_bank1_n_29,u_bank1_n_30,u_bank1_n_31}),
        .\FSM_sequential_state_reg[2] ({u_lb_n_102,u_lb_n_103,u_lb_n_104,u_lb_n_105,u_lb_n_106,u_lb_n_107,u_lb_n_108}),
        .O({u_pe_n_27,u_pe_n_28}),
        .S(u_lb_n_97),
        .SR(u_ctrl_n_163),
        .aclk(aclk),
        .aclk_0(u_lb_n_109),
        .aclk_1(u_lb_n_117),
        .aclk_2(u_lb_n_256),
        .aclk_3(u_lb_n_257),
        .aclk_4(u_lb_n_258),
        .aclk_5(u_lb_n_259),
        .\dl1_reg[0][17]_0 (u_lb_n_133),
        .\dl1_reg[0][18]_0 (u_lb_n_132),
        .\dl1_reg[0][19]_0 (u_lb_n_131),
        .\dl1_reg[0][1]_0 (u_lb_n_139),
        .\dl1_reg[0][20]_0 (u_lb_n_130),
        .\dl1_reg[0][21]_0 (u_lb_n_129),
        .\dl1_reg[0][22]_0 (u_lb_n_128),
        .\dl1_reg[0][2]_0 (u_lb_n_138),
        .\dl1_reg[0][31]_0 (u_ctrl_n_195),
        .\dl1_reg[0][3]_0 (u_lb_n_137),
        .\dl1_reg[0][4]_0 (u_lb_n_136),
        .\dl1_reg[0][5]_0 (u_lb_n_135),
        .\dl1_reg[0][6]_0 (u_lb_n_134),
        .\dl1_reg[1][13]_0 (u_lb_n_155),
        .\dl1_reg[1][13]_1 (u_lb_n_156),
        .\dl2_reg[0][13]__0_0 (u_lb_n_150),
        .\dl2_reg[0][13]__0_1 (u_lb_n_151),
        .\dl2_reg[1][10]_0 (u_lb_n_145),
        .\dl2_reg[1][11]_0 (u_lb_n_144),
        .\dl2_reg[1][12]_0 (u_lb_n_143),
        .\dl2_reg[1][13]_0 (u_lb_n_142),
        .\dl2_reg[1][14]_0 (u_lb_n_141),
        .\dl2_reg[1][15]_0 (u_lb_n_140),
        .\dl2_reg[1][8]_0 (u_lb_n_147),
        .\dl2_reg[1][9]_0 (u_lb_n_146),
        .\g_mul[0].pr[11]_i_15 ({u_ctrl_n_69,u_ctrl_n_70,u_ctrl_n_71,u_ctrl_n_72,u_ctrl_n_73}),
        .\g_mul[0].pr[11]_i_15_0 ({u_ctrl_n_67,u_ctrl_n_68}),
        .\g_mul[0].pr[15]_i_26_0 (u_lb_n_242),
        .\g_mul[0].pr[15]_i_26_1 ({u_lb_n_243,u_lb_n_244,u_lb_n_245,u_lb_n_246,u_lb_n_247,u_lb_n_248,u_lb_n_249,u_lb_n_250}),
        .\g_mul[1].pr[11]_i_10_0 (u_ctrl_n_85),
        .\g_mul[1].pr[11]_i_10_1 (u_ctrl_n_84),
        .\g_mul[1].pr[11]_i_4_0 (u_ctrl_n_79),
        .\g_mul[1].pr[11]_i_4_1 (u_ctrl_n_78),
        .\g_mul[1].pr[11]_i_6_0 ({u_ctrl_n_87,u_ctrl_n_88,u_ctrl_n_89,u_ctrl_n_90}),
        .\g_mul[1].pr[11]_i_6_1 (u_ctrl_n_86),
        .\g_mul[1].pr[15]_i_26_0 (u_lb_n_253),
        .\g_mul[1].pr[15]_i_30_0 ({pw_w_reg_r3_0_15_0_7_n_2,pw_w_reg_r3_0_15_0_7_n_3}),
        .\g_mul[1].pr[15]_i_7_0 (\g_mul[1].pm ),
        .\g_mul[1].pr[3]_i_10_0 ({pw_w_reg_r3_0_15_0_7_n_4,pw_w_reg_r3_0_15_0_7_n_5}),
        .\g_mul[1].pr_reg[11]_i_18_0 ({pw_w_reg_r3_0_15_0_7_n_0,pw_w_reg_r3_0_15_0_7_n_1}),
        .\g_mul[1].pr_reg[15] ({u_ctrl_n_275,u_ctrl_n_276}),
        .\g_mul[1].pr_reg[15]_i_8_0 ({pw_w_reg_r3_0_15_0_7_n_6,pw_w_reg_r3_0_15_0_7_n_7}),
        .\g_mul[1].pr_reg[2] ({u_ctrl_n_76,u_ctrl_n_77}),
        .\g_mul[1].pr_reg[2]_0 ({u_ctrl_n_74,u_ctrl_n_75}),
        .\g_mul[1].pr_reg[3] ({u_ctrl_n_82,u_ctrl_n_83}),
        .\g_mul[1].pr_reg[3]_0 ({u_ctrl_n_80,u_ctrl_n_81}),
        .\g_mul[2].pr[11]_i_10_0 (u_ctrl_n_96),
        .\g_mul[2].pr[11]_i_10_1 (u_ctrl_n_95),
        .\g_mul[2].pr[11]_i_4_0 (u_ctrl_n_93),
        .\g_mul[2].pr[11]_i_4_1 (u_ctrl_n_92),
        .\g_mul[2].pr[11]_i_6_0 ({u_ctrl_n_98,u_ctrl_n_99,u_ctrl_n_100,u_ctrl_n_101}),
        .\g_mul[2].pr[11]_i_6_1 (u_ctrl_n_97),
        .\g_mul[2].pr[15]_i_26_0 (u_lb_n_252),
        .\g_mul[2].pr[15]_i_32_0 ({pw_w_reg_r5_0_15_0_7_n_2,pw_w_reg_r5_0_15_0_7_n_3}),
        .\g_mul[2].pr[15]_i_7_0 (\g_mul[2].pm ),
        .\g_mul[2].pr[2]_i_31_0 (u_ctrl_n_278),
        .\g_mul[2].pr[3]_i_10_0 ({pw_w_reg_r5_0_15_0_7_n_4,pw_w_reg_r5_0_15_0_7_n_5}),
        .\g_mul[2].pr_reg[11]_i_18_0 ({pw_w_reg_r5_0_15_0_7_n_0,pw_w_reg_r5_0_15_0_7_n_1}),
        .\g_mul[2].pr_reg[15] ({u_ctrl_n_273,u_ctrl_n_274}),
        .\g_mul[2].pr_reg[15]_i_8_0 ({pw_w_reg_r5_0_15_0_7_n_6,pw_w_reg_r5_0_15_0_7_n_7}),
        .\g_mul[2].pr_reg[2] ({u_ctrl_n_197,u_ctrl_n_198}),
        .\g_mul[2].pr_reg[2]_0 (u_ctrl_n_91),
        .\g_mul[2].pr_reg[3] ({u_ctrl_n_199,u_ctrl_n_200}),
        .\g_mul[2].pr_reg[3]_0 (u_ctrl_n_94),
        .\g_mul[3].pr[11]_i_10_0 (u_ctrl_n_113),
        .\g_mul[3].pr[11]_i_10_1 (u_ctrl_n_112),
        .\g_mul[3].pr[11]_i_4_0 (u_ctrl_n_107),
        .\g_mul[3].pr[11]_i_4_1 (u_ctrl_n_106),
        .\g_mul[3].pr[11]_i_6_0 ({u_ctrl_n_115,u_ctrl_n_116,u_ctrl_n_117,u_ctrl_n_118}),
        .\g_mul[3].pr[11]_i_6_1 (u_ctrl_n_114),
        .\g_mul[3].pr[15]_i_26_0 (u_lb_n_251),
        .\g_mul[3].pr[15]_i_30_0 ({pw_w_reg_r7_0_15_0_7_n_2,pw_w_reg_r7_0_15_0_7_n_3}),
        .\g_mul[3].pr[15]_i_7_0 (\g_mul[3].pm ),
        .\g_mul[3].pr[3]_i_10_0 ({pw_w_reg_r7_0_15_0_7_n_4,pw_w_reg_r7_0_15_0_7_n_5}),
        .\g_mul[3].pr_reg[11]_i_18_0 ({pw_w_reg_r7_0_15_0_7_n_0,pw_w_reg_r7_0_15_0_7_n_1}),
        .\g_mul[3].pr_reg[15] ({u_ctrl_n_271,u_ctrl_n_272}),
        .\g_mul[3].pr_reg[15]_i_8_0 ({pw_w_reg_r7_0_15_0_7_n_6,pw_w_reg_r7_0_15_0_7_n_7}),
        .\g_mul[3].pr_reg[2] ({u_ctrl_n_104,u_ctrl_n_105}),
        .\g_mul[3].pr_reg[2]_0 ({u_ctrl_n_102,u_ctrl_n_103}),
        .\g_mul[3].pr_reg[3] ({u_ctrl_n_110,u_ctrl_n_111}),
        .\g_mul[3].pr_reg[3]_0 ({u_ctrl_n_108,u_ctrl_n_109}),
        .\g_mul[5].pr[11]_i_15 ({u_ctrl_n_130,u_ctrl_n_131,u_ctrl_n_132,u_ctrl_n_133,u_ctrl_n_134}),
        .\g_mul[5].pr[11]_i_15_0 ({u_ctrl_n_128,u_ctrl_n_129}),
        .\g_mul[5].pr[15]_i_26_0 (u_lb_n_233),
        .\g_mul[5].pr[15]_i_26_1 ({u_lb_n_234,u_lb_n_235,u_lb_n_236,u_lb_n_237,u_lb_n_238,u_lb_n_239,u_lb_n_240,u_lb_n_241}),
        .\g_mul[5].pr[2]_i_34_0 ({u_lb_n_52,u_lb_n_53,u_lb_n_54,u_lb_n_55,u_lb_n_56,u_lb_n_57}),
        .\g_mul[5].pr[3]_i_10 ({pw_w_reg_r4_0_15_0_7_n_4,pw_w_reg_r4_0_15_0_7_n_5}),
        .\g_mul[5].pr[3]_i_11_0 ({pw_w_reg_r4_0_15_0_7_n_2,pw_w_reg_r4_0_15_0_7_n_3}),
        .\g_mul[5].pr[3]_i_27_0 ({u_lb_n_61,u_lb_n_62,u_lb_n_63,u_lb_n_64,u_lb_n_65,u_lb_n_66}),
        .\g_mul[5].pr_reg[11]_i_18 ({pw_w_reg_r4_0_15_0_7_n_0,pw_w_reg_r4_0_15_0_7_n_1}),
        .\g_mul[5].pr_reg[15]_i_8_0 ({pw_w_reg_r4_0_15_0_7_n_6,pw_w_reg_r4_0_15_0_7_n_7}),
        .\g_mul[6].pr[11]_i_10_0 (u_ctrl_n_140),
        .\g_mul[6].pr[11]_i_10_1 (u_ctrl_n_139),
        .\g_mul[6].pr[11]_i_4_0 (u_ctrl_n_137),
        .\g_mul[6].pr[11]_i_4_1 (u_ctrl_n_136),
        .\g_mul[6].pr[11]_i_6_0 ({u_ctrl_n_142,u_ctrl_n_143,u_ctrl_n_144,u_ctrl_n_145}),
        .\g_mul[6].pr[11]_i_6_1 (u_ctrl_n_141),
        .\g_mul[6].pr[15]_i_23_0 ({pw_w_reg_r6_0_15_0_7_n_6,pw_w_reg_r6_0_15_0_7_n_7}),
        .\g_mul[6].pr[15]_i_26_0 (u_lb_n_232),
        .\g_mul[6].pr[15]_i_32_0 ({pw_w_reg_r6_0_15_0_7_n_2,pw_w_reg_r6_0_15_0_7_n_3}),
        .\g_mul[6].pr[15]_i_34 ({pw_w_reg_r6_0_15_0_7_n_4,pw_w_reg_r6_0_15_0_7_n_5}),
        .\g_mul[6].pr_reg[11]_i_18_0 ({pw_w_reg_r6_0_15_0_7_n_0,pw_w_reg_r6_0_15_0_7_n_1}),
        .\g_mul[6].pr_reg[15] ({u_ctrl_n_269,u_ctrl_n_270}),
        .\g_mul[6].pr_reg[2] ({u_ctrl_n_201,u_ctrl_n_202}),
        .\g_mul[6].pr_reg[2]_0 (u_ctrl_n_135),
        .\g_mul[6].pr_reg[3] ({u_ctrl_n_203,u_ctrl_n_204}),
        .\g_mul[6].pr_reg[3]_0 (u_ctrl_n_138),
        .\g_mul[7].pr[11]_i_15 ({u_ctrl_n_148,u_ctrl_n_149,u_ctrl_n_150,u_ctrl_n_151,u_ctrl_n_152}),
        .\g_mul[7].pr[11]_i_15_0 ({u_ctrl_n_146,u_ctrl_n_147}),
        .\g_mul[7].pr[15]_i_26_0 (u_lb_n_223),
        .\g_mul[7].pr[15]_i_26_1 ({u_lb_n_224,u_lb_n_225,u_lb_n_226,u_lb_n_227,u_lb_n_228,u_lb_n_229,u_lb_n_230,u_lb_n_231}),
        .\g_mul[7].pr[2]_i_34_0 ({u_lb_n_78,u_lb_n_79,u_lb_n_80,u_lb_n_81,u_lb_n_82,u_lb_n_83}),
        .\g_mul[7].pr[3]_i_10 ({pw_w_reg_r8_0_15_0_7_n_4,pw_w_reg_r8_0_15_0_7_n_5}),
        .\g_mul[7].pr[3]_i_11_0 ({pw_w_reg_r8_0_15_0_7_n_2,pw_w_reg_r8_0_15_0_7_n_3}),
        .\g_mul[7].pr[3]_i_27_0 ({u_lb_n_87,u_lb_n_88,u_lb_n_89,u_lb_n_90,u_lb_n_91,u_lb_n_92}),
        .\g_mul[7].pr_reg[11]_i_18 ({pw_w_reg_r8_0_15_0_7_n_0,pw_w_reg_r8_0_15_0_7_n_1}),
        .\g_mul[7].pr_reg[15]_i_8_0 ({pw_w_reg_r8_0_15_0_7_n_6,pw_w_reg_r8_0_15_0_7_n_7}),
        .\g_mul[8].pr[2]_i_34 ({u_lb_n_118,u_lb_n_119,u_lb_n_120,u_lb_n_121,u_lb_n_122,u_lb_n_123,u_lb_n_124}),
        .\g_mul[8].pr[3]_i_27 ({u_lb_n_110,u_lb_n_111,u_lb_n_112,u_lb_n_113,u_lb_n_114,u_lb_n_115,u_lb_n_116}),
        .\g_mul[8].pr_reg[15] ({u_pe_n_29,u_pe_n_30,u_pe_n_31}),
        .\g_mul[8].pr_reg[15]_0 (u_pe_n_32),
        .\g_mul[8].pr_reg[15]_i_3 ({u_lb_n_125,u_lb_n_126,u_lb_n_127}),
        .\g_mul[8].pr_reg[2] (u_pe_n_54),
        .\g_mul[8].pr_reg[2]_0 (u_pe_n_50),
        .\g_mul[8].pr_reg[2]_1 (u_pe_n_46),
        .\g_mul[8].pr_reg[2]_10 (u_pe_n_48),
        .\g_mul[8].pr_reg[2]_2 (u_pe_n_49),
        .\g_mul[8].pr_reg[2]_3 (u_pe_n_45),
        .\g_mul[8].pr_reg[2]_4 (u_pe_n_53),
        .\g_mul[8].pr_reg[2]_5 (u_pe_n_55),
        .\g_mul[8].pr_reg[2]_6 (u_pe_n_51),
        .\g_mul[8].pr_reg[2]_7 (u_pe_n_47),
        .\g_mul[8].pr_reg[2]_8 (u_pe_n_56),
        .\g_mul[8].pr_reg[2]_9 (u_pe_n_52),
        .\g_mul[8].pr_reg[3]_i_2 ({w_flat[69:40],w_flat[31:28],w_flat[26:25],w_flat[23:12],w_flat[10:9],w_flat[7:0]}),
        .\g_mul[8].pr_reg[3]_i_2_0 (u_pe_n_42),
        .\g_mul[8].pr_reg[3]_i_2_1 (u_pe_n_38),
        .\g_mul[8].pr_reg[3]_i_2_10 (u_pe_n_40),
        .\g_mul[8].pr_reg[3]_i_2_11 (u_pe_n_36),
        .\g_mul[8].pr_reg[3]_i_2_2 (u_pe_n_34),
        .\g_mul[8].pr_reg[3]_i_2_3 (u_pe_n_37),
        .\g_mul[8].pr_reg[3]_i_2_4 (u_pe_n_33),
        .\g_mul[8].pr_reg[3]_i_2_5 (u_pe_n_41),
        .\g_mul[8].pr_reg[3]_i_2_6 (u_pe_n_43),
        .\g_mul[8].pr_reg[3]_i_2_7 (u_pe_n_39),
        .\g_mul[8].pr_reg[3]_i_2_8 (u_pe_n_35),
        .\g_mul[8].pr_reg[3]_i_2_9 (u_pe_n_44),
        .mem_reg({u_lb_n_0,u_lb_n_1,u_lb_n_2,u_lb_n_3,u_lb_n_4,u_lb_n_5}),
        .mem_reg_0({u_lb_n_46,u_lb_n_47,u_lb_n_48,u_lb_n_49,u_lb_n_50,u_lb_n_51}),
        .mem_reg_1(u_lb_n_58),
        .mem_reg_10(u_lb_n_73),
        .mem_reg_11(u_lb_n_74),
        .mem_reg_12(u_lb_n_75),
        .mem_reg_13(u_lb_n_76),
        .mem_reg_14(u_lb_n_77),
        .mem_reg_15(u_lb_n_84),
        .mem_reg_16(u_lb_n_85),
        .mem_reg_17(u_lb_n_86),
        .mem_reg_18(u_lb_n_93),
        .mem_reg_19(u_lb_n_94),
        .mem_reg_2(u_lb_n_59),
        .mem_reg_20(u_lb_n_95),
        .mem_reg_21(u_lb_n_96),
        .mem_reg_22(u_lb_n_148),
        .mem_reg_23(u_lb_n_149),
        .mem_reg_24(u_lb_n_152),
        .mem_reg_25(u_lb_n_153),
        .mem_reg_26(u_lb_n_154),
        .mem_reg_27(u_lb_n_157),
        .mem_reg_28(u_lb_n_158),
        .mem_reg_29(u_lb_n_254),
        .mem_reg_3(u_lb_n_60),
        .mem_reg_30(u_lb_n_255),
        .mem_reg_4(u_lb_n_67),
        .mem_reg_5(u_lb_n_68),
        .mem_reg_6(u_lb_n_69),
        .mem_reg_7(u_lb_n_70),
        .mem_reg_8(u_lb_n_71),
        .mem_reg_9(u_lb_n_72),
        .mode_sel(mode_sel),
        .ph_sel(Q[0]),
        .rdata(rdata),
        .sh_en(sh_en),
        .w_flat0(w_flat0),
        .w_flat010_out(w_flat010_out),
        .w_flat012_out(w_flat012_out),
        .w_flat014_out(w_flat014_out),
        .w_flat016_out(w_flat016_out),
        .w_flat02_out(w_flat02_out),
        .w_flat04_out(w_flat04_out),
        .w_flat06_out(w_flat06_out),
        .x_flat({x_flat[71:64],x_flat[31:0]}));
  design_1_dw_conv_accelerator_0_0_pe_array u_pe
       (.ADDRA(Q[1]),
        .CO(u_pe_n_26),
        .D(\g_mul[4].pm ),
        .DI({u_lb_n_98,u_lb_n_99,u_lb_n_100,u_lb_n_101}),
        .O({u_pe_n_27,u_pe_n_28}),
        .Q(pe_s0),
        .S(u_lb_n_97),
        .aclk(aclk),
        .\dl1_reg[0][1] (u_pe_n_36),
        .\dl1_reg[0][1]_0 (u_pe_n_48),
        .\dl1_reg[0][2] (u_pe_n_35),
        .\dl1_reg[0][2]_0 (u_pe_n_40),
        .\dl1_reg[0][2]_1 (u_pe_n_47),
        .\dl1_reg[0][2]_2 (u_pe_n_52),
        .\dl1_reg[0][3] (u_pe_n_34),
        .\dl1_reg[0][3]_0 (u_pe_n_39),
        .\dl1_reg[0][3]_1 (u_pe_n_44),
        .\dl1_reg[0][3]_2 (u_pe_n_46),
        .\dl1_reg[0][3]_3 (u_pe_n_51),
        .\dl1_reg[0][3]_4 (u_pe_n_56),
        .\dl1_reg[0][4] (u_pe_n_33),
        .\dl1_reg[0][4]_0 (u_pe_n_38),
        .\dl1_reg[0][4]_1 (u_pe_n_43),
        .\dl1_reg[0][4]_2 (u_pe_n_45),
        .\dl1_reg[0][4]_3 (u_pe_n_50),
        .\dl1_reg[0][4]_4 (u_pe_n_55),
        .\dl1_reg[0][5] (u_pe_n_37),
        .\dl1_reg[0][5]_0 (u_pe_n_42),
        .\dl1_reg[0][5]_1 (u_pe_n_49),
        .\dl1_reg[0][5]_2 (u_pe_n_54),
        .\dl1_reg[0][6] (u_pe_n_41),
        .\dl1_reg[0][6]_0 (u_pe_n_53),
        .\g_mul[0].pr_reg[15]_0 (\g_mul[0].pm ),
        .\g_mul[1].pr_reg[15]_0 (\g_mul[1].pm ),
        .\g_mul[2].pr_reg[15]_0 (\g_mul[2].pm ),
        .\g_mul[3].pr_reg[15]_0 (\g_mul[3].pm ),
        .\g_mul[5].pr_reg[15]_0 (\g_mul[5].pm ),
        .\g_mul[6].pr_reg[15]_0 (\g_mul[6].pm ),
        .\g_mul[7].pr_reg[15]_0 (\g_mul[7].pm ),
        .\g_mul[8].pr[11]_i_4_0 (u_lb_n_117),
        .\g_mul[8].pr[11]_i_4_1 (u_ctrl_n_154),
        .\g_mul[8].pr[11]_i_6_0 ({u_lb_n_102,u_lb_n_103,u_lb_n_104,u_lb_n_105,u_lb_n_106,u_lb_n_107,u_lb_n_108}),
        .\g_mul[8].pr[15]_i_11 (u_pe_n_32),
        .\g_mul[8].pr[15]_i_27 ({u_pe_n_29,u_pe_n_30,u_pe_n_31}),
        .\g_mul[8].pr[15]_i_8 (u_lb_n_109),
        .\g_mul[8].pr[15]_i_8_0 (u_ctrl_n_153),
        .\g_mul[8].pr[2]_i_10 (u_lb_n_134),
        .\g_mul[8].pr[2]_i_10_0 (u_lb_n_128),
        .\g_mul[8].pr[2]_i_11 (u_lb_n_135),
        .\g_mul[8].pr[2]_i_11_0 (u_lb_n_129),
        .\g_mul[8].pr[2]_i_12 (u_lb_n_136),
        .\g_mul[8].pr[2]_i_12_0 (u_lb_n_130),
        .\g_mul[8].pr[2]_i_12_1 (u_lb_n_138),
        .\g_mul[8].pr[2]_i_12_2 (u_lb_n_132),
        .\g_mul[8].pr[2]_i_12_3 (u_lb_n_139),
        .\g_mul[8].pr[2]_i_12_4 (u_lb_n_133),
        .\g_mul[8].pr[2]_i_13 (u_lb_n_137),
        .\g_mul[8].pr[2]_i_13_0 (u_lb_n_131),
        .\g_mul[8].pr_reg[15]_0 ({u_lb_n_125,u_lb_n_126,u_lb_n_127}),
        .\g_mul[8].pr_reg[2]_0 ({u_lb_n_118,u_lb_n_119,u_lb_n_120,u_lb_n_121,u_lb_n_122,u_lb_n_123,u_lb_n_124}),
        .\g_mul[8].pr_reg[3]_0 ({u_lb_n_110,u_lb_n_111,u_lb_n_112,u_lb_n_113,u_lb_n_114,u_lb_n_115,u_lb_n_116}),
        .\g_mul[8].pr_reg[3]_i_2_0 (w_flat[69:64]),
        .mode_sel(mode_sel),
        .op_valid(op_valid),
        .out_valid_reg_0(u_pe_n_9),
        .pe_tag(pe_tag),
        .\ph_reg[0] (u_pe_n_1),
        .\ph_reg[1] (u_pe_n_0),
        .ph_sel(Q[0]),
        .pix_idx(pix_idx),
        .\pix_reg[0] (u_pe_n_7),
        .\pix_reg[1] (u_pe_n_6),
        .\pix_reg[2] (u_pe_n_5),
        .\pix_reg[3] (u_pe_n_4),
        .\pix_reg[4] (u_pe_n_3),
        .\pix_reg[5] (u_pe_n_2),
        .\sum0_reg[10]_0 (u_pe_n_57),
        .\sum0_reg[3]_0 (u_pe_n_18),
        .\sum0_reg[4]_0 (u_pe_n_17),
        .\sum0_reg[5]_0 (u_pe_n_16),
        .\sum0_reg[6]_0 (u_pe_n_15),
        .\sum0_reg[7]_0 (u_pe_n_14),
        .\sum0_reg[8]_0 (u_pe_n_13),
        .\sum0_reg[9]_0 (u_pe_n_12),
        .\sum1_reg[10]_0 (u_pe_n_58),
        .\sum1_reg[31]_0 (pe_s1),
        .\sum1_reg[3]_0 (u_pe_n_25),
        .\sum1_reg[4]_0 (u_pe_n_24),
        .\sum1_reg[5]_0 (u_pe_n_23),
        .\sum1_reg[6]_0 (u_pe_n_22),
        .\sum1_reg[7]_0 (u_pe_n_21),
        .\sum1_reg[8]_0 (u_pe_n_20),
        .\sum1_reg[9]_0 (u_pe_n_19),
        .v1_reg_0(\srst_cnt_reg[2] ),
        .w_flat016_out(w_flat016_out),
        .x_flat(x_flat[71:64]));
  design_1_dw_conv_accelerator_0_0_quant_relu u_q0
       (.ADDRBWRADDR(q_tag),
        .DINADIN({u_q0_n_6,u_q0_n_7,u_q0_n_8,u_q0_n_9,u_q0_n_10,u_q0_n_11,u_q0_n_12,u_q0_n_13,q_d0}),
        .Q(pe_s0),
        .WEBWE(we1),
        .aclk(aclk),
        .\dout_reg[0]_0 (u_pe_n_18),
        .\dout_reg[1]_0 (u_pe_n_17),
        .\dout_reg[2]_0 (u_pe_n_16),
        .\dout_reg[3]_0 (u_pe_n_15),
        .\dout_reg[4]_0 (u_pe_n_14),
        .\dout_reg[5]_0 (u_pe_n_13),
        .\dout_reg[6]_0 (u_pe_n_12),
        .\dout_reg[7]_0 (u_pe_n_57),
        .h_data(h_data),
        .idle(idle),
        .\out_tag_reg[0]__0_0 (u_pe_n_7),
        .\out_tag_reg[1]__0_0 (u_pe_n_6),
        .\out_tag_reg[2]__0_0 (u_pe_n_5),
        .\out_tag_reg[3]__0_0 (u_pe_n_4),
        .\out_tag_reg[4]__0_0 (u_pe_n_3),
        .\out_tag_reg[5]__0_0 (u_pe_n_2),
        .\out_tag_reg[6]__0_0 (u_pe_n_1),
        .\out_tag_reg[7]__0_0 (u_pe_n_0),
        .out_valid_reg_0(u_pe_n_9),
        .pe_tag(pe_tag),
        .q_d1(q_d1),
        .\rdata_reg[23] (u_bank0_n_11),
        .\rdata_reg[31] (u_bank0_n_10),
        .\rdata_reg[31]_0 (u_bank0_n_9),
        .wd0(wd0[31:24]),
        .we0(we0));
  design_1_dw_conv_accelerator_0_0_quant_relu_1 u_q1
       (.aclk(aclk),
        .\dout_reg[0]_0 (pe_s1),
        .\dout_reg[0]_1 (u_pe_n_25),
        .\dout_reg[1]_0 (u_pe_n_24),
        .\dout_reg[2]_0 (u_pe_n_23),
        .\dout_reg[3]_0 (u_pe_n_22),
        .\dout_reg[4]_0 (u_pe_n_21),
        .\dout_reg[5]_0 (u_pe_n_20),
        .\dout_reg[6]_0 (u_pe_n_19),
        .\dout_reg[7]_0 (u_pe_n_58),
        .q_d1(q_d1));
endmodule

(* ORIG_REF_NAME = "line_buffer" *) 
module design_1_dw_conv_accelerator_0_0_line_buffer
   (mem_reg,
    x_flat,
    mem_reg_0,
    \g_mul[5].pr[2]_i_34_0 ,
    mem_reg_1,
    mem_reg_2,
    mem_reg_3,
    \g_mul[5].pr[3]_i_27_0 ,
    mem_reg_4,
    mem_reg_5,
    mem_reg_6,
    mem_reg_7,
    mem_reg_8,
    mem_reg_9,
    mem_reg_10,
    mem_reg_11,
    mem_reg_12,
    mem_reg_13,
    mem_reg_14,
    \g_mul[7].pr[2]_i_34_0 ,
    mem_reg_15,
    mem_reg_16,
    mem_reg_17,
    \g_mul[7].pr[3]_i_27_0 ,
    mem_reg_18,
    mem_reg_19,
    mem_reg_20,
    mem_reg_21,
    S,
    DI,
    \FSM_sequential_state_reg[2] ,
    aclk_0,
    \g_mul[8].pr[3]_i_27 ,
    aclk_1,
    \g_mul[8].pr[2]_i_34 ,
    \g_mul[8].pr_reg[15]_i_3 ,
    \dl1_reg[0][22]_0 ,
    \dl1_reg[0][21]_0 ,
    \dl1_reg[0][20]_0 ,
    \dl1_reg[0][19]_0 ,
    \dl1_reg[0][18]_0 ,
    \dl1_reg[0][17]_0 ,
    \dl1_reg[0][6]_0 ,
    \dl1_reg[0][5]_0 ,
    \dl1_reg[0][4]_0 ,
    \dl1_reg[0][3]_0 ,
    \dl1_reg[0][2]_0 ,
    \dl1_reg[0][1]_0 ,
    \dl2_reg[1][15]_0 ,
    \dl2_reg[1][14]_0 ,
    \dl2_reg[1][13]_0 ,
    \dl2_reg[1][12]_0 ,
    \dl2_reg[1][11]_0 ,
    \dl2_reg[1][10]_0 ,
    \dl2_reg[1][9]_0 ,
    \dl2_reg[1][8]_0 ,
    mem_reg_22,
    mem_reg_23,
    \dl2_reg[0][13]__0_0 ,
    \dl2_reg[0][13]__0_1 ,
    mem_reg_24,
    mem_reg_25,
    mem_reg_26,
    \dl1_reg[1][13]_0 ,
    \dl1_reg[1][13]_1 ,
    mem_reg_27,
    mem_reg_28,
    D,
    \g_mul[3].pr[15]_i_7_0 ,
    \g_mul[2].pr[15]_i_7_0 ,
    \g_mul[1].pr[15]_i_7_0 ,
    \g_mul[7].pr[15]_i_26_0 ,
    \g_mul[7].pr[15]_i_26_1 ,
    \g_mul[6].pr[15]_i_26_0 ,
    \g_mul[5].pr[15]_i_26_0 ,
    \g_mul[5].pr[15]_i_26_1 ,
    \g_mul[0].pr[15]_i_26_0 ,
    \g_mul[0].pr[15]_i_26_1 ,
    \g_mul[3].pr[15]_i_26_0 ,
    \g_mul[2].pr[15]_i_26_0 ,
    \g_mul[1].pr[15]_i_26_0 ,
    mem_reg_29,
    mem_reg_30,
    aclk_2,
    aclk_3,
    aclk_4,
    aclk_5,
    sh_en,
    aclk,
    \dl1_reg[0][31]_0 ,
    rdata,
    w_flat0,
    mode_sel,
    DOA,
    \g_mul[8].pr_reg[3]_i_2 ,
    DOB,
    DOD,
    w_flat02_out,
    \g_mul[1].pr_reg[11]_i_18_0 ,
    \g_mul[1].pr[15]_i_30_0 ,
    \g_mul[1].pr_reg[15]_i_8_0 ,
    w_flat04_out,
    \g_mul[2].pr_reg[11]_i_18_0 ,
    \g_mul[2].pr[15]_i_32_0 ,
    \g_mul[2].pr_reg[15]_i_8_0 ,
    w_flat06_out,
    \g_mul[3].pr_reg[11]_i_18_0 ,
    \g_mul[3].pr[15]_i_30_0 ,
    \g_mul[3].pr_reg[15]_i_8_0 ,
    w_flat010_out,
    \g_mul[5].pr_reg[11]_i_18 ,
    \g_mul[5].pr[3]_i_11_0 ,
    \g_mul[5].pr_reg[15]_i_8_0 ,
    w_flat012_out,
    \g_mul[6].pr_reg[11]_i_18_0 ,
    \g_mul[6].pr[15]_i_32_0 ,
    \g_mul[6].pr[15]_i_23_0 ,
    w_flat014_out,
    \g_mul[7].pr_reg[11]_i_18 ,
    \g_mul[7].pr[3]_i_11_0 ,
    \g_mul[7].pr_reg[15]_i_8_0 ,
    w_flat016_out,
    \g_mul[8].pr_reg[3]_i_2_0 ,
    \g_mul[8].pr_reg[3]_i_2_1 ,
    \g_mul[8].pr_reg[3]_i_2_2 ,
    \g_mul[8].pr_reg[3]_i_2_3 ,
    \g_mul[8].pr_reg[3]_i_2_4 ,
    \g_mul[8].pr_reg[3]_i_2_5 ,
    \g_mul[8].pr_reg[3]_i_2_6 ,
    \g_mul[8].pr_reg[3]_i_2_7 ,
    \g_mul[8].pr_reg[3]_i_2_8 ,
    \g_mul[8].pr_reg[3]_i_2_9 ,
    \g_mul[8].pr_reg[3]_i_2_10 ,
    \g_mul[8].pr_reg[3]_i_2_11 ,
    \g_mul[8].pr_reg[2] ,
    \g_mul[8].pr_reg[2]_0 ,
    \g_mul[8].pr_reg[2]_1 ,
    \g_mul[8].pr_reg[2]_2 ,
    \g_mul[8].pr_reg[2]_3 ,
    \g_mul[8].pr_reg[2]_4 ,
    \g_mul[8].pr_reg[2]_5 ,
    \g_mul[8].pr_reg[2]_6 ,
    \g_mul[8].pr_reg[2]_7 ,
    \g_mul[8].pr_reg[2]_8 ,
    \g_mul[8].pr_reg[2]_9 ,
    \g_mul[8].pr_reg[2]_10 ,
    O,
    \g_mul[8].pr_reg[15] ,
    CO,
    \g_mul[8].pr_reg[15]_0 ,
    \g_mul[6].pr_reg[15] ,
    \g_mul[3].pr_reg[15] ,
    \g_mul[2].pr_reg[15] ,
    \g_mul[1].pr_reg[15] ,
    \g_mul[2].pr[2]_i_31_0 ,
    ADDRA,
    DOUTBDOUT,
    DOUTADOUT,
    ph_sel,
    DOC,
    \g_mul[1].pr[3]_i_10_0 ,
    \g_mul[2].pr[3]_i_10_0 ,
    \g_mul[3].pr[3]_i_10_0 ,
    \g_mul[5].pr[3]_i_10 ,
    \g_mul[6].pr[15]_i_34 ,
    \g_mul[7].pr[3]_i_10 ,
    \g_mul[7].pr[11]_i_15 ,
    \g_mul[7].pr[11]_i_15_0 ,
    \g_mul[6].pr_reg[2] ,
    \g_mul[6].pr_reg[2]_0 ,
    \g_mul[6].pr[11]_i_4_0 ,
    \g_mul[6].pr[11]_i_4_1 ,
    \g_mul[6].pr_reg[3] ,
    \g_mul[6].pr_reg[3]_0 ,
    \g_mul[6].pr[11]_i_10_0 ,
    \g_mul[6].pr[11]_i_10_1 ,
    \g_mul[6].pr[11]_i_6_0 ,
    \g_mul[6].pr[11]_i_6_1 ,
    \g_mul[5].pr[11]_i_15 ,
    \g_mul[5].pr[11]_i_15_0 ,
    \g_mul[0].pr[11]_i_15 ,
    \g_mul[0].pr[11]_i_15_0 ,
    \g_mul[3].pr_reg[2] ,
    \g_mul[3].pr_reg[2]_0 ,
    \g_mul[3].pr[11]_i_4_0 ,
    \g_mul[3].pr[11]_i_4_1 ,
    \g_mul[3].pr_reg[3] ,
    \g_mul[3].pr_reg[3]_0 ,
    \g_mul[3].pr[11]_i_10_0 ,
    \g_mul[3].pr[11]_i_10_1 ,
    \g_mul[3].pr[11]_i_6_0 ,
    \g_mul[3].pr[11]_i_6_1 ,
    \g_mul[2].pr_reg[2] ,
    \g_mul[2].pr_reg[2]_0 ,
    \g_mul[2].pr[11]_i_4_0 ,
    \g_mul[2].pr[11]_i_4_1 ,
    \g_mul[2].pr_reg[3] ,
    \g_mul[2].pr_reg[3]_0 ,
    \g_mul[2].pr[11]_i_10_0 ,
    \g_mul[2].pr[11]_i_10_1 ,
    \g_mul[2].pr[11]_i_6_0 ,
    \g_mul[2].pr[11]_i_6_1 ,
    \g_mul[1].pr_reg[2] ,
    \g_mul[1].pr_reg[2]_0 ,
    \g_mul[1].pr[11]_i_4_0 ,
    \g_mul[1].pr[11]_i_4_1 ,
    \g_mul[1].pr_reg[3] ,
    \g_mul[1].pr_reg[3]_0 ,
    \g_mul[1].pr[11]_i_10_0 ,
    \g_mul[1].pr[11]_i_10_1 ,
    \g_mul[1].pr[11]_i_6_0 ,
    \g_mul[1].pr[11]_i_6_1 ,
    SR);
  output [5:0]mem_reg;
  output [39:0]x_flat;
  output [5:0]mem_reg_0;
  output [5:0]\g_mul[5].pr[2]_i_34_0 ;
  output mem_reg_1;
  output mem_reg_2;
  output mem_reg_3;
  output [5:0]\g_mul[5].pr[3]_i_27_0 ;
  output mem_reg_4;
  output mem_reg_5;
  output mem_reg_6;
  output mem_reg_7;
  output mem_reg_8;
  output mem_reg_9;
  output mem_reg_10;
  output mem_reg_11;
  output mem_reg_12;
  output mem_reg_13;
  output mem_reg_14;
  output [5:0]\g_mul[7].pr[2]_i_34_0 ;
  output mem_reg_15;
  output mem_reg_16;
  output mem_reg_17;
  output [5:0]\g_mul[7].pr[3]_i_27_0 ;
  output mem_reg_18;
  output mem_reg_19;
  output mem_reg_20;
  output mem_reg_21;
  output [0:0]S;
  output [3:0]DI;
  output [6:0]\FSM_sequential_state_reg[2] ;
  output [0:0]aclk_0;
  output [6:0]\g_mul[8].pr[3]_i_27 ;
  output [0:0]aclk_1;
  output [6:0]\g_mul[8].pr[2]_i_34 ;
  output [2:0]\g_mul[8].pr_reg[15]_i_3 ;
  output \dl1_reg[0][22]_0 ;
  output \dl1_reg[0][21]_0 ;
  output \dl1_reg[0][20]_0 ;
  output \dl1_reg[0][19]_0 ;
  output \dl1_reg[0][18]_0 ;
  output \dl1_reg[0][17]_0 ;
  output \dl1_reg[0][6]_0 ;
  output \dl1_reg[0][5]_0 ;
  output \dl1_reg[0][4]_0 ;
  output \dl1_reg[0][3]_0 ;
  output \dl1_reg[0][2]_0 ;
  output \dl1_reg[0][1]_0 ;
  output \dl2_reg[1][15]_0 ;
  output \dl2_reg[1][14]_0 ;
  output \dl2_reg[1][13]_0 ;
  output \dl2_reg[1][12]_0 ;
  output \dl2_reg[1][11]_0 ;
  output \dl2_reg[1][10]_0 ;
  output \dl2_reg[1][9]_0 ;
  output \dl2_reg[1][8]_0 ;
  output mem_reg_22;
  output mem_reg_23;
  output \dl2_reg[0][13]__0_0 ;
  output \dl2_reg[0][13]__0_1 ;
  output mem_reg_24;
  output mem_reg_25;
  output mem_reg_26;
  output \dl1_reg[1][13]_0 ;
  output \dl1_reg[1][13]_1 ;
  output mem_reg_27;
  output mem_reg_28;
  output [15:0]D;
  output [15:0]\g_mul[3].pr[15]_i_7_0 ;
  output [15:0]\g_mul[2].pr[15]_i_7_0 ;
  output [15:0]\g_mul[1].pr[15]_i_7_0 ;
  output [0:0]\g_mul[7].pr[15]_i_26_0 ;
  output [7:0]\g_mul[7].pr[15]_i_26_1 ;
  output [0:0]\g_mul[6].pr[15]_i_26_0 ;
  output [0:0]\g_mul[5].pr[15]_i_26_0 ;
  output [7:0]\g_mul[5].pr[15]_i_26_1 ;
  output [0:0]\g_mul[0].pr[15]_i_26_0 ;
  output [7:0]\g_mul[0].pr[15]_i_26_1 ;
  output [0:0]\g_mul[3].pr[15]_i_26_0 ;
  output [0:0]\g_mul[2].pr[15]_i_26_0 ;
  output [0:0]\g_mul[1].pr[15]_i_26_0 ;
  output [0:0]mem_reg_29;
  output [0:0]mem_reg_30;
  output [0:0]aclk_2;
  output [0:0]aclk_3;
  output [0:0]aclk_4;
  output [0:0]aclk_5;
  input sh_en;
  input aclk;
  input \dl1_reg[0][31]_0 ;
  input [31:0]rdata;
  input [7:0]w_flat0;
  input mode_sel;
  input [1:0]DOA;
  input [57:0]\g_mul[8].pr_reg[3]_i_2 ;
  input [1:0]DOB;
  input [1:0]DOD;
  input [7:0]w_flat02_out;
  input [1:0]\g_mul[1].pr_reg[11]_i_18_0 ;
  input [1:0]\g_mul[1].pr[15]_i_30_0 ;
  input [1:0]\g_mul[1].pr_reg[15]_i_8_0 ;
  input [7:0]w_flat04_out;
  input [1:0]\g_mul[2].pr_reg[11]_i_18_0 ;
  input [1:0]\g_mul[2].pr[15]_i_32_0 ;
  input [1:0]\g_mul[2].pr_reg[15]_i_8_0 ;
  input [7:0]w_flat06_out;
  input [1:0]\g_mul[3].pr_reg[11]_i_18_0 ;
  input [1:0]\g_mul[3].pr[15]_i_30_0 ;
  input [1:0]\g_mul[3].pr_reg[15]_i_8_0 ;
  input [7:0]w_flat010_out;
  input [1:0]\g_mul[5].pr_reg[11]_i_18 ;
  input [1:0]\g_mul[5].pr[3]_i_11_0 ;
  input [1:0]\g_mul[5].pr_reg[15]_i_8_0 ;
  input [7:0]w_flat012_out;
  input [1:0]\g_mul[6].pr_reg[11]_i_18_0 ;
  input [1:0]\g_mul[6].pr[15]_i_32_0 ;
  input [1:0]\g_mul[6].pr[15]_i_23_0 ;
  input [7:0]w_flat014_out;
  input [1:0]\g_mul[7].pr_reg[11]_i_18 ;
  input [1:0]\g_mul[7].pr[3]_i_11_0 ;
  input [1:0]\g_mul[7].pr_reg[15]_i_8_0 ;
  input [7:0]w_flat016_out;
  input \g_mul[8].pr_reg[3]_i_2_0 ;
  input \g_mul[8].pr_reg[3]_i_2_1 ;
  input \g_mul[8].pr_reg[3]_i_2_2 ;
  input \g_mul[8].pr_reg[3]_i_2_3 ;
  input \g_mul[8].pr_reg[3]_i_2_4 ;
  input \g_mul[8].pr_reg[3]_i_2_5 ;
  input \g_mul[8].pr_reg[3]_i_2_6 ;
  input \g_mul[8].pr_reg[3]_i_2_7 ;
  input \g_mul[8].pr_reg[3]_i_2_8 ;
  input \g_mul[8].pr_reg[3]_i_2_9 ;
  input \g_mul[8].pr_reg[3]_i_2_10 ;
  input \g_mul[8].pr_reg[3]_i_2_11 ;
  input \g_mul[8].pr_reg[2] ;
  input \g_mul[8].pr_reg[2]_0 ;
  input \g_mul[8].pr_reg[2]_1 ;
  input \g_mul[8].pr_reg[2]_2 ;
  input \g_mul[8].pr_reg[2]_3 ;
  input \g_mul[8].pr_reg[2]_4 ;
  input \g_mul[8].pr_reg[2]_5 ;
  input \g_mul[8].pr_reg[2]_6 ;
  input \g_mul[8].pr_reg[2]_7 ;
  input \g_mul[8].pr_reg[2]_8 ;
  input \g_mul[8].pr_reg[2]_9 ;
  input \g_mul[8].pr_reg[2]_10 ;
  input [1:0]O;
  input [2:0]\g_mul[8].pr_reg[15] ;
  input [0:0]CO;
  input [0:0]\g_mul[8].pr_reg[15]_0 ;
  input [1:0]\g_mul[6].pr_reg[15] ;
  input [1:0]\g_mul[3].pr_reg[15] ;
  input [1:0]\g_mul[2].pr_reg[15] ;
  input [1:0]\g_mul[1].pr_reg[15] ;
  input [0:0]\g_mul[2].pr[2]_i_31_0 ;
  input [1:0]ADDRA;
  input [15:0]DOUTBDOUT;
  input [15:0]DOUTADOUT;
  input [0:0]ph_sel;
  input [1:0]DOC;
  input [1:0]\g_mul[1].pr[3]_i_10_0 ;
  input [1:0]\g_mul[2].pr[3]_i_10_0 ;
  input [1:0]\g_mul[3].pr[3]_i_10_0 ;
  input [1:0]\g_mul[5].pr[3]_i_10 ;
  input [1:0]\g_mul[6].pr[15]_i_34 ;
  input [1:0]\g_mul[7].pr[3]_i_10 ;
  input [4:0]\g_mul[7].pr[11]_i_15 ;
  input [1:0]\g_mul[7].pr[11]_i_15_0 ;
  input [1:0]\g_mul[6].pr_reg[2] ;
  input [0:0]\g_mul[6].pr_reg[2]_0 ;
  input [0:0]\g_mul[6].pr[11]_i_4_0 ;
  input [0:0]\g_mul[6].pr[11]_i_4_1 ;
  input [1:0]\g_mul[6].pr_reg[3] ;
  input [0:0]\g_mul[6].pr_reg[3]_0 ;
  input [0:0]\g_mul[6].pr[11]_i_10_0 ;
  input [0:0]\g_mul[6].pr[11]_i_10_1 ;
  input [3:0]\g_mul[6].pr[11]_i_6_0 ;
  input [0:0]\g_mul[6].pr[11]_i_6_1 ;
  input [4:0]\g_mul[5].pr[11]_i_15 ;
  input [1:0]\g_mul[5].pr[11]_i_15_0 ;
  input [4:0]\g_mul[0].pr[11]_i_15 ;
  input [1:0]\g_mul[0].pr[11]_i_15_0 ;
  input [1:0]\g_mul[3].pr_reg[2] ;
  input [1:0]\g_mul[3].pr_reg[2]_0 ;
  input [0:0]\g_mul[3].pr[11]_i_4_0 ;
  input [0:0]\g_mul[3].pr[11]_i_4_1 ;
  input [1:0]\g_mul[3].pr_reg[3] ;
  input [1:0]\g_mul[3].pr_reg[3]_0 ;
  input [0:0]\g_mul[3].pr[11]_i_10_0 ;
  input [0:0]\g_mul[3].pr[11]_i_10_1 ;
  input [3:0]\g_mul[3].pr[11]_i_6_0 ;
  input [0:0]\g_mul[3].pr[11]_i_6_1 ;
  input [1:0]\g_mul[2].pr_reg[2] ;
  input [0:0]\g_mul[2].pr_reg[2]_0 ;
  input [0:0]\g_mul[2].pr[11]_i_4_0 ;
  input [0:0]\g_mul[2].pr[11]_i_4_1 ;
  input [1:0]\g_mul[2].pr_reg[3] ;
  input [0:0]\g_mul[2].pr_reg[3]_0 ;
  input [0:0]\g_mul[2].pr[11]_i_10_0 ;
  input [0:0]\g_mul[2].pr[11]_i_10_1 ;
  input [3:0]\g_mul[2].pr[11]_i_6_0 ;
  input [0:0]\g_mul[2].pr[11]_i_6_1 ;
  input [1:0]\g_mul[1].pr_reg[2] ;
  input [1:0]\g_mul[1].pr_reg[2]_0 ;
  input [0:0]\g_mul[1].pr[11]_i_4_0 ;
  input [0:0]\g_mul[1].pr[11]_i_4_1 ;
  input [1:0]\g_mul[1].pr_reg[3] ;
  input [1:0]\g_mul[1].pr_reg[3]_0 ;
  input [0:0]\g_mul[1].pr[11]_i_10_0 ;
  input [0:0]\g_mul[1].pr[11]_i_10_1 ;
  input [3:0]\g_mul[1].pr[11]_i_6_0 ;
  input [0:0]\g_mul[1].pr[11]_i_6_1 ;
  input [0:0]SR;

  wire [1:0]ADDRA;
  wire [0:0]CO;
  wire [15:0]D;
  wire [3:0]DI;
  wire [1:0]DOA;
  wire [1:0]DOB;
  wire [1:0]DOC;
  wire [1:0]DOD;
  wire [15:0]DOUTADOUT;
  wire [15:0]DOUTBDOUT;
  wire [6:0]\FSM_sequential_state_reg[2] ;
  wire [1:0]O;
  wire [0:0]S;
  wire [0:0]SR;
  wire aclk;
  wire [0:0]aclk_0;
  wire [0:0]aclk_1;
  wire [0:0]aclk_2;
  wire [0:0]aclk_3;
  wire [0:0]aclk_4;
  wire [0:0]aclk_5;
  wire [0:0]cnt;
  wire [3:1]cnt_reg;
  wire \cnt_reg_n_0_[0] ;
  wire [15:0]cx;
  wire \cx[10]_i_2_n_0 ;
  wire \cx[12]_i_2_n_0 ;
  wire \cx[15]_i_2_n_0 ;
  wire \cx[15]_i_4_n_0 ;
  wire \cx[3]_i_2_n_0 ;
  wire \cx[3]_i_3_n_0 ;
  wire \cx[3]_i_4_n_0 ;
  wire \cx[3]_i_5_n_0 ;
  wire \cx[7]_i_2_n_0 ;
  wire \cx_reg_n_0_[0] ;
  wire \cx_reg_n_0_[10] ;
  wire \cx_reg_n_0_[11] ;
  wire \cx_reg_n_0_[12] ;
  wire \cx_reg_n_0_[13] ;
  wire \cx_reg_n_0_[14] ;
  wire \cx_reg_n_0_[15] ;
  wire \cx_reg_n_0_[1] ;
  wire \cx_reg_n_0_[2] ;
  wire \cx_reg_n_0_[3] ;
  wire \cx_reg_n_0_[4] ;
  wire \cx_reg_n_0_[5] ;
  wire \cx_reg_n_0_[6] ;
  wire \cx_reg_n_0_[7] ;
  wire \cx_reg_n_0_[8] ;
  wire \cx_reg_n_0_[9] ;
  wire \cy[15]_i_1_n_0 ;
  wire [15:0]cy_reg;
  wire \cy_reg[15]_i_2_n_2 ;
  wire \cy_reg[15]_i_2_n_3 ;
  wire \cy_reg[15]_i_2_n_4 ;
  wire \cy_reg[15]_i_2_n_5 ;
  wire \cy_reg[15]_i_2_n_6 ;
  wire \cy_reg[15]_i_2_n_7 ;
  wire \cy_reg[8]_i_1_n_0 ;
  wire \cy_reg[8]_i_1_n_1 ;
  wire \cy_reg[8]_i_1_n_2 ;
  wire \cy_reg[8]_i_1_n_3 ;
  wire \cy_reg[8]_i_1_n_4 ;
  wire \cy_reg[8]_i_1_n_5 ;
  wire \cy_reg[8]_i_1_n_6 ;
  wire \cy_reg[8]_i_1_n_7 ;
  wire \dl1_reg[0][17]_0 ;
  wire \dl1_reg[0][18]_0 ;
  wire \dl1_reg[0][19]_0 ;
  wire \dl1_reg[0][1]_0 ;
  wire \dl1_reg[0][20]_0 ;
  wire \dl1_reg[0][21]_0 ;
  wire \dl1_reg[0][22]_0 ;
  wire \dl1_reg[0][2]_0 ;
  wire \dl1_reg[0][31]_0 ;
  wire \dl1_reg[0][3]_0 ;
  wire \dl1_reg[0][4]_0 ;
  wire \dl1_reg[0][5]_0 ;
  wire \dl1_reg[0][6]_0 ;
  wire [31:0]\dl1_reg[0]_2 ;
  wire \dl1_reg[1][13]_0 ;
  wire \dl1_reg[1][13]_1 ;
  wire [31:0]\dl1_reg[1]_3 ;
  wire [31:0]\dl1_reg[2]_4 ;
  wire \dl1_reg[7][0]_srl5_n_0 ;
  wire \dl1_reg[7][10]_srl5_n_0 ;
  wire \dl1_reg[7][11]_srl5_n_0 ;
  wire \dl1_reg[7][12]_srl5_n_0 ;
  wire \dl1_reg[7][13]_srl5_n_0 ;
  wire \dl1_reg[7][14]_srl5_n_0 ;
  wire \dl1_reg[7][15]_srl5_n_0 ;
  wire \dl1_reg[7][16]_srl5_n_0 ;
  wire \dl1_reg[7][17]_srl5_n_0 ;
  wire \dl1_reg[7][18]_srl5_n_0 ;
  wire \dl1_reg[7][19]_srl5_n_0 ;
  wire \dl1_reg[7][1]_srl5_n_0 ;
  wire \dl1_reg[7][20]_srl5_n_0 ;
  wire \dl1_reg[7][21]_srl5_n_0 ;
  wire \dl1_reg[7][22]_srl5_n_0 ;
  wire \dl1_reg[7][23]_srl5_n_0 ;
  wire \dl1_reg[7][24]_srl5_n_0 ;
  wire \dl1_reg[7][25]_srl5_n_0 ;
  wire \dl1_reg[7][26]_srl5_n_0 ;
  wire \dl1_reg[7][27]_srl5_n_0 ;
  wire \dl1_reg[7][28]_srl5_n_0 ;
  wire \dl1_reg[7][29]_srl5_n_0 ;
  wire \dl1_reg[7][2]_srl5_n_0 ;
  wire \dl1_reg[7][30]_srl5_n_0 ;
  wire \dl1_reg[7][31]_srl5_n_0 ;
  wire \dl1_reg[7][3]_srl5_n_0 ;
  wire \dl1_reg[7][4]_srl5_n_0 ;
  wire \dl1_reg[7][5]_srl5_n_0 ;
  wire \dl1_reg[7][6]_srl5_n_0 ;
  wire \dl1_reg[7][7]_srl5_n_0 ;
  wire \dl1_reg[7][8]_srl5_n_0 ;
  wire \dl1_reg[7][9]_srl5_n_0 ;
  wire \dl2_reg[0][13]__0_0 ;
  wire \dl2_reg[0][13]__0_1 ;
  wire [31:0]\dl2_reg[0]_0 ;
  wire \dl2_reg[1][10]_0 ;
  wire \dl2_reg[1][11]_0 ;
  wire \dl2_reg[1][12]_0 ;
  wire \dl2_reg[1][13]_0 ;
  wire \dl2_reg[1][14]_0 ;
  wire \dl2_reg[1][15]_0 ;
  wire \dl2_reg[1][8]_0 ;
  wire \dl2_reg[1][9]_0 ;
  wire [31:0]\dl2_reg[2]_5 ;
  wire \dl2_reg[7][0]_srl5_n_0 ;
  wire \dl2_reg[7][10]_srl5_n_0 ;
  wire \dl2_reg[7][11]_srl5_n_0 ;
  wire \dl2_reg[7][12]_srl5_n_0 ;
  wire \dl2_reg[7][13]_srl5_n_0 ;
  wire \dl2_reg[7][14]_srl5_n_0 ;
  wire \dl2_reg[7][15]_srl5_n_0 ;
  wire \dl2_reg[7][16]_srl5_n_0 ;
  wire \dl2_reg[7][17]_srl5_n_0 ;
  wire \dl2_reg[7][18]_srl5_n_0 ;
  wire \dl2_reg[7][19]_srl5_n_0 ;
  wire \dl2_reg[7][1]_srl5_n_0 ;
  wire \dl2_reg[7][20]_srl5_n_0 ;
  wire \dl2_reg[7][21]_srl5_n_0 ;
  wire \dl2_reg[7][22]_srl5_n_0 ;
  wire \dl2_reg[7][23]_srl5_n_0 ;
  wire \dl2_reg[7][24]_srl5_n_0 ;
  wire \dl2_reg[7][25]_srl5_n_0 ;
  wire \dl2_reg[7][26]_srl5_n_0 ;
  wire \dl2_reg[7][27]_srl5_n_0 ;
  wire \dl2_reg[7][28]_srl5_n_0 ;
  wire \dl2_reg[7][29]_srl5_n_0 ;
  wire \dl2_reg[7][2]_srl5_n_0 ;
  wire \dl2_reg[7][30]_srl5_n_0 ;
  wire \dl2_reg[7][31]_srl5_n_0 ;
  wire \dl2_reg[7][3]_srl5_n_0 ;
  wire \dl2_reg[7][4]_srl5_n_0 ;
  wire \dl2_reg[7][5]_srl5_n_0 ;
  wire \dl2_reg[7][6]_srl5_n_0 ;
  wire \dl2_reg[7][7]_srl5_n_0 ;
  wire \dl2_reg[7][8]_srl5_n_0 ;
  wire \dl2_reg[7][9]_srl5_n_0 ;
  wire [4:0]\g_mul[0].pr[11]_i_15 ;
  wire [1:0]\g_mul[0].pr[11]_i_15_0 ;
  wire \g_mul[0].pr[15]_i_16_n_0 ;
  wire \g_mul[0].pr[15]_i_18_n_0 ;
  wire \g_mul[0].pr[15]_i_19_n_0 ;
  wire \g_mul[0].pr[15]_i_20_n_0 ;
  wire \g_mul[0].pr[15]_i_21_n_0 ;
  wire \g_mul[0].pr[15]_i_22_n_0 ;
  wire \g_mul[0].pr[15]_i_23_n_0 ;
  wire [0:0]\g_mul[0].pr[15]_i_26_0 ;
  wire [7:0]\g_mul[0].pr[15]_i_26_1 ;
  wire \g_mul[0].pr[15]_i_26_n_0 ;
  wire \g_mul[0].pr[2]_i_29_n_0 ;
  wire \g_mul[0].pr[2]_i_30_n_0 ;
  wire \g_mul[0].pr[2]_i_31_n_0 ;
  wire \g_mul[0].pr[2]_i_32_n_0 ;
  wire \g_mul[0].pr[2]_i_33_n_0 ;
  wire \g_mul[0].pr[2]_i_34_n_0 ;
  wire \g_mul[0].pr[2]_i_35_n_0 ;
  wire \g_mul[0].pr[2]_i_36_n_0 ;
  wire \g_mul[0].pr[2]_i_37_n_0 ;
  wire \g_mul[0].pr[2]_i_38_n_0 ;
  wire \g_mul[0].pr[2]_i_39_n_0 ;
  wire \g_mul[0].pr[2]_i_40_n_0 ;
  wire \g_mul[0].pr[2]_i_41_n_0 ;
  wire \g_mul[0].pr[2]_i_42_n_0 ;
  wire \g_mul[0].pr[2]_i_43_n_0 ;
  wire \g_mul[0].pr[2]_i_44_n_0 ;
  wire \g_mul[0].pr[2]_i_45_n_0 ;
  wire \g_mul[0].pr[2]_i_46_n_0 ;
  wire \g_mul[0].pr[2]_i_47_n_0 ;
  wire \g_mul[0].pr[2]_i_48_n_0 ;
  wire \g_mul[0].pr[2]_i_49_n_0 ;
  wire \g_mul[0].pr[2]_i_50_n_0 ;
  wire \g_mul[0].pr[2]_i_51_n_0 ;
  wire \g_mul[0].pr[2]_i_52_n_0 ;
  wire \g_mul[0].pr[2]_i_53_n_0 ;
  wire \g_mul[0].pr[2]_i_54_n_0 ;
  wire \g_mul[0].pr[2]_i_55_n_0 ;
  wire \g_mul[0].pr[2]_i_56_n_0 ;
  wire \g_mul[0].pr[2]_i_57_n_0 ;
  wire \g_mul[0].pr[2]_i_58_n_0 ;
  wire \g_mul[0].pr[3]_i_22_n_0 ;
  wire \g_mul[0].pr[3]_i_23_n_0 ;
  wire \g_mul[0].pr[3]_i_24_n_0 ;
  wire \g_mul[0].pr[3]_i_25_n_0 ;
  wire \g_mul[0].pr[3]_i_26_n_0 ;
  wire \g_mul[0].pr[3]_i_27_n_0 ;
  wire \g_mul[0].pr[3]_i_28_n_0 ;
  wire \g_mul[0].pr[3]_i_29_n_0 ;
  wire \g_mul[0].pr[3]_i_30_n_0 ;
  wire \g_mul[0].pr[3]_i_31_n_0 ;
  wire \g_mul[0].pr[3]_i_32_n_0 ;
  wire \g_mul[0].pr[3]_i_33_n_0 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[0].pr_reg[15]_i_8_n_7 ;
  wire [0:0]\g_mul[1].pr[11]_i_10_0 ;
  wire [0:0]\g_mul[1].pr[11]_i_10_1 ;
  wire \g_mul[1].pr[11]_i_10_n_0 ;
  wire \g_mul[1].pr[11]_i_11_n_0 ;
  wire \g_mul[1].pr[11]_i_12_n_0 ;
  wire \g_mul[1].pr[11]_i_13_n_0 ;
  wire \g_mul[1].pr[11]_i_14_n_0 ;
  wire \g_mul[1].pr[11]_i_15_n_0 ;
  wire \g_mul[1].pr[11]_i_16_n_0 ;
  wire \g_mul[1].pr[11]_i_17_n_0 ;
  wire \g_mul[1].pr[11]_i_20_n_0 ;
  wire \g_mul[1].pr[11]_i_21_n_0 ;
  wire \g_mul[1].pr[11]_i_2_n_0 ;
  wire \g_mul[1].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[1].pr[11]_i_4_0 ;
  wire [0:0]\g_mul[1].pr[11]_i_4_1 ;
  wire \g_mul[1].pr[11]_i_4_n_0 ;
  wire \g_mul[1].pr[11]_i_5_n_0 ;
  wire [3:0]\g_mul[1].pr[11]_i_6_0 ;
  wire [0:0]\g_mul[1].pr[11]_i_6_1 ;
  wire \g_mul[1].pr[11]_i_6_n_0 ;
  wire \g_mul[1].pr[11]_i_7_n_0 ;
  wire \g_mul[1].pr[11]_i_8_n_0 ;
  wire \g_mul[1].pr[11]_i_9_n_0 ;
  wire \g_mul[1].pr[15]_i_16_n_0 ;
  wire \g_mul[1].pr[15]_i_17_n_0 ;
  wire \g_mul[1].pr[15]_i_18_n_0 ;
  wire \g_mul[1].pr[15]_i_19_n_0 ;
  wire \g_mul[1].pr[15]_i_20_n_0 ;
  wire \g_mul[1].pr[15]_i_21_n_0 ;
  wire \g_mul[1].pr[15]_i_22_n_0 ;
  wire \g_mul[1].pr[15]_i_23_n_0 ;
  wire \g_mul[1].pr[15]_i_24_n_0 ;
  wire [0:0]\g_mul[1].pr[15]_i_26_0 ;
  wire \g_mul[1].pr[15]_i_26_n_0 ;
  wire [1:0]\g_mul[1].pr[15]_i_30_0 ;
  wire \g_mul[1].pr[15]_i_30_n_0 ;
  wire \g_mul[1].pr[15]_i_31_n_0 ;
  wire \g_mul[1].pr[15]_i_3_n_0 ;
  wire \g_mul[1].pr[15]_i_4_n_0 ;
  wire \g_mul[1].pr[15]_i_5_n_0 ;
  wire \g_mul[1].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[1].pr[15]_i_7_0 ;
  wire \g_mul[1].pr[15]_i_7_n_0 ;
  wire \g_mul[1].pr[2]_i_10_n_0 ;
  wire \g_mul[1].pr[2]_i_11_n_0 ;
  wire \g_mul[1].pr[2]_i_12_n_0 ;
  wire \g_mul[1].pr[2]_i_13_n_0 ;
  wire \g_mul[1].pr[2]_i_16_n_0 ;
  wire \g_mul[1].pr[2]_i_18_n_0 ;
  wire \g_mul[1].pr[2]_i_19_n_0 ;
  wire \g_mul[1].pr[2]_i_21_n_0 ;
  wire \g_mul[1].pr[2]_i_22_n_0 ;
  wire \g_mul[1].pr[2]_i_24_n_0 ;
  wire \g_mul[1].pr[2]_i_25_n_0 ;
  wire \g_mul[1].pr[2]_i_27_n_0 ;
  wire \g_mul[1].pr[2]_i_28_n_0 ;
  wire \g_mul[1].pr[2]_i_29_n_0 ;
  wire \g_mul[1].pr[2]_i_2_n_0 ;
  wire \g_mul[1].pr[2]_i_32_n_0 ;
  wire \g_mul[1].pr[2]_i_33_n_0 ;
  wire \g_mul[1].pr[2]_i_34_n_0 ;
  wire \g_mul[1].pr[2]_i_35_n_0 ;
  wire \g_mul[1].pr[2]_i_36_n_0 ;
  wire \g_mul[1].pr[2]_i_37_n_0 ;
  wire \g_mul[1].pr[2]_i_39_n_0 ;
  wire \g_mul[1].pr[2]_i_3_n_0 ;
  wire \g_mul[1].pr[2]_i_40_n_0 ;
  wire \g_mul[1].pr[2]_i_41_n_0 ;
  wire \g_mul[1].pr[2]_i_42_n_0 ;
  wire \g_mul[1].pr[2]_i_43_n_0 ;
  wire \g_mul[1].pr[2]_i_44_n_0 ;
  wire \g_mul[1].pr[2]_i_45_n_0 ;
  wire \g_mul[1].pr[2]_i_46_n_0 ;
  wire \g_mul[1].pr[2]_i_47_n_0 ;
  wire \g_mul[1].pr[2]_i_48_n_0 ;
  wire \g_mul[1].pr[2]_i_4_n_0 ;
  wire \g_mul[1].pr[2]_i_5_n_0 ;
  wire \g_mul[1].pr[2]_i_6_n_0 ;
  wire \g_mul[1].pr[2]_i_9_n_0 ;
  wire [1:0]\g_mul[1].pr[3]_i_10_0 ;
  wire \g_mul[1].pr[3]_i_10_n_0 ;
  wire \g_mul[1].pr[3]_i_11_n_0 ;
  wire \g_mul[1].pr[3]_i_12_n_0 ;
  wire \g_mul[1].pr[3]_i_13_n_0 ;
  wire \g_mul[1].pr[3]_i_14_n_0 ;
  wire \g_mul[1].pr[3]_i_17_n_0 ;
  wire \g_mul[1].pr[3]_i_18_n_0 ;
  wire \g_mul[1].pr[3]_i_19_n_0 ;
  wire \g_mul[1].pr[3]_i_20_n_0 ;
  wire \g_mul[1].pr[3]_i_21_n_0 ;
  wire \g_mul[1].pr[3]_i_22_n_0 ;
  wire \g_mul[1].pr[3]_i_23_n_0 ;
  wire \g_mul[1].pr[3]_i_24_n_0 ;
  wire \g_mul[1].pr[3]_i_25_n_0 ;
  wire \g_mul[1].pr[3]_i_26_n_0 ;
  wire \g_mul[1].pr[3]_i_28_n_0 ;
  wire \g_mul[1].pr[3]_i_29_n_0 ;
  wire \g_mul[1].pr[3]_i_30_n_0 ;
  wire \g_mul[1].pr[3]_i_31_n_0 ;
  wire \g_mul[1].pr[3]_i_32_n_0 ;
  wire \g_mul[1].pr[3]_i_33_n_0 ;
  wire \g_mul[1].pr[3]_i_3_n_0 ;
  wire \g_mul[1].pr[3]_i_4_n_0 ;
  wire \g_mul[1].pr[3]_i_5_n_0 ;
  wire \g_mul[1].pr[3]_i_6_n_0 ;
  wire \g_mul[1].pr[3]_i_7_n_0 ;
  wire [1:0]\g_mul[1].pr_reg[11]_i_18_0 ;
  wire \g_mul[1].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[1].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[1].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[1].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[1].pr_reg[11]_i_1_n_7 ;
  wire [1:0]\g_mul[1].pr_reg[15] ;
  wire \g_mul[1].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[1].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[1].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[1].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[1].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[1].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[1].pr_reg[15]_i_1_n_7 ;
  wire [1:0]\g_mul[1].pr_reg[15]_i_8_0 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_10 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_11 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_12 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_13 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_14 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_15 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_7 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_8 ;
  wire \g_mul[1].pr_reg[15]_i_8_n_9 ;
  wire [1:0]\g_mul[1].pr_reg[2] ;
  wire [1:0]\g_mul[1].pr_reg[2]_0 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[1].pr_reg[2]_i_1_n_9 ;
  wire [1:0]\g_mul[1].pr_reg[3] ;
  wire [1:0]\g_mul[1].pr_reg[3]_0 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[1].pr_reg[3]_i_2_n_9 ;
  wire [0:0]\g_mul[2].pr[11]_i_10_0 ;
  wire [0:0]\g_mul[2].pr[11]_i_10_1 ;
  wire \g_mul[2].pr[11]_i_10_n_0 ;
  wire \g_mul[2].pr[11]_i_11_n_0 ;
  wire \g_mul[2].pr[11]_i_12_n_0 ;
  wire \g_mul[2].pr[11]_i_13_n_0 ;
  wire \g_mul[2].pr[11]_i_14_n_0 ;
  wire \g_mul[2].pr[11]_i_15_n_0 ;
  wire \g_mul[2].pr[11]_i_16_n_0 ;
  wire \g_mul[2].pr[11]_i_17_n_0 ;
  wire \g_mul[2].pr[11]_i_20_n_0 ;
  wire \g_mul[2].pr[11]_i_21_n_0 ;
  wire \g_mul[2].pr[11]_i_2_n_0 ;
  wire \g_mul[2].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[2].pr[11]_i_4_0 ;
  wire [0:0]\g_mul[2].pr[11]_i_4_1 ;
  wire \g_mul[2].pr[11]_i_4_n_0 ;
  wire \g_mul[2].pr[11]_i_5_n_0 ;
  wire [3:0]\g_mul[2].pr[11]_i_6_0 ;
  wire [0:0]\g_mul[2].pr[11]_i_6_1 ;
  wire \g_mul[2].pr[11]_i_6_n_0 ;
  wire \g_mul[2].pr[11]_i_7_n_0 ;
  wire \g_mul[2].pr[11]_i_8_n_0 ;
  wire \g_mul[2].pr[11]_i_9_n_0 ;
  wire \g_mul[2].pr[15]_i_16_n_0 ;
  wire \g_mul[2].pr[15]_i_17_n_0 ;
  wire \g_mul[2].pr[15]_i_18_n_0 ;
  wire \g_mul[2].pr[15]_i_19_n_0 ;
  wire \g_mul[2].pr[15]_i_20_n_0 ;
  wire \g_mul[2].pr[15]_i_21_n_0 ;
  wire \g_mul[2].pr[15]_i_22_n_0 ;
  wire \g_mul[2].pr[15]_i_23_n_0 ;
  wire \g_mul[2].pr[15]_i_24_n_0 ;
  wire [0:0]\g_mul[2].pr[15]_i_26_0 ;
  wire \g_mul[2].pr[15]_i_26_n_0 ;
  wire [1:0]\g_mul[2].pr[15]_i_32_0 ;
  wire \g_mul[2].pr[15]_i_32_n_0 ;
  wire \g_mul[2].pr[15]_i_33_n_0 ;
  wire \g_mul[2].pr[15]_i_35_n_0 ;
  wire \g_mul[2].pr[15]_i_36_n_0 ;
  wire \g_mul[2].pr[15]_i_37_n_0 ;
  wire \g_mul[2].pr[15]_i_38_n_0 ;
  wire \g_mul[2].pr[15]_i_3_n_0 ;
  wire \g_mul[2].pr[15]_i_4_n_0 ;
  wire \g_mul[2].pr[15]_i_5_n_0 ;
  wire \g_mul[2].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[2].pr[15]_i_7_0 ;
  wire \g_mul[2].pr[15]_i_7_n_0 ;
  wire \g_mul[2].pr[2]_i_10_n_0 ;
  wire \g_mul[2].pr[2]_i_11_n_0 ;
  wire \g_mul[2].pr[2]_i_12_n_0 ;
  wire \g_mul[2].pr[2]_i_13_n_0 ;
  wire \g_mul[2].pr[2]_i_14_n_0 ;
  wire \g_mul[2].pr[2]_i_16_n_0 ;
  wire \g_mul[2].pr[2]_i_18_n_0 ;
  wire \g_mul[2].pr[2]_i_19_n_0 ;
  wire \g_mul[2].pr[2]_i_21_n_0 ;
  wire \g_mul[2].pr[2]_i_22_n_0 ;
  wire \g_mul[2].pr[2]_i_24_n_0 ;
  wire \g_mul[2].pr[2]_i_25_n_0 ;
  wire \g_mul[2].pr[2]_i_27_n_0 ;
  wire \g_mul[2].pr[2]_i_28_n_0 ;
  wire \g_mul[2].pr[2]_i_29_n_0 ;
  wire \g_mul[2].pr[2]_i_2_n_0 ;
  wire [0:0]\g_mul[2].pr[2]_i_31_0 ;
  wire \g_mul[2].pr[2]_i_32_n_0 ;
  wire \g_mul[2].pr[2]_i_33_n_0 ;
  wire \g_mul[2].pr[2]_i_34_n_0 ;
  wire \g_mul[2].pr[2]_i_35_n_0 ;
  wire \g_mul[2].pr[2]_i_36_n_0 ;
  wire \g_mul[2].pr[2]_i_37_n_0 ;
  wire \g_mul[2].pr[2]_i_3_n_0 ;
  wire \g_mul[2].pr[2]_i_40_n_0 ;
  wire \g_mul[2].pr[2]_i_41_n_0 ;
  wire \g_mul[2].pr[2]_i_43_n_0 ;
  wire \g_mul[2].pr[2]_i_44_n_0 ;
  wire \g_mul[2].pr[2]_i_45_n_0 ;
  wire \g_mul[2].pr[2]_i_46_n_0 ;
  wire \g_mul[2].pr[2]_i_47_n_0 ;
  wire \g_mul[2].pr[2]_i_48_n_0 ;
  wire \g_mul[2].pr[2]_i_49_n_0 ;
  wire \g_mul[2].pr[2]_i_4_n_0 ;
  wire \g_mul[2].pr[2]_i_50_n_0 ;
  wire \g_mul[2].pr[2]_i_51_n_0 ;
  wire \g_mul[2].pr[2]_i_52_n_0 ;
  wire \g_mul[2].pr[2]_i_5_n_0 ;
  wire \g_mul[2].pr[2]_i_6_n_0 ;
  wire \g_mul[2].pr[2]_i_9_n_0 ;
  wire [1:0]\g_mul[2].pr[3]_i_10_0 ;
  wire \g_mul[2].pr[3]_i_10_n_0 ;
  wire \g_mul[2].pr[3]_i_11_n_0 ;
  wire \g_mul[2].pr[3]_i_12_n_0 ;
  wire \g_mul[2].pr[3]_i_13_n_0 ;
  wire \g_mul[2].pr[3]_i_14_n_0 ;
  wire \g_mul[2].pr[3]_i_15_n_0 ;
  wire \g_mul[2].pr[3]_i_17_n_0 ;
  wire \g_mul[2].pr[3]_i_18_n_0 ;
  wire \g_mul[2].pr[3]_i_19_n_0 ;
  wire \g_mul[2].pr[3]_i_20_n_0 ;
  wire \g_mul[2].pr[3]_i_21_n_0 ;
  wire \g_mul[2].pr[3]_i_22_n_0 ;
  wire \g_mul[2].pr[3]_i_23_n_0 ;
  wire \g_mul[2].pr[3]_i_24_n_0 ;
  wire \g_mul[2].pr[3]_i_25_n_0 ;
  wire \g_mul[2].pr[3]_i_26_n_0 ;
  wire \g_mul[2].pr[3]_i_28_n_0 ;
  wire \g_mul[2].pr[3]_i_29_n_0 ;
  wire \g_mul[2].pr[3]_i_30_n_0 ;
  wire \g_mul[2].pr[3]_i_31_n_0 ;
  wire \g_mul[2].pr[3]_i_32_n_0 ;
  wire \g_mul[2].pr[3]_i_33_n_0 ;
  wire \g_mul[2].pr[3]_i_3_n_0 ;
  wire \g_mul[2].pr[3]_i_4_n_0 ;
  wire \g_mul[2].pr[3]_i_5_n_0 ;
  wire \g_mul[2].pr[3]_i_6_n_0 ;
  wire \g_mul[2].pr[3]_i_7_n_0 ;
  wire [1:0]\g_mul[2].pr_reg[11]_i_18_0 ;
  wire \g_mul[2].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[2].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[2].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[2].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[2].pr_reg[11]_i_1_n_7 ;
  wire [1:0]\g_mul[2].pr_reg[15] ;
  wire \g_mul[2].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[2].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[2].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[2].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[2].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[2].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[2].pr_reg[15]_i_1_n_7 ;
  wire [1:0]\g_mul[2].pr_reg[15]_i_8_0 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_10 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_11 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_12 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_13 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_14 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_15 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_7 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_8 ;
  wire \g_mul[2].pr_reg[15]_i_8_n_9 ;
  wire [1:0]\g_mul[2].pr_reg[2] ;
  wire [0:0]\g_mul[2].pr_reg[2]_0 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[2].pr_reg[2]_i_1_n_9 ;
  wire [1:0]\g_mul[2].pr_reg[3] ;
  wire [0:0]\g_mul[2].pr_reg[3]_0 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[2].pr_reg[3]_i_2_n_9 ;
  wire [0:0]\g_mul[3].pr[11]_i_10_0 ;
  wire [0:0]\g_mul[3].pr[11]_i_10_1 ;
  wire \g_mul[3].pr[11]_i_10_n_0 ;
  wire \g_mul[3].pr[11]_i_11_n_0 ;
  wire \g_mul[3].pr[11]_i_12_n_0 ;
  wire \g_mul[3].pr[11]_i_13_n_0 ;
  wire \g_mul[3].pr[11]_i_14_n_0 ;
  wire \g_mul[3].pr[11]_i_15_n_0 ;
  wire \g_mul[3].pr[11]_i_16_n_0 ;
  wire \g_mul[3].pr[11]_i_17_n_0 ;
  wire \g_mul[3].pr[11]_i_20_n_0 ;
  wire \g_mul[3].pr[11]_i_21_n_0 ;
  wire \g_mul[3].pr[11]_i_2_n_0 ;
  wire \g_mul[3].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[3].pr[11]_i_4_0 ;
  wire [0:0]\g_mul[3].pr[11]_i_4_1 ;
  wire \g_mul[3].pr[11]_i_4_n_0 ;
  wire \g_mul[3].pr[11]_i_5_n_0 ;
  wire [3:0]\g_mul[3].pr[11]_i_6_0 ;
  wire [0:0]\g_mul[3].pr[11]_i_6_1 ;
  wire \g_mul[3].pr[11]_i_6_n_0 ;
  wire \g_mul[3].pr[11]_i_7_n_0 ;
  wire \g_mul[3].pr[11]_i_8_n_0 ;
  wire \g_mul[3].pr[11]_i_9_n_0 ;
  wire \g_mul[3].pr[15]_i_16_n_0 ;
  wire \g_mul[3].pr[15]_i_17_n_0 ;
  wire \g_mul[3].pr[15]_i_18_n_0 ;
  wire \g_mul[3].pr[15]_i_19_n_0 ;
  wire \g_mul[3].pr[15]_i_20_n_0 ;
  wire \g_mul[3].pr[15]_i_21_n_0 ;
  wire \g_mul[3].pr[15]_i_22_n_0 ;
  wire \g_mul[3].pr[15]_i_23_n_0 ;
  wire \g_mul[3].pr[15]_i_24_n_0 ;
  wire [0:0]\g_mul[3].pr[15]_i_26_0 ;
  wire \g_mul[3].pr[15]_i_26_n_0 ;
  wire [1:0]\g_mul[3].pr[15]_i_30_0 ;
  wire \g_mul[3].pr[15]_i_30_n_0 ;
  wire \g_mul[3].pr[15]_i_31_n_0 ;
  wire \g_mul[3].pr[15]_i_3_n_0 ;
  wire \g_mul[3].pr[15]_i_4_n_0 ;
  wire \g_mul[3].pr[15]_i_5_n_0 ;
  wire \g_mul[3].pr[15]_i_6_n_0 ;
  wire [15:0]\g_mul[3].pr[15]_i_7_0 ;
  wire \g_mul[3].pr[15]_i_7_n_0 ;
  wire \g_mul[3].pr[2]_i_10_n_0 ;
  wire \g_mul[3].pr[2]_i_11_n_0 ;
  wire \g_mul[3].pr[2]_i_12_n_0 ;
  wire \g_mul[3].pr[2]_i_13_n_0 ;
  wire \g_mul[3].pr[2]_i_16_n_0 ;
  wire \g_mul[3].pr[2]_i_18_n_0 ;
  wire \g_mul[3].pr[2]_i_19_n_0 ;
  wire \g_mul[3].pr[2]_i_21_n_0 ;
  wire \g_mul[3].pr[2]_i_22_n_0 ;
  wire \g_mul[3].pr[2]_i_24_n_0 ;
  wire \g_mul[3].pr[2]_i_25_n_0 ;
  wire \g_mul[3].pr[2]_i_27_n_0 ;
  wire \g_mul[3].pr[2]_i_28_n_0 ;
  wire \g_mul[3].pr[2]_i_29_n_0 ;
  wire \g_mul[3].pr[2]_i_2_n_0 ;
  wire \g_mul[3].pr[2]_i_32_n_0 ;
  wire \g_mul[3].pr[2]_i_33_n_0 ;
  wire \g_mul[3].pr[2]_i_34_n_0 ;
  wire \g_mul[3].pr[2]_i_35_n_0 ;
  wire \g_mul[3].pr[2]_i_36_n_0 ;
  wire \g_mul[3].pr[2]_i_37_n_0 ;
  wire \g_mul[3].pr[2]_i_39_n_0 ;
  wire \g_mul[3].pr[2]_i_3_n_0 ;
  wire \g_mul[3].pr[2]_i_40_n_0 ;
  wire \g_mul[3].pr[2]_i_41_n_0 ;
  wire \g_mul[3].pr[2]_i_42_n_0 ;
  wire \g_mul[3].pr[2]_i_43_n_0 ;
  wire \g_mul[3].pr[2]_i_44_n_0 ;
  wire \g_mul[3].pr[2]_i_45_n_0 ;
  wire \g_mul[3].pr[2]_i_46_n_0 ;
  wire \g_mul[3].pr[2]_i_47_n_0 ;
  wire \g_mul[3].pr[2]_i_48_n_0 ;
  wire \g_mul[3].pr[2]_i_4_n_0 ;
  wire \g_mul[3].pr[2]_i_5_n_0 ;
  wire \g_mul[3].pr[2]_i_6_n_0 ;
  wire \g_mul[3].pr[2]_i_9_n_0 ;
  wire [1:0]\g_mul[3].pr[3]_i_10_0 ;
  wire \g_mul[3].pr[3]_i_10_n_0 ;
  wire \g_mul[3].pr[3]_i_11_n_0 ;
  wire \g_mul[3].pr[3]_i_12_n_0 ;
  wire \g_mul[3].pr[3]_i_13_n_0 ;
  wire \g_mul[3].pr[3]_i_14_n_0 ;
  wire \g_mul[3].pr[3]_i_17_n_0 ;
  wire \g_mul[3].pr[3]_i_18_n_0 ;
  wire \g_mul[3].pr[3]_i_19_n_0 ;
  wire \g_mul[3].pr[3]_i_20_n_0 ;
  wire \g_mul[3].pr[3]_i_21_n_0 ;
  wire \g_mul[3].pr[3]_i_22_n_0 ;
  wire \g_mul[3].pr[3]_i_23_n_0 ;
  wire \g_mul[3].pr[3]_i_24_n_0 ;
  wire \g_mul[3].pr[3]_i_25_n_0 ;
  wire \g_mul[3].pr[3]_i_26_n_0 ;
  wire \g_mul[3].pr[3]_i_28_n_0 ;
  wire \g_mul[3].pr[3]_i_29_n_0 ;
  wire \g_mul[3].pr[3]_i_30_n_0 ;
  wire \g_mul[3].pr[3]_i_31_n_0 ;
  wire \g_mul[3].pr[3]_i_32_n_0 ;
  wire \g_mul[3].pr[3]_i_33_n_0 ;
  wire \g_mul[3].pr[3]_i_3_n_0 ;
  wire \g_mul[3].pr[3]_i_4_n_0 ;
  wire \g_mul[3].pr[3]_i_5_n_0 ;
  wire \g_mul[3].pr[3]_i_6_n_0 ;
  wire \g_mul[3].pr[3]_i_7_n_0 ;
  wire [1:0]\g_mul[3].pr_reg[11]_i_18_0 ;
  wire \g_mul[3].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[3].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[3].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[3].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[3].pr_reg[11]_i_1_n_7 ;
  wire [1:0]\g_mul[3].pr_reg[15] ;
  wire \g_mul[3].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[3].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[3].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[3].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[3].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[3].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[3].pr_reg[15]_i_1_n_7 ;
  wire [1:0]\g_mul[3].pr_reg[15]_i_8_0 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_10 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_11 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_12 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_13 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_14 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_15 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_7 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_8 ;
  wire \g_mul[3].pr_reg[15]_i_8_n_9 ;
  wire [1:0]\g_mul[3].pr_reg[2] ;
  wire [1:0]\g_mul[3].pr_reg[2]_0 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[3].pr_reg[2]_i_1_n_9 ;
  wire [1:0]\g_mul[3].pr_reg[3] ;
  wire [1:0]\g_mul[3].pr_reg[3]_0 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[3].pr_reg[3]_i_2_n_9 ;
  wire [4:0]\g_mul[5].pr[11]_i_15 ;
  wire [1:0]\g_mul[5].pr[11]_i_15_0 ;
  wire \g_mul[5].pr[15]_i_16_n_0 ;
  wire \g_mul[5].pr[15]_i_18_n_0 ;
  wire \g_mul[5].pr[15]_i_19_n_0 ;
  wire \g_mul[5].pr[15]_i_20_n_0 ;
  wire \g_mul[5].pr[15]_i_21_n_0 ;
  wire \g_mul[5].pr[15]_i_22_n_0 ;
  wire \g_mul[5].pr[15]_i_23_n_0 ;
  wire [0:0]\g_mul[5].pr[15]_i_26_0 ;
  wire [7:0]\g_mul[5].pr[15]_i_26_1 ;
  wire \g_mul[5].pr[15]_i_26_n_0 ;
  wire \g_mul[5].pr[2]_i_29_n_0 ;
  wire \g_mul[5].pr[2]_i_30_n_0 ;
  wire \g_mul[5].pr[2]_i_31_n_0 ;
  wire \g_mul[5].pr[2]_i_32_n_0 ;
  wire \g_mul[5].pr[2]_i_33_n_0 ;
  wire [5:0]\g_mul[5].pr[2]_i_34_0 ;
  wire \g_mul[5].pr[2]_i_34_n_0 ;
  wire \g_mul[5].pr[2]_i_35_n_0 ;
  wire \g_mul[5].pr[2]_i_36_n_0 ;
  wire \g_mul[5].pr[2]_i_37_n_0 ;
  wire \g_mul[5].pr[2]_i_38_n_0 ;
  wire \g_mul[5].pr[2]_i_39_n_0 ;
  wire \g_mul[5].pr[2]_i_40_n_0 ;
  wire \g_mul[5].pr[2]_i_41_n_0 ;
  wire \g_mul[5].pr[2]_i_43_n_0 ;
  wire \g_mul[5].pr[2]_i_45_n_0 ;
  wire \g_mul[5].pr[2]_i_46_n_0 ;
  wire \g_mul[5].pr[2]_i_47_n_0 ;
  wire \g_mul[5].pr[2]_i_48_n_0 ;
  wire \g_mul[5].pr[2]_i_49_n_0 ;
  wire \g_mul[5].pr[2]_i_51_n_0 ;
  wire \g_mul[5].pr[2]_i_52_n_0 ;
  wire \g_mul[5].pr[2]_i_53_n_0 ;
  wire \g_mul[5].pr[2]_i_54_n_0 ;
  wire \g_mul[5].pr[2]_i_55_n_0 ;
  wire \g_mul[5].pr[2]_i_56_n_0 ;
  wire \g_mul[5].pr[2]_i_57_n_0 ;
  wire \g_mul[5].pr[2]_i_58_n_0 ;
  wire \g_mul[5].pr[2]_i_59_n_0 ;
  wire \g_mul[5].pr[2]_i_60_n_0 ;
  wire \g_mul[5].pr[2]_i_61_n_0 ;
  wire \g_mul[5].pr[2]_i_62_n_0 ;
  wire \g_mul[5].pr[2]_i_63_n_0 ;
  wire \g_mul[5].pr[2]_i_64_n_0 ;
  wire \g_mul[5].pr[2]_i_65_n_0 ;
  wire \g_mul[5].pr[2]_i_66_n_0 ;
  wire \g_mul[5].pr[2]_i_67_n_0 ;
  wire \g_mul[5].pr[2]_i_68_n_0 ;
  wire \g_mul[5].pr[2]_i_69_n_0 ;
  wire [1:0]\g_mul[5].pr[3]_i_10 ;
  wire [1:0]\g_mul[5].pr[3]_i_11_0 ;
  wire \g_mul[5].pr[3]_i_22_n_0 ;
  wire \g_mul[5].pr[3]_i_23_n_0 ;
  wire \g_mul[5].pr[3]_i_24_n_0 ;
  wire \g_mul[5].pr[3]_i_25_n_0 ;
  wire \g_mul[5].pr[3]_i_26_n_0 ;
  wire [5:0]\g_mul[5].pr[3]_i_27_0 ;
  wire \g_mul[5].pr[3]_i_27_n_0 ;
  wire \g_mul[5].pr[3]_i_28_n_0 ;
  wire \g_mul[5].pr[3]_i_29_n_0 ;
  wire \g_mul[5].pr[3]_i_30_n_0 ;
  wire \g_mul[5].pr[3]_i_31_n_0 ;
  wire \g_mul[5].pr[3]_i_32_n_0 ;
  wire \g_mul[5].pr[3]_i_33_n_0 ;
  wire [1:0]\g_mul[5].pr_reg[11]_i_18 ;
  wire [1:0]\g_mul[5].pr_reg[15]_i_8_0 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[5].pr_reg[15]_i_8_n_7 ;
  wire [0:0]\g_mul[6].pr[11]_i_10_0 ;
  wire [0:0]\g_mul[6].pr[11]_i_10_1 ;
  wire \g_mul[6].pr[11]_i_10_n_0 ;
  wire \g_mul[6].pr[11]_i_11_n_0 ;
  wire \g_mul[6].pr[11]_i_12_n_0 ;
  wire \g_mul[6].pr[11]_i_13_n_0 ;
  wire \g_mul[6].pr[11]_i_14_n_0 ;
  wire \g_mul[6].pr[11]_i_15_n_0 ;
  wire \g_mul[6].pr[11]_i_16_n_0 ;
  wire \g_mul[6].pr[11]_i_17_n_0 ;
  wire \g_mul[6].pr[11]_i_20_n_0 ;
  wire \g_mul[6].pr[11]_i_21_n_0 ;
  wire \g_mul[6].pr[11]_i_2_n_0 ;
  wire \g_mul[6].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[6].pr[11]_i_4_0 ;
  wire [0:0]\g_mul[6].pr[11]_i_4_1 ;
  wire \g_mul[6].pr[11]_i_4_n_0 ;
  wire \g_mul[6].pr[11]_i_5_n_0 ;
  wire [3:0]\g_mul[6].pr[11]_i_6_0 ;
  wire [0:0]\g_mul[6].pr[11]_i_6_1 ;
  wire \g_mul[6].pr[11]_i_6_n_0 ;
  wire \g_mul[6].pr[11]_i_7_n_0 ;
  wire \g_mul[6].pr[11]_i_8_n_0 ;
  wire \g_mul[6].pr[11]_i_9_n_0 ;
  wire \g_mul[6].pr[15]_i_16_n_0 ;
  wire \g_mul[6].pr[15]_i_17_n_0 ;
  wire \g_mul[6].pr[15]_i_18_n_0 ;
  wire \g_mul[6].pr[15]_i_19_n_0 ;
  wire \g_mul[6].pr[15]_i_20_n_0 ;
  wire \g_mul[6].pr[15]_i_21_n_0 ;
  wire \g_mul[6].pr[15]_i_22_n_0 ;
  wire [1:0]\g_mul[6].pr[15]_i_23_0 ;
  wire \g_mul[6].pr[15]_i_23_n_0 ;
  wire \g_mul[6].pr[15]_i_24_n_0 ;
  wire [0:0]\g_mul[6].pr[15]_i_26_0 ;
  wire \g_mul[6].pr[15]_i_26_n_0 ;
  wire [1:0]\g_mul[6].pr[15]_i_32_0 ;
  wire \g_mul[6].pr[15]_i_32_n_0 ;
  wire \g_mul[6].pr[15]_i_33_n_0 ;
  wire [1:0]\g_mul[6].pr[15]_i_34 ;
  wire \g_mul[6].pr[15]_i_35_n_0 ;
  wire \g_mul[6].pr[15]_i_36_n_0 ;
  wire \g_mul[6].pr[15]_i_37_n_0 ;
  wire \g_mul[6].pr[15]_i_38_n_0 ;
  wire \g_mul[6].pr[15]_i_39_n_0 ;
  wire \g_mul[6].pr[15]_i_3_n_0 ;
  wire \g_mul[6].pr[15]_i_4_n_0 ;
  wire \g_mul[6].pr[15]_i_5_n_0 ;
  wire \g_mul[6].pr[15]_i_6_n_0 ;
  wire \g_mul[6].pr[15]_i_7_n_0 ;
  wire \g_mul[6].pr[2]_i_10_n_0 ;
  wire \g_mul[6].pr[2]_i_11_n_0 ;
  wire \g_mul[6].pr[2]_i_12_n_0 ;
  wire \g_mul[6].pr[2]_i_13_n_0 ;
  wire \g_mul[6].pr[2]_i_14_n_0 ;
  wire \g_mul[6].pr[2]_i_16_n_0 ;
  wire \g_mul[6].pr[2]_i_17_n_0 ;
  wire \g_mul[6].pr[2]_i_18_n_0 ;
  wire \g_mul[6].pr[2]_i_19_n_0 ;
  wire \g_mul[6].pr[2]_i_20_n_0 ;
  wire \g_mul[6].pr[2]_i_21_n_0 ;
  wire \g_mul[6].pr[2]_i_22_n_0 ;
  wire \g_mul[6].pr[2]_i_23_n_0 ;
  wire \g_mul[6].pr[2]_i_24_n_0 ;
  wire \g_mul[6].pr[2]_i_25_n_0 ;
  wire \g_mul[6].pr[2]_i_26_n_0 ;
  wire \g_mul[6].pr[2]_i_27_n_0 ;
  wire \g_mul[6].pr[2]_i_28_n_0 ;
  wire \g_mul[6].pr[2]_i_2_n_0 ;
  wire \g_mul[6].pr[2]_i_32_n_0 ;
  wire \g_mul[6].pr[2]_i_34_n_0 ;
  wire \g_mul[6].pr[2]_i_3_n_0 ;
  wire \g_mul[6].pr[2]_i_41_n_0 ;
  wire \g_mul[6].pr[2]_i_42_n_0 ;
  wire \g_mul[6].pr[2]_i_43_n_0 ;
  wire \g_mul[6].pr[2]_i_44_n_0 ;
  wire \g_mul[6].pr[2]_i_45_n_0 ;
  wire \g_mul[6].pr[2]_i_46_n_0 ;
  wire \g_mul[6].pr[2]_i_47_n_0 ;
  wire \g_mul[6].pr[2]_i_48_n_0 ;
  wire \g_mul[6].pr[2]_i_49_n_0 ;
  wire \g_mul[6].pr[2]_i_4_n_0 ;
  wire \g_mul[6].pr[2]_i_50_n_0 ;
  wire \g_mul[6].pr[2]_i_51_n_0 ;
  wire \g_mul[6].pr[2]_i_52_n_0 ;
  wire \g_mul[6].pr[2]_i_53_n_0 ;
  wire \g_mul[6].pr[2]_i_54_n_0 ;
  wire \g_mul[6].pr[2]_i_5_n_0 ;
  wire \g_mul[6].pr[2]_i_6_n_0 ;
  wire \g_mul[6].pr[2]_i_9_n_0 ;
  wire \g_mul[6].pr[3]_i_10_n_0 ;
  wire \g_mul[6].pr[3]_i_11_n_0 ;
  wire \g_mul[6].pr[3]_i_12_n_0 ;
  wire \g_mul[6].pr[3]_i_13_n_0 ;
  wire \g_mul[6].pr[3]_i_14_n_0 ;
  wire \g_mul[6].pr[3]_i_15_n_0 ;
  wire \g_mul[6].pr[3]_i_17_n_0 ;
  wire \g_mul[6].pr[3]_i_18_n_0 ;
  wire \g_mul[6].pr[3]_i_19_n_0 ;
  wire \g_mul[6].pr[3]_i_20_n_0 ;
  wire \g_mul[6].pr[3]_i_21_n_0 ;
  wire \g_mul[6].pr[3]_i_22_n_0 ;
  wire \g_mul[6].pr[3]_i_23_n_0 ;
  wire \g_mul[6].pr[3]_i_24_n_0 ;
  wire \g_mul[6].pr[3]_i_25_n_0 ;
  wire \g_mul[6].pr[3]_i_26_n_0 ;
  wire \g_mul[6].pr[3]_i_27_n_0 ;
  wire \g_mul[6].pr[3]_i_28_n_0 ;
  wire \g_mul[6].pr[3]_i_29_n_0 ;
  wire \g_mul[6].pr[3]_i_31_n_0 ;
  wire \g_mul[6].pr[3]_i_33_n_0 ;
  wire \g_mul[6].pr[3]_i_3_n_0 ;
  wire \g_mul[6].pr[3]_i_4_n_0 ;
  wire \g_mul[6].pr[3]_i_5_n_0 ;
  wire \g_mul[6].pr[3]_i_6_n_0 ;
  wire \g_mul[6].pr[3]_i_7_n_0 ;
  wire [1:0]\g_mul[6].pr_reg[11]_i_18_0 ;
  wire \g_mul[6].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[6].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[6].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[6].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[6].pr_reg[11]_i_1_n_7 ;
  wire [1:0]\g_mul[6].pr_reg[15] ;
  wire \g_mul[6].pr_reg[15]_i_11_n_14 ;
  wire \g_mul[6].pr_reg[15]_i_11_n_15 ;
  wire \g_mul[6].pr_reg[15]_i_11_n_6 ;
  wire \g_mul[6].pr_reg[15]_i_11_n_7 ;
  wire \g_mul[6].pr_reg[15]_i_1_n_5 ;
  wire \g_mul[6].pr_reg[15]_i_1_n_6 ;
  wire \g_mul[6].pr_reg[15]_i_1_n_7 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_10 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_11 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_12 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_13 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_14 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_15 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_7 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_8 ;
  wire \g_mul[6].pr_reg[15]_i_8_n_9 ;
  wire [1:0]\g_mul[6].pr_reg[2] ;
  wire [0:0]\g_mul[6].pr_reg[2]_0 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[6].pr_reg[2]_i_1_n_9 ;
  wire [1:0]\g_mul[6].pr_reg[3] ;
  wire [0:0]\g_mul[6].pr_reg[3]_0 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[6].pr_reg[3]_i_2_n_9 ;
  wire [4:0]\g_mul[7].pr[11]_i_15 ;
  wire [1:0]\g_mul[7].pr[11]_i_15_0 ;
  wire \g_mul[7].pr[15]_i_16_n_0 ;
  wire \g_mul[7].pr[15]_i_18_n_0 ;
  wire \g_mul[7].pr[15]_i_19_n_0 ;
  wire \g_mul[7].pr[15]_i_20_n_0 ;
  wire \g_mul[7].pr[15]_i_21_n_0 ;
  wire \g_mul[7].pr[15]_i_22_n_0 ;
  wire \g_mul[7].pr[15]_i_23_n_0 ;
  wire [0:0]\g_mul[7].pr[15]_i_26_0 ;
  wire [7:0]\g_mul[7].pr[15]_i_26_1 ;
  wire \g_mul[7].pr[15]_i_26_n_0 ;
  wire \g_mul[7].pr[2]_i_29_n_0 ;
  wire \g_mul[7].pr[2]_i_30_n_0 ;
  wire \g_mul[7].pr[2]_i_31_n_0 ;
  wire \g_mul[7].pr[2]_i_32_n_0 ;
  wire \g_mul[7].pr[2]_i_33_n_0 ;
  wire [5:0]\g_mul[7].pr[2]_i_34_0 ;
  wire \g_mul[7].pr[2]_i_34_n_0 ;
  wire \g_mul[7].pr[2]_i_35_n_0 ;
  wire \g_mul[7].pr[2]_i_36_n_0 ;
  wire \g_mul[7].pr[2]_i_37_n_0 ;
  wire \g_mul[7].pr[2]_i_38_n_0 ;
  wire \g_mul[7].pr[2]_i_39_n_0 ;
  wire \g_mul[7].pr[2]_i_40_n_0 ;
  wire \g_mul[7].pr[2]_i_41_n_0 ;
  wire \g_mul[7].pr[2]_i_43_n_0 ;
  wire \g_mul[7].pr[2]_i_45_n_0 ;
  wire \g_mul[7].pr[2]_i_46_n_0 ;
  wire \g_mul[7].pr[2]_i_47_n_0 ;
  wire \g_mul[7].pr[2]_i_48_n_0 ;
  wire \g_mul[7].pr[2]_i_49_n_0 ;
  wire \g_mul[7].pr[2]_i_51_n_0 ;
  wire \g_mul[7].pr[2]_i_52_n_0 ;
  wire \g_mul[7].pr[2]_i_53_n_0 ;
  wire \g_mul[7].pr[2]_i_54_n_0 ;
  wire \g_mul[7].pr[2]_i_55_n_0 ;
  wire \g_mul[7].pr[2]_i_56_n_0 ;
  wire \g_mul[7].pr[2]_i_57_n_0 ;
  wire \g_mul[7].pr[2]_i_58_n_0 ;
  wire \g_mul[7].pr[2]_i_59_n_0 ;
  wire \g_mul[7].pr[2]_i_60_n_0 ;
  wire \g_mul[7].pr[2]_i_61_n_0 ;
  wire \g_mul[7].pr[2]_i_62_n_0 ;
  wire \g_mul[7].pr[2]_i_63_n_0 ;
  wire \g_mul[7].pr[2]_i_64_n_0 ;
  wire \g_mul[7].pr[2]_i_65_n_0 ;
  wire \g_mul[7].pr[2]_i_66_n_0 ;
  wire \g_mul[7].pr[2]_i_67_n_0 ;
  wire \g_mul[7].pr[2]_i_68_n_0 ;
  wire \g_mul[7].pr[2]_i_69_n_0 ;
  wire \g_mul[7].pr[2]_i_70_n_0 ;
  wire [1:0]\g_mul[7].pr[3]_i_10 ;
  wire [1:0]\g_mul[7].pr[3]_i_11_0 ;
  wire \g_mul[7].pr[3]_i_22_n_0 ;
  wire \g_mul[7].pr[3]_i_23_n_0 ;
  wire \g_mul[7].pr[3]_i_24_n_0 ;
  wire \g_mul[7].pr[3]_i_25_n_0 ;
  wire \g_mul[7].pr[3]_i_26_n_0 ;
  wire [5:0]\g_mul[7].pr[3]_i_27_0 ;
  wire \g_mul[7].pr[3]_i_27_n_0 ;
  wire \g_mul[7].pr[3]_i_28_n_0 ;
  wire \g_mul[7].pr[3]_i_29_n_0 ;
  wire \g_mul[7].pr[3]_i_30_n_0 ;
  wire \g_mul[7].pr[3]_i_31_n_0 ;
  wire \g_mul[7].pr[3]_i_32_n_0 ;
  wire \g_mul[7].pr[3]_i_33_n_0 ;
  wire [1:0]\g_mul[7].pr_reg[11]_i_18 ;
  wire [1:0]\g_mul[7].pr_reg[15]_i_8_0 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[7].pr_reg[15]_i_8_n_7 ;
  wire [6:0]\g_mul[8].pr[2]_i_34 ;
  wire \g_mul[8].pr[2]_i_53_n_0 ;
  wire \g_mul[8].pr[2]_i_54_n_0 ;
  wire \g_mul[8].pr[2]_i_55_n_0 ;
  wire \g_mul[8].pr[2]_i_56_n_0 ;
  wire [6:0]\g_mul[8].pr[3]_i_27 ;
  wire [2:0]\g_mul[8].pr_reg[15] ;
  wire [0:0]\g_mul[8].pr_reg[15]_0 ;
  wire [2:0]\g_mul[8].pr_reg[15]_i_3 ;
  wire \g_mul[8].pr_reg[2] ;
  wire \g_mul[8].pr_reg[2]_0 ;
  wire \g_mul[8].pr_reg[2]_1 ;
  wire \g_mul[8].pr_reg[2]_10 ;
  wire \g_mul[8].pr_reg[2]_2 ;
  wire \g_mul[8].pr_reg[2]_3 ;
  wire \g_mul[8].pr_reg[2]_4 ;
  wire \g_mul[8].pr_reg[2]_5 ;
  wire \g_mul[8].pr_reg[2]_6 ;
  wire \g_mul[8].pr_reg[2]_7 ;
  wire \g_mul[8].pr_reg[2]_8 ;
  wire \g_mul[8].pr_reg[2]_9 ;
  wire [57:0]\g_mul[8].pr_reg[3]_i_2 ;
  wire \g_mul[8].pr_reg[3]_i_2_0 ;
  wire \g_mul[8].pr_reg[3]_i_2_1 ;
  wire \g_mul[8].pr_reg[3]_i_2_10 ;
  wire \g_mul[8].pr_reg[3]_i_2_11 ;
  wire \g_mul[8].pr_reg[3]_i_2_2 ;
  wire \g_mul[8].pr_reg[3]_i_2_3 ;
  wire \g_mul[8].pr_reg[3]_i_2_4 ;
  wire \g_mul[8].pr_reg[3]_i_2_5 ;
  wire \g_mul[8].pr_reg[3]_i_2_6 ;
  wire \g_mul[8].pr_reg[3]_i_2_7 ;
  wire \g_mul[8].pr_reg[3]_i_2_8 ;
  wire \g_mul[8].pr_reg[3]_i_2_9 ;
  wire [5:0]mem_reg;
  wire [5:0]mem_reg_0;
  wire mem_reg_1;
  wire mem_reg_10;
  wire mem_reg_11;
  wire mem_reg_12;
  wire mem_reg_13;
  wire mem_reg_14;
  wire mem_reg_15;
  wire mem_reg_16;
  wire mem_reg_17;
  wire mem_reg_18;
  wire mem_reg_19;
  wire mem_reg_2;
  wire mem_reg_20;
  wire mem_reg_21;
  wire mem_reg_22;
  wire mem_reg_23;
  wire mem_reg_24;
  wire mem_reg_25;
  wire mem_reg_26;
  wire mem_reg_27;
  wire mem_reg_28;
  wire [0:0]mem_reg_29;
  wire mem_reg_3;
  wire [0:0]mem_reg_30;
  wire mem_reg_4;
  wire mem_reg_5;
  wire mem_reg_6;
  wire mem_reg_7;
  wire mem_reg_8;
  wire mem_reg_9;
  wire mode_sel;
  wire [3:0]p_0_in;
  wire [15:0]p_0_in__0;
  wire [0:0]ph_sel;
  wire [31:0]rdata;
  wire sh_en;
  wire [7:0]w_flat0;
  wire [7:0]w_flat010_out;
  wire [7:0]w_flat012_out;
  wire [7:0]w_flat014_out;
  wire [7:0]w_flat016_out;
  wire [7:0]w_flat02_out;
  wire [7:0]w_flat04_out;
  wire [7:0]w_flat06_out;
  wire [31:0]\w_reg[0]_7 ;
  wire [31:0]\w_reg[1]_6 ;
  wire [31:0]\w_reg[2]_1 ;
  wire [159:128]win;
  wire [39:0]x_flat;
  wire [7:6]\NLW_cy_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:7]\NLW_cy_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[1].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[1].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[1].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[1].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[1].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[1].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[2].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[2].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[2].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[2].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[2].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[2].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[3].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[3].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[3].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[3].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[3].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[3].pr_reg[15]_i_11_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[6].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[6].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[6].pr_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[6].pr_reg[15]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[6].pr_reg[15]_i_11_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[6].pr_reg[15]_i_11_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \cnt[0]_i_1 
       (.I0(\cnt_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair154" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt[1]_i_1 
       (.I0(\cnt_reg_n_0_[0] ),
        .I1(cnt_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \cnt[2]_i_1 
       (.I0(cnt_reg[2]),
        .I1(cnt_reg[1]),
        .I2(\cnt_reg_n_0_[0] ),
        .O(p_0_in[2]));
  LUT4 #(
    .INIT(16'h02AA)) 
    \cnt[3]_i_1 
       (.I0(sh_en),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[2]),
        .I3(cnt_reg[3]),
        .O(cnt));
  (* SOFT_HLUTNM = "soft_lutpair145" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cnt[3]_i_2 
       (.I0(cnt_reg[3]),
        .I1(\cnt_reg_n_0_[0] ),
        .I2(cnt_reg[1]),
        .I3(cnt_reg[2]),
        .O(p_0_in[3]));
  FDRE \cnt_reg[0] 
       (.C(aclk),
        .CE(cnt),
        .D(p_0_in[0]),
        .Q(\cnt_reg_n_0_[0] ),
        .R(SR));
  FDRE \cnt_reg[1] 
       (.C(aclk),
        .CE(cnt),
        .D(p_0_in[1]),
        .Q(cnt_reg[1]),
        .R(SR));
  FDRE \cnt_reg[2] 
       (.C(aclk),
        .CE(cnt),
        .D(p_0_in[2]),
        .Q(cnt_reg[2]),
        .R(SR));
  FDRE \cnt_reg[3] 
       (.C(aclk),
        .CE(cnt),
        .D(p_0_in[3]),
        .Q(cnt_reg[3]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \cx[0]_i_1 
       (.I0(\cx_reg_n_0_[0] ),
        .O(cx[0]));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \cx[10]_i_1 
       (.I0(\cx_reg_n_0_[8] ),
        .I1(\cx_reg_n_0_[6] ),
        .I2(\cx[10]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[7] ),
        .I4(\cx_reg_n_0_[9] ),
        .I5(\cx_reg_n_0_[10] ),
        .O(cx[10]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \cx[10]_i_2 
       (.I0(\cx_reg_n_0_[4] ),
        .I1(\cx_reg_n_0_[2] ),
        .I2(\cx_reg_n_0_[1] ),
        .I3(\cx_reg_n_0_[0] ),
        .I4(\cx_reg_n_0_[3] ),
        .I5(\cx_reg_n_0_[5] ),
        .O(\cx[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    \cx[11]_i_1 
       (.I0(\cx_reg_n_0_[11] ),
        .I1(\cx_reg_n_0_[8] ),
        .I2(\cx[12]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[9] ),
        .I4(\cx_reg_n_0_[10] ),
        .O(cx[11]));
  LUT6 #(
    .INIT(64'hAA6AAAAAAAAAAAAA)) 
    \cx[12]_i_1 
       (.I0(\cx_reg_n_0_[12] ),
        .I1(\cx_reg_n_0_[10] ),
        .I2(\cx_reg_n_0_[9] ),
        .I3(\cx[12]_i_2_n_0 ),
        .I4(\cx_reg_n_0_[8] ),
        .I5(\cx_reg_n_0_[11] ),
        .O(cx[12]));
  LUT6 #(
    .INIT(64'hF7FFFFFFFFFFFFFF)) 
    \cx[12]_i_2 
       (.I0(\cx_reg_n_0_[6] ),
        .I1(\cx_reg_n_0_[4] ),
        .I2(\cx[7]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[3] ),
        .I4(\cx_reg_n_0_[5] ),
        .I5(\cx_reg_n_0_[7] ),
        .O(\cx[12]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \cx[13]_i_1 
       (.I0(\cx_reg_n_0_[13] ),
        .I1(\cx_reg_n_0_[11] ),
        .I2(\cx[15]_i_4_n_0 ),
        .I3(\cx_reg_n_0_[12] ),
        .O(cx[13]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cx[14]_i_1 
       (.I0(\cx_reg_n_0_[14] ),
        .I1(\cx_reg_n_0_[12] ),
        .I2(\cx[15]_i_4_n_0 ),
        .I3(\cx_reg_n_0_[11] ),
        .I4(\cx_reg_n_0_[13] ),
        .O(cx[14]));
  LUT4 #(
    .INIT(16'hA800)) 
    \cx[15]_i_2 
       (.I0(sh_en),
        .I1(cnt_reg[1]),
        .I2(cnt_reg[2]),
        .I3(cnt_reg[3]),
        .O(\cx[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cx[15]_i_3 
       (.I0(\cx_reg_n_0_[15] ),
        .I1(\cx_reg_n_0_[13] ),
        .I2(\cx_reg_n_0_[11] ),
        .I3(\cx[15]_i_4_n_0 ),
        .I4(\cx_reg_n_0_[12] ),
        .I5(\cx_reg_n_0_[14] ),
        .O(cx[15]));
  LUT6 #(
    .INIT(64'h0080000000000000)) 
    \cx[15]_i_4 
       (.I0(\cx_reg_n_0_[10] ),
        .I1(\cx_reg_n_0_[9] ),
        .I2(\cx_reg_n_0_[7] ),
        .I3(\cx[10]_i_2_n_0 ),
        .I4(\cx_reg_n_0_[6] ),
        .I5(\cx_reg_n_0_[8] ),
        .O(\cx[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cx[1]_i_1 
       (.I0(\cx_reg_n_0_[1] ),
        .I1(\cx_reg_n_0_[0] ),
        .O(cx[1]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \cx[2]_i_1 
       (.I0(\cx_reg_n_0_[2] ),
        .I1(\cx_reg_n_0_[1] ),
        .I2(\cx_reg_n_0_[0] ),
        .O(cx[2]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \cx[3]_i_1 
       (.I0(\cx[3]_i_2_n_0 ),
        .I1(\cx_reg_n_0_[0] ),
        .I2(\cx_reg_n_0_[1] ),
        .I3(\cx_reg_n_0_[2] ),
        .I4(\cx_reg_n_0_[3] ),
        .O(cx[3]));
  (* SOFT_HLUTNM = "soft_lutpair147" *) 
  LUT4 #(
    .INIT(16'hFF7F)) 
    \cx[3]_i_2 
       (.I0(\cx_reg_n_0_[2] ),
        .I1(\cx_reg_n_0_[1] ),
        .I2(\cx_reg_n_0_[0] ),
        .I3(\cx[3]_i_3_n_0 ),
        .O(\cx[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \cx[3]_i_3 
       (.I0(\cx[3]_i_4_n_0 ),
        .I1(\cx[3]_i_5_n_0 ),
        .I2(\cx_reg_n_0_[10] ),
        .I3(\cx_reg_n_0_[9] ),
        .I4(\cx_reg_n_0_[11] ),
        .O(\cx[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \cx[3]_i_4 
       (.I0(\cx_reg_n_0_[15] ),
        .I1(\cx_reg_n_0_[13] ),
        .I2(\cx_reg_n_0_[4] ),
        .I3(\cx_reg_n_0_[14] ),
        .I4(\cx_reg_n_0_[12] ),
        .I5(\cx_reg_n_0_[3] ),
        .O(\cx[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \cx[3]_i_5 
       (.I0(\cx_reg_n_0_[8] ),
        .I1(\cx_reg_n_0_[5] ),
        .I2(\cx_reg_n_0_[6] ),
        .I3(\cx_reg_n_0_[7] ),
        .O(\cx[3]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cx[4]_i_1 
       (.I0(\cx_reg_n_0_[4] ),
        .I1(\cx_reg_n_0_[2] ),
        .I2(\cx_reg_n_0_[1] ),
        .I3(\cx_reg_n_0_[0] ),
        .I4(\cx_reg_n_0_[3] ),
        .O(cx[4]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \cx[5]_i_1 
       (.I0(\cx_reg_n_0_[5] ),
        .I1(\cx_reg_n_0_[3] ),
        .I2(\cx_reg_n_0_[0] ),
        .I3(\cx_reg_n_0_[1] ),
        .I4(\cx_reg_n_0_[2] ),
        .I5(\cx_reg_n_0_[4] ),
        .O(cx[5]));
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    \cx[6]_i_1 
       (.I0(\cx_reg_n_0_[6] ),
        .I1(\cx_reg_n_0_[4] ),
        .I2(\cx[7]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[3] ),
        .I4(\cx_reg_n_0_[5] ),
        .O(cx[6]));
  LUT6 #(
    .INIT(64'hAA6AAAAAAAAAAAAA)) 
    \cx[7]_i_1 
       (.I0(\cx_reg_n_0_[7] ),
        .I1(\cx_reg_n_0_[5] ),
        .I2(\cx_reg_n_0_[3] ),
        .I3(\cx[7]_i_2_n_0 ),
        .I4(\cx_reg_n_0_[4] ),
        .I5(\cx_reg_n_0_[6] ),
        .O(cx[7]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \cx[7]_i_2 
       (.I0(\cx_reg_n_0_[0] ),
        .I1(\cx_reg_n_0_[1] ),
        .I2(\cx_reg_n_0_[2] ),
        .O(\cx[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT4 #(
    .INIT(16'hA6AA)) 
    \cx[8]_i_1 
       (.I0(\cx_reg_n_0_[8] ),
        .I1(\cx_reg_n_0_[6] ),
        .I2(\cx[10]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[7] ),
        .O(cx[8]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT5 #(
    .INIT(32'hA6AAAAAA)) 
    \cx[9]_i_1 
       (.I0(\cx_reg_n_0_[9] ),
        .I1(\cx_reg_n_0_[7] ),
        .I2(\cx[10]_i_2_n_0 ),
        .I3(\cx_reg_n_0_[6] ),
        .I4(\cx_reg_n_0_[8] ),
        .O(cx[9]));
  FDRE \cx_reg[0] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[0]),
        .Q(\cx_reg_n_0_[0] ),
        .R(SR));
  FDRE \cx_reg[10] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[10]),
        .Q(\cx_reg_n_0_[10] ),
        .R(SR));
  FDRE \cx_reg[11] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[11]),
        .Q(\cx_reg_n_0_[11] ),
        .R(SR));
  FDRE \cx_reg[12] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[12]),
        .Q(\cx_reg_n_0_[12] ),
        .R(SR));
  FDRE \cx_reg[13] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[13]),
        .Q(\cx_reg_n_0_[13] ),
        .R(SR));
  FDRE \cx_reg[14] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[14]),
        .Q(\cx_reg_n_0_[14] ),
        .R(SR));
  FDRE \cx_reg[15] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[15]),
        .Q(\cx_reg_n_0_[15] ),
        .R(SR));
  FDRE \cx_reg[1] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[1]),
        .Q(\cx_reg_n_0_[1] ),
        .R(SR));
  FDRE \cx_reg[2] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[2]),
        .Q(\cx_reg_n_0_[2] ),
        .R(SR));
  FDRE \cx_reg[3] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[3]),
        .Q(\cx_reg_n_0_[3] ),
        .R(SR));
  FDRE \cx_reg[4] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[4]),
        .Q(\cx_reg_n_0_[4] ),
        .R(SR));
  FDRE \cx_reg[5] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[5]),
        .Q(\cx_reg_n_0_[5] ),
        .R(SR));
  FDRE \cx_reg[6] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[6]),
        .Q(\cx_reg_n_0_[6] ),
        .R(SR));
  FDRE \cx_reg[7] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[7]),
        .Q(\cx_reg_n_0_[7] ),
        .R(SR));
  FDRE \cx_reg[8] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[8]),
        .Q(\cx_reg_n_0_[8] ),
        .R(SR));
  FDRE \cx_reg[9] 
       (.C(aclk),
        .CE(\cx[15]_i_2_n_0 ),
        .D(cx[9]),
        .Q(\cx_reg_n_0_[9] ),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \cy[0]_i_1 
       (.I0(cy_reg[0]),
        .O(p_0_in__0[0]));
  LUT5 #(
    .INIT(32'h0000A800)) 
    \cy[15]_i_1 
       (.I0(cnt_reg[3]),
        .I1(cnt_reg[2]),
        .I2(cnt_reg[1]),
        .I3(sh_en),
        .I4(\cx[3]_i_2_n_0 ),
        .O(\cy[15]_i_1_n_0 ));
  FDRE \cy_reg[0] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[0]),
        .Q(cy_reg[0]),
        .R(SR));
  FDRE \cy_reg[10] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[10]),
        .Q(cy_reg[10]),
        .R(SR));
  FDRE \cy_reg[11] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[11]),
        .Q(cy_reg[11]),
        .R(SR));
  FDRE \cy_reg[12] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[12]),
        .Q(cy_reg[12]),
        .R(SR));
  FDRE \cy_reg[13] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[13]),
        .Q(cy_reg[13]),
        .R(SR));
  FDRE \cy_reg[14] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[14]),
        .Q(cy_reg[14]),
        .R(SR));
  FDRE \cy_reg[15] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[15]),
        .Q(cy_reg[15]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \cy_reg[15]_i_2 
       (.CI(\cy_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_cy_reg[15]_i_2_CO_UNCONNECTED [7:6],\cy_reg[15]_i_2_n_2 ,\cy_reg[15]_i_2_n_3 ,\cy_reg[15]_i_2_n_4 ,\cy_reg[15]_i_2_n_5 ,\cy_reg[15]_i_2_n_6 ,\cy_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_cy_reg[15]_i_2_O_UNCONNECTED [7],p_0_in__0[15:9]}),
        .S({1'b0,cy_reg[15:9]}));
  FDRE \cy_reg[1] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[1]),
        .Q(cy_reg[1]),
        .R(SR));
  FDRE \cy_reg[2] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[2]),
        .Q(cy_reg[2]),
        .R(SR));
  FDRE \cy_reg[3] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[3]),
        .Q(cy_reg[3]),
        .R(SR));
  FDRE \cy_reg[4] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[4]),
        .Q(cy_reg[4]),
        .R(SR));
  FDRE \cy_reg[5] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[5]),
        .Q(cy_reg[5]),
        .R(SR));
  FDRE \cy_reg[6] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[6]),
        .Q(cy_reg[6]),
        .R(SR));
  FDRE \cy_reg[7] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[7]),
        .Q(cy_reg[7]),
        .R(SR));
  FDRE \cy_reg[8] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[8]),
        .Q(cy_reg[8]),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \cy_reg[8]_i_1 
       (.CI(cy_reg[0]),
        .CI_TOP(1'b0),
        .CO({\cy_reg[8]_i_1_n_0 ,\cy_reg[8]_i_1_n_1 ,\cy_reg[8]_i_1_n_2 ,\cy_reg[8]_i_1_n_3 ,\cy_reg[8]_i_1_n_4 ,\cy_reg[8]_i_1_n_5 ,\cy_reg[8]_i_1_n_6 ,\cy_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(p_0_in__0[8:1]),
        .S(cy_reg[8:1]));
  FDRE \cy_reg[9] 
       (.C(aclk),
        .CE(\cy[15]_i_1_n_0 ),
        .D(p_0_in__0[9]),
        .Q(cy_reg[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[0]),
        .Q(\dl1_reg[0]_2 [0]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[10]),
        .Q(\dl1_reg[0]_2 [10]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[11]),
        .Q(\dl1_reg[0]_2 [11]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[12]),
        .Q(\dl1_reg[0]_2 [12]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[13]),
        .Q(\dl1_reg[0]_2 [13]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[14]),
        .Q(\dl1_reg[0]_2 [14]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[15]),
        .Q(\dl1_reg[0]_2 [15]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[16]),
        .Q(\dl1_reg[0]_2 [16]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[17]),
        .Q(\dl1_reg[0]_2 [17]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[18]),
        .Q(\dl1_reg[0]_2 [18]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[19]),
        .Q(\dl1_reg[0]_2 [19]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[1]),
        .Q(\dl1_reg[0]_2 [1]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[20]),
        .Q(\dl1_reg[0]_2 [20]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[21]),
        .Q(\dl1_reg[0]_2 [21]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[22]),
        .Q(\dl1_reg[0]_2 [22]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[23]),
        .Q(\dl1_reg[0]_2 [23]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[24]),
        .Q(\dl1_reg[0]_2 [24]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[25]),
        .Q(\dl1_reg[0]_2 [25]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[26]),
        .Q(\dl1_reg[0]_2 [26]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[27]),
        .Q(\dl1_reg[0]_2 [27]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[28]),
        .Q(\dl1_reg[0]_2 [28]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[29]),
        .Q(\dl1_reg[0]_2 [29]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[2]),
        .Q(\dl1_reg[0]_2 [2]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[30]),
        .Q(\dl1_reg[0]_2 [30]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[31]),
        .Q(\dl1_reg[0]_2 [31]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[3]),
        .Q(\dl1_reg[0]_2 [3]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[4]),
        .Q(\dl1_reg[0]_2 [4]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[5]),
        .Q(\dl1_reg[0]_2 [5]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[6]),
        .Q(\dl1_reg[0]_2 [6]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[7]),
        .Q(\dl1_reg[0]_2 [7]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[8]),
        .Q(\dl1_reg[0]_2 [8]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[0][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(rdata[9]),
        .Q(\dl1_reg[0]_2 [9]),
        .R(\dl1_reg[0][31]_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [0]),
        .Q(\dl1_reg[1]_3 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [10]),
        .Q(\dl1_reg[1]_3 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [11]),
        .Q(\dl1_reg[1]_3 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [12]),
        .Q(\dl1_reg[1]_3 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [13]),
        .Q(\dl1_reg[1]_3 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [14]),
        .Q(\dl1_reg[1]_3 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [15]),
        .Q(\dl1_reg[1]_3 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [16]),
        .Q(\dl1_reg[1]_3 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [17]),
        .Q(\dl1_reg[1]_3 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [18]),
        .Q(\dl1_reg[1]_3 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [19]),
        .Q(\dl1_reg[1]_3 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [1]),
        .Q(\dl1_reg[1]_3 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [20]),
        .Q(\dl1_reg[1]_3 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [21]),
        .Q(\dl1_reg[1]_3 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [22]),
        .Q(\dl1_reg[1]_3 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [23]),
        .Q(\dl1_reg[1]_3 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [24]),
        .Q(\dl1_reg[1]_3 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [25]),
        .Q(\dl1_reg[1]_3 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [26]),
        .Q(\dl1_reg[1]_3 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [27]),
        .Q(\dl1_reg[1]_3 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [28]),
        .Q(\dl1_reg[1]_3 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [29]),
        .Q(\dl1_reg[1]_3 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [2]),
        .Q(\dl1_reg[1]_3 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [30]),
        .Q(\dl1_reg[1]_3 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [31]),
        .Q(\dl1_reg[1]_3 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [3]),
        .Q(\dl1_reg[1]_3 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [4]),
        .Q(\dl1_reg[1]_3 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [5]),
        .Q(\dl1_reg[1]_3 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [6]),
        .Q(\dl1_reg[1]_3 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [7]),
        .Q(\dl1_reg[1]_3 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [8]),
        .Q(\dl1_reg[1]_3 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[1][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[0]_2 [9]),
        .Q(\dl1_reg[1]_3 [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [0]),
        .Q(\dl1_reg[2]_4 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [10]),
        .Q(\dl1_reg[2]_4 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [11]),
        .Q(\dl1_reg[2]_4 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [12]),
        .Q(\dl1_reg[2]_4 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [13]),
        .Q(\dl1_reg[2]_4 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [14]),
        .Q(\dl1_reg[2]_4 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [15]),
        .Q(\dl1_reg[2]_4 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [16]),
        .Q(\dl1_reg[2]_4 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [17]),
        .Q(\dl1_reg[2]_4 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [18]),
        .Q(\dl1_reg[2]_4 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [19]),
        .Q(\dl1_reg[2]_4 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [1]),
        .Q(\dl1_reg[2]_4 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [20]),
        .Q(\dl1_reg[2]_4 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [21]),
        .Q(\dl1_reg[2]_4 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [22]),
        .Q(\dl1_reg[2]_4 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [23]),
        .Q(\dl1_reg[2]_4 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [24]),
        .Q(\dl1_reg[2]_4 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [25]),
        .Q(\dl1_reg[2]_4 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [26]),
        .Q(\dl1_reg[2]_4 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [27]),
        .Q(\dl1_reg[2]_4 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [28]),
        .Q(\dl1_reg[2]_4 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [29]),
        .Q(\dl1_reg[2]_4 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [2]),
        .Q(\dl1_reg[2]_4 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [30]),
        .Q(\dl1_reg[2]_4 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [31]),
        .Q(\dl1_reg[2]_4 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [3]),
        .Q(\dl1_reg[2]_4 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [4]),
        .Q(\dl1_reg[2]_4 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [5]),
        .Q(\dl1_reg[2]_4 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [6]),
        .Q(\dl1_reg[2]_4 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [7]),
        .Q(\dl1_reg[2]_4 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [8]),
        .Q(\dl1_reg[2]_4 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl1_reg[2][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[1]_3 [9]),
        .Q(\dl1_reg[2]_4 [9]),
        .R(1'b0));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][0]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][0]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [0]),
        .Q(\dl1_reg[7][0]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][10]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][10]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [10]),
        .Q(\dl1_reg[7][10]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][11]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][11]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [11]),
        .Q(\dl1_reg[7][11]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][12]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][12]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [12]),
        .Q(\dl1_reg[7][12]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][13]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][13]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [13]),
        .Q(\dl1_reg[7][13]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][14]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][14]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [14]),
        .Q(\dl1_reg[7][14]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][15]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][15]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [15]),
        .Q(\dl1_reg[7][15]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][16]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][16]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [16]),
        .Q(\dl1_reg[7][16]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][17]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][17]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [17]),
        .Q(\dl1_reg[7][17]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][18]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][18]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [18]),
        .Q(\dl1_reg[7][18]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][19]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][19]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [19]),
        .Q(\dl1_reg[7][19]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][1]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][1]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [1]),
        .Q(\dl1_reg[7][1]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][20]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][20]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [20]),
        .Q(\dl1_reg[7][20]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][21]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][21]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [21]),
        .Q(\dl1_reg[7][21]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][22]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][22]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [22]),
        .Q(\dl1_reg[7][22]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][23]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][23]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [23]),
        .Q(\dl1_reg[7][23]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][24]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][24]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [24]),
        .Q(\dl1_reg[7][24]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][25]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][25]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [25]),
        .Q(\dl1_reg[7][25]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][26]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][26]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [26]),
        .Q(\dl1_reg[7][26]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][27]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][27]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [27]),
        .Q(\dl1_reg[7][27]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][28]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][28]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [28]),
        .Q(\dl1_reg[7][28]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][29]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][29]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [29]),
        .Q(\dl1_reg[7][29]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][2]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][2]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [2]),
        .Q(\dl1_reg[7][2]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][30]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][30]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [30]),
        .Q(\dl1_reg[7][30]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][31]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][31]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [31]),
        .Q(\dl1_reg[7][31]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][3]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][3]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [3]),
        .Q(\dl1_reg[7][3]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][4]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][4]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [4]),
        .Q(\dl1_reg[7][4]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][5]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][5]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [5]),
        .Q(\dl1_reg[7][5]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][6]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][6]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [6]),
        .Q(\dl1_reg[7][6]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][7]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][7]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [7]),
        .Q(\dl1_reg[7][7]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][8]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][8]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [8]),
        .Q(\dl1_reg[7][8]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl1_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl1_reg[7][9]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl1_reg[7][9]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl1_reg[2]_4 [9]),
        .Q(\dl1_reg[7][9]_srl5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][0]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][0]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][10]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][10]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][11]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][11]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][12]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][12]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][13]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][13]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][14]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][14]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][15]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][15]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][16]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][16]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][17]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][17]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][18]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][18]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][19]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][19]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][1]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][1]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][20]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][20]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][21]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][21]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][22]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][22]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][23]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][23]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][24]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][24]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][25]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][25]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][26]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][26]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][27]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][27]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][28]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][28]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][29]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][29]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][2]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][2]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][30]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][30]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][31]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][31]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][3]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][3]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][4]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][4]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][5]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][5]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][6]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][6]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][7]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][7]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][8]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][8]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[0][9]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl1_reg[7][9]_srl5_n_0 ),
        .Q(\dl2_reg[0]_0 [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [0]),
        .Q(win[128]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [10]),
        .Q(win[138]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [11]),
        .Q(win[139]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [12]),
        .Q(win[140]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [13]),
        .Q(win[141]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [14]),
        .Q(win[142]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [15]),
        .Q(win[143]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [16]),
        .Q(win[144]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [17]),
        .Q(win[145]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [18]),
        .Q(win[146]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [19]),
        .Q(win[147]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [1]),
        .Q(win[129]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [20]),
        .Q(win[148]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [21]),
        .Q(win[149]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [22]),
        .Q(win[150]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [23]),
        .Q(win[151]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [24]),
        .Q(win[152]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [25]),
        .Q(win[153]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [26]),
        .Q(win[154]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [27]),
        .Q(win[155]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [28]),
        .Q(win[156]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [29]),
        .Q(win[157]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [2]),
        .Q(win[130]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [30]),
        .Q(win[158]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [31]),
        .Q(win[159]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [3]),
        .Q(win[131]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [4]),
        .Q(win[132]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [5]),
        .Q(win[133]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [6]),
        .Q(win[134]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [7]),
        .Q(win[135]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [8]),
        .Q(win[136]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[1][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[0]_0 [9]),
        .Q(win[137]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[128]),
        .Q(\dl2_reg[2]_5 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[138]),
        .Q(\dl2_reg[2]_5 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[139]),
        .Q(\dl2_reg[2]_5 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[140]),
        .Q(\dl2_reg[2]_5 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[141]),
        .Q(\dl2_reg[2]_5 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[142]),
        .Q(\dl2_reg[2]_5 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[143]),
        .Q(\dl2_reg[2]_5 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[144]),
        .Q(\dl2_reg[2]_5 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[145]),
        .Q(\dl2_reg[2]_5 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[146]),
        .Q(\dl2_reg[2]_5 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[147]),
        .Q(\dl2_reg[2]_5 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[129]),
        .Q(\dl2_reg[2]_5 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[148]),
        .Q(\dl2_reg[2]_5 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[149]),
        .Q(\dl2_reg[2]_5 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[150]),
        .Q(\dl2_reg[2]_5 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[151]),
        .Q(\dl2_reg[2]_5 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[152]),
        .Q(\dl2_reg[2]_5 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[153]),
        .Q(\dl2_reg[2]_5 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[154]),
        .Q(\dl2_reg[2]_5 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[155]),
        .Q(\dl2_reg[2]_5 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[156]),
        .Q(\dl2_reg[2]_5 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[157]),
        .Q(\dl2_reg[2]_5 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[130]),
        .Q(\dl2_reg[2]_5 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[158]),
        .Q(\dl2_reg[2]_5 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[159]),
        .Q(\dl2_reg[2]_5 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[131]),
        .Q(\dl2_reg[2]_5 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[132]),
        .Q(\dl2_reg[2]_5 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[133]),
        .Q(\dl2_reg[2]_5 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[134]),
        .Q(\dl2_reg[2]_5 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[135]),
        .Q(\dl2_reg[2]_5 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[136]),
        .Q(\dl2_reg[2]_5 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \dl2_reg[2][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(win[137]),
        .Q(\dl2_reg[2]_5 [9]),
        .R(1'b0));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][0]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][0]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [0]),
        .Q(\dl2_reg[7][0]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][10]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][10]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [10]),
        .Q(\dl2_reg[7][10]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][11]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][11]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [11]),
        .Q(\dl2_reg[7][11]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][12]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][12]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [12]),
        .Q(\dl2_reg[7][12]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][13]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][13]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [13]),
        .Q(\dl2_reg[7][13]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][14]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][14]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [14]),
        .Q(\dl2_reg[7][14]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][15]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][15]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [15]),
        .Q(\dl2_reg[7][15]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][16]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][16]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [16]),
        .Q(\dl2_reg[7][16]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][17]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][17]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [17]),
        .Q(\dl2_reg[7][17]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][18]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][18]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [18]),
        .Q(\dl2_reg[7][18]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][19]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][19]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [19]),
        .Q(\dl2_reg[7][19]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][1]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][1]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [1]),
        .Q(\dl2_reg[7][1]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][20]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][20]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [20]),
        .Q(\dl2_reg[7][20]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][21]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][21]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [21]),
        .Q(\dl2_reg[7][21]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][22]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][22]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [22]),
        .Q(\dl2_reg[7][22]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][23]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][23]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [23]),
        .Q(\dl2_reg[7][23]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][24]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][24]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [24]),
        .Q(\dl2_reg[7][24]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][25]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][25]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [25]),
        .Q(\dl2_reg[7][25]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][26]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][26]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [26]),
        .Q(\dl2_reg[7][26]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][27]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][27]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [27]),
        .Q(\dl2_reg[7][27]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][28]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][28]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [28]),
        .Q(\dl2_reg[7][28]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][29]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][29]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [29]),
        .Q(\dl2_reg[7][29]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][2]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][2]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [2]),
        .Q(\dl2_reg[7][2]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][30]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][30]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [30]),
        .Q(\dl2_reg[7][30]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][31]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][31]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [31]),
        .Q(\dl2_reg[7][31]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][3]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][3]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [3]),
        .Q(\dl2_reg[7][3]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][4]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][4]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [4]),
        .Q(\dl2_reg[7][4]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][5]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][5]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [5]),
        .Q(\dl2_reg[7][5]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][6]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][6]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [6]),
        .Q(\dl2_reg[7][6]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][7]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][7]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [7]),
        .Q(\dl2_reg[7][7]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][8]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][8]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [8]),
        .Q(\dl2_reg[7][8]_srl5_n_0 ));
  (* srl_bus_name = "\\inst/u_core/u_lb/dl2_reg[7] " *) 
  (* srl_name = "\\inst/u_core/u_lb/dl2_reg[7][9]_srl5 " *) 
  SRL16E #(
    .INIT(16'h0000)) 
    \dl2_reg[7][9]_srl5 
       (.A0(1'b0),
        .A1(1'b0),
        .A2(1'b1),
        .A3(1'b0),
        .CE(sh_en),
        .CLK(aclk),
        .D(\dl2_reg[2]_5 [9]),
        .Q(\dl2_reg[7][9]_srl5_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[0].pr[11]_i_21 
       (.I0(x_flat[6]),
        .I1(w_flat0[1]),
        .I2(mode_sel),
        .I3(DOA[1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [2]),
        .I5(x_flat[7]),
        .O(mem_reg_29));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[0].pr[15]_i_16 
       (.I0(x_flat[1]),
        .I1(w_flat0[7]),
        .I2(mode_sel),
        .I3(DOD[1]),
        .O(\g_mul[0].pr[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[0].pr[15]_i_18 
       (.I0(x_flat[0]),
        .I1(w_flat0[7]),
        .I2(mode_sel),
        .I3(DOD[1]),
        .O(\g_mul[0].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[0].pr[15]_i_19 
       (.I0(x_flat[5]),
        .I1(x_flat[6]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [7]),
        .I3(x_flat[7]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [6]),
        .O(\g_mul[0].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[0].pr[15]_i_20 
       (.I0(x_flat[4]),
        .I1(x_flat[5]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [7]),
        .I3(x_flat[6]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [6]),
        .O(\g_mul[0].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[0].pr[15]_i_21 
       (.I0(x_flat[3]),
        .I1(x_flat[4]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [7]),
        .I3(x_flat[5]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [6]),
        .O(\g_mul[0].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[0].pr[15]_i_22 
       (.I0(x_flat[2]),
        .I1(x_flat[3]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [7]),
        .I3(x_flat[4]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [6]),
        .O(\g_mul[0].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h9F606060)) 
    \g_mul[0].pr[15]_i_23 
       (.I0(x_flat[1]),
        .I1(x_flat[2]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [7]),
        .I3(x_flat[3]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [6]),
        .O(\g_mul[0].pr[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[0].pr[15]_i_26 
       (.I0(x_flat[0]),
        .I1(w_flat0[6]),
        .I2(mode_sel),
        .I3(DOD[0]),
        .O(\g_mul[0].pr[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[0].pr[15]_i_31 
       (.I0(x_flat[6]),
        .I1(w_flat0[4]),
        .I2(mode_sel),
        .I3(DOC[0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [5]),
        .I5(x_flat[7]),
        .O(mem_reg_30));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[2]_i_10 
       (.I0(\g_mul[0].pr[2]_i_29_n_0 ),
        .I1(\g_mul[0].pr[2]_i_30_n_0 ),
        .I2(\g_mul[0].pr[2]_i_31_n_0 ),
        .I3(\g_mul[0].pr[2]_i_32_n_0 ),
        .I4(\g_mul[0].pr[2]_i_33_n_0 ),
        .I5(\g_mul[0].pr[2]_i_34_n_0 ),
        .O(mem_reg[5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[2]_i_11 
       (.I0(\g_mul[0].pr[2]_i_35_n_0 ),
        .I1(\g_mul[0].pr[2]_i_36_n_0 ),
        .I2(\g_mul[0].pr[2]_i_37_n_0 ),
        .I3(\g_mul[0].pr[2]_i_30_n_0 ),
        .I4(\g_mul[0].pr[2]_i_31_n_0 ),
        .I5(\g_mul[0].pr[2]_i_29_n_0 ),
        .O(mem_reg[4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[2]_i_12 
       (.I0(\g_mul[0].pr[2]_i_38_n_0 ),
        .I1(\g_mul[0].pr[2]_i_39_n_0 ),
        .I2(\g_mul[0].pr[2]_i_40_n_0 ),
        .I3(\g_mul[0].pr[2]_i_36_n_0 ),
        .I4(\g_mul[0].pr[2]_i_37_n_0 ),
        .I5(\g_mul[0].pr[2]_i_35_n_0 ),
        .O(mem_reg[3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[0].pr[2]_i_13 
       (.I0(x_flat[2]),
        .I1(\g_mul[0].pr[2]_i_38_n_0 ),
        .I2(x_flat[1]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [1]),
        .I4(x_flat[0]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [2]),
        .O(mem_reg[2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[0].pr[2]_i_14 
       (.I0(x_flat[0]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [2]),
        .I2(x_flat[1]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [0]),
        .I5(x_flat[2]),
        .O(mem_reg[1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[0].pr[2]_i_16 
       (.I0(x_flat[0]),
        .I1(w_flat0[0]),
        .I2(mode_sel),
        .I3(DOA[0]),
        .O(mem_reg[0]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_18 
       (.I0(DOUTADOUT[4]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_41_n_0 ),
        .I3(\g_mul[0].pr[2]_i_42_n_0 ),
        .O(x_flat[4]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_20 
       (.I0(DOUTADOUT[5]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_43_n_0 ),
        .I3(\g_mul[0].pr[2]_i_44_n_0 ),
        .O(x_flat[5]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_22 
       (.I0(DOUTADOUT[6]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_45_n_0 ),
        .I3(\g_mul[0].pr[2]_i_46_n_0 ),
        .O(x_flat[6]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_23 
       (.I0(DOUTADOUT[3]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_47_n_0 ),
        .I3(\g_mul[0].pr[2]_i_48_n_0 ),
        .O(x_flat[3]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_24 
       (.I0(DOUTADOUT[2]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_49_n_0 ),
        .I3(\g_mul[0].pr[2]_i_50_n_0 ),
        .O(x_flat[2]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_25 
       (.I0(DOUTADOUT[1]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_51_n_0 ),
        .I3(\g_mul[0].pr[2]_i_52_n_0 ),
        .O(x_flat[1]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_26 
       (.I0(DOUTADOUT[0]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_53_n_0 ),
        .I3(\g_mul[0].pr[2]_i_54_n_0 ),
        .O(x_flat[0]));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_27 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[2]),
        .I4(mode_sel),
        .I5(DOB[0]),
        .O(mem_reg_22));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[0].pr[2]_i_28 
       (.I0(DOUTADOUT[7]),
        .I1(mode_sel),
        .I2(\g_mul[0].pr[2]_i_55_n_0 ),
        .I3(\g_mul[0].pr[2]_i_56_n_0 ),
        .O(x_flat[7]));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_29 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[0]),
        .I4(mode_sel),
        .I5(DOA[0]),
        .O(\g_mul[0].pr[2]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_30 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[1]),
        .I4(mode_sel),
        .I5(DOA[1]),
        .O(\g_mul[0].pr[2]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_31 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[2]),
        .I4(mode_sel),
        .I5(DOB[0]),
        .O(\g_mul[0].pr[2]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_32 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[1]),
        .I4(mode_sel),
        .I5(DOA[1]),
        .O(\g_mul[0].pr[2]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_33 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[2]),
        .I4(mode_sel),
        .I5(DOB[0]),
        .O(\g_mul[0].pr[2]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_34 
       (.I0(\g_mul[0].pr[2]_i_46_n_0 ),
        .I1(\g_mul[0].pr[2]_i_45_n_0 ),
        .I2(DOUTADOUT[6]),
        .I3(w_flat0[0]),
        .I4(mode_sel),
        .I5(DOA[0]),
        .O(\g_mul[0].pr[2]_i_34_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_35 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[0]),
        .I4(mode_sel),
        .I5(DOA[0]),
        .O(\g_mul[0].pr[2]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_36 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[1]),
        .I4(mode_sel),
        .I5(DOA[1]),
        .O(\g_mul[0].pr[2]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_37 
       (.I0(\g_mul[0].pr[2]_i_50_n_0 ),
        .I1(\g_mul[0].pr[2]_i_49_n_0 ),
        .I2(DOUTADOUT[2]),
        .I3(w_flat0[2]),
        .I4(mode_sel),
        .I5(DOB[0]),
        .O(\g_mul[0].pr[2]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_38 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[0]),
        .I4(mode_sel),
        .I5(DOA[0]),
        .O(\g_mul[0].pr[2]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_39 
       (.I0(\g_mul[0].pr[2]_i_50_n_0 ),
        .I1(\g_mul[0].pr[2]_i_49_n_0 ),
        .I2(DOUTADOUT[2]),
        .I3(w_flat0[1]),
        .I4(mode_sel),
        .I5(DOA[1]),
        .O(\g_mul[0].pr[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[2]_i_40 
       (.I0(\g_mul[0].pr[2]_i_52_n_0 ),
        .I1(\g_mul[0].pr[2]_i_51_n_0 ),
        .I2(DOUTADOUT[1]),
        .I3(w_flat0[2]),
        .I4(mode_sel),
        .I5(DOB[0]),
        .O(\g_mul[0].pr[2]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_41 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [4]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [12]),
        .O(\g_mul[0].pr[2]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_42 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [20]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [28]),
        .O(\g_mul[0].pr[2]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_43 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [5]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [13]),
        .O(\g_mul[0].pr[2]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_44 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [21]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [29]),
        .O(\g_mul[0].pr[2]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_45 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [6]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [14]),
        .O(\g_mul[0].pr[2]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_46 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [22]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [30]),
        .O(\g_mul[0].pr[2]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_47 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [3]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [11]),
        .O(\g_mul[0].pr[2]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_48 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [19]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [27]),
        .O(\g_mul[0].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_49 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [2]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [10]),
        .O(\g_mul[0].pr[2]_i_49_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_50 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [18]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [26]),
        .O(\g_mul[0].pr[2]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_51 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [1]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [9]),
        .O(\g_mul[0].pr[2]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_52 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [17]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [25]),
        .O(\g_mul[0].pr[2]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_53 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [0]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [8]),
        .O(\g_mul[0].pr[2]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_54 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [16]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [24]),
        .O(\g_mul[0].pr[2]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[0].pr[2]_i_55 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [7]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [15]),
        .O(\g_mul[0].pr[2]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[0].pr[2]_i_56 
       (.I0(\g_mul[6].pr[2]_i_53_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[0]_7 [23]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[0]_7 [31]),
        .O(\g_mul[0].pr[2]_i_56_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \g_mul[0].pr[2]_i_57 
       (.I0(\g_mul[7].pr[2]_i_67_n_0 ),
        .I1(\g_mul[7].pr[2]_i_68_n_0 ),
        .I2(\g_mul[0].pr[2]_i_58_n_0 ),
        .I3(\g_mul[7].pr[2]_i_70_n_0 ),
        .O(\g_mul[0].pr[2]_i_57_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_mul[0].pr[2]_i_58 
       (.I0(cy_reg[2]),
        .I1(cy_reg[1]),
        .I2(cy_reg[3]),
        .I3(cy_reg[0]),
        .O(\g_mul[0].pr[2]_i_58_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[3]_i_11 
       (.I0(\g_mul[0].pr[3]_i_22_n_0 ),
        .I1(\g_mul[0].pr[3]_i_23_n_0 ),
        .I2(\g_mul[0].pr[3]_i_24_n_0 ),
        .I3(\g_mul[0].pr[3]_i_25_n_0 ),
        .I4(\g_mul[0].pr[3]_i_26_n_0 ),
        .I5(\g_mul[0].pr[3]_i_27_n_0 ),
        .O(mem_reg_0[5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[3]_i_12 
       (.I0(\g_mul[0].pr[3]_i_28_n_0 ),
        .I1(\g_mul[0].pr[3]_i_29_n_0 ),
        .I2(\g_mul[0].pr[3]_i_30_n_0 ),
        .I3(\g_mul[0].pr[3]_i_23_n_0 ),
        .I4(\g_mul[0].pr[3]_i_24_n_0 ),
        .I5(\g_mul[0].pr[3]_i_22_n_0 ),
        .O(mem_reg_0[4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[0].pr[3]_i_13 
       (.I0(\g_mul[0].pr[3]_i_31_n_0 ),
        .I1(\g_mul[0].pr[3]_i_32_n_0 ),
        .I2(\g_mul[0].pr[3]_i_33_n_0 ),
        .I3(\g_mul[0].pr[3]_i_29_n_0 ),
        .I4(\g_mul[0].pr[3]_i_30_n_0 ),
        .I5(\g_mul[0].pr[3]_i_28_n_0 ),
        .O(mem_reg_0[3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[0].pr[3]_i_14 
       (.I0(x_flat[2]),
        .I1(\g_mul[0].pr[3]_i_31_n_0 ),
        .I2(x_flat[1]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [4]),
        .I4(x_flat[0]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [5]),
        .O(mem_reg_0[2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[0].pr[3]_i_15 
       (.I0(x_flat[0]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [5]),
        .I2(x_flat[1]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [4]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [3]),
        .I5(x_flat[2]),
        .O(mem_reg_0[1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[0].pr[3]_i_17 
       (.I0(x_flat[0]),
        .I1(w_flat0[3]),
        .I2(mode_sel),
        .I3(DOB[1]),
        .O(mem_reg_0[0]));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_21 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[5]),
        .I4(mode_sel),
        .I5(DOC[1]),
        .O(mem_reg_23));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_22 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[3]),
        .I4(mode_sel),
        .I5(DOB[1]),
        .O(\g_mul[0].pr[3]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_23 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[4]),
        .I4(mode_sel),
        .I5(DOC[0]),
        .O(\g_mul[0].pr[3]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_24 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[5]),
        .I4(mode_sel),
        .I5(DOC[1]),
        .O(\g_mul[0].pr[3]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_25 
       (.I0(\g_mul[0].pr[2]_i_44_n_0 ),
        .I1(\g_mul[0].pr[2]_i_43_n_0 ),
        .I2(DOUTADOUT[5]),
        .I3(w_flat0[4]),
        .I4(mode_sel),
        .I5(DOC[0]),
        .O(\g_mul[0].pr[3]_i_25_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_26 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[5]),
        .I4(mode_sel),
        .I5(DOC[1]),
        .O(\g_mul[0].pr[3]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_27 
       (.I0(\g_mul[0].pr[2]_i_46_n_0 ),
        .I1(\g_mul[0].pr[2]_i_45_n_0 ),
        .I2(DOUTADOUT[6]),
        .I3(w_flat0[3]),
        .I4(mode_sel),
        .I5(DOB[1]),
        .O(\g_mul[0].pr[3]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_28 
       (.I0(\g_mul[0].pr[2]_i_42_n_0 ),
        .I1(\g_mul[0].pr[2]_i_41_n_0 ),
        .I2(DOUTADOUT[4]),
        .I3(w_flat0[3]),
        .I4(mode_sel),
        .I5(DOB[1]),
        .O(\g_mul[0].pr[3]_i_28_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_29 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[4]),
        .I4(mode_sel),
        .I5(DOC[0]),
        .O(\g_mul[0].pr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_30 
       (.I0(\g_mul[0].pr[2]_i_50_n_0 ),
        .I1(\g_mul[0].pr[2]_i_49_n_0 ),
        .I2(DOUTADOUT[2]),
        .I3(w_flat0[5]),
        .I4(mode_sel),
        .I5(DOC[1]),
        .O(\g_mul[0].pr[3]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_31 
       (.I0(\g_mul[0].pr[2]_i_48_n_0 ),
        .I1(\g_mul[0].pr[2]_i_47_n_0 ),
        .I2(DOUTADOUT[3]),
        .I3(w_flat0[3]),
        .I4(mode_sel),
        .I5(DOB[1]),
        .O(\g_mul[0].pr[3]_i_31_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_32 
       (.I0(\g_mul[0].pr[2]_i_50_n_0 ),
        .I1(\g_mul[0].pr[2]_i_49_n_0 ),
        .I2(DOUTADOUT[2]),
        .I3(w_flat0[4]),
        .I4(mode_sel),
        .I5(DOC[0]),
        .O(\g_mul[0].pr[3]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h0F0F11FFFFFF11FF)) 
    \g_mul[0].pr[3]_i_33 
       (.I0(\g_mul[0].pr[2]_i_52_n_0 ),
        .I1(\g_mul[0].pr[2]_i_51_n_0 ),
        .I2(DOUTADOUT[1]),
        .I3(w_flat0[5]),
        .I4(mode_sel),
        .I5(DOC[1]),
        .O(\g_mul[0].pr[3]_i_33_n_0 ));
  CARRY8 \g_mul[0].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[0].pr[15]_i_26_0 ,\g_mul[0].pr_reg[15]_i_8_n_1 ,\g_mul[0].pr_reg[15]_i_8_n_2 ,\g_mul[0].pr_reg[15]_i_8_n_3 ,\g_mul[0].pr_reg[15]_i_8_n_4 ,\g_mul[0].pr_reg[15]_i_8_n_5 ,\g_mul[0].pr_reg[15]_i_8_n_6 ,\g_mul[0].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[0].pr[11]_i_15 [4:1],\g_mul[0].pr[15]_i_16_n_0 ,\g_mul[0].pr[11]_i_15 [0],\g_mul[0].pr[15]_i_18_n_0 ,1'b0}),
        .O(\g_mul[0].pr[15]_i_26_1 ),
        .S({\g_mul[0].pr[15]_i_19_n_0 ,\g_mul[0].pr[15]_i_20_n_0 ,\g_mul[0].pr[15]_i_21_n_0 ,\g_mul[0].pr[15]_i_22_n_0 ,\g_mul[0].pr[15]_i_23_n_0 ,\g_mul[0].pr[11]_i_15_0 ,\g_mul[0].pr[15]_i_26_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[1].pr[11]_i_10 
       (.I0(\g_mul[1].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[1].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[1].pr_reg[15]_i_8_n_10 ),
        .I4(\g_mul[1].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[1].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[11]_i_11 
       (.I0(\g_mul[1].pr[11]_i_3_n_0 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[1].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[1].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[1].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair35" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[11]_i_12 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[1].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[1].pr[11]_i_4_n_0 ),
        .O(\g_mul[1].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair34" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[11]_i_13 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[1].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[1].pr[11]_i_5_n_0 ),
        .O(\g_mul[1].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair33" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[11]_i_14 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[1].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[1].pr[11]_i_6_n_0 ),
        .O(\g_mul[1].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair32" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[11]_i_15 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[1].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[1].pr[11]_i_7_n_0 ),
        .O(\g_mul[1].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair46" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[1].pr[11]_i_16 
       (.I0(\g_mul[1].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[1].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[1].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[1].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[1].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[1].pr[11]_i_17 
       (.I0(\g_mul[1].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[1].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[1].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[1].pr[11]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[1].pr[11]_i_2 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_11 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[1].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[1].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[1].pr[11]_i_20 
       (.I0(\g_mul[1].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .I3(x_flat[13]),
        .I4(\g_mul[1].pr[2]_i_32_n_0 ),
        .I5(\g_mul[1].pr[2]_i_34_n_0 ),
        .O(\g_mul[1].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[1].pr[11]_i_21 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [9]),
        .I5(x_flat[15]),
        .O(\g_mul[1].pr[11]_i_21_n_0 ));
  (* HLUTNM = "lutpair35" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[1].pr[11]_i_3 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[1].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[1].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair34" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[1].pr[11]_i_4 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[1].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[1].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair33" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[1].pr[11]_i_5 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[1].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[1].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair32" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[1].pr[11]_i_6 
       (.I0(\g_mul[1].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[1].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[1].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[1].pr[11]_i_7 
       (.I0(\g_mul[1].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[1].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[1].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[1].pr[11]_i_8 
       (.I0(\g_mul[1].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[1].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[1].pr[11]_i_9 
       (.I0(\g_mul[1].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[1].pr[11]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[15]_i_16 
       (.I0(x_flat[9]),
        .I1(w_flat02_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[1].pr[15]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \g_mul[1].pr[15]_i_17 
       (.I0(\g_mul[1].pr[15]_i_16_n_0 ),
        .O(\g_mul[1].pr[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[15]_i_18 
       (.I0(x_flat[8]),
        .I1(w_flat02_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[1].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[1].pr[15]_i_19 
       (.I0(x_flat[13]),
        .I1(x_flat[14]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [13]),
        .I3(x_flat[15]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [12]),
        .O(\g_mul[1].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[1].pr[15]_i_20 
       (.I0(x_flat[12]),
        .I1(x_flat[13]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [13]),
        .I3(x_flat[14]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [12]),
        .O(\g_mul[1].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[1].pr[15]_i_21 
       (.I0(x_flat[11]),
        .I1(x_flat[12]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [13]),
        .I3(x_flat[13]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [12]),
        .O(\g_mul[1].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[1].pr[15]_i_22 
       (.I0(x_flat[10]),
        .I1(x_flat[11]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [13]),
        .I3(x_flat[12]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [12]),
        .O(\g_mul[1].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h6A959595)) 
    \g_mul[1].pr[15]_i_23 
       (.I0(\g_mul[1].pr[15]_i_16_n_0 ),
        .I1(x_flat[10]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [13]),
        .I3(x_flat[11]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [12]),
        .O(\g_mul[1].pr[15]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h9A955555)) 
    \g_mul[1].pr[15]_i_24 
       (.I0(\g_mul[1].pr[15]_i_16_n_0 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_0 [0]),
        .I2(mode_sel),
        .I3(w_flat02_out[6]),
        .I4(x_flat[10]),
        .O(\g_mul[1].pr[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[1].pr[15]_i_26 
       (.I0(x_flat[8]),
        .I1(w_flat02_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[15]_i_8_0 [0]),
        .O(\g_mul[1].pr[15]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[1].pr[15]_i_3 
       (.I0(\g_mul[1].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_n_9 ),
        .O(\g_mul[1].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[1].pr[15]_i_30 
       (.I0(\g_mul[1].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .I3(x_flat[13]),
        .I4(\g_mul[1].pr[3]_i_28_n_0 ),
        .I5(\g_mul[1].pr[3]_i_30_n_0 ),
        .O(\g_mul[1].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[1].pr[15]_i_31 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [11]),
        .I5(x_flat[15]),
        .O(\g_mul[1].pr[15]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[1].pr[15]_i_4 
       (.I0(\g_mul[1].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_n_10 ),
        .O(\g_mul[1].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[1].pr[15]_i_5 
       (.I0(\g_mul[1].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_n_8 ),
        .I2(\g_mul[1].pr_reg[15] [0]),
        .O(\g_mul[1].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[1].pr[15]_i_6 
       (.I0(\g_mul[1].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_n_9 ),
        .I2(\g_mul[1].pr_reg[15]_i_8_n_8 ),
        .I3(\g_mul[1].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[1].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[1].pr[15]_i_7 
       (.I0(\g_mul[1].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[1].pr_reg[15]_i_8_n_10 ),
        .I2(\g_mul[1].pr_reg[15]_i_8_n_9 ),
        .I3(\g_mul[1].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[1].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[2]_i_10 
       (.I0(\g_mul[1].pr[2]_i_22_n_0 ),
        .I1(\g_mul[1].pr[2]_i_21_n_0 ),
        .I2(\g_mul[1].pr[2]_i_35_n_0 ),
        .I3(\g_mul[1].pr[2]_i_18_n_0 ),
        .I4(\g_mul[1].pr[2]_i_36_n_0 ),
        .I5(\g_mul[1].pr[2]_i_19_n_0 ),
        .O(\g_mul[1].pr[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[2]_i_11 
       (.I0(\g_mul[1].pr[2]_i_25_n_0 ),
        .I1(\g_mul[1].pr[2]_i_24_n_0 ),
        .I2(\g_mul[1].pr[2]_i_37_n_0 ),
        .I3(\g_mul[1].pr[2]_i_21_n_0 ),
        .I4(\g_mul[1].pr[2]_i_35_n_0 ),
        .I5(\g_mul[1].pr[2]_i_22_n_0 ),
        .O(\g_mul[1].pr[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[2]_i_12 
       (.I0(\g_mul[1].pr[2]_i_28_n_0 ),
        .I1(\g_mul[1].pr[2]_i_27_n_0 ),
        .I2(\g_mul[1].pr[2]_i_29_n_0 ),
        .I3(\g_mul[1].pr[2]_i_24_n_0 ),
        .I4(\g_mul[1].pr[2]_i_37_n_0 ),
        .I5(\g_mul[1].pr[2]_i_25_n_0 ),
        .O(\g_mul[1].pr[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[1].pr[2]_i_13 
       (.I0(x_flat[10]),
        .I1(\g_mul[1].pr[2]_i_28_n_0 ),
        .I2(x_flat[9]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [8]),
        .I4(x_flat[8]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [9]),
        .O(\g_mul[1].pr[2]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[1].pr[2]_i_16 
       (.I0(x_flat[8]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[1].pr[2]_i_17 
       (.I0(DOUTADOUT[12]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[2]_i_39_n_0 ),
        .I3(\g_mul[1].pr[2]_i_40_n_0 ),
        .O(x_flat[12]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_18 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[1].pr[2]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_19 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[2]_i_2 
       (.I0(\g_mul[1].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .I3(x_flat[12]),
        .I4(\g_mul[1].pr[2]_i_18_n_0 ),
        .I5(\g_mul[1].pr[2]_i_19_n_0 ),
        .O(\g_mul[1].pr[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[1].pr[2]_i_20 
       (.I0(DOUTADOUT[11]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[2]_i_41_n_0 ),
        .I3(\g_mul[1].pr[2]_i_42_n_0 ),
        .O(x_flat[11]));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_21 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[1].pr[2]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_22 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[1].pr[2]_i_23 
       (.I0(DOUTADOUT[10]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[2]_i_43_n_0 ),
        .I3(\g_mul[1].pr[2]_i_44_n_0 ),
        .O(x_flat[10]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_24 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[1].pr[2]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_25 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[1].pr[2]_i_26 
       (.I0(DOUTADOUT[9]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[2]_i_45_n_0 ),
        .I3(\g_mul[1].pr[2]_i_46_n_0 ),
        .O(x_flat[9]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_27 
       (.I0(x_flat[10]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[1].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_28 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_29 
       (.I0(x_flat[9]),
        .I1(w_flat02_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [0]),
        .O(\g_mul[1].pr[2]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[2]_i_3 
       (.I0(\g_mul[1].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .I3(x_flat[11]),
        .I4(\g_mul[1].pr[2]_i_21_n_0 ),
        .I5(\g_mul[1].pr[2]_i_22_n_0 ),
        .O(\g_mul[1].pr[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[1].pr[2]_i_31 
       (.I0(DOUTADOUT[8]),
        .I1(mode_sel),
        .I2(\g_mul[1].pr[2]_i_47_n_0 ),
        .I3(\g_mul[1].pr[2]_i_48_n_0 ),
        .O(x_flat[8]));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_32 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[1].pr[2]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_33 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [0]),
        .O(\g_mul[1].pr[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_34 
       (.I0(x_flat[15]),
        .I1(w_flat02_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_35 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [0]),
        .O(\g_mul[1].pr[2]_i_35_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_36 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [0]),
        .O(\g_mul[1].pr[2]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[2]_i_37 
       (.I0(x_flat[10]),
        .I1(w_flat02_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [0]),
        .O(\g_mul[1].pr[2]_i_37_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[1].pr[2]_i_39 
       (.I0(\w_reg[1]_6 [4]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [12]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[2]_i_4 
       (.I0(\g_mul[1].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .I3(x_flat[10]),
        .I4(\g_mul[1].pr[2]_i_24_n_0 ),
        .I5(\g_mul[1].pr[2]_i_25_n_0 ),
        .O(\g_mul[1].pr[2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[1].pr[2]_i_40 
       (.I0(\w_reg[1]_6 [20]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [28]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_40_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[1].pr[2]_i_41 
       (.I0(\w_reg[1]_6 [3]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [11]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_41_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[1].pr[2]_i_42 
       (.I0(\w_reg[1]_6 [19]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [27]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_42_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[1].pr[2]_i_43 
       (.I0(\w_reg[1]_6 [2]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [10]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_43_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[1].pr[2]_i_44 
       (.I0(\w_reg[1]_6 [18]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [26]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_44_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[1].pr[2]_i_45 
       (.I0(\w_reg[1]_6 [1]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [9]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_45_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[1].pr[2]_i_46 
       (.I0(\w_reg[1]_6 [17]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [25]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_46_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[1].pr[2]_i_47 
       (.I0(\w_reg[1]_6 [0]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [8]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_47_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[1].pr[2]_i_48 
       (.I0(\w_reg[1]_6 [16]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [24]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[1].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[2]_i_5 
       (.I0(\g_mul[1].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat02_out[2]),
        .I3(x_flat[9]),
        .I4(\g_mul[1].pr[2]_i_27_n_0 ),
        .I5(\g_mul[1].pr[2]_i_28_n_0 ),
        .O(\g_mul[1].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[1].pr[2]_i_6 
       (.I0(\g_mul[1].pr[2]_i_27_n_0 ),
        .I1(\g_mul[1].pr[2]_i_29_n_0 ),
        .I2(x_flat[11]),
        .I3(w_flat02_out[0]),
        .I4(mode_sel),
        .I5(\g_mul[1].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[1].pr[2]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[2]_i_9 
       (.I0(\g_mul[1].pr[2]_i_2_n_0 ),
        .I1(\g_mul[1].pr[2]_i_32_n_0 ),
        .I2(\g_mul[1].pr[2]_i_33_n_0 ),
        .I3(\g_mul[1].pr[2]_i_34_n_0 ),
        .O(\g_mul[1].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[1].pr[3]_i_1 
       (.I0(\g_mul[1].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[1].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[1].pr[15]_i_7_0 [3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[1].pr[3]_i_10 
       (.I0(\g_mul[1].pr[3]_i_3_n_0 ),
        .I1(\g_mul[1].pr[3]_i_28_n_0 ),
        .I2(\g_mul[1].pr[3]_i_29_n_0 ),
        .I3(\g_mul[1].pr[3]_i_30_n_0 ),
        .O(\g_mul[1].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[3]_i_11 
       (.I0(\g_mul[1].pr[3]_i_21_n_0 ),
        .I1(\g_mul[1].pr[3]_i_20_n_0 ),
        .I2(\g_mul[1].pr[3]_i_31_n_0 ),
        .I3(\g_mul[1].pr[3]_i_18_n_0 ),
        .I4(\g_mul[1].pr[3]_i_32_n_0 ),
        .I5(\g_mul[1].pr[3]_i_19_n_0 ),
        .O(\g_mul[1].pr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[3]_i_12 
       (.I0(\g_mul[1].pr[3]_i_23_n_0 ),
        .I1(\g_mul[1].pr[3]_i_22_n_0 ),
        .I2(\g_mul[1].pr[3]_i_33_n_0 ),
        .I3(\g_mul[1].pr[3]_i_20_n_0 ),
        .I4(\g_mul[1].pr[3]_i_31_n_0 ),
        .I5(\g_mul[1].pr[3]_i_21_n_0 ),
        .O(\g_mul[1].pr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[1].pr[3]_i_13 
       (.I0(\g_mul[1].pr[3]_i_25_n_0 ),
        .I1(\g_mul[1].pr[3]_i_24_n_0 ),
        .I2(\g_mul[1].pr[3]_i_26_n_0 ),
        .I3(\g_mul[1].pr[3]_i_22_n_0 ),
        .I4(\g_mul[1].pr[3]_i_33_n_0 ),
        .I5(\g_mul[1].pr[3]_i_23_n_0 ),
        .O(\g_mul[1].pr[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[1].pr[3]_i_14 
       (.I0(x_flat[10]),
        .I1(\g_mul[1].pr[3]_i_25_n_0 ),
        .I2(x_flat[9]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [10]),
        .I4(x_flat[8]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [11]),
        .O(\g_mul[1].pr[3]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[1].pr[3]_i_17 
       (.I0(x_flat[8]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_18 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .O(\g_mul[1].pr[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_19 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair105" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_20 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .O(\g_mul[1].pr[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_21 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_22 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .O(\g_mul[1].pr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_23 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair104" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_24 
       (.I0(x_flat[10]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .O(\g_mul[1].pr[3]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_25 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_26 
       (.I0(x_flat[9]),
        .I1(w_flat02_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [1]),
        .O(\g_mul[1].pr[3]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_28 
       (.I0(x_flat[14]),
        .I1(w_flat02_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [0]),
        .O(\g_mul[1].pr[3]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_29 
       (.I0(x_flat[13]),
        .I1(w_flat02_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [1]),
        .O(\g_mul[1].pr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[3]_i_3 
       (.I0(\g_mul[1].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .I3(x_flat[12]),
        .I4(\g_mul[1].pr[3]_i_18_n_0 ),
        .I5(\g_mul[1].pr[3]_i_19_n_0 ),
        .O(\g_mul[1].pr[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_30 
       (.I0(x_flat[15]),
        .I1(w_flat02_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_31 
       (.I0(x_flat[11]),
        .I1(w_flat02_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [1]),
        .O(\g_mul[1].pr[3]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair107" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_32 
       (.I0(x_flat[12]),
        .I1(w_flat02_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [1]),
        .O(\g_mul[1].pr[3]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair106" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[1].pr[3]_i_33 
       (.I0(x_flat[10]),
        .I1(w_flat02_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[1].pr[3]_i_10_0 [1]),
        .O(\g_mul[1].pr[3]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[3]_i_4 
       (.I0(\g_mul[1].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .I3(x_flat[11]),
        .I4(\g_mul[1].pr[3]_i_20_n_0 ),
        .I5(\g_mul[1].pr[3]_i_21_n_0 ),
        .O(\g_mul[1].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[3]_i_5 
       (.I0(\g_mul[1].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .I3(x_flat[10]),
        .I4(\g_mul[1].pr[3]_i_22_n_0 ),
        .I5(\g_mul[1].pr[3]_i_23_n_0 ),
        .O(\g_mul[1].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[1].pr[3]_i_6 
       (.I0(\g_mul[1].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat02_out[5]),
        .I3(x_flat[9]),
        .I4(\g_mul[1].pr[3]_i_24_n_0 ),
        .I5(\g_mul[1].pr[3]_i_25_n_0 ),
        .O(\g_mul[1].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[1].pr[3]_i_7 
       (.I0(\g_mul[1].pr[3]_i_24_n_0 ),
        .I1(\g_mul[1].pr[3]_i_26_n_0 ),
        .I2(x_flat[11]),
        .I3(w_flat02_out[3]),
        .I4(mode_sel),
        .I5(\g_mul[1].pr[15]_i_30_0 [1]),
        .O(\g_mul[1].pr[3]_i_7_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[1].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[1].pr_reg[11]_i_1_n_0 ,\g_mul[1].pr_reg[11]_i_1_n_1 ,\g_mul[1].pr_reg[11]_i_1_n_2 ,\g_mul[1].pr_reg[11]_i_1_n_3 ,\g_mul[1].pr_reg[11]_i_1_n_4 ,\g_mul[1].pr_reg[11]_i_1_n_5 ,\g_mul[1].pr_reg[11]_i_1_n_6 ,\g_mul[1].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[1].pr[11]_i_2_n_0 ,\g_mul[1].pr[11]_i_3_n_0 ,\g_mul[1].pr[11]_i_4_n_0 ,\g_mul[1].pr[11]_i_5_n_0 ,\g_mul[1].pr[11]_i_6_n_0 ,\g_mul[1].pr[11]_i_7_n_0 ,\g_mul[1].pr[11]_i_8_n_0 ,\g_mul[1].pr[11]_i_9_n_0 }),
        .O(\g_mul[1].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[1].pr[11]_i_10_n_0 ,\g_mul[1].pr[11]_i_11_n_0 ,\g_mul[1].pr[11]_i_12_n_0 ,\g_mul[1].pr[11]_i_13_n_0 ,\g_mul[1].pr[11]_i_14_n_0 ,\g_mul[1].pr[11]_i_15_n_0 ,\g_mul[1].pr[11]_i_16_n_0 ,\g_mul[1].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[1].pr_reg[11]_i_18 
       (.CI(\g_mul[1].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[1].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[1].pr_reg[11]_i_18_n_6 ,\g_mul[1].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr[11]_i_4_0 ,\g_mul[1].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[1].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[1].pr_reg[11]_i_18_n_14 ,\g_mul[1].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr[11]_i_21_n_0 ,\g_mul[1].pr[11]_i_4_1 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[1].pr_reg[15]_i_1 
       (.CI(\g_mul[1].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[1].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[1].pr_reg[15]_i_1_n_5 ,\g_mul[1].pr_reg[15]_i_1_n_6 ,\g_mul[1].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr_reg[15] [0],\g_mul[1].pr[15]_i_3_n_0 ,\g_mul[1].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[1].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[1].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr_reg[15] [1],\g_mul[1].pr[15]_i_5_n_0 ,\g_mul[1].pr[15]_i_6_n_0 ,\g_mul[1].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[1].pr_reg[15]_i_11 
       (.CI(\g_mul[1].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[1].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[1].pr_reg[15]_i_11_n_6 ,\g_mul[1].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr[11]_i_10_0 ,\g_mul[1].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[1].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[1].pr_reg[15]_i_11_n_14 ,\g_mul[1].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[1].pr[15]_i_31_n_0 ,\g_mul[1].pr[11]_i_10_1 }));
  CARRY8 \g_mul[1].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[1].pr[15]_i_26_0 ,\g_mul[1].pr_reg[15]_i_8_n_1 ,\g_mul[1].pr_reg[15]_i_8_n_2 ,\g_mul[1].pr_reg[15]_i_8_n_3 ,\g_mul[1].pr_reg[15]_i_8_n_4 ,\g_mul[1].pr_reg[15]_i_8_n_5 ,\g_mul[1].pr_reg[15]_i_8_n_6 ,\g_mul[1].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[1].pr[11]_i_6_0 ,\g_mul[1].pr[15]_i_16_n_0 ,\g_mul[1].pr[15]_i_17_n_0 ,\g_mul[1].pr[15]_i_18_n_0 ,1'b0}),
        .O({\g_mul[1].pr_reg[15]_i_8_n_8 ,\g_mul[1].pr_reg[15]_i_8_n_9 ,\g_mul[1].pr_reg[15]_i_8_n_10 ,\g_mul[1].pr_reg[15]_i_8_n_11 ,\g_mul[1].pr_reg[15]_i_8_n_12 ,\g_mul[1].pr_reg[15]_i_8_n_13 ,\g_mul[1].pr_reg[15]_i_8_n_14 ,\g_mul[1].pr_reg[15]_i_8_n_15 }),
        .S({\g_mul[1].pr[15]_i_19_n_0 ,\g_mul[1].pr[15]_i_20_n_0 ,\g_mul[1].pr[15]_i_21_n_0 ,\g_mul[1].pr[15]_i_22_n_0 ,\g_mul[1].pr[15]_i_23_n_0 ,\g_mul[1].pr[15]_i_24_n_0 ,\g_mul[1].pr[11]_i_6_1 ,\g_mul[1].pr[15]_i_26_n_0 }));
  CARRY8 \g_mul[1].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[1].pr_reg[2]_i_1_n_0 ,\g_mul[1].pr_reg[2]_i_1_n_1 ,\g_mul[1].pr_reg[2]_i_1_n_2 ,\g_mul[1].pr_reg[2]_i_1_n_3 ,\g_mul[1].pr_reg[2]_i_1_n_4 ,\g_mul[1].pr_reg[2]_i_1_n_5 ,\g_mul[1].pr_reg[2]_i_1_n_6 ,\g_mul[1].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[1].pr[2]_i_2_n_0 ,\g_mul[1].pr[2]_i_3_n_0 ,\g_mul[1].pr[2]_i_4_n_0 ,\g_mul[1].pr[2]_i_5_n_0 ,\g_mul[1].pr[2]_i_6_n_0 ,\g_mul[1].pr_reg[2] ,1'b0}),
        .O({\g_mul[1].pr_reg[2]_i_1_n_8 ,\g_mul[1].pr_reg[2]_i_1_n_9 ,\g_mul[1].pr_reg[2]_i_1_n_10 ,\g_mul[1].pr_reg[2]_i_1_n_11 ,\g_mul[1].pr_reg[2]_i_1_n_12 ,\g_mul[1].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[1].pr[2]_i_9_n_0 ,\g_mul[1].pr[2]_i_10_n_0 ,\g_mul[1].pr[2]_i_11_n_0 ,\g_mul[1].pr[2]_i_12_n_0 ,\g_mul[1].pr[2]_i_13_n_0 ,\g_mul[1].pr_reg[2]_0 ,\g_mul[1].pr[2]_i_16_n_0 }));
  CARRY8 \g_mul[1].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[1].pr_reg[3]_i_2_n_0 ,\g_mul[1].pr_reg[3]_i_2_n_1 ,\g_mul[1].pr_reg[3]_i_2_n_2 ,\g_mul[1].pr_reg[3]_i_2_n_3 ,\g_mul[1].pr_reg[3]_i_2_n_4 ,\g_mul[1].pr_reg[3]_i_2_n_5 ,\g_mul[1].pr_reg[3]_i_2_n_6 ,\g_mul[1].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[1].pr[3]_i_3_n_0 ,\g_mul[1].pr[3]_i_4_n_0 ,\g_mul[1].pr[3]_i_5_n_0 ,\g_mul[1].pr[3]_i_6_n_0 ,\g_mul[1].pr[3]_i_7_n_0 ,\g_mul[1].pr_reg[3] ,1'b0}),
        .O({\g_mul[1].pr_reg[3]_i_2_n_8 ,\g_mul[1].pr_reg[3]_i_2_n_9 ,\g_mul[1].pr_reg[3]_i_2_n_10 ,\g_mul[1].pr_reg[3]_i_2_n_11 ,\g_mul[1].pr_reg[3]_i_2_n_12 ,\g_mul[1].pr_reg[3]_i_2_n_13 ,\g_mul[1].pr_reg[3]_i_2_n_14 ,\g_mul[1].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[1].pr[3]_i_10_n_0 ,\g_mul[1].pr[3]_i_11_n_0 ,\g_mul[1].pr[3]_i_12_n_0 ,\g_mul[1].pr[3]_i_13_n_0 ,\g_mul[1].pr[3]_i_14_n_0 ,\g_mul[1].pr_reg[3]_0 ,\g_mul[1].pr[3]_i_17_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[2].pr[11]_i_10 
       (.I0(\g_mul[2].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[2].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[2].pr_reg[15]_i_8_n_10 ),
        .I4(\g_mul[2].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[2].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[11]_i_11 
       (.I0(\g_mul[2].pr[11]_i_3_n_0 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[2].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[2].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[2].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair31" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[11]_i_12 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[2].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[2].pr[11]_i_4_n_0 ),
        .O(\g_mul[2].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair30" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[11]_i_13 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[2].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[2].pr[11]_i_5_n_0 ),
        .O(\g_mul[2].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[11]_i_14 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[2].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[2].pr[11]_i_6_n_0 ),
        .O(\g_mul[2].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[11]_i_15 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[2].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[2].pr[11]_i_7_n_0 ),
        .O(\g_mul[2].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair45" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[2].pr[11]_i_16 
       (.I0(\g_mul[2].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[2].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[2].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[2].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[2].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[2].pr[11]_i_17 
       (.I0(\g_mul[2].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[2].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[2].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[2].pr[11]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[2].pr[11]_i_2 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_11 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[2].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[2].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[2].pr[11]_i_20 
       (.I0(\g_mul[2].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .I3(x_flat[21]),
        .I4(\g_mul[2].pr[2]_i_32_n_0 ),
        .I5(\g_mul[2].pr[2]_i_34_n_0 ),
        .O(\g_mul[2].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[2].pr[11]_i_21 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [16]),
        .I5(x_flat[23]),
        .O(\g_mul[2].pr[11]_i_21_n_0 ));
  (* HLUTNM = "lutpair31" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[2].pr[11]_i_3 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[2].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[2].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair30" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[2].pr[11]_i_4 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[2].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[2].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair29" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[2].pr[11]_i_5 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[2].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[2].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair28" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[2].pr[11]_i_6 
       (.I0(\g_mul[2].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[2].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[2].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair45" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[2].pr[11]_i_7 
       (.I0(\g_mul[2].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[2].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[2].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[2].pr[11]_i_8 
       (.I0(\g_mul[2].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[2].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[2].pr[11]_i_9 
       (.I0(\g_mul[2].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[2].pr[11]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[15]_i_16 
       (.I0(x_flat[17]),
        .I1(w_flat04_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[2].pr[15]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \g_mul[2].pr[15]_i_17 
       (.I0(\g_mul[2].pr[15]_i_16_n_0 ),
        .O(\g_mul[2].pr[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[15]_i_18 
       (.I0(x_flat[16]),
        .I1(w_flat04_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[2].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[2].pr[15]_i_19 
       (.I0(x_flat[21]),
        .I1(x_flat[22]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [21]),
        .I3(x_flat[23]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [20]),
        .O(\g_mul[2].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[2].pr[15]_i_20 
       (.I0(x_flat[20]),
        .I1(x_flat[21]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [21]),
        .I3(x_flat[22]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [20]),
        .O(\g_mul[2].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[2].pr[15]_i_21 
       (.I0(x_flat[19]),
        .I1(x_flat[20]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [21]),
        .I3(x_flat[21]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [20]),
        .O(\g_mul[2].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[2].pr[15]_i_22 
       (.I0(x_flat[18]),
        .I1(x_flat[19]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [21]),
        .I3(x_flat[20]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [20]),
        .O(\g_mul[2].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h6A959595)) 
    \g_mul[2].pr[15]_i_23 
       (.I0(\g_mul[2].pr[15]_i_16_n_0 ),
        .I1(x_flat[18]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [21]),
        .I3(x_flat[19]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [20]),
        .O(\g_mul[2].pr[15]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h9A955555)) 
    \g_mul[2].pr[15]_i_24 
       (.I0(\g_mul[2].pr[15]_i_16_n_0 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_0 [0]),
        .I2(mode_sel),
        .I3(w_flat04_out[6]),
        .I4(x_flat[18]),
        .O(\g_mul[2].pr[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[2].pr[15]_i_26 
       (.I0(x_flat[16]),
        .I1(w_flat04_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[15]_i_8_0 [0]),
        .O(\g_mul[2].pr[15]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[15]_i_27 
       (.I0(DOUTBDOUT[6]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[15]_i_35_n_0 ),
        .I3(\g_mul[2].pr[15]_i_36_n_0 ),
        .O(x_flat[22]));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[15]_i_29 
       (.I0(DOUTBDOUT[7]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[15]_i_37_n_0 ),
        .I3(\g_mul[2].pr[15]_i_38_n_0 ),
        .O(x_flat[23]));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[2].pr[15]_i_3 
       (.I0(\g_mul[2].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_n_9 ),
        .O(\g_mul[2].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[2].pr[15]_i_32 
       (.I0(\g_mul[2].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .I3(x_flat[21]),
        .I4(\g_mul[2].pr[3]_i_28_n_0 ),
        .I5(\g_mul[2].pr[3]_i_30_n_0 ),
        .O(\g_mul[2].pr[15]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[2].pr[15]_i_33 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [19]),
        .I5(x_flat[23]),
        .O(\g_mul[2].pr[15]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[15]_i_35 
       (.I0(\w_reg[2]_1 [6]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [14]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[15]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[15]_i_36 
       (.I0(\w_reg[2]_1 [22]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [30]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[15]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[15]_i_37 
       (.I0(\w_reg[2]_1 [7]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [15]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[15]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[15]_i_38 
       (.I0(\w_reg[2]_1 [23]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [31]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[15]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[2].pr[15]_i_4 
       (.I0(\g_mul[2].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_n_10 ),
        .O(\g_mul[2].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[2].pr[15]_i_5 
       (.I0(\g_mul[2].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_n_8 ),
        .I2(\g_mul[2].pr_reg[15] [0]),
        .O(\g_mul[2].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[2].pr[15]_i_6 
       (.I0(\g_mul[2].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_n_9 ),
        .I2(\g_mul[2].pr_reg[15]_i_8_n_8 ),
        .I3(\g_mul[2].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[2].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[2].pr[15]_i_7 
       (.I0(\g_mul[2].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[2].pr_reg[15]_i_8_n_10 ),
        .I2(\g_mul[2].pr_reg[15]_i_8_n_9 ),
        .I3(\g_mul[2].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[2].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[2]_i_10 
       (.I0(\g_mul[2].pr[2]_i_22_n_0 ),
        .I1(\g_mul[2].pr[2]_i_21_n_0 ),
        .I2(\g_mul[2].pr[2]_i_35_n_0 ),
        .I3(\g_mul[2].pr[2]_i_18_n_0 ),
        .I4(\g_mul[2].pr[2]_i_36_n_0 ),
        .I5(\g_mul[2].pr[2]_i_19_n_0 ),
        .O(\g_mul[2].pr[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[2]_i_11 
       (.I0(\g_mul[2].pr[2]_i_25_n_0 ),
        .I1(\g_mul[2].pr[2]_i_24_n_0 ),
        .I2(\g_mul[2].pr[2]_i_37_n_0 ),
        .I3(\g_mul[2].pr[2]_i_21_n_0 ),
        .I4(\g_mul[2].pr[2]_i_35_n_0 ),
        .I5(\g_mul[2].pr[2]_i_22_n_0 ),
        .O(\g_mul[2].pr[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[2]_i_12 
       (.I0(\g_mul[2].pr[2]_i_28_n_0 ),
        .I1(\g_mul[2].pr[2]_i_27_n_0 ),
        .I2(\g_mul[2].pr[2]_i_29_n_0 ),
        .I3(\g_mul[2].pr[2]_i_24_n_0 ),
        .I4(\g_mul[2].pr[2]_i_37_n_0 ),
        .I5(\g_mul[2].pr[2]_i_25_n_0 ),
        .O(\g_mul[2].pr[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[2].pr[2]_i_13 
       (.I0(x_flat[18]),
        .I1(\g_mul[2].pr[2]_i_28_n_0 ),
        .I2(x_flat[17]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [15]),
        .I4(x_flat[16]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [16]),
        .O(\g_mul[2].pr[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[2].pr[2]_i_14 
       (.I0(x_flat[16]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [16]),
        .I2(x_flat[17]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [15]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [14]),
        .I5(x_flat[18]),
        .O(\g_mul[2].pr[2]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[2].pr[2]_i_16 
       (.I0(x_flat[16]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_17 
       (.I0(DOUTBDOUT[4]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_40_n_0 ),
        .I3(\g_mul[2].pr[2]_i_41_n_0 ),
        .O(x_flat[20]));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_18 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[2].pr[2]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_19 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[2]_i_2 
       (.I0(\g_mul[2].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .I3(x_flat[20]),
        .I4(\g_mul[2].pr[2]_i_18_n_0 ),
        .I5(\g_mul[2].pr[2]_i_19_n_0 ),
        .O(\g_mul[2].pr[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_20 
       (.I0(DOUTBDOUT[3]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_43_n_0 ),
        .I3(\g_mul[2].pr[2]_i_44_n_0 ),
        .O(x_flat[19]));
  (* SOFT_HLUTNM = "soft_lutpair111" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_21 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[2].pr[2]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair109" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_22 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_23 
       (.I0(DOUTBDOUT[2]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_45_n_0 ),
        .I3(\g_mul[2].pr[2]_i_46_n_0 ),
        .O(x_flat[18]));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_24 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[2].pr[2]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_25 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_26 
       (.I0(DOUTBDOUT[1]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_47_n_0 ),
        .I3(\g_mul[2].pr[2]_i_48_n_0 ),
        .O(x_flat[17]));
  (* SOFT_HLUTNM = "soft_lutpair110" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_27 
       (.I0(x_flat[18]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[2].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair108" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_28 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_29 
       (.I0(x_flat[17]),
        .I1(w_flat04_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [0]),
        .O(\g_mul[2].pr[2]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[2]_i_3 
       (.I0(\g_mul[2].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .I3(x_flat[19]),
        .I4(\g_mul[2].pr[2]_i_21_n_0 ),
        .I5(\g_mul[2].pr[2]_i_22_n_0 ),
        .O(\g_mul[2].pr[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_31 
       (.I0(DOUTBDOUT[0]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_49_n_0 ),
        .I3(\g_mul[2].pr[2]_i_50_n_0 ),
        .O(x_flat[16]));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_32 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[2].pr[2]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_33 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [0]),
        .O(\g_mul[2].pr[2]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_34 
       (.I0(x_flat[23]),
        .I1(w_flat04_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_35 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [0]),
        .O(\g_mul[2].pr[2]_i_35_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair113" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_36 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [0]),
        .O(\g_mul[2].pr[2]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair112" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[2]_i_37 
       (.I0(x_flat[18]),
        .I1(w_flat04_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [0]),
        .O(\g_mul[2].pr[2]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[2]_i_4 
       (.I0(\g_mul[2].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .I3(x_flat[18]),
        .I4(\g_mul[2].pr[2]_i_24_n_0 ),
        .I5(\g_mul[2].pr[2]_i_25_n_0 ),
        .O(\g_mul[2].pr[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[2]_i_40 
       (.I0(\w_reg[2]_1 [4]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [12]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[2]_i_41 
       (.I0(\w_reg[2]_1 [20]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [28]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[2].pr[2]_i_42 
       (.I0(DOUTBDOUT[5]),
        .I1(mode_sel),
        .I2(\g_mul[2].pr[2]_i_51_n_0 ),
        .I3(\g_mul[2].pr[2]_i_52_n_0 ),
        .O(x_flat[21]));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[2]_i_43 
       (.I0(\w_reg[2]_1 [3]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [11]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[2]_i_44 
       (.I0(\w_reg[2]_1 [19]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [27]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[2]_i_45 
       (.I0(\w_reg[2]_1 [2]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [10]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[2]_i_46 
       (.I0(\w_reg[2]_1 [18]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [26]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[2]_i_47 
       (.I0(\w_reg[2]_1 [1]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [9]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[2]_i_48 
       (.I0(\w_reg[2]_1 [17]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [25]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[2].pr[2]_i_49 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[2]_1 [0]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[2]_1 [8]),
        .O(\g_mul[2].pr[2]_i_49_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[2]_i_5 
       (.I0(\g_mul[2].pr[15]_i_32_0 [0]),
        .I1(mode_sel),
        .I2(w_flat04_out[2]),
        .I3(x_flat[17]),
        .I4(\g_mul[2].pr[2]_i_27_n_0 ),
        .I5(\g_mul[2].pr[2]_i_28_n_0 ),
        .O(\g_mul[2].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[2].pr[2]_i_50 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\g_mul[0].pr[2]_i_57_n_0 ),
        .I2(\w_reg[2]_1 [16]),
        .I3(\g_mul[2].pr[2]_i_31_0 ),
        .I4(ADDRA[1]),
        .I5(\w_reg[2]_1 [24]),
        .O(\g_mul[2].pr[2]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[2].pr[2]_i_51 
       (.I0(\w_reg[2]_1 [5]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [13]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[2].pr[2]_i_52 
       (.I0(\w_reg[2]_1 [21]),
        .I1(\g_mul[2].pr[2]_i_31_0 ),
        .I2(ADDRA[1]),
        .I3(\w_reg[2]_1 [29]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .I5(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[2].pr[2]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[2].pr[2]_i_6 
       (.I0(\g_mul[2].pr[2]_i_27_n_0 ),
        .I1(\g_mul[2].pr[2]_i_29_n_0 ),
        .I2(x_flat[19]),
        .I3(w_flat04_out[0]),
        .I4(mode_sel),
        .I5(\g_mul[2].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[2].pr[2]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[2]_i_9 
       (.I0(\g_mul[2].pr[2]_i_2_n_0 ),
        .I1(\g_mul[2].pr[2]_i_32_n_0 ),
        .I2(\g_mul[2].pr[2]_i_33_n_0 ),
        .I3(\g_mul[2].pr[2]_i_34_n_0 ),
        .O(\g_mul[2].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[2].pr[3]_i_1 
       (.I0(\g_mul[2].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[2].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[2].pr[15]_i_7_0 [3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[2].pr[3]_i_10 
       (.I0(\g_mul[2].pr[3]_i_3_n_0 ),
        .I1(\g_mul[2].pr[3]_i_28_n_0 ),
        .I2(\g_mul[2].pr[3]_i_29_n_0 ),
        .I3(\g_mul[2].pr[3]_i_30_n_0 ),
        .O(\g_mul[2].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[3]_i_11 
       (.I0(\g_mul[2].pr[3]_i_21_n_0 ),
        .I1(\g_mul[2].pr[3]_i_20_n_0 ),
        .I2(\g_mul[2].pr[3]_i_31_n_0 ),
        .I3(\g_mul[2].pr[3]_i_18_n_0 ),
        .I4(\g_mul[2].pr[3]_i_32_n_0 ),
        .I5(\g_mul[2].pr[3]_i_19_n_0 ),
        .O(\g_mul[2].pr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[3]_i_12 
       (.I0(\g_mul[2].pr[3]_i_23_n_0 ),
        .I1(\g_mul[2].pr[3]_i_22_n_0 ),
        .I2(\g_mul[2].pr[3]_i_33_n_0 ),
        .I3(\g_mul[2].pr[3]_i_20_n_0 ),
        .I4(\g_mul[2].pr[3]_i_31_n_0 ),
        .I5(\g_mul[2].pr[3]_i_21_n_0 ),
        .O(\g_mul[2].pr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[2].pr[3]_i_13 
       (.I0(\g_mul[2].pr[3]_i_25_n_0 ),
        .I1(\g_mul[2].pr[3]_i_24_n_0 ),
        .I2(\g_mul[2].pr[3]_i_26_n_0 ),
        .I3(\g_mul[2].pr[3]_i_22_n_0 ),
        .I4(\g_mul[2].pr[3]_i_33_n_0 ),
        .I5(\g_mul[2].pr[3]_i_23_n_0 ),
        .O(\g_mul[2].pr[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[2].pr[3]_i_14 
       (.I0(x_flat[18]),
        .I1(\g_mul[2].pr[3]_i_25_n_0 ),
        .I2(x_flat[17]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [18]),
        .I4(x_flat[16]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [19]),
        .O(\g_mul[2].pr[3]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[2].pr[3]_i_15 
       (.I0(x_flat[16]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [19]),
        .I2(x_flat[17]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [18]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [17]),
        .I5(x_flat[18]),
        .O(\g_mul[2].pr[3]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[2].pr[3]_i_17 
       (.I0(x_flat[16]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_18 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .O(\g_mul[2].pr[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_19 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair117" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_20 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .O(\g_mul[2].pr[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair115" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_21 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_22 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .O(\g_mul[2].pr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_23 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair116" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_24 
       (.I0(x_flat[18]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .O(\g_mul[2].pr[3]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair114" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_25 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_26 
       (.I0(x_flat[17]),
        .I1(w_flat04_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [1]),
        .O(\g_mul[2].pr[3]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_28 
       (.I0(x_flat[22]),
        .I1(w_flat04_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [0]),
        .O(\g_mul[2].pr[3]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_29 
       (.I0(x_flat[21]),
        .I1(w_flat04_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [1]),
        .O(\g_mul[2].pr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[3]_i_3 
       (.I0(\g_mul[2].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .I3(x_flat[20]),
        .I4(\g_mul[2].pr[3]_i_18_n_0 ),
        .I5(\g_mul[2].pr[3]_i_19_n_0 ),
        .O(\g_mul[2].pr[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_30 
       (.I0(x_flat[23]),
        .I1(w_flat04_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_31 
       (.I0(x_flat[19]),
        .I1(w_flat04_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [1]),
        .O(\g_mul[2].pr[3]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair119" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_32 
       (.I0(x_flat[20]),
        .I1(w_flat04_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [1]),
        .O(\g_mul[2].pr[3]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair118" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[2].pr[3]_i_33 
       (.I0(x_flat[18]),
        .I1(w_flat04_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[2].pr[3]_i_10_0 [1]),
        .O(\g_mul[2].pr[3]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[3]_i_4 
       (.I0(\g_mul[2].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .I3(x_flat[19]),
        .I4(\g_mul[2].pr[3]_i_20_n_0 ),
        .I5(\g_mul[2].pr[3]_i_21_n_0 ),
        .O(\g_mul[2].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[3]_i_5 
       (.I0(\g_mul[2].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .I3(x_flat[18]),
        .I4(\g_mul[2].pr[3]_i_22_n_0 ),
        .I5(\g_mul[2].pr[3]_i_23_n_0 ),
        .O(\g_mul[2].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[2].pr[3]_i_6 
       (.I0(\g_mul[2].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat04_out[5]),
        .I3(x_flat[17]),
        .I4(\g_mul[2].pr[3]_i_24_n_0 ),
        .I5(\g_mul[2].pr[3]_i_25_n_0 ),
        .O(\g_mul[2].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[2].pr[3]_i_7 
       (.I0(\g_mul[2].pr[3]_i_24_n_0 ),
        .I1(\g_mul[2].pr[3]_i_26_n_0 ),
        .I2(x_flat[19]),
        .I3(w_flat04_out[3]),
        .I4(mode_sel),
        .I5(\g_mul[2].pr[15]_i_32_0 [1]),
        .O(\g_mul[2].pr[3]_i_7_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[2].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[2].pr_reg[11]_i_1_n_0 ,\g_mul[2].pr_reg[11]_i_1_n_1 ,\g_mul[2].pr_reg[11]_i_1_n_2 ,\g_mul[2].pr_reg[11]_i_1_n_3 ,\g_mul[2].pr_reg[11]_i_1_n_4 ,\g_mul[2].pr_reg[11]_i_1_n_5 ,\g_mul[2].pr_reg[11]_i_1_n_6 ,\g_mul[2].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[2].pr[11]_i_2_n_0 ,\g_mul[2].pr[11]_i_3_n_0 ,\g_mul[2].pr[11]_i_4_n_0 ,\g_mul[2].pr[11]_i_5_n_0 ,\g_mul[2].pr[11]_i_6_n_0 ,\g_mul[2].pr[11]_i_7_n_0 ,\g_mul[2].pr[11]_i_8_n_0 ,\g_mul[2].pr[11]_i_9_n_0 }),
        .O(\g_mul[2].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[2].pr[11]_i_10_n_0 ,\g_mul[2].pr[11]_i_11_n_0 ,\g_mul[2].pr[11]_i_12_n_0 ,\g_mul[2].pr[11]_i_13_n_0 ,\g_mul[2].pr[11]_i_14_n_0 ,\g_mul[2].pr[11]_i_15_n_0 ,\g_mul[2].pr[11]_i_16_n_0 ,\g_mul[2].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[2].pr_reg[11]_i_18 
       (.CI(\g_mul[2].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[2].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[2].pr_reg[11]_i_18_n_6 ,\g_mul[2].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr[11]_i_4_0 ,\g_mul[2].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[2].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[2].pr_reg[11]_i_18_n_14 ,\g_mul[2].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr[11]_i_21_n_0 ,\g_mul[2].pr[11]_i_4_1 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[2].pr_reg[15]_i_1 
       (.CI(\g_mul[2].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[2].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[2].pr_reg[15]_i_1_n_5 ,\g_mul[2].pr_reg[15]_i_1_n_6 ,\g_mul[2].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr_reg[15] [0],\g_mul[2].pr[15]_i_3_n_0 ,\g_mul[2].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[2].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[2].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr_reg[15] [1],\g_mul[2].pr[15]_i_5_n_0 ,\g_mul[2].pr[15]_i_6_n_0 ,\g_mul[2].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[2].pr_reg[15]_i_11 
       (.CI(\g_mul[2].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[2].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[2].pr_reg[15]_i_11_n_6 ,\g_mul[2].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr[11]_i_10_0 ,\g_mul[2].pr[15]_i_32_n_0 }),
        .O({\NLW_g_mul[2].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[2].pr_reg[15]_i_11_n_14 ,\g_mul[2].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[2].pr[15]_i_33_n_0 ,\g_mul[2].pr[11]_i_10_1 }));
  CARRY8 \g_mul[2].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[2].pr[15]_i_26_0 ,\g_mul[2].pr_reg[15]_i_8_n_1 ,\g_mul[2].pr_reg[15]_i_8_n_2 ,\g_mul[2].pr_reg[15]_i_8_n_3 ,\g_mul[2].pr_reg[15]_i_8_n_4 ,\g_mul[2].pr_reg[15]_i_8_n_5 ,\g_mul[2].pr_reg[15]_i_8_n_6 ,\g_mul[2].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[2].pr[11]_i_6_0 ,\g_mul[2].pr[15]_i_16_n_0 ,\g_mul[2].pr[15]_i_17_n_0 ,\g_mul[2].pr[15]_i_18_n_0 ,1'b0}),
        .O({\g_mul[2].pr_reg[15]_i_8_n_8 ,\g_mul[2].pr_reg[15]_i_8_n_9 ,\g_mul[2].pr_reg[15]_i_8_n_10 ,\g_mul[2].pr_reg[15]_i_8_n_11 ,\g_mul[2].pr_reg[15]_i_8_n_12 ,\g_mul[2].pr_reg[15]_i_8_n_13 ,\g_mul[2].pr_reg[15]_i_8_n_14 ,\g_mul[2].pr_reg[15]_i_8_n_15 }),
        .S({\g_mul[2].pr[15]_i_19_n_0 ,\g_mul[2].pr[15]_i_20_n_0 ,\g_mul[2].pr[15]_i_21_n_0 ,\g_mul[2].pr[15]_i_22_n_0 ,\g_mul[2].pr[15]_i_23_n_0 ,\g_mul[2].pr[15]_i_24_n_0 ,\g_mul[2].pr[11]_i_6_1 ,\g_mul[2].pr[15]_i_26_n_0 }));
  CARRY8 \g_mul[2].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[2].pr_reg[2]_i_1_n_0 ,\g_mul[2].pr_reg[2]_i_1_n_1 ,\g_mul[2].pr_reg[2]_i_1_n_2 ,\g_mul[2].pr_reg[2]_i_1_n_3 ,\g_mul[2].pr_reg[2]_i_1_n_4 ,\g_mul[2].pr_reg[2]_i_1_n_5 ,\g_mul[2].pr_reg[2]_i_1_n_6 ,\g_mul[2].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[2].pr[2]_i_2_n_0 ,\g_mul[2].pr[2]_i_3_n_0 ,\g_mul[2].pr[2]_i_4_n_0 ,\g_mul[2].pr[2]_i_5_n_0 ,\g_mul[2].pr[2]_i_6_n_0 ,\g_mul[2].pr_reg[2] ,1'b0}),
        .O({\g_mul[2].pr_reg[2]_i_1_n_8 ,\g_mul[2].pr_reg[2]_i_1_n_9 ,\g_mul[2].pr_reg[2]_i_1_n_10 ,\g_mul[2].pr_reg[2]_i_1_n_11 ,\g_mul[2].pr_reg[2]_i_1_n_12 ,\g_mul[2].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[2].pr[2]_i_9_n_0 ,\g_mul[2].pr[2]_i_10_n_0 ,\g_mul[2].pr[2]_i_11_n_0 ,\g_mul[2].pr[2]_i_12_n_0 ,\g_mul[2].pr[2]_i_13_n_0 ,\g_mul[2].pr[2]_i_14_n_0 ,\g_mul[2].pr_reg[2]_0 ,\g_mul[2].pr[2]_i_16_n_0 }));
  CARRY8 \g_mul[2].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[2].pr_reg[3]_i_2_n_0 ,\g_mul[2].pr_reg[3]_i_2_n_1 ,\g_mul[2].pr_reg[3]_i_2_n_2 ,\g_mul[2].pr_reg[3]_i_2_n_3 ,\g_mul[2].pr_reg[3]_i_2_n_4 ,\g_mul[2].pr_reg[3]_i_2_n_5 ,\g_mul[2].pr_reg[3]_i_2_n_6 ,\g_mul[2].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[2].pr[3]_i_3_n_0 ,\g_mul[2].pr[3]_i_4_n_0 ,\g_mul[2].pr[3]_i_5_n_0 ,\g_mul[2].pr[3]_i_6_n_0 ,\g_mul[2].pr[3]_i_7_n_0 ,\g_mul[2].pr_reg[3] ,1'b0}),
        .O({\g_mul[2].pr_reg[3]_i_2_n_8 ,\g_mul[2].pr_reg[3]_i_2_n_9 ,\g_mul[2].pr_reg[3]_i_2_n_10 ,\g_mul[2].pr_reg[3]_i_2_n_11 ,\g_mul[2].pr_reg[3]_i_2_n_12 ,\g_mul[2].pr_reg[3]_i_2_n_13 ,\g_mul[2].pr_reg[3]_i_2_n_14 ,\g_mul[2].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[2].pr[3]_i_10_n_0 ,\g_mul[2].pr[3]_i_11_n_0 ,\g_mul[2].pr[3]_i_12_n_0 ,\g_mul[2].pr[3]_i_13_n_0 ,\g_mul[2].pr[3]_i_14_n_0 ,\g_mul[2].pr[3]_i_15_n_0 ,\g_mul[2].pr_reg[3]_0 ,\g_mul[2].pr[3]_i_17_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[3].pr[11]_i_10 
       (.I0(\g_mul[3].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[3].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[3].pr_reg[15]_i_8_n_10 ),
        .I4(\g_mul[3].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[3].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[11]_i_11 
       (.I0(\g_mul[3].pr[11]_i_3_n_0 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[3].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[3].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[3].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[11]_i_12 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[3].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[3].pr[11]_i_4_n_0 ),
        .O(\g_mul[3].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[11]_i_13 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[3].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[3].pr[11]_i_5_n_0 ),
        .O(\g_mul[3].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[11]_i_14 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[3].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[3].pr[11]_i_6_n_0 ),
        .O(\g_mul[3].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[11]_i_15 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[3].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[3].pr[11]_i_7_n_0 ),
        .O(\g_mul[3].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair44" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[3].pr[11]_i_16 
       (.I0(\g_mul[3].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[3].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[3].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[3].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[3].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[3].pr[11]_i_17 
       (.I0(\g_mul[3].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[3].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[3].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[3].pr[11]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[3].pr[11]_i_2 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_11 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[3].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[3].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[3].pr[11]_i_20 
       (.I0(\g_mul[3].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .I3(x_flat[29]),
        .I4(\g_mul[3].pr[2]_i_32_n_0 ),
        .I5(\g_mul[3].pr[2]_i_34_n_0 ),
        .O(\g_mul[3].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[3].pr[11]_i_21 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [23]),
        .I5(x_flat[31]),
        .O(\g_mul[3].pr[11]_i_21_n_0 ));
  (* HLUTNM = "lutpair27" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[3].pr[11]_i_3 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[3].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[3].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair26" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[3].pr[11]_i_4 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[3].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[3].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair25" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[3].pr[11]_i_5 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[3].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[3].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair24" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[3].pr[11]_i_6 
       (.I0(\g_mul[3].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[3].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[3].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair44" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[3].pr[11]_i_7 
       (.I0(\g_mul[3].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[3].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[3].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[3].pr[11]_i_8 
       (.I0(\g_mul[3].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[3].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[3].pr[11]_i_9 
       (.I0(\g_mul[3].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[3].pr[11]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[15]_i_16 
       (.I0(x_flat[25]),
        .I1(w_flat06_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[3].pr[15]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \g_mul[3].pr[15]_i_17 
       (.I0(\g_mul[3].pr[15]_i_16_n_0 ),
        .O(\g_mul[3].pr[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[15]_i_18 
       (.I0(x_flat[24]),
        .I1(w_flat06_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[3].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[3].pr[15]_i_19 
       (.I0(x_flat[29]),
        .I1(x_flat[30]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [27]),
        .I3(x_flat[31]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [26]),
        .O(\g_mul[3].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[3].pr[15]_i_20 
       (.I0(x_flat[28]),
        .I1(x_flat[29]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [27]),
        .I3(x_flat[30]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [26]),
        .O(\g_mul[3].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[3].pr[15]_i_21 
       (.I0(x_flat[27]),
        .I1(x_flat[28]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [27]),
        .I3(x_flat[29]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [26]),
        .O(\g_mul[3].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[3].pr[15]_i_22 
       (.I0(x_flat[26]),
        .I1(x_flat[27]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [27]),
        .I3(x_flat[28]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [26]),
        .O(\g_mul[3].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h6A959595)) 
    \g_mul[3].pr[15]_i_23 
       (.I0(\g_mul[3].pr[15]_i_16_n_0 ),
        .I1(x_flat[26]),
        .I2(\g_mul[8].pr_reg[3]_i_2 [27]),
        .I3(x_flat[27]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [26]),
        .O(\g_mul[3].pr[15]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h9A955555)) 
    \g_mul[3].pr[15]_i_24 
       (.I0(\g_mul[3].pr[15]_i_16_n_0 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_0 [0]),
        .I2(mode_sel),
        .I3(w_flat06_out[6]),
        .I4(x_flat[26]),
        .O(\g_mul[3].pr[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[3].pr[15]_i_26 
       (.I0(x_flat[24]),
        .I1(w_flat06_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[15]_i_8_0 [0]),
        .O(\g_mul[3].pr[15]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[3].pr[15]_i_3 
       (.I0(\g_mul[3].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_n_9 ),
        .O(\g_mul[3].pr[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hB800FFFF0000B800)) 
    \g_mul[3].pr[15]_i_30 
       (.I0(\g_mul[3].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .I3(x_flat[29]),
        .I4(\g_mul[3].pr[3]_i_28_n_0 ),
        .I5(\g_mul[3].pr[3]_i_30_n_0 ),
        .O(\g_mul[3].pr[15]_i_30_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[3].pr[15]_i_31 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [25]),
        .I5(x_flat[31]),
        .O(\g_mul[3].pr[15]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[3].pr[15]_i_4 
       (.I0(\g_mul[3].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_n_10 ),
        .O(\g_mul[3].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[3].pr[15]_i_5 
       (.I0(\g_mul[3].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_n_8 ),
        .I2(\g_mul[3].pr_reg[15] [0]),
        .O(\g_mul[3].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[3].pr[15]_i_6 
       (.I0(\g_mul[3].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_n_9 ),
        .I2(\g_mul[3].pr_reg[15]_i_8_n_8 ),
        .I3(\g_mul[3].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[3].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[3].pr[15]_i_7 
       (.I0(\g_mul[3].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[3].pr_reg[15]_i_8_n_10 ),
        .I2(\g_mul[3].pr_reg[15]_i_8_n_9 ),
        .I3(\g_mul[3].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[3].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[2]_i_10 
       (.I0(\g_mul[3].pr[2]_i_22_n_0 ),
        .I1(\g_mul[3].pr[2]_i_21_n_0 ),
        .I2(\g_mul[3].pr[2]_i_35_n_0 ),
        .I3(\g_mul[3].pr[2]_i_18_n_0 ),
        .I4(\g_mul[3].pr[2]_i_36_n_0 ),
        .I5(\g_mul[3].pr[2]_i_19_n_0 ),
        .O(\g_mul[3].pr[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[2]_i_11 
       (.I0(\g_mul[3].pr[2]_i_25_n_0 ),
        .I1(\g_mul[3].pr[2]_i_24_n_0 ),
        .I2(\g_mul[3].pr[2]_i_37_n_0 ),
        .I3(\g_mul[3].pr[2]_i_21_n_0 ),
        .I4(\g_mul[3].pr[2]_i_35_n_0 ),
        .I5(\g_mul[3].pr[2]_i_22_n_0 ),
        .O(\g_mul[3].pr[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[2]_i_12 
       (.I0(\g_mul[3].pr[2]_i_28_n_0 ),
        .I1(\g_mul[3].pr[2]_i_27_n_0 ),
        .I2(\g_mul[3].pr[2]_i_29_n_0 ),
        .I3(\g_mul[3].pr[2]_i_24_n_0 ),
        .I4(\g_mul[3].pr[2]_i_37_n_0 ),
        .I5(\g_mul[3].pr[2]_i_25_n_0 ),
        .O(\g_mul[3].pr[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[3].pr[2]_i_13 
       (.I0(x_flat[26]),
        .I1(\g_mul[3].pr[2]_i_28_n_0 ),
        .I2(x_flat[25]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [22]),
        .I4(x_flat[24]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [23]),
        .O(\g_mul[3].pr[2]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[3].pr[2]_i_16 
       (.I0(x_flat[24]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[3].pr[2]_i_17 
       (.I0(DOUTBDOUT[12]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[2]_i_39_n_0 ),
        .I3(\g_mul[3].pr[2]_i_40_n_0 ),
        .O(x_flat[28]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_18 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[3].pr[2]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_19 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[2]_i_2 
       (.I0(\g_mul[3].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .I3(x_flat[28]),
        .I4(\g_mul[3].pr[2]_i_18_n_0 ),
        .I5(\g_mul[3].pr[2]_i_19_n_0 ),
        .O(\g_mul[3].pr[2]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[3].pr[2]_i_20 
       (.I0(DOUTBDOUT[11]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[2]_i_41_n_0 ),
        .I3(\g_mul[3].pr[2]_i_42_n_0 ),
        .O(x_flat[27]));
  (* SOFT_HLUTNM = "soft_lutpair124" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_21 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[3].pr[2]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair121" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_22 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_22_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[3].pr[2]_i_23 
       (.I0(DOUTBDOUT[10]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[2]_i_43_n_0 ),
        .I3(\g_mul[3].pr[2]_i_44_n_0 ),
        .O(x_flat[26]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_24 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[3].pr[2]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_25 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[3].pr[2]_i_26 
       (.I0(DOUTBDOUT[9]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[2]_i_45_n_0 ),
        .I3(\g_mul[3].pr[2]_i_46_n_0 ),
        .O(x_flat[25]));
  (* SOFT_HLUTNM = "soft_lutpair123" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_27 
       (.I0(x_flat[26]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[3].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair120" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_28 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_29 
       (.I0(x_flat[25]),
        .I1(w_flat06_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [0]),
        .O(\g_mul[3].pr[2]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[2]_i_3 
       (.I0(\g_mul[3].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .I3(x_flat[27]),
        .I4(\g_mul[3].pr[2]_i_21_n_0 ),
        .I5(\g_mul[3].pr[2]_i_22_n_0 ),
        .O(\g_mul[3].pr[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[3].pr[2]_i_31 
       (.I0(DOUTBDOUT[8]),
        .I1(mode_sel),
        .I2(\g_mul[3].pr[2]_i_47_n_0 ),
        .I3(\g_mul[3].pr[2]_i_48_n_0 ),
        .O(x_flat[24]));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_32 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[3].pr[2]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_33 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [0]),
        .O(\g_mul[3].pr[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_34 
       (.I0(x_flat[31]),
        .I1(w_flat06_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_35 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [0]),
        .O(\g_mul[3].pr[2]_i_35_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair126" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_36 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [0]),
        .O(\g_mul[3].pr[2]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair125" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[2]_i_37 
       (.I0(x_flat[26]),
        .I1(w_flat06_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [0]),
        .O(\g_mul[3].pr[2]_i_37_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[3].pr[2]_i_39 
       (.I0(\dl2_reg[2]_5 [4]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [12]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[2]_i_4 
       (.I0(\g_mul[3].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .I3(x_flat[26]),
        .I4(\g_mul[3].pr[2]_i_24_n_0 ),
        .I5(\g_mul[3].pr[2]_i_25_n_0 ),
        .O(\g_mul[3].pr[2]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[3].pr[2]_i_40 
       (.I0(\dl2_reg[2]_5 [20]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [28]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_40_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[3].pr[2]_i_41 
       (.I0(\dl2_reg[2]_5 [3]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [11]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_41_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[3].pr[2]_i_42 
       (.I0(\dl2_reg[2]_5 [19]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [27]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_42_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[3].pr[2]_i_43 
       (.I0(\dl2_reg[2]_5 [2]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [10]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_43_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[3].pr[2]_i_44 
       (.I0(\dl2_reg[2]_5 [18]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [26]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_44_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[3].pr[2]_i_45 
       (.I0(\dl2_reg[2]_5 [1]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [9]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_45_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[3].pr[2]_i_46 
       (.I0(\dl2_reg[2]_5 [17]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [25]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_46_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[3].pr[2]_i_47 
       (.I0(\dl2_reg[2]_5 [0]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [8]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_47_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[3].pr[2]_i_48 
       (.I0(\dl2_reg[2]_5 [16]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [24]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[3].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[2]_i_5 
       (.I0(\g_mul[3].pr[15]_i_30_0 [0]),
        .I1(mode_sel),
        .I2(w_flat06_out[2]),
        .I3(x_flat[25]),
        .I4(\g_mul[3].pr[2]_i_27_n_0 ),
        .I5(\g_mul[3].pr[2]_i_28_n_0 ),
        .O(\g_mul[3].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[3].pr[2]_i_6 
       (.I0(\g_mul[3].pr[2]_i_27_n_0 ),
        .I1(\g_mul[3].pr[2]_i_29_n_0 ),
        .I2(x_flat[27]),
        .I3(w_flat06_out[0]),
        .I4(mode_sel),
        .I5(\g_mul[3].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[3].pr[2]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[2]_i_9 
       (.I0(\g_mul[3].pr[2]_i_2_n_0 ),
        .I1(\g_mul[3].pr[2]_i_32_n_0 ),
        .I2(\g_mul[3].pr[2]_i_33_n_0 ),
        .I3(\g_mul[3].pr[2]_i_34_n_0 ),
        .O(\g_mul[3].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[3].pr[3]_i_1 
       (.I0(\g_mul[3].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[3].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[3].pr[15]_i_7_0 [3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[3].pr[3]_i_10 
       (.I0(\g_mul[3].pr[3]_i_3_n_0 ),
        .I1(\g_mul[3].pr[3]_i_28_n_0 ),
        .I2(\g_mul[3].pr[3]_i_29_n_0 ),
        .I3(\g_mul[3].pr[3]_i_30_n_0 ),
        .O(\g_mul[3].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[3]_i_11 
       (.I0(\g_mul[3].pr[3]_i_21_n_0 ),
        .I1(\g_mul[3].pr[3]_i_20_n_0 ),
        .I2(\g_mul[3].pr[3]_i_31_n_0 ),
        .I3(\g_mul[3].pr[3]_i_18_n_0 ),
        .I4(\g_mul[3].pr[3]_i_32_n_0 ),
        .I5(\g_mul[3].pr[3]_i_19_n_0 ),
        .O(\g_mul[3].pr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[3]_i_12 
       (.I0(\g_mul[3].pr[3]_i_23_n_0 ),
        .I1(\g_mul[3].pr[3]_i_22_n_0 ),
        .I2(\g_mul[3].pr[3]_i_33_n_0 ),
        .I3(\g_mul[3].pr[3]_i_20_n_0 ),
        .I4(\g_mul[3].pr[3]_i_31_n_0 ),
        .I5(\g_mul[3].pr[3]_i_21_n_0 ),
        .O(\g_mul[3].pr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[3].pr[3]_i_13 
       (.I0(\g_mul[3].pr[3]_i_25_n_0 ),
        .I1(\g_mul[3].pr[3]_i_24_n_0 ),
        .I2(\g_mul[3].pr[3]_i_26_n_0 ),
        .I3(\g_mul[3].pr[3]_i_22_n_0 ),
        .I4(\g_mul[3].pr[3]_i_33_n_0 ),
        .I5(\g_mul[3].pr[3]_i_23_n_0 ),
        .O(\g_mul[3].pr[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[3].pr[3]_i_14 
       (.I0(x_flat[26]),
        .I1(\g_mul[3].pr[3]_i_25_n_0 ),
        .I2(x_flat[25]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [24]),
        .I4(x_flat[24]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [25]),
        .O(\g_mul[3].pr[3]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[3].pr[3]_i_17 
       (.I0(x_flat[24]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_18 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .O(\g_mul[3].pr[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_19 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair130" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_20 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .O(\g_mul[3].pr[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair128" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_21 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_22 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .O(\g_mul[3].pr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_23 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair129" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_24 
       (.I0(x_flat[26]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .O(\g_mul[3].pr[3]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair127" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_25 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_26 
       (.I0(x_flat[25]),
        .I1(w_flat06_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [1]),
        .O(\g_mul[3].pr[3]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_28 
       (.I0(x_flat[30]),
        .I1(w_flat06_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [0]),
        .O(\g_mul[3].pr[3]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_29 
       (.I0(x_flat[29]),
        .I1(w_flat06_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [1]),
        .O(\g_mul[3].pr[3]_i_29_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[3]_i_3 
       (.I0(\g_mul[3].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .I3(x_flat[28]),
        .I4(\g_mul[3].pr[3]_i_18_n_0 ),
        .I5(\g_mul[3].pr[3]_i_19_n_0 ),
        .O(\g_mul[3].pr[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_30 
       (.I0(x_flat[31]),
        .I1(w_flat06_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_30_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_31 
       (.I0(x_flat[27]),
        .I1(w_flat06_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [1]),
        .O(\g_mul[3].pr[3]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair132" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_32 
       (.I0(x_flat[28]),
        .I1(w_flat06_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [1]),
        .O(\g_mul[3].pr[3]_i_32_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair131" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[3].pr[3]_i_33 
       (.I0(x_flat[26]),
        .I1(w_flat06_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[3].pr[3]_i_10_0 [1]),
        .O(\g_mul[3].pr[3]_i_33_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[3]_i_4 
       (.I0(\g_mul[3].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .I3(x_flat[27]),
        .I4(\g_mul[3].pr[3]_i_20_n_0 ),
        .I5(\g_mul[3].pr[3]_i_21_n_0 ),
        .O(\g_mul[3].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[3]_i_5 
       (.I0(\g_mul[3].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .I3(x_flat[26]),
        .I4(\g_mul[3].pr[3]_i_22_n_0 ),
        .I5(\g_mul[3].pr[3]_i_23_n_0 ),
        .O(\g_mul[3].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000B800B800FFFF)) 
    \g_mul[3].pr[3]_i_6 
       (.I0(\g_mul[3].pr[3]_i_10_0 [1]),
        .I1(mode_sel),
        .I2(w_flat06_out[5]),
        .I3(x_flat[25]),
        .I4(\g_mul[3].pr[3]_i_24_n_0 ),
        .I5(\g_mul[3].pr[3]_i_25_n_0 ),
        .O(\g_mul[3].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[3].pr[3]_i_7 
       (.I0(\g_mul[3].pr[3]_i_24_n_0 ),
        .I1(\g_mul[3].pr[3]_i_26_n_0 ),
        .I2(x_flat[27]),
        .I3(w_flat06_out[3]),
        .I4(mode_sel),
        .I5(\g_mul[3].pr[15]_i_30_0 [1]),
        .O(\g_mul[3].pr[3]_i_7_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[3].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[3].pr_reg[11]_i_1_n_0 ,\g_mul[3].pr_reg[11]_i_1_n_1 ,\g_mul[3].pr_reg[11]_i_1_n_2 ,\g_mul[3].pr_reg[11]_i_1_n_3 ,\g_mul[3].pr_reg[11]_i_1_n_4 ,\g_mul[3].pr_reg[11]_i_1_n_5 ,\g_mul[3].pr_reg[11]_i_1_n_6 ,\g_mul[3].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[3].pr[11]_i_2_n_0 ,\g_mul[3].pr[11]_i_3_n_0 ,\g_mul[3].pr[11]_i_4_n_0 ,\g_mul[3].pr[11]_i_5_n_0 ,\g_mul[3].pr[11]_i_6_n_0 ,\g_mul[3].pr[11]_i_7_n_0 ,\g_mul[3].pr[11]_i_8_n_0 ,\g_mul[3].pr[11]_i_9_n_0 }),
        .O(\g_mul[3].pr[15]_i_7_0 [11:4]),
        .S({\g_mul[3].pr[11]_i_10_n_0 ,\g_mul[3].pr[11]_i_11_n_0 ,\g_mul[3].pr[11]_i_12_n_0 ,\g_mul[3].pr[11]_i_13_n_0 ,\g_mul[3].pr[11]_i_14_n_0 ,\g_mul[3].pr[11]_i_15_n_0 ,\g_mul[3].pr[11]_i_16_n_0 ,\g_mul[3].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[3].pr_reg[11]_i_18 
       (.CI(\g_mul[3].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[3].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[3].pr_reg[11]_i_18_n_6 ,\g_mul[3].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr[11]_i_4_0 ,\g_mul[3].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[3].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[3].pr_reg[11]_i_18_n_14 ,\g_mul[3].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr[11]_i_21_n_0 ,\g_mul[3].pr[11]_i_4_1 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[3].pr_reg[15]_i_1 
       (.CI(\g_mul[3].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[3].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[3].pr_reg[15]_i_1_n_5 ,\g_mul[3].pr_reg[15]_i_1_n_6 ,\g_mul[3].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr_reg[15] [0],\g_mul[3].pr[15]_i_3_n_0 ,\g_mul[3].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[3].pr_reg[15]_i_1_O_UNCONNECTED [7:4],\g_mul[3].pr[15]_i_7_0 [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr_reg[15] [1],\g_mul[3].pr[15]_i_5_n_0 ,\g_mul[3].pr[15]_i_6_n_0 ,\g_mul[3].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[3].pr_reg[15]_i_11 
       (.CI(\g_mul[3].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[3].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[3].pr_reg[15]_i_11_n_6 ,\g_mul[3].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr[11]_i_10_0 ,\g_mul[3].pr[15]_i_30_n_0 }),
        .O({\NLW_g_mul[3].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[3].pr_reg[15]_i_11_n_14 ,\g_mul[3].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[3].pr[15]_i_31_n_0 ,\g_mul[3].pr[11]_i_10_1 }));
  CARRY8 \g_mul[3].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[3].pr[15]_i_26_0 ,\g_mul[3].pr_reg[15]_i_8_n_1 ,\g_mul[3].pr_reg[15]_i_8_n_2 ,\g_mul[3].pr_reg[15]_i_8_n_3 ,\g_mul[3].pr_reg[15]_i_8_n_4 ,\g_mul[3].pr_reg[15]_i_8_n_5 ,\g_mul[3].pr_reg[15]_i_8_n_6 ,\g_mul[3].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[3].pr[11]_i_6_0 ,\g_mul[3].pr[15]_i_16_n_0 ,\g_mul[3].pr[15]_i_17_n_0 ,\g_mul[3].pr[15]_i_18_n_0 ,1'b0}),
        .O({\g_mul[3].pr_reg[15]_i_8_n_8 ,\g_mul[3].pr_reg[15]_i_8_n_9 ,\g_mul[3].pr_reg[15]_i_8_n_10 ,\g_mul[3].pr_reg[15]_i_8_n_11 ,\g_mul[3].pr_reg[15]_i_8_n_12 ,\g_mul[3].pr_reg[15]_i_8_n_13 ,\g_mul[3].pr_reg[15]_i_8_n_14 ,\g_mul[3].pr_reg[15]_i_8_n_15 }),
        .S({\g_mul[3].pr[15]_i_19_n_0 ,\g_mul[3].pr[15]_i_20_n_0 ,\g_mul[3].pr[15]_i_21_n_0 ,\g_mul[3].pr[15]_i_22_n_0 ,\g_mul[3].pr[15]_i_23_n_0 ,\g_mul[3].pr[15]_i_24_n_0 ,\g_mul[3].pr[11]_i_6_1 ,\g_mul[3].pr[15]_i_26_n_0 }));
  CARRY8 \g_mul[3].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[3].pr_reg[2]_i_1_n_0 ,\g_mul[3].pr_reg[2]_i_1_n_1 ,\g_mul[3].pr_reg[2]_i_1_n_2 ,\g_mul[3].pr_reg[2]_i_1_n_3 ,\g_mul[3].pr_reg[2]_i_1_n_4 ,\g_mul[3].pr_reg[2]_i_1_n_5 ,\g_mul[3].pr_reg[2]_i_1_n_6 ,\g_mul[3].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[3].pr[2]_i_2_n_0 ,\g_mul[3].pr[2]_i_3_n_0 ,\g_mul[3].pr[2]_i_4_n_0 ,\g_mul[3].pr[2]_i_5_n_0 ,\g_mul[3].pr[2]_i_6_n_0 ,\g_mul[3].pr_reg[2] ,1'b0}),
        .O({\g_mul[3].pr_reg[2]_i_1_n_8 ,\g_mul[3].pr_reg[2]_i_1_n_9 ,\g_mul[3].pr_reg[2]_i_1_n_10 ,\g_mul[3].pr_reg[2]_i_1_n_11 ,\g_mul[3].pr_reg[2]_i_1_n_12 ,\g_mul[3].pr[15]_i_7_0 [2:0]}),
        .S({\g_mul[3].pr[2]_i_9_n_0 ,\g_mul[3].pr[2]_i_10_n_0 ,\g_mul[3].pr[2]_i_11_n_0 ,\g_mul[3].pr[2]_i_12_n_0 ,\g_mul[3].pr[2]_i_13_n_0 ,\g_mul[3].pr_reg[2]_0 ,\g_mul[3].pr[2]_i_16_n_0 }));
  CARRY8 \g_mul[3].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[3].pr_reg[3]_i_2_n_0 ,\g_mul[3].pr_reg[3]_i_2_n_1 ,\g_mul[3].pr_reg[3]_i_2_n_2 ,\g_mul[3].pr_reg[3]_i_2_n_3 ,\g_mul[3].pr_reg[3]_i_2_n_4 ,\g_mul[3].pr_reg[3]_i_2_n_5 ,\g_mul[3].pr_reg[3]_i_2_n_6 ,\g_mul[3].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[3].pr[3]_i_3_n_0 ,\g_mul[3].pr[3]_i_4_n_0 ,\g_mul[3].pr[3]_i_5_n_0 ,\g_mul[3].pr[3]_i_6_n_0 ,\g_mul[3].pr[3]_i_7_n_0 ,\g_mul[3].pr_reg[3] ,1'b0}),
        .O({\g_mul[3].pr_reg[3]_i_2_n_8 ,\g_mul[3].pr_reg[3]_i_2_n_9 ,\g_mul[3].pr_reg[3]_i_2_n_10 ,\g_mul[3].pr_reg[3]_i_2_n_11 ,\g_mul[3].pr_reg[3]_i_2_n_12 ,\g_mul[3].pr_reg[3]_i_2_n_13 ,\g_mul[3].pr_reg[3]_i_2_n_14 ,\g_mul[3].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[3].pr[3]_i_10_n_0 ,\g_mul[3].pr[3]_i_11_n_0 ,\g_mul[3].pr[3]_i_12_n_0 ,\g_mul[3].pr[3]_i_13_n_0 ,\g_mul[3].pr[3]_i_14_n_0 ,\g_mul[3].pr_reg[3]_0 ,\g_mul[3].pr[3]_i_17_n_0 }));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_41 
       (.I0(win[140]),
        .I1(win[132]),
        .I2(win[156]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[148]),
        .O(\dl2_reg[1][12]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_42 
       (.I0(win[141]),
        .I1(win[133]),
        .I2(win[157]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[149]),
        .O(\dl2_reg[1][13]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_43 
       (.I0(win[142]),
        .I1(win[134]),
        .I2(win[158]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[150]),
        .O(\dl2_reg[1][14]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_44 
       (.I0(win[139]),
        .I1(win[131]),
        .I2(win[155]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[147]),
        .O(\dl2_reg[1][11]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_45 
       (.I0(win[138]),
        .I1(win[130]),
        .I2(win[154]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[146]),
        .O(\dl2_reg[1][10]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_46 
       (.I0(win[137]),
        .I1(win[129]),
        .I2(win[153]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[145]),
        .O(\dl2_reg[1][9]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_47 
       (.I0(win[136]),
        .I1(win[128]),
        .I2(win[152]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[144]),
        .O(\dl2_reg[1][8]_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \g_mul[4].pr[2]_i_48 
       (.I0(win[143]),
        .I1(win[135]),
        .I2(win[159]),
        .I3(ADDRA[1]),
        .I4(ADDRA[0]),
        .I5(win[151]),
        .O(\dl2_reg[1][15]_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[5].pr[11]_i_21 
       (.I0(mem_reg_7),
        .I1(w_flat010_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr_reg[11]_i_18 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [30]),
        .I5(mem_reg_27),
        .O(aclk_2));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[5].pr[15]_i_16 
       (.I0(mem_reg_2),
        .I1(w_flat010_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[5].pr[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[5].pr[15]_i_18 
       (.I0(mem_reg_1),
        .I1(w_flat010_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[5].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[5].pr[15]_i_19 
       (.I0(mem_reg_6),
        .I1(mem_reg_7),
        .I2(\g_mul[8].pr_reg[3]_i_2 [35]),
        .I3(mem_reg_27),
        .I4(\g_mul[8].pr_reg[3]_i_2 [34]),
        .O(\g_mul[5].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[5].pr[15]_i_20 
       (.I0(mem_reg_5),
        .I1(mem_reg_6),
        .I2(\g_mul[8].pr_reg[3]_i_2 [35]),
        .I3(mem_reg_7),
        .I4(\g_mul[8].pr_reg[3]_i_2 [34]),
        .O(\g_mul[5].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[5].pr[15]_i_21 
       (.I0(mem_reg_4),
        .I1(mem_reg_5),
        .I2(\g_mul[8].pr_reg[3]_i_2 [35]),
        .I3(mem_reg_6),
        .I4(\g_mul[8].pr_reg[3]_i_2 [34]),
        .O(\g_mul[5].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[5].pr[15]_i_22 
       (.I0(mem_reg_3),
        .I1(mem_reg_4),
        .I2(\g_mul[8].pr_reg[3]_i_2 [35]),
        .I3(mem_reg_5),
        .I4(\g_mul[8].pr_reg[3]_i_2 [34]),
        .O(\g_mul[5].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h9F606060)) 
    \g_mul[5].pr[15]_i_23 
       (.I0(mem_reg_2),
        .I1(mem_reg_3),
        .I2(\g_mul[8].pr_reg[3]_i_2 [35]),
        .I3(mem_reg_4),
        .I4(\g_mul[8].pr_reg[3]_i_2 [34]),
        .O(\g_mul[5].pr[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[5].pr[15]_i_26 
       (.I0(mem_reg_1),
        .I1(w_flat010_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr_reg[15]_i_8_0 [0]),
        .O(\g_mul[5].pr[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[5].pr[15]_i_31 
       (.I0(mem_reg_7),
        .I1(w_flat010_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr[3]_i_10 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [33]),
        .I5(mem_reg_27),
        .O(aclk_3));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[2]_i_10 
       (.I0(\g_mul[5].pr[2]_i_29_n_0 ),
        .I1(\g_mul[5].pr[2]_i_30_n_0 ),
        .I2(\g_mul[5].pr[2]_i_31_n_0 ),
        .I3(\g_mul[5].pr[2]_i_32_n_0 ),
        .I4(\g_mul[5].pr[2]_i_33_n_0 ),
        .I5(\g_mul[5].pr[2]_i_34_n_0 ),
        .O(\g_mul[5].pr[2]_i_34_0 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[2]_i_11 
       (.I0(\g_mul[5].pr[2]_i_35_n_0 ),
        .I1(\g_mul[5].pr[2]_i_36_n_0 ),
        .I2(\g_mul[5].pr[2]_i_37_n_0 ),
        .I3(\g_mul[5].pr[2]_i_30_n_0 ),
        .I4(\g_mul[5].pr[2]_i_31_n_0 ),
        .I5(\g_mul[5].pr[2]_i_29_n_0 ),
        .O(\g_mul[5].pr[2]_i_34_0 [4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[2]_i_12 
       (.I0(\g_mul[5].pr[2]_i_38_n_0 ),
        .I1(\g_mul[5].pr[2]_i_39_n_0 ),
        .I2(\g_mul[5].pr[2]_i_40_n_0 ),
        .I3(\g_mul[5].pr[2]_i_36_n_0 ),
        .I4(\g_mul[5].pr[2]_i_37_n_0 ),
        .I5(\g_mul[5].pr[2]_i_35_n_0 ),
        .O(\g_mul[5].pr[2]_i_34_0 [3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[5].pr[2]_i_13 
       (.I0(mem_reg_3),
        .I1(\g_mul[5].pr[2]_i_38_n_0 ),
        .I2(mem_reg_2),
        .I3(\g_mul[8].pr_reg[3]_i_2 [29]),
        .I4(mem_reg_1),
        .I5(\g_mul[8].pr_reg[3]_i_2 [30]),
        .O(\g_mul[5].pr[2]_i_34_0 [2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[5].pr[2]_i_14 
       (.I0(mem_reg_1),
        .I1(\g_mul[8].pr_reg[3]_i_2 [30]),
        .I2(mem_reg_2),
        .I3(\g_mul[8].pr_reg[3]_i_2 [29]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [28]),
        .I5(mem_reg_3),
        .O(\g_mul[5].pr[2]_i_34_0 [1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[5].pr[2]_i_16 
       (.I0(mem_reg_1),
        .I1(w_flat010_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr_reg[11]_i_18 [0]),
        .O(\g_mul[5].pr[2]_i_34_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_18 
       (.I0(x_flat[12]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_41_n_0 ),
        .O(mem_reg_5));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_20 
       (.I0(x_flat[13]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_43_n_0 ),
        .O(mem_reg_6));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_22 
       (.I0(x_flat[14]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_45_n_0 ),
        .O(mem_reg_7));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_23 
       (.I0(x_flat[11]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_46_n_0 ),
        .O(mem_reg_4));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_24 
       (.I0(x_flat[10]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_47_n_0 ),
        .O(mem_reg_3));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_25 
       (.I0(x_flat[9]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_48_n_0 ),
        .O(mem_reg_2));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_26 
       (.I0(x_flat[8]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_49_n_0 ),
        .O(mem_reg_1));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_27 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [0]),
        .O(\dl2_reg[0][13]__0_0 ));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[5].pr[2]_i_28 
       (.I0(x_flat[15]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_51_n_0 ),
        .O(mem_reg_27));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_29 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [0]),
        .O(\g_mul[5].pr[2]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_30 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [1]),
        .O(\g_mul[5].pr[2]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_31 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [0]),
        .O(\g_mul[5].pr[2]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_32 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [1]),
        .O(\g_mul[5].pr[2]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_33 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [0]),
        .O(\g_mul[5].pr[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_34 
       (.I0(\g_mul[5].pr[2]_i_45_n_0 ),
        .I1(x_flat[14]),
        .I2(w_flat010_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [0]),
        .O(\g_mul[5].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_35 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [0]),
        .O(\g_mul[5].pr[2]_i_35_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_36 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [1]),
        .O(\g_mul[5].pr[2]_i_36_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_37 
       (.I0(\g_mul[5].pr[2]_i_47_n_0 ),
        .I1(x_flat[10]),
        .I2(w_flat010_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [0]),
        .O(\g_mul[5].pr[2]_i_37_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_38 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [0]),
        .O(\g_mul[5].pr[2]_i_38_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_39 
       (.I0(\g_mul[5].pr[2]_i_47_n_0 ),
        .I1(x_flat[10]),
        .I2(w_flat010_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr_reg[11]_i_18 [1]),
        .O(\g_mul[5].pr[2]_i_39_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[2]_i_40 
       (.I0(\g_mul[5].pr[2]_i_48_n_0 ),
        .I1(x_flat[9]),
        .I2(w_flat010_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [0]),
        .O(\g_mul[5].pr[2]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_41 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [12]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [4]),
        .I5(\g_mul[5].pr[2]_i_53_n_0 ),
        .O(\g_mul[5].pr[2]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[5].pr[2]_i_42 
       (.I0(DOUTADOUT[13]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_54_n_0 ),
        .I3(\g_mul[5].pr[2]_i_55_n_0 ),
        .O(x_flat[13]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_43 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [13]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [5]),
        .I5(\g_mul[5].pr[2]_i_56_n_0 ),
        .O(\g_mul[5].pr[2]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[5].pr[2]_i_44 
       (.I0(DOUTADOUT[14]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_57_n_0 ),
        .I3(\g_mul[5].pr[2]_i_58_n_0 ),
        .O(x_flat[14]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_45 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [14]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [6]),
        .I5(\g_mul[5].pr[2]_i_59_n_0 ),
        .O(\g_mul[5].pr[2]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_46 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [11]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [3]),
        .I5(\g_mul[5].pr[2]_i_60_n_0 ),
        .O(\g_mul[5].pr[2]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_47 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [10]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [2]),
        .I5(\g_mul[5].pr[2]_i_61_n_0 ),
        .O(\g_mul[5].pr[2]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_48 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [9]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [1]),
        .I5(\g_mul[5].pr[2]_i_62_n_0 ),
        .O(\g_mul[5].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_49 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [8]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [0]),
        .I5(\g_mul[5].pr[2]_i_63_n_0 ),
        .O(\g_mul[5].pr[2]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[5].pr[2]_i_50 
       (.I0(DOUTADOUT[15]),
        .I1(mode_sel),
        .I2(\g_mul[5].pr[2]_i_64_n_0 ),
        .I3(\g_mul[5].pr[2]_i_65_n_0 ),
        .O(x_flat[15]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[5].pr[2]_i_51 
       (.I0(\g_mul[5].pr[2]_i_52_n_0 ),
        .I1(\dl2_reg[0]_0 [15]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl2_reg[0]_0 [7]),
        .I5(\g_mul[5].pr[2]_i_66_n_0 ),
        .O(\g_mul[5].pr[2]_i_51_n_0 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \g_mul[5].pr[2]_i_52 
       (.I0(\g_mul[5].pr[2]_i_67_n_0 ),
        .I1(\g_mul[5].pr[2]_i_68_n_0 ),
        .I2(\g_mul[5].pr[2]_i_69_n_0 ),
        .I3(\cx_reg_n_0_[3] ),
        .I4(\cx[7]_i_2_n_0 ),
        .O(\g_mul[5].pr[2]_i_52_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_53 
       (.I0(\dl2_reg[0]_0 [20]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [28]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_53_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[5].pr[2]_i_54 
       (.I0(\w_reg[1]_6 [5]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [13]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_54_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_55 
       (.I0(\w_reg[1]_6 [21]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [29]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_55_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_56 
       (.I0(\dl2_reg[0]_0 [21]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [29]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_56_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[5].pr[2]_i_57 
       (.I0(\w_reg[1]_6 [6]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [14]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_57_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_58 
       (.I0(\w_reg[1]_6 [22]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [30]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_58_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_59 
       (.I0(\dl2_reg[0]_0 [22]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [30]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_59_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_60 
       (.I0(\dl2_reg[0]_0 [19]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [27]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_60_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_61 
       (.I0(\dl2_reg[0]_0 [18]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [26]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_61_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_62 
       (.I0(\dl2_reg[0]_0 [17]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [25]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_62_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_63 
       (.I0(\dl2_reg[0]_0 [16]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [24]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_63_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[5].pr[2]_i_64 
       (.I0(\w_reg[1]_6 [7]),
        .I1(ADDRA[0]),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [15]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_64_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_65 
       (.I0(\w_reg[1]_6 [23]),
        .I1(ADDRA[0]),
        .I2(ADDRA[1]),
        .I3(\w_reg[1]_6 [31]),
        .I4(\g_mul[0].pr[2]_i_57_n_0 ),
        .O(\g_mul[5].pr[2]_i_65_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[5].pr[2]_i_66 
       (.I0(\dl2_reg[0]_0 [23]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[0]_0 [31]),
        .I4(\g_mul[5].pr[2]_i_52_n_0 ),
        .O(\g_mul[5].pr[2]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_mul[5].pr[2]_i_67 
       (.I0(\cx_reg_n_0_[12] ),
        .I1(\cx_reg_n_0_[13] ),
        .I2(\cx_reg_n_0_[15] ),
        .I3(\cx_reg_n_0_[14] ),
        .O(\g_mul[5].pr[2]_i_67_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT4 #(
    .INIT(16'h0001)) 
    \g_mul[5].pr[2]_i_68 
       (.I0(\cx_reg_n_0_[9] ),
        .I1(\cx_reg_n_0_[11] ),
        .I2(\cx_reg_n_0_[8] ),
        .I3(\cx_reg_n_0_[10] ),
        .O(\g_mul[5].pr[2]_i_68_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair146" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_mul[5].pr[2]_i_69 
       (.I0(\cx_reg_n_0_[6] ),
        .I1(\cx_reg_n_0_[7] ),
        .I2(\cx_reg_n_0_[4] ),
        .I3(\cx_reg_n_0_[5] ),
        .O(\g_mul[5].pr[2]_i_69_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[3]_i_11 
       (.I0(\g_mul[5].pr[3]_i_22_n_0 ),
        .I1(\g_mul[5].pr[3]_i_23_n_0 ),
        .I2(\g_mul[5].pr[3]_i_24_n_0 ),
        .I3(\g_mul[5].pr[3]_i_25_n_0 ),
        .I4(\g_mul[5].pr[3]_i_26_n_0 ),
        .I5(\g_mul[5].pr[3]_i_27_n_0 ),
        .O(\g_mul[5].pr[3]_i_27_0 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[3]_i_12 
       (.I0(\g_mul[5].pr[3]_i_28_n_0 ),
        .I1(\g_mul[5].pr[3]_i_29_n_0 ),
        .I2(\g_mul[5].pr[3]_i_30_n_0 ),
        .I3(\g_mul[5].pr[3]_i_23_n_0 ),
        .I4(\g_mul[5].pr[3]_i_24_n_0 ),
        .I5(\g_mul[5].pr[3]_i_22_n_0 ),
        .O(\g_mul[5].pr[3]_i_27_0 [4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[5].pr[3]_i_13 
       (.I0(\g_mul[5].pr[3]_i_31_n_0 ),
        .I1(\g_mul[5].pr[3]_i_32_n_0 ),
        .I2(\g_mul[5].pr[3]_i_33_n_0 ),
        .I3(\g_mul[5].pr[3]_i_29_n_0 ),
        .I4(\g_mul[5].pr[3]_i_30_n_0 ),
        .I5(\g_mul[5].pr[3]_i_28_n_0 ),
        .O(\g_mul[5].pr[3]_i_27_0 [3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[5].pr[3]_i_14 
       (.I0(mem_reg_3),
        .I1(\g_mul[5].pr[3]_i_31_n_0 ),
        .I2(mem_reg_2),
        .I3(\g_mul[8].pr_reg[3]_i_2 [32]),
        .I4(mem_reg_1),
        .I5(\g_mul[8].pr_reg[3]_i_2 [33]),
        .O(\g_mul[5].pr[3]_i_27_0 [2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[5].pr[3]_i_15 
       (.I0(mem_reg_1),
        .I1(\g_mul[8].pr_reg[3]_i_2 [33]),
        .I2(mem_reg_2),
        .I3(\g_mul[8].pr_reg[3]_i_2 [32]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [31]),
        .I5(mem_reg_3),
        .O(\g_mul[5].pr[3]_i_27_0 [1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[5].pr[3]_i_17 
       (.I0(mem_reg_1),
        .I1(w_flat010_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[5].pr[3]_i_11_0 [1]),
        .O(\g_mul[5].pr[3]_i_27_0 [0]));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_21 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [1]),
        .O(\dl2_reg[0][13]__0_1 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_22 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [1]),
        .O(\g_mul[5].pr[3]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_23 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [0]),
        .O(\g_mul[5].pr[3]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_24 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [1]),
        .O(\g_mul[5].pr[3]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_25 
       (.I0(\g_mul[5].pr[2]_i_43_n_0 ),
        .I1(x_flat[13]),
        .I2(w_flat010_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [0]),
        .O(\g_mul[5].pr[3]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_26 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [1]),
        .O(\g_mul[5].pr[3]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_27 
       (.I0(\g_mul[5].pr[2]_i_45_n_0 ),
        .I1(x_flat[14]),
        .I2(w_flat010_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [1]),
        .O(\g_mul[5].pr[3]_i_27_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_28 
       (.I0(\g_mul[5].pr[2]_i_41_n_0 ),
        .I1(x_flat[12]),
        .I2(w_flat010_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [1]),
        .O(\g_mul[5].pr[3]_i_28_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_29 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [0]),
        .O(\g_mul[5].pr[3]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_30 
       (.I0(\g_mul[5].pr[2]_i_47_n_0 ),
        .I1(x_flat[10]),
        .I2(w_flat010_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [1]),
        .O(\g_mul[5].pr[3]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_31 
       (.I0(\g_mul[5].pr[2]_i_46_n_0 ),
        .I1(x_flat[11]),
        .I2(w_flat010_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_11_0 [1]),
        .O(\g_mul[5].pr[3]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_32 
       (.I0(\g_mul[5].pr[2]_i_47_n_0 ),
        .I1(x_flat[10]),
        .I2(w_flat010_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [0]),
        .O(\g_mul[5].pr[3]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[5].pr[3]_i_33 
       (.I0(\g_mul[5].pr[2]_i_48_n_0 ),
        .I1(x_flat[9]),
        .I2(w_flat010_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[5].pr[3]_i_10 [1]),
        .O(\g_mul[5].pr[3]_i_33_n_0 ));
  CARRY8 \g_mul[5].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[5].pr[15]_i_26_0 ,\g_mul[5].pr_reg[15]_i_8_n_1 ,\g_mul[5].pr_reg[15]_i_8_n_2 ,\g_mul[5].pr_reg[15]_i_8_n_3 ,\g_mul[5].pr_reg[15]_i_8_n_4 ,\g_mul[5].pr_reg[15]_i_8_n_5 ,\g_mul[5].pr_reg[15]_i_8_n_6 ,\g_mul[5].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[5].pr[11]_i_15 [4:1],\g_mul[5].pr[15]_i_16_n_0 ,\g_mul[5].pr[11]_i_15 [0],\g_mul[5].pr[15]_i_18_n_0 ,1'b0}),
        .O(\g_mul[5].pr[15]_i_26_1 ),
        .S({\g_mul[5].pr[15]_i_19_n_0 ,\g_mul[5].pr[15]_i_20_n_0 ,\g_mul[5].pr[15]_i_21_n_0 ,\g_mul[5].pr[15]_i_22_n_0 ,\g_mul[5].pr[15]_i_23_n_0 ,\g_mul[5].pr[11]_i_15_0 ,\g_mul[5].pr[15]_i_26_n_0 }));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[6].pr[11]_i_10 
       (.I0(\g_mul[6].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[6].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[6].pr_reg[15]_i_8_n_10 ),
        .I4(\g_mul[6].pr_reg[15]_i_11_n_15 ),
        .O(\g_mul[6].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[11]_i_11 
       (.I0(\g_mul[6].pr[11]_i_3_n_0 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[6].pr_reg[15]_i_8_n_11 ),
        .I3(\g_mul[6].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[6].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[11]_i_12 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[6].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[6].pr[11]_i_4_n_0 ),
        .O(\g_mul[6].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[11]_i_13 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[6].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[6].pr[11]_i_5_n_0 ),
        .O(\g_mul[6].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[11]_i_14 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[6].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[6].pr[11]_i_6_n_0 ),
        .O(\g_mul[6].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[11]_i_15 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[6].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[6].pr[11]_i_7_n_0 ),
        .O(\g_mul[6].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair41" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[6].pr[11]_i_16 
       (.I0(\g_mul[6].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[6].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[6].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[6].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[6].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[6].pr[11]_i_17 
       (.I0(\g_mul[6].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[6].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[6].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[6].pr[11]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[6].pr[11]_i_2 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_11 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[6].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[6].pr[11]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h71)) 
    \g_mul[6].pr[11]_i_20 
       (.I0(mem_reg_24),
        .I1(\g_mul[6].pr[2]_i_32_n_0 ),
        .I2(\g_mul[6].pr[2]_i_34_n_0 ),
        .O(\g_mul[6].pr[11]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[6].pr[11]_i_21 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [38]),
        .I5(mem_reg_25),
        .O(\g_mul[6].pr[11]_i_21_n_0 ));
  (* HLUTNM = "lutpair15" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[6].pr[11]_i_3 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_12 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[6].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[6].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair14" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[6].pr[11]_i_4 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_13 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[6].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[6].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair13" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[6].pr[11]_i_5 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_14 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[6].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[6].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair12" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[6].pr[11]_i_6 
       (.I0(\g_mul[6].pr_reg[15]_i_8_n_15 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[6].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[6].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[6].pr[11]_i_7 
       (.I0(\g_mul[6].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[6].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[6].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[6].pr[11]_i_8 
       (.I0(\g_mul[6].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[6].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[6].pr[11]_i_9 
       (.I0(\g_mul[6].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[6].pr[11]_i_9_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[15]_i_16 
       (.I0(mem_reg_9),
        .I1(w_flat012_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_23_0 [1]),
        .O(\g_mul[6].pr[15]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \g_mul[6].pr[15]_i_17 
       (.I0(\g_mul[6].pr[15]_i_16_n_0 ),
        .O(\g_mul[6].pr[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[15]_i_18 
       (.I0(mem_reg_8),
        .I1(w_flat012_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_23_0 [1]),
        .O(\g_mul[6].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[6].pr[15]_i_19 
       (.I0(mem_reg_13),
        .I1(mem_reg_14),
        .I2(\g_mul[8].pr_reg[3]_i_2 [43]),
        .I3(mem_reg_25),
        .I4(\g_mul[8].pr_reg[3]_i_2 [42]),
        .O(\g_mul[6].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[6].pr[15]_i_20 
       (.I0(mem_reg_12),
        .I1(mem_reg_13),
        .I2(\g_mul[8].pr_reg[3]_i_2 [43]),
        .I3(mem_reg_14),
        .I4(\g_mul[8].pr_reg[3]_i_2 [42]),
        .O(\g_mul[6].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[6].pr[15]_i_21 
       (.I0(mem_reg_11),
        .I1(mem_reg_12),
        .I2(\g_mul[8].pr_reg[3]_i_2 [43]),
        .I3(mem_reg_13),
        .I4(\g_mul[8].pr_reg[3]_i_2 [42]),
        .O(\g_mul[6].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[6].pr[15]_i_22 
       (.I0(mem_reg_10),
        .I1(mem_reg_11),
        .I2(\g_mul[8].pr_reg[3]_i_2 [43]),
        .I3(mem_reg_12),
        .I4(\g_mul[8].pr_reg[3]_i_2 [42]),
        .O(\g_mul[6].pr[15]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'h9696966666669666)) 
    \g_mul[6].pr[15]_i_23 
       (.I0(\g_mul[6].pr[15]_i_16_n_0 ),
        .I1(\g_mul[6].pr[15]_i_35_n_0 ),
        .I2(mem_reg_11),
        .I3(w_flat012_out[6]),
        .I4(mode_sel),
        .I5(\g_mul[6].pr[15]_i_23_0 [0]),
        .O(\g_mul[6].pr[15]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h9A955555)) 
    \g_mul[6].pr[15]_i_24 
       (.I0(\g_mul[6].pr[15]_i_16_n_0 ),
        .I1(\g_mul[6].pr[15]_i_23_0 [0]),
        .I2(mode_sel),
        .I3(w_flat012_out[6]),
        .I4(mem_reg_10),
        .O(\g_mul[6].pr[15]_i_24_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[6].pr[15]_i_26 
       (.I0(mem_reg_8),
        .I1(w_flat012_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_23_0 [0]),
        .O(\g_mul[6].pr[15]_i_26_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[15]_i_27 
       (.I0(DOUTBDOUT[6]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[15]_i_36_n_0 ),
        .I3(\g_mul[6].pr[15]_i_37_n_0 ),
        .O(mem_reg_14));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[15]_i_29 
       (.I0(DOUTBDOUT[7]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[15]_i_38_n_0 ),
        .I3(\g_mul[6].pr[15]_i_39_n_0 ),
        .O(mem_reg_25));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[6].pr[15]_i_3 
       (.I0(\g_mul[6].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[6].pr_reg[15]_i_8_n_9 ),
        .O(\g_mul[6].pr[15]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h71)) 
    \g_mul[6].pr[15]_i_32 
       (.I0(mem_reg_26),
        .I1(\g_mul[6].pr[3]_i_31_n_0 ),
        .I2(\g_mul[6].pr[3]_i_33_n_0 ),
        .O(\g_mul[6].pr[15]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[6].pr[15]_i_33 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [41]),
        .I5(mem_reg_25),
        .O(\g_mul[6].pr[15]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[15]_i_35 
       (.I0(mem_reg_10),
        .I1(w_flat012_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_23_0 [1]),
        .O(\g_mul[6].pr[15]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[15]_i_36 
       (.I0(\dl1_reg[2]_4 [22]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [30]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[15]_i_36_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[15]_i_37 
       (.I0(\dl1_reg[2]_4 [6]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [14]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[15]_i_37_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[15]_i_38 
       (.I0(\dl1_reg[2]_4 [23]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [31]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[15]_i_38_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[15]_i_39 
       (.I0(\dl1_reg[2]_4 [7]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [15]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[15]_i_39_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[6].pr[15]_i_4 
       (.I0(\g_mul[6].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[6].pr_reg[15]_i_8_n_10 ),
        .O(\g_mul[6].pr[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[6].pr[15]_i_5 
       (.I0(\g_mul[6].pr_reg[15]_i_11_n_6 ),
        .I1(\g_mul[6].pr_reg[15]_i_8_n_8 ),
        .I2(\g_mul[6].pr_reg[15] [0]),
        .O(\g_mul[6].pr[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[6].pr[15]_i_6 
       (.I0(\g_mul[6].pr_reg[15]_i_11_n_14 ),
        .I1(\g_mul[6].pr_reg[15]_i_8_n_9 ),
        .I2(\g_mul[6].pr_reg[15]_i_8_n_8 ),
        .I3(\g_mul[6].pr_reg[15]_i_11_n_6 ),
        .O(\g_mul[6].pr[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[6].pr[15]_i_7 
       (.I0(\g_mul[6].pr_reg[15]_i_11_n_15 ),
        .I1(\g_mul[6].pr_reg[15]_i_8_n_10 ),
        .I2(\g_mul[6].pr_reg[15]_i_8_n_9 ),
        .I3(\g_mul[6].pr_reg[15]_i_11_n_14 ),
        .O(\g_mul[6].pr[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[2]_i_10 
       (.I0(\g_mul[6].pr[2]_i_22_n_0 ),
        .I1(\g_mul[6].pr[2]_i_21_n_0 ),
        .I2(\g_mul[6].pr[2]_i_20_n_0 ),
        .I3(\g_mul[6].pr[2]_i_18_n_0 ),
        .I4(\g_mul[6].pr[2]_i_17_n_0 ),
        .I5(\g_mul[6].pr[2]_i_19_n_0 ),
        .O(\g_mul[6].pr[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[2]_i_11 
       (.I0(\g_mul[6].pr[2]_i_25_n_0 ),
        .I1(\g_mul[6].pr[2]_i_24_n_0 ),
        .I2(\g_mul[6].pr[2]_i_23_n_0 ),
        .I3(\g_mul[6].pr[2]_i_21_n_0 ),
        .I4(\g_mul[6].pr[2]_i_20_n_0 ),
        .I5(\g_mul[6].pr[2]_i_22_n_0 ),
        .O(\g_mul[6].pr[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[2]_i_12 
       (.I0(\g_mul[6].pr[2]_i_28_n_0 ),
        .I1(\g_mul[6].pr[2]_i_27_n_0 ),
        .I2(\g_mul[6].pr[2]_i_26_n_0 ),
        .I3(\g_mul[6].pr[2]_i_24_n_0 ),
        .I4(\g_mul[6].pr[2]_i_23_n_0 ),
        .I5(\g_mul[6].pr[2]_i_25_n_0 ),
        .O(\g_mul[6].pr[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h6696969666666666)) 
    \g_mul[6].pr[2]_i_13 
       (.I0(\g_mul[6].pr[2]_i_27_n_0 ),
        .I1(\g_mul[6].pr[2]_i_28_n_0 ),
        .I2(mem_reg_9),
        .I3(\g_mul[8].pr_reg[3]_i_2 [37]),
        .I4(mem_reg_8),
        .I5(\g_mul[8].pr_reg[3]_i_2 [38]),
        .O(\g_mul[6].pr[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[6].pr[2]_i_14 
       (.I0(mem_reg_8),
        .I1(\g_mul[8].pr_reg[3]_i_2 [38]),
        .I2(mem_reg_9),
        .I3(\g_mul[8].pr_reg[3]_i_2 [37]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [36]),
        .I5(mem_reg_10),
        .O(\g_mul[6].pr[2]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[6].pr[2]_i_16 
       (.I0(mem_reg_8),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_17 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [0]),
        .O(\g_mul[6].pr[2]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_18 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[6].pr[2]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_19 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[2]_i_2 
       (.I0(\g_mul[6].pr[2]_i_17_n_0 ),
        .I1(\g_mul[6].pr[2]_i_18_n_0 ),
        .I2(\g_mul[6].pr[2]_i_19_n_0 ),
        .O(\g_mul[6].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair138" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_20 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [0]),
        .O(\g_mul[6].pr[2]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair136" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_21 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[6].pr[2]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair134" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_22 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_23 
       (.I0(mem_reg_10),
        .I1(w_flat012_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [0]),
        .O(\g_mul[6].pr[2]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_24 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[6].pr[2]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_25 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair137" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_26 
       (.I0(mem_reg_9),
        .I1(w_flat012_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [0]),
        .O(\g_mul[6].pr[2]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair135" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_27 
       (.I0(mem_reg_10),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[6].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair133" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_28 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_29 
       (.I0(DOUTBDOUT[1]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_41_n_0 ),
        .I3(\g_mul[6].pr[2]_i_42_n_0 ),
        .O(mem_reg_9));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[2]_i_3 
       (.I0(\g_mul[6].pr[2]_i_20_n_0 ),
        .I1(\g_mul[6].pr[2]_i_21_n_0 ),
        .I2(\g_mul[6].pr[2]_i_22_n_0 ),
        .O(\g_mul[6].pr[2]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_31 
       (.I0(DOUTBDOUT[0]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_43_n_0 ),
        .I3(\g_mul[6].pr[2]_i_44_n_0 ),
        .O(mem_reg_8));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_32 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [1]),
        .O(\g_mul[6].pr[2]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_33 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[2]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [0]),
        .O(mem_reg_24));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[2]_i_34 
       (.I0(mem_reg_25),
        .I1(w_flat012_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr_reg[11]_i_18_0 [0]),
        .O(\g_mul[6].pr[2]_i_34_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_37 
       (.I0(DOUTBDOUT[2]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_45_n_0 ),
        .I3(\g_mul[6].pr[2]_i_46_n_0 ),
        .O(mem_reg_10));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_38 
       (.I0(DOUTBDOUT[4]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_47_n_0 ),
        .I3(\g_mul[6].pr[2]_i_48_n_0 ),
        .O(mem_reg_12));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_39 
       (.I0(DOUTBDOUT[5]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_49_n_0 ),
        .I3(\g_mul[6].pr[2]_i_50_n_0 ),
        .O(mem_reg_13));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[2]_i_4 
       (.I0(\g_mul[6].pr[2]_i_23_n_0 ),
        .I1(\g_mul[6].pr[2]_i_24_n_0 ),
        .I2(\g_mul[6].pr[2]_i_25_n_0 ),
        .O(\g_mul[6].pr[2]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[6].pr[2]_i_40 
       (.I0(DOUTBDOUT[3]),
        .I1(mode_sel),
        .I2(\g_mul[6].pr[2]_i_51_n_0 ),
        .I3(\g_mul[6].pr[2]_i_52_n_0 ),
        .O(mem_reg_11));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[2]_i_41 
       (.I0(\dl1_reg[2]_4 [17]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [25]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[2]_i_42 
       (.I0(\dl1_reg[2]_4 [1]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [9]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[6].pr[2]_i_43 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[6].pr[2]_i_53_n_0 ),
        .I2(\dl1_reg[2]_4 [16]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[2]_4 [24]),
        .O(\g_mul[6].pr[2]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[6].pr[2]_i_44 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[6].pr[2]_i_53_n_0 ),
        .I2(\dl1_reg[2]_4 [0]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[2]_4 [8]),
        .O(\g_mul[6].pr[2]_i_44_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[2]_i_45 
       (.I0(\dl1_reg[2]_4 [18]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [26]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[2]_i_46 
       (.I0(\dl1_reg[2]_4 [2]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [10]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[2]_i_47 
       (.I0(\dl1_reg[2]_4 [20]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [28]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[2]_i_48 
       (.I0(\dl1_reg[2]_4 [4]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [12]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[2]_i_49 
       (.I0(\dl1_reg[2]_4 [21]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [29]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[2]_i_5 
       (.I0(\g_mul[6].pr[2]_i_26_n_0 ),
        .I1(\g_mul[6].pr[2]_i_27_n_0 ),
        .I2(\g_mul[6].pr[2]_i_28_n_0 ),
        .O(\g_mul[6].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[2]_i_50 
       (.I0(\dl1_reg[2]_4 [5]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [13]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_50_n_0 ));
  LUT6 #(
    .INIT(64'h000000000000E020)) 
    \g_mul[6].pr[2]_i_51 
       (.I0(\dl1_reg[2]_4 [19]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [27]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_51_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000E02)) 
    \g_mul[6].pr[2]_i_52 
       (.I0(\dl1_reg[2]_4 [3]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[2]_4 [11]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .I5(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[6].pr[2]_i_52_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \g_mul[6].pr[2]_i_53 
       (.I0(\cx_reg_n_0_[1] ),
        .I1(\cx_reg_n_0_[0] ),
        .I2(\cx_reg_n_0_[2] ),
        .I3(\g_mul[6].pr[2]_i_54_n_0 ),
        .I4(\cx[3]_i_5_n_0 ),
        .I5(\cx[3]_i_4_n_0 ),
        .O(\g_mul[6].pr[2]_i_53_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \g_mul[6].pr[2]_i_54 
       (.I0(\cx_reg_n_0_[10] ),
        .I1(\cx_reg_n_0_[9] ),
        .I2(\cx_reg_n_0_[11] ),
        .O(\g_mul[6].pr[2]_i_54_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \g_mul[6].pr[2]_i_6 
       (.I0(\g_mul[6].pr[2]_i_27_n_0 ),
        .I1(\g_mul[6].pr[2]_i_26_n_0 ),
        .I2(\g_mul[6].pr[2]_i_28_n_0 ),
        .O(\g_mul[6].pr[2]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[2]_i_9 
       (.I0(\g_mul[6].pr[2]_i_2_n_0 ),
        .I1(\g_mul[6].pr[2]_i_32_n_0 ),
        .I2(mem_reg_24),
        .I3(\g_mul[6].pr[2]_i_34_n_0 ),
        .O(\g_mul[6].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[6].pr[3]_i_1 
       (.I0(\g_mul[6].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[6].pr_reg[3]_i_2_n_15 ),
        .O(D[3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[6].pr[3]_i_10 
       (.I0(\g_mul[6].pr[3]_i_3_n_0 ),
        .I1(\g_mul[6].pr[3]_i_31_n_0 ),
        .I2(mem_reg_26),
        .I3(\g_mul[6].pr[3]_i_33_n_0 ),
        .O(\g_mul[6].pr[3]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[3]_i_11 
       (.I0(\g_mul[6].pr[3]_i_23_n_0 ),
        .I1(\g_mul[6].pr[3]_i_22_n_0 ),
        .I2(\g_mul[6].pr[3]_i_21_n_0 ),
        .I3(\g_mul[6].pr[3]_i_19_n_0 ),
        .I4(\g_mul[6].pr[3]_i_18_n_0 ),
        .I5(\g_mul[6].pr[3]_i_20_n_0 ),
        .O(\g_mul[6].pr[3]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[3]_i_12 
       (.I0(\g_mul[6].pr[3]_i_26_n_0 ),
        .I1(\g_mul[6].pr[3]_i_25_n_0 ),
        .I2(\g_mul[6].pr[3]_i_24_n_0 ),
        .I3(\g_mul[6].pr[3]_i_22_n_0 ),
        .I4(\g_mul[6].pr[3]_i_21_n_0 ),
        .I5(\g_mul[6].pr[3]_i_23_n_0 ),
        .O(\g_mul[6].pr[3]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[6].pr[3]_i_13 
       (.I0(\g_mul[6].pr[3]_i_29_n_0 ),
        .I1(\g_mul[6].pr[3]_i_28_n_0 ),
        .I2(\g_mul[6].pr[3]_i_27_n_0 ),
        .I3(\g_mul[6].pr[3]_i_25_n_0 ),
        .I4(\g_mul[6].pr[3]_i_24_n_0 ),
        .I5(\g_mul[6].pr[3]_i_26_n_0 ),
        .O(\g_mul[6].pr[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h6696969666666666)) 
    \g_mul[6].pr[3]_i_14 
       (.I0(\g_mul[6].pr[3]_i_28_n_0 ),
        .I1(\g_mul[6].pr[3]_i_29_n_0 ),
        .I2(mem_reg_9),
        .I3(\g_mul[8].pr_reg[3]_i_2 [40]),
        .I4(mem_reg_8),
        .I5(\g_mul[8].pr_reg[3]_i_2 [41]),
        .O(\g_mul[6].pr[3]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[6].pr[3]_i_15 
       (.I0(mem_reg_8),
        .I1(\g_mul[8].pr_reg[3]_i_2 [41]),
        .I2(mem_reg_9),
        .I3(\g_mul[8].pr_reg[3]_i_2 [40]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [39]),
        .I5(mem_reg_10),
        .O(\g_mul[6].pr[3]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[6].pr[3]_i_17 
       (.I0(mem_reg_8),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_18 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [1]),
        .O(\g_mul[6].pr[3]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_19 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .O(\g_mul[6].pr[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_20 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair144" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_21 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [1]),
        .O(\g_mul[6].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair142" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_22 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .O(\g_mul[6].pr[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair140" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_23 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_24 
       (.I0(mem_reg_10),
        .I1(w_flat012_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [1]),
        .O(\g_mul[6].pr[3]_i_24_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_25 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .O(\g_mul[6].pr[3]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_26 
       (.I0(mem_reg_12),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair143" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_27 
       (.I0(mem_reg_9),
        .I1(w_flat012_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [1]),
        .O(\g_mul[6].pr[3]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair141" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_28 
       (.I0(mem_reg_10),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .O(\g_mul[6].pr[3]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair139" *) 
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_29 
       (.I0(mem_reg_11),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[3]_i_3 
       (.I0(\g_mul[6].pr[3]_i_18_n_0 ),
        .I1(\g_mul[6].pr[3]_i_19_n_0 ),
        .I2(\g_mul[6].pr[3]_i_20_n_0 ),
        .O(\g_mul[6].pr[3]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_31 
       (.I0(mem_reg_14),
        .I1(w_flat012_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [0]),
        .O(\g_mul[6].pr[3]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_32 
       (.I0(mem_reg_13),
        .I1(w_flat012_out[5]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_34 [1]),
        .O(mem_reg_26));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[6].pr[3]_i_33 
       (.I0(mem_reg_25),
        .I1(w_flat012_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[6].pr[15]_i_32_0 [1]),
        .O(\g_mul[6].pr[3]_i_33_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[3]_i_4 
       (.I0(\g_mul[6].pr[3]_i_21_n_0 ),
        .I1(\g_mul[6].pr[3]_i_22_n_0 ),
        .I2(\g_mul[6].pr[3]_i_23_n_0 ),
        .O(\g_mul[6].pr[3]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[3]_i_5 
       (.I0(\g_mul[6].pr[3]_i_24_n_0 ),
        .I1(\g_mul[6].pr[3]_i_25_n_0 ),
        .I2(\g_mul[6].pr[3]_i_26_n_0 ),
        .O(\g_mul[6].pr[3]_i_5_n_0 ));
  LUT3 #(
    .INIT(8'h17)) 
    \g_mul[6].pr[3]_i_6 
       (.I0(\g_mul[6].pr[3]_i_27_n_0 ),
        .I1(\g_mul[6].pr[3]_i_28_n_0 ),
        .I2(\g_mul[6].pr[3]_i_29_n_0 ),
        .O(\g_mul[6].pr[3]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h69)) 
    \g_mul[6].pr[3]_i_7 
       (.I0(\g_mul[6].pr[3]_i_28_n_0 ),
        .I1(\g_mul[6].pr[3]_i_27_n_0 ),
        .I2(\g_mul[6].pr[3]_i_29_n_0 ),
        .O(\g_mul[6].pr[3]_i_7_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[6].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[6].pr_reg[11]_i_1_n_0 ,\g_mul[6].pr_reg[11]_i_1_n_1 ,\g_mul[6].pr_reg[11]_i_1_n_2 ,\g_mul[6].pr_reg[11]_i_1_n_3 ,\g_mul[6].pr_reg[11]_i_1_n_4 ,\g_mul[6].pr_reg[11]_i_1_n_5 ,\g_mul[6].pr_reg[11]_i_1_n_6 ,\g_mul[6].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[6].pr[11]_i_2_n_0 ,\g_mul[6].pr[11]_i_3_n_0 ,\g_mul[6].pr[11]_i_4_n_0 ,\g_mul[6].pr[11]_i_5_n_0 ,\g_mul[6].pr[11]_i_6_n_0 ,\g_mul[6].pr[11]_i_7_n_0 ,\g_mul[6].pr[11]_i_8_n_0 ,\g_mul[6].pr[11]_i_9_n_0 }),
        .O(D[11:4]),
        .S({\g_mul[6].pr[11]_i_10_n_0 ,\g_mul[6].pr[11]_i_11_n_0 ,\g_mul[6].pr[11]_i_12_n_0 ,\g_mul[6].pr[11]_i_13_n_0 ,\g_mul[6].pr[11]_i_14_n_0 ,\g_mul[6].pr[11]_i_15_n_0 ,\g_mul[6].pr[11]_i_16_n_0 ,\g_mul[6].pr[11]_i_17_n_0 }));
  CARRY8 \g_mul[6].pr_reg[11]_i_18 
       (.CI(\g_mul[6].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[6].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[6].pr_reg[11]_i_18_n_6 ,\g_mul[6].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr[11]_i_4_0 ,\g_mul[6].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[6].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[6].pr_reg[11]_i_18_n_14 ,\g_mul[6].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr[11]_i_21_n_0 ,\g_mul[6].pr[11]_i_4_1 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \g_mul[6].pr_reg[15]_i_1 
       (.CI(\g_mul[6].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[6].pr_reg[15]_i_1_CO_UNCONNECTED [7:3],\g_mul[6].pr_reg[15]_i_1_n_5 ,\g_mul[6].pr_reg[15]_i_1_n_6 ,\g_mul[6].pr_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr_reg[15] [0],\g_mul[6].pr[15]_i_3_n_0 ,\g_mul[6].pr[15]_i_4_n_0 }),
        .O({\NLW_g_mul[6].pr_reg[15]_i_1_O_UNCONNECTED [7:4],D[15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr_reg[15] [1],\g_mul[6].pr[15]_i_5_n_0 ,\g_mul[6].pr[15]_i_6_n_0 ,\g_mul[6].pr[15]_i_7_n_0 }));
  CARRY8 \g_mul[6].pr_reg[15]_i_11 
       (.CI(\g_mul[6].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[6].pr_reg[15]_i_11_CO_UNCONNECTED [7:2],\g_mul[6].pr_reg[15]_i_11_n_6 ,\g_mul[6].pr_reg[15]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr[11]_i_10_0 ,\g_mul[6].pr[15]_i_32_n_0 }),
        .O({\NLW_g_mul[6].pr_reg[15]_i_11_O_UNCONNECTED [7:2],\g_mul[6].pr_reg[15]_i_11_n_14 ,\g_mul[6].pr_reg[15]_i_11_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[6].pr[15]_i_33_n_0 ,\g_mul[6].pr[11]_i_10_1 }));
  CARRY8 \g_mul[6].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[6].pr[15]_i_26_0 ,\g_mul[6].pr_reg[15]_i_8_n_1 ,\g_mul[6].pr_reg[15]_i_8_n_2 ,\g_mul[6].pr_reg[15]_i_8_n_3 ,\g_mul[6].pr_reg[15]_i_8_n_4 ,\g_mul[6].pr_reg[15]_i_8_n_5 ,\g_mul[6].pr_reg[15]_i_8_n_6 ,\g_mul[6].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[6].pr[11]_i_6_0 ,\g_mul[6].pr[15]_i_16_n_0 ,\g_mul[6].pr[15]_i_17_n_0 ,\g_mul[6].pr[15]_i_18_n_0 ,1'b0}),
        .O({\g_mul[6].pr_reg[15]_i_8_n_8 ,\g_mul[6].pr_reg[15]_i_8_n_9 ,\g_mul[6].pr_reg[15]_i_8_n_10 ,\g_mul[6].pr_reg[15]_i_8_n_11 ,\g_mul[6].pr_reg[15]_i_8_n_12 ,\g_mul[6].pr_reg[15]_i_8_n_13 ,\g_mul[6].pr_reg[15]_i_8_n_14 ,\g_mul[6].pr_reg[15]_i_8_n_15 }),
        .S({\g_mul[6].pr[15]_i_19_n_0 ,\g_mul[6].pr[15]_i_20_n_0 ,\g_mul[6].pr[15]_i_21_n_0 ,\g_mul[6].pr[15]_i_22_n_0 ,\g_mul[6].pr[15]_i_23_n_0 ,\g_mul[6].pr[15]_i_24_n_0 ,\g_mul[6].pr[11]_i_6_1 ,\g_mul[6].pr[15]_i_26_n_0 }));
  CARRY8 \g_mul[6].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[6].pr_reg[2]_i_1_n_0 ,\g_mul[6].pr_reg[2]_i_1_n_1 ,\g_mul[6].pr_reg[2]_i_1_n_2 ,\g_mul[6].pr_reg[2]_i_1_n_3 ,\g_mul[6].pr_reg[2]_i_1_n_4 ,\g_mul[6].pr_reg[2]_i_1_n_5 ,\g_mul[6].pr_reg[2]_i_1_n_6 ,\g_mul[6].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[6].pr[2]_i_2_n_0 ,\g_mul[6].pr[2]_i_3_n_0 ,\g_mul[6].pr[2]_i_4_n_0 ,\g_mul[6].pr[2]_i_5_n_0 ,\g_mul[6].pr[2]_i_6_n_0 ,\g_mul[6].pr_reg[2] ,1'b0}),
        .O({\g_mul[6].pr_reg[2]_i_1_n_8 ,\g_mul[6].pr_reg[2]_i_1_n_9 ,\g_mul[6].pr_reg[2]_i_1_n_10 ,\g_mul[6].pr_reg[2]_i_1_n_11 ,\g_mul[6].pr_reg[2]_i_1_n_12 ,D[2:0]}),
        .S({\g_mul[6].pr[2]_i_9_n_0 ,\g_mul[6].pr[2]_i_10_n_0 ,\g_mul[6].pr[2]_i_11_n_0 ,\g_mul[6].pr[2]_i_12_n_0 ,\g_mul[6].pr[2]_i_13_n_0 ,\g_mul[6].pr[2]_i_14_n_0 ,\g_mul[6].pr_reg[2]_0 ,\g_mul[6].pr[2]_i_16_n_0 }));
  CARRY8 \g_mul[6].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[6].pr_reg[3]_i_2_n_0 ,\g_mul[6].pr_reg[3]_i_2_n_1 ,\g_mul[6].pr_reg[3]_i_2_n_2 ,\g_mul[6].pr_reg[3]_i_2_n_3 ,\g_mul[6].pr_reg[3]_i_2_n_4 ,\g_mul[6].pr_reg[3]_i_2_n_5 ,\g_mul[6].pr_reg[3]_i_2_n_6 ,\g_mul[6].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[6].pr[3]_i_3_n_0 ,\g_mul[6].pr[3]_i_4_n_0 ,\g_mul[6].pr[3]_i_5_n_0 ,\g_mul[6].pr[3]_i_6_n_0 ,\g_mul[6].pr[3]_i_7_n_0 ,\g_mul[6].pr_reg[3] ,1'b0}),
        .O({\g_mul[6].pr_reg[3]_i_2_n_8 ,\g_mul[6].pr_reg[3]_i_2_n_9 ,\g_mul[6].pr_reg[3]_i_2_n_10 ,\g_mul[6].pr_reg[3]_i_2_n_11 ,\g_mul[6].pr_reg[3]_i_2_n_12 ,\g_mul[6].pr_reg[3]_i_2_n_13 ,\g_mul[6].pr_reg[3]_i_2_n_14 ,\g_mul[6].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[6].pr[3]_i_10_n_0 ,\g_mul[6].pr[3]_i_11_n_0 ,\g_mul[6].pr[3]_i_12_n_0 ,\g_mul[6].pr[3]_i_13_n_0 ,\g_mul[6].pr[3]_i_14_n_0 ,\g_mul[6].pr[3]_i_15_n_0 ,\g_mul[6].pr_reg[3]_0 ,\g_mul[6].pr[3]_i_17_n_0 }));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[7].pr[11]_i_21 
       (.I0(mem_reg_21),
        .I1(w_flat014_out[1]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr_reg[11]_i_18 [1]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [46]),
        .I5(mem_reg_28),
        .O(aclk_4));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[7].pr[15]_i_16 
       (.I0(mem_reg_16),
        .I1(w_flat014_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[7].pr[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[7].pr[15]_i_18 
       (.I0(mem_reg_15),
        .I1(w_flat014_out[7]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr_reg[15]_i_8_0 [1]),
        .O(\g_mul[7].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[7].pr[15]_i_19 
       (.I0(mem_reg_20),
        .I1(mem_reg_21),
        .I2(\g_mul[8].pr_reg[3]_i_2 [51]),
        .I3(mem_reg_28),
        .I4(\g_mul[8].pr_reg[3]_i_2 [50]),
        .O(\g_mul[7].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[7].pr[15]_i_20 
       (.I0(mem_reg_19),
        .I1(mem_reg_20),
        .I2(\g_mul[8].pr_reg[3]_i_2 [51]),
        .I3(mem_reg_21),
        .I4(\g_mul[8].pr_reg[3]_i_2 [50]),
        .O(\g_mul[7].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[7].pr[15]_i_21 
       (.I0(mem_reg_18),
        .I1(mem_reg_19),
        .I2(\g_mul[8].pr_reg[3]_i_2 [51]),
        .I3(mem_reg_20),
        .I4(\g_mul[8].pr_reg[3]_i_2 [50]),
        .O(\g_mul[7].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[7].pr[15]_i_22 
       (.I0(mem_reg_17),
        .I1(mem_reg_18),
        .I2(\g_mul[8].pr_reg[3]_i_2 [51]),
        .I3(mem_reg_19),
        .I4(\g_mul[8].pr_reg[3]_i_2 [50]),
        .O(\g_mul[7].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h9F606060)) 
    \g_mul[7].pr[15]_i_23 
       (.I0(mem_reg_16),
        .I1(mem_reg_17),
        .I2(\g_mul[8].pr_reg[3]_i_2 [51]),
        .I3(mem_reg_18),
        .I4(\g_mul[8].pr_reg[3]_i_2 [50]),
        .O(\g_mul[7].pr[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[7].pr[15]_i_26 
       (.I0(mem_reg_15),
        .I1(w_flat014_out[6]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr_reg[15]_i_8_0 [0]),
        .O(\g_mul[7].pr[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[7].pr[15]_i_31 
       (.I0(mem_reg_21),
        .I1(w_flat014_out[4]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr[3]_i_10 [0]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [49]),
        .I5(mem_reg_28),
        .O(aclk_5));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[2]_i_10 
       (.I0(\g_mul[7].pr[2]_i_29_n_0 ),
        .I1(\g_mul[7].pr[2]_i_30_n_0 ),
        .I2(\g_mul[7].pr[2]_i_31_n_0 ),
        .I3(\g_mul[7].pr[2]_i_32_n_0 ),
        .I4(\g_mul[7].pr[2]_i_33_n_0 ),
        .I5(\g_mul[7].pr[2]_i_34_n_0 ),
        .O(\g_mul[7].pr[2]_i_34_0 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[2]_i_11 
       (.I0(\g_mul[7].pr[2]_i_35_n_0 ),
        .I1(\g_mul[7].pr[2]_i_36_n_0 ),
        .I2(\g_mul[7].pr[2]_i_37_n_0 ),
        .I3(\g_mul[7].pr[2]_i_30_n_0 ),
        .I4(\g_mul[7].pr[2]_i_31_n_0 ),
        .I5(\g_mul[7].pr[2]_i_29_n_0 ),
        .O(\g_mul[7].pr[2]_i_34_0 [4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[2]_i_12 
       (.I0(\g_mul[7].pr[2]_i_38_n_0 ),
        .I1(\g_mul[7].pr[2]_i_39_n_0 ),
        .I2(\g_mul[7].pr[2]_i_40_n_0 ),
        .I3(\g_mul[7].pr[2]_i_36_n_0 ),
        .I4(\g_mul[7].pr[2]_i_37_n_0 ),
        .I5(\g_mul[7].pr[2]_i_35_n_0 ),
        .O(\g_mul[7].pr[2]_i_34_0 [3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[7].pr[2]_i_13 
       (.I0(mem_reg_17),
        .I1(\g_mul[7].pr[2]_i_38_n_0 ),
        .I2(mem_reg_16),
        .I3(\g_mul[8].pr_reg[3]_i_2 [45]),
        .I4(mem_reg_15),
        .I5(\g_mul[8].pr_reg[3]_i_2 [46]),
        .O(\g_mul[7].pr[2]_i_34_0 [2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[7].pr[2]_i_14 
       (.I0(mem_reg_15),
        .I1(\g_mul[8].pr_reg[3]_i_2 [46]),
        .I2(mem_reg_16),
        .I3(\g_mul[8].pr_reg[3]_i_2 [45]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [44]),
        .I5(mem_reg_17),
        .O(\g_mul[7].pr[2]_i_34_0 [1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[7].pr[2]_i_16 
       (.I0(mem_reg_15),
        .I1(w_flat014_out[0]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr_reg[11]_i_18 [0]),
        .O(\g_mul[7].pr[2]_i_34_0 [0]));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_18 
       (.I0(x_flat[28]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_41_n_0 ),
        .O(mem_reg_19));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_20 
       (.I0(x_flat[29]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_43_n_0 ),
        .O(mem_reg_20));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_22 
       (.I0(x_flat[30]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_45_n_0 ),
        .O(mem_reg_21));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_23 
       (.I0(x_flat[27]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_46_n_0 ),
        .O(mem_reg_18));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_24 
       (.I0(x_flat[26]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_47_n_0 ),
        .O(mem_reg_17));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_25 
       (.I0(x_flat[25]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_48_n_0 ),
        .O(mem_reg_16));
  (* SOFT_HLUTNM = "soft_lutpair153" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_26 
       (.I0(x_flat[24]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_49_n_0 ),
        .O(mem_reg_15));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_27 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [0]),
        .O(\dl1_reg[1][13]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair122" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[7].pr[2]_i_28 
       (.I0(x_flat[31]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_51_n_0 ),
        .O(mem_reg_28));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_29 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [0]),
        .O(\g_mul[7].pr[2]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_30 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [1]),
        .O(\g_mul[7].pr[2]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_31 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [0]),
        .O(\g_mul[7].pr[2]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_32 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [1]),
        .O(\g_mul[7].pr[2]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_33 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [0]),
        .O(\g_mul[7].pr[2]_i_33_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_34 
       (.I0(\g_mul[7].pr[2]_i_45_n_0 ),
        .I1(x_flat[30]),
        .I2(w_flat014_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [0]),
        .O(\g_mul[7].pr[2]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_35 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [0]),
        .O(\g_mul[7].pr[2]_i_35_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_36 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [1]),
        .O(\g_mul[7].pr[2]_i_36_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_37 
       (.I0(\g_mul[7].pr[2]_i_47_n_0 ),
        .I1(x_flat[26]),
        .I2(w_flat014_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [0]),
        .O(\g_mul[7].pr[2]_i_37_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_38 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[0]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [0]),
        .O(\g_mul[7].pr[2]_i_38_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_39 
       (.I0(\g_mul[7].pr[2]_i_47_n_0 ),
        .I1(x_flat[26]),
        .I2(w_flat014_out[1]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr_reg[11]_i_18 [1]),
        .O(\g_mul[7].pr[2]_i_39_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[2]_i_40 
       (.I0(\g_mul[7].pr[2]_i_48_n_0 ),
        .I1(x_flat[25]),
        .I2(w_flat014_out[2]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [0]),
        .O(\g_mul[7].pr[2]_i_40_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_41 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [12]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [4]),
        .I5(\g_mul[7].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_41_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[7].pr[2]_i_42 
       (.I0(DOUTBDOUT[13]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_54_n_0 ),
        .I3(\g_mul[7].pr[2]_i_55_n_0 ),
        .O(x_flat[29]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_43 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [13]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [5]),
        .I5(\g_mul[7].pr[2]_i_56_n_0 ),
        .O(\g_mul[7].pr[2]_i_43_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[7].pr[2]_i_44 
       (.I0(DOUTBDOUT[14]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_57_n_0 ),
        .I3(\g_mul[7].pr[2]_i_58_n_0 ),
        .O(x_flat[30]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_45 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [14]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [6]),
        .I5(\g_mul[7].pr[2]_i_59_n_0 ),
        .O(\g_mul[7].pr[2]_i_45_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_46 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [11]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [3]),
        .I5(\g_mul[7].pr[2]_i_60_n_0 ),
        .O(\g_mul[7].pr[2]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_47 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [10]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [2]),
        .I5(\g_mul[7].pr[2]_i_61_n_0 ),
        .O(\g_mul[7].pr[2]_i_47_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_48 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [9]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [1]),
        .I5(\g_mul[7].pr[2]_i_62_n_0 ),
        .O(\g_mul[7].pr[2]_i_48_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_49 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [8]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [0]),
        .I5(\g_mul[7].pr[2]_i_63_n_0 ),
        .O(\g_mul[7].pr[2]_i_49_n_0 ));
  LUT4 #(
    .INIT(16'hBBB8)) 
    \g_mul[7].pr[2]_i_50 
       (.I0(DOUTBDOUT[15]),
        .I1(mode_sel),
        .I2(\g_mul[7].pr[2]_i_64_n_0 ),
        .I3(\g_mul[7].pr[2]_i_65_n_0 ),
        .O(x_flat[31]));
  LUT6 #(
    .INIT(64'hFFFFFFFF04050400)) 
    \g_mul[7].pr[2]_i_51 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\dl1_reg[1]_3 [15]),
        .I2(ADDRA[1]),
        .I3(ph_sel),
        .I4(\dl1_reg[1]_3 [7]),
        .I5(\g_mul[7].pr[2]_i_66_n_0 ),
        .O(\g_mul[7].pr[2]_i_51_n_0 ));
  LUT4 #(
    .INIT(16'h0004)) 
    \g_mul[7].pr[2]_i_52 
       (.I0(\g_mul[7].pr[2]_i_67_n_0 ),
        .I1(\g_mul[7].pr[2]_i_68_n_0 ),
        .I2(\g_mul[7].pr[2]_i_69_n_0 ),
        .I3(\g_mul[7].pr[2]_i_70_n_0 ),
        .O(\g_mul[7].pr[2]_i_52_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_53 
       (.I0(\dl1_reg[1]_3 [20]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [28]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_53_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[7].pr[2]_i_54 
       (.I0(\dl2_reg[2]_5 [5]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [13]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_54_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_55 
       (.I0(\dl2_reg[2]_5 [21]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [29]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_55_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_56 
       (.I0(\dl1_reg[1]_3 [21]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [29]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_56_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[7].pr[2]_i_57 
       (.I0(\dl2_reg[2]_5 [6]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [14]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_57_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_58 
       (.I0(\dl2_reg[2]_5 [22]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [30]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_58_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_59 
       (.I0(\dl1_reg[1]_3 [22]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [30]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_59_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_60 
       (.I0(\dl1_reg[1]_3 [19]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [27]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_60_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_61 
       (.I0(\dl1_reg[1]_3 [18]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [26]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_61_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_62 
       (.I0(\dl1_reg[1]_3 [17]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [25]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_62_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_63 
       (.I0(\dl1_reg[1]_3 [16]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [24]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_63_n_0 ));
  LUT5 #(
    .INIT(32'h00000E02)) 
    \g_mul[7].pr[2]_i_64 
       (.I0(\dl2_reg[2]_5 [7]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [15]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_64_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_65 
       (.I0(\dl2_reg[2]_5 [23]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl2_reg[2]_5 [31]),
        .I4(\g_mul[6].pr[2]_i_53_n_0 ),
        .O(\g_mul[7].pr[2]_i_65_n_0 ));
  LUT5 #(
    .INIT(32'h0000E020)) 
    \g_mul[7].pr[2]_i_66 
       (.I0(\dl1_reg[1]_3 [23]),
        .I1(ph_sel),
        .I2(ADDRA[1]),
        .I3(\dl1_reg[1]_3 [31]),
        .I4(\g_mul[7].pr[2]_i_52_n_0 ),
        .O(\g_mul[7].pr[2]_i_66_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_mul[7].pr[2]_i_67 
       (.I0(cy_reg[8]),
        .I1(cy_reg[10]),
        .I2(cy_reg[14]),
        .I3(cy_reg[13]),
        .O(\g_mul[7].pr[2]_i_67_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \g_mul[7].pr[2]_i_68 
       (.I0(cy_reg[15]),
        .I1(cy_reg[12]),
        .I2(cy_reg[9]),
        .I3(cy_reg[11]),
        .O(\g_mul[7].pr[2]_i_68_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair148" *) 
  LUT4 #(
    .INIT(16'hDFFF)) 
    \g_mul[7].pr[2]_i_69 
       (.I0(cy_reg[0]),
        .I1(cy_reg[3]),
        .I2(cy_reg[2]),
        .I3(cy_reg[1]),
        .O(\g_mul[7].pr[2]_i_69_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \g_mul[7].pr[2]_i_70 
       (.I0(cy_reg[6]),
        .I1(cy_reg[5]),
        .I2(cy_reg[7]),
        .I3(cy_reg[4]),
        .O(\g_mul[7].pr[2]_i_70_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[3]_i_11 
       (.I0(\g_mul[7].pr[3]_i_22_n_0 ),
        .I1(\g_mul[7].pr[3]_i_23_n_0 ),
        .I2(\g_mul[7].pr[3]_i_24_n_0 ),
        .I3(\g_mul[7].pr[3]_i_25_n_0 ),
        .I4(\g_mul[7].pr[3]_i_26_n_0 ),
        .I5(\g_mul[7].pr[3]_i_27_n_0 ),
        .O(\g_mul[7].pr[3]_i_27_0 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[3]_i_12 
       (.I0(\g_mul[7].pr[3]_i_28_n_0 ),
        .I1(\g_mul[7].pr[3]_i_29_n_0 ),
        .I2(\g_mul[7].pr[3]_i_30_n_0 ),
        .I3(\g_mul[7].pr[3]_i_23_n_0 ),
        .I4(\g_mul[7].pr[3]_i_24_n_0 ),
        .I5(\g_mul[7].pr[3]_i_22_n_0 ),
        .O(\g_mul[7].pr[3]_i_27_0 [4]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[7].pr[3]_i_13 
       (.I0(\g_mul[7].pr[3]_i_31_n_0 ),
        .I1(\g_mul[7].pr[3]_i_32_n_0 ),
        .I2(\g_mul[7].pr[3]_i_33_n_0 ),
        .I3(\g_mul[7].pr[3]_i_29_n_0 ),
        .I4(\g_mul[7].pr[3]_i_30_n_0 ),
        .I5(\g_mul[7].pr[3]_i_28_n_0 ),
        .O(\g_mul[7].pr[3]_i_27_0 [3]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[7].pr[3]_i_14 
       (.I0(mem_reg_17),
        .I1(\g_mul[7].pr[3]_i_31_n_0 ),
        .I2(mem_reg_16),
        .I3(\g_mul[8].pr_reg[3]_i_2 [48]),
        .I4(mem_reg_15),
        .I5(\g_mul[8].pr_reg[3]_i_2 [49]),
        .O(\g_mul[7].pr[3]_i_27_0 [2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[7].pr[3]_i_15 
       (.I0(mem_reg_15),
        .I1(\g_mul[8].pr_reg[3]_i_2 [49]),
        .I2(mem_reg_16),
        .I3(\g_mul[8].pr_reg[3]_i_2 [48]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [47]),
        .I5(mem_reg_17),
        .O(\g_mul[7].pr[3]_i_27_0 [1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[7].pr[3]_i_17 
       (.I0(mem_reg_15),
        .I1(w_flat014_out[3]),
        .I2(mode_sel),
        .I3(\g_mul[7].pr[3]_i_11_0 [1]),
        .O(\g_mul[7].pr[3]_i_27_0 [0]));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_21 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [1]),
        .O(\dl1_reg[1][13]_1 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_22 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [1]),
        .O(\g_mul[7].pr[3]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_23 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [0]),
        .O(\g_mul[7].pr[3]_i_23_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_24 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [1]),
        .O(\g_mul[7].pr[3]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_25 
       (.I0(\g_mul[7].pr[2]_i_43_n_0 ),
        .I1(x_flat[29]),
        .I2(w_flat014_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [0]),
        .O(\g_mul[7].pr[3]_i_25_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_26 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [1]),
        .O(\g_mul[7].pr[3]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_27 
       (.I0(\g_mul[7].pr[2]_i_45_n_0 ),
        .I1(x_flat[30]),
        .I2(w_flat014_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [1]),
        .O(\g_mul[7].pr[3]_i_27_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_28 
       (.I0(\g_mul[7].pr[2]_i_41_n_0 ),
        .I1(x_flat[28]),
        .I2(w_flat014_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [1]),
        .O(\g_mul[7].pr[3]_i_28_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_29 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [0]),
        .O(\g_mul[7].pr[3]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_30 
       (.I0(\g_mul[7].pr[2]_i_47_n_0 ),
        .I1(x_flat[26]),
        .I2(w_flat014_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [1]),
        .O(\g_mul[7].pr[3]_i_30_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_31 
       (.I0(\g_mul[7].pr[2]_i_46_n_0 ),
        .I1(x_flat[27]),
        .I2(w_flat014_out[3]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_11_0 [1]),
        .O(\g_mul[7].pr[3]_i_31_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_32 
       (.I0(\g_mul[7].pr[2]_i_47_n_0 ),
        .I1(x_flat[26]),
        .I2(w_flat014_out[4]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [0]),
        .O(\g_mul[7].pr[3]_i_32_n_0 ));
  LUT5 #(
    .INIT(32'h335FFF5F)) 
    \g_mul[7].pr[3]_i_33 
       (.I0(\g_mul[7].pr[2]_i_48_n_0 ),
        .I1(x_flat[25]),
        .I2(w_flat014_out[5]),
        .I3(mode_sel),
        .I4(\g_mul[7].pr[3]_i_10 [1]),
        .O(\g_mul[7].pr[3]_i_33_n_0 ));
  CARRY8 \g_mul[7].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[7].pr[15]_i_26_0 ,\g_mul[7].pr_reg[15]_i_8_n_1 ,\g_mul[7].pr_reg[15]_i_8_n_2 ,\g_mul[7].pr_reg[15]_i_8_n_3 ,\g_mul[7].pr_reg[15]_i_8_n_4 ,\g_mul[7].pr_reg[15]_i_8_n_5 ,\g_mul[7].pr_reg[15]_i_8_n_6 ,\g_mul[7].pr_reg[15]_i_8_n_7 }),
        .DI({\g_mul[7].pr[11]_i_15 [4:1],\g_mul[7].pr[15]_i_16_n_0 ,\g_mul[7].pr[11]_i_15 [0],\g_mul[7].pr[15]_i_18_n_0 ,1'b0}),
        .O(\g_mul[7].pr[15]_i_26_1 ),
        .S({\g_mul[7].pr[15]_i_19_n_0 ,\g_mul[7].pr[15]_i_20_n_0 ,\g_mul[7].pr[15]_i_21_n_0 ,\g_mul[7].pr[15]_i_22_n_0 ,\g_mul[7].pr[15]_i_23_n_0 ,\g_mul[7].pr[11]_i_15_0 ,\g_mul[7].pr[15]_i_26_n_0 }));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[11]_i_19 
       (.I0(w_flat016_out[1]),
        .I1(x_flat[39]),
        .I2(w_flat016_out[2]),
        .I3(mode_sel),
        .I4(x_flat[38]),
        .O(aclk_1));
  LUT5 #(
    .INIT(32'hFFE5FF3F)) 
    \g_mul[8].pr[15]_i_11 
       (.I0(w_flat016_out[6]),
        .I1(x_flat[38]),
        .I2(w_flat016_out[7]),
        .I3(mode_sel),
        .I4(x_flat[39]),
        .O(S));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[15]_i_13 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[37]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[38]),
        .O(DI[3]));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[15]_i_14 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[36]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[37]),
        .O(DI[2]));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[15]_i_15 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[35]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[36]),
        .O(DI[1]));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[15]_i_16 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[34]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[35]),
        .O(DI[0]));
  LUT6 #(
    .INIT(64'hF8FCF7F3F3FFF3FF)) 
    \g_mul[8].pr[15]_i_21 
       (.I0(x_flat[36]),
        .I1(x_flat[37]),
        .I2(mode_sel),
        .I3(w_flat016_out[7]),
        .I4(x_flat[38]),
        .I5(w_flat016_out[6]),
        .O(\FSM_sequential_state_reg[2] [6]));
  LUT6 #(
    .INIT(64'hF8FCF7F3F3FFF3FF)) 
    \g_mul[8].pr[15]_i_22 
       (.I0(x_flat[35]),
        .I1(x_flat[36]),
        .I2(mode_sel),
        .I3(w_flat016_out[7]),
        .I4(x_flat[37]),
        .I5(w_flat016_out[6]),
        .O(\FSM_sequential_state_reg[2] [5]));
  LUT6 #(
    .INIT(64'hF8FCF7F3F3FFF3FF)) 
    \g_mul[8].pr[15]_i_23 
       (.I0(x_flat[34]),
        .I1(x_flat[35]),
        .I2(mode_sel),
        .I3(w_flat016_out[7]),
        .I4(x_flat[36]),
        .I5(w_flat016_out[6]),
        .O(\FSM_sequential_state_reg[2] [4]));
  LUT6 #(
    .INIT(64'h090F060006000600)) 
    \g_mul[8].pr[15]_i_24 
       (.I0(x_flat[33]),
        .I1(x_flat[34]),
        .I2(mode_sel),
        .I3(w_flat016_out[7]),
        .I4(x_flat[35]),
        .I5(w_flat016_out[6]),
        .O(\FSM_sequential_state_reg[2] [3]));
  LUT5 #(
    .INIT(32'h00780088)) 
    \g_mul[8].pr[15]_i_25 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[33]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[34]),
        .O(\FSM_sequential_state_reg[2] [2]));
  LUT5 #(
    .INIT(32'hFF87FF77)) 
    \g_mul[8].pr[15]_i_26 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[32]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[33]),
        .O(\FSM_sequential_state_reg[2] [1]));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[15]_i_27 
       (.I0(x_flat[32]),
        .I1(mode_sel),
        .I2(w_flat016_out[6]),
        .O(\FSM_sequential_state_reg[2] [0]));
  LUT5 #(
    .INIT(32'h00700000)) 
    \g_mul[8].pr[15]_i_28 
       (.I0(w_flat016_out[4]),
        .I1(x_flat[39]),
        .I2(w_flat016_out[5]),
        .I3(mode_sel),
        .I4(x_flat[38]),
        .O(aclk_0));
  LUT3 #(
    .INIT(8'h78)) 
    \g_mul[8].pr[15]_i_6 
       (.I0(CO),
        .I1(\g_mul[8].pr_reg[15] [2]),
        .I2(\g_mul[8].pr_reg[15]_0 ),
        .O(\g_mul[8].pr_reg[15]_i_3 [2]));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[8].pr[15]_i_7 
       (.I0(O[1]),
        .I1(\g_mul[8].pr_reg[15] [1]),
        .I2(\g_mul[8].pr_reg[15] [2]),
        .I3(CO),
        .O(\g_mul[8].pr_reg[15]_i_3 [1]));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[8].pr[15]_i_8 
       (.I0(O[0]),
        .I1(\g_mul[8].pr_reg[15] [0]),
        .I2(\g_mul[8].pr_reg[15] [1]),
        .I3(O[1]),
        .O(\g_mul[8].pr_reg[15]_i_3 [0]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[2]_i_10 
       (.I0(\g_mul[8].pr_reg[2] ),
        .I1(\g_mul[8].pr_reg[2]_0 ),
        .I2(\g_mul[8].pr_reg[2]_1 ),
        .I3(\g_mul[8].pr_reg[2]_2 ),
        .I4(\g_mul[8].pr_reg[2]_3 ),
        .I5(\g_mul[8].pr_reg[2]_4 ),
        .O(\g_mul[8].pr[2]_i_34 [6]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[2]_i_11 
       (.I0(\g_mul[8].pr_reg[2]_5 ),
        .I1(\g_mul[8].pr_reg[2]_6 ),
        .I2(\g_mul[8].pr_reg[2]_7 ),
        .I3(\g_mul[8].pr_reg[2]_0 ),
        .I4(\g_mul[8].pr_reg[2]_1 ),
        .I5(\g_mul[8].pr_reg[2] ),
        .O(\g_mul[8].pr[2]_i_34 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[2]_i_12 
       (.I0(\g_mul[8].pr_reg[2]_8 ),
        .I1(\g_mul[8].pr_reg[2]_9 ),
        .I2(\g_mul[8].pr_reg[2]_10 ),
        .I3(\g_mul[8].pr_reg[2]_6 ),
        .I4(\g_mul[8].pr_reg[2]_7 ),
        .I5(\g_mul[8].pr_reg[2]_5 ),
        .O(\g_mul[8].pr[2]_i_34 [4]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[8].pr[2]_i_13 
       (.I0(x_flat[34]),
        .I1(\g_mul[8].pr_reg[2]_8 ),
        .I2(x_flat[33]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [53]),
        .I4(x_flat[32]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [54]),
        .O(\g_mul[8].pr[2]_i_34 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[8].pr[2]_i_14 
       (.I0(x_flat[32]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [54]),
        .I2(x_flat[33]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [53]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [52]),
        .I5(x_flat[34]),
        .O(\g_mul[8].pr[2]_i_34 [2]));
  LUT5 #(
    .INIT(32'h00780088)) 
    \g_mul[8].pr[2]_i_15 
       (.I0(w_flat016_out[0]),
        .I1(x_flat[33]),
        .I2(w_flat016_out[1]),
        .I3(mode_sel),
        .I4(x_flat[32]),
        .O(\g_mul[8].pr[2]_i_34 [1]));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[2]_i_16 
       (.I0(x_flat[32]),
        .I1(mode_sel),
        .I2(w_flat016_out[0]),
        .O(\g_mul[8].pr[2]_i_34 [0]));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_18 
       (.I0(\dl1_reg[0][20]_0 ),
        .I1(\dl1_reg[0][4]_0 ),
        .I2(mode_sel),
        .O(x_flat[36]));
  (* SOFT_HLUTNM = "soft_lutpair151" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_20 
       (.I0(\dl1_reg[0][21]_0 ),
        .I1(\dl1_reg[0][5]_0 ),
        .I2(mode_sel),
        .O(x_flat[37]));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_22 
       (.I0(\dl1_reg[0][22]_0 ),
        .I1(\dl1_reg[0][6]_0 ),
        .I2(mode_sel),
        .O(x_flat[38]));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_23 
       (.I0(\dl1_reg[0][19]_0 ),
        .I1(\dl1_reg[0][3]_0 ),
        .I2(mode_sel),
        .O(x_flat[35]));
  (* SOFT_HLUTNM = "soft_lutpair150" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_24 
       (.I0(\dl1_reg[0][18]_0 ),
        .I1(\dl1_reg[0][2]_0 ),
        .I2(mode_sel),
        .O(x_flat[34]));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_25 
       (.I0(\dl1_reg[0][17]_0 ),
        .I1(\dl1_reg[0][1]_0 ),
        .I2(mode_sel),
        .O(x_flat[33]));
  (* SOFT_HLUTNM = "soft_lutpair149" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_26 
       (.I0(\g_mul[8].pr[2]_i_53_n_0 ),
        .I1(\g_mul[8].pr[2]_i_54_n_0 ),
        .I2(mode_sel),
        .O(x_flat[32]));
  (* SOFT_HLUTNM = "soft_lutpair152" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \g_mul[8].pr[2]_i_28 
       (.I0(\g_mul[8].pr[2]_i_55_n_0 ),
        .I1(\g_mul[8].pr[2]_i_56_n_0 ),
        .I2(mode_sel),
        .O(x_flat[39]));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_41 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [20]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [28]),
        .O(\dl1_reg[0][20]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_42 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [4]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [12]),
        .O(\dl1_reg[0][4]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_43 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [21]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [29]),
        .O(\dl1_reg[0][21]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_44 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [5]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [13]),
        .O(\dl1_reg[0][5]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_45 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [22]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [30]),
        .O(\dl1_reg[0][22]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_46 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [6]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [14]),
        .O(\dl1_reg[0][6]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_47 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [19]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [27]),
        .O(\dl1_reg[0][19]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_48 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [3]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [11]),
        .O(\dl1_reg[0][3]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_49 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [18]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [26]),
        .O(\dl1_reg[0][18]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_50 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [2]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [10]),
        .O(\dl1_reg[0][2]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_51 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [17]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [25]),
        .O(\dl1_reg[0][17]_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_52 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [1]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [9]),
        .O(\dl1_reg[0][1]_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_53 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [16]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [24]),
        .O(\g_mul[8].pr[2]_i_53_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_54 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [0]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [8]),
        .O(\g_mul[8].pr[2]_i_54_n_0 ));
  LUT6 #(
    .INIT(64'h1110000000100000)) 
    \g_mul[8].pr[2]_i_55 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [23]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [31]),
        .O(\g_mul[8].pr[2]_i_55_n_0 ));
  LUT6 #(
    .INIT(64'h0000111000000010)) 
    \g_mul[8].pr[2]_i_56 
       (.I0(\g_mul[7].pr[2]_i_52_n_0 ),
        .I1(\g_mul[5].pr[2]_i_52_n_0 ),
        .I2(\dl1_reg[0]_2 [7]),
        .I3(ADDRA[0]),
        .I4(ADDRA[1]),
        .I5(\dl1_reg[0]_2 [15]),
        .O(\g_mul[8].pr[2]_i_56_n_0 ));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[3]_i_11 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_1 ),
        .I2(\g_mul[8].pr_reg[3]_i_2_2 ),
        .I3(\g_mul[8].pr_reg[3]_i_2_3 ),
        .I4(\g_mul[8].pr_reg[3]_i_2_4 ),
        .I5(\g_mul[8].pr_reg[3]_i_2_5 ),
        .O(\g_mul[8].pr[3]_i_27 [6]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[3]_i_12 
       (.I0(\g_mul[8].pr_reg[3]_i_2_6 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_7 ),
        .I2(\g_mul[8].pr_reg[3]_i_2_8 ),
        .I3(\g_mul[8].pr_reg[3]_i_2_1 ),
        .I4(\g_mul[8].pr_reg[3]_i_2_2 ),
        .I5(\g_mul[8].pr_reg[3]_i_2_0 ),
        .O(\g_mul[8].pr[3]_i_27 [5]));
  LUT6 #(
    .INIT(64'h17E8E817E81717E8)) 
    \g_mul[8].pr[3]_i_13 
       (.I0(\g_mul[8].pr_reg[3]_i_2_9 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_10 ),
        .I2(\g_mul[8].pr_reg[3]_i_2_11 ),
        .I3(\g_mul[8].pr_reg[3]_i_2_7 ),
        .I4(\g_mul[8].pr_reg[3]_i_2_8 ),
        .I5(\g_mul[8].pr_reg[3]_i_2_6 ),
        .O(\g_mul[8].pr[3]_i_27 [4]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[8].pr[3]_i_14 
       (.I0(x_flat[34]),
        .I1(\g_mul[8].pr_reg[3]_i_2_9 ),
        .I2(x_flat[33]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [56]),
        .I4(x_flat[32]),
        .I5(\g_mul[8].pr_reg[3]_i_2 [57]),
        .O(\g_mul[8].pr[3]_i_27 [3]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[8].pr[3]_i_15 
       (.I0(x_flat[32]),
        .I1(\g_mul[8].pr_reg[3]_i_2 [57]),
        .I2(x_flat[33]),
        .I3(\g_mul[8].pr_reg[3]_i_2 [56]),
        .I4(\g_mul[8].pr_reg[3]_i_2 [55]),
        .I5(x_flat[34]),
        .O(\g_mul[8].pr[3]_i_27 [2]));
  LUT5 #(
    .INIT(32'h00780088)) 
    \g_mul[8].pr[3]_i_16 
       (.I0(w_flat016_out[3]),
        .I1(x_flat[33]),
        .I2(w_flat016_out[4]),
        .I3(mode_sel),
        .I4(x_flat[32]),
        .O(\g_mul[8].pr[3]_i_27 [1]));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[3]_i_17 
       (.I0(x_flat[32]),
        .I1(mode_sel),
        .I2(w_flat016_out[3]),
        .O(\g_mul[8].pr[3]_i_27 [0]));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [0]),
        .Q(\w_reg[0]_7 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [10]),
        .Q(\w_reg[0]_7 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [11]),
        .Q(\w_reg[0]_7 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [12]),
        .Q(\w_reg[0]_7 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [13]),
        .Q(\w_reg[0]_7 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [14]),
        .Q(\w_reg[0]_7 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [15]),
        .Q(\w_reg[0]_7 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [16]),
        .Q(\w_reg[0]_7 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [17]),
        .Q(\w_reg[0]_7 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [18]),
        .Q(\w_reg[0]_7 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [19]),
        .Q(\w_reg[0]_7 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [1]),
        .Q(\w_reg[0]_7 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [20]),
        .Q(\w_reg[0]_7 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [21]),
        .Q(\w_reg[0]_7 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [22]),
        .Q(\w_reg[0]_7 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [23]),
        .Q(\w_reg[0]_7 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [24]),
        .Q(\w_reg[0]_7 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [25]),
        .Q(\w_reg[0]_7 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [26]),
        .Q(\w_reg[0]_7 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [27]),
        .Q(\w_reg[0]_7 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [28]),
        .Q(\w_reg[0]_7 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [29]),
        .Q(\w_reg[0]_7 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [2]),
        .Q(\w_reg[0]_7 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [30]),
        .Q(\w_reg[0]_7 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [31]),
        .Q(\w_reg[0]_7 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [3]),
        .Q(\w_reg[0]_7 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [4]),
        .Q(\w_reg[0]_7 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [5]),
        .Q(\w_reg[0]_7 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [6]),
        .Q(\w_reg[0]_7 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [7]),
        .Q(\w_reg[0]_7 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [8]),
        .Q(\w_reg[0]_7 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[0][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[1]_6 [9]),
        .Q(\w_reg[0]_7 [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][0] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [0]),
        .Q(\w_reg[1]_6 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][10] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [10]),
        .Q(\w_reg[1]_6 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][11] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [11]),
        .Q(\w_reg[1]_6 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][12] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [12]),
        .Q(\w_reg[1]_6 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][13] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [13]),
        .Q(\w_reg[1]_6 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][14] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [14]),
        .Q(\w_reg[1]_6 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][15] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [15]),
        .Q(\w_reg[1]_6 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][16] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [16]),
        .Q(\w_reg[1]_6 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][17] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [17]),
        .Q(\w_reg[1]_6 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][18] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [18]),
        .Q(\w_reg[1]_6 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][19] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [19]),
        .Q(\w_reg[1]_6 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][1] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [1]),
        .Q(\w_reg[1]_6 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][20] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [20]),
        .Q(\w_reg[1]_6 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][21] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [21]),
        .Q(\w_reg[1]_6 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][22] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [22]),
        .Q(\w_reg[1]_6 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][23] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [23]),
        .Q(\w_reg[1]_6 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][24] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [24]),
        .Q(\w_reg[1]_6 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][25] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [25]),
        .Q(\w_reg[1]_6 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][26] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [26]),
        .Q(\w_reg[1]_6 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][27] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [27]),
        .Q(\w_reg[1]_6 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][28] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [28]),
        .Q(\w_reg[1]_6 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][29] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [29]),
        .Q(\w_reg[1]_6 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][2] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [2]),
        .Q(\w_reg[1]_6 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][30] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [30]),
        .Q(\w_reg[1]_6 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][31] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [31]),
        .Q(\w_reg[1]_6 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][3] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [3]),
        .Q(\w_reg[1]_6 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][4] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [4]),
        .Q(\w_reg[1]_6 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][5] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [5]),
        .Q(\w_reg[1]_6 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][6] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [6]),
        .Q(\w_reg[1]_6 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][7] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [7]),
        .Q(\w_reg[1]_6 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][8] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [8]),
        .Q(\w_reg[1]_6 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[1][9] 
       (.C(aclk),
        .CE(sh_en),
        .D(\w_reg[2]_1 [9]),
        .Q(\w_reg[1]_6 [9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][0]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][0]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][10]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][10]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][11]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][11]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][12]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][12]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][13]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][13]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][14]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][14]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][15]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][15]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][16]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][16]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][17]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][17]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][18]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][18]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][19]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][19]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][1]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][1]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][20]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][20]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][21]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][21]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][22]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][22]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][23]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][23]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][24]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][24]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][25]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][25]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][26]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][26]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][27]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][27]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][28]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][28]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][29]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][29]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][2]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][2]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][30]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][30]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][31]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][31]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][3]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][3]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][4]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][4]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][5]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][5]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][6]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][6]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][7]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][7]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][8]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][8]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \w_reg[2][9]__0 
       (.C(aclk),
        .CE(sh_en),
        .D(\dl2_reg[7][9]_srl5_n_0 ),
        .Q(\w_reg[2]_1 [9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "pe_array" *) 
module design_1_dw_conv_accelerator_0_0_pe_array
   (\ph_reg[1] ,
    \ph_reg[0] ,
    \pix_reg[5] ,
    \pix_reg[4] ,
    \pix_reg[3] ,
    \pix_reg[2] ,
    \pix_reg[1] ,
    \pix_reg[0] ,
    pe_tag,
    out_valid_reg_0,
    Q,
    \sum1_reg[31]_0 ,
    \sum0_reg[9]_0 ,
    \sum0_reg[8]_0 ,
    \sum0_reg[7]_0 ,
    \sum0_reg[6]_0 ,
    \sum0_reg[5]_0 ,
    \sum0_reg[4]_0 ,
    \sum0_reg[3]_0 ,
    \sum1_reg[9]_0 ,
    \sum1_reg[8]_0 ,
    \sum1_reg[7]_0 ,
    \sum1_reg[6]_0 ,
    \sum1_reg[5]_0 ,
    \sum1_reg[4]_0 ,
    \sum1_reg[3]_0 ,
    CO,
    O,
    \g_mul[8].pr[15]_i_27 ,
    \g_mul[8].pr[15]_i_11 ,
    \dl1_reg[0][4] ,
    \dl1_reg[0][3] ,
    \dl1_reg[0][2] ,
    \dl1_reg[0][1] ,
    \dl1_reg[0][5] ,
    \dl1_reg[0][4]_0 ,
    \dl1_reg[0][3]_0 ,
    \dl1_reg[0][2]_0 ,
    \dl1_reg[0][6] ,
    \dl1_reg[0][5]_0 ,
    \dl1_reg[0][4]_1 ,
    \dl1_reg[0][3]_1 ,
    \dl1_reg[0][4]_2 ,
    \dl1_reg[0][3]_2 ,
    \dl1_reg[0][2]_1 ,
    \dl1_reg[0][1]_0 ,
    \dl1_reg[0][5]_1 ,
    \dl1_reg[0][4]_3 ,
    \dl1_reg[0][3]_3 ,
    \dl1_reg[0][2]_2 ,
    \dl1_reg[0][6]_0 ,
    \dl1_reg[0][5]_2 ,
    \dl1_reg[0][4]_4 ,
    \dl1_reg[0][3]_4 ,
    \sum0_reg[10]_0 ,
    \sum1_reg[10]_0 ,
    ADDRA,
    aclk,
    ph_sel,
    pix_idx,
    v1_reg_0,
    op_valid,
    mode_sel,
    D,
    \g_mul[7].pr_reg[15]_0 ,
    \g_mul[6].pr_reg[15]_0 ,
    \g_mul[5].pr_reg[15]_0 ,
    \g_mul[0].pr_reg[15]_0 ,
    \g_mul[3].pr_reg[15]_0 ,
    \g_mul[2].pr_reg[15]_0 ,
    \g_mul[1].pr_reg[15]_0 ,
    \g_mul[8].pr_reg[2]_0 ,
    \g_mul[8].pr[11]_i_4_0 ,
    \g_mul[8].pr[11]_i_4_1 ,
    \g_mul[8].pr_reg[3]_0 ,
    \g_mul[8].pr[15]_i_8 ,
    \g_mul[8].pr[15]_i_8_0 ,
    DI,
    \g_mul[8].pr[11]_i_6_0 ,
    S,
    \g_mul[8].pr_reg[15]_0 ,
    w_flat016_out,
    x_flat,
    \g_mul[8].pr_reg[3]_i_2_0 ,
    \g_mul[8].pr[2]_i_11 ,
    \g_mul[8].pr[2]_i_11_0 ,
    \g_mul[8].pr[2]_i_12 ,
    \g_mul[8].pr[2]_i_12_0 ,
    \g_mul[8].pr[2]_i_13 ,
    \g_mul[8].pr[2]_i_13_0 ,
    \g_mul[8].pr[2]_i_12_1 ,
    \g_mul[8].pr[2]_i_12_2 ,
    \g_mul[8].pr[2]_i_12_3 ,
    \g_mul[8].pr[2]_i_12_4 ,
    \g_mul[8].pr[2]_i_10 ,
    \g_mul[8].pr[2]_i_10_0 );
  output \ph_reg[1] ;
  output \ph_reg[0] ;
  output \pix_reg[5] ;
  output \pix_reg[4] ;
  output \pix_reg[3] ;
  output \pix_reg[2] ;
  output \pix_reg[1] ;
  output \pix_reg[0] ;
  output [0:0]pe_tag;
  output out_valid_reg_0;
  output [0:0]Q;
  output [0:0]\sum1_reg[31]_0 ;
  output \sum0_reg[9]_0 ;
  output \sum0_reg[8]_0 ;
  output \sum0_reg[7]_0 ;
  output \sum0_reg[6]_0 ;
  output \sum0_reg[5]_0 ;
  output \sum0_reg[4]_0 ;
  output \sum0_reg[3]_0 ;
  output \sum1_reg[9]_0 ;
  output \sum1_reg[8]_0 ;
  output \sum1_reg[7]_0 ;
  output \sum1_reg[6]_0 ;
  output \sum1_reg[5]_0 ;
  output \sum1_reg[4]_0 ;
  output \sum1_reg[3]_0 ;
  output [0:0]CO;
  output [1:0]O;
  output [2:0]\g_mul[8].pr[15]_i_27 ;
  output [0:0]\g_mul[8].pr[15]_i_11 ;
  output \dl1_reg[0][4] ;
  output \dl1_reg[0][3] ;
  output \dl1_reg[0][2] ;
  output \dl1_reg[0][1] ;
  output \dl1_reg[0][5] ;
  output \dl1_reg[0][4]_0 ;
  output \dl1_reg[0][3]_0 ;
  output \dl1_reg[0][2]_0 ;
  output \dl1_reg[0][6] ;
  output \dl1_reg[0][5]_0 ;
  output \dl1_reg[0][4]_1 ;
  output \dl1_reg[0][3]_1 ;
  output \dl1_reg[0][4]_2 ;
  output \dl1_reg[0][3]_2 ;
  output \dl1_reg[0][2]_1 ;
  output \dl1_reg[0][1]_0 ;
  output \dl1_reg[0][5]_1 ;
  output \dl1_reg[0][4]_3 ;
  output \dl1_reg[0][3]_3 ;
  output \dl1_reg[0][2]_2 ;
  output \dl1_reg[0][6]_0 ;
  output \dl1_reg[0][5]_2 ;
  output \dl1_reg[0][4]_4 ;
  output \dl1_reg[0][3]_4 ;
  output \sum0_reg[10]_0 ;
  output \sum1_reg[10]_0 ;
  input [0:0]ADDRA;
  input aclk;
  input [0:0]ph_sel;
  input [5:0]pix_idx;
  input [0:0]v1_reg_0;
  input op_valid;
  input mode_sel;
  input [15:0]D;
  input [15:0]\g_mul[7].pr_reg[15]_0 ;
  input [15:0]\g_mul[6].pr_reg[15]_0 ;
  input [15:0]\g_mul[5].pr_reg[15]_0 ;
  input [15:0]\g_mul[0].pr_reg[15]_0 ;
  input [15:0]\g_mul[3].pr_reg[15]_0 ;
  input [15:0]\g_mul[2].pr_reg[15]_0 ;
  input [15:0]\g_mul[1].pr_reg[15]_0 ;
  input [6:0]\g_mul[8].pr_reg[2]_0 ;
  input [0:0]\g_mul[8].pr[11]_i_4_0 ;
  input [0:0]\g_mul[8].pr[11]_i_4_1 ;
  input [6:0]\g_mul[8].pr_reg[3]_0 ;
  input [0:0]\g_mul[8].pr[15]_i_8 ;
  input [0:0]\g_mul[8].pr[15]_i_8_0 ;
  input [3:0]DI;
  input [6:0]\g_mul[8].pr[11]_i_6_0 ;
  input [0:0]S;
  input [2:0]\g_mul[8].pr_reg[15]_0 ;
  input [7:0]w_flat016_out;
  input [7:0]x_flat;
  input [5:0]\g_mul[8].pr_reg[3]_i_2_0 ;
  input \g_mul[8].pr[2]_i_11 ;
  input \g_mul[8].pr[2]_i_11_0 ;
  input \g_mul[8].pr[2]_i_12 ;
  input \g_mul[8].pr[2]_i_12_0 ;
  input \g_mul[8].pr[2]_i_13 ;
  input \g_mul[8].pr[2]_i_13_0 ;
  input \g_mul[8].pr[2]_i_12_1 ;
  input \g_mul[8].pr[2]_i_12_2 ;
  input \g_mul[8].pr[2]_i_12_3 ;
  input \g_mul[8].pr[2]_i_12_4 ;
  input \g_mul[8].pr[2]_i_10 ;
  input \g_mul[8].pr[2]_i_10_0 ;

  wire [0:0]ADDRA;
  wire [16:0]C;
  wire [0:0]CO;
  wire [16:0]C__0;
  wire [15:0]D;
  wire [3:0]DI;
  wire [1:0]O;
  wire [17:0]PCIN;
  wire [0:0]Q;
  wire [0:0]S;
  wire aclk;
  wire \dl1_reg[0][1] ;
  wire \dl1_reg[0][1]_0 ;
  wire \dl1_reg[0][2] ;
  wire \dl1_reg[0][2]_0 ;
  wire \dl1_reg[0][2]_1 ;
  wire \dl1_reg[0][2]_2 ;
  wire \dl1_reg[0][3] ;
  wire \dl1_reg[0][3]_0 ;
  wire \dl1_reg[0][3]_1 ;
  wire \dl1_reg[0][3]_2 ;
  wire \dl1_reg[0][3]_3 ;
  wire \dl1_reg[0][3]_4 ;
  wire \dl1_reg[0][4] ;
  wire \dl1_reg[0][4]_0 ;
  wire \dl1_reg[0][4]_1 ;
  wire \dl1_reg[0][4]_2 ;
  wire \dl1_reg[0][4]_3 ;
  wire \dl1_reg[0][4]_4 ;
  wire \dl1_reg[0][5] ;
  wire \dl1_reg[0][5]_0 ;
  wire \dl1_reg[0][5]_1 ;
  wire \dl1_reg[0][5]_2 ;
  wire \dl1_reg[0][6] ;
  wire \dl1_reg[0][6]_0 ;
  wire \dout[6]_i_10__0_n_0 ;
  wire \dout[6]_i_10_n_0 ;
  wire \dout[6]_i_11__0_n_0 ;
  wire \dout[6]_i_11_n_0 ;
  wire \dout[6]_i_12__0_n_0 ;
  wire \dout[6]_i_12_n_0 ;
  wire \dout[6]_i_13__0_n_0 ;
  wire \dout[6]_i_13_n_0 ;
  wire \dout[6]_i_14__0_n_0 ;
  wire \dout[6]_i_14_n_0 ;
  wire \dout[6]_i_15__0_n_0 ;
  wire \dout[6]_i_15_n_0 ;
  wire \dout[6]_i_16__0_n_0 ;
  wire \dout[6]_i_16_n_0 ;
  wire \dout[6]_i_17__0_n_0 ;
  wire \dout[6]_i_17_n_0 ;
  wire \dout[6]_i_18__0_n_0 ;
  wire \dout[6]_i_18_n_0 ;
  wire \dout[6]_i_19__0_n_0 ;
  wire \dout[6]_i_19_n_0 ;
  wire \dout[6]_i_20_n_0 ;
  wire \dout[6]_i_21_n_0 ;
  wire \dout[6]_i_22_n_0 ;
  wire \dout[6]_i_23_n_0 ;
  wire \dout[6]_i_24_n_0 ;
  wire \dout[6]_i_25_n_0 ;
  wire \dout[6]_i_4__0_n_0 ;
  wire \dout[6]_i_4_n_0 ;
  wire \dout[6]_i_5__0_n_0 ;
  wire \dout[6]_i_5_n_0 ;
  wire \dout[6]_i_6__0_n_0 ;
  wire \dout[6]_i_6_n_0 ;
  wire \dout[6]_i_7__0_n_0 ;
  wire \dout[6]_i_7_n_0 ;
  wire \dout[6]_i_8__0_n_0 ;
  wire \dout[6]_i_8_n_0 ;
  wire \dout[6]_i_9__0_n_0 ;
  wire \dout[6]_i_9_n_0 ;
  wire \dout_reg[6]_i_2__0_n_5 ;
  wire \dout_reg[6]_i_2__0_n_6 ;
  wire \dout_reg[6]_i_2__0_n_7 ;
  wire \dout_reg[6]_i_2_n_5 ;
  wire \dout_reg[6]_i_2_n_6 ;
  wire \dout_reg[6]_i_2_n_7 ;
  wire \dout_reg[6]_i_3__0_n_0 ;
  wire \dout_reg[6]_i_3__0_n_1 ;
  wire \dout_reg[6]_i_3__0_n_2 ;
  wire \dout_reg[6]_i_3__0_n_3 ;
  wire \dout_reg[6]_i_3__0_n_4 ;
  wire \dout_reg[6]_i_3__0_n_5 ;
  wire \dout_reg[6]_i_3__0_n_6 ;
  wire \dout_reg[6]_i_3__0_n_7 ;
  wire \dout_reg[6]_i_3_n_0 ;
  wire \dout_reg[6]_i_3_n_1 ;
  wire \dout_reg[6]_i_3_n_2 ;
  wire \dout_reg[6]_i_3_n_3 ;
  wire \dout_reg[6]_i_3_n_4 ;
  wire \dout_reg[6]_i_3_n_5 ;
  wire \dout_reg[6]_i_3_n_6 ;
  wire \dout_reg[6]_i_3_n_7 ;
  wire [15:0]\g_mul[0].pr ;
  wire [15:0]\g_mul[0].pr_reg[15]_0 ;
  wire [15:0]\g_mul[1].pr ;
  wire [15:0]\g_mul[1].pr_reg[15]_0 ;
  wire [15:0]\g_mul[2].pr ;
  wire [15:0]\g_mul[2].pr_reg[15]_0 ;
  wire [15:0]\g_mul[3].pr ;
  wire [15:0]\g_mul[3].pr_reg[15]_0 ;
  wire [15:0]\g_mul[4].pr ;
  wire [15:0]\g_mul[5].pr ;
  wire [15:0]\g_mul[5].pr_reg[15]_0 ;
  wire [15:0]\g_mul[6].pr ;
  wire [15:0]\g_mul[6].pr_reg[15]_0 ;
  wire [15:0]\g_mul[7].pr ;
  wire [15:0]\g_mul[7].pr_reg[15]_0 ;
  wire [15:0]\g_mul[8].pm ;
  wire [15:0]\g_mul[8].pr ;
  wire \g_mul[8].pr[11]_i_10_n_0 ;
  wire \g_mul[8].pr[11]_i_11_n_0 ;
  wire \g_mul[8].pr[11]_i_12_n_0 ;
  wire \g_mul[8].pr[11]_i_13_n_0 ;
  wire \g_mul[8].pr[11]_i_14_n_0 ;
  wire \g_mul[8].pr[11]_i_15_n_0 ;
  wire \g_mul[8].pr[11]_i_16_n_0 ;
  wire \g_mul[8].pr[11]_i_17_n_0 ;
  wire \g_mul[8].pr[11]_i_20_n_0 ;
  wire \g_mul[8].pr[11]_i_21_n_0 ;
  wire \g_mul[8].pr[11]_i_2_n_0 ;
  wire \g_mul[8].pr[11]_i_3_n_0 ;
  wire [0:0]\g_mul[8].pr[11]_i_4_0 ;
  wire [0:0]\g_mul[8].pr[11]_i_4_1 ;
  wire \g_mul[8].pr[11]_i_4_n_0 ;
  wire \g_mul[8].pr[11]_i_5_n_0 ;
  wire [6:0]\g_mul[8].pr[11]_i_6_0 ;
  wire \g_mul[8].pr[11]_i_6_n_0 ;
  wire \g_mul[8].pr[11]_i_7_n_0 ;
  wire \g_mul[8].pr[11]_i_8_n_0 ;
  wire \g_mul[8].pr[11]_i_9_n_0 ;
  wire \g_mul[8].pr[15]_i_10_n_0 ;
  wire [0:0]\g_mul[8].pr[15]_i_11 ;
  wire \g_mul[8].pr[15]_i_17_n_0 ;
  wire \g_mul[8].pr[15]_i_18_n_0 ;
  wire \g_mul[8].pr[15]_i_19_n_0 ;
  wire \g_mul[8].pr[15]_i_20_n_0 ;
  wire [2:0]\g_mul[8].pr[15]_i_27 ;
  wire \g_mul[8].pr[15]_i_29_n_0 ;
  wire \g_mul[8].pr[15]_i_30_n_0 ;
  wire \g_mul[8].pr[15]_i_4_n_0 ;
  wire \g_mul[8].pr[15]_i_5_n_0 ;
  wire [0:0]\g_mul[8].pr[15]_i_8 ;
  wire [0:0]\g_mul[8].pr[15]_i_8_0 ;
  wire \g_mul[8].pr[2]_i_10 ;
  wire \g_mul[8].pr[2]_i_10_0 ;
  wire \g_mul[8].pr[2]_i_11 ;
  wire \g_mul[8].pr[2]_i_11_0 ;
  wire \g_mul[8].pr[2]_i_12 ;
  wire \g_mul[8].pr[2]_i_12_0 ;
  wire \g_mul[8].pr[2]_i_12_1 ;
  wire \g_mul[8].pr[2]_i_12_2 ;
  wire \g_mul[8].pr[2]_i_12_3 ;
  wire \g_mul[8].pr[2]_i_12_4 ;
  wire \g_mul[8].pr[2]_i_13 ;
  wire \g_mul[8].pr[2]_i_13_0 ;
  wire \g_mul[8].pr[2]_i_27_n_0 ;
  wire \g_mul[8].pr[2]_i_2_n_0 ;
  wire \g_mul[8].pr[2]_i_3_n_0 ;
  wire \g_mul[8].pr[2]_i_4_n_0 ;
  wire \g_mul[8].pr[2]_i_5_n_0 ;
  wire \g_mul[8].pr[2]_i_6_n_0 ;
  wire \g_mul[8].pr[2]_i_7_n_0 ;
  wire \g_mul[8].pr[2]_i_8_n_0 ;
  wire \g_mul[8].pr[2]_i_9_n_0 ;
  wire \g_mul[8].pr[3]_i_10_n_0 ;
  wire \g_mul[8].pr[3]_i_21_n_0 ;
  wire \g_mul[8].pr[3]_i_3_n_0 ;
  wire \g_mul[8].pr[3]_i_4_n_0 ;
  wire \g_mul[8].pr[3]_i_5_n_0 ;
  wire \g_mul[8].pr[3]_i_6_n_0 ;
  wire \g_mul[8].pr[3]_i_7_n_0 ;
  wire \g_mul[8].pr[3]_i_8_n_0 ;
  wire \g_mul[8].pr[3]_i_9_n_0 ;
  wire \g_mul[8].pr_reg[11]_i_18_n_14 ;
  wire \g_mul[8].pr_reg[11]_i_18_n_15 ;
  wire \g_mul[8].pr_reg[11]_i_18_n_6 ;
  wire \g_mul[8].pr_reg[11]_i_18_n_7 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_0 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_1 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_2 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_3 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_4 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_5 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_6 ;
  wire \g_mul[8].pr_reg[11]_i_1_n_7 ;
  wire [2:0]\g_mul[8].pr_reg[15]_0 ;
  wire \g_mul[8].pr_reg[15]_i_12_n_7 ;
  wire \g_mul[8].pr_reg[15]_i_2_n_5 ;
  wire \g_mul[8].pr_reg[15]_i_2_n_6 ;
  wire \g_mul[8].pr_reg[15]_i_2_n_7 ;
  wire \g_mul[8].pr_reg[15]_i_3_n_14 ;
  wire \g_mul[8].pr_reg[15]_i_3_n_7 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_0 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_1 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_11 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_12 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_13 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_14 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_15 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_2 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_3 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_4 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_5 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_6 ;
  wire \g_mul[8].pr_reg[15]_i_9_n_7 ;
  wire [6:0]\g_mul[8].pr_reg[2]_0 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_0 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_1 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_10 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_11 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_12 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_2 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_3 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_4 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_5 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_6 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_7 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_8 ;
  wire \g_mul[8].pr_reg[2]_i_1_n_9 ;
  wire [6:0]\g_mul[8].pr_reg[3]_0 ;
  wire [5:0]\g_mul[8].pr_reg[3]_i_2_0 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_0 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_1 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_10 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_11 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_12 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_13 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_14 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_15 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_2 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_3 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_4 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_5 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_6 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_7 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_8 ;
  wire \g_mul[8].pr_reg[3]_i_2_n_9 ;
  wire mode_sel;
  wire op_valid;
  wire out_valid_reg_0;
  wire [30:3]pe_s0;
  wire [17:3]pe_s1;
  wire [0:0]pe_tag;
  wire pe_valid;
  wire \ph_reg[0] ;
  wire \ph_reg[1] ;
  wire [0:0]ph_sel;
  wire [5:0]pix_idx;
  wire \pix_reg[0] ;
  wire \pix_reg[1] ;
  wire \pix_reg[2] ;
  wire \pix_reg[3] ;
  wire \pix_reg[4] ;
  wire \pix_reg[5] ;
  wire [30:3]s47;
  wire [2:0]s47__0;
  wire [31:3]sum00;
  wire \sum0[15]_i_10_n_0 ;
  wire \sum0[15]_i_11_n_0 ;
  wire \sum0[15]_i_12_n_0 ;
  wire \sum0[15]_i_13_n_0 ;
  wire \sum0[15]_i_14_n_0 ;
  wire \sum0[15]_i_15_n_0 ;
  wire \sum0[15]_i_16_n_0 ;
  wire \sum0[15]_i_17_n_0 ;
  wire \sum0[15]_i_19_n_0 ;
  wire \sum0[15]_i_20_n_0 ;
  wire \sum0[15]_i_21_n_0 ;
  wire \sum0[15]_i_22_n_0 ;
  wire \sum0[15]_i_23_n_0 ;
  wire \sum0[15]_i_24_n_0 ;
  wire \sum0[15]_i_25_n_0 ;
  wire \sum0[15]_i_26_n_0 ;
  wire \sum0[15]_i_27_n_0 ;
  wire \sum0[15]_i_2_n_0 ;
  wire \sum0[15]_i_3_n_0 ;
  wire \sum0[15]_i_4_n_0 ;
  wire \sum0[15]_i_5_n_0 ;
  wire \sum0[15]_i_6_n_0 ;
  wire \sum0[15]_i_7_n_0 ;
  wire \sum0[15]_i_8_n_0 ;
  wire \sum0[15]_i_9_n_0 ;
  wire \sum0[23]_i_10_n_0 ;
  wire \sum0[23]_i_11_n_0 ;
  wire \sum0[23]_i_12_n_0 ;
  wire \sum0[23]_i_13_n_0 ;
  wire \sum0[23]_i_15_n_0 ;
  wire \sum0[23]_i_16_n_0 ;
  wire \sum0[23]_i_17_n_0 ;
  wire \sum0[23]_i_18_n_0 ;
  wire \sum0[23]_i_19_n_0 ;
  wire \sum0[23]_i_20_n_0 ;
  wire \sum0[23]_i_21_n_0 ;
  wire \sum0[23]_i_22_n_0 ;
  wire \sum0[23]_i_23_n_0 ;
  wire \sum0[23]_i_24_n_0 ;
  wire \sum0[23]_i_25_n_0 ;
  wire \sum0[23]_i_2_n_0 ;
  wire \sum0[23]_i_3_n_0 ;
  wire \sum0[23]_i_4_n_0 ;
  wire \sum0[23]_i_5_n_0 ;
  wire \sum0[23]_i_6_n_0 ;
  wire \sum0[23]_i_7_n_0 ;
  wire \sum0[23]_i_8_n_0 ;
  wire \sum0[23]_i_9_n_0 ;
  wire \sum0[31]_i_12_n_0 ;
  wire \sum0[31]_i_13_n_0 ;
  wire \sum0[31]_i_15_n_0 ;
  wire \sum0[31]_i_17_n_0 ;
  wire \sum0[31]_i_18_n_0 ;
  wire \sum0[31]_i_19_n_0 ;
  wire \sum0[31]_i_20_n_0 ;
  wire \sum0[31]_i_21_n_0 ;
  wire \sum0[31]_i_22_n_0 ;
  wire \sum0[31]_i_23_n_0 ;
  wire \sum0[31]_i_24_n_0 ;
  wire \sum0[31]_i_25_n_0 ;
  wire \sum0[31]_i_27_n_0 ;
  wire \sum0[31]_i_28_n_0 ;
  wire \sum0[31]_i_29_n_0 ;
  wire \sum0[31]_i_2_n_0 ;
  wire \sum0[31]_i_30_n_0 ;
  wire \sum0[31]_i_31_n_0 ;
  wire \sum0[31]_i_32_n_0 ;
  wire \sum0[31]_i_33_n_0 ;
  wire \sum0[31]_i_34_n_0 ;
  wire \sum0[31]_i_35_n_0 ;
  wire \sum0[31]_i_36_n_0 ;
  wire \sum0[31]_i_37_n_0 ;
  wire \sum0[31]_i_38_n_0 ;
  wire \sum0[31]_i_39_n_0 ;
  wire \sum0[31]_i_3_n_0 ;
  wire \sum0[31]_i_40_n_0 ;
  wire \sum0[31]_i_41_n_0 ;
  wire \sum0[31]_i_42_n_0 ;
  wire \sum0[31]_i_43_n_0 ;
  wire \sum0[31]_i_44_n_0 ;
  wire \sum0[31]_i_45_n_0 ;
  wire \sum0[31]_i_46_n_0 ;
  wire \sum0[31]_i_47_n_0 ;
  wire \sum0[31]_i_48_n_0 ;
  wire \sum0[31]_i_49_n_0 ;
  wire \sum0[31]_i_4_n_0 ;
  wire \sum0[31]_i_50_n_0 ;
  wire \sum0[31]_i_51_n_0 ;
  wire \sum0[31]_i_5_n_0 ;
  wire \sum0[31]_i_6_n_0 ;
  wire \sum0[31]_i_7_n_0 ;
  wire \sum0[31]_i_8_n_0 ;
  wire \sum0[7]_i_10_n_0 ;
  wire \sum0[7]_i_11_n_0 ;
  wire \sum0[7]_i_12_n_0 ;
  wire \sum0[7]_i_13_n_0 ;
  wire \sum0[7]_i_14_n_0 ;
  wire \sum0[7]_i_15_n_0 ;
  wire \sum0[7]_i_16_n_0 ;
  wire \sum0[7]_i_2_n_0 ;
  wire \sum0[7]_i_3_n_0 ;
  wire \sum0[7]_i_4_n_0 ;
  wire \sum0[7]_i_5_n_0 ;
  wire \sum0[7]_i_6_n_0 ;
  wire \sum0[7]_i_7_n_0 ;
  wire \sum0[7]_i_8_n_0 ;
  wire \sum0[7]_i_9_n_0 ;
  wire \sum0_reg[10]_0 ;
  wire \sum0_reg[15]_i_18_n_0 ;
  wire \sum0_reg[15]_i_18_n_1 ;
  wire \sum0_reg[15]_i_18_n_2 ;
  wire \sum0_reg[15]_i_18_n_3 ;
  wire \sum0_reg[15]_i_18_n_4 ;
  wire \sum0_reg[15]_i_18_n_5 ;
  wire \sum0_reg[15]_i_18_n_6 ;
  wire \sum0_reg[15]_i_18_n_7 ;
  wire \sum0_reg[15]_i_1_n_0 ;
  wire \sum0_reg[15]_i_1_n_1 ;
  wire \sum0_reg[15]_i_1_n_2 ;
  wire \sum0_reg[15]_i_1_n_3 ;
  wire \sum0_reg[15]_i_1_n_4 ;
  wire \sum0_reg[15]_i_1_n_5 ;
  wire \sum0_reg[15]_i_1_n_6 ;
  wire \sum0_reg[15]_i_1_n_7 ;
  wire \sum0_reg[23]_i_14_n_0 ;
  wire \sum0_reg[23]_i_14_n_1 ;
  wire \sum0_reg[23]_i_14_n_2 ;
  wire \sum0_reg[23]_i_14_n_3 ;
  wire \sum0_reg[23]_i_14_n_4 ;
  wire \sum0_reg[23]_i_14_n_5 ;
  wire \sum0_reg[23]_i_14_n_6 ;
  wire \sum0_reg[23]_i_14_n_7 ;
  wire \sum0_reg[23]_i_1_n_0 ;
  wire \sum0_reg[23]_i_1_n_1 ;
  wire \sum0_reg[23]_i_1_n_2 ;
  wire \sum0_reg[23]_i_1_n_3 ;
  wire \sum0_reg[23]_i_1_n_4 ;
  wire \sum0_reg[23]_i_1_n_5 ;
  wire \sum0_reg[23]_i_1_n_6 ;
  wire \sum0_reg[23]_i_1_n_7 ;
  wire \sum0_reg[31]_i_10_n_7 ;
  wire \sum0_reg[31]_i_11_n_0 ;
  wire \sum0_reg[31]_i_11_n_1 ;
  wire \sum0_reg[31]_i_11_n_2 ;
  wire \sum0_reg[31]_i_11_n_3 ;
  wire \sum0_reg[31]_i_11_n_4 ;
  wire \sum0_reg[31]_i_11_n_5 ;
  wire \sum0_reg[31]_i_11_n_6 ;
  wire \sum0_reg[31]_i_11_n_7 ;
  wire \sum0_reg[31]_i_14_n_0 ;
  wire \sum0_reg[31]_i_14_n_1 ;
  wire \sum0_reg[31]_i_14_n_10 ;
  wire \sum0_reg[31]_i_14_n_11 ;
  wire \sum0_reg[31]_i_14_n_12 ;
  wire \sum0_reg[31]_i_14_n_13 ;
  wire \sum0_reg[31]_i_14_n_14 ;
  wire \sum0_reg[31]_i_14_n_15 ;
  wire \sum0_reg[31]_i_14_n_2 ;
  wire \sum0_reg[31]_i_14_n_3 ;
  wire \sum0_reg[31]_i_14_n_4 ;
  wire \sum0_reg[31]_i_14_n_5 ;
  wire \sum0_reg[31]_i_14_n_6 ;
  wire \sum0_reg[31]_i_14_n_7 ;
  wire \sum0_reg[31]_i_14_n_8 ;
  wire \sum0_reg[31]_i_14_n_9 ;
  wire \sum0_reg[31]_i_16_n_0 ;
  wire \sum0_reg[31]_i_16_n_1 ;
  wire \sum0_reg[31]_i_16_n_2 ;
  wire \sum0_reg[31]_i_16_n_3 ;
  wire \sum0_reg[31]_i_16_n_4 ;
  wire \sum0_reg[31]_i_16_n_5 ;
  wire \sum0_reg[31]_i_16_n_6 ;
  wire \sum0_reg[31]_i_16_n_7 ;
  wire \sum0_reg[31]_i_1_n_1 ;
  wire \sum0_reg[31]_i_1_n_2 ;
  wire \sum0_reg[31]_i_1_n_3 ;
  wire \sum0_reg[31]_i_1_n_4 ;
  wire \sum0_reg[31]_i_1_n_5 ;
  wire \sum0_reg[31]_i_1_n_6 ;
  wire \sum0_reg[31]_i_1_n_7 ;
  wire \sum0_reg[31]_i_26_n_0 ;
  wire \sum0_reg[31]_i_26_n_1 ;
  wire \sum0_reg[31]_i_26_n_10 ;
  wire \sum0_reg[31]_i_26_n_11 ;
  wire \sum0_reg[31]_i_26_n_12 ;
  wire \sum0_reg[31]_i_26_n_13 ;
  wire \sum0_reg[31]_i_26_n_14 ;
  wire \sum0_reg[31]_i_26_n_15 ;
  wire \sum0_reg[31]_i_26_n_2 ;
  wire \sum0_reg[31]_i_26_n_3 ;
  wire \sum0_reg[31]_i_26_n_4 ;
  wire \sum0_reg[31]_i_26_n_5 ;
  wire \sum0_reg[31]_i_26_n_6 ;
  wire \sum0_reg[31]_i_26_n_7 ;
  wire \sum0_reg[31]_i_26_n_8 ;
  wire \sum0_reg[31]_i_26_n_9 ;
  wire \sum0_reg[31]_i_9_n_6 ;
  wire \sum0_reg[31]_i_9_n_7 ;
  wire \sum0_reg[3]_0 ;
  wire \sum0_reg[4]_0 ;
  wire \sum0_reg[5]_0 ;
  wire \sum0_reg[6]_0 ;
  wire \sum0_reg[7]_0 ;
  wire \sum0_reg[7]_i_1_n_0 ;
  wire \sum0_reg[7]_i_1_n_1 ;
  wire \sum0_reg[7]_i_1_n_2 ;
  wire \sum0_reg[7]_i_1_n_3 ;
  wire \sum0_reg[7]_i_1_n_4 ;
  wire \sum0_reg[7]_i_1_n_5 ;
  wire \sum0_reg[7]_i_1_n_6 ;
  wire \sum0_reg[7]_i_1_n_7 ;
  wire \sum0_reg[8]_0 ;
  wire \sum0_reg[9]_0 ;
  wire \sum1[15]_i_10_n_0 ;
  wire \sum1[15]_i_2_n_0 ;
  wire \sum1[15]_i_3_n_0 ;
  wire \sum1[15]_i_4_n_0 ;
  wire \sum1[15]_i_5_n_0 ;
  wire \sum1[15]_i_6_n_0 ;
  wire \sum1[15]_i_7_n_0 ;
  wire \sum1[15]_i_8_n_0 ;
  wire \sum1[15]_i_9_n_0 ;
  wire \sum1[31]_i_10_n_0 ;
  wire \sum1[31]_i_11_n_0 ;
  wire \sum1[31]_i_12_n_0 ;
  wire \sum1[31]_i_13_n_0 ;
  wire \sum1[31]_i_14_n_0 ;
  wire \sum1[31]_i_15_n_0 ;
  wire \sum1[31]_i_16_n_0 ;
  wire \sum1[31]_i_17_n_0 ;
  wire \sum1[31]_i_18_n_0 ;
  wire \sum1[31]_i_1_n_0 ;
  wire \sum1[31]_i_20_n_0 ;
  wire \sum1[31]_i_21_n_0 ;
  wire \sum1[31]_i_22_n_0 ;
  wire \sum1[31]_i_23_n_0 ;
  wire \sum1[31]_i_24_n_0 ;
  wire \sum1[31]_i_25_n_0 ;
  wire \sum1[31]_i_26_n_0 ;
  wire \sum1[31]_i_27_n_0 ;
  wire \sum1[31]_i_28_n_0 ;
  wire \sum1[31]_i_29_n_0 ;
  wire \sum1[31]_i_30_n_0 ;
  wire \sum1[31]_i_31_n_0 ;
  wire \sum1[31]_i_32_n_0 ;
  wire \sum1[31]_i_33_n_0 ;
  wire \sum1[31]_i_34_n_0 ;
  wire \sum1[31]_i_35_n_0 ;
  wire \sum1[31]_i_36_n_0 ;
  wire \sum1[31]_i_37_n_0 ;
  wire \sum1[31]_i_38_n_0 ;
  wire \sum1[31]_i_39_n_0 ;
  wire \sum1[31]_i_40_n_0 ;
  wire \sum1[31]_i_41_n_0 ;
  wire \sum1[31]_i_42_n_0 ;
  wire \sum1[31]_i_43_n_0 ;
  wire \sum1[31]_i_44_n_0 ;
  wire \sum1[31]_i_5_n_0 ;
  wire \sum1[31]_i_6_n_0 ;
  wire \sum1[31]_i_8_n_0 ;
  wire \sum1[7]_i_2_n_0 ;
  wire \sum1[7]_i_3_n_0 ;
  wire \sum1[7]_i_4_n_0 ;
  wire \sum1[7]_i_5_n_0 ;
  wire \sum1[7]_i_6_n_0 ;
  wire \sum1[7]_i_7_n_0 ;
  wire \sum1[7]_i_8_n_0 ;
  wire \sum1[7]_i_9_n_0 ;
  wire \sum1_reg[10]_0 ;
  wire \sum1_reg[15]_i_1_n_0 ;
  wire \sum1_reg[15]_i_1_n_1 ;
  wire \sum1_reg[15]_i_1_n_2 ;
  wire \sum1_reg[15]_i_1_n_3 ;
  wire \sum1_reg[15]_i_1_n_4 ;
  wire \sum1_reg[15]_i_1_n_5 ;
  wire \sum1_reg[15]_i_1_n_6 ;
  wire \sum1_reg[15]_i_1_n_7 ;
  wire [0:0]\sum1_reg[31]_0 ;
  wire \sum1_reg[31]_i_19_n_0 ;
  wire \sum1_reg[31]_i_19_n_1 ;
  wire \sum1_reg[31]_i_19_n_10 ;
  wire \sum1_reg[31]_i_19_n_11 ;
  wire \sum1_reg[31]_i_19_n_12 ;
  wire \sum1_reg[31]_i_19_n_13 ;
  wire \sum1_reg[31]_i_19_n_14 ;
  wire \sum1_reg[31]_i_19_n_15 ;
  wire \sum1_reg[31]_i_19_n_2 ;
  wire \sum1_reg[31]_i_19_n_3 ;
  wire \sum1_reg[31]_i_19_n_4 ;
  wire \sum1_reg[31]_i_19_n_5 ;
  wire \sum1_reg[31]_i_19_n_6 ;
  wire \sum1_reg[31]_i_19_n_7 ;
  wire \sum1_reg[31]_i_19_n_8 ;
  wire \sum1_reg[31]_i_19_n_9 ;
  wire \sum1_reg[31]_i_2_n_6 ;
  wire \sum1_reg[31]_i_2_n_7 ;
  wire \sum1_reg[31]_i_3_n_7 ;
  wire \sum1_reg[31]_i_4_n_0 ;
  wire \sum1_reg[31]_i_4_n_1 ;
  wire \sum1_reg[31]_i_4_n_2 ;
  wire \sum1_reg[31]_i_4_n_3 ;
  wire \sum1_reg[31]_i_4_n_4 ;
  wire \sum1_reg[31]_i_4_n_5 ;
  wire \sum1_reg[31]_i_4_n_6 ;
  wire \sum1_reg[31]_i_4_n_7 ;
  wire \sum1_reg[31]_i_7_n_0 ;
  wire \sum1_reg[31]_i_7_n_1 ;
  wire \sum1_reg[31]_i_7_n_10 ;
  wire \sum1_reg[31]_i_7_n_11 ;
  wire \sum1_reg[31]_i_7_n_12 ;
  wire \sum1_reg[31]_i_7_n_13 ;
  wire \sum1_reg[31]_i_7_n_14 ;
  wire \sum1_reg[31]_i_7_n_15 ;
  wire \sum1_reg[31]_i_7_n_2 ;
  wire \sum1_reg[31]_i_7_n_3 ;
  wire \sum1_reg[31]_i_7_n_4 ;
  wire \sum1_reg[31]_i_7_n_5 ;
  wire \sum1_reg[31]_i_7_n_6 ;
  wire \sum1_reg[31]_i_7_n_7 ;
  wire \sum1_reg[31]_i_7_n_8 ;
  wire \sum1_reg[31]_i_7_n_9 ;
  wire \sum1_reg[31]_i_9_n_0 ;
  wire \sum1_reg[31]_i_9_n_1 ;
  wire \sum1_reg[31]_i_9_n_2 ;
  wire \sum1_reg[31]_i_9_n_3 ;
  wire \sum1_reg[31]_i_9_n_4 ;
  wire \sum1_reg[31]_i_9_n_5 ;
  wire \sum1_reg[31]_i_9_n_6 ;
  wire \sum1_reg[31]_i_9_n_7 ;
  wire \sum1_reg[3]_0 ;
  wire \sum1_reg[4]_0 ;
  wire \sum1_reg[5]_0 ;
  wire \sum1_reg[6]_0 ;
  wire \sum1_reg[7]_0 ;
  wire \sum1_reg[7]_i_1_n_0 ;
  wire \sum1_reg[7]_i_1_n_1 ;
  wire \sum1_reg[7]_i_1_n_2 ;
  wire \sum1_reg[7]_i_1_n_3 ;
  wire \sum1_reg[7]_i_1_n_4 ;
  wire \sum1_reg[7]_i_1_n_5 ;
  wire \sum1_reg[7]_i_1_n_6 ;
  wire \sum1_reg[7]_i_1_n_7 ;
  wire \sum1_reg[8]_0 ;
  wire \sum1_reg[9]_0 ;
  wire [8:8]t1;
  wire \u_q0/dout1 ;
  wire \u_q1/dout1 ;
  wire v1;
  wire [0:0]v1_reg_0;
  wire [7:0]w_flat016_out;
  wire [7:0]x_flat;
  wire [7:4]\NLW_dout_reg[6]_i_2_CO_UNCONNECTED ;
  wire [7:0]\NLW_dout_reg[6]_i_2_O_UNCONNECTED ;
  wire [7:4]\NLW_dout_reg[6]_i_2__0_CO_UNCONNECTED ;
  wire [7:0]\NLW_dout_reg[6]_i_2__0_O_UNCONNECTED ;
  wire [7:0]\NLW_dout_reg[6]_i_3_O_UNCONNECTED ;
  wire [7:0]\NLW_dout_reg[6]_i_3__0_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[8].pr_reg[11]_i_18_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[8].pr_reg[11]_i_18_O_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[8].pr_reg[15]_i_12_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[8].pr_reg[15]_i_12_O_UNCONNECTED ;
  wire [7:3]\NLW_g_mul[8].pr_reg[15]_i_2_CO_UNCONNECTED ;
  wire [7:4]\NLW_g_mul[8].pr_reg[15]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_g_mul[8].pr_reg[15]_i_3_CO_UNCONNECTED ;
  wire [7:2]\NLW_g_mul[8].pr_reg[15]_i_3_O_UNCONNECTED ;
  wire [7:7]\NLW_sum0_reg[31]_i_1_CO_UNCONNECTED ;
  wire [7:1]\NLW_sum0_reg[31]_i_10_CO_UNCONNECTED ;
  wire [7:1]\NLW_sum0_reg[31]_i_10_O_UNCONNECTED ;
  wire [7:2]\NLW_sum0_reg[31]_i_9_CO_UNCONNECTED ;
  wire [7:2]\NLW_sum0_reg[31]_i_9_O_UNCONNECTED ;
  wire [2:0]\NLW_sum0_reg[7]_i_1_O_UNCONNECTED ;
  wire [7:2]\NLW_sum1_reg[31]_i_2_CO_UNCONNECTED ;
  wire [7:3]\NLW_sum1_reg[31]_i_2_O_UNCONNECTED ;
  wire [7:1]\NLW_sum1_reg[31]_i_3_CO_UNCONNECTED ;
  wire [7:1]\NLW_sum1_reg[31]_i_3_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[0]_i_1 
       (.I0(pe_s0[3]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[0]_i_1__0 
       (.I0(pe_s1[3]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[3]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair173" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[1]_i_1 
       (.I0(pe_s0[4]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[4]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair176" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[1]_i_1__0 
       (.I0(pe_s1[4]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[4]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[2]_i_1 
       (.I0(pe_s0[5]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[2]_i_1__0 
       (.I0(pe_s1[5]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair172" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[3]_i_1 
       (.I0(pe_s0[6]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[6]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair175" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[3]_i_1__0 
       (.I0(pe_s1[6]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[6]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[4]_i_1 
       (.I0(pe_s0[7]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[7]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[4]_i_1__0 
       (.I0(pe_s1[7]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[7]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair171" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[5]_i_1 
       (.I0(pe_s0[8]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[8]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair174" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[5]_i_1__0 
       (.I0(pe_s1[8]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[8]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_1 
       (.I0(pe_s0[9]),
        .I1(\u_q0/dout1 ),
        .O(\sum0_reg[9]_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_10 
       (.I0(pe_s1[13]),
        .I1(pe_s1[14]),
        .O(\dout[6]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_10__0 
       (.I0(pe_s0[25]),
        .I1(pe_s0[26]),
        .O(\dout[6]_i_10__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_11 
       (.I0(pe_s0[23]),
        .I1(pe_s0[24]),
        .O(\dout[6]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_11__0 
       (.I0(pe_s1[11]),
        .I1(pe_s1[12]),
        .O(\dout[6]_i_11__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_12 
       (.I0(pe_s0[21]),
        .I1(pe_s0[22]),
        .O(\dout[6]_i_12_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_12__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_12__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_13 
       (.I0(pe_s0[19]),
        .I1(pe_s0[20]),
        .O(\dout[6]_i_13_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_13__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_13__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_14 
       (.I0(pe_s0[17]),
        .I1(pe_s0[18]),
        .O(\dout[6]_i_14_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_14__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_14__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_15 
       (.I0(pe_s0[15]),
        .I1(pe_s0[16]),
        .O(\dout[6]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_15__0 
       (.I0(pe_s1[17]),
        .I1(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_15__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_16 
       (.I0(pe_s0[13]),
        .I1(pe_s0[14]),
        .O(\dout[6]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_16__0 
       (.I0(pe_s1[15]),
        .I1(pe_s1[16]),
        .O(\dout[6]_i_16__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_17 
       (.I0(pe_s0[11]),
        .I1(pe_s0[12]),
        .O(\dout[6]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_17__0 
       (.I0(pe_s1[13]),
        .I1(pe_s1[14]),
        .O(\dout[6]_i_17__0_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_18 
       (.I0(pe_s0[23]),
        .I1(pe_s0[24]),
        .O(\dout[6]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_18__0 
       (.I0(pe_s1[11]),
        .I1(pe_s1[12]),
        .O(\dout[6]_i_18__0_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_19 
       (.I0(pe_s0[21]),
        .I1(pe_s0[22]),
        .O(\dout[6]_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \dout[6]_i_19__0 
       (.I0(pe_s1[9]),
        .I1(pe_s1[10]),
        .O(\dout[6]_i_19__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_1__0 
       (.I0(pe_s1[9]),
        .I1(\u_q1/dout1 ),
        .O(\sum1_reg[9]_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_20 
       (.I0(pe_s0[19]),
        .I1(pe_s0[20]),
        .O(\dout[6]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_21 
       (.I0(pe_s0[17]),
        .I1(pe_s0[18]),
        .O(\dout[6]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_22 
       (.I0(pe_s0[15]),
        .I1(pe_s0[16]),
        .O(\dout[6]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_23 
       (.I0(pe_s0[13]),
        .I1(pe_s0[14]),
        .O(\dout[6]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_24 
       (.I0(pe_s0[11]),
        .I1(pe_s0[12]),
        .O(\dout[6]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \dout[6]_i_25 
       (.I0(pe_s0[9]),
        .I1(pe_s0[10]),
        .O(\dout[6]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_4 
       (.I0(pe_s0[29]),
        .I1(pe_s0[30]),
        .O(\dout[6]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_4__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_4__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_5 
       (.I0(pe_s0[27]),
        .I1(pe_s0[28]),
        .O(\dout[6]_i_5_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_5__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_5__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_6 
       (.I0(pe_s0[25]),
        .I1(pe_s0[26]),
        .O(\dout[6]_i_6_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_6__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_6__0_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_7 
       (.I0(Q),
        .O(\dout[6]_i_7_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \dout[6]_i_7__0 
       (.I0(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_7__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_8 
       (.I0(pe_s1[17]),
        .I1(\sum1_reg[31]_0 ),
        .O(\dout[6]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_8__0 
       (.I0(pe_s0[29]),
        .I1(pe_s0[30]),
        .O(\dout[6]_i_8__0_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \dout[6]_i_9 
       (.I0(pe_s1[15]),
        .I1(pe_s1[16]),
        .O(\dout[6]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \dout[6]_i_9__0 
       (.I0(pe_s0[27]),
        .I1(pe_s0[28]),
        .O(\dout[6]_i_9__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair169" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \dout[7]_i_1 
       (.I0(pe_s0[10]),
        .I1(Q),
        .I2(\u_q0/dout1 ),
        .O(\sum0_reg[10]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair170" *) 
  LUT3 #(
    .INIT(8'h02)) 
    \dout[7]_i_1__0 
       (.I0(pe_s1[10]),
        .I1(\sum1_reg[31]_0 ),
        .I2(\u_q1/dout1 ),
        .O(\sum1_reg[10]_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \dout_reg[6]_i_2 
       (.CI(\dout_reg[6]_i_3_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_dout_reg[6]_i_2_CO_UNCONNECTED [7:4],\u_q0/dout1 ,\dout_reg[6]_i_2_n_5 ,\dout_reg[6]_i_2_n_6 ,\dout_reg[6]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\dout[6]_i_4_n_0 ,\dout[6]_i_5_n_0 ,\dout[6]_i_6_n_0 }),
        .O(\NLW_dout_reg[6]_i_2_O_UNCONNECTED [7:0]),
        .S({1'b0,1'b0,1'b0,1'b0,\dout[6]_i_7_n_0 ,\dout[6]_i_8__0_n_0 ,\dout[6]_i_9__0_n_0 ,\dout[6]_i_10__0_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \dout_reg[6]_i_2__0 
       (.CI(\dout_reg[6]_i_3__0_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_dout_reg[6]_i_2__0_CO_UNCONNECTED [7:4],\u_q1/dout1 ,\dout_reg[6]_i_2__0_n_5 ,\dout_reg[6]_i_2__0_n_6 ,\dout_reg[6]_i_2__0_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\sum1_reg[31]_0 ,\sum1_reg[31]_0 ,\sum1_reg[31]_0 }),
        .O(\NLW_dout_reg[6]_i_2__0_O_UNCONNECTED [7:0]),
        .S({1'b0,1'b0,1'b0,1'b0,\dout[6]_i_4__0_n_0 ,\dout[6]_i_5__0_n_0 ,\dout[6]_i_6__0_n_0 ,\dout[6]_i_7__0_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \dout_reg[6]_i_3 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\dout_reg[6]_i_3_n_0 ,\dout_reg[6]_i_3_n_1 ,\dout_reg[6]_i_3_n_2 ,\dout_reg[6]_i_3_n_3 ,\dout_reg[6]_i_3_n_4 ,\dout_reg[6]_i_3_n_5 ,\dout_reg[6]_i_3_n_6 ,\dout_reg[6]_i_3_n_7 }),
        .DI({\dout[6]_i_11_n_0 ,\dout[6]_i_12_n_0 ,\dout[6]_i_13_n_0 ,\dout[6]_i_14_n_0 ,\dout[6]_i_15_n_0 ,\dout[6]_i_16_n_0 ,\dout[6]_i_17_n_0 ,pe_s0[10]}),
        .O(\NLW_dout_reg[6]_i_3_O_UNCONNECTED [7:0]),
        .S({\dout[6]_i_18_n_0 ,\dout[6]_i_19_n_0 ,\dout[6]_i_20_n_0 ,\dout[6]_i_21_n_0 ,\dout[6]_i_22_n_0 ,\dout[6]_i_23_n_0 ,\dout[6]_i_24_n_0 ,\dout[6]_i_25_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \dout_reg[6]_i_3__0 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\dout_reg[6]_i_3__0_n_0 ,\dout_reg[6]_i_3__0_n_1 ,\dout_reg[6]_i_3__0_n_2 ,\dout_reg[6]_i_3__0_n_3 ,\dout_reg[6]_i_3__0_n_4 ,\dout_reg[6]_i_3__0_n_5 ,\dout_reg[6]_i_3__0_n_6 ,\dout_reg[6]_i_3__0_n_7 }),
        .DI({\sum1_reg[31]_0 ,\sum1_reg[31]_0 ,\sum1_reg[31]_0 ,\dout[6]_i_8_n_0 ,\dout[6]_i_9_n_0 ,\dout[6]_i_10_n_0 ,\dout[6]_i_11__0_n_0 ,pe_s1[10]}),
        .O(\NLW_dout_reg[6]_i_3__0_O_UNCONNECTED [7:0]),
        .S({\dout[6]_i_12__0_n_0 ,\dout[6]_i_13__0_n_0 ,\dout[6]_i_14__0_n_0 ,\dout[6]_i_15__0_n_0 ,\dout[6]_i_16__0_n_0 ,\dout[6]_i_17__0_n_0 ,\dout[6]_i_18__0_n_0 ,\dout[6]_i_19__0_n_0 }));
  FDRE \g_mul[0].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [0]),
        .Q(\g_mul[0].pr [0]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [10]),
        .Q(\g_mul[0].pr [10]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [11]),
        .Q(\g_mul[0].pr [11]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [12]),
        .Q(\g_mul[0].pr [12]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [13]),
        .Q(\g_mul[0].pr [13]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [14]),
        .Q(\g_mul[0].pr [14]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [15]),
        .Q(\g_mul[0].pr [15]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [1]),
        .Q(\g_mul[0].pr [1]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [2]),
        .Q(\g_mul[0].pr [2]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [3]),
        .Q(\g_mul[0].pr [3]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [4]),
        .Q(\g_mul[0].pr [4]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [5]),
        .Q(\g_mul[0].pr [5]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [6]),
        .Q(\g_mul[0].pr [6]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [7]),
        .Q(\g_mul[0].pr [7]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [8]),
        .Q(\g_mul[0].pr [8]),
        .R(1'b0));
  FDRE \g_mul[0].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[0].pr_reg[15]_0 [9]),
        .Q(\g_mul[0].pr [9]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [0]),
        .Q(\g_mul[1].pr [0]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [10]),
        .Q(\g_mul[1].pr [10]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [11]),
        .Q(\g_mul[1].pr [11]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [12]),
        .Q(\g_mul[1].pr [12]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [13]),
        .Q(\g_mul[1].pr [13]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [14]),
        .Q(\g_mul[1].pr [14]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [15]),
        .Q(\g_mul[1].pr [15]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [1]),
        .Q(\g_mul[1].pr [1]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [2]),
        .Q(\g_mul[1].pr [2]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [3]),
        .Q(\g_mul[1].pr [3]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [4]),
        .Q(\g_mul[1].pr [4]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [5]),
        .Q(\g_mul[1].pr [5]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [6]),
        .Q(\g_mul[1].pr [6]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [7]),
        .Q(\g_mul[1].pr [7]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [8]),
        .Q(\g_mul[1].pr [8]),
        .R(1'b0));
  FDRE \g_mul[1].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[1].pr_reg[15]_0 [9]),
        .Q(\g_mul[1].pr [9]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [0]),
        .Q(\g_mul[2].pr [0]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [10]),
        .Q(\g_mul[2].pr [10]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [11]),
        .Q(\g_mul[2].pr [11]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [12]),
        .Q(\g_mul[2].pr [12]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [13]),
        .Q(\g_mul[2].pr [13]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [14]),
        .Q(\g_mul[2].pr [14]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [15]),
        .Q(\g_mul[2].pr [15]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [1]),
        .Q(\g_mul[2].pr [1]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [2]),
        .Q(\g_mul[2].pr [2]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [3]),
        .Q(\g_mul[2].pr [3]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [4]),
        .Q(\g_mul[2].pr [4]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [5]),
        .Q(\g_mul[2].pr [5]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [6]),
        .Q(\g_mul[2].pr [6]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [7]),
        .Q(\g_mul[2].pr [7]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [8]),
        .Q(\g_mul[2].pr [8]),
        .R(1'b0));
  FDRE \g_mul[2].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[2].pr_reg[15]_0 [9]),
        .Q(\g_mul[2].pr [9]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [0]),
        .Q(\g_mul[3].pr [0]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [10]),
        .Q(\g_mul[3].pr [10]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [11]),
        .Q(\g_mul[3].pr [11]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [12]),
        .Q(\g_mul[3].pr [12]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [13]),
        .Q(\g_mul[3].pr [13]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [14]),
        .Q(\g_mul[3].pr [14]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [15]),
        .Q(\g_mul[3].pr [15]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [1]),
        .Q(\g_mul[3].pr [1]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [2]),
        .Q(\g_mul[3].pr [2]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [3]),
        .Q(\g_mul[3].pr [3]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [4]),
        .Q(\g_mul[3].pr [4]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [5]),
        .Q(\g_mul[3].pr [5]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [6]),
        .Q(\g_mul[3].pr [6]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [7]),
        .Q(\g_mul[3].pr [7]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [8]),
        .Q(\g_mul[3].pr [8]),
        .R(1'b0));
  FDRE \g_mul[3].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[3].pr_reg[15]_0 [9]),
        .Q(\g_mul[3].pr [9]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[0]),
        .Q(\g_mul[4].pr [0]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[10]),
        .Q(\g_mul[4].pr [10]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[11]),
        .Q(\g_mul[4].pr [11]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[12]),
        .Q(\g_mul[4].pr [12]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[13]),
        .Q(\g_mul[4].pr [13]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[14]),
        .Q(\g_mul[4].pr [14]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[15]),
        .Q(\g_mul[4].pr [15]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[1]),
        .Q(\g_mul[4].pr [1]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[2]),
        .Q(\g_mul[4].pr [2]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[3]),
        .Q(\g_mul[4].pr [3]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[4]),
        .Q(\g_mul[4].pr [4]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[5]),
        .Q(\g_mul[4].pr [5]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[6]),
        .Q(\g_mul[4].pr [6]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[7]),
        .Q(\g_mul[4].pr [7]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[8]),
        .Q(\g_mul[4].pr [8]),
        .R(1'b0));
  FDRE \g_mul[4].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(D[9]),
        .Q(\g_mul[4].pr [9]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [0]),
        .Q(\g_mul[5].pr [0]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [10]),
        .Q(\g_mul[5].pr [10]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [11]),
        .Q(\g_mul[5].pr [11]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [12]),
        .Q(\g_mul[5].pr [12]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [13]),
        .Q(\g_mul[5].pr [13]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [14]),
        .Q(\g_mul[5].pr [14]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [15]),
        .Q(\g_mul[5].pr [15]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [1]),
        .Q(\g_mul[5].pr [1]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [2]),
        .Q(\g_mul[5].pr [2]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [3]),
        .Q(\g_mul[5].pr [3]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [4]),
        .Q(\g_mul[5].pr [4]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [5]),
        .Q(\g_mul[5].pr [5]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [6]),
        .Q(\g_mul[5].pr [6]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [7]),
        .Q(\g_mul[5].pr [7]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [8]),
        .Q(\g_mul[5].pr [8]),
        .R(1'b0));
  FDRE \g_mul[5].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[5].pr_reg[15]_0 [9]),
        .Q(\g_mul[5].pr [9]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [0]),
        .Q(\g_mul[6].pr [0]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [10]),
        .Q(\g_mul[6].pr [10]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [11]),
        .Q(\g_mul[6].pr [11]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [12]),
        .Q(\g_mul[6].pr [12]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [13]),
        .Q(\g_mul[6].pr [13]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [14]),
        .Q(\g_mul[6].pr [14]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [15]),
        .Q(\g_mul[6].pr [15]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [1]),
        .Q(\g_mul[6].pr [1]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [2]),
        .Q(\g_mul[6].pr [2]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [3]),
        .Q(\g_mul[6].pr [3]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [4]),
        .Q(\g_mul[6].pr [4]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [5]),
        .Q(\g_mul[6].pr [5]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [6]),
        .Q(\g_mul[6].pr [6]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [7]),
        .Q(\g_mul[6].pr [7]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [8]),
        .Q(\g_mul[6].pr [8]),
        .R(1'b0));
  FDRE \g_mul[6].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[6].pr_reg[15]_0 [9]),
        .Q(\g_mul[6].pr [9]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [0]),
        .Q(\g_mul[7].pr [0]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [10]),
        .Q(\g_mul[7].pr [10]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [11]),
        .Q(\g_mul[7].pr [11]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [12]),
        .Q(\g_mul[7].pr [12]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [13]),
        .Q(\g_mul[7].pr [13]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [14]),
        .Q(\g_mul[7].pr [14]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [15]),
        .Q(\g_mul[7].pr [15]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [1]),
        .Q(\g_mul[7].pr [1]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [2]),
        .Q(\g_mul[7].pr [2]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [3]),
        .Q(\g_mul[7].pr [3]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [4]),
        .Q(\g_mul[7].pr [4]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [5]),
        .Q(\g_mul[7].pr [5]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [6]),
        .Q(\g_mul[7].pr [6]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [7]),
        .Q(\g_mul[7].pr [7]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [8]),
        .Q(\g_mul[7].pr [8]),
        .R(1'b0));
  FDRE \g_mul[7].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[7].pr_reg[15]_0 [9]),
        .Q(\g_mul[7].pr [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \g_mul[8].pr[11]_i_10 
       (.I0(\g_mul[8].pr_reg[11]_i_18_n_6 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[8].pr_reg[15]_i_9_n_11 ),
        .I3(\g_mul[8].pr[15]_i_27 [0]),
        .I4(O[0]),
        .O(\g_mul[8].pr[11]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[8].pr[11]_i_11 
       (.I0(\g_mul[8].pr[11]_i_3_n_0 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[8].pr_reg[15]_i_9_n_11 ),
        .I3(\g_mul[8].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[8].pr[11]_i_11_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[8].pr[11]_i_12 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_12 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[8].pr_reg[11]_i_18_n_14 ),
        .I3(\g_mul[8].pr[11]_i_4_n_0 ),
        .O(\g_mul[8].pr[11]_i_12_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[8].pr[11]_i_13 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_13 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[8].pr_reg[11]_i_18_n_15 ),
        .I3(\g_mul[8].pr[11]_i_5_n_0 ),
        .O(\g_mul[8].pr[11]_i_13_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[8].pr[11]_i_14 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_14 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[8].pr_reg[2]_i_1_n_8 ),
        .I3(\g_mul[8].pr[11]_i_6_n_0 ),
        .O(\g_mul[8].pr[11]_i_14_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \g_mul[8].pr[11]_i_15 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_15 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[8].pr_reg[2]_i_1_n_9 ),
        .I3(\g_mul[8].pr[11]_i_7_n_0 ),
        .O(\g_mul[8].pr[11]_i_15_n_0 ));
  (* HLUTNM = "lutpair38" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \g_mul[8].pr[11]_i_16 
       (.I0(\g_mul[8].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[8].pr_reg[2]_i_1_n_10 ),
        .I2(\g_mul[8].pr_reg[2]_i_1_n_11 ),
        .I3(\g_mul[8].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[8].pr[11]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \g_mul[8].pr[11]_i_17 
       (.I0(\g_mul[8].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_15 ),
        .I2(\g_mul[8].pr_reg[3]_i_2_n_14 ),
        .I3(\g_mul[8].pr_reg[2]_i_1_n_11 ),
        .O(\g_mul[8].pr[11]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[8].pr[11]_i_2 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_11 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_8 ),
        .I2(\g_mul[8].pr_reg[11]_i_18_n_6 ),
        .O(\g_mul[8].pr[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[8].pr[11]_i_20 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I1(x_flat[5]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I3(x_flat[6]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .I5(x_flat[7]),
        .O(\g_mul[8].pr[11]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'hFF2FFF5F)) 
    \g_mul[8].pr[11]_i_21 
       (.I0(x_flat[6]),
        .I1(w_flat016_out[1]),
        .I2(w_flat016_out[2]),
        .I3(mode_sel),
        .I4(x_flat[7]),
        .O(\g_mul[8].pr[11]_i_21_n_0 ));
  (* HLUTNM = "lutpair3" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[8].pr[11]_i_3 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_12 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_9 ),
        .I2(\g_mul[8].pr_reg[11]_i_18_n_14 ),
        .O(\g_mul[8].pr[11]_i_3_n_0 ));
  (* HLUTNM = "lutpair2" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[8].pr[11]_i_4 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_13 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_10 ),
        .I2(\g_mul[8].pr_reg[11]_i_18_n_15 ),
        .O(\g_mul[8].pr[11]_i_4_n_0 ));
  (* HLUTNM = "lutpair1" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[8].pr[11]_i_5 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_14 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_11 ),
        .I2(\g_mul[8].pr_reg[2]_i_1_n_8 ),
        .O(\g_mul[8].pr[11]_i_5_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \g_mul[8].pr[11]_i_6 
       (.I0(\g_mul[8].pr_reg[15]_i_9_n_15 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_12 ),
        .I2(\g_mul[8].pr_reg[2]_i_1_n_9 ),
        .O(\g_mul[8].pr[11]_i_6_n_0 ));
  (* HLUTNM = "lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[8].pr[11]_i_7 
       (.I0(\g_mul[8].pr_reg[3]_i_2_n_13 ),
        .I1(\g_mul[8].pr_reg[2]_i_1_n_10 ),
        .O(\g_mul[8].pr[11]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[8].pr[11]_i_8 
       (.I0(\g_mul[8].pr_reg[2]_i_1_n_11 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_14 ),
        .O(\g_mul[8].pr[11]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[8].pr[11]_i_9 
       (.I0(\g_mul[8].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[8].pr[11]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hFF07FF77)) 
    \g_mul[8].pr[15]_i_10 
       (.I0(w_flat016_out[7]),
        .I1(x_flat[6]),
        .I2(w_flat016_out[6]),
        .I3(mode_sel),
        .I4(x_flat[7]),
        .O(\g_mul[8].pr[15]_i_10_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \g_mul[8].pr[15]_i_17 
       (.I0(x_flat[1]),
        .I1(mode_sel),
        .I2(w_flat016_out[7]),
        .O(\g_mul[8].pr[15]_i_17_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[15]_i_18 
       (.I0(w_flat016_out[7]),
        .I1(mode_sel),
        .I2(x_flat[1]),
        .O(\g_mul[8].pr[15]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'hDF)) 
    \g_mul[8].pr[15]_i_19 
       (.I0(x_flat[0]),
        .I1(mode_sel),
        .I2(w_flat016_out[7]),
        .O(\g_mul[8].pr[15]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0703080C0C000C00)) 
    \g_mul[8].pr[15]_i_20 
       (.I0(x_flat[5]),
        .I1(x_flat[6]),
        .I2(mode_sel),
        .I3(w_flat016_out[7]),
        .I4(x_flat[7]),
        .I5(w_flat016_out[6]),
        .O(\g_mul[8].pr[15]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'h8000F888F888F888)) 
    \g_mul[8].pr[15]_i_29 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I1(x_flat[5]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I3(x_flat[6]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .I5(x_flat[7]),
        .O(\g_mul[8].pr[15]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'hFF2FFF5F)) 
    \g_mul[8].pr[15]_i_30 
       (.I0(x_flat[6]),
        .I1(w_flat016_out[4]),
        .I2(w_flat016_out[5]),
        .I3(mode_sel),
        .I4(x_flat[7]),
        .O(\g_mul[8].pr[15]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[8].pr[15]_i_4 
       (.I0(O[1]),
        .I1(\g_mul[8].pr[15]_i_27 [1]),
        .O(\g_mul[8].pr[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \g_mul[8].pr[15]_i_5 
       (.I0(O[0]),
        .I1(\g_mul[8].pr[15]_i_27 [0]),
        .O(\g_mul[8].pr[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[2]_i_2 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I1(x_flat[4]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I3(x_flat[5]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .I5(x_flat[6]),
        .O(\g_mul[8].pr[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_27 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[2]),
        .O(\g_mul[8].pr[2]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_29 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[0]),
        .O(\dl1_reg[0][5]_2 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[2]_i_3 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I1(x_flat[3]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I3(x_flat[4]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .I5(x_flat[5]),
        .O(\g_mul[8].pr[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_30 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[1]),
        .O(\dl1_reg[0][4]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_31 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[2]),
        .O(\dl1_reg[0][3]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair165" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_32 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[1]),
        .O(\dl1_reg[0][5]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_33 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[2]),
        .O(\dl1_reg[0][4]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_34 
       (.I0(\g_mul[8].pr[2]_i_10 ),
        .I1(\g_mul[8].pr[2]_i_10_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[0]),
        .O(\dl1_reg[0][6]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair166" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_35 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[0]),
        .O(\dl1_reg[0][4]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_36 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[1]),
        .O(\dl1_reg[0][3]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_37 
       (.I0(\g_mul[8].pr[2]_i_12_1 ),
        .I1(\g_mul[8].pr[2]_i_12_2 ),
        .I2(mode_sel),
        .I3(w_flat016_out[2]),
        .O(\dl1_reg[0][2]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair167" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_38 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[0]),
        .O(\dl1_reg[0][3]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair164" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_39 
       (.I0(\g_mul[8].pr[2]_i_12_1 ),
        .I1(\g_mul[8].pr[2]_i_12_2 ),
        .I2(mode_sel),
        .I3(w_flat016_out[1]),
        .O(\dl1_reg[0][2]_2 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[2]_i_4 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I1(x_flat[2]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I3(x_flat[3]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .I5(x_flat[4]),
        .O(\g_mul[8].pr[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[2]_i_40 
       (.I0(\g_mul[8].pr[2]_i_12_3 ),
        .I1(\g_mul[8].pr[2]_i_12_4 ),
        .I2(mode_sel),
        .I3(w_flat016_out[2]),
        .O(\dl1_reg[0][1]_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[2]_i_5 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I1(x_flat[1]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I3(x_flat[2]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .I5(x_flat[3]),
        .O(\g_mul[8].pr[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[8].pr[2]_i_6 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I1(x_flat[2]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [2]),
        .I3(x_flat[1]),
        .I4(x_flat[3]),
        .I5(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .O(\g_mul[8].pr[2]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00780088)) 
    \g_mul[8].pr[2]_i_7 
       (.I0(w_flat016_out[1]),
        .I1(x_flat[1]),
        .I2(w_flat016_out[2]),
        .I3(mode_sel),
        .I4(x_flat[0]),
        .O(\g_mul[8].pr[2]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[2]_i_8 
       (.I0(w_flat016_out[0]),
        .I1(mode_sel),
        .I2(x_flat[1]),
        .O(\g_mul[8].pr[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[8].pr[2]_i_9 
       (.I0(\g_mul[8].pr[2]_i_2_n_0 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_0 [1]),
        .I2(x_flat[6]),
        .I3(\g_mul[8].pr[2]_i_27_n_0 ),
        .I4(x_flat[7]),
        .I5(\g_mul[8].pr_reg[3]_i_2_0 [0]),
        .O(\g_mul[8].pr[2]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \g_mul[8].pr[3]_i_1 
       (.I0(\g_mul[8].pr_reg[2]_i_1_n_12 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_n_15 ),
        .O(\g_mul[8].pm [3]));
  LUT6 #(
    .INIT(64'h6A95956A956A956A)) 
    \g_mul[8].pr[3]_i_10 
       (.I0(\g_mul[8].pr[3]_i_3_n_0 ),
        .I1(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I2(x_flat[6]),
        .I3(\g_mul[8].pr[3]_i_21_n_0 ),
        .I4(x_flat[7]),
        .I5(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .O(\g_mul[8].pr[3]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_21 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[5]),
        .O(\g_mul[8].pr[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair161" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_22 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[3]),
        .O(\dl1_reg[0][5]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_23 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[4]),
        .O(\dl1_reg[0][4]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_24 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[5]),
        .O(\dl1_reg[0][3] ));
  (* SOFT_HLUTNM = "soft_lutpair155" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_25 
       (.I0(\g_mul[8].pr[2]_i_11 ),
        .I1(\g_mul[8].pr[2]_i_11_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[4]),
        .O(\dl1_reg[0][5] ));
  (* SOFT_HLUTNM = "soft_lutpair156" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_26 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[5]),
        .O(\dl1_reg[0][4] ));
  (* SOFT_HLUTNM = "soft_lutpair160" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_27 
       (.I0(\g_mul[8].pr[2]_i_10 ),
        .I1(\g_mul[8].pr[2]_i_10_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[3]),
        .O(\dl1_reg[0][6] ));
  (* SOFT_HLUTNM = "soft_lutpair162" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_28 
       (.I0(\g_mul[8].pr[2]_i_12 ),
        .I1(\g_mul[8].pr[2]_i_12_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[3]),
        .O(\dl1_reg[0][4]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair157" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_29 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[4]),
        .O(\dl1_reg[0][3]_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[3]_i_3 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I1(x_flat[4]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I3(x_flat[5]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .I5(x_flat[6]),
        .O(\g_mul[8].pr[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_30 
       (.I0(\g_mul[8].pr[2]_i_12_1 ),
        .I1(\g_mul[8].pr[2]_i_12_2 ),
        .I2(mode_sel),
        .I3(w_flat016_out[5]),
        .O(\dl1_reg[0][2] ));
  (* SOFT_HLUTNM = "soft_lutpair163" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_31 
       (.I0(\g_mul[8].pr[2]_i_13 ),
        .I1(\g_mul[8].pr[2]_i_13_0 ),
        .I2(mode_sel),
        .I3(w_flat016_out[3]),
        .O(\dl1_reg[0][3]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair158" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_32 
       (.I0(\g_mul[8].pr[2]_i_12_1 ),
        .I1(\g_mul[8].pr[2]_i_12_2 ),
        .I2(mode_sel),
        .I3(w_flat016_out[4]),
        .O(\dl1_reg[0][2]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair159" *) 
  LUT4 #(
    .INIT(16'hF1FF)) 
    \g_mul[8].pr[3]_i_33 
       (.I0(\g_mul[8].pr[2]_i_12_3 ),
        .I1(\g_mul[8].pr[2]_i_12_4 ),
        .I2(mode_sel),
        .I3(w_flat016_out[5]),
        .O(\dl1_reg[0][1] ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[3]_i_4 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I1(x_flat[3]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I3(x_flat[4]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .I5(x_flat[5]),
        .O(\g_mul[8].pr[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[3]_i_5 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I1(x_flat[2]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I3(x_flat[3]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .I5(x_flat[4]),
        .O(\g_mul[8].pr[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    \g_mul[8].pr[3]_i_6 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I1(x_flat[1]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I3(x_flat[2]),
        .I4(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .I5(x_flat[3]),
        .O(\g_mul[8].pr[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[8].pr[3]_i_7 
       (.I0(\g_mul[8].pr_reg[3]_i_2_0 [4]),
        .I1(x_flat[2]),
        .I2(\g_mul[8].pr_reg[3]_i_2_0 [5]),
        .I3(x_flat[1]),
        .I4(x_flat[3]),
        .I5(\g_mul[8].pr_reg[3]_i_2_0 [3]),
        .O(\g_mul[8].pr[3]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h00780088)) 
    \g_mul[8].pr[3]_i_8 
       (.I0(w_flat016_out[4]),
        .I1(x_flat[1]),
        .I2(w_flat016_out[5]),
        .I3(mode_sel),
        .I4(x_flat[0]),
        .O(\g_mul[8].pr[3]_i_8_n_0 ));
  LUT3 #(
    .INIT(8'h20)) 
    \g_mul[8].pr[3]_i_9 
       (.I0(w_flat016_out[3]),
        .I1(mode_sel),
        .I2(x_flat[1]),
        .O(\g_mul[8].pr[3]_i_9_n_0 ));
  FDRE \g_mul[8].pr_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [0]),
        .Q(\g_mul[8].pr [0]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [10]),
        .Q(\g_mul[8].pr [10]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [11]),
        .Q(\g_mul[8].pr [11]),
        .R(mode_sel));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[11]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[8].pr_reg[11]_i_1_n_0 ,\g_mul[8].pr_reg[11]_i_1_n_1 ,\g_mul[8].pr_reg[11]_i_1_n_2 ,\g_mul[8].pr_reg[11]_i_1_n_3 ,\g_mul[8].pr_reg[11]_i_1_n_4 ,\g_mul[8].pr_reg[11]_i_1_n_5 ,\g_mul[8].pr_reg[11]_i_1_n_6 ,\g_mul[8].pr_reg[11]_i_1_n_7 }),
        .DI({\g_mul[8].pr[11]_i_2_n_0 ,\g_mul[8].pr[11]_i_3_n_0 ,\g_mul[8].pr[11]_i_4_n_0 ,\g_mul[8].pr[11]_i_5_n_0 ,\g_mul[8].pr[11]_i_6_n_0 ,\g_mul[8].pr[11]_i_7_n_0 ,\g_mul[8].pr[11]_i_8_n_0 ,\g_mul[8].pr[11]_i_9_n_0 }),
        .O(\g_mul[8].pm [11:4]),
        .S({\g_mul[8].pr[11]_i_10_n_0 ,\g_mul[8].pr[11]_i_11_n_0 ,\g_mul[8].pr[11]_i_12_n_0 ,\g_mul[8].pr[11]_i_13_n_0 ,\g_mul[8].pr[11]_i_14_n_0 ,\g_mul[8].pr[11]_i_15_n_0 ,\g_mul[8].pr[11]_i_16_n_0 ,\g_mul[8].pr[11]_i_17_n_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[11]_i_18 
       (.CI(\g_mul[8].pr_reg[2]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[8].pr_reg[11]_i_18_CO_UNCONNECTED [7:2],\g_mul[8].pr_reg[11]_i_18_n_6 ,\g_mul[8].pr_reg[11]_i_18_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[11]_i_4_0 ,\g_mul[8].pr[11]_i_20_n_0 }),
        .O({\NLW_g_mul[8].pr_reg[11]_i_18_O_UNCONNECTED [7:2],\g_mul[8].pr_reg[11]_i_18_n_14 ,\g_mul[8].pr_reg[11]_i_18_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[11]_i_21_n_0 ,\g_mul[8].pr[11]_i_4_1 }));
  FDRE \g_mul[8].pr_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [12]),
        .Q(\g_mul[8].pr [12]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [13]),
        .Q(\g_mul[8].pr [13]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [14]),
        .Q(\g_mul[8].pr [14]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [15]),
        .Q(\g_mul[8].pr [15]),
        .R(mode_sel));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[15]_i_12 
       (.CI(\g_mul[8].pr_reg[3]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[8].pr_reg[15]_i_12_CO_UNCONNECTED [7:2],CO,\g_mul[8].pr_reg[15]_i_12_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[15]_i_8 ,\g_mul[8].pr[15]_i_29_n_0 }),
        .O({\NLW_g_mul[8].pr_reg[15]_i_12_O_UNCONNECTED [7:2],O}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[15]_i_30_n_0 ,\g_mul[8].pr[15]_i_8_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[15]_i_2 
       (.CI(\g_mul[8].pr_reg[11]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[8].pr_reg[15]_i_2_CO_UNCONNECTED [7:3],\g_mul[8].pr_reg[15]_i_2_n_5 ,\g_mul[8].pr_reg[15]_i_2_n_6 ,\g_mul[8].pr_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[15]_i_11 ,\g_mul[8].pr[15]_i_4_n_0 ,\g_mul[8].pr[15]_i_5_n_0 }),
        .O({\NLW_g_mul[8].pr_reg[15]_i_2_O_UNCONNECTED [7:4],\g_mul[8].pm [15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr_reg[15]_i_3_n_14 ,\g_mul[8].pr_reg[15]_0 }));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[15]_i_3 
       (.CI(\g_mul[8].pr_reg[15]_i_9_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_g_mul[8].pr_reg[15]_i_3_CO_UNCONNECTED [7:1],\g_mul[8].pr_reg[15]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\g_mul[8].pr[15]_i_10_n_0 }),
        .O({\NLW_g_mul[8].pr_reg[15]_i_3_O_UNCONNECTED [7:2],\g_mul[8].pr_reg[15]_i_3_n_14 ,\g_mul[8].pr[15]_i_11 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,S}));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[15]_i_9 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[8].pr_reg[15]_i_9_n_0 ,\g_mul[8].pr_reg[15]_i_9_n_1 ,\g_mul[8].pr_reg[15]_i_9_n_2 ,\g_mul[8].pr_reg[15]_i_9_n_3 ,\g_mul[8].pr_reg[15]_i_9_n_4 ,\g_mul[8].pr_reg[15]_i_9_n_5 ,\g_mul[8].pr_reg[15]_i_9_n_6 ,\g_mul[8].pr_reg[15]_i_9_n_7 }),
        .DI({DI,\g_mul[8].pr[15]_i_17_n_0 ,\g_mul[8].pr[15]_i_18_n_0 ,\g_mul[8].pr[15]_i_19_n_0 ,1'b0}),
        .O({\g_mul[8].pr[15]_i_27 ,\g_mul[8].pr_reg[15]_i_9_n_11 ,\g_mul[8].pr_reg[15]_i_9_n_12 ,\g_mul[8].pr_reg[15]_i_9_n_13 ,\g_mul[8].pr_reg[15]_i_9_n_14 ,\g_mul[8].pr_reg[15]_i_9_n_15 }),
        .S({\g_mul[8].pr[15]_i_20_n_0 ,\g_mul[8].pr[11]_i_6_0 }));
  FDRE \g_mul[8].pr_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [1]),
        .Q(\g_mul[8].pr [1]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [2]),
        .Q(\g_mul[8].pr [2]),
        .R(mode_sel));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[2]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[8].pr_reg[2]_i_1_n_0 ,\g_mul[8].pr_reg[2]_i_1_n_1 ,\g_mul[8].pr_reg[2]_i_1_n_2 ,\g_mul[8].pr_reg[2]_i_1_n_3 ,\g_mul[8].pr_reg[2]_i_1_n_4 ,\g_mul[8].pr_reg[2]_i_1_n_5 ,\g_mul[8].pr_reg[2]_i_1_n_6 ,\g_mul[8].pr_reg[2]_i_1_n_7 }),
        .DI({\g_mul[8].pr[2]_i_2_n_0 ,\g_mul[8].pr[2]_i_3_n_0 ,\g_mul[8].pr[2]_i_4_n_0 ,\g_mul[8].pr[2]_i_5_n_0 ,\g_mul[8].pr[2]_i_6_n_0 ,\g_mul[8].pr[2]_i_7_n_0 ,\g_mul[8].pr[2]_i_8_n_0 ,1'b0}),
        .O({\g_mul[8].pr_reg[2]_i_1_n_8 ,\g_mul[8].pr_reg[2]_i_1_n_9 ,\g_mul[8].pr_reg[2]_i_1_n_10 ,\g_mul[8].pr_reg[2]_i_1_n_11 ,\g_mul[8].pr_reg[2]_i_1_n_12 ,\g_mul[8].pm [2:0]}),
        .S({\g_mul[8].pr[2]_i_9_n_0 ,\g_mul[8].pr_reg[2]_0 }));
  FDRE \g_mul[8].pr_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [3]),
        .Q(\g_mul[8].pr [3]),
        .R(mode_sel));
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-9 {cell *THIS*} {string 8x8}}" *) 
  CARRY8 \g_mul[8].pr_reg[3]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\g_mul[8].pr_reg[3]_i_2_n_0 ,\g_mul[8].pr_reg[3]_i_2_n_1 ,\g_mul[8].pr_reg[3]_i_2_n_2 ,\g_mul[8].pr_reg[3]_i_2_n_3 ,\g_mul[8].pr_reg[3]_i_2_n_4 ,\g_mul[8].pr_reg[3]_i_2_n_5 ,\g_mul[8].pr_reg[3]_i_2_n_6 ,\g_mul[8].pr_reg[3]_i_2_n_7 }),
        .DI({\g_mul[8].pr[3]_i_3_n_0 ,\g_mul[8].pr[3]_i_4_n_0 ,\g_mul[8].pr[3]_i_5_n_0 ,\g_mul[8].pr[3]_i_6_n_0 ,\g_mul[8].pr[3]_i_7_n_0 ,\g_mul[8].pr[3]_i_8_n_0 ,\g_mul[8].pr[3]_i_9_n_0 ,1'b0}),
        .O({\g_mul[8].pr_reg[3]_i_2_n_8 ,\g_mul[8].pr_reg[3]_i_2_n_9 ,\g_mul[8].pr_reg[3]_i_2_n_10 ,\g_mul[8].pr_reg[3]_i_2_n_11 ,\g_mul[8].pr_reg[3]_i_2_n_12 ,\g_mul[8].pr_reg[3]_i_2_n_13 ,\g_mul[8].pr_reg[3]_i_2_n_14 ,\g_mul[8].pr_reg[3]_i_2_n_15 }),
        .S({\g_mul[8].pr[3]_i_10_n_0 ,\g_mul[8].pr_reg[3]_0 }));
  FDRE \g_mul[8].pr_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [4]),
        .Q(\g_mul[8].pr [4]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [5]),
        .Q(\g_mul[8].pr [5]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [6]),
        .Q(\g_mul[8].pr [6]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [7]),
        .Q(\g_mul[8].pr [7]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [8]),
        .Q(\g_mul[8].pr [8]),
        .R(mode_sel));
  FDRE \g_mul[8].pr_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(\g_mul[8].pm [9]),
        .Q(\g_mul[8].pr [9]),
        .R(mode_sel));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[0]_srl2 " *) 
  SRL16E \out_tag_reg[0]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[0]),
        .Q(\pix_reg[0] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[1]_srl2 " *) 
  SRL16E \out_tag_reg[1]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[1]),
        .Q(\pix_reg[1] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[2]_srl2 " *) 
  SRL16E \out_tag_reg[2]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[2]),
        .Q(\pix_reg[2] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[3]_srl2 " *) 
  SRL16E \out_tag_reg[3]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[3]),
        .Q(\pix_reg[3] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[4]_srl2 " *) 
  SRL16E \out_tag_reg[4]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[4]),
        .Q(\pix_reg[4] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[5]_srl2 " *) 
  SRL16E \out_tag_reg[5]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(pix_idx[5]),
        .Q(\pix_reg[5] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[6]_srl2 " *) 
  SRL16E \out_tag_reg[6]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(ph_sel),
        .Q(\ph_reg[0] ));
  (* srl_bus_name = "\\inst/u_core/u_pe/out_tag_reg " *) 
  (* srl_name = "\\inst/u_core/u_pe/out_tag_reg[7]_srl2 " *) 
  SRL16E \out_tag_reg[7]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(1'b1),
        .CLK(aclk),
        .D(ADDRA),
        .Q(\ph_reg[1] ));
  FDRE \out_tag_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(t1),
        .Q(pe_tag),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h2)) 
    out_valid_i_1
       (.I0(pe_valid),
        .I1(v1_reg_0),
        .O(out_valid_reg_0));
  FDRE out_valid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(v1),
        .Q(pe_valid),
        .R(v1_reg_0));
  LUT5 #(
    .INIT(32'h5555A995)) 
    \sum0[15]_i_10 
       (.I0(\sum0[15]_i_19_n_0 ),
        .I1(\g_mul[8].pr [14]),
        .I2(PCIN[14]),
        .I3(s47[14]),
        .I4(t1),
        .O(\sum0[15]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h66696966)) 
    \sum0[15]_i_11 
       (.I0(\sum0[15]_i_3_n_0 ),
        .I1(PCIN[14]),
        .I2(t1),
        .I3(s47[14]),
        .I4(\g_mul[8].pr [14]),
        .O(\sum0[15]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_12 
       (.I0(t1),
        .I1(s47[13]),
        .I2(PCIN[13]),
        .I3(\g_mul[8].pr [13]),
        .I4(\sum0[15]_i_4_n_0 ),
        .O(\sum0[15]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_13 
       (.I0(t1),
        .I1(s47[12]),
        .I2(PCIN[12]),
        .I3(\g_mul[8].pr [12]),
        .I4(\sum0[15]_i_5_n_0 ),
        .O(\sum0[15]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_14 
       (.I0(t1),
        .I1(s47[11]),
        .I2(PCIN[11]),
        .I3(\g_mul[8].pr [11]),
        .I4(\sum0[15]_i_6_n_0 ),
        .O(\sum0[15]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_15 
       (.I0(t1),
        .I1(s47[10]),
        .I2(PCIN[10]),
        .I3(\g_mul[8].pr [10]),
        .I4(\sum0[15]_i_7_n_0 ),
        .O(\sum0[15]_i_15_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_16 
       (.I0(t1),
        .I1(s47[9]),
        .I2(PCIN[9]),
        .I3(\g_mul[8].pr [9]),
        .I4(\sum0[15]_i_8_n_0 ),
        .O(\sum0[15]_i_16_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[15]_i_17 
       (.I0(t1),
        .I1(s47[8]),
        .I2(PCIN[8]),
        .I3(\g_mul[8].pr [8]),
        .I4(\sum0[15]_i_9_n_0 ),
        .O(\sum0[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h3639)) 
    \sum0[15]_i_19 
       (.I0(s47[15]),
        .I1(PCIN[15]),
        .I2(t1),
        .I3(\g_mul[8].pr [15]),
        .O(\sum0[15]_i_19_n_0 ));
  LUT4 #(
    .INIT(16'hE1D2)) 
    \sum0[15]_i_2 
       (.I0(\g_mul[8].pr [15]),
        .I1(t1),
        .I2(PCIN[15]),
        .I3(s47[15]),
        .O(\sum0[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_20 
       (.I0(\g_mul[1].pr [7]),
        .I1(C__0[7]),
        .O(\sum0[15]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_21 
       (.I0(\g_mul[1].pr [6]),
        .I1(C__0[6]),
        .O(\sum0[15]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_22 
       (.I0(\g_mul[1].pr [5]),
        .I1(C__0[5]),
        .O(\sum0[15]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_23 
       (.I0(\g_mul[1].pr [4]),
        .I1(C__0[4]),
        .O(\sum0[15]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_24 
       (.I0(\g_mul[1].pr [3]),
        .I1(C__0[3]),
        .O(\sum0[15]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_25 
       (.I0(\g_mul[1].pr [2]),
        .I1(C__0[2]),
        .O(\sum0[15]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_26 
       (.I0(\g_mul[1].pr [1]),
        .I1(C__0[1]),
        .O(\sum0[15]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[15]_i_27 
       (.I0(\g_mul[1].pr [0]),
        .I1(C__0[0]),
        .O(\sum0[15]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_3 
       (.I0(t1),
        .I1(s47[13]),
        .I2(PCIN[13]),
        .I3(\g_mul[8].pr [13]),
        .O(\sum0[15]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_4 
       (.I0(t1),
        .I1(s47[12]),
        .I2(PCIN[12]),
        .I3(\g_mul[8].pr [12]),
        .O(\sum0[15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_5 
       (.I0(t1),
        .I1(s47[11]),
        .I2(PCIN[11]),
        .I3(\g_mul[8].pr [11]),
        .O(\sum0[15]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_6 
       (.I0(t1),
        .I1(s47[10]),
        .I2(PCIN[10]),
        .I3(\g_mul[8].pr [10]),
        .O(\sum0[15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_7 
       (.I0(t1),
        .I1(s47[9]),
        .I2(PCIN[9]),
        .I3(\g_mul[8].pr [9]),
        .O(\sum0[15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_8 
       (.I0(t1),
        .I1(s47[8]),
        .I2(PCIN[8]),
        .I3(\g_mul[8].pr [8]),
        .O(\sum0[15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[15]_i_9 
       (.I0(t1),
        .I1(s47[7]),
        .I2(PCIN[7]),
        .I3(\g_mul[8].pr [7]),
        .O(\sum0[15]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h5FFE5F1F)) 
    \sum0[23]_i_10 
       (.I0(PCIN[17]),
        .I1(s47[17]),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .I3(t1),
        .I4(s47[30]),
        .O(\sum0[23]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hF0A51EF0F0A5F0E1)) 
    \sum0[23]_i_11 
       (.I0(PCIN[16]),
        .I1(s47[16]),
        .I2(\sum0[23]_i_15_n_0 ),
        .I3(PCIN[17]),
        .I4(t1),
        .I5(s47[17]),
        .O(\sum0[23]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hF0A51EF0F0A5F0E1)) 
    \sum0[23]_i_12 
       (.I0(PCIN[15]),
        .I1(s47[15]),
        .I2(\sum0[23]_i_16_n_0 ),
        .I3(PCIN[16]),
        .I4(t1),
        .I5(s47[16]),
        .O(\sum0[23]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hC6C9C3CCC3CCC9C6)) 
    \sum0[23]_i_13 
       (.I0(\g_mul[8].pr [15]),
        .I1(PCIN[16]),
        .I2(t1),
        .I3(s47[16]),
        .I4(PCIN[15]),
        .I5(s47[15]),
        .O(\sum0[23]_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT3 #(
    .INIT(8'h65)) 
    \sum0[23]_i_15 
       (.I0(\sum0_reg[31]_i_9_n_6 ),
        .I1(t1),
        .I2(s47[30]),
        .O(\sum0[23]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair168" *) 
  LUT3 #(
    .INIT(8'h9A)) 
    \sum0[23]_i_16 
       (.I0(PCIN[17]),
        .I1(t1),
        .I2(s47[17]),
        .O(\sum0[23]_i_16_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum0[23]_i_17 
       (.I0(C__0[15]),
        .O(\sum0[23]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_18 
       (.I0(C__0[15]),
        .I1(\g_mul[1].pr [15]),
        .O(\sum0[23]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_19 
       (.I0(\g_mul[1].pr [14]),
        .I1(C__0[14]),
        .O(\sum0[23]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[23]_i_2 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[23]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_20 
       (.I0(\g_mul[1].pr [13]),
        .I1(C__0[13]),
        .O(\sum0[23]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_21 
       (.I0(\g_mul[1].pr [12]),
        .I1(C__0[12]),
        .O(\sum0[23]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_22 
       (.I0(\g_mul[1].pr [11]),
        .I1(C__0[11]),
        .O(\sum0[23]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_23 
       (.I0(\g_mul[1].pr [10]),
        .I1(C__0[10]),
        .O(\sum0[23]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_24 
       (.I0(\g_mul[1].pr [9]),
        .I1(C__0[9]),
        .O(\sum0[23]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[23]_i_25 
       (.I0(\g_mul[1].pr [8]),
        .I1(C__0[8]),
        .O(\sum0[23]_i_25_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[23]_i_3 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[23]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[23]_i_4 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[23]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[23]_i_5 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[23]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hCC0E00E0)) 
    \sum0[23]_i_6 
       (.I0(s47[17]),
        .I1(PCIN[17]),
        .I2(s47[30]),
        .I3(t1),
        .I4(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[23]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00E0CC0E)) 
    \sum0[23]_i_7 
       (.I0(s47[16]),
        .I1(PCIN[16]),
        .I2(s47[17]),
        .I3(t1),
        .I4(PCIN[17]),
        .O(\sum0[23]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h00E0CC0E)) 
    \sum0[23]_i_8 
       (.I0(s47[15]),
        .I1(PCIN[15]),
        .I2(s47[16]),
        .I3(t1),
        .I4(PCIN[16]),
        .O(\sum0[23]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h3039)) 
    \sum0[23]_i_9 
       (.I0(s47[15]),
        .I1(PCIN[15]),
        .I2(t1),
        .I3(\g_mul[8].pr [15]),
        .O(\sum0[23]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_12 
       (.I0(C__0[16]),
        .I1(\sum0_reg[31]_i_10_n_7 ),
        .O(\sum0[31]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum0[31]_i_13 
       (.I0(C__0[15]),
        .I1(C__0[16]),
        .O(\sum0[31]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_15 
       (.I0(\sum0_reg[31]_i_14_n_8 ),
        .I1(\sum0_reg[31]_i_14_n_0 ),
        .O(\sum0[31]_i_15_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum0[31]_i_17 
       (.I0(\sum0_reg[31]_i_14_n_8 ),
        .O(\sum0[31]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_18 
       (.I0(\sum0_reg[31]_i_14_n_8 ),
        .I1(\g_mul[2].pr [15]),
        .O(\sum0[31]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_19 
       (.I0(\g_mul[2].pr [14]),
        .I1(\sum0_reg[31]_i_14_n_9 ),
        .O(\sum0[31]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_2 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_20 
       (.I0(\g_mul[2].pr [13]),
        .I1(\sum0_reg[31]_i_14_n_10 ),
        .O(\sum0[31]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_21 
       (.I0(\g_mul[2].pr [12]),
        .I1(\sum0_reg[31]_i_14_n_11 ),
        .O(\sum0[31]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_22 
       (.I0(\g_mul[2].pr [11]),
        .I1(\sum0_reg[31]_i_14_n_12 ),
        .O(\sum0[31]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_23 
       (.I0(\g_mul[2].pr [10]),
        .I1(\sum0_reg[31]_i_14_n_13 ),
        .O(\sum0[31]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_24 
       (.I0(\g_mul[2].pr [9]),
        .I1(\sum0_reg[31]_i_14_n_14 ),
        .O(\sum0[31]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_25 
       (.I0(\g_mul[2].pr [8]),
        .I1(\sum0_reg[31]_i_14_n_15 ),
        .O(\sum0[31]_i_25_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum0[31]_i_27 
       (.I0(\g_mul[3].pr [15]),
        .O(\sum0[31]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_28 
       (.I0(\g_mul[3].pr [15]),
        .I1(\g_mul[0].pr [15]),
        .O(\sum0[31]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_29 
       (.I0(\g_mul[3].pr [14]),
        .I1(\g_mul[0].pr [14]),
        .O(\sum0[31]_i_29_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_3 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_30 
       (.I0(\g_mul[3].pr [13]),
        .I1(\g_mul[0].pr [13]),
        .O(\sum0[31]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_31 
       (.I0(\g_mul[3].pr [12]),
        .I1(\g_mul[0].pr [12]),
        .O(\sum0[31]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_32 
       (.I0(\g_mul[3].pr [11]),
        .I1(\g_mul[0].pr [11]),
        .O(\sum0[31]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_33 
       (.I0(\g_mul[3].pr [10]),
        .I1(\g_mul[0].pr [10]),
        .O(\sum0[31]_i_33_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_34 
       (.I0(\g_mul[3].pr [9]),
        .I1(\g_mul[0].pr [9]),
        .O(\sum0[31]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_35 
       (.I0(\g_mul[3].pr [8]),
        .I1(\g_mul[0].pr [8]),
        .O(\sum0[31]_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_36 
       (.I0(\g_mul[2].pr [7]),
        .I1(\sum0_reg[31]_i_26_n_8 ),
        .O(\sum0[31]_i_36_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_37 
       (.I0(\g_mul[2].pr [6]),
        .I1(\sum0_reg[31]_i_26_n_9 ),
        .O(\sum0[31]_i_37_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_38 
       (.I0(\g_mul[2].pr [5]),
        .I1(\sum0_reg[31]_i_26_n_10 ),
        .O(\sum0[31]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_39 
       (.I0(\g_mul[2].pr [4]),
        .I1(\sum0_reg[31]_i_26_n_11 ),
        .O(\sum0[31]_i_39_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_4 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_40 
       (.I0(\g_mul[2].pr [3]),
        .I1(\sum0_reg[31]_i_26_n_12 ),
        .O(\sum0[31]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_41 
       (.I0(\g_mul[2].pr [2]),
        .I1(\sum0_reg[31]_i_26_n_13 ),
        .O(\sum0[31]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_42 
       (.I0(\g_mul[2].pr [1]),
        .I1(\sum0_reg[31]_i_26_n_14 ),
        .O(\sum0[31]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_43 
       (.I0(\g_mul[2].pr [0]),
        .I1(\sum0_reg[31]_i_26_n_15 ),
        .O(\sum0[31]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_44 
       (.I0(\g_mul[3].pr [7]),
        .I1(\g_mul[0].pr [7]),
        .O(\sum0[31]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_45 
       (.I0(\g_mul[3].pr [6]),
        .I1(\g_mul[0].pr [6]),
        .O(\sum0[31]_i_45_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_46 
       (.I0(\g_mul[3].pr [5]),
        .I1(\g_mul[0].pr [5]),
        .O(\sum0[31]_i_46_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_47 
       (.I0(\g_mul[3].pr [4]),
        .I1(\g_mul[0].pr [4]),
        .O(\sum0[31]_i_47_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_48 
       (.I0(\g_mul[3].pr [3]),
        .I1(\g_mul[0].pr [3]),
        .O(\sum0[31]_i_48_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_49 
       (.I0(\g_mul[3].pr [2]),
        .I1(\g_mul[0].pr [2]),
        .O(\sum0[31]_i_49_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_5 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_50 
       (.I0(\g_mul[3].pr [1]),
        .I1(\g_mul[0].pr [1]),
        .O(\sum0[31]_i_50_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum0[31]_i_51 
       (.I0(\g_mul[3].pr [0]),
        .I1(\g_mul[0].pr [0]),
        .O(\sum0[31]_i_51_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_6 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_7 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'h02)) 
    \sum0[31]_i_8 
       (.I0(s47[30]),
        .I1(t1),
        .I2(\sum0_reg[31]_i_9_n_6 ),
        .O(\sum0[31]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_10 
       (.I0(t1),
        .I1(s47[6]),
        .I2(PCIN[6]),
        .I3(\g_mul[8].pr [6]),
        .I4(\sum0[7]_i_3_n_0 ),
        .O(\sum0[7]_i_10_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_11 
       (.I0(t1),
        .I1(s47[5]),
        .I2(PCIN[5]),
        .I3(\g_mul[8].pr [5]),
        .I4(\sum0[7]_i_4_n_0 ),
        .O(\sum0[7]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_12 
       (.I0(t1),
        .I1(s47[4]),
        .I2(PCIN[4]),
        .I3(\g_mul[8].pr [4]),
        .I4(\sum0[7]_i_5_n_0 ),
        .O(\sum0[7]_i_12_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_13 
       (.I0(t1),
        .I1(s47[3]),
        .I2(PCIN[3]),
        .I3(\g_mul[8].pr [3]),
        .I4(\sum0[7]_i_6_n_0 ),
        .O(\sum0[7]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_14 
       (.I0(t1),
        .I1(s47__0[2]),
        .I2(PCIN[2]),
        .I3(\g_mul[8].pr [2]),
        .I4(\sum0[7]_i_7_n_0 ),
        .O(\sum0[7]_i_14_n_0 ));
  (* HLUTNM = "lutpair37" *) 
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_15 
       (.I0(t1),
        .I1(s47__0[1]),
        .I2(PCIN[1]),
        .I3(\g_mul[8].pr [1]),
        .I4(\sum0[7]_i_8_n_0 ),
        .O(\sum0[7]_i_15_n_0 ));
  (* HLUTNM = "lutpair36" *) 
  LUT4 #(
    .INIT(16'hE1B4)) 
    \sum0[7]_i_16 
       (.I0(t1),
        .I1(s47__0[0]),
        .I2(PCIN[0]),
        .I3(\g_mul[8].pr [0]),
        .O(\sum0[7]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_2 
       (.I0(t1),
        .I1(s47[6]),
        .I2(PCIN[6]),
        .I3(\g_mul[8].pr [6]),
        .O(\sum0[7]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_3 
       (.I0(t1),
        .I1(s47[5]),
        .I2(PCIN[5]),
        .I3(\g_mul[8].pr [5]),
        .O(\sum0[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_4 
       (.I0(t1),
        .I1(s47[4]),
        .I2(PCIN[4]),
        .I3(\g_mul[8].pr [4]),
        .O(\sum0[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_5 
       (.I0(t1),
        .I1(s47[3]),
        .I2(PCIN[3]),
        .I3(\g_mul[8].pr [3]),
        .O(\sum0[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_6 
       (.I0(t1),
        .I1(s47__0[2]),
        .I2(PCIN[2]),
        .I3(\g_mul[8].pr [2]),
        .O(\sum0[7]_i_6_n_0 ));
  (* HLUTNM = "lutpair37" *) 
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_7 
       (.I0(t1),
        .I1(s47__0[1]),
        .I2(PCIN[1]),
        .I3(\g_mul[8].pr [1]),
        .O(\sum0[7]_i_7_n_0 ));
  (* HLUTNM = "lutpair36" *) 
  LUT4 #(
    .INIT(16'h5440)) 
    \sum0[7]_i_8 
       (.I0(t1),
        .I1(s47__0[0]),
        .I2(PCIN[0]),
        .I3(\g_mul[8].pr [0]),
        .O(\sum0[7]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h1E4BE1B4)) 
    \sum0[7]_i_9 
       (.I0(t1),
        .I1(s47[7]),
        .I2(PCIN[7]),
        .I3(\g_mul[8].pr [7]),
        .I4(\sum0[7]_i_2_n_0 ),
        .O(\sum0[7]_i_9_n_0 ));
  FDRE \sum0_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[10]),
        .Q(pe_s0[10]),
        .R(1'b0));
  FDRE \sum0_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[11]),
        .Q(pe_s0[11]),
        .R(1'b0));
  FDRE \sum0_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[12]),
        .Q(pe_s0[12]),
        .R(1'b0));
  FDRE \sum0_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[13]),
        .Q(pe_s0[13]),
        .R(1'b0));
  FDRE \sum0_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[14]),
        .Q(pe_s0[14]),
        .R(1'b0));
  FDRE \sum0_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[15]),
        .Q(pe_s0[15]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \sum0_reg[15]_i_1 
       (.CI(\sum0_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[15]_i_1_n_0 ,\sum0_reg[15]_i_1_n_1 ,\sum0_reg[15]_i_1_n_2 ,\sum0_reg[15]_i_1_n_3 ,\sum0_reg[15]_i_1_n_4 ,\sum0_reg[15]_i_1_n_5 ,\sum0_reg[15]_i_1_n_6 ,\sum0_reg[15]_i_1_n_7 }),
        .DI({\sum0[15]_i_2_n_0 ,\sum0[15]_i_3_n_0 ,\sum0[15]_i_4_n_0 ,\sum0[15]_i_5_n_0 ,\sum0[15]_i_6_n_0 ,\sum0[15]_i_7_n_0 ,\sum0[15]_i_8_n_0 ,\sum0[15]_i_9_n_0 }),
        .O(sum00[15:8]),
        .S({\sum0[15]_i_10_n_0 ,\sum0[15]_i_11_n_0 ,\sum0[15]_i_12_n_0 ,\sum0[15]_i_13_n_0 ,\sum0[15]_i_14_n_0 ,\sum0[15]_i_15_n_0 ,\sum0[15]_i_16_n_0 ,\sum0[15]_i_17_n_0 }));
  CARRY8 \sum0_reg[15]_i_18 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[15]_i_18_n_0 ,\sum0_reg[15]_i_18_n_1 ,\sum0_reg[15]_i_18_n_2 ,\sum0_reg[15]_i_18_n_3 ,\sum0_reg[15]_i_18_n_4 ,\sum0_reg[15]_i_18_n_5 ,\sum0_reg[15]_i_18_n_6 ,\sum0_reg[15]_i_18_n_7 }),
        .DI(\g_mul[1].pr [7:0]),
        .O(PCIN[7:0]),
        .S({\sum0[15]_i_20_n_0 ,\sum0[15]_i_21_n_0 ,\sum0[15]_i_22_n_0 ,\sum0[15]_i_23_n_0 ,\sum0[15]_i_24_n_0 ,\sum0[15]_i_25_n_0 ,\sum0[15]_i_26_n_0 ,\sum0[15]_i_27_n_0 }));
  FDRE \sum0_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[16]),
        .Q(pe_s0[16]),
        .R(1'b0));
  FDRE \sum0_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[17]),
        .Q(pe_s0[17]),
        .R(1'b0));
  FDRE \sum0_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[18]),
        .Q(pe_s0[18]),
        .R(1'b0));
  FDRE \sum0_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[19]),
        .Q(pe_s0[19]),
        .R(1'b0));
  FDRE \sum0_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[20]),
        .Q(pe_s0[20]),
        .R(1'b0));
  FDRE \sum0_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[21]),
        .Q(pe_s0[21]),
        .R(1'b0));
  FDRE \sum0_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[22]),
        .Q(pe_s0[22]),
        .R(1'b0));
  FDRE \sum0_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[23]),
        .Q(pe_s0[23]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \sum0_reg[23]_i_1 
       (.CI(\sum0_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[23]_i_1_n_0 ,\sum0_reg[23]_i_1_n_1 ,\sum0_reg[23]_i_1_n_2 ,\sum0_reg[23]_i_1_n_3 ,\sum0_reg[23]_i_1_n_4 ,\sum0_reg[23]_i_1_n_5 ,\sum0_reg[23]_i_1_n_6 ,\sum0_reg[23]_i_1_n_7 }),
        .DI({\sum0[23]_i_2_n_0 ,\sum0[23]_i_3_n_0 ,\sum0[23]_i_4_n_0 ,\sum0[23]_i_5_n_0 ,\sum0[23]_i_6_n_0 ,\sum0[23]_i_7_n_0 ,\sum0[23]_i_8_n_0 ,\sum0[23]_i_9_n_0 }),
        .O(sum00[23:16]),
        .S({1'b1,1'b1,1'b1,1'b1,\sum0[23]_i_10_n_0 ,\sum0[23]_i_11_n_0 ,\sum0[23]_i_12_n_0 ,\sum0[23]_i_13_n_0 }));
  CARRY8 \sum0_reg[23]_i_14 
       (.CI(\sum0_reg[15]_i_18_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[23]_i_14_n_0 ,\sum0_reg[23]_i_14_n_1 ,\sum0_reg[23]_i_14_n_2 ,\sum0_reg[23]_i_14_n_3 ,\sum0_reg[23]_i_14_n_4 ,\sum0_reg[23]_i_14_n_5 ,\sum0_reg[23]_i_14_n_6 ,\sum0_reg[23]_i_14_n_7 }),
        .DI({\sum0[23]_i_17_n_0 ,\g_mul[1].pr [14:8]}),
        .O(PCIN[15:8]),
        .S({\sum0[23]_i_18_n_0 ,\sum0[23]_i_19_n_0 ,\sum0[23]_i_20_n_0 ,\sum0[23]_i_21_n_0 ,\sum0[23]_i_22_n_0 ,\sum0[23]_i_23_n_0 ,\sum0[23]_i_24_n_0 ,\sum0[23]_i_25_n_0 }));
  FDRE \sum0_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[24]),
        .Q(pe_s0[24]),
        .R(1'b0));
  FDRE \sum0_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[25]),
        .Q(pe_s0[25]),
        .R(1'b0));
  FDRE \sum0_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[26]),
        .Q(pe_s0[26]),
        .R(1'b0));
  FDRE \sum0_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[27]),
        .Q(pe_s0[27]),
        .R(1'b0));
  FDRE \sum0_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[28]),
        .Q(pe_s0[28]),
        .R(1'b0));
  FDRE \sum0_reg[29] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[29]),
        .Q(pe_s0[29]),
        .R(1'b0));
  FDRE \sum0_reg[30] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[30]),
        .Q(pe_s0[30]),
        .R(1'b0));
  FDRE \sum0_reg[31] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[31]),
        .Q(Q),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \sum0_reg[31]_i_1 
       (.CI(\sum0_reg[23]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sum0_reg[31]_i_1_CO_UNCONNECTED [7],\sum0_reg[31]_i_1_n_1 ,\sum0_reg[31]_i_1_n_2 ,\sum0_reg[31]_i_1_n_3 ,\sum0_reg[31]_i_1_n_4 ,\sum0_reg[31]_i_1_n_5 ,\sum0_reg[31]_i_1_n_6 ,\sum0_reg[31]_i_1_n_7 }),
        .DI({1'b0,\sum0[31]_i_2_n_0 ,\sum0[31]_i_3_n_0 ,\sum0[31]_i_4_n_0 ,\sum0[31]_i_5_n_0 ,\sum0[31]_i_6_n_0 ,\sum0[31]_i_7_n_0 ,\sum0[31]_i_8_n_0 }),
        .O(sum00[31:24]),
        .S({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}));
  CARRY8 \sum0_reg[31]_i_10 
       (.CI(\sum0_reg[31]_i_11_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sum0_reg[31]_i_10_CO_UNCONNECTED [7:1],\sum0_reg[31]_i_10_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\sum0_reg[31]_i_14_n_8 }),
        .O({\NLW_sum0_reg[31]_i_10_O_UNCONNECTED [7:1],C__0[16]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\sum0[31]_i_15_n_0 }));
  CARRY8 \sum0_reg[31]_i_11 
       (.CI(\sum0_reg[31]_i_16_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[31]_i_11_n_0 ,\sum0_reg[31]_i_11_n_1 ,\sum0_reg[31]_i_11_n_2 ,\sum0_reg[31]_i_11_n_3 ,\sum0_reg[31]_i_11_n_4 ,\sum0_reg[31]_i_11_n_5 ,\sum0_reg[31]_i_11_n_6 ,\sum0_reg[31]_i_11_n_7 }),
        .DI({\sum0[31]_i_17_n_0 ,\g_mul[2].pr [14:8]}),
        .O(C__0[15:8]),
        .S({\sum0[31]_i_18_n_0 ,\sum0[31]_i_19_n_0 ,\sum0[31]_i_20_n_0 ,\sum0[31]_i_21_n_0 ,\sum0[31]_i_22_n_0 ,\sum0[31]_i_23_n_0 ,\sum0[31]_i_24_n_0 ,\sum0[31]_i_25_n_0 }));
  CARRY8 \sum0_reg[31]_i_14 
       (.CI(\sum0_reg[31]_i_26_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[31]_i_14_n_0 ,\sum0_reg[31]_i_14_n_1 ,\sum0_reg[31]_i_14_n_2 ,\sum0_reg[31]_i_14_n_3 ,\sum0_reg[31]_i_14_n_4 ,\sum0_reg[31]_i_14_n_5 ,\sum0_reg[31]_i_14_n_6 ,\sum0_reg[31]_i_14_n_7 }),
        .DI({\sum0[31]_i_27_n_0 ,\g_mul[3].pr [14:8]}),
        .O({\sum0_reg[31]_i_14_n_8 ,\sum0_reg[31]_i_14_n_9 ,\sum0_reg[31]_i_14_n_10 ,\sum0_reg[31]_i_14_n_11 ,\sum0_reg[31]_i_14_n_12 ,\sum0_reg[31]_i_14_n_13 ,\sum0_reg[31]_i_14_n_14 ,\sum0_reg[31]_i_14_n_15 }),
        .S({\sum0[31]_i_28_n_0 ,\sum0[31]_i_29_n_0 ,\sum0[31]_i_30_n_0 ,\sum0[31]_i_31_n_0 ,\sum0[31]_i_32_n_0 ,\sum0[31]_i_33_n_0 ,\sum0[31]_i_34_n_0 ,\sum0[31]_i_35_n_0 }));
  CARRY8 \sum0_reg[31]_i_16 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[31]_i_16_n_0 ,\sum0_reg[31]_i_16_n_1 ,\sum0_reg[31]_i_16_n_2 ,\sum0_reg[31]_i_16_n_3 ,\sum0_reg[31]_i_16_n_4 ,\sum0_reg[31]_i_16_n_5 ,\sum0_reg[31]_i_16_n_6 ,\sum0_reg[31]_i_16_n_7 }),
        .DI(\g_mul[2].pr [7:0]),
        .O(C__0[7:0]),
        .S({\sum0[31]_i_36_n_0 ,\sum0[31]_i_37_n_0 ,\sum0[31]_i_38_n_0 ,\sum0[31]_i_39_n_0 ,\sum0[31]_i_40_n_0 ,\sum0[31]_i_41_n_0 ,\sum0[31]_i_42_n_0 ,\sum0[31]_i_43_n_0 }));
  CARRY8 \sum0_reg[31]_i_26 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[31]_i_26_n_0 ,\sum0_reg[31]_i_26_n_1 ,\sum0_reg[31]_i_26_n_2 ,\sum0_reg[31]_i_26_n_3 ,\sum0_reg[31]_i_26_n_4 ,\sum0_reg[31]_i_26_n_5 ,\sum0_reg[31]_i_26_n_6 ,\sum0_reg[31]_i_26_n_7 }),
        .DI(\g_mul[3].pr [7:0]),
        .O({\sum0_reg[31]_i_26_n_8 ,\sum0_reg[31]_i_26_n_9 ,\sum0_reg[31]_i_26_n_10 ,\sum0_reg[31]_i_26_n_11 ,\sum0_reg[31]_i_26_n_12 ,\sum0_reg[31]_i_26_n_13 ,\sum0_reg[31]_i_26_n_14 ,\sum0_reg[31]_i_26_n_15 }),
        .S({\sum0[31]_i_44_n_0 ,\sum0[31]_i_45_n_0 ,\sum0[31]_i_46_n_0 ,\sum0[31]_i_47_n_0 ,\sum0[31]_i_48_n_0 ,\sum0[31]_i_49_n_0 ,\sum0[31]_i_50_n_0 ,\sum0[31]_i_51_n_0 }));
  CARRY8 \sum0_reg[31]_i_9 
       (.CI(\sum0_reg[23]_i_14_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sum0_reg[31]_i_9_CO_UNCONNECTED [7:2],\sum0_reg[31]_i_9_n_6 ,\sum0_reg[31]_i_9_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,C__0[16:15]}),
        .O({\NLW_sum0_reg[31]_i_9_O_UNCONNECTED [7:2],PCIN[17:16]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\sum0[31]_i_12_n_0 ,\sum0[31]_i_13_n_0 }));
  FDRE \sum0_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[3]),
        .Q(pe_s0[3]),
        .R(1'b0));
  FDRE \sum0_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[4]),
        .Q(pe_s0[4]),
        .R(1'b0));
  FDRE \sum0_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[5]),
        .Q(pe_s0[5]),
        .R(1'b0));
  FDRE \sum0_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[6]),
        .Q(pe_s0[6]),
        .R(1'b0));
  FDRE \sum0_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[7]),
        .Q(pe_s0[7]),
        .R(1'b0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \sum0_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum0_reg[7]_i_1_n_0 ,\sum0_reg[7]_i_1_n_1 ,\sum0_reg[7]_i_1_n_2 ,\sum0_reg[7]_i_1_n_3 ,\sum0_reg[7]_i_1_n_4 ,\sum0_reg[7]_i_1_n_5 ,\sum0_reg[7]_i_1_n_6 ,\sum0_reg[7]_i_1_n_7 }),
        .DI({\sum0[7]_i_2_n_0 ,\sum0[7]_i_3_n_0 ,\sum0[7]_i_4_n_0 ,\sum0[7]_i_5_n_0 ,\sum0[7]_i_6_n_0 ,\sum0[7]_i_7_n_0 ,\sum0[7]_i_8_n_0 ,1'b0}),
        .O({sum00[7:3],\NLW_sum0_reg[7]_i_1_O_UNCONNECTED [2:0]}),
        .S({\sum0[7]_i_9_n_0 ,\sum0[7]_i_10_n_0 ,\sum0[7]_i_11_n_0 ,\sum0[7]_i_12_n_0 ,\sum0[7]_i_13_n_0 ,\sum0[7]_i_14_n_0 ,\sum0[7]_i_15_n_0 ,\sum0[7]_i_16_n_0 }));
  FDRE \sum0_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[8]),
        .Q(pe_s0[8]),
        .R(1'b0));
  FDRE \sum0_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(sum00[9]),
        .Q(pe_s0[9]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_10 
       (.I0(\g_mul[5].pr [8]),
        .I1(C[8]),
        .O(\sum1[15]_i_10_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum1[15]_i_2 
       (.I0(C[15]),
        .O(\sum1[15]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_3 
       (.I0(C[15]),
        .I1(\g_mul[5].pr [15]),
        .O(\sum1[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_4 
       (.I0(\g_mul[5].pr [14]),
        .I1(C[14]),
        .O(\sum1[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_5 
       (.I0(\g_mul[5].pr [13]),
        .I1(C[13]),
        .O(\sum1[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_6 
       (.I0(\g_mul[5].pr [12]),
        .I1(C[12]),
        .O(\sum1[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_7 
       (.I0(\g_mul[5].pr [11]),
        .I1(C[11]),
        .O(\sum1[15]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_8 
       (.I0(\g_mul[5].pr [10]),
        .I1(C[10]),
        .O(\sum1[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[15]_i_9 
       (.I0(\g_mul[5].pr [9]),
        .I1(C[9]),
        .O(\sum1[15]_i_9_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum1[31]_i_1 
       (.I0(t1),
        .O(\sum1[31]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum1[31]_i_10 
       (.I0(\sum1_reg[31]_i_7_n_8 ),
        .O(\sum1[31]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_11 
       (.I0(\sum1_reg[31]_i_7_n_8 ),
        .I1(\g_mul[6].pr [15]),
        .O(\sum1[31]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_12 
       (.I0(\g_mul[6].pr [14]),
        .I1(\sum1_reg[31]_i_7_n_9 ),
        .O(\sum1[31]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_13 
       (.I0(\g_mul[6].pr [13]),
        .I1(\sum1_reg[31]_i_7_n_10 ),
        .O(\sum1[31]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_14 
       (.I0(\g_mul[6].pr [12]),
        .I1(\sum1_reg[31]_i_7_n_11 ),
        .O(\sum1[31]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_15 
       (.I0(\g_mul[6].pr [11]),
        .I1(\sum1_reg[31]_i_7_n_12 ),
        .O(\sum1[31]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_16 
       (.I0(\g_mul[6].pr [10]),
        .I1(\sum1_reg[31]_i_7_n_13 ),
        .O(\sum1[31]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_17 
       (.I0(\g_mul[6].pr [9]),
        .I1(\sum1_reg[31]_i_7_n_14 ),
        .O(\sum1[31]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_18 
       (.I0(\g_mul[6].pr [8]),
        .I1(\sum1_reg[31]_i_7_n_15 ),
        .O(\sum1[31]_i_18_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \sum1[31]_i_20 
       (.I0(\g_mul[7].pr [15]),
        .O(\sum1[31]_i_20_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_21 
       (.I0(\g_mul[7].pr [15]),
        .I1(\g_mul[4].pr [15]),
        .O(\sum1[31]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_22 
       (.I0(\g_mul[7].pr [14]),
        .I1(\g_mul[4].pr [14]),
        .O(\sum1[31]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_23 
       (.I0(\g_mul[7].pr [13]),
        .I1(\g_mul[4].pr [13]),
        .O(\sum1[31]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_24 
       (.I0(\g_mul[7].pr [12]),
        .I1(\g_mul[4].pr [12]),
        .O(\sum1[31]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_25 
       (.I0(\g_mul[7].pr [11]),
        .I1(\g_mul[4].pr [11]),
        .O(\sum1[31]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_26 
       (.I0(\g_mul[7].pr [10]),
        .I1(\g_mul[4].pr [10]),
        .O(\sum1[31]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_27 
       (.I0(\g_mul[7].pr [9]),
        .I1(\g_mul[4].pr [9]),
        .O(\sum1[31]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_28 
       (.I0(\g_mul[7].pr [8]),
        .I1(\g_mul[4].pr [8]),
        .O(\sum1[31]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_29 
       (.I0(\g_mul[6].pr [7]),
        .I1(\sum1_reg[31]_i_19_n_8 ),
        .O(\sum1[31]_i_29_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_30 
       (.I0(\g_mul[6].pr [6]),
        .I1(\sum1_reg[31]_i_19_n_9 ),
        .O(\sum1[31]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_31 
       (.I0(\g_mul[6].pr [5]),
        .I1(\sum1_reg[31]_i_19_n_10 ),
        .O(\sum1[31]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_32 
       (.I0(\g_mul[6].pr [4]),
        .I1(\sum1_reg[31]_i_19_n_11 ),
        .O(\sum1[31]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_33 
       (.I0(\g_mul[6].pr [3]),
        .I1(\sum1_reg[31]_i_19_n_12 ),
        .O(\sum1[31]_i_33_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_34 
       (.I0(\g_mul[6].pr [2]),
        .I1(\sum1_reg[31]_i_19_n_13 ),
        .O(\sum1[31]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_35 
       (.I0(\g_mul[6].pr [1]),
        .I1(\sum1_reg[31]_i_19_n_14 ),
        .O(\sum1[31]_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_36 
       (.I0(\g_mul[6].pr [0]),
        .I1(\sum1_reg[31]_i_19_n_15 ),
        .O(\sum1[31]_i_36_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_37 
       (.I0(\g_mul[7].pr [7]),
        .I1(\g_mul[4].pr [7]),
        .O(\sum1[31]_i_37_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_38 
       (.I0(\g_mul[7].pr [6]),
        .I1(\g_mul[4].pr [6]),
        .O(\sum1[31]_i_38_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_39 
       (.I0(\g_mul[7].pr [5]),
        .I1(\g_mul[4].pr [5]),
        .O(\sum1[31]_i_39_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_40 
       (.I0(\g_mul[7].pr [4]),
        .I1(\g_mul[4].pr [4]),
        .O(\sum1[31]_i_40_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_41 
       (.I0(\g_mul[7].pr [3]),
        .I1(\g_mul[4].pr [3]),
        .O(\sum1[31]_i_41_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_42 
       (.I0(\g_mul[7].pr [2]),
        .I1(\g_mul[4].pr [2]),
        .O(\sum1[31]_i_42_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_43 
       (.I0(\g_mul[7].pr [1]),
        .I1(\g_mul[4].pr [1]),
        .O(\sum1[31]_i_43_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_44 
       (.I0(\g_mul[7].pr [0]),
        .I1(\g_mul[4].pr [0]),
        .O(\sum1[31]_i_44_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_5 
       (.I0(C[16]),
        .I1(\sum1_reg[31]_i_3_n_7 ),
        .O(\sum1[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \sum1[31]_i_6 
       (.I0(C[15]),
        .I1(C[16]),
        .O(\sum1[31]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[31]_i_8 
       (.I0(\sum1_reg[31]_i_7_n_8 ),
        .I1(\sum1_reg[31]_i_7_n_0 ),
        .O(\sum1[31]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_2 
       (.I0(\g_mul[5].pr [7]),
        .I1(C[7]),
        .O(\sum1[7]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_3 
       (.I0(\g_mul[5].pr [6]),
        .I1(C[6]),
        .O(\sum1[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_4 
       (.I0(\g_mul[5].pr [5]),
        .I1(C[5]),
        .O(\sum1[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_5 
       (.I0(\g_mul[5].pr [4]),
        .I1(C[4]),
        .O(\sum1[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_6 
       (.I0(\g_mul[5].pr [3]),
        .I1(C[3]),
        .O(\sum1[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_7 
       (.I0(\g_mul[5].pr [2]),
        .I1(C[2]),
        .O(\sum1[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_8 
       (.I0(\g_mul[5].pr [1]),
        .I1(C[1]),
        .O(\sum1[7]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \sum1[7]_i_9 
       (.I0(\g_mul[5].pr [0]),
        .I1(C[0]),
        .O(\sum1[7]_i_9_n_0 ));
  FDRE \sum1_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[10]),
        .Q(pe_s1[10]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[11]),
        .Q(pe_s1[11]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[12]),
        .Q(pe_s1[12]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[13]),
        .Q(pe_s1[13]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[14]),
        .Q(pe_s1[14]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[15]),
        .Q(pe_s1[15]),
        .R(\sum1[31]_i_1_n_0 ));
  CARRY8 \sum1_reg[15]_i_1 
       (.CI(\sum1_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[15]_i_1_n_0 ,\sum1_reg[15]_i_1_n_1 ,\sum1_reg[15]_i_1_n_2 ,\sum1_reg[15]_i_1_n_3 ,\sum1_reg[15]_i_1_n_4 ,\sum1_reg[15]_i_1_n_5 ,\sum1_reg[15]_i_1_n_6 ,\sum1_reg[15]_i_1_n_7 }),
        .DI({\sum1[15]_i_2_n_0 ,\g_mul[5].pr [14:8]}),
        .O(s47[15:8]),
        .S({\sum1[15]_i_3_n_0 ,\sum1[15]_i_4_n_0 ,\sum1[15]_i_5_n_0 ,\sum1[15]_i_6_n_0 ,\sum1[15]_i_7_n_0 ,\sum1[15]_i_8_n_0 ,\sum1[15]_i_9_n_0 ,\sum1[15]_i_10_n_0 }));
  FDRE \sum1_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[16]),
        .Q(pe_s1[16]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[17]),
        .Q(pe_s1[17]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[31] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[30]),
        .Q(\sum1_reg[31]_0 ),
        .R(\sum1[31]_i_1_n_0 ));
  CARRY8 \sum1_reg[31]_i_19 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[31]_i_19_n_0 ,\sum1_reg[31]_i_19_n_1 ,\sum1_reg[31]_i_19_n_2 ,\sum1_reg[31]_i_19_n_3 ,\sum1_reg[31]_i_19_n_4 ,\sum1_reg[31]_i_19_n_5 ,\sum1_reg[31]_i_19_n_6 ,\sum1_reg[31]_i_19_n_7 }),
        .DI(\g_mul[7].pr [7:0]),
        .O({\sum1_reg[31]_i_19_n_8 ,\sum1_reg[31]_i_19_n_9 ,\sum1_reg[31]_i_19_n_10 ,\sum1_reg[31]_i_19_n_11 ,\sum1_reg[31]_i_19_n_12 ,\sum1_reg[31]_i_19_n_13 ,\sum1_reg[31]_i_19_n_14 ,\sum1_reg[31]_i_19_n_15 }),
        .S({\sum1[31]_i_37_n_0 ,\sum1[31]_i_38_n_0 ,\sum1[31]_i_39_n_0 ,\sum1[31]_i_40_n_0 ,\sum1[31]_i_41_n_0 ,\sum1[31]_i_42_n_0 ,\sum1[31]_i_43_n_0 ,\sum1[31]_i_44_n_0 }));
  CARRY8 \sum1_reg[31]_i_2 
       (.CI(\sum1_reg[15]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sum1_reg[31]_i_2_CO_UNCONNECTED [7:2],\sum1_reg[31]_i_2_n_6 ,\sum1_reg[31]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,C[16:15]}),
        .O({\NLW_sum1_reg[31]_i_2_O_UNCONNECTED [7:3],s47[30],s47[17:16]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,\sum1[31]_i_5_n_0 ,\sum1[31]_i_6_n_0 }));
  CARRY8 \sum1_reg[31]_i_3 
       (.CI(\sum1_reg[31]_i_4_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_sum1_reg[31]_i_3_CO_UNCONNECTED [7:1],\sum1_reg[31]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\sum1_reg[31]_i_7_n_8 }),
        .O({\NLW_sum1_reg[31]_i_3_O_UNCONNECTED [7:1],C[16]}),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,\sum1[31]_i_8_n_0 }));
  CARRY8 \sum1_reg[31]_i_4 
       (.CI(\sum1_reg[31]_i_9_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[31]_i_4_n_0 ,\sum1_reg[31]_i_4_n_1 ,\sum1_reg[31]_i_4_n_2 ,\sum1_reg[31]_i_4_n_3 ,\sum1_reg[31]_i_4_n_4 ,\sum1_reg[31]_i_4_n_5 ,\sum1_reg[31]_i_4_n_6 ,\sum1_reg[31]_i_4_n_7 }),
        .DI({\sum1[31]_i_10_n_0 ,\g_mul[6].pr [14:8]}),
        .O(C[15:8]),
        .S({\sum1[31]_i_11_n_0 ,\sum1[31]_i_12_n_0 ,\sum1[31]_i_13_n_0 ,\sum1[31]_i_14_n_0 ,\sum1[31]_i_15_n_0 ,\sum1[31]_i_16_n_0 ,\sum1[31]_i_17_n_0 ,\sum1[31]_i_18_n_0 }));
  CARRY8 \sum1_reg[31]_i_7 
       (.CI(\sum1_reg[31]_i_19_n_0 ),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[31]_i_7_n_0 ,\sum1_reg[31]_i_7_n_1 ,\sum1_reg[31]_i_7_n_2 ,\sum1_reg[31]_i_7_n_3 ,\sum1_reg[31]_i_7_n_4 ,\sum1_reg[31]_i_7_n_5 ,\sum1_reg[31]_i_7_n_6 ,\sum1_reg[31]_i_7_n_7 }),
        .DI({\sum1[31]_i_20_n_0 ,\g_mul[7].pr [14:8]}),
        .O({\sum1_reg[31]_i_7_n_8 ,\sum1_reg[31]_i_7_n_9 ,\sum1_reg[31]_i_7_n_10 ,\sum1_reg[31]_i_7_n_11 ,\sum1_reg[31]_i_7_n_12 ,\sum1_reg[31]_i_7_n_13 ,\sum1_reg[31]_i_7_n_14 ,\sum1_reg[31]_i_7_n_15 }),
        .S({\sum1[31]_i_21_n_0 ,\sum1[31]_i_22_n_0 ,\sum1[31]_i_23_n_0 ,\sum1[31]_i_24_n_0 ,\sum1[31]_i_25_n_0 ,\sum1[31]_i_26_n_0 ,\sum1[31]_i_27_n_0 ,\sum1[31]_i_28_n_0 }));
  CARRY8 \sum1_reg[31]_i_9 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[31]_i_9_n_0 ,\sum1_reg[31]_i_9_n_1 ,\sum1_reg[31]_i_9_n_2 ,\sum1_reg[31]_i_9_n_3 ,\sum1_reg[31]_i_9_n_4 ,\sum1_reg[31]_i_9_n_5 ,\sum1_reg[31]_i_9_n_6 ,\sum1_reg[31]_i_9_n_7 }),
        .DI(\g_mul[6].pr [7:0]),
        .O(C[7:0]),
        .S({\sum1[31]_i_29_n_0 ,\sum1[31]_i_30_n_0 ,\sum1[31]_i_31_n_0 ,\sum1[31]_i_32_n_0 ,\sum1[31]_i_33_n_0 ,\sum1[31]_i_34_n_0 ,\sum1[31]_i_35_n_0 ,\sum1[31]_i_36_n_0 }));
  FDRE \sum1_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[3]),
        .Q(pe_s1[3]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[4]),
        .Q(pe_s1[4]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[5]),
        .Q(pe_s1[5]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[6]),
        .Q(pe_s1[6]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[7]),
        .Q(pe_s1[7]),
        .R(\sum1[31]_i_1_n_0 ));
  CARRY8 \sum1_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\sum1_reg[7]_i_1_n_0 ,\sum1_reg[7]_i_1_n_1 ,\sum1_reg[7]_i_1_n_2 ,\sum1_reg[7]_i_1_n_3 ,\sum1_reg[7]_i_1_n_4 ,\sum1_reg[7]_i_1_n_5 ,\sum1_reg[7]_i_1_n_6 ,\sum1_reg[7]_i_1_n_7 }),
        .DI(\g_mul[5].pr [7:0]),
        .O({s47[7:3],s47__0}),
        .S({\sum1[7]_i_2_n_0 ,\sum1[7]_i_3_n_0 ,\sum1[7]_i_4_n_0 ,\sum1[7]_i_5_n_0 ,\sum1[7]_i_6_n_0 ,\sum1[7]_i_7_n_0 ,\sum1[7]_i_8_n_0 ,\sum1[7]_i_9_n_0 }));
  FDRE \sum1_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[8]),
        .Q(pe_s1[8]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \sum1_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(s47[9]),
        .Q(pe_s1[9]),
        .R(\sum1[31]_i_1_n_0 ));
  FDRE \t1_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(mode_sel),
        .Q(t1),
        .R(1'b0));
  FDRE v1_reg
       (.C(aclk),
        .CE(1'b1),
        .D(op_valid),
        .Q(v1),
        .R(v1_reg_0));
endmodule

(* ORIG_REF_NAME = "pp_bram" *) 
module design_1_dw_conv_accelerator_0_0_pp_bram
   (h_data,
    \ld_b_reg[0] ,
    \ld_b_reg[0]_0 ,
    \ld_b_reg[0]_1 ,
    \ld_b_reg[0]_2 ,
    \ld_widx_reg[4] ,
    \ld_widx_reg[6] ,
    \ld_widx_reg[0] ,
    \ld_widx_reg[4]_0 ,
    \rd_idx_reg[8] ,
    rdata,
    pw_w_reg_r8_0_15_0_7,
    mem_reg_r1_0_63_8_8_i_3_0,
    SR,
    mem_reg_r1_0_63_0_0_i_7,
    \asm_w_reg[7] ,
    aclk,
    wd0,
    we0,
    wa0,
    Q);
  output [7:0]h_data;
  output \ld_b_reg[0] ;
  output \ld_b_reg[0]_0 ;
  output \ld_b_reg[0]_1 ;
  output \ld_b_reg[0]_2 ;
  output [4:0]\ld_widx_reg[4] ;
  output \ld_widx_reg[6] ;
  output \ld_widx_reg[0] ;
  output \ld_widx_reg[4]_0 ;
  output [7:0]\rd_idx_reg[8] ;
  output [31:0]rdata;
  input [31:0]pw_w_reg_r8_0_15_0_7;
  input [2:0]mem_reg_r1_0_63_8_8_i_3_0;
  input [0:0]SR;
  input [6:0]mem_reg_r1_0_63_0_0_i_7;
  input [11:0]\asm_w_reg[7] ;
  input aclk;
  input [15:0]wd0;
  input [3:0]we0;
  input [5:0]wa0;
  input [5:0]Q;

  wire [5:0]Q;
  wire [0:0]SR;
  wire aclk;
  wire [11:0]\asm_w_reg[7] ;
  wire [8:8]h_addr;
  wire [7:0]h_data;
  wire [1:1]h_sel;
  wire [31:0]hdata;
  wire \ld_b_reg[0] ;
  wire \ld_b_reg[0]_0 ;
  wire \ld_b_reg[0]_1 ;
  wire \ld_b_reg[0]_2 ;
  wire \ld_widx_reg[0] ;
  wire [4:0]\ld_widx_reg[4] ;
  wire \ld_widx_reg[4]_0 ;
  wire \ld_widx_reg[6] ;
  wire mem_reg_r1_0_63_0_0_i_13_n_0;
  wire mem_reg_r1_0_63_0_0_i_16_n_0;
  wire [6:0]mem_reg_r1_0_63_0_0_i_7;
  wire [2:0]mem_reg_r1_0_63_8_8_i_3_0;
  wire [7:0]ofm_rdata;
  wire [31:0]pw_w_reg_r8_0_15_0_7;
  wire [7:0]\rd_idx_reg[8] ;
  wire [31:0]rdata;
  wire [31:0]rdata0;
  wire [5:0]wa0;
  wire [15:0]wd0;
  wire [3:0]we0;
  wire NLW_mem_reg_r1_0_63_0_0_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_10_10_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_11_11_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_12_12_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_13_13_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_14_14_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_15_15_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_16_16_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_17_17_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_18_18_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_19_19_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_1_1_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_20_20_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_21_21_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_22_22_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_23_23_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_24_24_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_25_25_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_26_26_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_27_27_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_28_28_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_29_29_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_2_2_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_30_30_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_31_31_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_3_3_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_4_4_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_5_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_8_8_SPO_UNCONNECTED;
  wire NLW_mem_reg_r1_0_63_9_9_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_0_0_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_10_10_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_11_11_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_12_12_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_13_13_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_14_14_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_15_15_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_16_16_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_17_17_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_18_18_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_19_19_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_1_1_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_20_20_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_21_21_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_22_22_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_23_23_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_24_24_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_25_25_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_26_26_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_27_27_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_28_28_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_29_29_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_2_2_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_30_30_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_31_31_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_3_3_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_4_4_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_5_5_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_6_6_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_7_7_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_8_8_SPO_UNCONNECTED;
  wire NLW_mem_reg_r2_0_63_9_9_SPO_UNCONNECTED;

  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_1
       (.I0(pw_w_reg_r8_0_15_0_7[8]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[16]),
        .I4(pw_w_reg_r8_0_15_0_7[24]),
        .I5(pw_w_reg_r8_0_15_0_7[0]),
        .O(h_data[0]));
  LUT5 #(
    .INIT(32'hFF0011EC)) 
    dw_w_reg_r1_0_63_0_6_i_10
       (.I0(mem_reg_r1_0_63_0_0_i_7[3]),
        .I1(\ld_widx_reg[6] ),
        .I2(mem_reg_r1_0_63_0_0_i_7[2]),
        .I3(mem_reg_r1_0_63_0_0_i_7[1]),
        .I4(mem_reg_r1_0_63_0_0_i_7[0]),
        .O(\ld_widx_reg[4] [1]));
  LUT5 #(
    .INIT(32'h0F0E5A5A)) 
    dw_w_reg_r1_0_63_0_6_i_11
       (.I0(\ld_widx_reg[6] ),
        .I1(mem_reg_r1_0_63_0_0_i_7[2]),
        .I2(mem_reg_r1_0_63_0_0_i_7[0]),
        .I3(mem_reg_r1_0_63_0_0_i_7[1]),
        .I4(mem_reg_r1_0_63_0_0_i_7[3]),
        .O(\ld_widx_reg[4] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    dw_w_reg_r1_0_63_0_6_i_12
       (.I0(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .O(\ld_b_reg[0]_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    dw_w_reg_r1_0_63_0_6_i_14
       (.I0(mem_reg_r1_0_63_0_0_i_7[6]),
        .I1(mem_reg_r1_0_63_0_0_i_7[5]),
        .I2(mem_reg_r1_0_63_0_0_i_7[4]),
        .O(\ld_widx_reg[6] ));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_2
       (.I0(pw_w_reg_r8_0_15_0_7[9]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[17]),
        .I4(pw_w_reg_r8_0_15_0_7[25]),
        .I5(pw_w_reg_r8_0_15_0_7[1]),
        .O(h_data[1]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_3
       (.I0(pw_w_reg_r8_0_15_0_7[10]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[18]),
        .I4(pw_w_reg_r8_0_15_0_7[26]),
        .I5(pw_w_reg_r8_0_15_0_7[2]),
        .O(h_data[2]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_4
       (.I0(pw_w_reg_r8_0_15_0_7[11]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[19]),
        .I4(pw_w_reg_r8_0_15_0_7[27]),
        .I5(pw_w_reg_r8_0_15_0_7[3]),
        .O(h_data[3]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_5
       (.I0(pw_w_reg_r8_0_15_0_7[12]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[20]),
        .I4(pw_w_reg_r8_0_15_0_7[28]),
        .I5(pw_w_reg_r8_0_15_0_7[4]),
        .O(h_data[4]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_6
       (.I0(pw_w_reg_r8_0_15_0_7[13]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[21]),
        .I4(pw_w_reg_r8_0_15_0_7[29]),
        .I5(pw_w_reg_r8_0_15_0_7[5]),
        .O(h_data[5]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    dw_w_reg_r1_0_63_0_6_i_7
       (.I0(pw_w_reg_r8_0_15_0_7[14]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[22]),
        .I4(pw_w_reg_r8_0_15_0_7[30]),
        .I5(pw_w_reg_r8_0_15_0_7[6]),
        .O(h_data[6]));
  LUT5 #(
    .INIT(32'h02A8AB00)) 
    dw_w_reg_r1_0_63_0_6_i_8
       (.I0(\ld_widx_reg[6] ),
        .I1(mem_reg_r1_0_63_0_0_i_7[0]),
        .I2(mem_reg_r1_0_63_0_0_i_7[1]),
        .I3(mem_reg_r1_0_63_0_0_i_7[3]),
        .I4(mem_reg_r1_0_63_0_0_i_7[2]),
        .O(\ld_widx_reg[4] [3]));
  LUT5 #(
    .INIT(32'h1E001EF0)) 
    dw_w_reg_r1_0_63_0_6_i_9
       (.I0(mem_reg_r1_0_63_0_0_i_7[1]),
        .I1(mem_reg_r1_0_63_0_0_i_7[0]),
        .I2(mem_reg_r1_0_63_0_0_i_7[2]),
        .I3(\ld_widx_reg[6] ),
        .I4(mem_reg_r1_0_63_0_0_i_7[3]),
        .O(\ld_widx_reg[4] [2]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \ld_b[2]_i_5 
       (.I0(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .O(\ld_b_reg[0] ));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[24]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[0]),
        .O(\rd_idx_reg[8] [0]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[24]_i_2 
       (.I0(hdata[8]),
        .I1(hdata[0]),
        .I2(hdata[24]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[16]),
        .O(ofm_rdata[0]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[25]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[1]),
        .O(\rd_idx_reg[8] [1]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[25]_i_2 
       (.I0(hdata[9]),
        .I1(hdata[1]),
        .I2(hdata[25]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[17]),
        .O(ofm_rdata[1]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[26]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[2]),
        .O(\rd_idx_reg[8] [2]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[26]_i_2 
       (.I0(hdata[10]),
        .I1(hdata[2]),
        .I2(hdata[26]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[18]),
        .O(ofm_rdata[2]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[27]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[3]),
        .O(\rd_idx_reg[8] [3]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[27]_i_2 
       (.I0(hdata[11]),
        .I1(hdata[3]),
        .I2(hdata[27]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[19]),
        .O(ofm_rdata[3]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[28]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[4]),
        .O(\rd_idx_reg[8] [4]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[28]_i_2 
       (.I0(hdata[12]),
        .I1(hdata[4]),
        .I2(hdata[28]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[20]),
        .O(ofm_rdata[4]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[29]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[5]),
        .O(\rd_idx_reg[8] [5]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[29]_i_2 
       (.I0(hdata[13]),
        .I1(hdata[5]),
        .I2(hdata[29]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[21]),
        .O(ofm_rdata[5]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[30]_i_1 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[6]),
        .O(\rd_idx_reg[8] [6]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[30]_i_2 
       (.I0(hdata[14]),
        .I1(hdata[6]),
        .I2(hdata[30]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[22]),
        .O(ofm_rdata[6]));
  LUT5 #(
    .INIT(32'h00010000)) 
    \m_tdata_r[31]_i_3 
       (.I0(\asm_w_reg[7] [8]),
        .I1(\asm_w_reg[7] [9]),
        .I2(\asm_w_reg[7] [11]),
        .I3(\asm_w_reg[7] [10]),
        .I4(ofm_rdata[7]),
        .O(\rd_idx_reg[8] [7]));
  LUT6 #(
    .INIT(64'hF0FFAACCF000AACC)) 
    \m_tdata_r[31]_i_4 
       (.I0(hdata[15]),
        .I1(hdata[7]),
        .I2(hdata[31]),
        .I3(\asm_w_reg[7] [0]),
        .I4(\asm_w_reg[7] [1]),
        .I5(hdata[23]),
        .O(ofm_rdata[7]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_0_0
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[0]),
        .DPO(hdata[0]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_0_0_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  LUT6 #(
    .INIT(64'h9555955595558000)) 
    mem_reg_r1_0_63_0_0_i_11
       (.I0(mem_reg_r1_0_63_0_0_i_7[4]),
        .I1(mem_reg_r1_0_63_0_0_i_7[3]),
        .I2(\ld_widx_reg[0] ),
        .I3(mem_reg_r1_0_63_0_0_i_7[2]),
        .I4(mem_reg_r1_0_63_0_0_i_7[5]),
        .I5(mem_reg_r1_0_63_0_0_i_7[6]),
        .O(\ld_widx_reg[4] [4]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hEEEAAAAA)) 
    mem_reg_r1_0_63_0_0_i_12
       (.I0(mem_reg_r1_0_63_0_0_i_7[4]),
        .I1(mem_reg_r1_0_63_0_0_i_7[3]),
        .I2(mem_reg_r1_0_63_0_0_i_7[1]),
        .I3(mem_reg_r1_0_63_0_0_i_7[0]),
        .I4(mem_reg_r1_0_63_0_0_i_7[2]),
        .O(\ld_widx_reg[4]_0 ));
  LUT6 #(
    .INIT(64'h0000000001010100)) 
    mem_reg_r1_0_63_0_0_i_13
       (.I0(SR),
        .I1(h_sel),
        .I2(mem_reg_r1_0_63_0_0_i_16_n_0),
        .I3(mem_reg_r1_0_63_8_8_i_3_0[2]),
        .I4(\ld_b_reg[0] ),
        .I5(h_addr),
        .O(mem_reg_r1_0_63_0_0_i_13_n_0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hE)) 
    mem_reg_r1_0_63_0_0_i_14
       (.I0(mem_reg_r1_0_63_0_0_i_7[0]),
        .I1(mem_reg_r1_0_63_0_0_i_7[1]),
        .O(\ld_widx_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h04040440)) 
    mem_reg_r1_0_63_0_0_i_15
       (.I0(\ld_widx_reg[6] ),
        .I1(mem_reg_r1_0_63_0_0_i_7[3]),
        .I2(mem_reg_r1_0_63_0_0_i_7[2]),
        .I3(mem_reg_r1_0_63_0_0_i_7[0]),
        .I4(mem_reg_r1_0_63_0_0_i_7[1]),
        .O(h_sel));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h000001FF)) 
    mem_reg_r1_0_63_0_0_i_16
       (.I0(mem_reg_r1_0_63_0_0_i_7[1]),
        .I1(mem_reg_r1_0_63_0_0_i_7[0]),
        .I2(mem_reg_r1_0_63_0_0_i_7[2]),
        .I3(mem_reg_r1_0_63_0_0_i_7[3]),
        .I4(\ld_widx_reg[6] ),
        .O(mem_reg_r1_0_63_0_0_i_16_n_0));
  LUT6 #(
    .INIT(64'hFEEEEEEE00000000)) 
    mem_reg_r1_0_63_0_0_i_17
       (.I0(mem_reg_r1_0_63_0_0_i_7[5]),
        .I1(mem_reg_r1_0_63_0_0_i_7[4]),
        .I2(mem_reg_r1_0_63_0_0_i_7[3]),
        .I3(\ld_widx_reg[0] ),
        .I4(mem_reg_r1_0_63_0_0_i_7[2]),
        .I5(mem_reg_r1_0_63_0_0_i_7[6]),
        .O(h_addr));
  LUT2 #(
    .INIT(4'h2)) 
    mem_reg_r1_0_63_0_0_i_9
       (.I0(mem_reg_r1_0_63_0_0_i_13_n_0),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .O(\ld_b_reg[0]_2 ));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_10_10
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[10]),
        .DPO(hdata[10]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_10_10_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_11_11
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[11]),
        .DPO(hdata[11]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_11_11_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_12_12
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[12]),
        .DPO(hdata[12]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_12_12_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_13_13
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[13]),
        .DPO(hdata[13]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_13_13_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_14_14
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[14]),
        .DPO(hdata[14]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_14_14_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_15_15
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[15]),
        .DPO(hdata[15]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_15_15_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_16_16
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[0]),
        .DPO(hdata[16]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_16_16_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_17_17
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[1]),
        .DPO(hdata[17]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_17_17_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_18_18
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[2]),
        .DPO(hdata[18]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_18_18_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_19_19
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[3]),
        .DPO(hdata[19]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_19_19_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_1_1
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[1]),
        .DPO(hdata[1]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_1_1_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_20_20
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[4]),
        .DPO(hdata[20]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_20_20_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_21_21
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[5]),
        .DPO(hdata[21]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_21_21_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_22_22
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[6]),
        .DPO(hdata[22]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_22_22_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_23_23
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[7]),
        .DPO(hdata[23]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_23_23_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_24_24
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[8]),
        .DPO(hdata[24]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_24_24_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_25_25
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[9]),
        .DPO(hdata[25]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_25_25_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_26_26
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[10]),
        .DPO(hdata[26]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_26_26_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_27_27
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[11]),
        .DPO(hdata[27]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_27_27_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_28_28
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[12]),
        .DPO(hdata[28]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_28_28_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_29_29
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[13]),
        .DPO(hdata[29]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_29_29_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_2_2
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[2]),
        .DPO(hdata[2]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_2_2_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_30_30
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[14]),
        .DPO(hdata[30]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_30_30_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_31_31
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[15]),
        .DPO(hdata[31]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_31_31_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_3_3
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[3]),
        .DPO(hdata[3]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_3_3_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_4_4
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[4]),
        .DPO(hdata[4]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_4_4_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_5_5
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[5]),
        .DPO(hdata[5]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_5_5_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_6_6
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[6]),
        .DPO(hdata[6]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_6_6_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_7_7
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[7]),
        .DPO(hdata[7]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_8_8
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[8]),
        .DPO(hdata[8]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_8_8_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    mem_reg_r1_0_63_8_8_i_3
       (.I0(mem_reg_r1_0_63_0_0_i_13_n_0),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .O(\ld_b_reg[0]_1 ));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r1" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r1_0_63_9_9
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[9]),
        .DPO(hdata[9]),
        .DPRA0(\asm_w_reg[7] [2]),
        .DPRA1(\asm_w_reg[7] [3]),
        .DPRA2(\asm_w_reg[7] [4]),
        .DPRA3(\asm_w_reg[7] [5]),
        .DPRA4(\asm_w_reg[7] [6]),
        .DPRA5(\asm_w_reg[7] [7]),
        .SPO(NLW_mem_reg_r1_0_63_9_9_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_0_0
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[0]),
        .DPO(rdata0[0]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_0_0_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_10_10
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[10]),
        .DPO(rdata0[10]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_10_10_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_11_11
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[11]),
        .DPO(rdata0[11]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_11_11_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_12_12
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[12]),
        .DPO(rdata0[12]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_12_12_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_13_13
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[13]),
        .DPO(rdata0[13]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_13_13_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_14_14
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[14]),
        .DPO(rdata0[14]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_14_14_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_15_15
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[15]),
        .DPO(rdata0[15]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_15_15_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "16" *) 
  (* ram_slice_end = "16" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_16_16
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[0]),
        .DPO(rdata0[16]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_16_16_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "17" *) 
  (* ram_slice_end = "17" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_17_17
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[1]),
        .DPO(rdata0[17]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_17_17_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "18" *) 
  (* ram_slice_end = "18" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_18_18
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[2]),
        .DPO(rdata0[18]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_18_18_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "19" *) 
  (* ram_slice_end = "19" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_19_19
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[3]),
        .DPO(rdata0[19]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_19_19_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_1_1
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[1]),
        .DPO(rdata0[1]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_1_1_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "20" *) 
  (* ram_slice_end = "20" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_20_20
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[4]),
        .DPO(rdata0[20]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_20_20_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "21" *) 
  (* ram_slice_end = "21" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_21_21
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[5]),
        .DPO(rdata0[21]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_21_21_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "22" *) 
  (* ram_slice_end = "22" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_22_22
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[6]),
        .DPO(rdata0[22]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_22_22_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "23" *) 
  (* ram_slice_end = "23" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_23_23
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[7]),
        .DPO(rdata0[23]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_23_23_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[2]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "24" *) 
  (* ram_slice_end = "24" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_24_24
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[8]),
        .DPO(rdata0[24]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_24_24_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "25" *) 
  (* ram_slice_end = "25" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_25_25
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[9]),
        .DPO(rdata0[25]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_25_25_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "26" *) 
  (* ram_slice_end = "26" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_26_26
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[10]),
        .DPO(rdata0[26]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_26_26_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "27" *) 
  (* ram_slice_end = "27" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_27_27
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[11]),
        .DPO(rdata0[27]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_27_27_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "28" *) 
  (* ram_slice_end = "28" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_28_28
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[12]),
        .DPO(rdata0[28]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_28_28_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "29" *) 
  (* ram_slice_end = "29" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_29_29
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[13]),
        .DPO(rdata0[29]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_29_29_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_2_2
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[2]),
        .DPO(rdata0[2]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_2_2_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "30" *) 
  (* ram_slice_end = "30" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_30_30
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[14]),
        .DPO(rdata0[30]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_30_30_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "31" *) 
  (* ram_slice_end = "31" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_31_31
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[15]),
        .DPO(rdata0[31]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_31_31_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[3]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_3_3
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[3]),
        .DPO(rdata0[3]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_3_3_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_4_4
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[4]),
        .DPO(rdata0[4]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_4_4_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_5_5
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[5]),
        .DPO(rdata0[5]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_5_5_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_6_6
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[6]),
        .DPO(rdata0[6]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_6_6_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_7_7
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[7]),
        .DPO(rdata0[7]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_7_7_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[0]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_8_8
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[8]),
        .DPO(rdata0[8]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_8_8_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank0/mem_reg_r2" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM64X1D #(
    .INIT(64'h0000000000000000)) 
    mem_reg_r2_0_63_9_9
       (.A0(wa0[0]),
        .A1(wa0[1]),
        .A2(wa0[2]),
        .A3(wa0[3]),
        .A4(wa0[4]),
        .A5(wa0[5]),
        .D(wd0[9]),
        .DPO(rdata0[9]),
        .DPRA0(Q[0]),
        .DPRA1(Q[1]),
        .DPRA2(Q[2]),
        .DPRA3(Q[3]),
        .DPRA4(Q[4]),
        .DPRA5(Q[5]),
        .SPO(NLW_mem_reg_r2_0_63_9_9_SPO_UNCONNECTED),
        .WCLK(aclk),
        .WE(we0[1]));
  LUT6 #(
    .INIT(64'hBF8FB383BC8CB080)) 
    pw_w_reg_r1_0_15_0_7_i_2
       (.I0(pw_w_reg_r8_0_15_0_7[15]),
        .I1(mem_reg_r1_0_63_8_8_i_3_0[0]),
        .I2(mem_reg_r1_0_63_8_8_i_3_0[1]),
        .I3(pw_w_reg_r8_0_15_0_7[23]),
        .I4(pw_w_reg_r8_0_15_0_7[31]),
        .I5(pw_w_reg_r8_0_15_0_7[7]),
        .O(h_data[7]));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[0]),
        .Q(rdata[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[10] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[10]),
        .Q(rdata[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[11] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[11]),
        .Q(rdata[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[12] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[12]),
        .Q(rdata[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[13] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[13]),
        .Q(rdata[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[14] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[14]),
        .Q(rdata[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[15] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[15]),
        .Q(rdata[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[16] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[16]),
        .Q(rdata[16]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[17] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[17]),
        .Q(rdata[17]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[18] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[18]),
        .Q(rdata[18]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[19] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[19]),
        .Q(rdata[19]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[1]),
        .Q(rdata[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[20] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[20]),
        .Q(rdata[20]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[21] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[21]),
        .Q(rdata[21]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[22] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[22]),
        .Q(rdata[22]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[23] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[23]),
        .Q(rdata[23]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[24] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[24]),
        .Q(rdata[24]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[25] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[25]),
        .Q(rdata[25]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[26] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[26]),
        .Q(rdata[26]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[27] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[27]),
        .Q(rdata[27]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[28] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[28]),
        .Q(rdata[28]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[29] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[29]),
        .Q(rdata[29]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[2]),
        .Q(rdata[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[30] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[30]),
        .Q(rdata[30]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[31] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[31]),
        .Q(rdata[31]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[3]),
        .Q(rdata[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[4]),
        .Q(rdata[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[5]),
        .Q(rdata[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[6]),
        .Q(rdata[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[7]),
        .Q(rdata[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[8]),
        .Q(rdata[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \rdata_reg[9] 
       (.C(aclk),
        .CE(1'b1),
        .D(rdata0[9]),
        .Q(rdata[9]),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "pp_bram" *) 
module design_1_dw_conv_accelerator_0_0_pp_bram_0
   (DOUTADOUT,
    DOUTBDOUT,
    S,
    A,
    mem_reg_0,
    CO,
    O,
    mem_reg_1,
    mem_reg_2,
    aclk,
    Q,
    ADDRBWRADDR,
    DINADIN,
    WEBWE,
    w_flat08_out,
    mode_sel,
    w_flat02_out,
    w_flat,
    \g_mul[4].pr_reg[2] ,
    \g_mul[4].pr_reg[3]_i_2 ,
    \g_mul[4].pr[15]_i_14 ,
    \g_mul[4].pr[15]_i_13 ,
    \g_mul[4].pr[15]_i_12 ,
    \g_mul[4].pr[15]_i_15 ,
    \g_mul[4].pr[15]_i_17 ,
    \g_mul[4].pr[15]_i_25 ,
    \g_mul[4].pr[15]_i_9 ,
    \g_mul[4].pr[15]_i_9_0 ,
    DI,
    \g_mul[4].pr[11]_i_15 );
  output [15:0]DOUTADOUT;
  output [15:0]DOUTBDOUT;
  output [2:0]S;
  output [7:0]A;
  output [2:0]mem_reg_0;
  output [0:0]CO;
  output [7:0]O;
  output [0:0]mem_reg_1;
  output [0:0]mem_reg_2;
  input aclk;
  input [5:0]Q;
  input [5:0]ADDRBWRADDR;
  input [15:0]DINADIN;
  input [3:0]WEBWE;
  input [5:0]w_flat08_out;
  input mode_sel;
  input [5:0]w_flat02_out;
  input [7:0]w_flat;
  input \g_mul[4].pr_reg[2] ;
  input \g_mul[4].pr_reg[3]_i_2 ;
  input \g_mul[4].pr[15]_i_14 ;
  input \g_mul[4].pr[15]_i_13 ;
  input \g_mul[4].pr[15]_i_12 ;
  input \g_mul[4].pr[15]_i_15 ;
  input \g_mul[4].pr[15]_i_17 ;
  input \g_mul[4].pr[15]_i_25 ;
  input \g_mul[4].pr[15]_i_9 ;
  input \g_mul[4].pr[15]_i_9_0 ;
  input [4:0]DI;
  input [1:0]\g_mul[4].pr[11]_i_15 ;

  wire [7:0]A;
  wire [5:0]ADDRBWRADDR;
  wire [0:0]CO;
  wire [4:0]DI;
  wire [15:0]DINADIN;
  wire [15:0]DOUTADOUT;
  wire [15:0]DOUTBDOUT;
  wire [7:0]O;
  wire [5:0]Q;
  wire [2:0]S;
  wire [3:0]WEBWE;
  wire aclk;
  wire [1:0]\g_mul[4].pr[11]_i_15 ;
  wire \g_mul[4].pr[15]_i_12 ;
  wire \g_mul[4].pr[15]_i_13 ;
  wire \g_mul[4].pr[15]_i_14 ;
  wire \g_mul[4].pr[15]_i_15 ;
  wire \g_mul[4].pr[15]_i_16_n_0 ;
  wire \g_mul[4].pr[15]_i_17 ;
  wire \g_mul[4].pr[15]_i_18_n_0 ;
  wire \g_mul[4].pr[15]_i_19_n_0 ;
  wire \g_mul[4].pr[15]_i_20_n_0 ;
  wire \g_mul[4].pr[15]_i_21_n_0 ;
  wire \g_mul[4].pr[15]_i_22_n_0 ;
  wire \g_mul[4].pr[15]_i_23_n_0 ;
  wire \g_mul[4].pr[15]_i_25 ;
  wire \g_mul[4].pr[15]_i_26_n_0 ;
  wire \g_mul[4].pr[15]_i_9 ;
  wire \g_mul[4].pr[15]_i_9_0 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_1 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_2 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_3 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_4 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_5 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_6 ;
  wire \g_mul[4].pr_reg[15]_i_8_n_7 ;
  wire \g_mul[4].pr_reg[2] ;
  wire \g_mul[4].pr_reg[3]_i_2 ;
  wire [2:0]mem_reg_0;
  wire [0:0]mem_reg_1;
  wire [0:0]mem_reg_2;
  wire mode_sel;
  wire [7:0]w_flat;
  wire [5:0]w_flat02_out;
  wire [5:0]w_flat08_out;
  wire [15:0]NLW_mem_reg_CASDINA_UNCONNECTED;
  wire [15:0]NLW_mem_reg_CASDINB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_CASDINPA_UNCONNECTED;
  wire [1:0]NLW_mem_reg_CASDINPB_UNCONNECTED;
  wire [15:0]NLW_mem_reg_CASDOUTA_UNCONNECTED;
  wire [15:0]NLW_mem_reg_CASDOUTB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_CASDOUTPA_UNCONNECTED;
  wire [1:0]NLW_mem_reg_CASDOUTPB_UNCONNECTED;
  wire [1:0]NLW_mem_reg_DOUTPADOUTP_UNCONNECTED;
  wire [1:0]NLW_mem_reg_DOUTPBDOUTP_UNCONNECTED;

  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[4].pr[11]_i_21 
       (.I0(A[6]),
        .I1(w_flat08_out[1]),
        .I2(mode_sel),
        .I3(w_flat02_out[1]),
        .I4(w_flat[2]),
        .I5(A[7]),
        .O(mem_reg_1));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[4].pr[15]_i_16 
       (.I0(A[1]),
        .I1(w_flat08_out[5]),
        .I2(mode_sel),
        .I3(w_flat02_out[5]),
        .O(\g_mul[4].pr[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h57F7)) 
    \g_mul[4].pr[15]_i_18 
       (.I0(A[0]),
        .I1(w_flat08_out[5]),
        .I2(mode_sel),
        .I3(w_flat02_out[5]),
        .O(\g_mul[4].pr[15]_i_18_n_0 ));
  LUT5 #(
    .INIT(32'h738CC0C0)) 
    \g_mul[4].pr[15]_i_19 
       (.I0(A[5]),
        .I1(A[6]),
        .I2(w_flat[7]),
        .I3(A[7]),
        .I4(w_flat[6]),
        .O(\g_mul[4].pr[15]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[4].pr[15]_i_20 
       (.I0(A[4]),
        .I1(A[5]),
        .I2(w_flat[7]),
        .I3(A[6]),
        .I4(w_flat[6]),
        .O(\g_mul[4].pr[15]_i_20_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[4].pr[15]_i_21 
       (.I0(A[3]),
        .I1(A[4]),
        .I2(w_flat[7]),
        .I3(A[5]),
        .I4(w_flat[6]),
        .O(\g_mul[4].pr[15]_i_21_n_0 ));
  LUT5 #(
    .INIT(32'h8C733F3F)) 
    \g_mul[4].pr[15]_i_22 
       (.I0(A[2]),
        .I1(A[3]),
        .I2(w_flat[7]),
        .I3(A[4]),
        .I4(w_flat[6]),
        .O(\g_mul[4].pr[15]_i_22_n_0 ));
  LUT5 #(
    .INIT(32'h9F606060)) 
    \g_mul[4].pr[15]_i_23 
       (.I0(A[1]),
        .I1(A[2]),
        .I2(w_flat[7]),
        .I3(A[3]),
        .I4(w_flat[6]),
        .O(\g_mul[4].pr[15]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[4].pr[15]_i_26 
       (.I0(A[0]),
        .I1(w_flat08_out[4]),
        .I2(mode_sel),
        .I3(w_flat02_out[4]),
        .O(\g_mul[4].pr[15]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'h02A2FFFF5555FFFF)) 
    \g_mul[4].pr[15]_i_31 
       (.I0(A[6]),
        .I1(w_flat08_out[3]),
        .I2(mode_sel),
        .I3(w_flat02_out[3]),
        .I4(w_flat[5]),
        .I5(A[7]),
        .O(mem_reg_2));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[4].pr[2]_i_13 
       (.I0(A[2]),
        .I1(\g_mul[4].pr_reg[2] ),
        .I2(A[1]),
        .I3(w_flat[1]),
        .I4(A[0]),
        .I5(w_flat[2]),
        .O(S[2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[4].pr[2]_i_14 
       (.I0(A[0]),
        .I1(w_flat[2]),
        .I2(A[1]),
        .I3(w_flat[1]),
        .I4(w_flat[0]),
        .I5(A[2]),
        .O(S[1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[4].pr[2]_i_16 
       (.I0(A[0]),
        .I1(w_flat08_out[0]),
        .I2(mode_sel),
        .I3(w_flat02_out[0]),
        .O(S[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_18 
       (.I0(DOUTADOUT[4]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_13 ),
        .O(A[4]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_20 
       (.I0(DOUTADOUT[5]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_12 ),
        .O(A[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_22 
       (.I0(DOUTADOUT[6]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_9 ),
        .O(A[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_23 
       (.I0(DOUTADOUT[3]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_14 ),
        .O(A[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_24 
       (.I0(DOUTADOUT[2]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_15 ),
        .O(A[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_25 
       (.I0(DOUTADOUT[1]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_17 ),
        .O(A[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_26 
       (.I0(DOUTADOUT[0]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_25 ),
        .O(A[0]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \g_mul[4].pr[2]_i_28 
       (.I0(DOUTADOUT[7]),
        .I1(mode_sel),
        .I2(\g_mul[4].pr[15]_i_9_0 ),
        .O(A[7]));
  LUT6 #(
    .INIT(64'h99C369C399339933)) 
    \g_mul[4].pr[3]_i_14 
       (.I0(A[2]),
        .I1(\g_mul[4].pr_reg[3]_i_2 ),
        .I2(A[1]),
        .I3(w_flat[4]),
        .I4(A[0]),
        .I5(w_flat[5]),
        .O(mem_reg_0[2]));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    \g_mul[4].pr[3]_i_15 
       (.I0(A[0]),
        .I1(w_flat[5]),
        .I2(A[1]),
        .I3(w_flat[4]),
        .I4(w_flat[3]),
        .I5(A[2]),
        .O(mem_reg_0[1]));
  LUT4 #(
    .INIT(16'hA808)) 
    \g_mul[4].pr[3]_i_17 
       (.I0(A[0]),
        .I1(w_flat08_out[2]),
        .I2(mode_sel),
        .I3(w_flat02_out[2]),
        .O(mem_reg_0[0]));
  CARRY8 \g_mul[4].pr_reg[15]_i_8 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({CO,\g_mul[4].pr_reg[15]_i_8_n_1 ,\g_mul[4].pr_reg[15]_i_8_n_2 ,\g_mul[4].pr_reg[15]_i_8_n_3 ,\g_mul[4].pr_reg[15]_i_8_n_4 ,\g_mul[4].pr_reg[15]_i_8_n_5 ,\g_mul[4].pr_reg[15]_i_8_n_6 ,\g_mul[4].pr_reg[15]_i_8_n_7 }),
        .DI({DI[4:1],\g_mul[4].pr[15]_i_16_n_0 ,DI[0],\g_mul[4].pr[15]_i_18_n_0 ,1'b0}),
        .O(O),
        .S({\g_mul[4].pr[15]_i_19_n_0 ,\g_mul[4].pr[15]_i_20_n_0 ,\g_mul[4].pr[15]_i_21_n_0 ,\g_mul[4].pr[15]_i_22_n_0 ,\g_mul[4].pr[15]_i_23_n_0 ,\g_mul[4].pr[11]_i_15 ,\g_mul[4].pr[15]_i_26_n_0 }));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8_p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8_p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RDADDR_COLLISION_HWCONFIG = "DELAYED_WRITE" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "dw_conv_top/u_bank1/mem_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "63" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "31" *) 
  RAMB18E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("COMMON"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .INITP_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INITP_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_00(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_01(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_02(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_03(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_04(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_05(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_06(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_07(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_08(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_09(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_0F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_10(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_11(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_12(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_13(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_14(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_15(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_16(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_17(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_18(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_19(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_1F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_20(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_21(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_22(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_23(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_24(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_25(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_26(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_27(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_28(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_29(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_2F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_30(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_31(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_32(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_33(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_34(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_35(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_36(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_37(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_38(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_39(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3A(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3B(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3C(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3D(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3E(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_3F(256'h0000000000000000000000000000000000000000000000000000000000000000),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(36),
    .READ_WIDTH_B(0),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("READ_FIRST"),
    .WRITE_WIDTH_A(0),
    .WRITE_WIDTH_B(36)) 
    mem_reg
       (.ADDRARDADDR({1'b0,1'b0,1'b0,Q,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({1'b0,1'b0,1'b0,ADDRBWRADDR,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA(NLW_mem_reg_CASDINA_UNCONNECTED[15:0]),
        .CASDINB(NLW_mem_reg_CASDINB_UNCONNECTED[15:0]),
        .CASDINPA(NLW_mem_reg_CASDINPA_UNCONNECTED[1:0]),
        .CASDINPB(NLW_mem_reg_CASDINPB_UNCONNECTED[1:0]),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(NLW_mem_reg_CASDOUTA_UNCONNECTED[15:0]),
        .CASDOUTB(NLW_mem_reg_CASDOUTB_UNCONNECTED[15:0]),
        .CASDOUTPA(NLW_mem_reg_CASDOUTPA_UNCONNECTED[1:0]),
        .CASDOUTPB(NLW_mem_reg_CASDOUTPB_UNCONNECTED[1:0]),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CLKARDCLK(aclk),
        .CLKBWRCLK(aclk),
        .DINADIN(DINADIN),
        .DINBDIN(DINADIN),
        .DINPADINP({1'b1,1'b1}),
        .DINPBDINP({1'b1,1'b1}),
        .DOUTADOUT(DOUTADOUT),
        .DOUTBDOUT(DOUTBDOUT),
        .DOUTPADOUTP(NLW_mem_reg_DOUTPADOUTP_UNCONNECTED[1:0]),
        .DOUTPBDOUTP(NLW_mem_reg_DOUTPBDOUTP_UNCONNECTED[1:0]),
        .ENARDEN(1'b1),
        .ENBWREN(1'b1),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SLEEP(1'b0),
        .WEA({1'b0,1'b0}),
        .WEBWE(WEBWE));
endmodule

(* ORIG_REF_NAME = "quant_relu" *) 
module design_1_dw_conv_accelerator_0_0_quant_relu
   (ADDRBWRADDR,
    DINADIN,
    we0,
    wd0,
    WEBWE,
    \out_tag_reg[7]__0_0 ,
    aclk,
    \out_tag_reg[6]__0_0 ,
    \out_tag_reg[5]__0_0 ,
    \out_tag_reg[4]__0_0 ,
    \out_tag_reg[3]__0_0 ,
    \out_tag_reg[2]__0_0 ,
    \out_tag_reg[1]__0_0 ,
    \out_tag_reg[0]__0_0 ,
    pe_tag,
    Q,
    \dout_reg[6]_0 ,
    \dout_reg[5]_0 ,
    \dout_reg[4]_0 ,
    \dout_reg[3]_0 ,
    \dout_reg[2]_0 ,
    \dout_reg[1]_0 ,
    \dout_reg[0]_0 ,
    out_valid_reg_0,
    \dout_reg[7]_0 ,
    \rdata_reg[31] ,
    \rdata_reg[31]_0 ,
    idle,
    \rdata_reg[23] ,
    h_data,
    q_d1);
  output [5:0]ADDRBWRADDR;
  output [15:0]DINADIN;
  output [3:0]we0;
  output [7:0]wd0;
  output [3:0]WEBWE;
  input \out_tag_reg[7]__0_0 ;
  input aclk;
  input \out_tag_reg[6]__0_0 ;
  input \out_tag_reg[5]__0_0 ;
  input \out_tag_reg[4]__0_0 ;
  input \out_tag_reg[3]__0_0 ;
  input \out_tag_reg[2]__0_0 ;
  input \out_tag_reg[1]__0_0 ;
  input \out_tag_reg[0]__0_0 ;
  input [0:0]pe_tag;
  input [0:0]Q;
  input \dout_reg[6]_0 ;
  input \dout_reg[5]_0 ;
  input \dout_reg[4]_0 ;
  input \dout_reg[3]_0 ;
  input \dout_reg[2]_0 ;
  input \dout_reg[1]_0 ;
  input \dout_reg[0]_0 ;
  input out_valid_reg_0;
  input \dout_reg[7]_0 ;
  input \rdata_reg[31] ;
  input \rdata_reg[31]_0 ;
  input idle;
  input \rdata_reg[23] ;
  input [7:0]h_data;
  input [7:0]q_d1;

  wire [5:0]ADDRBWRADDR;
  wire [15:0]DINADIN;
  wire [0:0]Q;
  wire [3:0]WEBWE;
  wire aclk;
  wire \dout_reg[0]_0 ;
  wire \dout_reg[1]_0 ;
  wire \dout_reg[2]_0 ;
  wire \dout_reg[3]_0 ;
  wire \dout_reg[4]_0 ;
  wire \dout_reg[5]_0 ;
  wire \dout_reg[6]_0 ;
  wire \dout_reg[7]_0 ;
  wire [7:0]h_data;
  wire idle;
  wire \out_tag_reg[0]__0_0 ;
  wire \out_tag_reg[1]__0_0 ;
  wire \out_tag_reg[2]__0_0 ;
  wire \out_tag_reg[3]__0_0 ;
  wire \out_tag_reg[4]__0_0 ;
  wire \out_tag_reg[5]__0_0 ;
  wire \out_tag_reg[6]__0_0 ;
  wire \out_tag_reg[7]__0_0 ;
  wire out_valid_reg_0;
  wire [0:0]pe_tag;
  wire [7:0]q_d1;
  wire [8:6]q_tag;
  wire q_valid;
  wire \rdata_reg[23] ;
  wire \rdata_reg[31] ;
  wire \rdata_reg[31]_0 ;
  wire [7:0]wd0;
  wire [3:0]we0;

  FDRE \dout_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[0]_0 ),
        .Q(DINADIN[0]),
        .R(Q));
  FDRE \dout_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[1]_0 ),
        .Q(DINADIN[1]),
        .R(Q));
  FDRE \dout_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[2]_0 ),
        .Q(DINADIN[2]),
        .R(Q));
  FDRE \dout_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[3]_0 ),
        .Q(DINADIN[3]),
        .R(Q));
  FDRE \dout_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[4]_0 ),
        .Q(DINADIN[4]),
        .R(Q));
  FDRE \dout_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[5]_0 ),
        .Q(DINADIN[5]),
        .R(Q));
  FDRE \dout_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[6]_0 ),
        .Q(DINADIN[6]),
        .R(Q));
  FDRE \dout_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[7]_0 ),
        .Q(DINADIN[7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_1
       (.I0(q_d1[7]),
        .I1(q_tag[8]),
        .I2(DINADIN[7]),
        .O(DINADIN[15]));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    mem_reg_i_10
       (.I0(q_valid),
        .I1(q_tag[7]),
        .I2(q_tag[8]),
        .I3(q_tag[6]),
        .O(WEBWE[2]));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT4 #(
    .INIT(16'h0200)) 
    mem_reg_i_11
       (.I0(q_valid),
        .I1(q_tag[7]),
        .I2(q_tag[8]),
        .I3(q_tag[6]),
        .O(WEBWE[1]));
  (* SOFT_HLUTNM = "soft_lutpair178" *) 
  LUT4 #(
    .INIT(16'h0002)) 
    mem_reg_i_12
       (.I0(q_valid),
        .I1(q_tag[7]),
        .I2(q_tag[8]),
        .I3(q_tag[6]),
        .O(WEBWE[0]));
  (* SOFT_HLUTNM = "soft_lutpair179" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_2
       (.I0(q_d1[6]),
        .I1(q_tag[8]),
        .I2(DINADIN[6]),
        .O(DINADIN[14]));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_3
       (.I0(q_d1[5]),
        .I1(q_tag[8]),
        .I2(DINADIN[5]),
        .O(DINADIN[13]));
  (* SOFT_HLUTNM = "soft_lutpair180" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_4
       (.I0(q_d1[4]),
        .I1(q_tag[8]),
        .I2(DINADIN[4]),
        .O(DINADIN[12]));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_5
       (.I0(q_d1[3]),
        .I1(q_tag[8]),
        .I2(DINADIN[3]),
        .O(DINADIN[11]));
  (* SOFT_HLUTNM = "soft_lutpair181" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_6
       (.I0(q_d1[2]),
        .I1(q_tag[8]),
        .I2(DINADIN[2]),
        .O(DINADIN[10]));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_7
       (.I0(q_d1[1]),
        .I1(q_tag[8]),
        .I2(DINADIN[1]),
        .O(DINADIN[9]));
  (* SOFT_HLUTNM = "soft_lutpair182" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    mem_reg_i_8
       (.I0(q_d1[0]),
        .I1(q_tag[8]),
        .I2(DINADIN[0]),
        .O(DINADIN[8]));
  (* SOFT_HLUTNM = "soft_lutpair177" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    mem_reg_i_9
       (.I0(q_valid),
        .I1(q_tag[7]),
        .I2(q_tag[8]),
        .I3(q_tag[6]),
        .O(WEBWE[3]));
  LUT6 #(
    .INIT(64'h202020202F202020)) 
    mem_reg_r1_0_63_0_0_i_2
       (.I0(\rdata_reg[23] ),
        .I1(\rdata_reg[31]_0 ),
        .I2(idle),
        .I3(q_valid),
        .I4(q_tag[8]),
        .I5(q_tag[6]),
        .O(we0[0]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_10_10_i_1
       (.I0(h_data[2]),
        .I1(idle),
        .I2(q_d1[2]),
        .I3(q_tag[8]),
        .I4(DINADIN[2]),
        .O(wd0[2]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_11_11_i_1
       (.I0(h_data[3]),
        .I1(idle),
        .I2(q_d1[3]),
        .I3(q_tag[8]),
        .I4(DINADIN[3]),
        .O(wd0[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_12_12_i_1
       (.I0(h_data[4]),
        .I1(idle),
        .I2(q_d1[4]),
        .I3(q_tag[8]),
        .I4(DINADIN[4]),
        .O(wd0[4]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_13_13_i_1
       (.I0(h_data[5]),
        .I1(idle),
        .I2(q_d1[5]),
        .I3(q_tag[8]),
        .I4(DINADIN[5]),
        .O(wd0[5]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_14_14_i_1
       (.I0(h_data[6]),
        .I1(idle),
        .I2(q_d1[6]),
        .I3(q_tag[8]),
        .I4(DINADIN[6]),
        .O(wd0[6]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_15_15_i_1
       (.I0(h_data[7]),
        .I1(idle),
        .I2(q_d1[7]),
        .I3(q_tag[8]),
        .I4(DINADIN[7]),
        .O(wd0[7]));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    mem_reg_r1_0_63_16_16_i_1
       (.I0(\rdata_reg[23] ),
        .I1(\rdata_reg[31]_0 ),
        .I2(idle),
        .I3(q_valid),
        .I4(q_tag[8]),
        .I5(q_tag[6]),
        .O(we0[2]));
  LUT6 #(
    .INIT(64'h8F80808080808080)) 
    mem_reg_r1_0_63_24_24_i_1
       (.I0(\rdata_reg[31] ),
        .I1(\rdata_reg[31]_0 ),
        .I2(idle),
        .I3(q_valid),
        .I4(q_tag[8]),
        .I5(q_tag[6]),
        .O(we0[3]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_8_8_i_1
       (.I0(h_data[0]),
        .I1(idle),
        .I2(q_d1[0]),
        .I3(q_tag[8]),
        .I4(DINADIN[0]),
        .O(wd0[0]));
  LUT6 #(
    .INIT(64'h202020202F202020)) 
    mem_reg_r1_0_63_8_8_i_2
       (.I0(\rdata_reg[31] ),
        .I1(\rdata_reg[31]_0 ),
        .I2(idle),
        .I3(q_valid),
        .I4(q_tag[8]),
        .I5(q_tag[6]),
        .O(we0[1]));
  LUT5 #(
    .INIT(32'hB8BBB888)) 
    mem_reg_r1_0_63_9_9_i_1
       (.I0(h_data[1]),
        .I1(idle),
        .I2(q_d1[1]),
        .I3(q_tag[8]),
        .I4(DINADIN[1]),
        .O(wd0[1]));
  FDRE \out_tag_reg[0]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[0]__0_0 ),
        .Q(ADDRBWRADDR[0]),
        .R(1'b0));
  FDRE \out_tag_reg[1]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[1]__0_0 ),
        .Q(ADDRBWRADDR[1]),
        .R(1'b0));
  FDRE \out_tag_reg[2]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[2]__0_0 ),
        .Q(ADDRBWRADDR[2]),
        .R(1'b0));
  FDRE \out_tag_reg[3]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[3]__0_0 ),
        .Q(ADDRBWRADDR[3]),
        .R(1'b0));
  FDRE \out_tag_reg[4]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[4]__0_0 ),
        .Q(ADDRBWRADDR[4]),
        .R(1'b0));
  FDRE \out_tag_reg[5]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[5]__0_0 ),
        .Q(ADDRBWRADDR[5]),
        .R(1'b0));
  FDRE \out_tag_reg[6]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[6]__0_0 ),
        .Q(q_tag[6]),
        .R(1'b0));
  FDRE \out_tag_reg[7]__0 
       (.C(aclk),
        .CE(1'b1),
        .D(\out_tag_reg[7]__0_0 ),
        .Q(q_tag[7]),
        .R(1'b0));
  FDRE \out_tag_reg[8] 
       (.C(aclk),
        .CE(1'b1),
        .D(pe_tag),
        .Q(q_tag[8]),
        .R(1'b0));
  FDRE out_valid_reg
       (.C(aclk),
        .CE(1'b1),
        .D(out_valid_reg_0),
        .Q(q_valid),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "quant_relu" *) 
module design_1_dw_conv_accelerator_0_0_quant_relu_1
   (q_d1,
    \dout_reg[0]_0 ,
    \dout_reg[6]_0 ,
    aclk,
    \dout_reg[5]_0 ,
    \dout_reg[4]_0 ,
    \dout_reg[3]_0 ,
    \dout_reg[2]_0 ,
    \dout_reg[1]_0 ,
    \dout_reg[0]_1 ,
    \dout_reg[7]_0 );
  output [7:0]q_d1;
  input [0:0]\dout_reg[0]_0 ;
  input \dout_reg[6]_0 ;
  input aclk;
  input \dout_reg[5]_0 ;
  input \dout_reg[4]_0 ;
  input \dout_reg[3]_0 ;
  input \dout_reg[2]_0 ;
  input \dout_reg[1]_0 ;
  input \dout_reg[0]_1 ;
  input \dout_reg[7]_0 ;

  wire aclk;
  wire [0:0]\dout_reg[0]_0 ;
  wire \dout_reg[0]_1 ;
  wire \dout_reg[1]_0 ;
  wire \dout_reg[2]_0 ;
  wire \dout_reg[3]_0 ;
  wire \dout_reg[4]_0 ;
  wire \dout_reg[5]_0 ;
  wire \dout_reg[6]_0 ;
  wire \dout_reg[7]_0 ;
  wire [7:0]q_d1;

  FDRE \dout_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[0]_1 ),
        .Q(q_d1[0]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[1]_0 ),
        .Q(q_d1[1]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[2]_0 ),
        .Q(q_d1[2]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[3]_0 ),
        .Q(q_d1[3]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[4] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[4]_0 ),
        .Q(q_d1[4]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[5] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[5]_0 ),
        .Q(q_d1[5]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[6] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[6]_0 ),
        .Q(q_d1[6]),
        .R(\dout_reg[0]_0 ));
  FDRE \dout_reg[7] 
       (.C(aclk),
        .CE(1'b1),
        .D(\dout_reg[7]_0 ),
        .Q(q_d1[7]),
        .R(1'b0));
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
