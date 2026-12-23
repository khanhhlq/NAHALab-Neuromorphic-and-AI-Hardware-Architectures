// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Sat Aug 29 05:45:20 2026
// Host        : MSI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/_Workspace/Research/AI_HUY/11.CNN_KR260/cnn_kr260/cnn_kr260.gen/sources_1/bd/design_1/ip/design_1_LeNet5_Conv_IP_0_0_1/design_1_LeNet5_Conv_IP_0_0_sim_netlist.v
// Design      : design_1_LeNet5_Conv_IP_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xck26-sfvc784-2LV-c
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_LeNet5_Conv_IP_0_0,lenet5_conv_ip_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "package_project" *) 
(* X_CORE_INFO = "lenet5_conv_ip_v1_0,Vivado 2025.2" *) 
(* NotValidForBitStream *)
module design_1_LeNet5_Conv_IP_0_0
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
    s_axis_tready,
    s_axis_tdata,
    s_axis_tlast,
    s_axis_tvalid,
    m_axis_tvalid,
    m_axis_tdata,
    m_axis_tlast,
    m_axis_tready);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis:s_axis:s_axi, ASSOCIATED_RESET aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi AWADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 99999001, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [3:0]s_axi_awaddr;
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
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARADDR" *) input [3:0]s_axi_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARPROT" *) input [2:0]s_axi_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARVALID" *) input s_axi_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi ARREADY" *) output s_axi_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RDATA" *) output [31:0]s_axi_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RRESP" *) output [1:0]s_axi_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RVALID" *) output s_axi_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi RREADY" *) input s_axi_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TREADY" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output s_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TDATA" *) input [7:0]s_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TLAST" *) input s_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 s_axis TVALID" *) input s_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TVALID" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output m_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TDATA" *) output [7:0]m_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TLAST" *) output m_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis TREADY" *) input m_axis_tready;

  wire \<const0> ;
  wire aclk;
  wire aresetn;
  wire [3:0]\^m_axis_tdata ;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [3:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [3:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;

  assign m_axis_tdata[7] = \<const0> ;
  assign m_axis_tdata[6] = \<const0> ;
  assign m_axis_tdata[5] = \<const0> ;
  assign m_axis_tdata[4] = \<const0> ;
  assign m_axis_tdata[3:0] = \^m_axis_tdata [3:0];
  assign m_axis_tlast = m_axis_tvalid;
  assign s_axi_bresp[1] = \<const0> ;
  assign s_axi_bresp[0] = \<const0> ;
  assign s_axi_rresp[1] = \<const0> ;
  assign s_axi_rresp[0] = \<const0> ;
  assign s_axi_wready = s_axi_awready;
  GND GND
       (.G(\<const0> ));
  design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0 inst
       (.aclk(aclk),
        .aresetn(aresetn),
        .m_axis_tdata(\^m_axis_tdata ),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid),
        .s_axi_araddr(s_axi_araddr[3:2]),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr[3:2]),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wvalid(s_axi_wvalid),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tready(s_axis_tready),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "conv1_pool1_engine" *) 
module design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine
   (c3s4_start,
    E,
    Q,
    \FSM_sequential_state_reg[0]_0 ,
    \FSM_sequential_state_reg[0]_1 ,
    c3s4_done,
    aclk,
    done_reg_0,
    \FSM_sequential_state_reg[0]_2 );
  output c3s4_start;
  output [0:0]E;
  input [1:0]Q;
  input \FSM_sequential_state_reg[0]_0 ;
  input \FSM_sequential_state_reg[0]_1 ;
  input c3s4_done;
  input aclk;
  input done_reg_0;
  input \FSM_sequential_state_reg[0]_2 ;

  wire [0:0]E;
  wire \FSM_sequential_state[1]_i_1__0_n_0 ;
  wire \FSM_sequential_state[1]_i_2__0_n_0 ;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire \FSM_sequential_state_reg[0]_1 ;
  wire \FSM_sequential_state_reg[0]_2 ;
  wire [1:0]Q;
  wire aclk;
  wire c1s2_done;
  wire c3s4_done;
  wire c3s4_start;
  wire done_i_1__0_n_0;
  wire done_reg_0;
  wire [1:0]state;
  wire [0:0]state__0;
  wire [7:0]weight_cnt;
  wire \weight_cnt[5]_i_2_n_0 ;
  wire \weight_cnt[7]_i_1__0_n_0 ;
  wire \weight_cnt[7]_i_3_n_0 ;
  wire \weight_cnt_reg_n_0_[0] ;
  wire \weight_cnt_reg_n_0_[1] ;
  wire \weight_cnt_reg_n_0_[2] ;
  wire \weight_cnt_reg_n_0_[3] ;
  wire \weight_cnt_reg_n_0_[4] ;
  wire \weight_cnt_reg_n_0_[5] ;
  wire \weight_cnt_reg_n_0_[6] ;
  wire \weight_cnt_reg_n_0_[7] ;

  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(state[1]),
        .O(state__0));
  LUT6 #(
    .INIT(64'hCA0F0A0F0A0F0A0F)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(\FSM_sequential_state_reg[0]_2 ),
        .I1(\FSM_sequential_state[1]_i_2__0_n_0 ),
        .I2(state[1]),
        .I3(state[0]),
        .I4(\weight_cnt_reg_n_0_[1] ),
        .I5(\weight_cnt_reg_n_0_[0] ),
        .O(\FSM_sequential_state[1]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'hF0AAFFCCF0AA00CC)) 
    \FSM_sequential_state[1]_i_1__1 
       (.I0(c1s2_done),
        .I1(\FSM_sequential_state_reg[0]_0 ),
        .I2(\FSM_sequential_state_reg[0]_1 ),
        .I3(Q[1]),
        .I4(Q[0]),
        .I5(c3s4_done),
        .O(E));
  LUT6 #(
    .INIT(64'h0000002000000000)) 
    \FSM_sequential_state[1]_i_2__0 
       (.I0(\weight_cnt_reg_n_0_[4] ),
        .I1(\weight_cnt_reg_n_0_[5] ),
        .I2(\weight_cnt_reg_n_0_[3] ),
        .I3(\weight_cnt_reg_n_0_[2] ),
        .I4(\weight_cnt_reg_n_0_[6] ),
        .I5(\weight_cnt_reg_n_0_[7] ),
        .O(\FSM_sequential_state[1]_i_2__0_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00" *) 
  FDPE \FSM_sequential_state_reg[0] 
       (.C(aclk),
        .CE(\FSM_sequential_state[1]_i_1__0_n_0 ),
        .D(state__0),
        .PRE(done_reg_0),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(aclk),
        .CE(\FSM_sequential_state[1]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(state[0]),
        .Q(state[1]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h40)) 
    c3s4_start_i_1
       (.I0(Q[1]),
        .I1(Q[0]),
        .I2(c1s2_done),
        .O(c3s4_start));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'h8B)) 
    done_i_1__0
       (.I0(c1s2_done),
        .I1(state[1]),
        .I2(state[0]),
        .O(done_i_1__0_n_0));
  FDCE done_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(done_reg_0),
        .D(done_i_1__0_n_0),
        .Q(c1s2_done));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \weight_cnt[0]_i_1__0 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[0] ),
        .O(weight_cnt[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h48)) 
    \weight_cnt[1]_i_1__0 
       (.I0(\weight_cnt_reg_n_0_[0] ),
        .I1(state[1]),
        .I2(\weight_cnt_reg_n_0_[1] ),
        .O(weight_cnt[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h7080)) 
    \weight_cnt[2]_i_1__0 
       (.I0(\weight_cnt_reg_n_0_[0] ),
        .I1(\weight_cnt_reg_n_0_[1] ),
        .I2(state[1]),
        .I3(\weight_cnt_reg_n_0_[2] ),
        .O(weight_cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7F008000)) 
    \weight_cnt[3]_i_1__0 
       (.I0(\weight_cnt_reg_n_0_[1] ),
        .I1(\weight_cnt_reg_n_0_[0] ),
        .I2(\weight_cnt_reg_n_0_[2] ),
        .I3(state[1]),
        .I4(\weight_cnt_reg_n_0_[3] ),
        .O(weight_cnt[3]));
  LUT6 #(
    .INIT(64'h7FFF000080000000)) 
    \weight_cnt[4]_i_1__0 
       (.I0(\weight_cnt_reg_n_0_[2] ),
        .I1(\weight_cnt_reg_n_0_[0] ),
        .I2(\weight_cnt_reg_n_0_[1] ),
        .I3(\weight_cnt_reg_n_0_[3] ),
        .I4(state[1]),
        .I5(\weight_cnt_reg_n_0_[4] ),
        .O(weight_cnt[4]));
  LUT6 #(
    .INIT(64'hDFFF000020000000)) 
    \weight_cnt[5]_i_1__0 
       (.I0(\weight_cnt_reg_n_0_[3] ),
        .I1(\weight_cnt[5]_i_2_n_0 ),
        .I2(\weight_cnt_reg_n_0_[2] ),
        .I3(\weight_cnt_reg_n_0_[4] ),
        .I4(state[1]),
        .I5(\weight_cnt_reg_n_0_[5] ),
        .O(weight_cnt[5]));
  LUT2 #(
    .INIT(4'h7)) 
    \weight_cnt[5]_i_2 
       (.I0(\weight_cnt_reg_n_0_[0] ),
        .I1(\weight_cnt_reg_n_0_[1] ),
        .O(\weight_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h84)) 
    \weight_cnt[6]_i_1__0 
       (.I0(\weight_cnt[7]_i_3_n_0 ),
        .I1(state[1]),
        .I2(\weight_cnt_reg_n_0_[6] ),
        .O(weight_cnt[6]));
  LUT3 #(
    .INIT(8'hE0)) 
    \weight_cnt[7]_i_1__0 
       (.I0(state[1]),
        .I1(\FSM_sequential_state_reg[0]_2 ),
        .I2(state[0]),
        .O(\weight_cnt[7]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hB040)) 
    \weight_cnt[7]_i_2 
       (.I0(\weight_cnt[7]_i_3_n_0 ),
        .I1(\weight_cnt_reg_n_0_[6] ),
        .I2(state[1]),
        .I3(\weight_cnt_reg_n_0_[7] ),
        .O(weight_cnt[7]));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \weight_cnt[7]_i_3 
       (.I0(\weight_cnt_reg_n_0_[4] ),
        .I1(\weight_cnt_reg_n_0_[2] ),
        .I2(\weight_cnt_reg_n_0_[0] ),
        .I3(\weight_cnt_reg_n_0_[1] ),
        .I4(\weight_cnt_reg_n_0_[3] ),
        .I5(\weight_cnt_reg_n_0_[5] ),
        .O(\weight_cnt[7]_i_3_n_0 ));
  FDCE \weight_cnt_reg[0] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[0]),
        .Q(\weight_cnt_reg_n_0_[0] ));
  FDCE \weight_cnt_reg[1] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[1]),
        .Q(\weight_cnt_reg_n_0_[1] ));
  FDCE \weight_cnt_reg[2] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[2]),
        .Q(\weight_cnt_reg_n_0_[2] ));
  FDCE \weight_cnt_reg[3] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[3]),
        .Q(\weight_cnt_reg_n_0_[3] ));
  FDCE \weight_cnt_reg[4] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[4]),
        .Q(\weight_cnt_reg_n_0_[4] ));
  FDCE \weight_cnt_reg[5] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[5]),
        .Q(\weight_cnt_reg_n_0_[5] ));
  FDCE \weight_cnt_reg[6] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[6]),
        .Q(\weight_cnt_reg_n_0_[6] ));
  FDCE \weight_cnt_reg[7] 
       (.C(aclk),
        .CE(\weight_cnt[7]_i_1__0_n_0 ),
        .CLR(done_reg_0),
        .D(weight_cnt[7]),
        .Q(\weight_cnt_reg_n_0_[7] ));
endmodule

(* ORIG_REF_NAME = "conv2_pool2_engine" *) 
module design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine
   (c3s4_done,
    fc_start,
    aclk,
    \FSM_sequential_state_reg[1]_0 ,
    \weight_cnt_reg[11]_0 ,
    Q);
  output c3s4_done;
  output fc_start;
  input aclk;
  input \FSM_sequential_state_reg[1]_0 ;
  input \weight_cnt_reg[11]_0 ;
  input [1:0]Q;

  wire \FSM_sequential_state[1]_i_1_n_0 ;
  wire \FSM_sequential_state[1]_i_2_n_0 ;
  wire \FSM_sequential_state[1]_i_4_n_0 ;
  wire \FSM_sequential_state[1]_i_5_n_0 ;
  wire \FSM_sequential_state[1]_i_6_n_0 ;
  wire \FSM_sequential_state_reg[1]_0 ;
  wire [1:0]Q;
  wire aclk;
  wire c3s4_done;
  wire [4:0]ch_cnt;
  wire \ch_cnt[0]_i_1_n_0 ;
  wire \ch_cnt[1]_i_1_n_0 ;
  wire \ch_cnt[2]_i_1_n_0 ;
  wire \ch_cnt[3]_i_1_n_0 ;
  wire \ch_cnt[4]_i_1_n_0 ;
  wire \ch_cnt[4]_i_2_n_0 ;
  wire \ch_cnt[4]_i_3_n_0 ;
  wire \conv_col_reg_n_0_[0] ;
  wire \conv_row_reg_n_0_[0] ;
  wire conv_valid_comb;
  wire conv_valid_d;
  wire done_i_1_n_0;
  wire fc_start;
  wire [8:0]flatten_wr_addr0_out;
  wire \flatten_wr_addr[2]_i_2_n_0 ;
  wire \flatten_wr_addr[3]_i_2_n_0 ;
  wire \flatten_wr_addr[6]_i_2_n_0 ;
  wire \flatten_wr_addr[6]_i_3_n_0 ;
  wire \flatten_wr_addr[6]_i_4_n_0 ;
  wire \flatten_wr_addr[6]_i_5_n_0 ;
  wire \flatten_wr_addr[6]_i_6_n_0 ;
  wire \flatten_wr_addr[8]_i_1_n_0 ;
  wire \flatten_wr_addr[8]_i_3_n_0 ;
  wire \flatten_wr_addr[8]_i_4_n_0 ;
  wire \flatten_wr_addr[8]_i_5_n_0 ;
  wire \flatten_wr_addr_reg_n_0_[0] ;
  wire \flatten_wr_addr_reg_n_0_[1] ;
  wire \flatten_wr_addr_reg_n_0_[2] ;
  wire \flatten_wr_addr_reg_n_0_[3] ;
  wire \flatten_wr_addr_reg_n_0_[4] ;
  wire \flatten_wr_addr_reg_n_0_[5] ;
  wire \flatten_wr_addr_reg_n_0_[6] ;
  wire \flatten_wr_addr_reg_n_0_[7] ;
  wire \flatten_wr_addr_reg_n_0_[8] ;
  wire flatten_wr_en_i_1_n_0;
  wire flatten_wr_en_reg_n_0;
  wire [2:0]in_ch;
  wire \in_ch[0]_i_1_n_0 ;
  wire \in_ch[1]_i_1_n_0 ;
  wire \in_ch[2]_i_2_n_0 ;
  wire \in_ch[2]_i_7_n_0 ;
  wire \in_col[0]_i_1_n_0 ;
  wire \in_col[1]_i_1_n_0 ;
  wire \in_col[2]_i_1_n_0 ;
  wire \in_col[3]_i_1_n_0 ;
  wire \in_col[3]_i_2_n_0 ;
  wire \in_col_reg_n_0_[0] ;
  wire \in_col_reg_n_0_[1] ;
  wire \in_col_reg_n_0_[2] ;
  wire \in_col_reg_n_0_[3] ;
  wire \in_row[0]_i_1_n_0 ;
  wire \in_row[1]_i_1_n_0 ;
  wire \in_row[2]_i_1_n_0 ;
  wire \in_row[3]_i_1_n_0 ;
  wire \in_row[3]_i_2_n_0 ;
  wire \in_row[3]_i_3_n_0 ;
  wire \in_row_reg_n_0_[0] ;
  wire \in_row_reg_n_0_[1] ;
  wire \in_row_reg_n_0_[2] ;
  wire \in_row_reg_n_0_[3] ;
  wire p_0_in7_in;
  wire [2:0]pipe_ch;
  wire [3:0]pipe_col;
  wire [3:0]pipe_row;
  wire pixel_valid_d;
  wire pixel_valid_d0;
  wire pixel_valid_d_i_3_n_0;
  wire pixel_valid_d_i_4_n_0;
  wire pixel_valid_d_i_5_n_0;
  wire pixel_valid_d_i_6_n_0;
  wire pixel_valid_d_i_7_n_0;
  wire pool_valid;
  wire pool_valid4_out;
  wire \pooled_pixel_cnt[0]_i_1_n_0 ;
  wire \pooled_pixel_cnt[1]_i_1_n_0 ;
  wire \pooled_pixel_cnt[2]_i_1_n_0 ;
  wire \pooled_pixel_cnt[3]_i_1_n_0 ;
  wire \pooled_pixel_cnt[4]_i_1_n_0 ;
  wire \pooled_pixel_cnt[4]_i_2_n_0 ;
  wire \pooled_pixel_cnt_reg_n_0_[0] ;
  wire \pooled_pixel_cnt_reg_n_0_[1] ;
  wire \pooled_pixel_cnt_reg_n_0_[2] ;
  wire \pooled_pixel_cnt_reg_n_0_[3] ;
  wire \pooled_pixel_cnt_reg_n_0_[4] ;
  wire [0:0]read_cnt;
  wire \read_cnt[0]_i_1_n_0 ;
  wire \read_cnt[10]_i_1_n_0 ;
  wire \read_cnt[10]_i_2_n_0 ;
  wire \read_cnt[1]_i_1_n_0 ;
  wire \read_cnt[2]_i_1_n_0 ;
  wire \read_cnt[3]_i_1_n_0 ;
  wire \read_cnt[4]_i_1_n_0 ;
  wire \read_cnt[5]_i_1_n_0 ;
  wire \read_cnt[5]_i_2_n_0 ;
  wire \read_cnt[6]_i_1_n_0 ;
  wire \read_cnt[7]_i_1_n_0 ;
  wire \read_cnt[8]_i_1_n_0 ;
  wire \read_cnt[9]_i_1_n_0 ;
  wire \read_cnt[9]_i_2_n_0 ;
  wire [10:0]read_cnt_reg;
  wire s2_rd_addr0__1;
  wire s2_rd_addr19_out;
  wire [1:0]state;
  wire state1;
  wire [0:0]state__1;
  wire [11:0]weight_cnt;
  wire \weight_cnt[10]_i_2_n_0 ;
  wire \weight_cnt[11]_i_1_n_0 ;
  wire \weight_cnt[11]_i_3_n_0 ;
  wire \weight_cnt[1]_i_1_n_0 ;
  wire \weight_cnt[8]_i_2_n_0 ;
  wire \weight_cnt_reg[11]_0 ;
  wire \weight_cnt_reg_n_0_[0] ;
  wire \weight_cnt_reg_n_0_[10] ;
  wire \weight_cnt_reg_n_0_[11] ;
  wire \weight_cnt_reg_n_0_[1] ;
  wire \weight_cnt_reg_n_0_[2] ;
  wire \weight_cnt_reg_n_0_[3] ;
  wire \weight_cnt_reg_n_0_[4] ;
  wire \weight_cnt_reg_n_0_[5] ;
  wire \weight_cnt_reg_n_0_[6] ;
  wire \weight_cnt_reg_n_0_[7] ;
  wire \weight_cnt_reg_n_0_[8] ;
  wire \weight_cnt_reg_n_0_[9] ;
  wire [0:0]\window_reg[5][4][3]_0 ;
  wire writing_flatten;
  wire writing_flatten_i_1_n_0;

  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(state[1]),
        .O(state__1));
  LUT5 #(
    .INIT(32'h3330BBBB)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(\weight_cnt_reg[11]_0 ),
        .I1(\FSM_sequential_state[1]_i_2_n_0 ),
        .I2(state1),
        .I3(state[0]),
        .I4(state[1]),
        .O(\FSM_sequential_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAA2AAAAAAAAAA)) 
    \FSM_sequential_state[1]_i_2 
       (.I0(state[0]),
        .I1(\weight_cnt_reg_n_0_[11] ),
        .I2(\weight_cnt_reg_n_0_[7] ),
        .I3(\weight_cnt_reg_n_0_[5] ),
        .I4(\FSM_sequential_state[1]_i_4_n_0 ),
        .I5(\FSM_sequential_state[1]_i_5_n_0 ),
        .O(\FSM_sequential_state[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \FSM_sequential_state[1]_i_3 
       (.I0(\flatten_wr_addr_reg_n_0_[8] ),
        .I1(\flatten_wr_addr_reg_n_0_[7] ),
        .I2(\FSM_sequential_state[1]_i_6_n_0 ),
        .I3(\flatten_wr_addr_reg_n_0_[5] ),
        .I4(flatten_wr_en_reg_n_0),
        .O(state1));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \FSM_sequential_state[1]_i_4 
       (.I0(\weight_cnt_reg_n_0_[3] ),
        .I1(\weight_cnt_reg_n_0_[2] ),
        .I2(\weight_cnt_reg_n_0_[0] ),
        .I3(\weight_cnt_reg_n_0_[1] ),
        .O(\FSM_sequential_state[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0100000000000000)) 
    \FSM_sequential_state[1]_i_5 
       (.I0(\weight_cnt_reg_n_0_[9] ),
        .I1(\weight_cnt_reg_n_0_[10] ),
        .I2(\weight_cnt_reg_n_0_[4] ),
        .I3(state[1]),
        .I4(\weight_cnt_reg_n_0_[6] ),
        .I5(\weight_cnt_reg_n_0_[8] ),
        .O(\FSM_sequential_state[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \FSM_sequential_state[1]_i_6 
       (.I0(\flatten_wr_addr_reg_n_0_[4] ),
        .I1(\flatten_wr_addr_reg_n_0_[3] ),
        .I2(\flatten_wr_addr_reg_n_0_[1] ),
        .I3(\flatten_wr_addr_reg_n_0_[0] ),
        .I4(\flatten_wr_addr_reg_n_0_[2] ),
        .I5(\flatten_wr_addr_reg_n_0_[6] ),
        .O(\FSM_sequential_state[1]_i_6_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00" *) 
  FDPE \FSM_sequential_state_reg[0] 
       (.C(aclk),
        .CE(\FSM_sequential_state[1]_i_1_n_0 ),
        .D(state__1),
        .PRE(\FSM_sequential_state_reg[1]_0 ),
        .Q(state[0]));
  (* FSM_ENCODED_STATES = "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(aclk),
        .CE(\FSM_sequential_state[1]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(state[0]),
        .Q(state[1]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'h00F1)) 
    \ch_cnt[0]_i_1 
       (.I0(ch_cnt[4]),
        .I1(ch_cnt[0]),
        .I2(pool_valid),
        .I3(s2_rd_addr19_out),
        .O(\ch_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h00000014)) 
    \ch_cnt[1]_i_1 
       (.I0(pool_valid),
        .I1(ch_cnt[1]),
        .I2(ch_cnt[0]),
        .I3(ch_cnt[4]),
        .I4(s2_rd_addr19_out),
        .O(\ch_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001444)) 
    \ch_cnt[2]_i_1 
       (.I0(pool_valid),
        .I1(ch_cnt[2]),
        .I2(ch_cnt[1]),
        .I3(ch_cnt[0]),
        .I4(ch_cnt[4]),
        .I5(s2_rd_addr19_out),
        .O(\ch_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h00000014)) 
    \ch_cnt[3]_i_1 
       (.I0(pool_valid),
        .I1(ch_cnt[3]),
        .I2(\ch_cnt[4]_i_3_n_0 ),
        .I3(ch_cnt[4]),
        .I4(s2_rd_addr19_out),
        .O(\ch_cnt[3]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \ch_cnt[4]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(writing_flatten),
        .I2(pool_valid),
        .O(\ch_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h00000040)) 
    \ch_cnt[4]_i_2 
       (.I0(pool_valid),
        .I1(ch_cnt[3]),
        .I2(\ch_cnt[4]_i_3_n_0 ),
        .I3(ch_cnt[4]),
        .I4(s2_rd_addr19_out),
        .O(\ch_cnt[4]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \ch_cnt[4]_i_3 
       (.I0(ch_cnt[2]),
        .I1(ch_cnt[0]),
        .I2(ch_cnt[1]),
        .O(\ch_cnt[4]_i_3_n_0 ));
  FDCE \ch_cnt_reg[0] 
       (.C(aclk),
        .CE(\ch_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\ch_cnt[0]_i_1_n_0 ),
        .Q(ch_cnt[0]));
  FDCE \ch_cnt_reg[1] 
       (.C(aclk),
        .CE(\ch_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\ch_cnt[1]_i_1_n_0 ),
        .Q(ch_cnt[1]));
  FDCE \ch_cnt_reg[2] 
       (.C(aclk),
        .CE(\ch_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\ch_cnt[2]_i_1_n_0 ),
        .Q(ch_cnt[2]));
  FDCE \ch_cnt_reg[3] 
       (.C(aclk),
        .CE(\ch_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\ch_cnt[3]_i_1_n_0 ),
        .Q(ch_cnt[3]));
  FDCE \ch_cnt_reg[4] 
       (.C(aclk),
        .CE(\ch_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\ch_cnt[4]_i_2_n_0 ),
        .Q(ch_cnt[4]));
  LUT6 #(
    .INIT(64'hE000E000E0000000)) 
    \conv_col[0]_i_1 
       (.I0(pipe_col[3]),
        .I1(pipe_col[2]),
        .I2(pixel_valid_d),
        .I3(\window_reg[5][4][3]_0 ),
        .I4(pipe_row[3]),
        .I5(pipe_row[2]),
        .O(conv_valid_comb));
  LUT3 #(
    .INIT(8'h40)) 
    \conv_col[0]_i_2 
       (.I0(pipe_ch[1]),
        .I1(pipe_ch[0]),
        .I2(pipe_ch[2]),
        .O(\window_reg[5][4][3]_0 ));
  FDCE \conv_col_reg[0] 
       (.C(aclk),
        .CE(conv_valid_comb),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(pipe_col[0]),
        .Q(\conv_col_reg_n_0_[0] ));
  FDCE \conv_row_reg[0] 
       (.C(aclk),
        .CE(conv_valid_comb),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(pipe_row[0]),
        .Q(\conv_row_reg_n_0_[0] ));
  FDCE conv_valid_d_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(conv_valid_comb),
        .Q(conv_valid_d));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h8B)) 
    done_i_1
       (.I0(c3s4_done),
        .I1(state[1]),
        .I2(state[0]),
        .O(done_i_1_n_0));
  FDCE done_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(done_i_1_n_0),
        .Q(c3s4_done));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT3 #(
    .INIT(8'h40)) 
    fc_start_i_1
       (.I0(Q[0]),
        .I1(c3s4_done),
        .I2(Q[1]),
        .O(fc_start));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'h00D2)) 
    \flatten_wr_addr[0]_i_1 
       (.I0(ch_cnt[0]),
        .I1(pool_valid),
        .I2(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I3(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[0]));
  LUT6 #(
    .INIT(64'h00000000A99A9A9A)) 
    \flatten_wr_addr[1]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I1(pool_valid),
        .I2(ch_cnt[1]),
        .I3(ch_cnt[0]),
        .I4(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I5(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[1]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'h0000659A)) 
    \flatten_wr_addr[2]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I1(pool_valid),
        .I2(ch_cnt[2]),
        .I3(\flatten_wr_addr[2]_i_2_n_0 ),
        .I4(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[2]));
  LUT5 #(
    .INIT(32'h54404040)) 
    \flatten_wr_addr[2]_i_2 
       (.I0(pool_valid),
        .I1(ch_cnt[1]),
        .I2(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I3(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I4(ch_cnt[0]),
        .O(\flatten_wr_addr[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000000005665A99A)) 
    \flatten_wr_addr[3]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[3] ),
        .I1(pool_valid),
        .I2(ch_cnt[0]),
        .I3(ch_cnt[3]),
        .I4(\flatten_wr_addr[3]_i_2_n_0 ),
        .I5(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[3]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hF440)) 
    \flatten_wr_addr[3]_i_2 
       (.I0(pool_valid),
        .I1(ch_cnt[2]),
        .I2(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I3(\flatten_wr_addr[2]_i_2_n_0 ),
        .O(\flatten_wr_addr[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h0096)) 
    \flatten_wr_addr[4]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I1(\flatten_wr_addr[6]_i_4_n_0 ),
        .I2(\flatten_wr_addr[6]_i_3_n_0 ),
        .I3(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[4]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h0000566A)) 
    \flatten_wr_addr[5]_i_1 
       (.I0(\flatten_wr_addr[6]_i_2_n_0 ),
        .I1(\flatten_wr_addr[6]_i_4_n_0 ),
        .I2(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I3(\flatten_wr_addr[6]_i_3_n_0 ),
        .I4(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[5]));
  LUT6 #(
    .INIT(64'h00000000577FA880)) 
    \flatten_wr_addr[6]_i_1 
       (.I0(\flatten_wr_addr[6]_i_2_n_0 ),
        .I1(\flatten_wr_addr[6]_i_3_n_0 ),
        .I2(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I3(\flatten_wr_addr[6]_i_4_n_0 ),
        .I4(\flatten_wr_addr[6]_i_5_n_0 ),
        .I5(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[6]));
  LUT6 #(
    .INIT(64'h000000002DD2B4D2)) 
    \flatten_wr_addr[6]_i_2 
       (.I0(ch_cnt[1]),
        .I1(ch_cnt[4]),
        .I2(ch_cnt[2]),
        .I3(ch_cnt[0]),
        .I4(ch_cnt[3]),
        .I5(pool_valid),
        .O(\flatten_wr_addr[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hE888E888EEE8E888)) 
    \flatten_wr_addr[6]_i_3 
       (.I0(\flatten_wr_addr[6]_i_6_n_0 ),
        .I1(\pooled_pixel_cnt_reg_n_0_[3] ),
        .I2(\flatten_wr_addr[2]_i_2_n_0 ),
        .I3(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I4(ch_cnt[2]),
        .I5(pool_valid),
        .O(\flatten_wr_addr[6]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h00006966)) 
    \flatten_wr_addr[6]_i_4 
       (.I0(ch_cnt[1]),
        .I1(ch_cnt[4]),
        .I2(ch_cnt[3]),
        .I3(ch_cnt[0]),
        .I4(pool_valid),
        .O(\flatten_wr_addr[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000025D2B4DA)) 
    \flatten_wr_addr[6]_i_5 
       (.I0(ch_cnt[2]),
        .I1(ch_cnt[0]),
        .I2(ch_cnt[3]),
        .I3(ch_cnt[1]),
        .I4(ch_cnt[4]),
        .I5(pool_valid),
        .O(\flatten_wr_addr[6]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \flatten_wr_addr[6]_i_6 
       (.I0(ch_cnt[3]),
        .I1(ch_cnt[0]),
        .I2(pool_valid),
        .O(\flatten_wr_addr[6]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \flatten_wr_addr[7]_i_1 
       (.I0(\flatten_wr_addr[8]_i_4_n_0 ),
        .I1(\flatten_wr_addr[8]_i_5_n_0 ),
        .I2(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[7]));
  LUT4 #(
    .INIT(16'hFFAE)) 
    \flatten_wr_addr[8]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(writing_flatten),
        .I2(ch_cnt[4]),
        .I3(pool_valid),
        .O(\flatten_wr_addr[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \flatten_wr_addr[8]_i_2 
       (.I0(\flatten_wr_addr[8]_i_3_n_0 ),
        .I1(\flatten_wr_addr[8]_i_4_n_0 ),
        .I2(\flatten_wr_addr[8]_i_5_n_0 ),
        .I3(s2_rd_addr19_out),
        .O(flatten_wr_addr0_out[8]));
  LUT6 #(
    .INIT(64'h00000000D242424A)) 
    \flatten_wr_addr[8]_i_3 
       (.I0(ch_cnt[4]),
        .I1(ch_cnt[2]),
        .I2(ch_cnt[3]),
        .I3(ch_cnt[1]),
        .I4(ch_cnt[0]),
        .I5(pool_valid),
        .O(\flatten_wr_addr[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000024D2B4DA)) 
    \flatten_wr_addr[8]_i_4 
       (.I0(ch_cnt[3]),
        .I1(ch_cnt[1]),
        .I2(ch_cnt[4]),
        .I3(ch_cnt[2]),
        .I4(ch_cnt[0]),
        .I5(pool_valid),
        .O(\flatten_wr_addr[8]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hA8800000)) 
    \flatten_wr_addr[8]_i_5 
       (.I0(\flatten_wr_addr[6]_i_5_n_0 ),
        .I1(\flatten_wr_addr[6]_i_4_n_0 ),
        .I2(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I3(\flatten_wr_addr[6]_i_3_n_0 ),
        .I4(\flatten_wr_addr[6]_i_2_n_0 ),
        .O(\flatten_wr_addr[8]_i_5_n_0 ));
  FDCE \flatten_wr_addr_reg[0] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[0]),
        .Q(\flatten_wr_addr_reg_n_0_[0] ));
  FDCE \flatten_wr_addr_reg[1] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[1]),
        .Q(\flatten_wr_addr_reg_n_0_[1] ));
  FDCE \flatten_wr_addr_reg[2] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[2]),
        .Q(\flatten_wr_addr_reg_n_0_[2] ));
  FDCE \flatten_wr_addr_reg[3] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[3]),
        .Q(\flatten_wr_addr_reg_n_0_[3] ));
  FDCE \flatten_wr_addr_reg[4] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[4]),
        .Q(\flatten_wr_addr_reg_n_0_[4] ));
  FDCE \flatten_wr_addr_reg[5] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[5]),
        .Q(\flatten_wr_addr_reg_n_0_[5] ));
  FDCE \flatten_wr_addr_reg[6] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[6]),
        .Q(\flatten_wr_addr_reg_n_0_[6] ));
  FDCE \flatten_wr_addr_reg[7] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[7]),
        .Q(\flatten_wr_addr_reg_n_0_[7] ));
  FDCE \flatten_wr_addr_reg[8] 
       (.C(aclk),
        .CE(\flatten_wr_addr[8]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_addr0_out[8]),
        .Q(\flatten_wr_addr_reg_n_0_[8] ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h00F2)) 
    flatten_wr_en_i_1
       (.I0(writing_flatten),
        .I1(ch_cnt[4]),
        .I2(pool_valid),
        .I3(s2_rd_addr19_out),
        .O(flatten_wr_en_i_1_n_0));
  FDCE flatten_wr_en_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(flatten_wr_en_i_1_n_0),
        .Q(flatten_wr_en_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \in_ch[0]_i_1 
       (.I0(in_ch[0]),
        .I1(s2_rd_addr19_out),
        .O(\in_ch[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h001A)) 
    \in_ch[1]_i_1 
       (.I0(in_ch[1]),
        .I1(in_ch[2]),
        .I2(in_ch[0]),
        .I3(s2_rd_addr19_out),
        .O(\in_ch[1]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \in_ch[2]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(s2_rd_addr0__1),
        .O(read_cnt));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'h002C)) 
    \in_ch[2]_i_2 
       (.I0(in_ch[1]),
        .I1(in_ch[2]),
        .I2(in_ch[0]),
        .I3(s2_rd_addr19_out),
        .O(\in_ch[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h40)) 
    \in_ch[2]_i_4 
       (.I0(state[1]),
        .I1(\weight_cnt_reg[11]_0 ),
        .I2(state[0]),
        .O(s2_rd_addr19_out));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h222222A2)) 
    \in_ch[2]_i_5 
       (.I0(p_0_in7_in),
        .I1(read_cnt_reg[10]),
        .I2(\in_ch[2]_i_7_n_0 ),
        .I3(read_cnt_reg[9]),
        .I4(read_cnt_reg[8]),
        .O(s2_rd_addr0__1));
  LUT5 #(
    .INIT(32'h0007FFFF)) 
    \in_ch[2]_i_7 
       (.I0(read_cnt_reg[3]),
        .I1(read_cnt_reg[4]),
        .I2(read_cnt_reg[5]),
        .I3(read_cnt_reg[6]),
        .I4(read_cnt_reg[7]),
        .O(\in_ch[2]_i_7_n_0 ));
  FDCE \in_ch_reg[0] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_ch[0]_i_1_n_0 ),
        .Q(in_ch[0]));
  FDCE \in_ch_reg[1] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_ch[1]_i_1_n_0 ),
        .Q(in_ch[1]));
  FDCE \in_ch_reg[2] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_ch[2]_i_2_n_0 ),
        .Q(in_ch[2]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \in_col[0]_i_1 
       (.I0(\in_col_reg_n_0_[0] ),
        .I1(s2_rd_addr19_out),
        .O(\in_col[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h00000F70)) 
    \in_col[1]_i_1 
       (.I0(\in_col_reg_n_0_[3] ),
        .I1(\in_col_reg_n_0_[2] ),
        .I2(\in_col_reg_n_0_[0] ),
        .I3(\in_col_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_col[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'h00003C4C)) 
    \in_col[2]_i_1 
       (.I0(\in_col_reg_n_0_[3] ),
        .I1(\in_col_reg_n_0_[2] ),
        .I2(\in_col_reg_n_0_[0] ),
        .I3(\in_col_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_col[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBAAAAAAA)) 
    \in_col[3]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(in_ch[1]),
        .I2(in_ch[2]),
        .I3(in_ch[0]),
        .I4(s2_rd_addr0__1),
        .O(\in_col[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h00006A2A)) 
    \in_col[3]_i_2 
       (.I0(\in_col_reg_n_0_[3] ),
        .I1(\in_col_reg_n_0_[2] ),
        .I2(\in_col_reg_n_0_[0] ),
        .I3(\in_col_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_col[3]_i_2_n_0 ));
  FDCE \in_col_reg[0] 
       (.C(aclk),
        .CE(\in_col[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col[0]_i_1_n_0 ),
        .Q(\in_col_reg_n_0_[0] ));
  FDCE \in_col_reg[1] 
       (.C(aclk),
        .CE(\in_col[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col[1]_i_1_n_0 ),
        .Q(\in_col_reg_n_0_[1] ));
  FDCE \in_col_reg[2] 
       (.C(aclk),
        .CE(\in_col[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col[2]_i_1_n_0 ),
        .Q(\in_col_reg_n_0_[2] ));
  FDCE \in_col_reg[3] 
       (.C(aclk),
        .CE(\in_col[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col[3]_i_2_n_0 ),
        .Q(\in_col_reg_n_0_[3] ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \in_row[0]_i_1 
       (.I0(\in_row_reg_n_0_[0] ),
        .I1(s2_rd_addr19_out),
        .O(\in_row[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h00000F70)) 
    \in_row[1]_i_1 
       (.I0(\in_row_reg_n_0_[3] ),
        .I1(\in_row_reg_n_0_[2] ),
        .I2(\in_row_reg_n_0_[0] ),
        .I3(\in_row_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_row[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'h00003C4C)) 
    \in_row[2]_i_1 
       (.I0(\in_row_reg_n_0_[3] ),
        .I1(\in_row_reg_n_0_[2] ),
        .I2(\in_row_reg_n_0_[0] ),
        .I3(\in_row_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_row[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAABAAAAAAAAA)) 
    \in_row[3]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(\in_col_reg_n_0_[1] ),
        .I2(in_ch[2]),
        .I3(in_ch[1]),
        .I4(\in_row[3]_i_3_n_0 ),
        .I5(s2_rd_addr0__1),
        .O(\in_row[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'h00006A2A)) 
    \in_row[3]_i_2 
       (.I0(\in_row_reg_n_0_[3] ),
        .I1(\in_row_reg_n_0_[2] ),
        .I2(\in_row_reg_n_0_[0] ),
        .I3(\in_row_reg_n_0_[1] ),
        .I4(s2_rd_addr19_out),
        .O(\in_row[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h7FFF)) 
    \in_row[3]_i_3 
       (.I0(\in_col_reg_n_0_[2] ),
        .I1(\in_col_reg_n_0_[3] ),
        .I2(\in_col_reg_n_0_[0] ),
        .I3(in_ch[0]),
        .O(\in_row[3]_i_3_n_0 ));
  FDCE \in_row_reg[0] 
       (.C(aclk),
        .CE(\in_row[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row[0]_i_1_n_0 ),
        .Q(\in_row_reg_n_0_[0] ));
  FDCE \in_row_reg[1] 
       (.C(aclk),
        .CE(\in_row[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row[1]_i_1_n_0 ),
        .Q(\in_row_reg_n_0_[1] ));
  FDCE \in_row_reg[2] 
       (.C(aclk),
        .CE(\in_row[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row[2]_i_1_n_0 ),
        .Q(\in_row_reg_n_0_[2] ));
  FDCE \in_row_reg[3] 
       (.C(aclk),
        .CE(\in_row[3]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row[3]_i_2_n_0 ),
        .Q(\in_row_reg_n_0_[3] ));
  FDCE \pipe_ch_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(in_ch[0]),
        .Q(pipe_ch[0]));
  FDCE \pipe_ch_reg[1] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(in_ch[1]),
        .Q(pipe_ch[1]));
  FDCE \pipe_ch_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(in_ch[2]),
        .Q(pipe_ch[2]));
  FDCE \pipe_col_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col_reg_n_0_[0] ),
        .Q(pipe_col[0]));
  FDCE \pipe_col_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col_reg_n_0_[2] ),
        .Q(pipe_col[2]));
  FDCE \pipe_col_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_col_reg_n_0_[3] ),
        .Q(pipe_col[3]));
  FDCE \pipe_row_reg[0] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row_reg_n_0_[0] ),
        .Q(pipe_row[0]));
  FDCE \pipe_row_reg[2] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row_reg_n_0_[2] ),
        .Q(pipe_row[2]));
  FDCE \pipe_row_reg[3] 
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\in_row_reg_n_0_[3] ),
        .Q(pipe_row[3]));
  LUT6 #(
    .INIT(64'hAAAAAAA800000000)) 
    pixel_valid_d_i_1
       (.I0(p_0_in7_in),
        .I1(read_cnt_reg[2]),
        .I2(read_cnt_reg[3]),
        .I3(read_cnt_reg[1]),
        .I4(pixel_valid_d_i_3_n_0),
        .I5(pixel_valid_d_i_4_n_0),
        .O(pixel_valid_d0));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h2)) 
    pixel_valid_d_i_2
       (.I0(state[1]),
        .I1(state[0]),
        .O(p_0_in7_in));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    pixel_valid_d_i_3
       (.I0(read_cnt_reg[6]),
        .I1(read_cnt_reg[7]),
        .I2(read_cnt_reg[4]),
        .I3(read_cnt_reg[5]),
        .I4(pixel_valid_d_i_5_n_0),
        .O(pixel_valid_d_i_3_n_0));
  LUT6 #(
    .INIT(64'h01005555FFFFFFFF)) 
    pixel_valid_d_i_4
       (.I0(pixel_valid_d_i_6_n_0),
        .I1(read_cnt_reg[5]),
        .I2(read_cnt_reg[6]),
        .I3(pixel_valid_d_i_7_n_0),
        .I4(read_cnt_reg[7]),
        .I5(read_cnt_reg[10]),
        .O(pixel_valid_d_i_4_n_0));
  LUT4 #(
    .INIT(16'hFFFE)) 
    pixel_valid_d_i_5
       (.I0(read_cnt_reg[9]),
        .I1(read_cnt_reg[8]),
        .I2(read_cnt_reg[0]),
        .I3(read_cnt_reg[10]),
        .O(pixel_valid_d_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'hE)) 
    pixel_valid_d_i_6
       (.I0(read_cnt_reg[8]),
        .I1(read_cnt_reg[9]),
        .O(pixel_valid_d_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h01FFFFFF)) 
    pixel_valid_d_i_7
       (.I0(read_cnt_reg[0]),
        .I1(read_cnt_reg[1]),
        .I2(read_cnt_reg[2]),
        .I3(read_cnt_reg[4]),
        .I4(read_cnt_reg[3]),
        .O(pixel_valid_d_i_7_n_0));
  FDCE pixel_valid_d_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(pixel_valid_d0),
        .Q(pixel_valid_d));
  LUT3 #(
    .INIT(8'h80)) 
    pool_valid_i_1
       (.I0(conv_valid_d),
        .I1(\conv_col_reg_n_0_[0] ),
        .I2(\conv_row_reg_n_0_[0] ),
        .O(pool_valid4_out));
  FDCE pool_valid_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(pool_valid4_out),
        .Q(pool_valid));
  LUT6 #(
    .INIT(64'h0000000055515555)) 
    \pooled_pixel_cnt[0]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I1(\pooled_pixel_cnt_reg_n_0_[3] ),
        .I2(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I3(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I4(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I5(s2_rd_addr19_out),
        .O(\pooled_pixel_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \pooled_pixel_cnt[1]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I1(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I2(s2_rd_addr19_out),
        .O(\pooled_pixel_cnt[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h0078)) 
    \pooled_pixel_cnt[2]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I1(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I2(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I3(s2_rd_addr19_out),
        .O(\pooled_pixel_cnt[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AA86AAA)) 
    \pooled_pixel_cnt[3]_i_1 
       (.I0(\pooled_pixel_cnt_reg_n_0_[3] ),
        .I1(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I2(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I3(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I4(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I5(s2_rd_addr19_out),
        .O(\pooled_pixel_cnt[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBAAA)) 
    \pooled_pixel_cnt[4]_i_1 
       (.I0(s2_rd_addr19_out),
        .I1(pool_valid),
        .I2(writing_flatten),
        .I3(ch_cnt[4]),
        .O(\pooled_pixel_cnt[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000007FFD8000)) 
    \pooled_pixel_cnt[4]_i_2 
       (.I0(\pooled_pixel_cnt_reg_n_0_[3] ),
        .I1(\pooled_pixel_cnt_reg_n_0_[1] ),
        .I2(\pooled_pixel_cnt_reg_n_0_[0] ),
        .I3(\pooled_pixel_cnt_reg_n_0_[2] ),
        .I4(\pooled_pixel_cnt_reg_n_0_[4] ),
        .I5(s2_rd_addr19_out),
        .O(\pooled_pixel_cnt[4]_i_2_n_0 ));
  FDCE \pooled_pixel_cnt_reg[0] 
       (.C(aclk),
        .CE(\pooled_pixel_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\pooled_pixel_cnt[0]_i_1_n_0 ),
        .Q(\pooled_pixel_cnt_reg_n_0_[0] ));
  FDCE \pooled_pixel_cnt_reg[1] 
       (.C(aclk),
        .CE(\pooled_pixel_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\pooled_pixel_cnt[1]_i_1_n_0 ),
        .Q(\pooled_pixel_cnt_reg_n_0_[1] ));
  FDCE \pooled_pixel_cnt_reg[2] 
       (.C(aclk),
        .CE(\pooled_pixel_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\pooled_pixel_cnt[2]_i_1_n_0 ),
        .Q(\pooled_pixel_cnt_reg_n_0_[2] ));
  FDCE \pooled_pixel_cnt_reg[3] 
       (.C(aclk),
        .CE(\pooled_pixel_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\pooled_pixel_cnt[3]_i_1_n_0 ),
        .Q(\pooled_pixel_cnt_reg_n_0_[3] ));
  FDCE \pooled_pixel_cnt_reg[4] 
       (.C(aclk),
        .CE(\pooled_pixel_cnt[4]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\pooled_pixel_cnt[4]_i_2_n_0 ),
        .Q(\pooled_pixel_cnt_reg_n_0_[4] ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \read_cnt[0]_i_1 
       (.I0(read_cnt_reg[0]),
        .I1(s2_rd_addr19_out),
        .O(\read_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \read_cnt[10]_i_1 
       (.I0(read_cnt_reg[10]),
        .I1(read_cnt_reg[9]),
        .I2(\read_cnt[10]_i_2_n_0 ),
        .I3(s2_rd_addr19_out),
        .O(\read_cnt[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \read_cnt[10]_i_2 
       (.I0(read_cnt_reg[8]),
        .I1(read_cnt_reg[6]),
        .I2(\read_cnt[9]_i_2_n_0 ),
        .I3(read_cnt_reg[7]),
        .O(\read_cnt[10]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \read_cnt[1]_i_1 
       (.I0(read_cnt_reg[1]),
        .I1(read_cnt_reg[0]),
        .I2(s2_rd_addr19_out),
        .O(\read_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \read_cnt[2]_i_1 
       (.I0(read_cnt_reg[2]),
        .I1(read_cnt_reg[1]),
        .I2(read_cnt_reg[0]),
        .I3(s2_rd_addr19_out),
        .O(\read_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \read_cnt[3]_i_1 
       (.I0(read_cnt_reg[3]),
        .I1(read_cnt_reg[2]),
        .I2(read_cnt_reg[0]),
        .I3(read_cnt_reg[1]),
        .I4(s2_rd_addr19_out),
        .O(\read_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAAAAAA)) 
    \read_cnt[4]_i_1 
       (.I0(read_cnt_reg[4]),
        .I1(read_cnt_reg[3]),
        .I2(read_cnt_reg[1]),
        .I3(read_cnt_reg[0]),
        .I4(read_cnt_reg[2]),
        .I5(s2_rd_addr19_out),
        .O(\read_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \read_cnt[5]_i_1 
       (.I0(read_cnt_reg[5]),
        .I1(\read_cnt[5]_i_2_n_0 ),
        .I2(s2_rd_addr19_out),
        .O(\read_cnt[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \read_cnt[5]_i_2 
       (.I0(read_cnt_reg[4]),
        .I1(read_cnt_reg[2]),
        .I2(read_cnt_reg[0]),
        .I3(read_cnt_reg[1]),
        .I4(read_cnt_reg[3]),
        .O(\read_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h06)) 
    \read_cnt[6]_i_1 
       (.I0(read_cnt_reg[6]),
        .I1(\read_cnt[9]_i_2_n_0 ),
        .I2(s2_rd_addr19_out),
        .O(\read_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h006A)) 
    \read_cnt[7]_i_1 
       (.I0(read_cnt_reg[7]),
        .I1(read_cnt_reg[6]),
        .I2(\read_cnt[9]_i_2_n_0 ),
        .I3(s2_rd_addr19_out),
        .O(\read_cnt[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h00006AAA)) 
    \read_cnt[8]_i_1 
       (.I0(read_cnt_reg[8]),
        .I1(read_cnt_reg[7]),
        .I2(\read_cnt[9]_i_2_n_0 ),
        .I3(read_cnt_reg[6]),
        .I4(s2_rd_addr19_out),
        .O(\read_cnt[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000006AAAAAAA)) 
    \read_cnt[9]_i_1 
       (.I0(read_cnt_reg[9]),
        .I1(read_cnt_reg[8]),
        .I2(read_cnt_reg[6]),
        .I3(\read_cnt[9]_i_2_n_0 ),
        .I4(read_cnt_reg[7]),
        .I5(s2_rd_addr19_out),
        .O(\read_cnt[9]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \read_cnt[9]_i_2 
       (.I0(read_cnt_reg[5]),
        .I1(read_cnt_reg[3]),
        .I2(read_cnt_reg[1]),
        .I3(read_cnt_reg[0]),
        .I4(read_cnt_reg[2]),
        .I5(read_cnt_reg[4]),
        .O(\read_cnt[9]_i_2_n_0 ));
  FDCE \read_cnt_reg[0] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[0]_i_1_n_0 ),
        .Q(read_cnt_reg[0]));
  FDCE \read_cnt_reg[10] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[10]_i_1_n_0 ),
        .Q(read_cnt_reg[10]));
  FDCE \read_cnt_reg[1] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[1]_i_1_n_0 ),
        .Q(read_cnt_reg[1]));
  FDCE \read_cnt_reg[2] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[2]_i_1_n_0 ),
        .Q(read_cnt_reg[2]));
  FDCE \read_cnt_reg[3] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[3]_i_1_n_0 ),
        .Q(read_cnt_reg[3]));
  FDCE \read_cnt_reg[4] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[4]_i_1_n_0 ),
        .Q(read_cnt_reg[4]));
  FDCE \read_cnt_reg[5] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[5]_i_1_n_0 ),
        .Q(read_cnt_reg[5]));
  FDCE \read_cnt_reg[6] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[6]_i_1_n_0 ),
        .Q(read_cnt_reg[6]));
  FDCE \read_cnt_reg[7] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[7]_i_1_n_0 ),
        .Q(read_cnt_reg[7]));
  FDCE \read_cnt_reg[8] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[8]_i_1_n_0 ),
        .Q(read_cnt_reg[8]));
  FDCE \read_cnt_reg[9] 
       (.C(aclk),
        .CE(read_cnt),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\read_cnt[9]_i_1_n_0 ),
        .Q(read_cnt_reg[9]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \weight_cnt[0]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[0] ),
        .O(weight_cnt[0]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \weight_cnt[10]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[9] ),
        .I2(\weight_cnt[10]_i_2_n_0 ),
        .I3(\weight_cnt_reg_n_0_[8] ),
        .I4(\weight_cnt_reg_n_0_[7] ),
        .I5(\weight_cnt_reg_n_0_[10] ),
        .O(weight_cnt[10]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \weight_cnt[10]_i_2 
       (.I0(\weight_cnt[8]_i_2_n_0 ),
        .I1(\weight_cnt_reg_n_0_[5] ),
        .I2(\weight_cnt_reg_n_0_[6] ),
        .O(\weight_cnt[10]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hA8)) 
    \weight_cnt[11]_i_1 
       (.I0(state[0]),
        .I1(state[1]),
        .I2(\weight_cnt_reg[11]_0 ),
        .O(\weight_cnt[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \weight_cnt[11]_i_2 
       (.I0(state[1]),
        .I1(\weight_cnt[11]_i_3_n_0 ),
        .I2(\weight_cnt_reg_n_0_[10] ),
        .I3(\weight_cnt_reg_n_0_[11] ),
        .O(weight_cnt[11]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \weight_cnt[11]_i_3 
       (.I0(\weight_cnt_reg_n_0_[9] ),
        .I1(\weight_cnt[8]_i_2_n_0 ),
        .I2(\weight_cnt_reg_n_0_[5] ),
        .I3(\weight_cnt_reg_n_0_[6] ),
        .I4(\weight_cnt_reg_n_0_[8] ),
        .I5(\weight_cnt_reg_n_0_[7] ),
        .O(\weight_cnt[11]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT3 #(
    .INIT(8'h60)) 
    \weight_cnt[1]_i_1 
       (.I0(\weight_cnt_reg_n_0_[0] ),
        .I1(\weight_cnt_reg_n_0_[1] ),
        .I2(state[1]),
        .O(\weight_cnt[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \weight_cnt[2]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[1] ),
        .I2(\weight_cnt_reg_n_0_[0] ),
        .I3(\weight_cnt_reg_n_0_[2] ),
        .O(weight_cnt[2]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \weight_cnt[3]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[0] ),
        .I2(\weight_cnt_reg_n_0_[1] ),
        .I3(\weight_cnt_reg_n_0_[2] ),
        .I4(\weight_cnt_reg_n_0_[3] ),
        .O(weight_cnt[3]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \weight_cnt[4]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[3] ),
        .I2(\weight_cnt_reg_n_0_[2] ),
        .I3(\weight_cnt_reg_n_0_[0] ),
        .I4(\weight_cnt_reg_n_0_[1] ),
        .I5(\weight_cnt_reg_n_0_[4] ),
        .O(weight_cnt[4]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \weight_cnt[5]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt[8]_i_2_n_0 ),
        .I2(\weight_cnt_reg_n_0_[5] ),
        .O(weight_cnt[5]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \weight_cnt[6]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt[8]_i_2_n_0 ),
        .I2(\weight_cnt_reg_n_0_[5] ),
        .I3(\weight_cnt_reg_n_0_[6] ),
        .O(weight_cnt[6]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \weight_cnt[7]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt[8]_i_2_n_0 ),
        .I2(\weight_cnt_reg_n_0_[5] ),
        .I3(\weight_cnt_reg_n_0_[6] ),
        .I4(\weight_cnt_reg_n_0_[7] ),
        .O(weight_cnt[7]));
  LUT6 #(
    .INIT(64'h2AAAAAAA80000000)) 
    \weight_cnt[8]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[6] ),
        .I2(\weight_cnt_reg_n_0_[5] ),
        .I3(\weight_cnt[8]_i_2_n_0 ),
        .I4(\weight_cnt_reg_n_0_[7] ),
        .I5(\weight_cnt_reg_n_0_[8] ),
        .O(weight_cnt[8]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \weight_cnt[8]_i_2 
       (.I0(\weight_cnt_reg_n_0_[4] ),
        .I1(\weight_cnt_reg_n_0_[1] ),
        .I2(\weight_cnt_reg_n_0_[0] ),
        .I3(\weight_cnt_reg_n_0_[2] ),
        .I4(\weight_cnt_reg_n_0_[3] ),
        .O(\weight_cnt[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \weight_cnt[9]_i_1 
       (.I0(state[1]),
        .I1(\weight_cnt_reg_n_0_[7] ),
        .I2(\weight_cnt_reg_n_0_[8] ),
        .I3(\weight_cnt[10]_i_2_n_0 ),
        .I4(\weight_cnt_reg_n_0_[9] ),
        .O(weight_cnt[9]));
  FDCE \weight_cnt_reg[0] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[0]),
        .Q(\weight_cnt_reg_n_0_[0] ));
  FDCE \weight_cnt_reg[10] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[10]),
        .Q(\weight_cnt_reg_n_0_[10] ));
  FDCE \weight_cnt_reg[11] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[11]),
        .Q(\weight_cnt_reg_n_0_[11] ));
  FDCE \weight_cnt_reg[1] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(\weight_cnt[1]_i_1_n_0 ),
        .Q(\weight_cnt_reg_n_0_[1] ));
  FDCE \weight_cnt_reg[2] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[2]),
        .Q(\weight_cnt_reg_n_0_[2] ));
  FDCE \weight_cnt_reg[3] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[3]),
        .Q(\weight_cnt_reg_n_0_[3] ));
  FDCE \weight_cnt_reg[4] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[4]),
        .Q(\weight_cnt_reg_n_0_[4] ));
  FDCE \weight_cnt_reg[5] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[5]),
        .Q(\weight_cnt_reg_n_0_[5] ));
  FDCE \weight_cnt_reg[6] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[6]),
        .Q(\weight_cnt_reg_n_0_[6] ));
  FDCE \weight_cnt_reg[7] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[7]),
        .Q(\weight_cnt_reg_n_0_[7] ));
  FDCE \weight_cnt_reg[8] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[8]),
        .Q(\weight_cnt_reg_n_0_[8] ));
  FDCE \weight_cnt_reg[9] 
       (.C(aclk),
        .CE(\weight_cnt[11]_i_1_n_0 ),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(weight_cnt[9]),
        .Q(\weight_cnt_reg_n_0_[9] ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'h5504)) 
    writing_flatten_i_1
       (.I0(s2_rd_addr19_out),
        .I1(writing_flatten),
        .I2(ch_cnt[4]),
        .I3(pool_valid),
        .O(writing_flatten_i_1_n_0));
  FDCE writing_flatten_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\FSM_sequential_state_reg[1]_0 ),
        .D(writing_flatten_i_1_n_0),
        .Q(writing_flatten));
endmodule

(* ORIG_REF_NAME = "fc_layers_engine" *) 
module design_1_LeNet5_Conv_IP_0_0_fc_layers_engine
   (D,
    Q,
    done_reg_0,
    done_reg_1,
    \FSM_sequential_state_reg[1] ,
    s_axi_araddr,
    core_busy,
    \S_AXI_RDATA_reg[3] ,
    core_done,
    ctrl_soft_rst_n,
    done_reg_2,
    aclk,
    \max_score_reg[7]_0 ,
    \neuron_cnt_reg[6]_0 ,
    sys_rst_n);
  output [3:0]D;
  output [3:0]Q;
  output done_reg_0;
  output done_reg_1;
  output \FSM_sequential_state_reg[1] ;
  input [1:0]s_axi_araddr;
  input core_busy;
  input [2:0]\S_AXI_RDATA_reg[3] ;
  input core_done;
  input ctrl_soft_rst_n;
  input [1:0]done_reg_2;
  input aclk;
  input \max_score_reg[7]_0 ;
  input \neuron_cnt_reg[6]_0 ;
  input sys_rst_n;

  wire [3:0]D;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_1_n_0 ;
  wire \FSM_onehot_state[3]_i_2_n_0 ;
  wire \FSM_onehot_state[3]_i_3_n_0 ;
  wire \FSM_onehot_state[3]_i_4_n_0 ;
  wire \FSM_onehot_state[5]_i_1_n_0 ;
  wire \FSM_onehot_state[5]_i_2_n_0 ;
  wire \FSM_onehot_state[5]_i_3_n_0 ;
  wire \FSM_onehot_state[7]_i_1_n_0 ;
  wire \FSM_onehot_state[7]_i_2_n_0 ;
  wire \FSM_onehot_state[7]_i_3_n_0 ;
  wire \FSM_onehot_state[7]_i_4_n_0 ;
  wire \FSM_onehot_state[7]_i_5_n_0 ;
  wire \FSM_onehot_state[7]_i_6_n_0 ;
  wire \FSM_onehot_state[7]_i_7_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[3] ;
  wire \FSM_onehot_state_reg_n_0_[5] ;
  wire \FSM_onehot_state_reg_n_0_[7] ;
  wire \FSM_sequential_state_reg[1] ;
  wire [3:0]Q;
  wire [2:0]\S_AXI_RDATA_reg[3] ;
  wire aclk;
  wire [0:0]best_class;
  wire best_class0;
  wire \best_class[0]_i_1_n_0 ;
  wire \best_class[1]_i_1_n_0 ;
  wire \best_class[2]_i_1_n_0 ;
  wire \best_class[3]_i_1_n_0 ;
  wire \best_class_reg_n_0_[0] ;
  wire \best_class_reg_n_0_[1] ;
  wire \best_class_reg_n_0_[2] ;
  wire \best_class_reg_n_0_[3] ;
  wire \class_out[3]_i_1_n_0 ;
  wire core_busy;
  wire core_done;
  wire ctrl_soft_rst_n;
  wire data_out1_carry__0_i_1__0_n_0;
  wire data_out1_carry__0_i_1_n_0;
  wire data_out1_carry__0_i_2__0_n_0;
  wire data_out1_carry__0_i_2_n_0;
  wire data_out1_carry__0_i_3__0_n_0;
  wire data_out1_carry__0_i_3_n_0;
  wire data_out1_carry__0_i_4__0_n_0;
  wire data_out1_carry__0_i_4_n_0;
  wire data_out1_carry__0_i_5_n_0;
  wire done_i_1__1_n_0;
  wire done_reg_0;
  wire done_reg_1;
  wire [1:0]done_reg_2;
  wire [0:0]fc1_buf;
  wire [0:0]fc2_buf;
  wire [0:0]fc3_buf;
  wire \fc3_buf[0][6]_i_2_n_0 ;
  wire \fc3_buf[1][6]_i_2_n_0 ;
  wire \fc3_buf[2][6]_i_2_n_0 ;
  wire \fc3_buf[2][6]_i_3_n_0 ;
  wire \fc3_buf[3][6]_i_2_n_0 ;
  wire \fc3_buf[4][6]_i_2_n_0 ;
  wire \fc3_buf[5][6]_i_2_n_0 ;
  wire \fc3_buf[5][6]_i_3_n_0 ;
  wire \fc3_buf[6][6]_i_2_n_0 ;
  wire \fc3_buf[6][6]_i_3_n_0 ;
  wire \fc3_buf[7][6]_i_2_n_0 ;
  wire \fc3_buf[7][6]_i_3_n_0 ;
  wire \fc3_buf[8][6]_i_2_n_0 ;
  wire \fc3_buf[8][6]_i_3_n_0 ;
  wire \fc3_buf[9][6]_i_2_n_0 ;
  wire \fc3_buf[9][6]_i_4_n_0 ;
  wire \fc3_buf[9][6]_i_5_n_0 ;
  wire \fc3_buf[9][6]_i_6_n_0 ;
  wire [7:0]\fc3_buf_reg[0]_10 ;
  wire [7:0]\fc3_buf_reg[1]_9 ;
  wire [7:0]\fc3_buf_reg[2]_8 ;
  wire [7:0]\fc3_buf_reg[3]_7 ;
  wire [7:0]\fc3_buf_reg[4]_6 ;
  wire [7:0]\fc3_buf_reg[5]_5 ;
  wire [7:0]\fc3_buf_reg[6]_4 ;
  wire [7:0]\fc3_buf_reg[7]_3 ;
  wire [7:0]\fc3_buf_reg[8]_2 ;
  wire [7:0]\fc3_buf_reg[9]_1 ;
  wire [0:0]input_cnt;
  wire \input_cnt[0]_i_1_n_0 ;
  wire \input_cnt[1]_i_1_n_0 ;
  wire \input_cnt[2]_i_1_n_0 ;
  wire \input_cnt[3]_i_1_n_0 ;
  wire \input_cnt[4]_i_1_n_0 ;
  wire \input_cnt[5]_i_1_n_0 ;
  wire \input_cnt[6]_i_1_n_0 ;
  wire \input_cnt[7]_i_1_n_0 ;
  wire \input_cnt[8]_i_2_n_0 ;
  wire \input_cnt[8]_i_3_n_0 ;
  wire \input_cnt[8]_i_4_n_0 ;
  wire \input_cnt[8]_i_5_n_0 ;
  wire \input_cnt_reg_n_0_[0] ;
  wire \input_cnt_reg_n_0_[1] ;
  wire \input_cnt_reg_n_0_[2] ;
  wire \input_cnt_reg_n_0_[3] ;
  wire \input_cnt_reg_n_0_[4] ;
  wire \input_cnt_reg_n_0_[5] ;
  wire \input_cnt_reg_n_0_[6] ;
  wire \input_cnt_reg_n_0_[7] ;
  wire \input_cnt_reg_n_0_[8] ;
  wire [0:0]mac_acc;
  wire [15:0]mac_acc1;
  wire \mac_acc[0]_i_1_n_0 ;
  wire \mac_acc[10]_i_1_n_0 ;
  wire \mac_acc[11]_i_1_n_0 ;
  wire \mac_acc[12]_i_1_n_0 ;
  wire \mac_acc[13]_i_1_n_0 ;
  wire \mac_acc[14]_i_1_n_0 ;
  wire \mac_acc[15]_i_10_n_0 ;
  wire \mac_acc[15]_i_11_n_0 ;
  wire \mac_acc[15]_i_14_n_0 ;
  wire \mac_acc[15]_i_15_n_0 ;
  wire \mac_acc[15]_i_16_n_0 ;
  wire \mac_acc[15]_i_17_n_0 ;
  wire \mac_acc[15]_i_18_n_0 ;
  wire \mac_acc[15]_i_19_n_0 ;
  wire \mac_acc[15]_i_1_n_0 ;
  wire \mac_acc[15]_i_20_n_0 ;
  wire \mac_acc[15]_i_21_n_0 ;
  wire \mac_acc[15]_i_22_n_0 ;
  wire \mac_acc[15]_i_23_n_0 ;
  wire \mac_acc[15]_i_24_n_0 ;
  wire \mac_acc[15]_i_25_n_0 ;
  wire \mac_acc[15]_i_26_n_0 ;
  wire \mac_acc[15]_i_27_n_0 ;
  wire \mac_acc[15]_i_28_n_0 ;
  wire \mac_acc[15]_i_29_n_0 ;
  wire \mac_acc[15]_i_30_n_0 ;
  wire \mac_acc[15]_i_31_n_0 ;
  wire \mac_acc[15]_i_32_n_0 ;
  wire \mac_acc[15]_i_33_n_0 ;
  wire \mac_acc[15]_i_34_n_0 ;
  wire \mac_acc[15]_i_4_n_0 ;
  wire \mac_acc[15]_i_5_n_0 ;
  wire \mac_acc[15]_i_6_n_0 ;
  wire \mac_acc[15]_i_7_n_0 ;
  wire \mac_acc[15]_i_8_n_0 ;
  wire \mac_acc[15]_i_9_n_0 ;
  wire \mac_acc[16]_i_1_n_0 ;
  wire \mac_acc[17]_i_1_n_0 ;
  wire \mac_acc[18]_i_1_n_0 ;
  wire \mac_acc[19]_i_1_n_0 ;
  wire \mac_acc[1]_i_1_n_0 ;
  wire \mac_acc[20]_i_1_n_0 ;
  wire \mac_acc[21]_i_1_n_0 ;
  wire \mac_acc[22]_i_1_n_0 ;
  wire \mac_acc[23]_i_10_n_0 ;
  wire \mac_acc[23]_i_11_n_0 ;
  wire \mac_acc[23]_i_1_n_0 ;
  wire \mac_acc[23]_i_3_n_0 ;
  wire \mac_acc[23]_i_4_n_0 ;
  wire \mac_acc[23]_i_5_n_0 ;
  wire \mac_acc[23]_i_6_n_0 ;
  wire \mac_acc[23]_i_7_n_0 ;
  wire \mac_acc[23]_i_8_n_0 ;
  wire \mac_acc[23]_i_9_n_0 ;
  wire \mac_acc[24]_i_1_n_0 ;
  wire \mac_acc[25]_i_1_n_0 ;
  wire \mac_acc[26]_i_1_n_0 ;
  wire \mac_acc[27]_i_1_n_0 ;
  wire \mac_acc[28]_i_1_n_0 ;
  wire \mac_acc[29]_i_1_n_0 ;
  wire \mac_acc[2]_i_1_n_0 ;
  wire \mac_acc[30]_i_1_n_0 ;
  wire \mac_acc[31]_i_10_n_0 ;
  wire \mac_acc[31]_i_11_n_0 ;
  wire \mac_acc[31]_i_2_n_0 ;
  wire \mac_acc[31]_i_4_n_0 ;
  wire \mac_acc[31]_i_5_n_0 ;
  wire \mac_acc[31]_i_6_n_0 ;
  wire \mac_acc[31]_i_7_n_0 ;
  wire \mac_acc[31]_i_8_n_0 ;
  wire \mac_acc[31]_i_9_n_0 ;
  wire \mac_acc[3]_i_1_n_0 ;
  wire \mac_acc[4]_i_1_n_0 ;
  wire \mac_acc[5]_i_1_n_0 ;
  wire \mac_acc[6]_i_1_n_0 ;
  wire \mac_acc[7]_i_10_n_0 ;
  wire \mac_acc[7]_i_1_n_0 ;
  wire \mac_acc[7]_i_3_n_0 ;
  wire \mac_acc[7]_i_4_n_0 ;
  wire \mac_acc[7]_i_5_n_0 ;
  wire \mac_acc[7]_i_6_n_0 ;
  wire \mac_acc[7]_i_7_n_0 ;
  wire \mac_acc[7]_i_8_n_0 ;
  wire \mac_acc[7]_i_9_n_0 ;
  wire \mac_acc[8]_i_1_n_0 ;
  wire \mac_acc[9]_i_1_n_0 ;
  wire \mac_acc_reg[15]_i_12_n_0 ;
  wire \mac_acc_reg[15]_i_12_n_1 ;
  wire \mac_acc_reg[15]_i_12_n_2 ;
  wire \mac_acc_reg[15]_i_12_n_3 ;
  wire \mac_acc_reg[15]_i_12_n_4 ;
  wire \mac_acc_reg[15]_i_12_n_5 ;
  wire \mac_acc_reg[15]_i_12_n_6 ;
  wire \mac_acc_reg[15]_i_12_n_7 ;
  wire \mac_acc_reg[15]_i_13_n_14 ;
  wire \mac_acc_reg[15]_i_13_n_15 ;
  wire \mac_acc_reg[15]_i_13_n_7 ;
  wire \mac_acc_reg[15]_i_2_n_0 ;
  wire \mac_acc_reg[15]_i_2_n_1 ;
  wire \mac_acc_reg[15]_i_2_n_10 ;
  wire \mac_acc_reg[15]_i_2_n_11 ;
  wire \mac_acc_reg[15]_i_2_n_12 ;
  wire \mac_acc_reg[15]_i_2_n_13 ;
  wire \mac_acc_reg[15]_i_2_n_14 ;
  wire \mac_acc_reg[15]_i_2_n_15 ;
  wire \mac_acc_reg[15]_i_2_n_2 ;
  wire \mac_acc_reg[15]_i_2_n_3 ;
  wire \mac_acc_reg[15]_i_2_n_4 ;
  wire \mac_acc_reg[15]_i_2_n_5 ;
  wire \mac_acc_reg[15]_i_2_n_6 ;
  wire \mac_acc_reg[15]_i_2_n_7 ;
  wire \mac_acc_reg[15]_i_2_n_8 ;
  wire \mac_acc_reg[15]_i_2_n_9 ;
  wire \mac_acc_reg[15]_i_35_n_0 ;
  wire \mac_acc_reg[15]_i_35_n_1 ;
  wire \mac_acc_reg[15]_i_35_n_10 ;
  wire \mac_acc_reg[15]_i_35_n_11 ;
  wire \mac_acc_reg[15]_i_35_n_12 ;
  wire \mac_acc_reg[15]_i_35_n_13 ;
  wire \mac_acc_reg[15]_i_35_n_14 ;
  wire \mac_acc_reg[15]_i_35_n_15 ;
  wire \mac_acc_reg[15]_i_35_n_2 ;
  wire \mac_acc_reg[15]_i_35_n_3 ;
  wire \mac_acc_reg[15]_i_35_n_4 ;
  wire \mac_acc_reg[15]_i_35_n_5 ;
  wire \mac_acc_reg[15]_i_35_n_6 ;
  wire \mac_acc_reg[15]_i_35_n_7 ;
  wire \mac_acc_reg[15]_i_35_n_8 ;
  wire \mac_acc_reg[15]_i_35_n_9 ;
  wire \mac_acc_reg[15]_i_36_n_14 ;
  wire \mac_acc_reg[15]_i_36_n_15 ;
  wire \mac_acc_reg[15]_i_36_n_6 ;
  wire \mac_acc_reg[15]_i_36_n_7 ;
  wire \mac_acc_reg[15]_i_37_n_14 ;
  wire \mac_acc_reg[15]_i_37_n_15 ;
  wire \mac_acc_reg[15]_i_37_n_6 ;
  wire \mac_acc_reg[15]_i_37_n_7 ;
  wire \mac_acc_reg[15]_i_3_n_5 ;
  wire \mac_acc_reg[15]_i_3_n_6 ;
  wire \mac_acc_reg[15]_i_3_n_7 ;
  wire \mac_acc_reg[23]_i_2_n_0 ;
  wire \mac_acc_reg[23]_i_2_n_1 ;
  wire \mac_acc_reg[23]_i_2_n_10 ;
  wire \mac_acc_reg[23]_i_2_n_11 ;
  wire \mac_acc_reg[23]_i_2_n_12 ;
  wire \mac_acc_reg[23]_i_2_n_13 ;
  wire \mac_acc_reg[23]_i_2_n_14 ;
  wire \mac_acc_reg[23]_i_2_n_15 ;
  wire \mac_acc_reg[23]_i_2_n_2 ;
  wire \mac_acc_reg[23]_i_2_n_3 ;
  wire \mac_acc_reg[23]_i_2_n_4 ;
  wire \mac_acc_reg[23]_i_2_n_5 ;
  wire \mac_acc_reg[23]_i_2_n_6 ;
  wire \mac_acc_reg[23]_i_2_n_7 ;
  wire \mac_acc_reg[23]_i_2_n_8 ;
  wire \mac_acc_reg[23]_i_2_n_9 ;
  wire \mac_acc_reg[31]_i_3_n_1 ;
  wire \mac_acc_reg[31]_i_3_n_10 ;
  wire \mac_acc_reg[31]_i_3_n_11 ;
  wire \mac_acc_reg[31]_i_3_n_12 ;
  wire \mac_acc_reg[31]_i_3_n_13 ;
  wire \mac_acc_reg[31]_i_3_n_14 ;
  wire \mac_acc_reg[31]_i_3_n_15 ;
  wire \mac_acc_reg[31]_i_3_n_2 ;
  wire \mac_acc_reg[31]_i_3_n_3 ;
  wire \mac_acc_reg[31]_i_3_n_4 ;
  wire \mac_acc_reg[31]_i_3_n_5 ;
  wire \mac_acc_reg[31]_i_3_n_6 ;
  wire \mac_acc_reg[31]_i_3_n_7 ;
  wire \mac_acc_reg[31]_i_3_n_8 ;
  wire \mac_acc_reg[31]_i_3_n_9 ;
  wire \mac_acc_reg[7]_i_11_n_0 ;
  wire \mac_acc_reg[7]_i_11_n_1 ;
  wire \mac_acc_reg[7]_i_11_n_10 ;
  wire \mac_acc_reg[7]_i_11_n_11 ;
  wire \mac_acc_reg[7]_i_11_n_12 ;
  wire \mac_acc_reg[7]_i_11_n_2 ;
  wire \mac_acc_reg[7]_i_11_n_3 ;
  wire \mac_acc_reg[7]_i_11_n_4 ;
  wire \mac_acc_reg[7]_i_11_n_5 ;
  wire \mac_acc_reg[7]_i_11_n_6 ;
  wire \mac_acc_reg[7]_i_11_n_7 ;
  wire \mac_acc_reg[7]_i_11_n_8 ;
  wire \mac_acc_reg[7]_i_11_n_9 ;
  wire \mac_acc_reg[7]_i_12_n_0 ;
  wire \mac_acc_reg[7]_i_12_n_1 ;
  wire \mac_acc_reg[7]_i_12_n_10 ;
  wire \mac_acc_reg[7]_i_12_n_11 ;
  wire \mac_acc_reg[7]_i_12_n_12 ;
  wire \mac_acc_reg[7]_i_12_n_13 ;
  wire \mac_acc_reg[7]_i_12_n_14 ;
  wire \mac_acc_reg[7]_i_12_n_15 ;
  wire \mac_acc_reg[7]_i_12_n_2 ;
  wire \mac_acc_reg[7]_i_12_n_3 ;
  wire \mac_acc_reg[7]_i_12_n_4 ;
  wire \mac_acc_reg[7]_i_12_n_5 ;
  wire \mac_acc_reg[7]_i_12_n_6 ;
  wire \mac_acc_reg[7]_i_12_n_7 ;
  wire \mac_acc_reg[7]_i_12_n_8 ;
  wire \mac_acc_reg[7]_i_12_n_9 ;
  wire \mac_acc_reg[7]_i_2_n_0 ;
  wire \mac_acc_reg[7]_i_2_n_1 ;
  wire \mac_acc_reg[7]_i_2_n_10 ;
  wire \mac_acc_reg[7]_i_2_n_11 ;
  wire \mac_acc_reg[7]_i_2_n_12 ;
  wire \mac_acc_reg[7]_i_2_n_13 ;
  wire \mac_acc_reg[7]_i_2_n_14 ;
  wire \mac_acc_reg[7]_i_2_n_15 ;
  wire \mac_acc_reg[7]_i_2_n_2 ;
  wire \mac_acc_reg[7]_i_2_n_3 ;
  wire \mac_acc_reg[7]_i_2_n_4 ;
  wire \mac_acc_reg[7]_i_2_n_5 ;
  wire \mac_acc_reg[7]_i_2_n_6 ;
  wire \mac_acc_reg[7]_i_2_n_7 ;
  wire \mac_acc_reg[7]_i_2_n_8 ;
  wire \mac_acc_reg[7]_i_2_n_9 ;
  wire \mac_acc_reg_n_0_[0] ;
  wire \mac_acc_reg_n_0_[10] ;
  wire \mac_acc_reg_n_0_[11] ;
  wire \mac_acc_reg_n_0_[12] ;
  wire \mac_acc_reg_n_0_[13] ;
  wire \mac_acc_reg_n_0_[14] ;
  wire \mac_acc_reg_n_0_[15] ;
  wire \mac_acc_reg_n_0_[16] ;
  wire \mac_acc_reg_n_0_[17] ;
  wire \mac_acc_reg_n_0_[18] ;
  wire \mac_acc_reg_n_0_[19] ;
  wire \mac_acc_reg_n_0_[1] ;
  wire \mac_acc_reg_n_0_[20] ;
  wire \mac_acc_reg_n_0_[21] ;
  wire \mac_acc_reg_n_0_[22] ;
  wire \mac_acc_reg_n_0_[23] ;
  wire \mac_acc_reg_n_0_[24] ;
  wire \mac_acc_reg_n_0_[25] ;
  wire \mac_acc_reg_n_0_[26] ;
  wire \mac_acc_reg_n_0_[27] ;
  wire \mac_acc_reg_n_0_[28] ;
  wire \mac_acc_reg_n_0_[29] ;
  wire \mac_acc_reg_n_0_[2] ;
  wire \mac_acc_reg_n_0_[30] ;
  wire \mac_acc_reg_n_0_[3] ;
  wire \mac_acc_reg_n_0_[4] ;
  wire \mac_acc_reg_n_0_[5] ;
  wire \mac_acc_reg_n_0_[6] ;
  wire \mac_acc_reg_n_0_[7] ;
  wire \mac_acc_reg_n_0_[8] ;
  wire \mac_acc_reg_n_0_[9] ;
  wire mac_en;
  wire mac_en_i_2_n_0;
  wire mac_en_i_3_n_0;
  wire mac_en_i_4_n_0;
  wire mac_en_reg_n_0;
  wire \max_score[0]_i_1_n_0 ;
  wire \max_score[0]_i_2_n_0 ;
  wire \max_score[0]_i_3_n_0 ;
  wire \max_score[0]_i_4_n_0 ;
  wire \max_score[1]_i_1_n_0 ;
  wire \max_score[1]_i_2_n_0 ;
  wire \max_score[1]_i_3_n_0 ;
  wire \max_score[1]_i_4_n_0 ;
  wire \max_score[2]_i_1_n_0 ;
  wire \max_score[2]_i_2_n_0 ;
  wire \max_score[2]_i_3_n_0 ;
  wire \max_score[2]_i_4_n_0 ;
  wire \max_score[3]_i_1_n_0 ;
  wire \max_score[3]_i_2_n_0 ;
  wire \max_score[3]_i_3_n_0 ;
  wire \max_score[3]_i_4_n_0 ;
  wire \max_score[4]_i_1_n_0 ;
  wire \max_score[4]_i_2_n_0 ;
  wire \max_score[4]_i_3_n_0 ;
  wire \max_score[4]_i_4_n_0 ;
  wire \max_score[5]_i_1_n_0 ;
  wire \max_score[5]_i_2_n_0 ;
  wire \max_score[5]_i_3_n_0 ;
  wire \max_score[5]_i_4_n_0 ;
  wire \max_score[6]_i_1_n_0 ;
  wire \max_score[6]_i_2_n_0 ;
  wire \max_score[6]_i_3_n_0 ;
  wire \max_score[6]_i_4_n_0 ;
  wire \max_score[7]_i_10_n_0 ;
  wire \max_score[7]_i_11_n_0 ;
  wire \max_score[7]_i_12_n_0 ;
  wire \max_score[7]_i_13_n_0 ;
  wire \max_score[7]_i_14_n_0 ;
  wire \max_score[7]_i_15_n_0 ;
  wire \max_score[7]_i_16_n_0 ;
  wire \max_score[7]_i_2_n_0 ;
  wire \max_score[7]_i_4_n_0 ;
  wire \max_score[7]_i_5_n_0 ;
  wire \max_score[7]_i_6_n_0 ;
  wire \max_score[7]_i_7_n_0 ;
  wire \max_score[7]_i_8_n_0 ;
  wire \max_score[7]_i_9_n_0 ;
  wire \max_score_reg[7]_0 ;
  wire \max_score_reg[7]_i_3_n_5 ;
  wire \max_score_reg[7]_i_3_n_6 ;
  wire \max_score_reg[7]_i_3_n_7 ;
  wire \max_score_reg_n_0_[0] ;
  wire \max_score_reg_n_0_[1] ;
  wire \max_score_reg_n_0_[2] ;
  wire \max_score_reg_n_0_[3] ;
  wire \max_score_reg_n_0_[4] ;
  wire \max_score_reg_n_0_[5] ;
  wire \max_score_reg_n_0_[6] ;
  wire \max_score_reg_n_0_[7] ;
  wire [6:0]neuron_cnt;
  wire \neuron_cnt[0]_i_1_n_0 ;
  wire \neuron_cnt[1]_i_1_n_0 ;
  wire \neuron_cnt[2]_i_1_n_0 ;
  wire \neuron_cnt[2]_i_2_n_0 ;
  wire \neuron_cnt[2]_i_3_n_0 ;
  wire \neuron_cnt[3]_i_1_n_0 ;
  wire \neuron_cnt[3]_i_2_n_0 ;
  wire \neuron_cnt[3]_i_3_n_0 ;
  wire \neuron_cnt[3]_i_4_n_0 ;
  wire \neuron_cnt[4]_i_2_n_0 ;
  wire \neuron_cnt[4]_i_3_n_0 ;
  wire \neuron_cnt[4]_i_4_n_0 ;
  wire \neuron_cnt[4]_i_5_n_0 ;
  wire \neuron_cnt[4]_i_6_n_0 ;
  wire \neuron_cnt[4]_i_7_n_0 ;
  wire \neuron_cnt[5]_i_2_n_0 ;
  wire \neuron_cnt[5]_i_3_n_0 ;
  wire \neuron_cnt[5]_i_4_n_0 ;
  wire \neuron_cnt[5]_i_5_n_0 ;
  wire \neuron_cnt[6]_i_1_n_0 ;
  wire \neuron_cnt[6]_i_2_n_0 ;
  wire \neuron_cnt[6]_i_3_n_0 ;
  wire \neuron_cnt[6]_i_4_n_0 ;
  wire \neuron_cnt[6]_i_5_n_0 ;
  wire \neuron_cnt[6]_i_6_n_0 ;
  wire \neuron_cnt[6]_i_7_n_0 ;
  wire \neuron_cnt[6]_i_8_n_0 ;
  wire [5:4]neuron_cnt__0;
  wire \neuron_cnt_reg[6]_0 ;
  wire p_0_in0;
  wire [1:0]s_axi_araddr;
  wire sys_rst_n;
  wire u_quant_fc2_n_0;
  wire u_quant_fc2_n_1;
  wire u_quant_fc2_n_10;
  wire u_quant_fc2_n_11;
  wire u_quant_fc2_n_12;
  wire u_quant_fc2_n_13;
  wire u_quant_fc2_n_14;
  wire u_quant_fc2_n_15;
  wire u_quant_fc2_n_16;
  wire u_quant_fc2_n_17;
  wire u_quant_fc2_n_18;
  wire u_quant_fc2_n_19;
  wire u_quant_fc2_n_2;
  wire u_quant_fc2_n_20;
  wire u_quant_fc2_n_21;
  wire u_quant_fc2_n_22;
  wire u_quant_fc2_n_23;
  wire u_quant_fc2_n_24;
  wire u_quant_fc2_n_25;
  wire u_quant_fc2_n_26;
  wire u_quant_fc2_n_3;
  wire u_quant_fc2_n_4;
  wire u_quant_fc2_n_5;
  wire u_quant_fc2_n_6;
  wire u_quant_fc2_n_7;
  wire u_quant_fc2_n_8;
  wire u_quant_fc2_n_9;
  wire u_quant_fc3_n_0;
  wire [7:1]\NLW_mac_acc_reg[15]_i_13_CO_UNCONNECTED ;
  wire [7:2]\NLW_mac_acc_reg[15]_i_13_O_UNCONNECTED ;
  wire [7:3]\NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED ;
  wire [7:4]\NLW_mac_acc_reg[15]_i_3_O_UNCONNECTED ;
  wire [7:2]\NLW_mac_acc_reg[15]_i_36_CO_UNCONNECTED ;
  wire [7:2]\NLW_mac_acc_reg[15]_i_36_O_UNCONNECTED ;
  wire [7:2]\NLW_mac_acc_reg[15]_i_37_CO_UNCONNECTED ;
  wire [7:2]\NLW_mac_acc_reg[15]_i_37_O_UNCONNECTED ;
  wire [7:7]\NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED ;
  wire [7:4]\NLW_max_score_reg[7]_i_3_CO_UNCONNECTED ;
  wire [7:0]\NLW_max_score_reg[7]_i_3_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_state[3]_i_3_n_0 ),
        .I2(fc1_buf),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair71" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\FSM_onehot_state[3]_i_2_n_0 ),
        .I1(fc1_buf),
        .I2(\FSM_onehot_state[3]_i_3_n_0 ),
        .O(\FSM_onehot_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAA8AAAAAAAAAAAAA)) 
    \FSM_onehot_state[3]_i_2 
       (.I0(fc2_buf),
        .I1(\FSM_onehot_state[3]_i_4_n_0 ),
        .I2(neuron_cnt[4]),
        .I3(neuron_cnt[2]),
        .I4(\fc3_buf[7][6]_i_3_n_0 ),
        .I5(neuron_cnt[6]),
        .O(\FSM_onehot_state[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \FSM_onehot_state[3]_i_3 
       (.I0(\fc3_buf[7][6]_i_3_n_0 ),
        .I1(neuron_cnt[2]),
        .I2(neuron_cnt[4]),
        .I3(neuron_cnt[6]),
        .I4(neuron_cnt[5]),
        .I5(neuron_cnt[3]),
        .O(\FSM_onehot_state[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \FSM_onehot_state[3]_i_4 
       (.I0(neuron_cnt[5]),
        .I1(neuron_cnt[4]),
        .I2(neuron_cnt[3]),
        .O(\FSM_onehot_state[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \FSM_onehot_state[5]_i_1 
       (.I0(\FSM_onehot_state[5]_i_2_n_0 ),
        .I1(fc2_buf),
        .I2(\FSM_onehot_state[5]_i_3_n_0 ),
        .O(\FSM_onehot_state[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA8AAAAAAAAAAAAAA)) 
    \FSM_onehot_state[5]_i_2 
       (.I0(fc3_buf),
        .I1(neuron_cnt[2]),
        .I2(neuron_cnt[1]),
        .I3(\FSM_onehot_state[7]_i_5_n_0 ),
        .I4(neuron_cnt[3]),
        .I5(neuron_cnt[0]),
        .O(\FSM_onehot_state[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000800)) 
    \FSM_onehot_state[5]_i_3 
       (.I0(neuron_cnt[6]),
        .I1(\fc3_buf[7][6]_i_3_n_0 ),
        .I2(neuron_cnt[2]),
        .I3(neuron_cnt[4]),
        .I4(neuron_cnt[5]),
        .I5(neuron_cnt[3]),
        .O(\FSM_onehot_state[5]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFD5FF)) 
    \FSM_onehot_state[7]_i_1 
       (.I0(\FSM_onehot_state[7]_i_3_n_0 ),
        .I1(\neuron_cnt_reg[6]_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_state[7]_i_4_n_0 ),
        .I4(\class_out[3]_i_1_n_0 ),
        .O(\FSM_onehot_state[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1000000000000000)) 
    \FSM_onehot_state[7]_i_2 
       (.I0(neuron_cnt[2]),
        .I1(neuron_cnt[1]),
        .I2(\FSM_onehot_state[7]_i_5_n_0 ),
        .I3(neuron_cnt[3]),
        .I4(neuron_cnt[0]),
        .I5(fc3_buf),
        .O(\FSM_onehot_state[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000077707770777)) 
    \FSM_onehot_state[7]_i_3 
       (.I0(\fc3_buf[9][6]_i_5_n_0 ),
        .I1(fc3_buf),
        .I2(\FSM_onehot_state[7]_i_6_n_0 ),
        .I3(fc2_buf),
        .I4(\FSM_onehot_state[7]_i_7_n_0 ),
        .I5(fc1_buf),
        .O(\FSM_onehot_state[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \FSM_onehot_state[7]_i_4 
       (.I0(\FSM_onehot_state_reg_n_0_[5] ),
        .I1(\FSM_onehot_state_reg_n_0_[3] ),
        .I2(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \FSM_onehot_state[7]_i_5 
       (.I0(neuron_cnt[5]),
        .I1(neuron_cnt[4]),
        .I2(neuron_cnt[6]),
        .O(\FSM_onehot_state[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000020)) 
    \FSM_onehot_state[7]_i_6 
       (.I0(\input_cnt[8]_i_5_n_0 ),
        .I1(\input_cnt_reg_n_0_[2] ),
        .I2(\input_cnt_reg_n_0_[0] ),
        .I3(\input_cnt_reg_n_0_[1] ),
        .I4(\input_cnt_reg_n_0_[8] ),
        .I5(\input_cnt_reg_n_0_[7] ),
        .O(\FSM_onehot_state[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \FSM_onehot_state[7]_i_7 
       (.I0(\fc3_buf[9][6]_i_6_n_0 ),
        .I1(\input_cnt_reg_n_0_[2] ),
        .I2(\input_cnt_reg_n_0_[4] ),
        .I3(\input_cnt_reg_n_0_[6] ),
        .I4(\input_cnt_reg_n_0_[8] ),
        .I5(\input_cnt_reg_n_0_[7] ),
        .O(\FSM_onehot_state[7]_i_7_n_0 ));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .D(\FSM_onehot_state_reg_n_0_[7] ),
        .PRE(\max_score_reg[7]_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state_reg_n_0_[1] ),
        .Q(fc1_buf));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state[3]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[3] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state_reg_n_0_[3] ),
        .Q(fc2_buf));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[5] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state[5]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[5] ));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[6] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state_reg_n_0_[5] ),
        .Q(fc3_buf));
  (* FSM_ENCODED_STATES = "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[7] 
       (.C(aclk),
        .CE(\FSM_onehot_state[7]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\FSM_onehot_state[7]_i_2_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[7] ));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \S_AXI_RDATA[0]_i_1 
       (.I0(Q[0]),
        .I1(s_axi_araddr[1]),
        .I2(core_busy),
        .I3(s_axi_araddr[0]),
        .I4(\S_AXI_RDATA_reg[3] [0]),
        .O(D[0]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \S_AXI_RDATA[1]_i_1 
       (.I0(Q[1]),
        .I1(s_axi_araddr[1]),
        .I2(core_done),
        .I3(s_axi_araddr[0]),
        .I4(ctrl_soft_rst_n),
        .O(D[1]));
  LUT5 #(
    .INIT(32'h30BB3088)) 
    \S_AXI_RDATA[2]_i_1 
       (.I0(Q[2]),
        .I1(s_axi_araddr[1]),
        .I2(done_reg_0),
        .I3(s_axi_araddr[0]),
        .I4(\S_AXI_RDATA_reg[3] [1]),
        .O(D[2]));
  LUT4 #(
    .INIT(16'h0A0C)) 
    \S_AXI_RDATA[3]_i_1 
       (.I0(Q[3]),
        .I1(\S_AXI_RDATA_reg[3] [2]),
        .I2(s_axi_araddr[0]),
        .I3(s_axi_araddr[1]),
        .O(D[3]));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \best_class[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[0]),
        .O(\best_class[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair82" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \best_class[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[1]),
        .O(\best_class[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \best_class[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[2]),
        .O(\best_class[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \best_class[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[3]),
        .O(\best_class[3]_i_1_n_0 ));
  FDCE \best_class_reg[0] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class[0]_i_1_n_0 ),
        .Q(\best_class_reg_n_0_[0] ));
  FDCE \best_class_reg[1] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class[1]_i_1_n_0 ),
        .Q(\best_class_reg_n_0_[1] ));
  FDCE \best_class_reg[2] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class[2]_i_1_n_0 ),
        .Q(\best_class_reg_n_0_[2] ));
  FDCE \best_class_reg[3] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class[3]_i_1_n_0 ),
        .Q(\best_class_reg_n_0_[3] ));
  LUT3 #(
    .INIT(8'h83)) 
    busy_i_1
       (.I0(done_reg_0),
        .I1(done_reg_2[0]),
        .I2(done_reg_2[1]),
        .O(done_reg_1));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAA08)) 
    \class_out[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[3]),
        .I2(\fc3_buf[8][6]_i_3_n_0 ),
        .I3(neuron_cnt[5]),
        .I4(neuron_cnt[4]),
        .I5(neuron_cnt[6]),
        .O(\class_out[3]_i_1_n_0 ));
  FDCE \class_out_reg[0] 
       (.C(aclk),
        .CE(\class_out[3]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class_reg_n_0_[0] ),
        .Q(Q[0]));
  FDCE \class_out_reg[1] 
       (.C(aclk),
        .CE(\class_out[3]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class_reg_n_0_[1] ),
        .Q(Q[1]));
  FDCE \class_out_reg[2] 
       (.C(aclk),
        .CE(\class_out[3]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class_reg_n_0_[2] ),
        .Q(Q[2]));
  FDCE \class_out_reg[3] 
       (.C(aclk),
        .CE(\class_out[3]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\best_class_reg_n_0_[3] ),
        .Q(Q[3]));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_1
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_1_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_1__0
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_2
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_2_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_2__0
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_2__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_3
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_3_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_3__0
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_3__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_4
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_4_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_4__0
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_4__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry__0_i_5
       (.I0(p_0_in0),
        .O(data_out1_carry__0_i_5_n_0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT4 #(
    .INIT(16'hABA8)) 
    done_i_1__1
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(\class_out[3]_i_1_n_0 ),
        .I3(done_reg_0),
        .O(done_i_1__1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    done_i_1__2
       (.I0(done_reg_2[1]),
        .I1(done_reg_0),
        .O(\FSM_sequential_state_reg[1] ));
  FDCE done_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\max_score_reg[7]_0 ),
        .D(done_i_1__1_n_0),
        .Q(done_reg_0));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \fc3_buf[0][6]_i_2 
       (.I0(\fc3_buf[8][6]_i_3_n_0 ),
        .I1(sys_rst_n),
        .I2(\fc3_buf[9][6]_i_5_n_0 ),
        .I3(fc3_buf),
        .I4(neuron_cnt[0]),
        .I5(neuron_cnt[3]),
        .O(\fc3_buf[0][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \fc3_buf[1][6]_i_2 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[0]),
        .I2(\fc3_buf[2][6]_i_3_n_0 ),
        .I3(sys_rst_n),
        .I4(\fc3_buf[9][6]_i_5_n_0 ),
        .I5(fc3_buf),
        .O(\fc3_buf[1][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \fc3_buf[2][6]_i_2 
       (.I0(neuron_cnt[0]),
        .I1(neuron_cnt[1]),
        .I2(\fc3_buf[2][6]_i_3_n_0 ),
        .I3(sys_rst_n),
        .I4(\fc3_buf[9][6]_i_5_n_0 ),
        .I5(fc3_buf),
        .O(\fc3_buf[2][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair81" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \fc3_buf[2][6]_i_3 
       (.I0(neuron_cnt[2]),
        .I1(neuron_cnt[3]),
        .O(\fc3_buf[2][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000008000000000)) 
    \fc3_buf[3][6]_i_2 
       (.I0(fc3_buf),
        .I1(\fc3_buf[9][6]_i_5_n_0 ),
        .I2(sys_rst_n),
        .I3(neuron_cnt[2]),
        .I4(neuron_cnt[3]),
        .I5(\fc3_buf[7][6]_i_3_n_0 ),
        .O(\fc3_buf[3][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000010000000)) 
    \fc3_buf[4][6]_i_2 
       (.I0(neuron_cnt[0]),
        .I1(neuron_cnt[1]),
        .I2(sys_rst_n),
        .I3(\fc3_buf[9][6]_i_5_n_0 ),
        .I4(fc3_buf),
        .I5(\fc3_buf[5][6]_i_3_n_0 ),
        .O(\fc3_buf[4][6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000040000000)) 
    \fc3_buf[5][6]_i_2 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[0]),
        .I2(sys_rst_n),
        .I3(\fc3_buf[9][6]_i_5_n_0 ),
        .I4(fc3_buf),
        .I5(\fc3_buf[5][6]_i_3_n_0 ),
        .O(\fc3_buf[5][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \fc3_buf[5][6]_i_3 
       (.I0(neuron_cnt[3]),
        .I1(neuron_cnt[2]),
        .O(\fc3_buf[5][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000080)) 
    \fc3_buf[6][6]_i_2 
       (.I0(fc3_buf),
        .I1(\fc3_buf[9][6]_i_5_n_0 ),
        .I2(sys_rst_n),
        .I3(neuron_cnt[3]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf[6][6]_i_3_n_0 ),
        .O(\fc3_buf[6][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \fc3_buf[6][6]_i_3 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[2]),
        .O(\fc3_buf[6][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \fc3_buf[7][6]_i_2 
       (.I0(fc3_buf),
        .I1(\fc3_buf[9][6]_i_5_n_0 ),
        .I2(sys_rst_n),
        .I3(\fc3_buf[7][6]_i_3_n_0 ),
        .I4(neuron_cnt[3]),
        .I5(neuron_cnt[2]),
        .O(\fc3_buf[7][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair80" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fc3_buf[7][6]_i_3 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[0]),
        .O(\fc3_buf[7][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000800000000000)) 
    \fc3_buf[8][6]_i_2 
       (.I0(\fc3_buf[8][6]_i_3_n_0 ),
        .I1(sys_rst_n),
        .I2(\fc3_buf[9][6]_i_5_n_0 ),
        .I3(fc3_buf),
        .I4(neuron_cnt[0]),
        .I5(neuron_cnt[3]),
        .O(\fc3_buf[8][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \fc3_buf[8][6]_i_3 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[2]),
        .O(\fc3_buf[8][6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0200000000000000)) 
    \fc3_buf[9][6]_i_2 
       (.I0(\fc3_buf[9][6]_i_4_n_0 ),
        .I1(neuron_cnt[1]),
        .I2(neuron_cnt[2]),
        .I3(sys_rst_n),
        .I4(\fc3_buf[9][6]_i_5_n_0 ),
        .I5(fc3_buf),
        .O(\fc3_buf[9][6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair79" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \fc3_buf[9][6]_i_4 
       (.I0(neuron_cnt[3]),
        .I1(neuron_cnt[0]),
        .O(\fc3_buf[9][6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0008000000000000)) 
    \fc3_buf[9][6]_i_5 
       (.I0(\fc3_buf[9][6]_i_6_n_0 ),
        .I1(\input_cnt_reg_n_0_[6] ),
        .I2(\input_cnt_reg_n_0_[7] ),
        .I3(\input_cnt_reg_n_0_[8] ),
        .I4(\input_cnt_reg_n_0_[4] ),
        .I5(\input_cnt_reg_n_0_[2] ),
        .O(\fc3_buf[9][6]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h0010)) 
    \fc3_buf[9][6]_i_6 
       (.I0(\input_cnt_reg_n_0_[3] ),
        .I1(\input_cnt_reg_n_0_[5] ),
        .I2(\input_cnt_reg_n_0_[0] ),
        .I3(\input_cnt_reg_n_0_[1] ),
        .O(\fc3_buf[9][6]_i_6_n_0 ));
  FDRE \fc3_buf_reg[0][0] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[0]_10 [0]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][1] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[0]_10 [1]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][2] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[0]_10 [2]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][3] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[0]_10 [3]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][4] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[0]_10 [4]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][5] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[0]_10 [5]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][6] 
       (.C(aclk),
        .CE(\fc3_buf[0][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[0]_10 [6]),
        .R(u_quant_fc2_n_25));
  FDRE \fc3_buf_reg[0][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_26),
        .Q(\fc3_buf_reg[0]_10 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[1][0] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[1]_9 [0]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][1] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[1]_9 [1]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][2] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[1]_9 [2]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][3] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[1]_9 [3]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][4] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[1]_9 [4]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][5] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[1]_9 [5]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][6] 
       (.C(aclk),
        .CE(\fc3_buf[1][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[1]_9 [6]),
        .R(u_quant_fc2_n_23));
  FDRE \fc3_buf_reg[1][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_24),
        .Q(\fc3_buf_reg[1]_9 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[2][0] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[2]_8 [0]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][1] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[2]_8 [1]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][2] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[2]_8 [2]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][3] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[2]_8 [3]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][4] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[2]_8 [4]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][5] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[2]_8 [5]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][6] 
       (.C(aclk),
        .CE(\fc3_buf[2][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[2]_8 [6]),
        .R(u_quant_fc2_n_21));
  FDRE \fc3_buf_reg[2][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_22),
        .Q(\fc3_buf_reg[2]_8 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[3][0] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[3]_7 [0]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][1] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[3]_7 [1]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][2] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[3]_7 [2]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][3] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[3]_7 [3]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][4] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[3]_7 [4]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][5] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[3]_7 [5]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][6] 
       (.C(aclk),
        .CE(\fc3_buf[3][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[3]_7 [6]),
        .R(u_quant_fc2_n_19));
  FDRE \fc3_buf_reg[3][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_20),
        .Q(\fc3_buf_reg[3]_7 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[4][0] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[4]_6 [0]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][1] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[4]_6 [1]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][2] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[4]_6 [2]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][3] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[4]_6 [3]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][4] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[4]_6 [4]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][5] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[4]_6 [5]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][6] 
       (.C(aclk),
        .CE(\fc3_buf[4][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[4]_6 [6]),
        .R(u_quant_fc2_n_17));
  FDRE \fc3_buf_reg[4][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_18),
        .Q(\fc3_buf_reg[4]_6 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[5][0] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[5]_5 [0]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][1] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[5]_5 [1]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][2] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[5]_5 [2]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][3] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[5]_5 [3]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][4] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[5]_5 [4]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][5] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[5]_5 [5]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][6] 
       (.C(aclk),
        .CE(\fc3_buf[5][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[5]_5 [6]),
        .R(u_quant_fc2_n_15));
  FDRE \fc3_buf_reg[5][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_16),
        .Q(\fc3_buf_reg[5]_5 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[6][0] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[6]_4 [0]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][1] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[6]_4 [1]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][2] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[6]_4 [2]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][3] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[6]_4 [3]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][4] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[6]_4 [4]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][5] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[6]_4 [5]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][6] 
       (.C(aclk),
        .CE(\fc3_buf[6][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[6]_4 [6]),
        .R(u_quant_fc2_n_13));
  FDRE \fc3_buf_reg[6][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_14),
        .Q(\fc3_buf_reg[6]_4 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[7][0] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[7]_3 [0]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][1] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[7]_3 [1]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][2] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[7]_3 [2]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][3] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[7]_3 [3]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][4] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[7]_3 [4]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][5] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[7]_3 [5]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][6] 
       (.C(aclk),
        .CE(\fc3_buf[7][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[7]_3 [6]),
        .R(u_quant_fc2_n_11));
  FDRE \fc3_buf_reg[7][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_12),
        .Q(\fc3_buf_reg[7]_3 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[8][0] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[8]_2 [0]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][1] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[8]_2 [1]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][2] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[8]_2 [2]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][3] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[8]_2 [3]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][4] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[8]_2 [4]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][5] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[8]_2 [5]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][6] 
       (.C(aclk),
        .CE(\fc3_buf[8][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[8]_2 [6]),
        .R(u_quant_fc2_n_9));
  FDRE \fc3_buf_reg[8][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_10),
        .Q(\fc3_buf_reg[8]_2 [7]),
        .R(1'b0));
  FDRE \fc3_buf_reg[9][0] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_6),
        .Q(\fc3_buf_reg[9]_1 [0]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][1] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_5),
        .Q(\fc3_buf_reg[9]_1 [1]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][2] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_4),
        .Q(\fc3_buf_reg[9]_1 [2]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][3] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_3),
        .Q(\fc3_buf_reg[9]_1 [3]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][4] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_2),
        .Q(\fc3_buf_reg[9]_1 [4]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][5] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_1),
        .Q(\fc3_buf_reg[9]_1 [5]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][6] 
       (.C(aclk),
        .CE(\fc3_buf[9][6]_i_2_n_0 ),
        .D(u_quant_fc2_n_0),
        .Q(\fc3_buf_reg[9]_1 [6]),
        .R(u_quant_fc2_n_7));
  FDRE \fc3_buf_reg[9][7] 
       (.C(aclk),
        .CE(1'b1),
        .D(u_quant_fc2_n_8),
        .Q(\fc3_buf_reg[9]_1 [7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT4 #(
    .INIT(16'h5554)) 
    \input_cnt[0]_i_1 
       (.I0(\input_cnt_reg_n_0_[0] ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\input_cnt[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT5 #(
    .INIT(32'h00FEFE00)) 
    \input_cnt[1]_i_1 
       (.I0(fc1_buf),
        .I1(fc2_buf),
        .I2(fc3_buf),
        .I3(\input_cnt_reg_n_0_[0] ),
        .I4(\input_cnt_reg_n_0_[1] ),
        .O(\input_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00FEFEFEFE000000)) 
    \input_cnt[2]_i_1 
       (.I0(fc1_buf),
        .I1(fc2_buf),
        .I2(fc3_buf),
        .I3(\input_cnt_reg_n_0_[1] ),
        .I4(\input_cnt_reg_n_0_[0] ),
        .I5(\input_cnt_reg_n_0_[2] ),
        .O(\input_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \input_cnt[3]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt_reg_n_0_[2] ),
        .I2(\input_cnt_reg_n_0_[0] ),
        .I3(\input_cnt_reg_n_0_[1] ),
        .I4(\input_cnt_reg_n_0_[3] ),
        .O(\input_cnt[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1555555540000000)) 
    \input_cnt[4]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt_reg_n_0_[1] ),
        .I2(\input_cnt_reg_n_0_[0] ),
        .I3(\input_cnt_reg_n_0_[2] ),
        .I4(\input_cnt_reg_n_0_[3] ),
        .I5(\input_cnt_reg_n_0_[4] ),
        .O(\input_cnt[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h15554000)) 
    \input_cnt[5]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt[8]_i_4_n_0 ),
        .I2(\input_cnt_reg_n_0_[3] ),
        .I3(\input_cnt_reg_n_0_[4] ),
        .I4(\input_cnt_reg_n_0_[5] ),
        .O(\input_cnt[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1555555540000000)) 
    \input_cnt[6]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt_reg_n_0_[4] ),
        .I2(\input_cnt_reg_n_0_[3] ),
        .I3(\input_cnt[8]_i_4_n_0 ),
        .I4(\input_cnt_reg_n_0_[5] ),
        .I5(\input_cnt_reg_n_0_[6] ),
        .O(\input_cnt[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1444444444444444)) 
    \input_cnt[7]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt_reg_n_0_[7] ),
        .I2(\input_cnt_reg_n_0_[2] ),
        .I3(\input_cnt_reg_n_0_[0] ),
        .I4(\input_cnt_reg_n_0_[1] ),
        .I5(\input_cnt[8]_i_5_n_0 ),
        .O(\input_cnt[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \input_cnt[8]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[3] ),
        .I2(\FSM_onehot_state_reg_n_0_[5] ),
        .I3(fc1_buf),
        .I4(fc2_buf),
        .I5(fc3_buf),
        .O(input_cnt));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT5 #(
    .INIT(32'h15554000)) 
    \input_cnt[8]_i_2 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(\input_cnt_reg_n_0_[7] ),
        .I2(\input_cnt[8]_i_4_n_0 ),
        .I3(\input_cnt[8]_i_5_n_0 ),
        .I4(\input_cnt_reg_n_0_[8] ),
        .O(\input_cnt[8]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \input_cnt[8]_i_3 
       (.I0(fc3_buf),
        .I1(fc2_buf),
        .I2(fc1_buf),
        .O(\input_cnt[8]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \input_cnt[8]_i_4 
       (.I0(\input_cnt_reg_n_0_[2] ),
        .I1(\input_cnt_reg_n_0_[0] ),
        .I2(\input_cnt_reg_n_0_[1] ),
        .O(\input_cnt[8]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \input_cnt[8]_i_5 
       (.I0(\input_cnt_reg_n_0_[3] ),
        .I1(\input_cnt_reg_n_0_[4] ),
        .I2(\input_cnt_reg_n_0_[6] ),
        .I3(\input_cnt_reg_n_0_[5] ),
        .O(\input_cnt[8]_i_5_n_0 ));
  FDCE \input_cnt_reg[0] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[0]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[0] ));
  FDCE \input_cnt_reg[1] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[1]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[1] ));
  FDCE \input_cnt_reg[2] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[2]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[2] ));
  FDCE \input_cnt_reg[3] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[3]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[3] ));
  FDCE \input_cnt_reg[4] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[4]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[4] ));
  FDCE \input_cnt_reg[5] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[5]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[5] ));
  FDCE \input_cnt_reg[6] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[6]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[6] ));
  FDCE \input_cnt_reg[7] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[7]_i_1_n_0 ),
        .Q(\input_cnt_reg_n_0_[7] ));
  FDCE \input_cnt_reg[8] 
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(\input_cnt[8]_i_2_n_0 ),
        .Q(\input_cnt_reg_n_0_[8] ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[0]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_15 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[10]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_13 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[11]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_12 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[12]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_11 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[13]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_10 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[14]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_9 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[15]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_8 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[15]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_10 
       (.I0(\mac_acc_reg_n_0_[9] ),
        .I1(mac_acc1[9]),
        .O(\mac_acc[15]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_11 
       (.I0(\mac_acc_reg_n_0_[8] ),
        .I1(mac_acc1[8]),
        .O(\mac_acc[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \mac_acc[15]_i_14 
       (.I0(\mac_acc_reg[15]_i_35_n_9 ),
        .I1(\mac_acc_reg[15]_i_36_n_14 ),
        .O(\mac_acc[15]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \mac_acc[15]_i_15 
       (.I0(\mac_acc_reg[15]_i_35_n_10 ),
        .I1(\mac_acc_reg[15]_i_36_n_15 ),
        .O(\mac_acc[15]_i_15_n_0 ));
  LUT3 #(
    .INIT(8'h78)) 
    \mac_acc[15]_i_16 
       (.I0(\mac_acc_reg[15]_i_36_n_6 ),
        .I1(\mac_acc_reg[15]_i_35_n_8 ),
        .I2(\mac_acc_reg[15]_i_13_n_15 ),
        .O(\mac_acc[15]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \mac_acc[15]_i_17 
       (.I0(\mac_acc_reg[15]_i_36_n_14 ),
        .I1(\mac_acc_reg[15]_i_35_n_9 ),
        .I2(\mac_acc_reg[15]_i_36_n_6 ),
        .I3(\mac_acc_reg[15]_i_35_n_8 ),
        .O(\mac_acc[15]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \mac_acc[15]_i_18 
       (.I0(\mac_acc_reg[15]_i_36_n_15 ),
        .I1(\mac_acc_reg[15]_i_35_n_10 ),
        .I2(\mac_acc_reg[15]_i_36_n_14 ),
        .I3(\mac_acc_reg[15]_i_35_n_9 ),
        .O(\mac_acc[15]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \mac_acc[15]_i_19 
       (.I0(\mac_acc_reg[15]_i_35_n_11 ),
        .I1(\mac_acc_reg[15]_i_37_n_6 ),
        .I2(\mac_acc_reg[7]_i_12_n_8 ),
        .O(\mac_acc[15]_i_19_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \mac_acc[15]_i_20 
       (.I0(\mac_acc_reg[15]_i_35_n_12 ),
        .I1(\mac_acc_reg[15]_i_37_n_14 ),
        .I2(\mac_acc_reg[7]_i_12_n_9 ),
        .O(\mac_acc[15]_i_20_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \mac_acc[15]_i_21 
       (.I0(\mac_acc_reg[15]_i_35_n_13 ),
        .I1(\mac_acc_reg[15]_i_37_n_15 ),
        .I2(\mac_acc_reg[7]_i_12_n_10 ),
        .O(\mac_acc[15]_i_21_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT3 #(
    .INIT(8'hE8)) 
    \mac_acc[15]_i_22 
       (.I0(\mac_acc_reg[15]_i_35_n_14 ),
        .I1(\mac_acc_reg[7]_i_11_n_8 ),
        .I2(\mac_acc_reg[7]_i_12_n_11 ),
        .O(\mac_acc[15]_i_22_n_0 ));
  LUT3 #(
    .INIT(8'hE8)) 
    \mac_acc[15]_i_23 
       (.I0(\mac_acc_reg[15]_i_35_n_15 ),
        .I1(\mac_acc_reg[7]_i_11_n_9 ),
        .I2(\mac_acc_reg[7]_i_12_n_12 ),
        .O(\mac_acc[15]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \mac_acc[15]_i_24 
       (.I0(\mac_acc_reg[7]_i_12_n_13 ),
        .I1(\mac_acc_reg[7]_i_11_n_10 ),
        .O(\mac_acc[15]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \mac_acc[15]_i_25 
       (.I0(\mac_acc_reg[7]_i_12_n_14 ),
        .I1(\mac_acc_reg[7]_i_11_n_11 ),
        .O(\mac_acc[15]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \mac_acc[15]_i_26 
       (.I0(\mac_acc_reg[7]_i_12_n_15 ),
        .I1(\mac_acc_reg[7]_i_11_n_12 ),
        .O(\mac_acc[15]_i_26_n_0 ));
  LUT5 #(
    .INIT(32'hE81717E8)) 
    \mac_acc[15]_i_27 
       (.I0(\mac_acc_reg[7]_i_12_n_8 ),
        .I1(\mac_acc_reg[15]_i_37_n_6 ),
        .I2(\mac_acc_reg[15]_i_35_n_11 ),
        .I3(\mac_acc_reg[15]_i_36_n_15 ),
        .I4(\mac_acc_reg[15]_i_35_n_10 ),
        .O(\mac_acc[15]_i_27_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \mac_acc[15]_i_28 
       (.I0(\mac_acc[15]_i_20_n_0 ),
        .I1(\mac_acc_reg[15]_i_35_n_11 ),
        .I2(\mac_acc_reg[15]_i_37_n_6 ),
        .I3(\mac_acc_reg[7]_i_12_n_8 ),
        .O(\mac_acc[15]_i_28_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \mac_acc[15]_i_29 
       (.I0(\mac_acc_reg[15]_i_35_n_12 ),
        .I1(\mac_acc_reg[15]_i_37_n_14 ),
        .I2(\mac_acc_reg[7]_i_12_n_9 ),
        .I3(\mac_acc[15]_i_21_n_0 ),
        .O(\mac_acc[15]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \mac_acc[15]_i_30 
       (.I0(\mac_acc_reg[15]_i_35_n_13 ),
        .I1(\mac_acc_reg[15]_i_37_n_15 ),
        .I2(\mac_acc_reg[7]_i_12_n_10 ),
        .I3(\mac_acc[15]_i_22_n_0 ),
        .O(\mac_acc[15]_i_30_n_0 ));
  (* HLUTNM = "lutpair0" *) 
  LUT4 #(
    .INIT(16'h6996)) 
    \mac_acc[15]_i_31 
       (.I0(\mac_acc_reg[15]_i_35_n_14 ),
        .I1(\mac_acc_reg[7]_i_11_n_8 ),
        .I2(\mac_acc_reg[7]_i_12_n_11 ),
        .I3(\mac_acc[15]_i_23_n_0 ),
        .O(\mac_acc[15]_i_31_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \mac_acc[15]_i_32 
       (.I0(\mac_acc_reg[15]_i_35_n_15 ),
        .I1(\mac_acc_reg[7]_i_11_n_9 ),
        .I2(\mac_acc_reg[7]_i_12_n_12 ),
        .I3(\mac_acc[15]_i_24_n_0 ),
        .O(\mac_acc[15]_i_32_n_0 ));
  LUT4 #(
    .INIT(16'h9666)) 
    \mac_acc[15]_i_33 
       (.I0(\mac_acc_reg[7]_i_12_n_13 ),
        .I1(\mac_acc_reg[7]_i_11_n_10 ),
        .I2(\mac_acc_reg[7]_i_11_n_11 ),
        .I3(\mac_acc_reg[7]_i_12_n_14 ),
        .O(\mac_acc[15]_i_33_n_0 ));
  LUT4 #(
    .INIT(16'h8778)) 
    \mac_acc[15]_i_34 
       (.I0(\mac_acc_reg[7]_i_11_n_12 ),
        .I1(\mac_acc_reg[7]_i_12_n_15 ),
        .I2(\mac_acc_reg[7]_i_11_n_11 ),
        .I3(\mac_acc_reg[7]_i_12_n_14 ),
        .O(\mac_acc[15]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_4 
       (.I0(mac_acc1[15]),
        .I1(\mac_acc_reg_n_0_[15] ),
        .O(\mac_acc[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_5 
       (.I0(\mac_acc_reg_n_0_[14] ),
        .I1(mac_acc1[14]),
        .O(\mac_acc[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_6 
       (.I0(\mac_acc_reg_n_0_[13] ),
        .I1(mac_acc1[13]),
        .O(\mac_acc[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_7 
       (.I0(\mac_acc_reg_n_0_[12] ),
        .I1(mac_acc1[12]),
        .O(\mac_acc[15]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_8 
       (.I0(\mac_acc_reg_n_0_[11] ),
        .I1(mac_acc1[11]),
        .O(\mac_acc[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[15]_i_9 
       (.I0(\mac_acc_reg_n_0_[10] ),
        .I1(mac_acc1[10]),
        .O(\mac_acc[15]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[16]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_15 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[16]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[17]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_14 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[17]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[18]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_13 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[18]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[19]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_12 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[19]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[1]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_14 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[20]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_11 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[20]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[21]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_10 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[21]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[22]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_9 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[22]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[23]_i_1 
       (.I0(\mac_acc_reg[23]_i_2_n_8 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[23]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_10 
       (.I0(\mac_acc_reg_n_0_[16] ),
        .I1(\mac_acc_reg_n_0_[17] ),
        .O(\mac_acc[23]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[23]_i_11 
       (.I0(mac_acc1[15]),
        .I1(\mac_acc_reg_n_0_[16] ),
        .O(\mac_acc[23]_i_11_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \mac_acc[23]_i_3 
       (.I0(mac_acc1[15]),
        .O(\mac_acc[23]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_4 
       (.I0(\mac_acc_reg_n_0_[22] ),
        .I1(\mac_acc_reg_n_0_[23] ),
        .O(\mac_acc[23]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_5 
       (.I0(\mac_acc_reg_n_0_[21] ),
        .I1(\mac_acc_reg_n_0_[22] ),
        .O(\mac_acc[23]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_6 
       (.I0(\mac_acc_reg_n_0_[20] ),
        .I1(\mac_acc_reg_n_0_[21] ),
        .O(\mac_acc[23]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_7 
       (.I0(\mac_acc_reg_n_0_[19] ),
        .I1(\mac_acc_reg_n_0_[20] ),
        .O(\mac_acc[23]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_8 
       (.I0(\mac_acc_reg_n_0_[18] ),
        .I1(\mac_acc_reg_n_0_[19] ),
        .O(\mac_acc[23]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[23]_i_9 
       (.I0(\mac_acc_reg_n_0_[17] ),
        .I1(\mac_acc_reg_n_0_[18] ),
        .O(\mac_acc[23]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[24]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_15 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[24]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[25]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_14 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[25]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[26]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_13 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[26]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[27]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_12 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[27]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[28]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_11 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[28]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[29]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_10 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[29]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[2]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_13 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[30]_i_1 
       (.I0(\mac_acc_reg[31]_i_3_n_9 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[30]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFF4)) 
    \mac_acc[31]_i_1 
       (.I0(\input_cnt[8]_i_3_n_0 ),
        .I1(mac_en_reg_n_0),
        .I2(\FSM_onehot_state_reg_n_0_[5] ),
        .I3(\FSM_onehot_state_reg_n_0_[3] ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .O(mac_acc));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_10 
       (.I0(\mac_acc_reg_n_0_[24] ),
        .I1(\mac_acc_reg_n_0_[25] ),
        .O(\mac_acc[31]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_11 
       (.I0(\mac_acc_reg_n_0_[23] ),
        .I1(\mac_acc_reg_n_0_[24] ),
        .O(\mac_acc[31]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[31]_i_2 
       (.I0(\mac_acc_reg[31]_i_3_n_8 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[31]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_4 
       (.I0(\mac_acc_reg_n_0_[30] ),
        .I1(p_0_in0),
        .O(\mac_acc[31]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_5 
       (.I0(\mac_acc_reg_n_0_[29] ),
        .I1(\mac_acc_reg_n_0_[30] ),
        .O(\mac_acc[31]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_6 
       (.I0(\mac_acc_reg_n_0_[28] ),
        .I1(\mac_acc_reg_n_0_[29] ),
        .O(\mac_acc[31]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_7 
       (.I0(\mac_acc_reg_n_0_[27] ),
        .I1(\mac_acc_reg_n_0_[28] ),
        .O(\mac_acc[31]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_8 
       (.I0(\mac_acc_reg_n_0_[26] ),
        .I1(\mac_acc_reg_n_0_[27] ),
        .O(\mac_acc[31]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \mac_acc[31]_i_9 
       (.I0(\mac_acc_reg_n_0_[25] ),
        .I1(\mac_acc_reg_n_0_[26] ),
        .O(\mac_acc[31]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[3]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_12 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[4]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_11 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[5]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_10 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[6]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_9 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[7]_i_1 
       (.I0(\mac_acc_reg[7]_i_2_n_8 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[7]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_10 
       (.I0(\mac_acc_reg_n_0_[0] ),
        .I1(mac_acc1[0]),
        .O(\mac_acc[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_3 
       (.I0(\mac_acc_reg_n_0_[7] ),
        .I1(mac_acc1[7]),
        .O(\mac_acc[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_4 
       (.I0(\mac_acc_reg_n_0_[6] ),
        .I1(mac_acc1[6]),
        .O(\mac_acc[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_5 
       (.I0(\mac_acc_reg_n_0_[5] ),
        .I1(mac_acc1[5]),
        .O(\mac_acc[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_6 
       (.I0(\mac_acc_reg_n_0_[4] ),
        .I1(mac_acc1[4]),
        .O(\mac_acc[7]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \mac_acc[7]_i_7 
       (.I0(\mac_acc_reg_n_0_[3] ),
        .I1(\mac_acc_reg[7]_i_11_n_12 ),
        .I2(\mac_acc_reg[7]_i_12_n_15 ),
        .O(\mac_acc[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_8 
       (.I0(\mac_acc_reg_n_0_[2] ),
        .I1(mac_acc1[2]),
        .O(\mac_acc[7]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \mac_acc[7]_i_9 
       (.I0(\mac_acc_reg_n_0_[1] ),
        .I1(mac_acc1[1]),
        .O(\mac_acc[7]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[8]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_15 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT4 #(
    .INIT(16'hAAA8)) 
    \mac_acc[9]_i_1 
       (.I0(\mac_acc_reg[15]_i_2_n_14 ),
        .I1(fc1_buf),
        .I2(fc2_buf),
        .I3(fc3_buf),
        .O(\mac_acc[9]_i_1_n_0 ));
  FDCE \mac_acc_reg[0] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[0]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[0] ));
  FDCE \mac_acc_reg[10] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[10]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[10] ));
  FDCE \mac_acc_reg[11] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[11]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[11] ));
  FDCE \mac_acc_reg[12] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[12]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[12] ));
  FDCE \mac_acc_reg[13] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[13]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[13] ));
  FDCE \mac_acc_reg[14] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[14]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[14] ));
  FDCE \mac_acc_reg[15] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[15]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[15] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[15]_i_12 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[15]_i_12_n_0 ,\mac_acc_reg[15]_i_12_n_1 ,\mac_acc_reg[15]_i_12_n_2 ,\mac_acc_reg[15]_i_12_n_3 ,\mac_acc_reg[15]_i_12_n_4 ,\mac_acc_reg[15]_i_12_n_5 ,\mac_acc_reg[15]_i_12_n_6 ,\mac_acc_reg[15]_i_12_n_7 }),
        .DI({\mac_acc[15]_i_19_n_0 ,\mac_acc[15]_i_20_n_0 ,\mac_acc[15]_i_21_n_0 ,\mac_acc[15]_i_22_n_0 ,\mac_acc[15]_i_23_n_0 ,\mac_acc[15]_i_24_n_0 ,\mac_acc[15]_i_25_n_0 ,\mac_acc[15]_i_26_n_0 }),
        .O(mac_acc1[11:4]),
        .S({\mac_acc[15]_i_27_n_0 ,\mac_acc[15]_i_28_n_0 ,\mac_acc[15]_i_29_n_0 ,\mac_acc[15]_i_30_n_0 ,\mac_acc[15]_i_31_n_0 ,\mac_acc[15]_i_32_n_0 ,\mac_acc[15]_i_33_n_0 ,\mac_acc[15]_i_34_n_0 }));
  CARRY8 \mac_acc_reg[15]_i_13 
       (.CI(\mac_acc_reg[15]_i_35_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_mac_acc_reg[15]_i_13_CO_UNCONNECTED [7:1],\mac_acc_reg[15]_i_13_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .O({\NLW_mac_acc_reg[15]_i_13_O_UNCONNECTED [7:2],\mac_acc_reg[15]_i_13_n_14 ,\mac_acc_reg[15]_i_13_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[15]_i_2 
       (.CI(\mac_acc_reg[7]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[15]_i_2_n_0 ,\mac_acc_reg[15]_i_2_n_1 ,\mac_acc_reg[15]_i_2_n_2 ,\mac_acc_reg[15]_i_2_n_3 ,\mac_acc_reg[15]_i_2_n_4 ,\mac_acc_reg[15]_i_2_n_5 ,\mac_acc_reg[15]_i_2_n_6 ,\mac_acc_reg[15]_i_2_n_7 }),
        .DI({mac_acc1[15],\mac_acc_reg_n_0_[14] ,\mac_acc_reg_n_0_[13] ,\mac_acc_reg_n_0_[12] ,\mac_acc_reg_n_0_[11] ,\mac_acc_reg_n_0_[10] ,\mac_acc_reg_n_0_[9] ,\mac_acc_reg_n_0_[8] }),
        .O({\mac_acc_reg[15]_i_2_n_8 ,\mac_acc_reg[15]_i_2_n_9 ,\mac_acc_reg[15]_i_2_n_10 ,\mac_acc_reg[15]_i_2_n_11 ,\mac_acc_reg[15]_i_2_n_12 ,\mac_acc_reg[15]_i_2_n_13 ,\mac_acc_reg[15]_i_2_n_14 ,\mac_acc_reg[15]_i_2_n_15 }),
        .S({\mac_acc[15]_i_4_n_0 ,\mac_acc[15]_i_5_n_0 ,\mac_acc[15]_i_6_n_0 ,\mac_acc[15]_i_7_n_0 ,\mac_acc[15]_i_8_n_0 ,\mac_acc[15]_i_9_n_0 ,\mac_acc[15]_i_10_n_0 ,\mac_acc[15]_i_11_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[15]_i_3 
       (.CI(\mac_acc_reg[15]_i_12_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED [7:3],\mac_acc_reg[15]_i_3_n_5 ,\mac_acc_reg[15]_i_3_n_6 ,\mac_acc_reg[15]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,\mac_acc_reg[15]_i_13_n_15 ,\mac_acc[15]_i_14_n_0 ,\mac_acc[15]_i_15_n_0 }),
        .O({\NLW_mac_acc_reg[15]_i_3_O_UNCONNECTED [7:4],mac_acc1[15:12]}),
        .S({1'b0,1'b0,1'b0,1'b0,\mac_acc_reg[15]_i_13_n_14 ,\mac_acc[15]_i_16_n_0 ,\mac_acc[15]_i_17_n_0 ,\mac_acc[15]_i_18_n_0 }));
  CARRY8 \mac_acc_reg[15]_i_35 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[15]_i_35_n_0 ,\mac_acc_reg[15]_i_35_n_1 ,\mac_acc_reg[15]_i_35_n_2 ,\mac_acc_reg[15]_i_35_n_3 ,\mac_acc_reg[15]_i_35_n_4 ,\mac_acc_reg[15]_i_35_n_5 ,\mac_acc_reg[15]_i_35_n_6 ,\mac_acc_reg[15]_i_35_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0}),
        .O({\mac_acc_reg[15]_i_35_n_8 ,\mac_acc_reg[15]_i_35_n_9 ,\mac_acc_reg[15]_i_35_n_10 ,\mac_acc_reg[15]_i_35_n_11 ,\mac_acc_reg[15]_i_35_n_12 ,\mac_acc_reg[15]_i_35_n_13 ,\mac_acc_reg[15]_i_35_n_14 ,\mac_acc_reg[15]_i_35_n_15 }),
        .S({1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0}));
  CARRY8 \mac_acc_reg[15]_i_36 
       (.CI(\mac_acc_reg[7]_i_12_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_mac_acc_reg[15]_i_36_CO_UNCONNECTED [7:2],\mac_acc_reg[15]_i_36_n_6 ,\mac_acc_reg[15]_i_36_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_mac_acc_reg[15]_i_36_O_UNCONNECTED [7:2],\mac_acc_reg[15]_i_36_n_14 ,\mac_acc_reg[15]_i_36_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}));
  CARRY8 \mac_acc_reg[15]_i_37 
       (.CI(\mac_acc_reg[7]_i_11_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_mac_acc_reg[15]_i_37_CO_UNCONNECTED [7:2],\mac_acc_reg[15]_i_37_n_6 ,\mac_acc_reg[15]_i_37_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_mac_acc_reg[15]_i_37_O_UNCONNECTED [7:2],\mac_acc_reg[15]_i_37_n_14 ,\mac_acc_reg[15]_i_37_n_15 }),
        .S({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1}));
  FDCE \mac_acc_reg[16] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[16]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[16] ));
  FDCE \mac_acc_reg[17] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[17]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[17] ));
  FDCE \mac_acc_reg[18] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[18]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[18] ));
  FDCE \mac_acc_reg[19] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[19]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[19] ));
  FDCE \mac_acc_reg[1] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[1]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[1] ));
  FDCE \mac_acc_reg[20] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[20]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[20] ));
  FDCE \mac_acc_reg[21] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[21]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[21] ));
  FDCE \mac_acc_reg[22] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[22]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[22] ));
  FDCE \mac_acc_reg[23] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[23]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[23] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[23]_i_2 
       (.CI(\mac_acc_reg[15]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[23]_i_2_n_0 ,\mac_acc_reg[23]_i_2_n_1 ,\mac_acc_reg[23]_i_2_n_2 ,\mac_acc_reg[23]_i_2_n_3 ,\mac_acc_reg[23]_i_2_n_4 ,\mac_acc_reg[23]_i_2_n_5 ,\mac_acc_reg[23]_i_2_n_6 ,\mac_acc_reg[23]_i_2_n_7 }),
        .DI({\mac_acc_reg_n_0_[22] ,\mac_acc_reg_n_0_[21] ,\mac_acc_reg_n_0_[20] ,\mac_acc_reg_n_0_[19] ,\mac_acc_reg_n_0_[18] ,\mac_acc_reg_n_0_[17] ,\mac_acc_reg_n_0_[16] ,\mac_acc[23]_i_3_n_0 }),
        .O({\mac_acc_reg[23]_i_2_n_8 ,\mac_acc_reg[23]_i_2_n_9 ,\mac_acc_reg[23]_i_2_n_10 ,\mac_acc_reg[23]_i_2_n_11 ,\mac_acc_reg[23]_i_2_n_12 ,\mac_acc_reg[23]_i_2_n_13 ,\mac_acc_reg[23]_i_2_n_14 ,\mac_acc_reg[23]_i_2_n_15 }),
        .S({\mac_acc[23]_i_4_n_0 ,\mac_acc[23]_i_5_n_0 ,\mac_acc[23]_i_6_n_0 ,\mac_acc[23]_i_7_n_0 ,\mac_acc[23]_i_8_n_0 ,\mac_acc[23]_i_9_n_0 ,\mac_acc[23]_i_10_n_0 ,\mac_acc[23]_i_11_n_0 }));
  FDCE \mac_acc_reg[24] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[24]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[24] ));
  FDCE \mac_acc_reg[25] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[25]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[25] ));
  FDCE \mac_acc_reg[26] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[26]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[26] ));
  FDCE \mac_acc_reg[27] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[27]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[27] ));
  FDCE \mac_acc_reg[28] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[28]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[28] ));
  FDCE \mac_acc_reg[29] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[29]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[29] ));
  FDCE \mac_acc_reg[2] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[2]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[2] ));
  FDCE \mac_acc_reg[30] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[30]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[30] ));
  FDCE \mac_acc_reg[31] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[31]_i_2_n_0 ),
        .Q(p_0_in0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[31]_i_3 
       (.CI(\mac_acc_reg[23]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED [7],\mac_acc_reg[31]_i_3_n_1 ,\mac_acc_reg[31]_i_3_n_2 ,\mac_acc_reg[31]_i_3_n_3 ,\mac_acc_reg[31]_i_3_n_4 ,\mac_acc_reg[31]_i_3_n_5 ,\mac_acc_reg[31]_i_3_n_6 ,\mac_acc_reg[31]_i_3_n_7 }),
        .DI({1'b0,\mac_acc_reg_n_0_[29] ,\mac_acc_reg_n_0_[28] ,\mac_acc_reg_n_0_[27] ,\mac_acc_reg_n_0_[26] ,\mac_acc_reg_n_0_[25] ,\mac_acc_reg_n_0_[24] ,\mac_acc_reg_n_0_[23] }),
        .O({\mac_acc_reg[31]_i_3_n_8 ,\mac_acc_reg[31]_i_3_n_9 ,\mac_acc_reg[31]_i_3_n_10 ,\mac_acc_reg[31]_i_3_n_11 ,\mac_acc_reg[31]_i_3_n_12 ,\mac_acc_reg[31]_i_3_n_13 ,\mac_acc_reg[31]_i_3_n_14 ,\mac_acc_reg[31]_i_3_n_15 }),
        .S({\mac_acc[31]_i_4_n_0 ,\mac_acc[31]_i_5_n_0 ,\mac_acc[31]_i_6_n_0 ,\mac_acc[31]_i_7_n_0 ,\mac_acc[31]_i_8_n_0 ,\mac_acc[31]_i_9_n_0 ,\mac_acc[31]_i_10_n_0 ,\mac_acc[31]_i_11_n_0 }));
  FDCE \mac_acc_reg[3] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[3]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[3] ));
  FDCE \mac_acc_reg[4] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[4]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[4] ));
  FDCE \mac_acc_reg[5] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[5]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[5] ));
  FDCE \mac_acc_reg[6] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[6]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[6] ));
  FDCE \mac_acc_reg[7] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[7]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[7] ));
  CARRY8 \mac_acc_reg[7]_i_11 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[7]_i_11_n_0 ,\mac_acc_reg[7]_i_11_n_1 ,\mac_acc_reg[7]_i_11_n_2 ,\mac_acc_reg[7]_i_11_n_3 ,\mac_acc_reg[7]_i_11_n_4 ,\mac_acc_reg[7]_i_11_n_5 ,\mac_acc_reg[7]_i_11_n_6 ,\mac_acc_reg[7]_i_11_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\mac_acc_reg[7]_i_11_n_8 ,\mac_acc_reg[7]_i_11_n_9 ,\mac_acc_reg[7]_i_11_n_10 ,\mac_acc_reg[7]_i_11_n_11 ,\mac_acc_reg[7]_i_11_n_12 ,mac_acc1[2:0]}),
        .S({1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  CARRY8 \mac_acc_reg[7]_i_12 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[7]_i_12_n_0 ,\mac_acc_reg[7]_i_12_n_1 ,\mac_acc_reg[7]_i_12_n_2 ,\mac_acc_reg[7]_i_12_n_3 ,\mac_acc_reg[7]_i_12_n_4 ,\mac_acc_reg[7]_i_12_n_5 ,\mac_acc_reg[7]_i_12_n_6 ,\mac_acc_reg[7]_i_12_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\mac_acc_reg[7]_i_12_n_8 ,\mac_acc_reg[7]_i_12_n_9 ,\mac_acc_reg[7]_i_12_n_10 ,\mac_acc_reg[7]_i_12_n_11 ,\mac_acc_reg[7]_i_12_n_12 ,\mac_acc_reg[7]_i_12_n_13 ,\mac_acc_reg[7]_i_12_n_14 ,\mac_acc_reg[7]_i_12_n_15 }),
        .S({1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \mac_acc_reg[7]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\mac_acc_reg[7]_i_2_n_0 ,\mac_acc_reg[7]_i_2_n_1 ,\mac_acc_reg[7]_i_2_n_2 ,\mac_acc_reg[7]_i_2_n_3 ,\mac_acc_reg[7]_i_2_n_4 ,\mac_acc_reg[7]_i_2_n_5 ,\mac_acc_reg[7]_i_2_n_6 ,\mac_acc_reg[7]_i_2_n_7 }),
        .DI({\mac_acc_reg_n_0_[7] ,\mac_acc_reg_n_0_[6] ,\mac_acc_reg_n_0_[5] ,\mac_acc_reg_n_0_[4] ,\mac_acc_reg_n_0_[3] ,\mac_acc_reg_n_0_[2] ,\mac_acc_reg_n_0_[1] ,\mac_acc_reg_n_0_[0] }),
        .O({\mac_acc_reg[7]_i_2_n_8 ,\mac_acc_reg[7]_i_2_n_9 ,\mac_acc_reg[7]_i_2_n_10 ,\mac_acc_reg[7]_i_2_n_11 ,\mac_acc_reg[7]_i_2_n_12 ,\mac_acc_reg[7]_i_2_n_13 ,\mac_acc_reg[7]_i_2_n_14 ,\mac_acc_reg[7]_i_2_n_15 }),
        .S({\mac_acc[7]_i_3_n_0 ,\mac_acc[7]_i_4_n_0 ,\mac_acc[7]_i_5_n_0 ,\mac_acc[7]_i_6_n_0 ,\mac_acc[7]_i_7_n_0 ,\mac_acc[7]_i_8_n_0 ,\mac_acc[7]_i_9_n_0 ,\mac_acc[7]_i_10_n_0 }));
  FDCE \mac_acc_reg[8] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[8]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[8] ));
  FDCE \mac_acc_reg[9] 
       (.C(aclk),
        .CE(mac_acc),
        .CLR(\max_score_reg[7]_0 ),
        .D(\mac_acc[9]_i_1_n_0 ),
        .Q(\mac_acc_reg_n_0_[9] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEAEEEAEA)) 
    mac_en_i_1
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(mac_en_i_2_n_0),
        .I2(mac_en_i_3_n_0),
        .I3(\input_cnt[8]_i_5_n_0 ),
        .I4(fc2_buf),
        .I5(mac_en_i_4_n_0),
        .O(mac_en));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h1)) 
    mac_en_i_2
       (.I0(\input_cnt_reg_n_0_[8] ),
        .I1(\input_cnt_reg_n_0_[7] ),
        .O(mac_en_i_2_n_0));
  LUT6 #(
    .INIT(64'h00044444CCCCCCCC)) 
    mac_en_i_3
       (.I0(\input_cnt_reg_n_0_[5] ),
        .I1(fc3_buf),
        .I2(\input_cnt_reg_n_0_[2] ),
        .I3(\input_cnt_reg_n_0_[3] ),
        .I4(\input_cnt_reg_n_0_[4] ),
        .I5(\input_cnt_reg_n_0_[6] ),
        .O(mac_en_i_3_n_0));
  LUT6 #(
    .INIT(64'h0002AAAAAAAAAAAA)) 
    mac_en_i_4
       (.I0(fc1_buf),
        .I1(\input_cnt_reg_n_0_[6] ),
        .I2(\input_cnt_reg_n_0_[5] ),
        .I3(\input_cnt_reg_n_0_[4] ),
        .I4(\input_cnt_reg_n_0_[8] ),
        .I5(\input_cnt_reg_n_0_[7] ),
        .O(mac_en_i_4_n_0));
  FDCE mac_en_reg
       (.C(aclk),
        .CE(input_cnt),
        .CLR(\max_score_reg[7]_0 ),
        .D(mac_en),
        .Q(mac_en_reg_n_0));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[0]_i_1 
       (.I0(\max_score[0]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[0]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [0]),
        .I1(\fc3_buf_reg[8]_2 [0]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[0]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[0]_i_4_n_0 ),
        .O(\max_score[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[0]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [0]),
        .I1(\fc3_buf_reg[6]_4 [0]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [0]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [0]),
        .O(\max_score[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[0]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [0]),
        .I1(\fc3_buf_reg[2]_8 [0]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [0]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [0]),
        .O(\max_score[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair75" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[1]_i_1 
       (.I0(\max_score[1]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[1]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [1]),
        .I1(\fc3_buf_reg[8]_2 [1]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[1]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[1]_i_4_n_0 ),
        .O(\max_score[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[1]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [1]),
        .I1(\fc3_buf_reg[6]_4 [1]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [1]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [1]),
        .O(\max_score[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[1]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [1]),
        .I1(\fc3_buf_reg[2]_8 [1]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [1]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [1]),
        .O(\max_score[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[2]_i_1 
       (.I0(\max_score[2]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[2]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [2]),
        .I1(\fc3_buf_reg[8]_2 [2]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[2]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[2]_i_4_n_0 ),
        .O(\max_score[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[2]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [2]),
        .I1(\fc3_buf_reg[6]_4 [2]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [2]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [2]),
        .O(\max_score[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[2]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [2]),
        .I1(\fc3_buf_reg[2]_8 [2]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [2]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [2]),
        .O(\max_score[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair76" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[3]_i_1 
       (.I0(\max_score[3]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[3]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [3]),
        .I1(\fc3_buf_reg[8]_2 [3]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[3]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[3]_i_4_n_0 ),
        .O(\max_score[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[3]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [3]),
        .I1(\fc3_buf_reg[6]_4 [3]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [3]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [3]),
        .O(\max_score[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[3]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [3]),
        .I1(\fc3_buf_reg[2]_8 [3]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [3]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [3]),
        .O(\max_score[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[4]_i_1 
       (.I0(\max_score[4]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[4]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [4]),
        .I1(\fc3_buf_reg[8]_2 [4]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[4]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[4]_i_4_n_0 ),
        .O(\max_score[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[4]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [4]),
        .I1(\fc3_buf_reg[6]_4 [4]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [4]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [4]),
        .O(\max_score[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[4]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [4]),
        .I1(\fc3_buf_reg[2]_8 [4]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [4]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [4]),
        .O(\max_score[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair78" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[5]_i_1 
       (.I0(\max_score[5]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[5]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [5]),
        .I1(\fc3_buf_reg[8]_2 [5]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[5]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[5]_i_4_n_0 ),
        .O(\max_score[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[5]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [5]),
        .I1(\fc3_buf_reg[6]_4 [5]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [5]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [5]),
        .O(\max_score[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[5]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [5]),
        .I1(\fc3_buf_reg[2]_8 [5]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [5]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [5]),
        .O(\max_score[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair77" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \max_score[6]_i_1 
       (.I0(\max_score[6]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .O(\max_score[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[6]_i_2 
       (.I0(\fc3_buf_reg[9]_1 [6]),
        .I1(\fc3_buf_reg[8]_2 [6]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[6]_i_3_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[6]_i_4_n_0 ),
        .O(\max_score[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[6]_i_3 
       (.I0(\fc3_buf_reg[7]_3 [6]),
        .I1(\fc3_buf_reg[6]_4 [6]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [6]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [6]),
        .O(\max_score[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[6]_i_4 
       (.I0(\fc3_buf_reg[3]_7 [6]),
        .I1(\fc3_buf_reg[2]_8 [6]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [6]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [6]),
        .O(\max_score[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFF80808080808080)) 
    \max_score[7]_i_1 
       (.I0(\neuron_cnt[6]_i_3_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .I2(best_class0),
        .I3(\max_score[7]_i_4_n_0 ),
        .I4(fc3_buf),
        .I5(\fc3_buf[9][6]_i_5_n_0 ),
        .O(best_class));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_score[7]_i_10 
       (.I0(\max_score_reg_n_0_[7] ),
        .I1(\max_score[7]_i_5_n_0 ),
        .I2(\max_score[6]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[6] ),
        .O(\max_score[7]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_score[7]_i_11 
       (.I0(\max_score_reg_n_0_[5] ),
        .I1(\max_score[5]_i_2_n_0 ),
        .I2(\max_score[4]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[4] ),
        .O(\max_score[7]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_score[7]_i_12 
       (.I0(\max_score_reg_n_0_[3] ),
        .I1(\max_score[3]_i_2_n_0 ),
        .I2(\max_score[2]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[2] ),
        .O(\max_score[7]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \max_score[7]_i_13 
       (.I0(\max_score_reg_n_0_[1] ),
        .I1(\max_score[1]_i_2_n_0 ),
        .I2(\max_score[0]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[0] ),
        .O(\max_score[7]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[7]_i_14 
       (.I0(\fc3_buf_reg[7]_3 [7]),
        .I1(\fc3_buf_reg[6]_4 [7]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[5]_5 [7]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[4]_6 [7]),
        .O(\max_score[7]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT3 #(
    .INIT(8'hCA)) 
    \max_score[7]_i_15 
       (.I0(neuron_cnt[2]),
        .I1(neuron_cnt[0]),
        .I2(neuron_cnt[3]),
        .O(\max_score[7]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[7]_i_16 
       (.I0(\fc3_buf_reg[3]_7 [7]),
        .I1(\fc3_buf_reg[2]_8 [7]),
        .I2(neuron_cnt[1]),
        .I3(\fc3_buf_reg[1]_9 [7]),
        .I4(neuron_cnt[0]),
        .I5(\fc3_buf_reg[0]_10 [7]),
        .O(\max_score[7]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair74" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \max_score[7]_i_2 
       (.I0(fc3_buf),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .I2(\max_score[7]_i_5_n_0 ),
        .O(\max_score[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000002)) 
    \max_score[7]_i_4 
       (.I0(\fc3_buf[9][6]_i_4_n_0 ),
        .I1(neuron_cnt[5]),
        .I2(neuron_cnt[4]),
        .I3(neuron_cnt[6]),
        .I4(neuron_cnt[1]),
        .I5(neuron_cnt[2]),
        .O(\max_score[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \max_score[7]_i_5 
       (.I0(\fc3_buf_reg[9]_1 [7]),
        .I1(\fc3_buf_reg[8]_2 [7]),
        .I2(neuron_cnt[3]),
        .I3(\max_score[7]_i_14_n_0 ),
        .I4(\max_score[7]_i_15_n_0 ),
        .I5(\max_score[7]_i_16_n_0 ),
        .O(\max_score[7]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h22B2)) 
    \max_score[7]_i_6 
       (.I0(\max_score_reg_n_0_[7] ),
        .I1(\max_score[7]_i_5_n_0 ),
        .I2(\max_score[6]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[6] ),
        .O(\max_score[7]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \max_score[7]_i_7 
       (.I0(\max_score_reg_n_0_[5] ),
        .I1(\max_score[5]_i_2_n_0 ),
        .I2(\max_score[4]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[4] ),
        .O(\max_score[7]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \max_score[7]_i_8 
       (.I0(\max_score_reg_n_0_[3] ),
        .I1(\max_score[3]_i_2_n_0 ),
        .I2(\max_score[2]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[2] ),
        .O(\max_score[7]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \max_score[7]_i_9 
       (.I0(\max_score_reg_n_0_[1] ),
        .I1(\max_score[1]_i_2_n_0 ),
        .I2(\max_score[0]_i_2_n_0 ),
        .I3(\max_score_reg_n_0_[0] ),
        .O(\max_score[7]_i_9_n_0 ));
  FDCE \max_score_reg[0] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[0]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[0] ));
  FDCE \max_score_reg[1] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[1]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[1] ));
  FDCE \max_score_reg[2] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[2]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[2] ));
  FDCE \max_score_reg[3] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[3]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[3] ));
  FDCE \max_score_reg[4] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[4]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[4] ));
  FDCE \max_score_reg[5] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[5]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[5] ));
  FDCE \max_score_reg[6] 
       (.C(aclk),
        .CE(best_class),
        .CLR(\max_score_reg[7]_0 ),
        .D(\max_score[6]_i_1_n_0 ),
        .Q(\max_score_reg_n_0_[6] ));
  FDPE \max_score_reg[7] 
       (.C(aclk),
        .CE(best_class),
        .D(\max_score[7]_i_2_n_0 ),
        .PRE(\max_score_reg[7]_0 ),
        .Q(\max_score_reg_n_0_[7] ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \max_score_reg[7]_i_3 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\NLW_max_score_reg[7]_i_3_CO_UNCONNECTED [7:4],best_class0,\max_score_reg[7]_i_3_n_5 ,\max_score_reg[7]_i_3_n_6 ,\max_score_reg[7]_i_3_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,\max_score[7]_i_6_n_0 ,\max_score[7]_i_7_n_0 ,\max_score[7]_i_8_n_0 ,\max_score[7]_i_9_n_0 }),
        .O(\NLW_max_score_reg[7]_i_3_O_UNCONNECTED [7:0]),
        .S({1'b0,1'b0,1'b0,1'b0,\max_score[7]_i_10_n_0 ,\max_score[7]_i_11_n_0 ,\max_score[7]_i_12_n_0 ,\max_score[7]_i_13_n_0 }));
  LUT6 #(
    .INIT(64'h0000FFFEFFFFFFFF)) 
    \neuron_cnt[0]_i_1 
       (.I0(fc3_buf),
        .I1(fc2_buf),
        .I2(fc1_buf),
        .I3(\FSM_onehot_state_reg_n_0_[7] ),
        .I4(neuron_cnt[0]),
        .I5(\FSM_onehot_state[7]_i_4_n_0 ),
        .O(\neuron_cnt[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h00FDFD00FFFFFFFF)) 
    \neuron_cnt[1]_i_1 
       (.I0(\neuron_cnt[5]_i_2_n_0 ),
        .I1(fc1_buf),
        .I2(\FSM_onehot_state_reg_n_0_[7] ),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[0]),
        .I5(\FSM_onehot_state[7]_i_4_n_0 ),
        .O(\neuron_cnt[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0DDDD000FFFFFFFF)) 
    \neuron_cnt[2]_i_1 
       (.I0(\neuron_cnt[2]_i_2_n_0 ),
        .I1(\neuron_cnt[2]_i_3_n_0 ),
        .I2(neuron_cnt[1]),
        .I3(neuron_cnt[0]),
        .I4(neuron_cnt[2]),
        .I5(\FSM_onehot_state[7]_i_4_n_0 ),
        .O(\neuron_cnt[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \neuron_cnt[2]_i_2 
       (.I0(\FSM_onehot_state[5]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .I2(fc1_buf),
        .O(\neuron_cnt[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFDFFFF00000000)) 
    \neuron_cnt[2]_i_3 
       (.I0(neuron_cnt[6]),
        .I1(neuron_cnt[5]),
        .I2(neuron_cnt[3]),
        .I3(neuron_cnt[2]),
        .I4(neuron_cnt[4]),
        .I5(fc2_buf),
        .O(\neuron_cnt[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0DD0FFFF)) 
    \neuron_cnt[3]_i_1 
       (.I0(\neuron_cnt[3]_i_2_n_0 ),
        .I1(\neuron_cnt[3]_i_3_n_0 ),
        .I2(neuron_cnt[3]),
        .I3(\neuron_cnt[3]_i_4_n_0 ),
        .I4(\FSM_onehot_state[7]_i_4_n_0 ),
        .O(\neuron_cnt[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \neuron_cnt[3]_i_2 
       (.I0(\FSM_onehot_state[5]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[7] ),
        .I2(\FSM_onehot_state[3]_i_2_n_0 ),
        .O(\neuron_cnt[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT5 #(
    .INIT(32'h8AAAAAAA)) 
    \neuron_cnt[3]_i_3 
       (.I0(fc1_buf),
        .I1(neuron_cnt[3]),
        .I2(neuron_cnt[5]),
        .I3(neuron_cnt[4]),
        .I4(neuron_cnt[6]),
        .O(\neuron_cnt[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair72" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \neuron_cnt[3]_i_4 
       (.I0(neuron_cnt[0]),
        .I1(neuron_cnt[2]),
        .I2(neuron_cnt[1]),
        .O(\neuron_cnt[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFBBBBBBBBBBBBBBB)) 
    \neuron_cnt[4]_i_1 
       (.I0(\neuron_cnt[4]_i_2_n_0 ),
        .I1(\FSM_onehot_state[7]_i_4_n_0 ),
        .I2(\neuron_cnt[4]_i_3_n_0 ),
        .I3(neuron_cnt[6]),
        .I4(neuron_cnt[1]),
        .I5(neuron_cnt[4]),
        .O(neuron_cnt__0[4]));
  LUT6 #(
    .INIT(64'h6666060066666666)) 
    \neuron_cnt[4]_i_2 
       (.I0(\neuron_cnt[5]_i_4_n_0 ),
        .I1(neuron_cnt[4]),
        .I2(\neuron_cnt[4]_i_4_n_0 ),
        .I3(fc2_buf),
        .I4(\neuron_cnt[4]_i_5_n_0 ),
        .I5(\neuron_cnt[6]_i_8_n_0 ),
        .O(\neuron_cnt[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000020200300)) 
    \neuron_cnt[4]_i_3 
       (.I0(fc1_buf),
        .I1(\neuron_cnt[4]_i_6_n_0 ),
        .I2(neuron_cnt[5]),
        .I3(fc2_buf),
        .I4(neuron_cnt[2]),
        .I5(\fc3_buf[7][6]_i_3_n_0 ),
        .O(\neuron_cnt[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000080000)) 
    \neuron_cnt[4]_i_4 
       (.I0(neuron_cnt[1]),
        .I1(neuron_cnt[6]),
        .I2(neuron_cnt[3]),
        .I3(neuron_cnt[5]),
        .I4(neuron_cnt[4]),
        .I5(neuron_cnt[2]),
        .O(\neuron_cnt[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8AAAAAAAAAAAAAAA)) 
    \neuron_cnt[4]_i_5 
       (.I0(fc1_buf),
        .I1(\neuron_cnt[4]_i_7_n_0 ),
        .I2(neuron_cnt[6]),
        .I3(neuron_cnt[2]),
        .I4(neuron_cnt[4]),
        .I5(neuron_cnt[1]),
        .O(\neuron_cnt[4]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair73" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \neuron_cnt[4]_i_6 
       (.I0(neuron_cnt[3]),
        .I1(neuron_cnt[4]),
        .O(\neuron_cnt[4]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'h8F)) 
    \neuron_cnt[4]_i_7 
       (.I0(neuron_cnt[4]),
        .I1(neuron_cnt[3]),
        .I2(neuron_cnt[5]),
        .O(\neuron_cnt[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0DD0D0D0)) 
    \neuron_cnt[5]_i_1 
       (.I0(\neuron_cnt[5]_i_2_n_0 ),
        .I1(\neuron_cnt[5]_i_3_n_0 ),
        .I2(neuron_cnt[5]),
        .I3(neuron_cnt[4]),
        .I4(\neuron_cnt[5]_i_4_n_0 ),
        .I5(\neuron_cnt[5]_i_5_n_0 ),
        .O(neuron_cnt__0[5]));
  (* SOFT_HLUTNM = "soft_lutpair70" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \neuron_cnt[5]_i_2 
       (.I0(fc2_buf),
        .I1(\FSM_onehot_state[5]_i_2_n_0 ),
        .O(\neuron_cnt[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT5 #(
    .INIT(32'hBFFFAAAA)) 
    \neuron_cnt[5]_i_3 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(neuron_cnt[5]),
        .I2(neuron_cnt[6]),
        .I3(neuron_cnt[4]),
        .I4(fc1_buf),
        .O(\neuron_cnt[5]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \neuron_cnt[5]_i_4 
       (.I0(neuron_cnt[0]),
        .I1(neuron_cnt[3]),
        .I2(neuron_cnt[2]),
        .I3(neuron_cnt[1]),
        .O(\neuron_cnt[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h40000000FFFFFFFF)) 
    \neuron_cnt[5]_i_5 
       (.I0(\neuron_cnt[3]_i_4_n_0 ),
        .I1(neuron_cnt[4]),
        .I2(neuron_cnt[6]),
        .I3(neuron_cnt[5]),
        .I4(fc1_buf),
        .I5(\FSM_onehot_state[7]_i_4_n_0 ),
        .O(\neuron_cnt[5]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'hFFD5D5D5)) 
    \neuron_cnt[6]_i_1 
       (.I0(\FSM_onehot_state[7]_i_3_n_0 ),
        .I1(\neuron_cnt_reg[6]_0 ),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_state_reg_n_0_[7] ),
        .I4(\neuron_cnt[6]_i_3_n_0 ),
        .O(\neuron_cnt[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \neuron_cnt[6]_i_2 
       (.I0(\neuron_cnt[6]_i_4_n_0 ),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_reg_n_0_[3] ),
        .I3(\FSM_onehot_state_reg_n_0_[5] ),
        .O(\neuron_cnt[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000101010101)) 
    \neuron_cnt[6]_i_3 
       (.I0(neuron_cnt[6]),
        .I1(neuron_cnt[4]),
        .I2(neuron_cnt[5]),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[2]),
        .I5(neuron_cnt[3]),
        .O(\neuron_cnt[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFAF8FAFAFA00FAFA)) 
    \neuron_cnt[6]_i_4 
       (.I0(\neuron_cnt[6]_i_5_n_0 ),
        .I1(\neuron_cnt[6]_i_6_n_0 ),
        .I2(\neuron_cnt[6]_i_7_n_0 ),
        .I3(\FSM_onehot_state[3]_i_2_n_0 ),
        .I4(\neuron_cnt[6]_i_8_n_0 ),
        .I5(fc1_buf),
        .O(\neuron_cnt[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h2AAAAAAAAAAAAAAA)) 
    \neuron_cnt[6]_i_5 
       (.I0(neuron_cnt[6]),
        .I1(\fc3_buf[9][6]_i_4_n_0 ),
        .I2(neuron_cnt[2]),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[4]),
        .I5(neuron_cnt[5]),
        .O(\neuron_cnt[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFFFFFFFF)) 
    \neuron_cnt[6]_i_6 
       (.I0(neuron_cnt[4]),
        .I1(neuron_cnt[5]),
        .I2(neuron_cnt[3]),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[2]),
        .I5(neuron_cnt[0]),
        .O(\neuron_cnt[6]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0000000080000000)) 
    \neuron_cnt[6]_i_7 
       (.I0(neuron_cnt[2]),
        .I1(neuron_cnt[4]),
        .I2(\fc3_buf[9][6]_i_4_n_0 ),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[5]),
        .I5(neuron_cnt[6]),
        .O(\neuron_cnt[6]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000004055555555)) 
    \neuron_cnt[6]_i_8 
       (.I0(\FSM_onehot_state_reg_n_0_[7] ),
        .I1(\fc3_buf[9][6]_i_4_n_0 ),
        .I2(\FSM_onehot_state[7]_i_5_n_0 ),
        .I3(neuron_cnt[1]),
        .I4(neuron_cnt[2]),
        .I5(fc3_buf),
        .O(\neuron_cnt[6]_i_8_n_0 ));
  FDCE \neuron_cnt_reg[0] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\neuron_cnt[0]_i_1_n_0 ),
        .Q(neuron_cnt[0]));
  FDCE \neuron_cnt_reg[1] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\neuron_cnt[1]_i_1_n_0 ),
        .Q(neuron_cnt[1]));
  FDCE \neuron_cnt_reg[2] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\neuron_cnt[2]_i_1_n_0 ),
        .Q(neuron_cnt[2]));
  FDCE \neuron_cnt_reg[3] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\neuron_cnt[3]_i_1_n_0 ),
        .Q(neuron_cnt[3]));
  FDCE \neuron_cnt_reg[4] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(neuron_cnt__0[4]),
        .Q(neuron_cnt[4]));
  FDCE \neuron_cnt_reg[5] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(neuron_cnt__0[5]),
        .Q(neuron_cnt[5]));
  FDCE \neuron_cnt_reg[6] 
       (.C(aclk),
        .CE(\neuron_cnt[6]_i_1_n_0 ),
        .CLR(\max_score_reg[7]_0 ),
        .D(\neuron_cnt[6]_i_2_n_0 ),
        .Q(neuron_cnt[6]));
  design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2 u_quant_fc2
       (.CO(u_quant_fc3_n_0),
        .Q({p_0_in0,\mac_acc_reg_n_0_[30] ,\mac_acc_reg_n_0_[29] ,\mac_acc_reg_n_0_[28] ,\mac_acc_reg_n_0_[27] ,\mac_acc_reg_n_0_[26] ,\mac_acc_reg_n_0_[25] ,\mac_acc_reg_n_0_[24] ,\mac_acc_reg_n_0_[23] ,\mac_acc_reg_n_0_[22] ,\mac_acc_reg_n_0_[21] ,\mac_acc_reg_n_0_[20] ,\mac_acc_reg_n_0_[19] ,\mac_acc_reg_n_0_[18] ,\mac_acc_reg_n_0_[17] ,\mac_acc_reg_n_0_[16] ,\mac_acc_reg_n_0_[15] ,\mac_acc_reg_n_0_[14] }),
        .S({data_out1_carry__0_i_1__0_n_0,data_out1_carry__0_i_2_n_0,data_out1_carry__0_i_3_n_0,data_out1_carry__0_i_4_n_0,data_out1_carry__0_i_5_n_0}),
        .\fc3_buf_reg[0][0] (\fc3_buf[0][6]_i_2_n_0 ),
        .\fc3_buf_reg[0]_10 (\fc3_buf_reg[0]_10 [7]),
        .\fc3_buf_reg[1][0] (\fc3_buf[1][6]_i_2_n_0 ),
        .\fc3_buf_reg[1]_9 (\fc3_buf_reg[1]_9 [7]),
        .\fc3_buf_reg[2][0] (\fc3_buf[2][6]_i_2_n_0 ),
        .\fc3_buf_reg[2]_8 (\fc3_buf_reg[2]_8 [7]),
        .\fc3_buf_reg[3][0] (\fc3_buf[3][6]_i_2_n_0 ),
        .\fc3_buf_reg[3]_7 (\fc3_buf_reg[3]_7 [7]),
        .\fc3_buf_reg[4][0] (\fc3_buf[4][6]_i_2_n_0 ),
        .\fc3_buf_reg[4]_6 (\fc3_buf_reg[4]_6 [7]),
        .\fc3_buf_reg[5][0] (\fc3_buf[5][6]_i_2_n_0 ),
        .\fc3_buf_reg[5]_5 (\fc3_buf_reg[5]_5 [7]),
        .\fc3_buf_reg[6][0] (\fc3_buf[6][6]_i_2_n_0 ),
        .\fc3_buf_reg[6]_4 (\fc3_buf_reg[6]_4 [7]),
        .\fc3_buf_reg[7][0] (\fc3_buf[7][6]_i_2_n_0 ),
        .\fc3_buf_reg[7]_3 (\fc3_buf_reg[7]_3 [7]),
        .\fc3_buf_reg[8][0] (\fc3_buf[8][6]_i_2_n_0 ),
        .\fc3_buf_reg[8]_2 (\fc3_buf_reg[8]_2 [7]),
        .\fc3_buf_reg[9][0] (\fc3_buf[9][6]_i_2_n_0 ),
        .\fc3_buf_reg[9]_1 (\fc3_buf_reg[9]_1 [7]),
        .\mac_acc_reg[14] (u_quant_fc2_n_6),
        .\mac_acc_reg[15] (u_quant_fc2_n_5),
        .\mac_acc_reg[16] (u_quant_fc2_n_4),
        .\mac_acc_reg[17] (u_quant_fc2_n_3),
        .\mac_acc_reg[18] (u_quant_fc2_n_2),
        .\mac_acc_reg[19] (u_quant_fc2_n_1),
        .\mac_acc_reg[20] (u_quant_fc2_n_0),
        .\mac_acc_reg[21] (u_quant_fc2_n_8),
        .\mac_acc_reg[21]_0 (u_quant_fc2_n_10),
        .\mac_acc_reg[21]_1 (u_quant_fc2_n_12),
        .\mac_acc_reg[21]_2 (u_quant_fc2_n_14),
        .\mac_acc_reg[21]_3 (u_quant_fc2_n_16),
        .\mac_acc_reg[21]_4 (u_quant_fc2_n_18),
        .\mac_acc_reg[21]_5 (u_quant_fc2_n_20),
        .\mac_acc_reg[21]_6 (u_quant_fc2_n_22),
        .\mac_acc_reg[21]_7 (u_quant_fc2_n_24),
        .\mac_acc_reg[21]_8 (u_quant_fc2_n_26),
        .\mac_acc_reg[31] (u_quant_fc2_n_7),
        .\mac_acc_reg[31]_0 (u_quant_fc2_n_9),
        .\mac_acc_reg[31]_1 (u_quant_fc2_n_11),
        .\mac_acc_reg[31]_2 (u_quant_fc2_n_13),
        .\mac_acc_reg[31]_3 (u_quant_fc2_n_15),
        .\mac_acc_reg[31]_4 (u_quant_fc2_n_17),
        .\mac_acc_reg[31]_5 (u_quant_fc2_n_19),
        .\mac_acc_reg[31]_6 (u_quant_fc2_n_21),
        .\mac_acc_reg[31]_7 (u_quant_fc2_n_23),
        .\mac_acc_reg[31]_8 (u_quant_fc2_n_25));
  design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3 u_quant_fc3
       (.CO(u_quant_fc3_n_0),
        .DI({data_out1_carry__0_i_1_n_0,data_out1_carry__0_i_2__0_n_0,data_out1_carry__0_i_3__0_n_0,data_out1_carry__0_i_4__0_n_0}),
        .Q({p_0_in0,\mac_acc_reg_n_0_[30] ,\mac_acc_reg_n_0_[29] ,\mac_acc_reg_n_0_[28] ,\mac_acc_reg_n_0_[27] ,\mac_acc_reg_n_0_[26] ,\mac_acc_reg_n_0_[25] ,\mac_acc_reg_n_0_[24] ,\mac_acc_reg_n_0_[23] ,\mac_acc_reg_n_0_[22] ,\mac_acc_reg_n_0_[21] ,\mac_acc_reg_n_0_[20] }));
endmodule

(* ORIG_REF_NAME = "lenet5_conv_ip_v1_0" *) 
module design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0
   (s_axi_awready,
    s_axi_arready,
    s_axi_rdata,
    m_axis_tdata,
    s_axi_bvalid,
    s_axis_tready,
    s_axi_rvalid,
    m_axis_tvalid,
    aclk,
    s_axi_wdata,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_awaddr,
    aresetn,
    s_axi_bready,
    s_axis_tlast,
    s_axis_tvalid,
    s_axi_araddr,
    s_axi_arvalid,
    s_axi_rready,
    m_axis_tready);
  output s_axi_awready;
  output s_axi_arready;
  output [31:0]s_axi_rdata;
  output [3:0]m_axis_tdata;
  output s_axi_bvalid;
  output s_axis_tready;
  output s_axi_rvalid;
  output m_axis_tvalid;
  input aclk;
  input [31:0]s_axi_wdata;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [1:0]s_axi_awaddr;
  input aresetn;
  input s_axi_bready;
  input s_axis_tlast;
  input s_axis_tvalid;
  input [1:0]s_axi_araddr;
  input s_axi_arvalid;
  input s_axi_rready;
  input m_axis_tready;

  wire aclk;
  wire aresetn;
  wire core_busy;
  wire [3:0]core_class_out;
  wire core_out_valid;
  wire ctrl_soft_rst_n;
  wire img_loaded;
  wire [3:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;
  wire [3:0]p_1_in;
  wire [1:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [1:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire s_axis_tlast;
  wire s_axis_tready;
  wire s_axis_tvalid;
  wire [3:0]slv_reg0;
  wire [1:1]state;
  wire sys_rst_n;
  wire u_s_axi_n_5;
  wire u_s_axi_n_7;
  wire u_s_axi_n_8;
  wire u_s_axi_n_9;

  design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core u_lenet5_core
       (.D(p_1_in),
        .E(core_out_valid),
        .\FSM_sequential_state_reg[0]_0 (u_s_axi_n_8),
        .\FSM_sequential_state_reg[1]_0 (state),
        .Q(core_class_out),
        .\S_AXI_RDATA_reg[3] ({slv_reg0[3:2],slv_reg0[0]}),
        .aclk(aclk),
        .busy_reg_0(u_s_axi_n_7),
        .core_busy(core_busy),
        .ctrl_soft_rst_n(ctrl_soft_rst_n),
        .img_loaded(img_loaded),
        .\max_score_reg[7] (u_s_axi_n_5),
        .s_axi_araddr(s_axi_araddr),
        .s_axis_tready(s_axis_tready),
        .sys_rst_n(sys_rst_n));
  design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS u_m_axis
       (.D(core_class_out),
        .E(core_out_valid),
        .SR(u_s_axi_n_9),
        .aclk(aclk),
        .m_axis_tdata(m_axis_tdata),
        .m_axis_tready(m_axis_tready),
        .m_axis_tvalid(m_axis_tvalid));
  design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI u_s_axi
       (.D(p_1_in),
        .\FSM_sequential_state_reg[1] (u_s_axi_n_7),
        .Q({slv_reg0[3:2],slv_reg0[0]}),
        .SR(u_s_axi_n_9),
        .aclk(aclk),
        .aresetn(aresetn),
        .busy_reg(state),
        .ctrl_soft_rst_n(ctrl_soft_rst_n),
        .ctrl_soft_rst_n_reg_0(u_s_axi_n_5),
        .ctrl_start_reg_0(u_s_axi_n_8),
        .img_loaded(img_loaded),
        .s_axi_araddr(s_axi_araddr),
        .s_axi_arready(s_axi_arready),
        .s_axi_arvalid(s_axi_arvalid),
        .s_axi_awaddr(s_axi_awaddr),
        .s_axi_awready(s_axi_awready),
        .s_axi_awvalid(s_axi_awvalid),
        .s_axi_bready(s_axi_bready),
        .s_axi_bvalid(s_axi_bvalid),
        .s_axi_rdata(s_axi_rdata),
        .s_axi_rready(s_axi_rready),
        .s_axi_rvalid(s_axi_rvalid),
        .s_axi_wdata(s_axi_wdata),
        .s_axi_wvalid(s_axi_wvalid),
        .sys_rst_n(sys_rst_n));
  design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS u_s_axis
       (.SR(u_s_axi_n_9),
        .aclk(aclk),
        .aresetn(aresetn),
        .core_busy(core_busy),
        .ctrl_soft_rst_n(ctrl_soft_rst_n),
        .img_loaded(img_loaded),
        .s_axis_tlast(s_axis_tlast),
        .s_axis_tvalid(s_axis_tvalid));
endmodule

(* ORIG_REF_NAME = "lenet5_conv_ip_v1_0_M_AXIS" *) 
module design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS
   (m_axis_tvalid,
    m_axis_tdata,
    SR,
    aclk,
    m_axis_tready,
    E,
    D);
  output m_axis_tvalid;
  output [3:0]m_axis_tdata;
  input [0:0]SR;
  input aclk;
  input m_axis_tready;
  input [0:0]E;
  input [3:0]D;

  wire [3:0]D;
  wire [0:0]E;
  wire M_AXIS_TVALID_i_2_n_0;
  wire [0:0]SR;
  wire aclk;
  wire [3:0]m_axis_tdata;
  wire m_axis_tready;
  wire m_axis_tvalid;

  FDRE \M_AXIS_TDATA_reg[0] 
       (.C(aclk),
        .CE(E),
        .D(D[0]),
        .Q(m_axis_tdata[0]),
        .R(SR));
  FDRE \M_AXIS_TDATA_reg[1] 
       (.C(aclk),
        .CE(E),
        .D(D[1]),
        .Q(m_axis_tdata[1]),
        .R(SR));
  FDRE \M_AXIS_TDATA_reg[2] 
       (.C(aclk),
        .CE(E),
        .D(D[2]),
        .Q(m_axis_tdata[2]),
        .R(SR));
  FDRE \M_AXIS_TDATA_reg[3] 
       (.C(aclk),
        .CE(E),
        .D(D[3]),
        .Q(m_axis_tdata[3]),
        .R(SR));
  LUT3 #(
    .INIT(8'hF4)) 
    M_AXIS_TVALID_i_2
       (.I0(m_axis_tready),
        .I1(m_axis_tvalid),
        .I2(E),
        .O(M_AXIS_TVALID_i_2_n_0));
  FDRE M_AXIS_TVALID_reg
       (.C(aclk),
        .CE(1'b1),
        .D(M_AXIS_TVALID_i_2_n_0),
        .Q(m_axis_tvalid),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "lenet5_conv_ip_v1_0_S_AXI" *) 
module design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI
   (s_axi_awready,
    s_axi_arready,
    s_axi_rvalid,
    ctrl_soft_rst_n,
    s_axi_bvalid,
    ctrl_soft_rst_n_reg_0,
    sys_rst_n,
    \FSM_sequential_state_reg[1] ,
    ctrl_start_reg_0,
    SR,
    Q,
    s_axi_rdata,
    aclk,
    s_axi_arvalid,
    s_axi_wdata,
    busy_reg,
    s_axi_awvalid,
    s_axi_wvalid,
    s_axi_awaddr,
    aresetn,
    s_axi_bready,
    img_loaded,
    D,
    s_axi_araddr,
    s_axi_rready);
  output s_axi_awready;
  output s_axi_arready;
  output s_axi_rvalid;
  output ctrl_soft_rst_n;
  output s_axi_bvalid;
  output ctrl_soft_rst_n_reg_0;
  output sys_rst_n;
  output \FSM_sequential_state_reg[1] ;
  output ctrl_start_reg_0;
  output [0:0]SR;
  output [2:0]Q;
  output [31:0]s_axi_rdata;
  input aclk;
  input s_axi_arvalid;
  input [31:0]s_axi_wdata;
  input [0:0]busy_reg;
  input s_axi_awvalid;
  input s_axi_wvalid;
  input [1:0]s_axi_awaddr;
  input aresetn;
  input s_axi_bready;
  input img_loaded;
  input [3:0]D;
  input [1:0]s_axi_araddr;
  input s_axi_rready;

  wire [3:0]D;
  wire \FSM_sequential_state_reg[1] ;
  wire [2:0]Q;
  wire [0:0]SR;
  wire S_AXI_ARREADY0__0;
  wire S_AXI_AWREADY0;
  wire S_AXI_BVALID_i_1_n_0;
  wire S_AXI_RVALID_i_1_n_0;
  wire aclk;
  wire aresetn;
  wire [0:0]busy_reg;
  wire ctrl_soft_rst_n;
  wire ctrl_soft_rst_n1_out;
  wire ctrl_soft_rst_n_reg_0;
  wire ctrl_start;
  wire ctrl_start3_out;
  wire ctrl_start_i_2_n_0;
  wire ctrl_start_reg_0;
  wire img_loaded;
  wire p_0_in;
  wire [31:4]p_1_in;
  wire [1:0]s_axi_araddr;
  wire s_axi_arready;
  wire s_axi_arvalid;
  wire [1:0]s_axi_awaddr;
  wire s_axi_awready;
  wire s_axi_awvalid;
  wire s_axi_bready;
  wire s_axi_bvalid;
  wire [31:0]s_axi_rdata;
  wire s_axi_rready;
  wire s_axi_rvalid;
  wire [31:0]s_axi_wdata;
  wire s_axi_wvalid;
  wire [31:4]slv_reg0;
  wire sys_rst_n;

  LUT2 #(
    .INIT(4'hE)) 
    \FSM_sequential_state[1]_i_3__0 
       (.I0(ctrl_start),
        .I1(img_loaded),
        .O(ctrl_start_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h7)) 
    M_AXIS_TVALID_i_1
       (.I0(aresetn),
        .I1(ctrl_soft_rst_n),
        .O(SR));
  LUT3 #(
    .INIT(8'h04)) 
    S_AXI_ARREADY0
       (.I0(s_axi_rvalid),
        .I1(s_axi_arvalid),
        .I2(s_axi_arready),
        .O(S_AXI_ARREADY0__0));
  FDRE S_AXI_ARREADY_reg
       (.C(aclk),
        .CE(1'b1),
        .D(S_AXI_ARREADY0__0),
        .Q(s_axi_arready),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    S_AXI_AWREADY_i_1
       (.I0(aresetn),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT4 #(
    .INIT(16'h0400)) 
    S_AXI_AWREADY_i_2
       (.I0(s_axi_awready),
        .I1(s_axi_wvalid),
        .I2(s_axi_bvalid),
        .I3(s_axi_awvalid),
        .O(S_AXI_AWREADY0));
  FDRE S_AXI_AWREADY_reg
       (.C(aclk),
        .CE(1'b1),
        .D(S_AXI_AWREADY0),
        .Q(s_axi_awready),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h00000080AAAA0080)) 
    S_AXI_BVALID_i_1
       (.I0(aresetn),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(s_axi_awready),
        .I4(s_axi_bvalid),
        .I5(s_axi_bready),
        .O(S_AXI_BVALID_i_1_n_0));
  FDRE S_AXI_BVALID_reg
       (.C(aclk),
        .CE(1'b1),
        .D(S_AXI_BVALID_i_1_n_0),
        .Q(s_axi_bvalid),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[10]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[10]),
        .O(p_1_in[10]));
  (* SOFT_HLUTNM = "soft_lutpair88" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[11]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[11]),
        .O(p_1_in[11]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[12]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[12]),
        .O(p_1_in[12]));
  (* SOFT_HLUTNM = "soft_lutpair89" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[13]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[13]),
        .O(p_1_in[13]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[14]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[14]),
        .O(p_1_in[14]));
  (* SOFT_HLUTNM = "soft_lutpair90" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[15]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[15]),
        .O(p_1_in[15]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[16]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[16]),
        .O(p_1_in[16]));
  (* SOFT_HLUTNM = "soft_lutpair91" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[17]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[17]),
        .O(p_1_in[17]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[18]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[18]),
        .O(p_1_in[18]));
  (* SOFT_HLUTNM = "soft_lutpair92" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[19]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[19]),
        .O(p_1_in[19]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[20]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[20]),
        .O(p_1_in[20]));
  (* SOFT_HLUTNM = "soft_lutpair93" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[21]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[21]),
        .O(p_1_in[21]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[22]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[22]),
        .O(p_1_in[22]));
  (* SOFT_HLUTNM = "soft_lutpair94" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[23]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[23]),
        .O(p_1_in[23]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[24]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[24]),
        .O(p_1_in[24]));
  (* SOFT_HLUTNM = "soft_lutpair95" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[25]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[25]),
        .O(p_1_in[25]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[26]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[26]),
        .O(p_1_in[26]));
  (* SOFT_HLUTNM = "soft_lutpair96" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[27]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[27]),
        .O(p_1_in[27]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[28]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[28]),
        .O(p_1_in[28]));
  (* SOFT_HLUTNM = "soft_lutpair97" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[29]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[29]),
        .O(p_1_in[29]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[30]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[30]),
        .O(p_1_in[30]));
  (* SOFT_HLUTNM = "soft_lutpair98" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[31]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[31]),
        .O(p_1_in[31]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[4]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[4]),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair85" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[5]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[5]),
        .O(p_1_in[5]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[6]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[6]),
        .O(p_1_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair86" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[7]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[7]),
        .O(p_1_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[8]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[8]),
        .O(p_1_in[8]));
  (* SOFT_HLUTNM = "soft_lutpair87" *) 
  LUT3 #(
    .INIT(8'h10)) 
    \S_AXI_RDATA[9]_i_1 
       (.I0(s_axi_araddr[1]),
        .I1(s_axi_araddr[0]),
        .I2(slv_reg0[9]),
        .O(p_1_in[9]));
  FDRE \S_AXI_RDATA_reg[0] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(D[0]),
        .Q(s_axi_rdata[0]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[10] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[10]),
        .Q(s_axi_rdata[10]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[11] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[11]),
        .Q(s_axi_rdata[11]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[12] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[12]),
        .Q(s_axi_rdata[12]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[13] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[13]),
        .Q(s_axi_rdata[13]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[14] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[14]),
        .Q(s_axi_rdata[14]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[15] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[15]),
        .Q(s_axi_rdata[15]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[16] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[16]),
        .Q(s_axi_rdata[16]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[17] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[17]),
        .Q(s_axi_rdata[17]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[18] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[18]),
        .Q(s_axi_rdata[18]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[19] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[19]),
        .Q(s_axi_rdata[19]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[1] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(D[1]),
        .Q(s_axi_rdata[1]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[20] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[20]),
        .Q(s_axi_rdata[20]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[21] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[21]),
        .Q(s_axi_rdata[21]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[22] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[22]),
        .Q(s_axi_rdata[22]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[23] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[23]),
        .Q(s_axi_rdata[23]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[24] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[24]),
        .Q(s_axi_rdata[24]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[25] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[25]),
        .Q(s_axi_rdata[25]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[26] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[26]),
        .Q(s_axi_rdata[26]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[27] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[27]),
        .Q(s_axi_rdata[27]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[28] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[28]),
        .Q(s_axi_rdata[28]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[29] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[29]),
        .Q(s_axi_rdata[29]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[2] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(D[2]),
        .Q(s_axi_rdata[2]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[30] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[30]),
        .Q(s_axi_rdata[30]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[31] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[31]),
        .Q(s_axi_rdata[31]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[3] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(D[3]),
        .Q(s_axi_rdata[3]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[4] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[4]),
        .Q(s_axi_rdata[4]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[5] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[5]),
        .Q(s_axi_rdata[5]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[6] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[6]),
        .Q(s_axi_rdata[6]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[7] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[7]),
        .Q(s_axi_rdata[7]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[8] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[8]),
        .Q(s_axi_rdata[8]),
        .R(p_0_in));
  FDRE \S_AXI_RDATA_reg[9] 
       (.C(aclk),
        .CE(S_AXI_ARREADY0__0),
        .D(p_1_in[9]),
        .Q(s_axi_rdata[9]),
        .R(p_0_in));
  LUT4 #(
    .INIT(16'h04F4)) 
    S_AXI_RVALID_i_1
       (.I0(s_axi_arready),
        .I1(s_axi_arvalid),
        .I2(s_axi_rvalid),
        .I3(s_axi_rready),
        .O(S_AXI_RVALID_i_1_n_0));
  FDRE S_AXI_RVALID_reg
       (.C(aclk),
        .CE(1'b1),
        .D(S_AXI_RVALID_i_1_n_0),
        .Q(s_axi_rvalid),
        .R(p_0_in));
  LUT2 #(
    .INIT(4'h2)) 
    busy_i_2
       (.I0(ctrl_start_reg_0),
        .I1(busy_reg),
        .O(\FSM_sequential_state_reg[1] ));
  FDSE ctrl_soft_rst_n_reg
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[1]),
        .Q(ctrl_soft_rst_n),
        .S(p_0_in));
  LUT6 #(
    .INIT(64'h0000000000800000)) 
    ctrl_start_i_1
       (.I0(ctrl_start_i_2_n_0),
        .I1(s_axi_awvalid),
        .I2(s_axi_wvalid),
        .I3(s_axi_awaddr[0]),
        .I4(s_axi_wdata[0]),
        .I5(s_axi_awready),
        .O(ctrl_start3_out));
  (* SOFT_HLUTNM = "soft_lutpair84" *) 
  LUT2 #(
    .INIT(4'h1)) 
    ctrl_start_i_2
       (.I0(s_axi_awaddr[1]),
        .I1(s_axi_bvalid),
        .O(ctrl_start_i_2_n_0));
  FDRE ctrl_start_reg
       (.C(aclk),
        .CE(1'b1),
        .D(ctrl_start3_out),
        .Q(ctrl_start),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    \in_ch[2]_i_3 
       (.I0(sys_rst_n),
        .O(ctrl_soft_rst_n_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair99" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \in_ch[2]_i_6 
       (.I0(ctrl_soft_rst_n),
        .I1(aresetn),
        .O(sys_rst_n));
  LUT6 #(
    .INIT(64'h0000000000000020)) 
    \slv_reg0[31]_i_1 
       (.I0(s_axi_awvalid),
        .I1(s_axi_awaddr[0]),
        .I2(s_axi_wvalid),
        .I3(s_axi_awready),
        .I4(s_axi_bvalid),
        .I5(s_axi_awaddr[1]),
        .O(ctrl_soft_rst_n1_out));
  FDRE \slv_reg0_reg[0] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[0]),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[10] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[10]),
        .Q(slv_reg0[10]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[11] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[11]),
        .Q(slv_reg0[11]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[12] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[12]),
        .Q(slv_reg0[12]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[13] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[13]),
        .Q(slv_reg0[13]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[14] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[14]),
        .Q(slv_reg0[14]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[15] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[15]),
        .Q(slv_reg0[15]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[16] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[16]),
        .Q(slv_reg0[16]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[17] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[17]),
        .Q(slv_reg0[17]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[18] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[18]),
        .Q(slv_reg0[18]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[19] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[19]),
        .Q(slv_reg0[19]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[20] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[20]),
        .Q(slv_reg0[20]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[21] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[21]),
        .Q(slv_reg0[21]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[22] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[22]),
        .Q(slv_reg0[22]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[23] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[23]),
        .Q(slv_reg0[23]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[24] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[24]),
        .Q(slv_reg0[24]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[25] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[25]),
        .Q(slv_reg0[25]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[26] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[26]),
        .Q(slv_reg0[26]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[27] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[27]),
        .Q(slv_reg0[27]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[28] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[28]),
        .Q(slv_reg0[28]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[29] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[29]),
        .Q(slv_reg0[29]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[2] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[2]),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[30] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[30]),
        .Q(slv_reg0[30]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[31] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[31]),
        .Q(slv_reg0[31]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[3] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[3]),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[4] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[4]),
        .Q(slv_reg0[4]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[5] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[5]),
        .Q(slv_reg0[5]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[6] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[6]),
        .Q(slv_reg0[6]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[7] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[7]),
        .Q(slv_reg0[7]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[8] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[8]),
        .Q(slv_reg0[8]),
        .R(p_0_in));
  FDRE \slv_reg0_reg[9] 
       (.C(aclk),
        .CE(ctrl_soft_rst_n1_out),
        .D(s_axi_wdata[9]),
        .Q(slv_reg0[9]),
        .R(p_0_in));
endmodule

(* ORIG_REF_NAME = "lenet5_conv_ip_v1_0_S_AXIS" *) 
module design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS
   (img_loaded,
    SR,
    aclk,
    s_axis_tlast,
    ctrl_soft_rst_n,
    aresetn,
    core_busy,
    s_axis_tvalid);
  output img_loaded;
  input [0:0]SR;
  input aclk;
  input s_axis_tlast;
  input ctrl_soft_rst_n;
  input aresetn;
  input core_busy;
  input s_axis_tvalid;

  wire [0:0]SR;
  wire aclk;
  wire aresetn;
  wire core_busy;
  wire ctrl_soft_rst_n;
  wire img_loaded;
  wire img_loaded_i_1_n_0;
  wire \img_wr_addr[2]_i_1_n_0 ;
  wire \img_wr_addr[6]_i_2_n_0 ;
  wire \img_wr_addr[9]_i_1_n_0 ;
  wire \img_wr_addr[9]_i_2_n_0 ;
  wire \img_wr_addr[9]_i_4_n_0 ;
  wire \img_wr_addr[9]_i_5_n_0 ;
  wire \img_wr_addr[9]_i_6_n_0 ;
  wire \img_wr_addr_reg_n_0_[0] ;
  wire \img_wr_addr_reg_n_0_[1] ;
  wire \img_wr_addr_reg_n_0_[2] ;
  wire \img_wr_addr_reg_n_0_[3] ;
  wire \img_wr_addr_reg_n_0_[4] ;
  wire \img_wr_addr_reg_n_0_[5] ;
  wire \img_wr_addr_reg_n_0_[6] ;
  wire \img_wr_addr_reg_n_0_[7] ;
  wire \img_wr_addr_reg_n_0_[8] ;
  wire \img_wr_addr_reg_n_0_[9] ;
  wire [9:0]p_0_in__0;
  wire s_axis_tlast;
  wire s_axis_tvalid;

  LUT6 #(
    .INIT(64'h0000FFF80000FF00)) 
    img_loaded_i_1
       (.I0(\img_wr_addr[9]_i_4_n_0 ),
        .I1(\img_wr_addr[9]_i_5_n_0 ),
        .I2(s_axis_tlast),
        .I3(img_loaded),
        .I4(core_busy),
        .I5(s_axis_tvalid),
        .O(img_loaded_i_1_n_0));
  FDRE img_loaded_reg
       (.C(aclk),
        .CE(1'b1),
        .D(img_loaded_i_1_n_0),
        .Q(img_loaded),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \img_wr_addr[0]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[0] ),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \img_wr_addr[1]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[0] ),
        .I1(\img_wr_addr_reg_n_0_[1] ),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \img_wr_addr[2]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[1] ),
        .I1(\img_wr_addr_reg_n_0_[0] ),
        .I2(\img_wr_addr_reg_n_0_[2] ),
        .O(\img_wr_addr[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair102" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \img_wr_addr[3]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[2] ),
        .I1(\img_wr_addr_reg_n_0_[0] ),
        .I2(\img_wr_addr_reg_n_0_[1] ),
        .I3(\img_wr_addr_reg_n_0_[3] ),
        .O(p_0_in__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \img_wr_addr[4]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[3] ),
        .I1(\img_wr_addr_reg_n_0_[1] ),
        .I2(\img_wr_addr_reg_n_0_[0] ),
        .I3(\img_wr_addr_reg_n_0_[2] ),
        .I4(\img_wr_addr_reg_n_0_[4] ),
        .O(p_0_in__0[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \img_wr_addr[5]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[4] ),
        .I1(\img_wr_addr_reg_n_0_[2] ),
        .I2(\img_wr_addr_reg_n_0_[0] ),
        .I3(\img_wr_addr_reg_n_0_[1] ),
        .I4(\img_wr_addr_reg_n_0_[3] ),
        .I5(\img_wr_addr_reg_n_0_[5] ),
        .O(p_0_in__0[5]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \img_wr_addr[6]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[5] ),
        .I1(\img_wr_addr_reg_n_0_[3] ),
        .I2(\img_wr_addr[6]_i_2_n_0 ),
        .I3(\img_wr_addr_reg_n_0_[2] ),
        .I4(\img_wr_addr_reg_n_0_[4] ),
        .I5(\img_wr_addr_reg_n_0_[6] ),
        .O(p_0_in__0[6]));
  (* SOFT_HLUTNM = "soft_lutpair103" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \img_wr_addr[6]_i_2 
       (.I0(\img_wr_addr_reg_n_0_[0] ),
        .I1(\img_wr_addr_reg_n_0_[1] ),
        .O(\img_wr_addr[6]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'hD2)) 
    \img_wr_addr[7]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[6] ),
        .I1(\img_wr_addr[9]_i_6_n_0 ),
        .I2(\img_wr_addr_reg_n_0_[7] ),
        .O(p_0_in__0[7]));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \img_wr_addr[8]_i_1 
       (.I0(\img_wr_addr_reg_n_0_[7] ),
        .I1(\img_wr_addr[9]_i_6_n_0 ),
        .I2(\img_wr_addr_reg_n_0_[6] ),
        .I3(\img_wr_addr_reg_n_0_[8] ),
        .O(p_0_in__0[8]));
  LUT6 #(
    .INIT(64'hF800FFFFFFFFFFFF)) 
    \img_wr_addr[9]_i_1 
       (.I0(\img_wr_addr[9]_i_4_n_0 ),
        .I1(\img_wr_addr[9]_i_5_n_0 ),
        .I2(s_axis_tlast),
        .I3(\img_wr_addr[9]_i_2_n_0 ),
        .I4(ctrl_soft_rst_n),
        .I5(aresetn),
        .O(\img_wr_addr[9]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h10)) 
    \img_wr_addr[9]_i_2 
       (.I0(img_loaded),
        .I1(core_busy),
        .I2(s_axis_tvalid),
        .O(\img_wr_addr[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair101" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \img_wr_addr[9]_i_3 
       (.I0(\img_wr_addr_reg_n_0_[8] ),
        .I1(\img_wr_addr_reg_n_0_[6] ),
        .I2(\img_wr_addr[9]_i_6_n_0 ),
        .I3(\img_wr_addr_reg_n_0_[7] ),
        .I4(\img_wr_addr_reg_n_0_[9] ),
        .O(p_0_in__0[9]));
  (* SOFT_HLUTNM = "soft_lutpair100" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \img_wr_addr[9]_i_4 
       (.I0(\img_wr_addr_reg_n_0_[1] ),
        .I1(\img_wr_addr_reg_n_0_[0] ),
        .I2(\img_wr_addr_reg_n_0_[3] ),
        .I3(\img_wr_addr_reg_n_0_[2] ),
        .O(\img_wr_addr[9]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \img_wr_addr[9]_i_5 
       (.I0(\img_wr_addr_reg_n_0_[4] ),
        .I1(\img_wr_addr_reg_n_0_[5] ),
        .I2(\img_wr_addr_reg_n_0_[6] ),
        .I3(\img_wr_addr_reg_n_0_[7] ),
        .I4(\img_wr_addr_reg_n_0_[9] ),
        .I5(\img_wr_addr_reg_n_0_[8] ),
        .O(\img_wr_addr[9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \img_wr_addr[9]_i_6 
       (.I0(\img_wr_addr_reg_n_0_[4] ),
        .I1(\img_wr_addr_reg_n_0_[2] ),
        .I2(\img_wr_addr_reg_n_0_[0] ),
        .I3(\img_wr_addr_reg_n_0_[1] ),
        .I4(\img_wr_addr_reg_n_0_[3] ),
        .I5(\img_wr_addr_reg_n_0_[5] ),
        .O(\img_wr_addr[9]_i_6_n_0 ));
  FDRE \img_wr_addr_reg[0] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[0]),
        .Q(\img_wr_addr_reg_n_0_[0] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[1] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[1]),
        .Q(\img_wr_addr_reg_n_0_[1] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[2] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(\img_wr_addr[2]_i_1_n_0 ),
        .Q(\img_wr_addr_reg_n_0_[2] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[3] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[3]),
        .Q(\img_wr_addr_reg_n_0_[3] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[4] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[4]),
        .Q(\img_wr_addr_reg_n_0_[4] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[5] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[5]),
        .Q(\img_wr_addr_reg_n_0_[5] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[6] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[6]),
        .Q(\img_wr_addr_reg_n_0_[6] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[7] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[7]),
        .Q(\img_wr_addr_reg_n_0_[7] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[8] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[8]),
        .Q(\img_wr_addr_reg_n_0_[8] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
  FDRE \img_wr_addr_reg[9] 
       (.C(aclk),
        .CE(\img_wr_addr[9]_i_2_n_0 ),
        .D(p_0_in__0[9]),
        .Q(\img_wr_addr_reg_n_0_[9] ),
        .R(\img_wr_addr[9]_i_1_n_0 ));
endmodule

(* ORIG_REF_NAME = "lenet5_pipeline_core" *) 
module design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core
   (core_busy,
    s_axis_tready,
    D,
    Q,
    E,
    \FSM_sequential_state_reg[1]_0 ,
    aclk,
    \max_score_reg[7] ,
    busy_reg_0,
    img_loaded,
    s_axi_araddr,
    \S_AXI_RDATA_reg[3] ,
    ctrl_soft_rst_n,
    \FSM_sequential_state_reg[0]_0 ,
    sys_rst_n);
  output core_busy;
  output s_axis_tready;
  output [3:0]D;
  output [3:0]Q;
  output [0:0]E;
  output [0:0]\FSM_sequential_state_reg[1]_0 ;
  input aclk;
  input \max_score_reg[7] ;
  input busy_reg_0;
  input img_loaded;
  input [1:0]s_axi_araddr;
  input [2:0]\S_AXI_RDATA_reg[3] ;
  input ctrl_soft_rst_n;
  input \FSM_sequential_state_reg[0]_0 ;
  input sys_rst_n;

  wire [3:0]D;
  wire [0:0]E;
  wire \FSM_sequential_state_reg[0]_0 ;
  wire [0:0]\FSM_sequential_state_reg[1]_0 ;
  wire [3:0]Q;
  wire [2:0]\S_AXI_RDATA_reg[3] ;
  wire aclk;
  wire busy_reg_0;
  wire c1s2_start;
  wire c1s2_start_reg_n_0;
  wire c3s4_done;
  wire c3s4_start;
  wire c3s4_start_reg_n_0;
  wire core_busy;
  wire core_done;
  wire ctrl_soft_rst_n;
  wire fc_start;
  wire fc_start_reg_n_0;
  wire img_loaded;
  wire \max_score_reg[7] ;
  wire [1:0]s_axi_araddr;
  wire s_axis_tready;
  wire [0:0]state;
  wire [1:0]state__0;
  wire sys_rst_n;
  wire u_conv1_pool1_n_1;
  wire u_fc_engine_n_10;
  wire u_fc_engine_n_9;

  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \FSM_sequential_state[0]_i_1__1 
       (.I0(state),
        .O(state__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair83" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \FSM_sequential_state[1]_i_2__1 
       (.I0(state),
        .I1(\FSM_sequential_state_reg[1]_0 ),
        .O(state__0[1]));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_CONV1_POOL1:01,S_CONV2_POOL2:10,S_FC_ENGINE:11" *) 
  FDCE \FSM_sequential_state_reg[0] 
       (.C(aclk),
        .CE(u_conv1_pool1_n_1),
        .CLR(\max_score_reg[7] ),
        .D(state__0[0]),
        .Q(state));
  (* FSM_ENCODED_STATES = "S_IDLE:00,S_CONV1_POOL1:01,S_CONV2_POOL2:10,S_FC_ENGINE:11" *) 
  FDCE \FSM_sequential_state_reg[1] 
       (.C(aclk),
        .CE(u_conv1_pool1_n_1),
        .CLR(\max_score_reg[7] ),
        .D(state__0[1]),
        .Q(\FSM_sequential_state_reg[1]_0 ));
  FDCE busy_reg
       (.C(aclk),
        .CE(u_fc_engine_n_9),
        .CLR(\max_score_reg[7] ),
        .D(busy_reg_0),
        .Q(core_busy));
  LUT3 #(
    .INIT(8'h02)) 
    c1s2_start_i_1
       (.I0(\FSM_sequential_state_reg[0]_0 ),
        .I1(state),
        .I2(\FSM_sequential_state_reg[1]_0 ),
        .O(c1s2_start));
  FDCE c1s2_start_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\max_score_reg[7] ),
        .D(c1s2_start),
        .Q(c1s2_start_reg_n_0));
  FDCE c3s4_start_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\max_score_reg[7] ),
        .D(c3s4_start),
        .Q(c3s4_start_reg_n_0));
  FDCE done_reg
       (.C(aclk),
        .CE(u_fc_engine_n_9),
        .CLR(\max_score_reg[7] ),
        .D(u_fc_engine_n_10),
        .Q(core_done));
  FDCE fc_start_reg
       (.C(aclk),
        .CE(1'b1),
        .CLR(\max_score_reg[7] ),
        .D(fc_start),
        .Q(fc_start_reg_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    s_axis_tready_INST_0
       (.I0(core_busy),
        .I1(img_loaded),
        .O(s_axis_tready));
  design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine u_conv1_pool1
       (.E(u_conv1_pool1_n_1),
        .\FSM_sequential_state_reg[0]_0 (\FSM_sequential_state_reg[0]_0 ),
        .\FSM_sequential_state_reg[0]_1 (E),
        .\FSM_sequential_state_reg[0]_2 (c1s2_start_reg_n_0),
        .Q({\FSM_sequential_state_reg[1]_0 ,state}),
        .aclk(aclk),
        .c3s4_done(c3s4_done),
        .c3s4_start(c3s4_start),
        .done_reg_0(\max_score_reg[7] ));
  design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine u_conv2_pool2
       (.\FSM_sequential_state_reg[1]_0 (\max_score_reg[7] ),
        .Q({\FSM_sequential_state_reg[1]_0 ,state}),
        .aclk(aclk),
        .c3s4_done(c3s4_done),
        .fc_start(fc_start),
        .\weight_cnt_reg[11]_0 (c3s4_start_reg_n_0));
  design_1_LeNet5_Conv_IP_0_0_fc_layers_engine u_fc_engine
       (.D(D),
        .\FSM_sequential_state_reg[1] (u_fc_engine_n_10),
        .Q(Q),
        .\S_AXI_RDATA_reg[3] (\S_AXI_RDATA_reg[3] ),
        .aclk(aclk),
        .core_busy(core_busy),
        .core_done(core_done),
        .ctrl_soft_rst_n(ctrl_soft_rst_n),
        .done_reg_0(E),
        .done_reg_1(u_fc_engine_n_9),
        .done_reg_2({\FSM_sequential_state_reg[1]_0 ,state}),
        .\max_score_reg[7]_0 (\max_score_reg[7] ),
        .\neuron_cnt_reg[6]_0 (fc_start_reg_n_0),
        .s_axi_araddr(s_axi_araddr),
        .sys_rst_n(sys_rst_n));
endmodule

(* ORIG_REF_NAME = "quant_scale_sat" *) 
module design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2
   (\mac_acc_reg[20] ,
    \mac_acc_reg[19] ,
    \mac_acc_reg[18] ,
    \mac_acc_reg[17] ,
    \mac_acc_reg[16] ,
    \mac_acc_reg[15] ,
    \mac_acc_reg[14] ,
    \mac_acc_reg[31] ,
    \mac_acc_reg[21] ,
    \mac_acc_reg[31]_0 ,
    \mac_acc_reg[21]_0 ,
    \mac_acc_reg[31]_1 ,
    \mac_acc_reg[21]_1 ,
    \mac_acc_reg[31]_2 ,
    \mac_acc_reg[21]_2 ,
    \mac_acc_reg[31]_3 ,
    \mac_acc_reg[21]_3 ,
    \mac_acc_reg[31]_4 ,
    \mac_acc_reg[21]_4 ,
    \mac_acc_reg[31]_5 ,
    \mac_acc_reg[21]_5 ,
    \mac_acc_reg[31]_6 ,
    \mac_acc_reg[21]_6 ,
    \mac_acc_reg[31]_7 ,
    \mac_acc_reg[21]_7 ,
    \mac_acc_reg[31]_8 ,
    \mac_acc_reg[21]_8 ,
    Q,
    S,
    CO,
    \fc3_buf_reg[9][0] ,
    \fc3_buf_reg[9]_1 ,
    \fc3_buf_reg[8][0] ,
    \fc3_buf_reg[8]_2 ,
    \fc3_buf_reg[7][0] ,
    \fc3_buf_reg[7]_3 ,
    \fc3_buf_reg[6][0] ,
    \fc3_buf_reg[6]_4 ,
    \fc3_buf_reg[5][0] ,
    \fc3_buf_reg[5]_5 ,
    \fc3_buf_reg[4][0] ,
    \fc3_buf_reg[4]_6 ,
    \fc3_buf_reg[3][0] ,
    \fc3_buf_reg[3]_7 ,
    \fc3_buf_reg[2][0] ,
    \fc3_buf_reg[2]_8 ,
    \fc3_buf_reg[1][0] ,
    \fc3_buf_reg[1]_9 ,
    \fc3_buf_reg[0][0] ,
    \fc3_buf_reg[0]_10 );
  output \mac_acc_reg[20] ;
  output \mac_acc_reg[19] ;
  output \mac_acc_reg[18] ;
  output \mac_acc_reg[17] ;
  output \mac_acc_reg[16] ;
  output \mac_acc_reg[15] ;
  output \mac_acc_reg[14] ;
  output \mac_acc_reg[31] ;
  output \mac_acc_reg[21] ;
  output \mac_acc_reg[31]_0 ;
  output \mac_acc_reg[21]_0 ;
  output \mac_acc_reg[31]_1 ;
  output \mac_acc_reg[21]_1 ;
  output \mac_acc_reg[31]_2 ;
  output \mac_acc_reg[21]_2 ;
  output \mac_acc_reg[31]_3 ;
  output \mac_acc_reg[21]_3 ;
  output \mac_acc_reg[31]_4 ;
  output \mac_acc_reg[21]_4 ;
  output \mac_acc_reg[31]_5 ;
  output \mac_acc_reg[21]_5 ;
  output \mac_acc_reg[31]_6 ;
  output \mac_acc_reg[21]_6 ;
  output \mac_acc_reg[31]_7 ;
  output \mac_acc_reg[21]_7 ;
  output \mac_acc_reg[31]_8 ;
  output \mac_acc_reg[21]_8 ;
  input [17:0]Q;
  input [4:0]S;
  input [0:0]CO;
  input \fc3_buf_reg[9][0] ;
  input [0:0]\fc3_buf_reg[9]_1 ;
  input \fc3_buf_reg[8][0] ;
  input [0:0]\fc3_buf_reg[8]_2 ;
  input \fc3_buf_reg[7][0] ;
  input [0:0]\fc3_buf_reg[7]_3 ;
  input \fc3_buf_reg[6][0] ;
  input [0:0]\fc3_buf_reg[6]_4 ;
  input \fc3_buf_reg[5][0] ;
  input [0:0]\fc3_buf_reg[5]_5 ;
  input \fc3_buf_reg[4][0] ;
  input [0:0]\fc3_buf_reg[4]_6 ;
  input \fc3_buf_reg[3][0] ;
  input [0:0]\fc3_buf_reg[3]_7 ;
  input \fc3_buf_reg[2][0] ;
  input [0:0]\fc3_buf_reg[2]_8 ;
  input \fc3_buf_reg[1][0] ;
  input [0:0]\fc3_buf_reg[1]_9 ;
  input \fc3_buf_reg[0][0] ;
  input [0:0]\fc3_buf_reg[0]_10 ;

  wire [0:0]CO;
  wire [17:0]Q;
  wire [4:0]S;
  wire data_out10_in;
  wire data_out1_carry__0_n_4;
  wire data_out1_carry__0_n_5;
  wire data_out1_carry__0_n_6;
  wire data_out1_carry__0_n_7;
  wire data_out1_carry_i_10__0_n_0;
  wire data_out1_carry_i_11__0_n_0;
  wire data_out1_carry_i_12_n_0;
  wire data_out1_carry_i_13_n_0;
  wire data_out1_carry_i_1_n_0;
  wire data_out1_carry_i_2_n_0;
  wire data_out1_carry_i_3__0_n_0;
  wire data_out1_carry_i_4__0_n_0;
  wire data_out1_carry_i_5_n_0;
  wire data_out1_carry_i_6__0_n_0;
  wire data_out1_carry_i_7__0_n_0;
  wire data_out1_carry_i_8__0_n_0;
  wire data_out1_carry_i_9__0_n_0;
  wire data_out1_carry_n_0;
  wire data_out1_carry_n_1;
  wire data_out1_carry_n_2;
  wire data_out1_carry_n_3;
  wire data_out1_carry_n_4;
  wire data_out1_carry_n_5;
  wire data_out1_carry_n_6;
  wire data_out1_carry_n_7;
  wire \fc3_buf_reg[0][0] ;
  wire [0:0]\fc3_buf_reg[0]_10 ;
  wire \fc3_buf_reg[1][0] ;
  wire [0:0]\fc3_buf_reg[1]_9 ;
  wire \fc3_buf_reg[2][0] ;
  wire [0:0]\fc3_buf_reg[2]_8 ;
  wire \fc3_buf_reg[3][0] ;
  wire [0:0]\fc3_buf_reg[3]_7 ;
  wire \fc3_buf_reg[4][0] ;
  wire [0:0]\fc3_buf_reg[4]_6 ;
  wire \fc3_buf_reg[5][0] ;
  wire [0:0]\fc3_buf_reg[5]_5 ;
  wire \fc3_buf_reg[6][0] ;
  wire [0:0]\fc3_buf_reg[6]_4 ;
  wire \fc3_buf_reg[7][0] ;
  wire [0:0]\fc3_buf_reg[7]_3 ;
  wire \fc3_buf_reg[8][0] ;
  wire [0:0]\fc3_buf_reg[8]_2 ;
  wire \fc3_buf_reg[9][0] ;
  wire [0:0]\fc3_buf_reg[9]_1 ;
  wire \mac_acc_reg[14] ;
  wire \mac_acc_reg[15] ;
  wire \mac_acc_reg[16] ;
  wire \mac_acc_reg[17] ;
  wire \mac_acc_reg[18] ;
  wire \mac_acc_reg[19] ;
  wire \mac_acc_reg[20] ;
  wire \mac_acc_reg[21] ;
  wire \mac_acc_reg[21]_0 ;
  wire \mac_acc_reg[21]_1 ;
  wire \mac_acc_reg[21]_2 ;
  wire \mac_acc_reg[21]_3 ;
  wire \mac_acc_reg[21]_4 ;
  wire \mac_acc_reg[21]_5 ;
  wire \mac_acc_reg[21]_6 ;
  wire \mac_acc_reg[21]_7 ;
  wire \mac_acc_reg[21]_8 ;
  wire \mac_acc_reg[31] ;
  wire \mac_acc_reg[31]_0 ;
  wire \mac_acc_reg[31]_1 ;
  wire \mac_acc_reg[31]_2 ;
  wire \mac_acc_reg[31]_3 ;
  wire \mac_acc_reg[31]_4 ;
  wire \mac_acc_reg[31]_5 ;
  wire \mac_acc_reg[31]_6 ;
  wire \mac_acc_reg[31]_7 ;
  wire \mac_acc_reg[31]_8 ;
  wire [7:0]NLW_data_out1_carry_O_UNCONNECTED;
  wire [7:5]NLW_data_out1_carry__0_CO_UNCONNECTED;
  wire [7:0]NLW_data_out1_carry__0_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 data_out1_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({data_out1_carry_n_0,data_out1_carry_n_1,data_out1_carry_n_2,data_out1_carry_n_3,data_out1_carry_n_4,data_out1_carry_n_5,data_out1_carry_n_6,data_out1_carry_n_7}),
        .DI({Q[17],Q[17],data_out1_carry_i_1_n_0,data_out1_carry_i_2_n_0,data_out1_carry_i_3__0_n_0,data_out1_carry_i_4__0_n_0,data_out1_carry_i_5_n_0,Q[7]}),
        .O(NLW_data_out1_carry_O_UNCONNECTED[7:0]),
        .S({data_out1_carry_i_6__0_n_0,data_out1_carry_i_7__0_n_0,data_out1_carry_i_8__0_n_0,data_out1_carry_i_9__0_n_0,data_out1_carry_i_10__0_n_0,data_out1_carry_i_11__0_n_0,data_out1_carry_i_12_n_0,data_out1_carry_i_13_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 data_out1_carry__0
       (.CI(data_out1_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_data_out1_carry__0_CO_UNCONNECTED[7:5],data_out10_in,data_out1_carry__0_n_4,data_out1_carry__0_n_5,data_out1_carry__0_n_6,data_out1_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,Q[17],Q[17],Q[17],Q[17]}),
        .O(NLW_data_out1_carry__0_O_UNCONNECTED[7:0]),
        .S({1'b0,1'b0,1'b0,S}));
  LUT2 #(
    .INIT(4'hE)) 
    data_out1_carry_i_1
       (.I0(Q[17]),
        .I1(Q[16]),
        .O(data_out1_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    data_out1_carry_i_10__0
       (.I0(Q[13]),
        .I1(Q[12]),
        .O(data_out1_carry_i_10__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    data_out1_carry_i_11__0
       (.I0(Q[11]),
        .I1(Q[10]),
        .O(data_out1_carry_i_11__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    data_out1_carry_i_12
       (.I0(Q[9]),
        .I1(Q[8]),
        .O(data_out1_carry_i_12_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    data_out1_carry_i_13
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(data_out1_carry_i_13_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    data_out1_carry_i_2
       (.I0(Q[14]),
        .I1(Q[15]),
        .O(data_out1_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    data_out1_carry_i_3__0
       (.I0(Q[12]),
        .I1(Q[13]),
        .O(data_out1_carry_i_3__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    data_out1_carry_i_4__0
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(data_out1_carry_i_4__0_n_0));
  LUT2 #(
    .INIT(4'hE)) 
    data_out1_carry_i_5
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(data_out1_carry_i_5_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry_i_6__0
       (.I0(Q[17]),
        .O(data_out1_carry_i_6__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry_i_7__0
       (.I0(Q[17]),
        .O(data_out1_carry_i_7__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    data_out1_carry_i_8__0
       (.I0(Q[16]),
        .I1(Q[17]),
        .O(data_out1_carry_i_8__0_n_0));
  LUT2 #(
    .INIT(4'h1)) 
    data_out1_carry_i_9__0
       (.I0(Q[15]),
        .I1(Q[14]),
        .O(data_out1_carry_i_9__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[0][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[0][0] ),
        .O(\mac_acc_reg[31]_8 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[0][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[0][0] ),
        .I4(\fc3_buf_reg[0]_10 ),
        .O(\mac_acc_reg[21]_8 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[1][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[1][0] ),
        .O(\mac_acc_reg[31]_7 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[1][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[1][0] ),
        .I4(\fc3_buf_reg[1]_9 ),
        .O(\mac_acc_reg[21]_7 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[2][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[2][0] ),
        .O(\mac_acc_reg[31]_6 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[2][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[2][0] ),
        .I4(\fc3_buf_reg[2]_8 ),
        .O(\mac_acc_reg[21]_6 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[3][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[3][0] ),
        .O(\mac_acc_reg[31]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[3][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[3][0] ),
        .I4(\fc3_buf_reg[3]_7 ),
        .O(\mac_acc_reg[21]_5 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[4][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[4][0] ),
        .O(\mac_acc_reg[31]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[4][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[4][0] ),
        .I4(\fc3_buf_reg[4]_6 ),
        .O(\mac_acc_reg[21]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[5][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[5][0] ),
        .O(\mac_acc_reg[31]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[5][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[5][0] ),
        .I4(\fc3_buf_reg[5]_5 ),
        .O(\mac_acc_reg[21]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[6][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[6][0] ),
        .O(\mac_acc_reg[31]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[6][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[6][0] ),
        .I4(\fc3_buf_reg[6]_4 ),
        .O(\mac_acc_reg[21]_2 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[7][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[7][0] ),
        .O(\mac_acc_reg[31]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[7][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[7][0] ),
        .I4(\fc3_buf_reg[7]_3 ),
        .O(\mac_acc_reg[21]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[8][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[8][0] ),
        .O(\mac_acc_reg[31]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[8][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[8][0] ),
        .I4(\fc3_buf_reg[8]_2 ),
        .O(\mac_acc_reg[21]_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][0]_i_1 
       (.I0(Q[0]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[14] ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][1]_i_1 
       (.I0(data_out10_in),
        .I1(Q[1]),
        .O(\mac_acc_reg[15] ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][2]_i_1 
       (.I0(Q[2]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[16] ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][3]_i_1 
       (.I0(Q[3]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[17] ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][4]_i_1 
       (.I0(Q[4]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[18] ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][5]_i_1 
       (.I0(Q[5]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[19] ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \fc3_buf[9][6]_i_1 
       (.I0(data_out10_in),
        .I1(CO),
        .I2(\fc3_buf_reg[9][0] ),
        .O(\mac_acc_reg[31] ));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \fc3_buf[9][6]_i_3 
       (.I0(Q[6]),
        .I1(data_out10_in),
        .O(\mac_acc_reg[20] ));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT5 #(
    .INIT(32'h32FF3200)) 
    \fc3_buf[9][7]_i_1 
       (.I0(Q[7]),
        .I1(data_out10_in),
        .I2(CO),
        .I3(\fc3_buf_reg[9][0] ),
        .I4(\fc3_buf_reg[9]_1 ),
        .O(\mac_acc_reg[21] ));
endmodule

(* ORIG_REF_NAME = "quant_scale_sat" *) 
module design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3
   (CO,
    Q,
    DI);
  output [0:0]CO;
  input [11:0]Q;
  input [3:0]DI;

  wire [0:0]CO;
  wire [3:0]DI;
  wire [11:0]Q;
  wire data_out1_carry__0_n_4;
  wire data_out1_carry__0_n_5;
  wire data_out1_carry__0_n_6;
  wire data_out1_carry__0_n_7;
  wire data_out1_carry_i_10_n_0;
  wire data_out1_carry_i_11_n_0;
  wire data_out1_carry_i_12__0_n_0;
  wire data_out1_carry_i_13__0_n_0;
  wire data_out1_carry_i_14_n_0;
  wire data_out1_carry_i_1__0_n_0;
  wire data_out1_carry_i_2__0_n_0;
  wire data_out1_carry_i_3_n_0;
  wire data_out1_carry_i_4_n_0;
  wire data_out1_carry_i_5__0_n_0;
  wire data_out1_carry_i_6_n_0;
  wire data_out1_carry_i_7_n_0;
  wire data_out1_carry_i_8_n_0;
  wire data_out1_carry_i_9_n_0;
  wire data_out1_carry_n_0;
  wire data_out1_carry_n_1;
  wire data_out1_carry_n_2;
  wire data_out1_carry_n_3;
  wire data_out1_carry_n_4;
  wire data_out1_carry_n_5;
  wire data_out1_carry_n_6;
  wire data_out1_carry_n_7;
  wire [7:0]NLW_data_out1_carry_O_UNCONNECTED;
  wire [7:5]NLW_data_out1_carry__0_CO_UNCONNECTED;
  wire [7:0]NLW_data_out1_carry__0_O_UNCONNECTED;

  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 data_out1_carry
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({data_out1_carry_n_0,data_out1_carry_n_1,data_out1_carry_n_2,data_out1_carry_n_3,data_out1_carry_n_4,data_out1_carry_n_5,data_out1_carry_n_6,data_out1_carry_n_7}),
        .DI({data_out1_carry_i_1__0_n_0,data_out1_carry_i_2__0_n_0,data_out1_carry_i_3_n_0,data_out1_carry_i_4_n_0,data_out1_carry_i_5__0_n_0,data_out1_carry_i_6_n_0,data_out1_carry_i_7_n_0,data_out1_carry_i_8_n_0}),
        .O(NLW_data_out1_carry_O_UNCONNECTED[7:0]),
        .S({Q[11],Q[11],data_out1_carry_i_9_n_0,data_out1_carry_i_10_n_0,data_out1_carry_i_11_n_0,data_out1_carry_i_12__0_n_0,data_out1_carry_i_13__0_n_0,data_out1_carry_i_14_n_0}));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 data_out1_carry__0
       (.CI(data_out1_carry_n_0),
        .CI_TOP(1'b0),
        .CO({NLW_data_out1_carry__0_CO_UNCONNECTED[7:5],CO,data_out1_carry__0_n_4,data_out1_carry__0_n_5,data_out1_carry__0_n_6,data_out1_carry__0_n_7}),
        .DI({1'b0,1'b0,1'b0,1'b0,DI}),
        .O(NLW_data_out1_carry__0_O_UNCONNECTED[7:0]),
        .S({1'b0,1'b0,1'b0,Q[11],Q[11],Q[11],Q[11],Q[11]}));
  LUT2 #(
    .INIT(4'h8)) 
    data_out1_carry_i_10
       (.I0(Q[9]),
        .I1(Q[8]),
        .O(data_out1_carry_i_10_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    data_out1_carry_i_11
       (.I0(Q[7]),
        .I1(Q[6]),
        .O(data_out1_carry_i_11_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    data_out1_carry_i_12__0
       (.I0(Q[5]),
        .I1(Q[4]),
        .O(data_out1_carry_i_12__0_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    data_out1_carry_i_13__0
       (.I0(Q[3]),
        .I1(Q[2]),
        .O(data_out1_carry_i_13__0_n_0));
  LUT2 #(
    .INIT(4'h2)) 
    data_out1_carry_i_14
       (.I0(Q[1]),
        .I1(Q[0]),
        .O(data_out1_carry_i_14_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry_i_1__0
       (.I0(Q[11]),
        .O(data_out1_carry_i_1__0_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry_i_2__0
       (.I0(Q[11]),
        .O(data_out1_carry_i_2__0_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    data_out1_carry_i_3
       (.I0(Q[11]),
        .I1(Q[10]),
        .O(data_out1_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    data_out1_carry_i_4
       (.I0(Q[8]),
        .I1(Q[9]),
        .O(data_out1_carry_i_4_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    data_out1_carry_i_5__0
       (.I0(Q[6]),
        .I1(Q[7]),
        .O(data_out1_carry_i_5__0_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    data_out1_carry_i_6
       (.I0(Q[4]),
        .I1(Q[5]),
        .O(data_out1_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h7)) 
    data_out1_carry_i_7
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(data_out1_carry_i_7_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    data_out1_carry_i_8
       (.I0(Q[1]),
        .O(data_out1_carry_i_8_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    data_out1_carry_i_9
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(data_out1_carry_i_9_n_0));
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
