// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
// Date        : Sat Dec 19 15:25:34 2026
// Host        : LAPTOP-917SGAVI running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/bai_tap/TK_HTN/lab8_IP/mul32_ip/mul32_ip.gen/sources_1/bd/design_1/ip/design_1_mul32_ip_0_0/design_1_mul32_ip_0_0_sim_netlist.v
// Design      : design_1_mul32_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_mul32_ip_0_0,mul32_ip_v1_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "mul32_ip_v1_0,Vivado 2022.2" *) 
(* NotValidForBitStream *)
module design_1_mul32_ip_0_0
   (s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready,
    s00_axi_aclk,
    s00_axi_aresetn);
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 8, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_aclk_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_aclk_0, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;

  wire \<const0> ;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awready;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;

  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_1_mul32_ip_0_0_mul32_ip_v1_0 U0
       (.S_AXI_ARREADY(s00_axi_arready),
        .S_AXI_AWREADY(s00_axi_awready),
        .S_AXI_WREADY(s00_axi_wready),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "mul32_core" *) 
module design_1_mul32_ip_0_0_mul32_core
   (SR,
    D,
    Q,
    s00_axi_aclk,
    s00_axi_aresetn,
    \mplier_reg[31]_0 ,
    \mcand_reg[31]_0 ,
    sel0,
    \axi_rdata_reg[31] ,
    \axi_rdata_reg[31]_0 );
  output [0:0]SR;
  output [31:0]D;
  input [31:0]Q;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input [31:0]\mplier_reg[31]_0 ;
  input [31:0]\mcand_reg[31]_0 ;
  input [2:0]sel0;
  input [31:0]\axi_rdata_reg[31] ;
  input [31:0]\axi_rdata_reg[31]_0 ;

  wire [31:0]D;
  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[0] ;
  wire [31:0]Q;
  wire [0:0]SR;
  wire [63:0]acc;
  wire acc0_carry__0_i_1_n_0;
  wire acc0_carry__0_i_2_n_0;
  wire acc0_carry__0_i_3_n_0;
  wire acc0_carry__0_i_4_n_0;
  wire acc0_carry__0_n_0;
  wire acc0_carry__0_n_1;
  wire acc0_carry__0_n_2;
  wire acc0_carry__0_n_3;
  wire acc0_carry__10_i_1_n_0;
  wire acc0_carry__10_i_2_n_0;
  wire acc0_carry__10_i_3_n_0;
  wire acc0_carry__10_i_4_n_0;
  wire acc0_carry__10_n_0;
  wire acc0_carry__10_n_1;
  wire acc0_carry__10_n_2;
  wire acc0_carry__10_n_3;
  wire acc0_carry__11_i_1_n_0;
  wire acc0_carry__11_i_2_n_0;
  wire acc0_carry__11_i_3_n_0;
  wire acc0_carry__11_i_4_n_0;
  wire acc0_carry__11_n_0;
  wire acc0_carry__11_n_1;
  wire acc0_carry__11_n_2;
  wire acc0_carry__11_n_3;
  wire acc0_carry__12_i_1_n_0;
  wire acc0_carry__12_i_2_n_0;
  wire acc0_carry__12_i_3_n_0;
  wire acc0_carry__12_i_4_n_0;
  wire acc0_carry__12_n_0;
  wire acc0_carry__12_n_1;
  wire acc0_carry__12_n_2;
  wire acc0_carry__12_n_3;
  wire acc0_carry__13_i_1_n_0;
  wire acc0_carry__13_i_2_n_0;
  wire acc0_carry__13_i_3_n_0;
  wire acc0_carry__13_i_4_n_0;
  wire acc0_carry__13_n_0;
  wire acc0_carry__13_n_1;
  wire acc0_carry__13_n_2;
  wire acc0_carry__13_n_3;
  wire acc0_carry__14_i_1_n_0;
  wire acc0_carry__14_i_2_n_0;
  wire acc0_carry__14_i_3_n_0;
  wire acc0_carry__14_i_4_n_0;
  wire acc0_carry__14_n_1;
  wire acc0_carry__14_n_2;
  wire acc0_carry__14_n_3;
  wire acc0_carry__1_i_1_n_0;
  wire acc0_carry__1_i_2_n_0;
  wire acc0_carry__1_i_3_n_0;
  wire acc0_carry__1_i_4_n_0;
  wire acc0_carry__1_n_0;
  wire acc0_carry__1_n_1;
  wire acc0_carry__1_n_2;
  wire acc0_carry__1_n_3;
  wire acc0_carry__2_i_1_n_0;
  wire acc0_carry__2_i_2_n_0;
  wire acc0_carry__2_i_3_n_0;
  wire acc0_carry__2_i_4_n_0;
  wire acc0_carry__2_n_0;
  wire acc0_carry__2_n_1;
  wire acc0_carry__2_n_2;
  wire acc0_carry__2_n_3;
  wire acc0_carry__3_i_1_n_0;
  wire acc0_carry__3_i_2_n_0;
  wire acc0_carry__3_i_3_n_0;
  wire acc0_carry__3_i_4_n_0;
  wire acc0_carry__3_n_0;
  wire acc0_carry__3_n_1;
  wire acc0_carry__3_n_2;
  wire acc0_carry__3_n_3;
  wire acc0_carry__4_i_1_n_0;
  wire acc0_carry__4_i_2_n_0;
  wire acc0_carry__4_i_3_n_0;
  wire acc0_carry__4_i_4_n_0;
  wire acc0_carry__4_n_0;
  wire acc0_carry__4_n_1;
  wire acc0_carry__4_n_2;
  wire acc0_carry__4_n_3;
  wire acc0_carry__5_i_1_n_0;
  wire acc0_carry__5_i_2_n_0;
  wire acc0_carry__5_i_3_n_0;
  wire acc0_carry__5_i_4_n_0;
  wire acc0_carry__5_n_0;
  wire acc0_carry__5_n_1;
  wire acc0_carry__5_n_2;
  wire acc0_carry__5_n_3;
  wire acc0_carry__6_i_1_n_0;
  wire acc0_carry__6_i_2_n_0;
  wire acc0_carry__6_i_3_n_0;
  wire acc0_carry__6_i_4_n_0;
  wire acc0_carry__6_n_0;
  wire acc0_carry__6_n_1;
  wire acc0_carry__6_n_2;
  wire acc0_carry__6_n_3;
  wire acc0_carry__7_i_1_n_0;
  wire acc0_carry__7_i_2_n_0;
  wire acc0_carry__7_i_3_n_0;
  wire acc0_carry__7_i_4_n_0;
  wire acc0_carry__7_n_0;
  wire acc0_carry__7_n_1;
  wire acc0_carry__7_n_2;
  wire acc0_carry__7_n_3;
  wire acc0_carry__8_i_1_n_0;
  wire acc0_carry__8_i_2_n_0;
  wire acc0_carry__8_i_3_n_0;
  wire acc0_carry__8_i_4_n_0;
  wire acc0_carry__8_n_0;
  wire acc0_carry__8_n_1;
  wire acc0_carry__8_n_2;
  wire acc0_carry__8_n_3;
  wire acc0_carry__9_i_1_n_0;
  wire acc0_carry__9_i_2_n_0;
  wire acc0_carry__9_i_3_n_0;
  wire acc0_carry__9_i_4_n_0;
  wire acc0_carry__9_n_0;
  wire acc0_carry__9_n_1;
  wire acc0_carry__9_n_2;
  wire acc0_carry__9_n_3;
  wire acc0_carry_i_1_n_0;
  wire acc0_carry_i_2_n_0;
  wire acc0_carry_i_3_n_0;
  wire acc0_carry_i_4_n_0;
  wire acc0_carry_n_0;
  wire acc0_carry_n_1;
  wire acc0_carry_n_2;
  wire acc0_carry_n_3;
  wire \acc[63]_i_1_n_0 ;
  wire \acc_reg_n_0_[0] ;
  wire \acc_reg_n_0_[10] ;
  wire \acc_reg_n_0_[11] ;
  wire \acc_reg_n_0_[12] ;
  wire \acc_reg_n_0_[13] ;
  wire \acc_reg_n_0_[14] ;
  wire \acc_reg_n_0_[15] ;
  wire \acc_reg_n_0_[16] ;
  wire \acc_reg_n_0_[17] ;
  wire \acc_reg_n_0_[18] ;
  wire \acc_reg_n_0_[19] ;
  wire \acc_reg_n_0_[1] ;
  wire \acc_reg_n_0_[20] ;
  wire \acc_reg_n_0_[21] ;
  wire \acc_reg_n_0_[22] ;
  wire \acc_reg_n_0_[23] ;
  wire \acc_reg_n_0_[24] ;
  wire \acc_reg_n_0_[25] ;
  wire \acc_reg_n_0_[26] ;
  wire \acc_reg_n_0_[27] ;
  wire \acc_reg_n_0_[28] ;
  wire \acc_reg_n_0_[29] ;
  wire \acc_reg_n_0_[2] ;
  wire \acc_reg_n_0_[30] ;
  wire \acc_reg_n_0_[31] ;
  wire \acc_reg_n_0_[3] ;
  wire \acc_reg_n_0_[4] ;
  wire \acc_reg_n_0_[5] ;
  wire \acc_reg_n_0_[6] ;
  wire \acc_reg_n_0_[7] ;
  wire \acc_reg_n_0_[8] ;
  wire \acc_reg_n_0_[9] ;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[10]_i_3_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[11]_i_3_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[12]_i_3_n_0 ;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[13]_i_3_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[14]_i_3_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[15]_i_3_n_0 ;
  wire \axi_rdata[16]_i_2_n_0 ;
  wire \axi_rdata[16]_i_3_n_0 ;
  wire \axi_rdata[17]_i_2_n_0 ;
  wire \axi_rdata[17]_i_3_n_0 ;
  wire \axi_rdata[18]_i_2_n_0 ;
  wire \axi_rdata[18]_i_3_n_0 ;
  wire \axi_rdata[19]_i_2_n_0 ;
  wire \axi_rdata[19]_i_3_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[20]_i_2_n_0 ;
  wire \axi_rdata[20]_i_3_n_0 ;
  wire \axi_rdata[21]_i_2_n_0 ;
  wire \axi_rdata[21]_i_3_n_0 ;
  wire \axi_rdata[22]_i_2_n_0 ;
  wire \axi_rdata[22]_i_3_n_0 ;
  wire \axi_rdata[23]_i_2_n_0 ;
  wire \axi_rdata[23]_i_3_n_0 ;
  wire \axi_rdata[24]_i_2_n_0 ;
  wire \axi_rdata[24]_i_3_n_0 ;
  wire \axi_rdata[25]_i_2_n_0 ;
  wire \axi_rdata[25]_i_3_n_0 ;
  wire \axi_rdata[26]_i_2_n_0 ;
  wire \axi_rdata[26]_i_3_n_0 ;
  wire \axi_rdata[27]_i_2_n_0 ;
  wire \axi_rdata[27]_i_3_n_0 ;
  wire \axi_rdata[28]_i_2_n_0 ;
  wire \axi_rdata[28]_i_3_n_0 ;
  wire \axi_rdata[29]_i_2_n_0 ;
  wire \axi_rdata[29]_i_3_n_0 ;
  wire \axi_rdata[2]_i_2_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire \axi_rdata[30]_i_3_n_0 ;
  wire \axi_rdata[31]_i_3_n_0 ;
  wire \axi_rdata[31]_i_4_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[3]_i_3_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[4]_i_3_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[5]_i_3_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[6]_i_3_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire \axi_rdata[7]_i_3_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[8]_i_3_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata[9]_i_3_n_0 ;
  wire [31:0]\axi_rdata_reg[31] ;
  wire [31:0]\axi_rdata_reg[31]_0 ;
  wire [5:1]count;
  wire \count[0]_i_1_n_0 ;
  wire \count[5]_i_1_n_0 ;
  wire \count[5]_i_3_n_0 ;
  wire \count[5]_i_4_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire [31:0]data4;
  wire [0:0]data5;
  wire done_reg;
  wire done_reg_i_1_n_0;
  wire [63:0]in12;
  wire [63:1]in9;
  wire [63:0]mcand;
  wire [31:0]\mcand_reg[31]_0 ;
  wire \mcand_reg_n_0_[63] ;
  wire [31:1]mplier;
  wire \mplier[31]_i_1_n_0 ;
  wire [31:0]mplier_0;
  wire [31:0]\mplier_reg[31]_0 ;
  wire \mplier_reg_n_0_[0] ;
  wire [1:1]p_1_in_0;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [2:0]sel0;
  wire start_d;
  wire [3:3]NLW_acc0_carry__14_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'h7000FFFF70007070)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state[2]_i_2_n_0 ),
        .I1(p_1_in_0),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_d),
        .I4(Q[0]),
        .I5(done_reg),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC4F4F0F0C4F4C4C4)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state[2]_i_2_n_0 ),
        .I1(p_1_in_0),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_d),
        .I4(Q[0]),
        .I5(done_reg),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFCFCCCC88C88888)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state[2]_i_2_n_0 ),
        .I1(p_1_in_0),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(start_d),
        .I4(Q[0]),
        .I5(done_reg),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2000000000000000)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(\count_reg_n_0_[4] ),
        .I1(\count_reg_n_0_[5] ),
        .I2(\count_reg_n_0_[1] ),
        .I3(\count_reg_n_0_[0] ),
        .I4(\count_reg_n_0_[3] ),
        .I5(\count_reg_n_0_[2] ),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  (* FSM_ENCODED_STATES = "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[0] ),
        .S(SR));
  (* FSM_ENCODED_STATES = "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(p_1_in_0),
        .R(SR));
  (* FSM_ENCODED_STATES = "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(done_reg),
        .R(SR));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry
       (.CI(1'b0),
        .CO({acc0_carry_n_0,acc0_carry_n_1,acc0_carry_n_2,acc0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[3] ,\acc_reg_n_0_[2] ,\acc_reg_n_0_[1] ,\acc_reg_n_0_[0] }),
        .O(in12[3:0]),
        .S({acc0_carry_i_1_n_0,acc0_carry_i_2_n_0,acc0_carry_i_3_n_0,acc0_carry_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__0
       (.CI(acc0_carry_n_0),
        .CO({acc0_carry__0_n_0,acc0_carry__0_n_1,acc0_carry__0_n_2,acc0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[7] ,\acc_reg_n_0_[6] ,\acc_reg_n_0_[5] ,\acc_reg_n_0_[4] }),
        .O(in12[7:4]),
        .S({acc0_carry__0_i_1_n_0,acc0_carry__0_i_2_n_0,acc0_carry__0_i_3_n_0,acc0_carry__0_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__0_i_1
       (.I0(\acc_reg_n_0_[7] ),
        .I1(in9[8]),
        .O(acc0_carry__0_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__0_i_2
       (.I0(\acc_reg_n_0_[6] ),
        .I1(in9[7]),
        .O(acc0_carry__0_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__0_i_3
       (.I0(\acc_reg_n_0_[5] ),
        .I1(in9[6]),
        .O(acc0_carry__0_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__0_i_4
       (.I0(\acc_reg_n_0_[4] ),
        .I1(in9[5]),
        .O(acc0_carry__0_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__1
       (.CI(acc0_carry__0_n_0),
        .CO({acc0_carry__1_n_0,acc0_carry__1_n_1,acc0_carry__1_n_2,acc0_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[11] ,\acc_reg_n_0_[10] ,\acc_reg_n_0_[9] ,\acc_reg_n_0_[8] }),
        .O(in12[11:8]),
        .S({acc0_carry__1_i_1_n_0,acc0_carry__1_i_2_n_0,acc0_carry__1_i_3_n_0,acc0_carry__1_i_4_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__10
       (.CI(acc0_carry__9_n_0),
        .CO({acc0_carry__10_n_0,acc0_carry__10_n_1,acc0_carry__10_n_2,acc0_carry__10_n_3}),
        .CYINIT(1'b0),
        .DI(data4[15:12]),
        .O(in12[47:44]),
        .S({acc0_carry__10_i_1_n_0,acc0_carry__10_i_2_n_0,acc0_carry__10_i_3_n_0,acc0_carry__10_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__10_i_1
       (.I0(data4[15]),
        .I1(in9[48]),
        .O(acc0_carry__10_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__10_i_2
       (.I0(data4[14]),
        .I1(in9[47]),
        .O(acc0_carry__10_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__10_i_3
       (.I0(data4[13]),
        .I1(in9[46]),
        .O(acc0_carry__10_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__10_i_4
       (.I0(data4[12]),
        .I1(in9[45]),
        .O(acc0_carry__10_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__11
       (.CI(acc0_carry__10_n_0),
        .CO({acc0_carry__11_n_0,acc0_carry__11_n_1,acc0_carry__11_n_2,acc0_carry__11_n_3}),
        .CYINIT(1'b0),
        .DI(data4[19:16]),
        .O(in12[51:48]),
        .S({acc0_carry__11_i_1_n_0,acc0_carry__11_i_2_n_0,acc0_carry__11_i_3_n_0,acc0_carry__11_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__11_i_1
       (.I0(data4[19]),
        .I1(in9[52]),
        .O(acc0_carry__11_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__11_i_2
       (.I0(data4[18]),
        .I1(in9[51]),
        .O(acc0_carry__11_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__11_i_3
       (.I0(data4[17]),
        .I1(in9[50]),
        .O(acc0_carry__11_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__11_i_4
       (.I0(data4[16]),
        .I1(in9[49]),
        .O(acc0_carry__11_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__12
       (.CI(acc0_carry__11_n_0),
        .CO({acc0_carry__12_n_0,acc0_carry__12_n_1,acc0_carry__12_n_2,acc0_carry__12_n_3}),
        .CYINIT(1'b0),
        .DI(data4[23:20]),
        .O(in12[55:52]),
        .S({acc0_carry__12_i_1_n_0,acc0_carry__12_i_2_n_0,acc0_carry__12_i_3_n_0,acc0_carry__12_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__12_i_1
       (.I0(data4[23]),
        .I1(in9[56]),
        .O(acc0_carry__12_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__12_i_2
       (.I0(data4[22]),
        .I1(in9[55]),
        .O(acc0_carry__12_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__12_i_3
       (.I0(data4[21]),
        .I1(in9[54]),
        .O(acc0_carry__12_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__12_i_4
       (.I0(data4[20]),
        .I1(in9[53]),
        .O(acc0_carry__12_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__13
       (.CI(acc0_carry__12_n_0),
        .CO({acc0_carry__13_n_0,acc0_carry__13_n_1,acc0_carry__13_n_2,acc0_carry__13_n_3}),
        .CYINIT(1'b0),
        .DI(data4[27:24]),
        .O(in12[59:56]),
        .S({acc0_carry__13_i_1_n_0,acc0_carry__13_i_2_n_0,acc0_carry__13_i_3_n_0,acc0_carry__13_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__13_i_1
       (.I0(data4[27]),
        .I1(in9[60]),
        .O(acc0_carry__13_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__13_i_2
       (.I0(data4[26]),
        .I1(in9[59]),
        .O(acc0_carry__13_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__13_i_3
       (.I0(data4[25]),
        .I1(in9[58]),
        .O(acc0_carry__13_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__13_i_4
       (.I0(data4[24]),
        .I1(in9[57]),
        .O(acc0_carry__13_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__14
       (.CI(acc0_carry__13_n_0),
        .CO({NLW_acc0_carry__14_CO_UNCONNECTED[3],acc0_carry__14_n_1,acc0_carry__14_n_2,acc0_carry__14_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,data4[30:28]}),
        .O(in12[63:60]),
        .S({acc0_carry__14_i_1_n_0,acc0_carry__14_i_2_n_0,acc0_carry__14_i_3_n_0,acc0_carry__14_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__14_i_1
       (.I0(data4[31]),
        .I1(\mcand_reg_n_0_[63] ),
        .O(acc0_carry__14_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__14_i_2
       (.I0(data4[30]),
        .I1(in9[63]),
        .O(acc0_carry__14_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__14_i_3
       (.I0(data4[29]),
        .I1(in9[62]),
        .O(acc0_carry__14_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__14_i_4
       (.I0(data4[28]),
        .I1(in9[61]),
        .O(acc0_carry__14_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__1_i_1
       (.I0(\acc_reg_n_0_[11] ),
        .I1(in9[12]),
        .O(acc0_carry__1_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__1_i_2
       (.I0(\acc_reg_n_0_[10] ),
        .I1(in9[11]),
        .O(acc0_carry__1_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__1_i_3
       (.I0(\acc_reg_n_0_[9] ),
        .I1(in9[10]),
        .O(acc0_carry__1_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__1_i_4
       (.I0(\acc_reg_n_0_[8] ),
        .I1(in9[9]),
        .O(acc0_carry__1_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__2
       (.CI(acc0_carry__1_n_0),
        .CO({acc0_carry__2_n_0,acc0_carry__2_n_1,acc0_carry__2_n_2,acc0_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[15] ,\acc_reg_n_0_[14] ,\acc_reg_n_0_[13] ,\acc_reg_n_0_[12] }),
        .O(in12[15:12]),
        .S({acc0_carry__2_i_1_n_0,acc0_carry__2_i_2_n_0,acc0_carry__2_i_3_n_0,acc0_carry__2_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__2_i_1
       (.I0(\acc_reg_n_0_[15] ),
        .I1(in9[16]),
        .O(acc0_carry__2_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__2_i_2
       (.I0(\acc_reg_n_0_[14] ),
        .I1(in9[15]),
        .O(acc0_carry__2_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__2_i_3
       (.I0(\acc_reg_n_0_[13] ),
        .I1(in9[14]),
        .O(acc0_carry__2_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__2_i_4
       (.I0(\acc_reg_n_0_[12] ),
        .I1(in9[13]),
        .O(acc0_carry__2_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__3
       (.CI(acc0_carry__2_n_0),
        .CO({acc0_carry__3_n_0,acc0_carry__3_n_1,acc0_carry__3_n_2,acc0_carry__3_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[19] ,\acc_reg_n_0_[18] ,\acc_reg_n_0_[17] ,\acc_reg_n_0_[16] }),
        .O(in12[19:16]),
        .S({acc0_carry__3_i_1_n_0,acc0_carry__3_i_2_n_0,acc0_carry__3_i_3_n_0,acc0_carry__3_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__3_i_1
       (.I0(\acc_reg_n_0_[19] ),
        .I1(in9[20]),
        .O(acc0_carry__3_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__3_i_2
       (.I0(\acc_reg_n_0_[18] ),
        .I1(in9[19]),
        .O(acc0_carry__3_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__3_i_3
       (.I0(\acc_reg_n_0_[17] ),
        .I1(in9[18]),
        .O(acc0_carry__3_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__3_i_4
       (.I0(\acc_reg_n_0_[16] ),
        .I1(in9[17]),
        .O(acc0_carry__3_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__4
       (.CI(acc0_carry__3_n_0),
        .CO({acc0_carry__4_n_0,acc0_carry__4_n_1,acc0_carry__4_n_2,acc0_carry__4_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[23] ,\acc_reg_n_0_[22] ,\acc_reg_n_0_[21] ,\acc_reg_n_0_[20] }),
        .O(in12[23:20]),
        .S({acc0_carry__4_i_1_n_0,acc0_carry__4_i_2_n_0,acc0_carry__4_i_3_n_0,acc0_carry__4_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__4_i_1
       (.I0(\acc_reg_n_0_[23] ),
        .I1(in9[24]),
        .O(acc0_carry__4_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__4_i_2
       (.I0(\acc_reg_n_0_[22] ),
        .I1(in9[23]),
        .O(acc0_carry__4_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__4_i_3
       (.I0(\acc_reg_n_0_[21] ),
        .I1(in9[22]),
        .O(acc0_carry__4_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__4_i_4
       (.I0(\acc_reg_n_0_[20] ),
        .I1(in9[21]),
        .O(acc0_carry__4_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__5
       (.CI(acc0_carry__4_n_0),
        .CO({acc0_carry__5_n_0,acc0_carry__5_n_1,acc0_carry__5_n_2,acc0_carry__5_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[27] ,\acc_reg_n_0_[26] ,\acc_reg_n_0_[25] ,\acc_reg_n_0_[24] }),
        .O(in12[27:24]),
        .S({acc0_carry__5_i_1_n_0,acc0_carry__5_i_2_n_0,acc0_carry__5_i_3_n_0,acc0_carry__5_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__5_i_1
       (.I0(\acc_reg_n_0_[27] ),
        .I1(in9[28]),
        .O(acc0_carry__5_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__5_i_2
       (.I0(\acc_reg_n_0_[26] ),
        .I1(in9[27]),
        .O(acc0_carry__5_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__5_i_3
       (.I0(\acc_reg_n_0_[25] ),
        .I1(in9[26]),
        .O(acc0_carry__5_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__5_i_4
       (.I0(\acc_reg_n_0_[24] ),
        .I1(in9[25]),
        .O(acc0_carry__5_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__6
       (.CI(acc0_carry__5_n_0),
        .CO({acc0_carry__6_n_0,acc0_carry__6_n_1,acc0_carry__6_n_2,acc0_carry__6_n_3}),
        .CYINIT(1'b0),
        .DI({\acc_reg_n_0_[31] ,\acc_reg_n_0_[30] ,\acc_reg_n_0_[29] ,\acc_reg_n_0_[28] }),
        .O(in12[31:28]),
        .S({acc0_carry__6_i_1_n_0,acc0_carry__6_i_2_n_0,acc0_carry__6_i_3_n_0,acc0_carry__6_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__6_i_1
       (.I0(\acc_reg_n_0_[31] ),
        .I1(in9[32]),
        .O(acc0_carry__6_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__6_i_2
       (.I0(\acc_reg_n_0_[30] ),
        .I1(in9[31]),
        .O(acc0_carry__6_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__6_i_3
       (.I0(\acc_reg_n_0_[29] ),
        .I1(in9[30]),
        .O(acc0_carry__6_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__6_i_4
       (.I0(\acc_reg_n_0_[28] ),
        .I1(in9[29]),
        .O(acc0_carry__6_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__7
       (.CI(acc0_carry__6_n_0),
        .CO({acc0_carry__7_n_0,acc0_carry__7_n_1,acc0_carry__7_n_2,acc0_carry__7_n_3}),
        .CYINIT(1'b0),
        .DI(data4[3:0]),
        .O(in12[35:32]),
        .S({acc0_carry__7_i_1_n_0,acc0_carry__7_i_2_n_0,acc0_carry__7_i_3_n_0,acc0_carry__7_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__7_i_1
       (.I0(data4[3]),
        .I1(in9[36]),
        .O(acc0_carry__7_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__7_i_2
       (.I0(data4[2]),
        .I1(in9[35]),
        .O(acc0_carry__7_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__7_i_3
       (.I0(data4[1]),
        .I1(in9[34]),
        .O(acc0_carry__7_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__7_i_4
       (.I0(data4[0]),
        .I1(in9[33]),
        .O(acc0_carry__7_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__8
       (.CI(acc0_carry__7_n_0),
        .CO({acc0_carry__8_n_0,acc0_carry__8_n_1,acc0_carry__8_n_2,acc0_carry__8_n_3}),
        .CYINIT(1'b0),
        .DI(data4[7:4]),
        .O(in12[39:36]),
        .S({acc0_carry__8_i_1_n_0,acc0_carry__8_i_2_n_0,acc0_carry__8_i_3_n_0,acc0_carry__8_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__8_i_1
       (.I0(data4[7]),
        .I1(in9[40]),
        .O(acc0_carry__8_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__8_i_2
       (.I0(data4[6]),
        .I1(in9[39]),
        .O(acc0_carry__8_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__8_i_3
       (.I0(data4[5]),
        .I1(in9[38]),
        .O(acc0_carry__8_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__8_i_4
       (.I0(data4[4]),
        .I1(in9[37]),
        .O(acc0_carry__8_i_4_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 acc0_carry__9
       (.CI(acc0_carry__8_n_0),
        .CO({acc0_carry__9_n_0,acc0_carry__9_n_1,acc0_carry__9_n_2,acc0_carry__9_n_3}),
        .CYINIT(1'b0),
        .DI(data4[11:8]),
        .O(in12[43:40]),
        .S({acc0_carry__9_i_1_n_0,acc0_carry__9_i_2_n_0,acc0_carry__9_i_3_n_0,acc0_carry__9_i_4_n_0}));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__9_i_1
       (.I0(data4[11]),
        .I1(in9[44]),
        .O(acc0_carry__9_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__9_i_2
       (.I0(data4[10]),
        .I1(in9[43]),
        .O(acc0_carry__9_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__9_i_3
       (.I0(data4[9]),
        .I1(in9[42]),
        .O(acc0_carry__9_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry__9_i_4
       (.I0(data4[8]),
        .I1(in9[41]),
        .O(acc0_carry__9_i_4_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry_i_1
       (.I0(\acc_reg_n_0_[3] ),
        .I1(in9[4]),
        .O(acc0_carry_i_1_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry_i_2
       (.I0(\acc_reg_n_0_[2] ),
        .I1(in9[3]),
        .O(acc0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry_i_3
       (.I0(\acc_reg_n_0_[1] ),
        .I1(in9[2]),
        .O(acc0_carry_i_3_n_0));
  LUT2 #(
    .INIT(4'h6)) 
    acc0_carry_i_4
       (.I0(\acc_reg_n_0_[0] ),
        .I1(in9[1]),
        .O(acc0_carry_i_4_n_0));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[0]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[0]),
        .O(acc[0]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[10]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[10]),
        .O(acc[10]));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[11]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[11]),
        .O(acc[11]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[12]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[12]),
        .O(acc[12]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[13]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[13]),
        .O(acc[13]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[14]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[14]),
        .O(acc[14]));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[15]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[15]),
        .O(acc[15]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[16]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[16]),
        .O(acc[16]));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[17]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[17]),
        .O(acc[17]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[18]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[18]),
        .O(acc[18]));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[19]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[19]),
        .O(acc[19]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[1]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[1]),
        .O(acc[1]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[20]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[20]),
        .O(acc[20]));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[21]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[21]),
        .O(acc[21]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[22]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[22]),
        .O(acc[22]));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[23]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[23]),
        .O(acc[23]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[24]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[24]),
        .O(acc[24]));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[25]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[25]),
        .O(acc[25]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[26]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[26]),
        .O(acc[26]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[27]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[27]),
        .O(acc[27]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[28]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[28]),
        .O(acc[28]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[29]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[29]),
        .O(acc[29]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[2]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[2]),
        .O(acc[2]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[30]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[30]),
        .O(acc[30]));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[31]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[31]),
        .O(acc[31]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[32]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[32]),
        .O(acc[32]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[33]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[33]),
        .O(acc[33]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[34]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[34]),
        .O(acc[34]));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[35]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[35]),
        .O(acc[35]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[36]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[36]),
        .O(acc[36]));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[37]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[37]),
        .O(acc[37]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[38]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[38]),
        .O(acc[38]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[39]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[39]),
        .O(acc[39]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[3]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[3]),
        .O(acc[3]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[40]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[40]),
        .O(acc[40]));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[41]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[41]),
        .O(acc[41]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[42]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[42]),
        .O(acc[42]));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[43]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[43]),
        .O(acc[43]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[44]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[44]),
        .O(acc[44]));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[45]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[45]),
        .O(acc[45]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[46]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[46]),
        .O(acc[46]));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[47]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[47]),
        .O(acc[47]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[48]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[48]),
        .O(acc[48]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[49]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[49]),
        .O(acc[49]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[4]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[4]),
        .O(acc[4]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[50]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[50]),
        .O(acc[50]));
  (* SOFT_HLUTNM = "soft_lutpair61" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[51]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[51]),
        .O(acc[51]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[52]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[52]),
        .O(acc[52]));
  (* SOFT_HLUTNM = "soft_lutpair62" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[53]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[53]),
        .O(acc[53]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[54]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[54]),
        .O(acc[54]));
  (* SOFT_HLUTNM = "soft_lutpair63" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[55]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[55]),
        .O(acc[55]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[56]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[56]),
        .O(acc[56]));
  (* SOFT_HLUTNM = "soft_lutpair64" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[57]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[57]),
        .O(acc[57]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[58]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[58]),
        .O(acc[58]));
  (* SOFT_HLUTNM = "soft_lutpair65" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[59]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[59]),
        .O(acc[59]));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[5]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[5]),
        .O(acc[5]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[60]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[60]),
        .O(acc[60]));
  (* SOFT_HLUTNM = "soft_lutpair66" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[61]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[61]),
        .O(acc[61]));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[62]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[62]),
        .O(acc[62]));
  LUT5 #(
    .INIT(32'hFF202020)) 
    \acc[63]_i_1 
       (.I0(Q[0]),
        .I1(start_d),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\mplier_reg_n_0_[0] ),
        .I4(p_1_in_0),
        .O(\acc[63]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair67" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[63]_i_2 
       (.I0(p_1_in_0),
        .I1(in12[63]),
        .O(acc[63]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[6]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[6]),
        .O(acc[6]));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[7]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[7]),
        .O(acc[7]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[8]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[8]),
        .O(acc[8]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \acc[9]_i_1 
       (.I0(p_1_in_0),
        .I1(in12[9]),
        .O(acc[9]));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[0]),
        .Q(\acc_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[10]),
        .Q(\acc_reg_n_0_[10] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[11]),
        .Q(\acc_reg_n_0_[11] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[12]),
        .Q(\acc_reg_n_0_[12] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[13]),
        .Q(\acc_reg_n_0_[13] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[14]),
        .Q(\acc_reg_n_0_[14] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[15]),
        .Q(\acc_reg_n_0_[15] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[16]),
        .Q(\acc_reg_n_0_[16] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[17]),
        .Q(\acc_reg_n_0_[17] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[18]),
        .Q(\acc_reg_n_0_[18] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[19]),
        .Q(\acc_reg_n_0_[19] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[1]),
        .Q(\acc_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[20]),
        .Q(\acc_reg_n_0_[20] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[21]),
        .Q(\acc_reg_n_0_[21] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[22]),
        .Q(\acc_reg_n_0_[22] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[23]),
        .Q(\acc_reg_n_0_[23] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[24]),
        .Q(\acc_reg_n_0_[24] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[25]),
        .Q(\acc_reg_n_0_[25] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[26]),
        .Q(\acc_reg_n_0_[26] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[27]),
        .Q(\acc_reg_n_0_[27] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[28]),
        .Q(\acc_reg_n_0_[28] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[29]),
        .Q(\acc_reg_n_0_[29] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[2]),
        .Q(\acc_reg_n_0_[2] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[30]),
        .Q(\acc_reg_n_0_[30] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[31]),
        .Q(\acc_reg_n_0_[31] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[32] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[32]),
        .Q(data4[0]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[33] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[33]),
        .Q(data4[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[34] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[34]),
        .Q(data4[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[35] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[35]),
        .Q(data4[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[36] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[36]),
        .Q(data4[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[37] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[37]),
        .Q(data4[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[38] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[38]),
        .Q(data4[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[39] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[39]),
        .Q(data4[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[3]),
        .Q(\acc_reg_n_0_[3] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[40] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[40]),
        .Q(data4[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[41] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[41]),
        .Q(data4[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[42] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[42]),
        .Q(data4[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[43] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[43]),
        .Q(data4[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[44] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[44]),
        .Q(data4[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[45] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[45]),
        .Q(data4[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[46] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[46]),
        .Q(data4[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[47] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[47]),
        .Q(data4[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[48] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[48]),
        .Q(data4[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[49] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[49]),
        .Q(data4[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[4]),
        .Q(\acc_reg_n_0_[4] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[50] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[50]),
        .Q(data4[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[51] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[51]),
        .Q(data4[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[52] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[52]),
        .Q(data4[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[53] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[53]),
        .Q(data4[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[54] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[54]),
        .Q(data4[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[55] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[55]),
        .Q(data4[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[56] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[56]),
        .Q(data4[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[57] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[57]),
        .Q(data4[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[58] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[58]),
        .Q(data4[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[59] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[59]),
        .Q(data4[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[5]),
        .Q(\acc_reg_n_0_[5] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[60] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[60]),
        .Q(data4[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[61] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[61]),
        .Q(data4[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[62] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[62]),
        .Q(data4[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[63] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[63]),
        .Q(data4[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[6]),
        .Q(\acc_reg_n_0_[6] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[7]),
        .Q(\acc_reg_n_0_[7] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[8]),
        .Q(\acc_reg_n_0_[8] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \acc_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\acc[63]_i_1_n_0 ),
        .D(acc[9]),
        .Q(\acc_reg_n_0_[9] ),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(SR));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_2 
       (.I0(\acc_reg_n_0_[0] ),
        .I1(Q[0]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [0]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [0]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[0]_i_3 
       (.I0(\axi_rdata_reg[31] [0]),
        .I1(\axi_rdata_reg[31]_0 [0]),
        .I2(sel0[1]),
        .I3(data5),
        .I4(sel0[0]),
        .I5(data4[0]),
        .O(\axi_rdata[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[10]_i_2 
       (.I0(\acc_reg_n_0_[10] ),
        .I1(Q[10]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [10]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [10]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[10]_i_3 
       (.I0(\axi_rdata_reg[31] [10]),
        .I1(\axi_rdata_reg[31]_0 [10]),
        .I2(sel0[1]),
        .I3(data4[10]),
        .I4(sel0[0]),
        .O(\axi_rdata[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[11]_i_2 
       (.I0(\acc_reg_n_0_[11] ),
        .I1(Q[11]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [11]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [11]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[11]_i_3 
       (.I0(\axi_rdata_reg[31] [11]),
        .I1(\axi_rdata_reg[31]_0 [11]),
        .I2(sel0[1]),
        .I3(data4[11]),
        .I4(sel0[0]),
        .O(\axi_rdata[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[12]_i_2 
       (.I0(\acc_reg_n_0_[12] ),
        .I1(Q[12]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [12]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [12]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[12]_i_3 
       (.I0(\axi_rdata_reg[31] [12]),
        .I1(\axi_rdata_reg[31]_0 [12]),
        .I2(sel0[1]),
        .I3(data4[12]),
        .I4(sel0[0]),
        .O(\axi_rdata[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[13]_i_2 
       (.I0(\acc_reg_n_0_[13] ),
        .I1(Q[13]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [13]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [13]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[13]_i_3 
       (.I0(\axi_rdata_reg[31] [13]),
        .I1(\axi_rdata_reg[31]_0 [13]),
        .I2(sel0[1]),
        .I3(data4[13]),
        .I4(sel0[0]),
        .O(\axi_rdata[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[14]_i_2 
       (.I0(\acc_reg_n_0_[14] ),
        .I1(Q[14]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [14]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [14]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[14]_i_3 
       (.I0(\axi_rdata_reg[31] [14]),
        .I1(\axi_rdata_reg[31]_0 [14]),
        .I2(sel0[1]),
        .I3(data4[14]),
        .I4(sel0[0]),
        .O(\axi_rdata[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[15]_i_2 
       (.I0(\acc_reg_n_0_[15] ),
        .I1(Q[15]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [15]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [15]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[15]_i_3 
       (.I0(\axi_rdata_reg[31] [15]),
        .I1(\axi_rdata_reg[31]_0 [15]),
        .I2(sel0[1]),
        .I3(data4[15]),
        .I4(sel0[0]),
        .O(\axi_rdata[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[16]_i_2 
       (.I0(\acc_reg_n_0_[16] ),
        .I1(Q[16]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [16]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [16]),
        .O(\axi_rdata[16]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[16]_i_3 
       (.I0(\axi_rdata_reg[31] [16]),
        .I1(\axi_rdata_reg[31]_0 [16]),
        .I2(sel0[1]),
        .I3(data4[16]),
        .I4(sel0[0]),
        .O(\axi_rdata[16]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[17]_i_2 
       (.I0(\acc_reg_n_0_[17] ),
        .I1(Q[17]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [17]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [17]),
        .O(\axi_rdata[17]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[17]_i_3 
       (.I0(\axi_rdata_reg[31] [17]),
        .I1(\axi_rdata_reg[31]_0 [17]),
        .I2(sel0[1]),
        .I3(data4[17]),
        .I4(sel0[0]),
        .O(\axi_rdata[17]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[18]_i_2 
       (.I0(\acc_reg_n_0_[18] ),
        .I1(Q[18]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [18]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [18]),
        .O(\axi_rdata[18]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[18]_i_3 
       (.I0(\axi_rdata_reg[31] [18]),
        .I1(\axi_rdata_reg[31]_0 [18]),
        .I2(sel0[1]),
        .I3(data4[18]),
        .I4(sel0[0]),
        .O(\axi_rdata[18]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[19]_i_2 
       (.I0(\acc_reg_n_0_[19] ),
        .I1(Q[19]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [19]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [19]),
        .O(\axi_rdata[19]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[19]_i_3 
       (.I0(\axi_rdata_reg[31] [19]),
        .I1(\axi_rdata_reg[31]_0 [19]),
        .I2(sel0[1]),
        .I3(data4[19]),
        .I4(sel0[0]),
        .O(\axi_rdata[19]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_2 
       (.I0(\acc_reg_n_0_[1] ),
        .I1(Q[1]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [1]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [1]),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[1]_i_3 
       (.I0(\axi_rdata_reg[31] [1]),
        .I1(\axi_rdata_reg[31]_0 [1]),
        .I2(sel0[1]),
        .I3(p_1_in_0),
        .I4(sel0[0]),
        .I5(data4[1]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[20]_i_2 
       (.I0(\acc_reg_n_0_[20] ),
        .I1(Q[20]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [20]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [20]),
        .O(\axi_rdata[20]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[20]_i_3 
       (.I0(\axi_rdata_reg[31] [20]),
        .I1(\axi_rdata_reg[31]_0 [20]),
        .I2(sel0[1]),
        .I3(data4[20]),
        .I4(sel0[0]),
        .O(\axi_rdata[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[21]_i_2 
       (.I0(\acc_reg_n_0_[21] ),
        .I1(Q[21]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [21]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [21]),
        .O(\axi_rdata[21]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[21]_i_3 
       (.I0(\axi_rdata_reg[31] [21]),
        .I1(\axi_rdata_reg[31]_0 [21]),
        .I2(sel0[1]),
        .I3(data4[21]),
        .I4(sel0[0]),
        .O(\axi_rdata[21]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[22]_i_2 
       (.I0(\acc_reg_n_0_[22] ),
        .I1(Q[22]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [22]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [22]),
        .O(\axi_rdata[22]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[22]_i_3 
       (.I0(\axi_rdata_reg[31] [22]),
        .I1(\axi_rdata_reg[31]_0 [22]),
        .I2(sel0[1]),
        .I3(data4[22]),
        .I4(sel0[0]),
        .O(\axi_rdata[22]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[23]_i_2 
       (.I0(\acc_reg_n_0_[23] ),
        .I1(Q[23]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [23]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [23]),
        .O(\axi_rdata[23]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[23]_i_3 
       (.I0(\axi_rdata_reg[31] [23]),
        .I1(\axi_rdata_reg[31]_0 [23]),
        .I2(sel0[1]),
        .I3(data4[23]),
        .I4(sel0[0]),
        .O(\axi_rdata[23]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[24]_i_2 
       (.I0(\acc_reg_n_0_[24] ),
        .I1(Q[24]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [24]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [24]),
        .O(\axi_rdata[24]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[24]_i_3 
       (.I0(\axi_rdata_reg[31] [24]),
        .I1(\axi_rdata_reg[31]_0 [24]),
        .I2(sel0[1]),
        .I3(data4[24]),
        .I4(sel0[0]),
        .O(\axi_rdata[24]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[25]_i_2 
       (.I0(\acc_reg_n_0_[25] ),
        .I1(Q[25]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [25]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [25]),
        .O(\axi_rdata[25]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[25]_i_3 
       (.I0(\axi_rdata_reg[31] [25]),
        .I1(\axi_rdata_reg[31]_0 [25]),
        .I2(sel0[1]),
        .I3(data4[25]),
        .I4(sel0[0]),
        .O(\axi_rdata[25]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[26]_i_2 
       (.I0(\acc_reg_n_0_[26] ),
        .I1(Q[26]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [26]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [26]),
        .O(\axi_rdata[26]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[26]_i_3 
       (.I0(\axi_rdata_reg[31] [26]),
        .I1(\axi_rdata_reg[31]_0 [26]),
        .I2(sel0[1]),
        .I3(data4[26]),
        .I4(sel0[0]),
        .O(\axi_rdata[26]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[27]_i_2 
       (.I0(\acc_reg_n_0_[27] ),
        .I1(Q[27]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [27]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [27]),
        .O(\axi_rdata[27]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[27]_i_3 
       (.I0(\axi_rdata_reg[31] [27]),
        .I1(\axi_rdata_reg[31]_0 [27]),
        .I2(sel0[1]),
        .I3(data4[27]),
        .I4(sel0[0]),
        .O(\axi_rdata[27]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[28]_i_2 
       (.I0(\acc_reg_n_0_[28] ),
        .I1(Q[28]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [28]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [28]),
        .O(\axi_rdata[28]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[28]_i_3 
       (.I0(\axi_rdata_reg[31] [28]),
        .I1(\axi_rdata_reg[31]_0 [28]),
        .I2(sel0[1]),
        .I3(data4[28]),
        .I4(sel0[0]),
        .O(\axi_rdata[28]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[29]_i_2 
       (.I0(\acc_reg_n_0_[29] ),
        .I1(Q[29]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [29]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [29]),
        .O(\axi_rdata[29]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[29]_i_3 
       (.I0(\axi_rdata_reg[31] [29]),
        .I1(\axi_rdata_reg[31]_0 [29]),
        .I2(sel0[1]),
        .I3(data4[29]),
        .I4(sel0[0]),
        .O(\axi_rdata[29]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[2]_i_2 
       (.I0(\acc_reg_n_0_[2] ),
        .I1(Q[2]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [2]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [2]),
        .O(\axi_rdata[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[2]_i_3 
       (.I0(\axi_rdata_reg[31] [2]),
        .I1(\axi_rdata_reg[31]_0 [2]),
        .I2(sel0[1]),
        .I3(data4[2]),
        .I4(sel0[0]),
        .O(\axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[30]_i_2 
       (.I0(\acc_reg_n_0_[30] ),
        .I1(Q[30]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [30]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [30]),
        .O(\axi_rdata[30]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[30]_i_3 
       (.I0(\axi_rdata_reg[31] [30]),
        .I1(\axi_rdata_reg[31]_0 [30]),
        .I2(sel0[1]),
        .I3(data4[30]),
        .I4(sel0[0]),
        .O(\axi_rdata[30]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[31]_i_3 
       (.I0(\acc_reg_n_0_[31] ),
        .I1(Q[31]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [31]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [31]),
        .O(\axi_rdata[31]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[31]_i_4 
       (.I0(\axi_rdata_reg[31] [31]),
        .I1(\axi_rdata_reg[31]_0 [31]),
        .I2(sel0[1]),
        .I3(data4[31]),
        .I4(sel0[0]),
        .O(\axi_rdata[31]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_2 
       (.I0(\acc_reg_n_0_[3] ),
        .I1(Q[3]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [3]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [3]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[3]_i_3 
       (.I0(\axi_rdata_reg[31] [3]),
        .I1(\axi_rdata_reg[31]_0 [3]),
        .I2(sel0[1]),
        .I3(data4[3]),
        .I4(sel0[0]),
        .O(\axi_rdata[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[4]_i_2 
       (.I0(\acc_reg_n_0_[4] ),
        .I1(Q[4]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [4]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [4]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[4]_i_3 
       (.I0(\axi_rdata_reg[31] [4]),
        .I1(\axi_rdata_reg[31]_0 [4]),
        .I2(sel0[1]),
        .I3(data4[4]),
        .I4(sel0[0]),
        .O(\axi_rdata[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[5]_i_2 
       (.I0(\acc_reg_n_0_[5] ),
        .I1(Q[5]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [5]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [5]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[5]_i_3 
       (.I0(\axi_rdata_reg[31] [5]),
        .I1(\axi_rdata_reg[31]_0 [5]),
        .I2(sel0[1]),
        .I3(data4[5]),
        .I4(sel0[0]),
        .O(\axi_rdata[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[6]_i_2 
       (.I0(\acc_reg_n_0_[6] ),
        .I1(Q[6]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [6]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [6]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[6]_i_3 
       (.I0(\axi_rdata_reg[31] [6]),
        .I1(\axi_rdata_reg[31]_0 [6]),
        .I2(sel0[1]),
        .I3(data4[6]),
        .I4(sel0[0]),
        .O(\axi_rdata[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[7]_i_2 
       (.I0(\acc_reg_n_0_[7] ),
        .I1(Q[7]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [7]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [7]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[7]_i_3 
       (.I0(\axi_rdata_reg[31] [7]),
        .I1(\axi_rdata_reg[31]_0 [7]),
        .I2(sel0[1]),
        .I3(data4[7]),
        .I4(sel0[0]),
        .O(\axi_rdata[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[8]_i_2 
       (.I0(\acc_reg_n_0_[8] ),
        .I1(Q[8]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [8]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [8]),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[8]_i_3 
       (.I0(\axi_rdata_reg[31] [8]),
        .I1(\axi_rdata_reg[31]_0 [8]),
        .I2(sel0[1]),
        .I3(data4[8]),
        .I4(sel0[0]),
        .O(\axi_rdata[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[9]_i_2 
       (.I0(\acc_reg_n_0_[9] ),
        .I1(Q[9]),
        .I2(sel0[1]),
        .I3(\mplier_reg[31]_0 [9]),
        .I4(sel0[0]),
        .I5(\mcand_reg[31]_0 [9]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \axi_rdata[9]_i_3 
       (.I0(\axi_rdata_reg[31] [9]),
        .I1(\axi_rdata_reg[31]_0 [9]),
        .I2(sel0[1]),
        .I3(data4[9]),
        .I4(sel0[0]),
        .O(\axi_rdata[9]_i_3_n_0 ));
  MUXF7 \axi_rdata_reg[0]_i_1 
       (.I0(\axi_rdata[0]_i_2_n_0 ),
        .I1(\axi_rdata[0]_i_3_n_0 ),
        .O(D[0]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[10]_i_1 
       (.I0(\axi_rdata[10]_i_2_n_0 ),
        .I1(\axi_rdata[10]_i_3_n_0 ),
        .O(D[10]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[11]_i_1 
       (.I0(\axi_rdata[11]_i_2_n_0 ),
        .I1(\axi_rdata[11]_i_3_n_0 ),
        .O(D[11]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[12]_i_1 
       (.I0(\axi_rdata[12]_i_2_n_0 ),
        .I1(\axi_rdata[12]_i_3_n_0 ),
        .O(D[12]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[13]_i_1 
       (.I0(\axi_rdata[13]_i_2_n_0 ),
        .I1(\axi_rdata[13]_i_3_n_0 ),
        .O(D[13]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[14]_i_1 
       (.I0(\axi_rdata[14]_i_2_n_0 ),
        .I1(\axi_rdata[14]_i_3_n_0 ),
        .O(D[14]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[15]_i_1 
       (.I0(\axi_rdata[15]_i_2_n_0 ),
        .I1(\axi_rdata[15]_i_3_n_0 ),
        .O(D[15]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[16]_i_1 
       (.I0(\axi_rdata[16]_i_2_n_0 ),
        .I1(\axi_rdata[16]_i_3_n_0 ),
        .O(D[16]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[17]_i_1 
       (.I0(\axi_rdata[17]_i_2_n_0 ),
        .I1(\axi_rdata[17]_i_3_n_0 ),
        .O(D[17]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[18]_i_1 
       (.I0(\axi_rdata[18]_i_2_n_0 ),
        .I1(\axi_rdata[18]_i_3_n_0 ),
        .O(D[18]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[19]_i_1 
       (.I0(\axi_rdata[19]_i_2_n_0 ),
        .I1(\axi_rdata[19]_i_3_n_0 ),
        .O(D[19]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[1]_i_1 
       (.I0(\axi_rdata[1]_i_2_n_0 ),
        .I1(\axi_rdata[1]_i_3_n_0 ),
        .O(D[1]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[20]_i_1 
       (.I0(\axi_rdata[20]_i_2_n_0 ),
        .I1(\axi_rdata[20]_i_3_n_0 ),
        .O(D[20]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[21]_i_1 
       (.I0(\axi_rdata[21]_i_2_n_0 ),
        .I1(\axi_rdata[21]_i_3_n_0 ),
        .O(D[21]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[22]_i_1 
       (.I0(\axi_rdata[22]_i_2_n_0 ),
        .I1(\axi_rdata[22]_i_3_n_0 ),
        .O(D[22]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[23]_i_1 
       (.I0(\axi_rdata[23]_i_2_n_0 ),
        .I1(\axi_rdata[23]_i_3_n_0 ),
        .O(D[23]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[24]_i_1 
       (.I0(\axi_rdata[24]_i_2_n_0 ),
        .I1(\axi_rdata[24]_i_3_n_0 ),
        .O(D[24]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[25]_i_1 
       (.I0(\axi_rdata[25]_i_2_n_0 ),
        .I1(\axi_rdata[25]_i_3_n_0 ),
        .O(D[25]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[26]_i_1 
       (.I0(\axi_rdata[26]_i_2_n_0 ),
        .I1(\axi_rdata[26]_i_3_n_0 ),
        .O(D[26]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[27]_i_1 
       (.I0(\axi_rdata[27]_i_2_n_0 ),
        .I1(\axi_rdata[27]_i_3_n_0 ),
        .O(D[27]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[28]_i_1 
       (.I0(\axi_rdata[28]_i_2_n_0 ),
        .I1(\axi_rdata[28]_i_3_n_0 ),
        .O(D[28]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[29]_i_1 
       (.I0(\axi_rdata[29]_i_2_n_0 ),
        .I1(\axi_rdata[29]_i_3_n_0 ),
        .O(D[29]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[2]_i_1 
       (.I0(\axi_rdata[2]_i_2_n_0 ),
        .I1(\axi_rdata[2]_i_3_n_0 ),
        .O(D[2]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[30]_i_1 
       (.I0(\axi_rdata[30]_i_2_n_0 ),
        .I1(\axi_rdata[30]_i_3_n_0 ),
        .O(D[30]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[31]_i_2 
       (.I0(\axi_rdata[31]_i_3_n_0 ),
        .I1(\axi_rdata[31]_i_4_n_0 ),
        .O(D[31]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[3]_i_1 
       (.I0(\axi_rdata[3]_i_2_n_0 ),
        .I1(\axi_rdata[3]_i_3_n_0 ),
        .O(D[3]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[4]_i_1 
       (.I0(\axi_rdata[4]_i_2_n_0 ),
        .I1(\axi_rdata[4]_i_3_n_0 ),
        .O(D[4]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[5]_i_1 
       (.I0(\axi_rdata[5]_i_2_n_0 ),
        .I1(\axi_rdata[5]_i_3_n_0 ),
        .O(D[5]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[6]_i_1 
       (.I0(\axi_rdata[6]_i_2_n_0 ),
        .I1(\axi_rdata[6]_i_3_n_0 ),
        .O(D[6]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[7]_i_1 
       (.I0(\axi_rdata[7]_i_2_n_0 ),
        .I1(\axi_rdata[7]_i_3_n_0 ),
        .O(D[7]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[8]_i_1 
       (.I0(\axi_rdata[8]_i_2_n_0 ),
        .I1(\axi_rdata[8]_i_3_n_0 ),
        .O(D[8]),
        .S(sel0[2]));
  MUXF7 \axi_rdata_reg[9]_i_1 
       (.I0(\axi_rdata[9]_i_2_n_0 ),
        .I1(\axi_rdata[9]_i_3_n_0 ),
        .O(D[9]),
        .S(sel0[2]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \count[0]_i_1 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[0] ),
        .O(\count[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \count[1]_i_1 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .O(count[1]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \count[2]_i_1 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[2] ),
        .I2(\count_reg_n_0_[1] ),
        .I3(\count_reg_n_0_[0] ),
        .O(count[2]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \count[3]_i_1 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[3] ),
        .I2(\count_reg_n_0_[2] ),
        .I3(\count_reg_n_0_[0] ),
        .I4(\count_reg_n_0_[1] ),
        .O(count[3]));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \count[4]_i_1 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[4] ),
        .I2(\count_reg_n_0_[3] ),
        .I3(\count_reg_n_0_[1] ),
        .I4(\count_reg_n_0_[0] ),
        .I5(\count_reg_n_0_[2] ),
        .O(count[4]));
  LUT5 #(
    .INIT(32'hFF202020)) 
    \count[5]_i_1 
       (.I0(Q[0]),
        .I1(start_d),
        .I2(\FSM_onehot_state_reg_n_0_[0] ),
        .I3(\count[5]_i_3_n_0 ),
        .I4(p_1_in_0),
        .O(\count[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8888288888888888)) 
    \count[5]_i_2 
       (.I0(p_1_in_0),
        .I1(\count_reg_n_0_[5] ),
        .I2(\count_reg_n_0_[4] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\count[5]_i_4_n_0 ),
        .I5(\count_reg_n_0_[3] ),
        .O(count[5]));
  LUT6 #(
    .INIT(64'hFF7FFFFFFFFFFFFF)) 
    \count[5]_i_3 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[2] ),
        .I3(\count_reg_n_0_[5] ),
        .I4(\count_reg_n_0_[3] ),
        .I5(\count_reg_n_0_[4] ),
        .O(\count[5]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \count[5]_i_4 
       (.I0(\count_reg_n_0_[1] ),
        .I1(\count_reg_n_0_[0] ),
        .O(\count[5]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(\count[0]_i_1_n_0 ),
        .Q(\count_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(count[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(count[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(count[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(count[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\count[5]_i_1_n_0 ),
        .D(count[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(SR));
  LUT5 #(
    .INIT(32'hFBFFAAAA)) 
    done_reg_i_1
       (.I0(done_reg),
        .I1(Q[0]),
        .I2(start_d),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .I4(data5),
        .O(done_reg_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    done_reg_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(done_reg_i_1_n_0),
        .Q(data5),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\mcand_reg[31]_0 [0]),
        .O(mcand[0]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[10]_i_1 
       (.I0(\mcand_reg[31]_0 [10]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[10]),
        .I3(p_1_in_0),
        .O(mcand[10]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[11]_i_1 
       (.I0(\mcand_reg[31]_0 [11]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[11]),
        .I3(p_1_in_0),
        .O(mcand[11]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[12]_i_1 
       (.I0(\mcand_reg[31]_0 [12]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[12]),
        .I3(p_1_in_0),
        .O(mcand[12]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[13]_i_1 
       (.I0(\mcand_reg[31]_0 [13]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[13]),
        .I3(p_1_in_0),
        .O(mcand[13]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[14]_i_1 
       (.I0(\mcand_reg[31]_0 [14]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[14]),
        .I3(p_1_in_0),
        .O(mcand[14]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[15]_i_1 
       (.I0(\mcand_reg[31]_0 [15]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[15]),
        .I3(p_1_in_0),
        .O(mcand[15]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[16]_i_1 
       (.I0(\mcand_reg[31]_0 [16]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[16]),
        .I3(p_1_in_0),
        .O(mcand[16]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[17]_i_1 
       (.I0(\mcand_reg[31]_0 [17]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[17]),
        .I3(p_1_in_0),
        .O(mcand[17]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[18]_i_1 
       (.I0(\mcand_reg[31]_0 [18]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[18]),
        .I3(p_1_in_0),
        .O(mcand[18]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[19]_i_1 
       (.I0(\mcand_reg[31]_0 [19]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[19]),
        .I3(p_1_in_0),
        .O(mcand[19]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[1]_i_1 
       (.I0(\mcand_reg[31]_0 [1]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[1]),
        .I3(p_1_in_0),
        .O(mcand[1]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[20]_i_1 
       (.I0(\mcand_reg[31]_0 [20]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[20]),
        .I3(p_1_in_0),
        .O(mcand[20]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[21]_i_1 
       (.I0(\mcand_reg[31]_0 [21]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[21]),
        .I3(p_1_in_0),
        .O(mcand[21]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[22]_i_1 
       (.I0(\mcand_reg[31]_0 [22]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[22]),
        .I3(p_1_in_0),
        .O(mcand[22]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[23]_i_1 
       (.I0(\mcand_reg[31]_0 [23]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[23]),
        .I3(p_1_in_0),
        .O(mcand[23]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[24]_i_1 
       (.I0(\mcand_reg[31]_0 [24]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[24]),
        .I3(p_1_in_0),
        .O(mcand[24]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[25]_i_1 
       (.I0(\mcand_reg[31]_0 [25]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[25]),
        .I3(p_1_in_0),
        .O(mcand[25]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[26]_i_1 
       (.I0(\mcand_reg[31]_0 [26]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[26]),
        .I3(p_1_in_0),
        .O(mcand[26]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[27]_i_1 
       (.I0(\mcand_reg[31]_0 [27]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[27]),
        .I3(p_1_in_0),
        .O(mcand[27]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[28]_i_1 
       (.I0(\mcand_reg[31]_0 [28]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[28]),
        .I3(p_1_in_0),
        .O(mcand[28]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[29]_i_1 
       (.I0(\mcand_reg[31]_0 [29]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[29]),
        .I3(p_1_in_0),
        .O(mcand[29]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[2]_i_1 
       (.I0(\mcand_reg[31]_0 [2]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[2]),
        .I3(p_1_in_0),
        .O(mcand[2]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[30]_i_1 
       (.I0(\mcand_reg[31]_0 [30]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[30]),
        .I3(p_1_in_0),
        .O(mcand[30]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[31]_i_1 
       (.I0(\mcand_reg[31]_0 [31]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[31]),
        .I3(p_1_in_0),
        .O(mcand[31]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[32]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[32]),
        .O(mcand[32]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[33]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[33]),
        .O(mcand[33]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[34]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[34]),
        .O(mcand[34]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[35]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[35]),
        .O(mcand[35]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[36]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[36]),
        .O(mcand[36]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[37]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[37]),
        .O(mcand[37]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[38]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[38]),
        .O(mcand[38]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[39]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[39]),
        .O(mcand[39]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[3]_i_1 
       (.I0(\mcand_reg[31]_0 [3]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[3]),
        .I3(p_1_in_0),
        .O(mcand[3]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[40]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[40]),
        .O(mcand[40]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[41]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[41]),
        .O(mcand[41]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[42]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[42]),
        .O(mcand[42]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[43]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[43]),
        .O(mcand[43]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[44]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[44]),
        .O(mcand[44]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[45]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[45]),
        .O(mcand[45]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[46]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[46]),
        .O(mcand[46]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[47]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[47]),
        .O(mcand[47]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[48]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[48]),
        .O(mcand[48]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[49]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[49]),
        .O(mcand[49]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[4]_i_1 
       (.I0(\mcand_reg[31]_0 [4]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[4]),
        .I3(p_1_in_0),
        .O(mcand[4]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[50]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[50]),
        .O(mcand[50]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[51]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[51]),
        .O(mcand[51]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[52]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[52]),
        .O(mcand[52]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[53]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[53]),
        .O(mcand[53]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[54]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[54]),
        .O(mcand[54]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[55]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[55]),
        .O(mcand[55]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[56]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[56]),
        .O(mcand[56]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[57]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[57]),
        .O(mcand[57]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[58]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[58]),
        .O(mcand[58]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[59]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[59]),
        .O(mcand[59]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[5]_i_1 
       (.I0(\mcand_reg[31]_0 [5]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[5]),
        .I3(p_1_in_0),
        .O(mcand[5]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[60]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[60]),
        .O(mcand[60]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[61]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[61]),
        .O(mcand[61]));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[62]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[62]),
        .O(mcand[62]));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mcand[63]_i_1 
       (.I0(p_1_in_0),
        .I1(in9[63]),
        .O(mcand[63]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[6]_i_1 
       (.I0(\mcand_reg[31]_0 [6]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[6]),
        .I3(p_1_in_0),
        .O(mcand[6]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[7]_i_1 
       (.I0(\mcand_reg[31]_0 [7]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[7]),
        .I3(p_1_in_0),
        .O(mcand[7]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[8]_i_1 
       (.I0(\mcand_reg[31]_0 [8]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[8]),
        .I3(p_1_in_0),
        .O(mcand[8]));
  LUT4 #(
    .INIT(16'hF888)) 
    \mcand[9]_i_1 
       (.I0(\mcand_reg[31]_0 [9]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(in9[9]),
        .I3(p_1_in_0),
        .O(mcand[9]));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[0]),
        .Q(in9[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[10]),
        .Q(in9[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[11]),
        .Q(in9[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[12]),
        .Q(in9[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[13]),
        .Q(in9[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[14]),
        .Q(in9[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[15]),
        .Q(in9[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[16]),
        .Q(in9[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[17]),
        .Q(in9[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[18]),
        .Q(in9[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[19]),
        .Q(in9[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[1]),
        .Q(in9[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[20]),
        .Q(in9[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[21]),
        .Q(in9[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[22]),
        .Q(in9[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[23]),
        .Q(in9[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[24]),
        .Q(in9[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[25]),
        .Q(in9[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[26]),
        .Q(in9[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[27]),
        .Q(in9[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[28]),
        .Q(in9[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[29]),
        .Q(in9[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[2]),
        .Q(in9[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[30]),
        .Q(in9[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[31]),
        .Q(in9[32]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[32] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[32]),
        .Q(in9[33]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[33] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[33]),
        .Q(in9[34]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[34] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[34]),
        .Q(in9[35]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[35] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[35]),
        .Q(in9[36]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[36] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[36]),
        .Q(in9[37]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[37] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[37]),
        .Q(in9[38]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[38] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[38]),
        .Q(in9[39]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[39] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[39]),
        .Q(in9[40]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[3]),
        .Q(in9[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[40] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[40]),
        .Q(in9[41]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[41] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[41]),
        .Q(in9[42]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[42] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[42]),
        .Q(in9[43]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[43] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[43]),
        .Q(in9[44]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[44] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[44]),
        .Q(in9[45]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[45] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[45]),
        .Q(in9[46]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[46] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[46]),
        .Q(in9[47]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[47] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[47]),
        .Q(in9[48]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[48] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[48]),
        .Q(in9[49]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[49] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[49]),
        .Q(in9[50]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[4]),
        .Q(in9[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[50] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[50]),
        .Q(in9[51]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[51] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[51]),
        .Q(in9[52]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[52] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[52]),
        .Q(in9[53]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[53] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[53]),
        .Q(in9[54]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[54] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[54]),
        .Q(in9[55]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[55] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[55]),
        .Q(in9[56]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[56] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[56]),
        .Q(in9[57]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[57] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[57]),
        .Q(in9[58]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[58] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[58]),
        .Q(in9[59]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[59] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[59]),
        .Q(in9[60]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[5]),
        .Q(in9[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[60] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[60]),
        .Q(in9[61]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[61] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[61]),
        .Q(in9[62]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[62] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[62]),
        .Q(in9[63]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[63] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[63]),
        .Q(\mcand_reg_n_0_[63] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[6]),
        .Q(in9[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[7]),
        .Q(in9[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[8]),
        .Q(in9[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mcand_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mcand[9]),
        .Q(in9[10]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[0]_i_1 
       (.I0(\mplier_reg[31]_0 [0]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[1]),
        .I3(p_1_in_0),
        .O(mplier_0[0]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[10]_i_1 
       (.I0(\mplier_reg[31]_0 [10]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[11]),
        .I3(p_1_in_0),
        .O(mplier_0[10]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[11]_i_1 
       (.I0(\mplier_reg[31]_0 [11]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[12]),
        .I3(p_1_in_0),
        .O(mplier_0[11]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[12]_i_1 
       (.I0(\mplier_reg[31]_0 [12]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[13]),
        .I3(p_1_in_0),
        .O(mplier_0[12]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[13]_i_1 
       (.I0(\mplier_reg[31]_0 [13]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[14]),
        .I3(p_1_in_0),
        .O(mplier_0[13]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[14]_i_1 
       (.I0(\mplier_reg[31]_0 [14]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[15]),
        .I3(p_1_in_0),
        .O(mplier_0[14]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[15]_i_1 
       (.I0(\mplier_reg[31]_0 [15]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[16]),
        .I3(p_1_in_0),
        .O(mplier_0[15]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[16]_i_1 
       (.I0(\mplier_reg[31]_0 [16]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[17]),
        .I3(p_1_in_0),
        .O(mplier_0[16]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[17]_i_1 
       (.I0(\mplier_reg[31]_0 [17]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[18]),
        .I3(p_1_in_0),
        .O(mplier_0[17]));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[18]_i_1 
       (.I0(\mplier_reg[31]_0 [18]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[19]),
        .I3(p_1_in_0),
        .O(mplier_0[18]));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[19]_i_1 
       (.I0(\mplier_reg[31]_0 [19]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[20]),
        .I3(p_1_in_0),
        .O(mplier_0[19]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[1]_i_1 
       (.I0(\mplier_reg[31]_0 [1]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[2]),
        .I3(p_1_in_0),
        .O(mplier_0[1]));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[20]_i_1 
       (.I0(\mplier_reg[31]_0 [20]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[21]),
        .I3(p_1_in_0),
        .O(mplier_0[20]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[21]_i_1 
       (.I0(\mplier_reg[31]_0 [21]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[22]),
        .I3(p_1_in_0),
        .O(mplier_0[21]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[22]_i_1 
       (.I0(\mplier_reg[31]_0 [22]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[23]),
        .I3(p_1_in_0),
        .O(mplier_0[22]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[23]_i_1 
       (.I0(\mplier_reg[31]_0 [23]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[24]),
        .I3(p_1_in_0),
        .O(mplier_0[23]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[24]_i_1 
       (.I0(\mplier_reg[31]_0 [24]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[25]),
        .I3(p_1_in_0),
        .O(mplier_0[24]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[25]_i_1 
       (.I0(\mplier_reg[31]_0 [25]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[26]),
        .I3(p_1_in_0),
        .O(mplier_0[25]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[26]_i_1 
       (.I0(\mplier_reg[31]_0 [26]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[27]),
        .I3(p_1_in_0),
        .O(mplier_0[26]));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[27]_i_1 
       (.I0(\mplier_reg[31]_0 [27]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[28]),
        .I3(p_1_in_0),
        .O(mplier_0[27]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[28]_i_1 
       (.I0(\mplier_reg[31]_0 [28]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[29]),
        .I3(p_1_in_0),
        .O(mplier_0[28]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[29]_i_1 
       (.I0(\mplier_reg[31]_0 [29]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[30]),
        .I3(p_1_in_0),
        .O(mplier_0[29]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[2]_i_1 
       (.I0(\mplier_reg[31]_0 [2]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[3]),
        .I3(p_1_in_0),
        .O(mplier_0[2]));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[30]_i_1 
       (.I0(\mplier_reg[31]_0 [30]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[31]),
        .I3(p_1_in_0),
        .O(mplier_0[30]));
  LUT4 #(
    .INIT(16'hAEAA)) 
    \mplier[31]_i_1 
       (.I0(p_1_in_0),
        .I1(Q[0]),
        .I2(start_d),
        .I3(\FSM_onehot_state_reg_n_0_[0] ),
        .O(\mplier[31]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \mplier[31]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[0] ),
        .I1(\mplier_reg[31]_0 [31]),
        .O(mplier_0[31]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[3]_i_1 
       (.I0(\mplier_reg[31]_0 [3]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[4]),
        .I3(p_1_in_0),
        .O(mplier_0[3]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[4]_i_1 
       (.I0(\mplier_reg[31]_0 [4]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[5]),
        .I3(p_1_in_0),
        .O(mplier_0[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[5]_i_1 
       (.I0(\mplier_reg[31]_0 [5]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[6]),
        .I3(p_1_in_0),
        .O(mplier_0[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[6]_i_1 
       (.I0(\mplier_reg[31]_0 [6]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[7]),
        .I3(p_1_in_0),
        .O(mplier_0[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[7]_i_1 
       (.I0(\mplier_reg[31]_0 [7]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[8]),
        .I3(p_1_in_0),
        .O(mplier_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[8]_i_1 
       (.I0(\mplier_reg[31]_0 [8]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[9]),
        .I3(p_1_in_0),
        .O(mplier_0[8]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hF888)) 
    \mplier[9]_i_1 
       (.I0(\mplier_reg[31]_0 [9]),
        .I1(\FSM_onehot_state_reg_n_0_[0] ),
        .I2(mplier[10]),
        .I3(p_1_in_0),
        .O(mplier_0[9]));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[0]),
        .Q(\mplier_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[10]),
        .Q(mplier[10]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[11]),
        .Q(mplier[11]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[12]),
        .Q(mplier[12]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[13]),
        .Q(mplier[13]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[14]),
        .Q(mplier[14]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[15]),
        .Q(mplier[15]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[16]),
        .Q(mplier[16]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[17]),
        .Q(mplier[17]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[18]),
        .Q(mplier[18]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[19]),
        .Q(mplier[19]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[1]),
        .Q(mplier[1]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[20]),
        .Q(mplier[20]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[21]),
        .Q(mplier[21]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[22]),
        .Q(mplier[22]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[23]),
        .Q(mplier[23]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[24]),
        .Q(mplier[24]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[25]),
        .Q(mplier[25]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[26]),
        .Q(mplier[26]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[27]),
        .Q(mplier[27]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[28]),
        .Q(mplier[28]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[29]),
        .Q(mplier[29]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[2]),
        .Q(mplier[2]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[30]),
        .Q(mplier[30]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[31]),
        .Q(mplier[31]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[3]),
        .Q(mplier[3]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[4]),
        .Q(mplier[4]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[5]),
        .Q(mplier[5]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[6]),
        .Q(mplier[6]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[7]),
        .Q(mplier[7]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[8]),
        .Q(mplier[8]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    \mplier_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\mplier[31]_i_1_n_0 ),
        .D(mplier_0[9]),
        .Q(mplier[9]),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    start_d_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(Q[0]),
        .Q(start_d),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "mul32_ip_v1_0" *) 
module design_1_mul32_ip_0_0_mul32_ip_v1_0
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_wstrb,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [31:0]s00_axi_wdata;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input [3:0]s00_axi_wstrb;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;

  design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI mul32_ip_v1_0_S00_AXI_inst
       (.S_AXI_ARREADY(S_AXI_ARREADY),
        .S_AXI_AWREADY(S_AXI_AWREADY),
        .S_AXI_WREADY(S_AXI_WREADY),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "mul32_ip_v1_0_S00_AXI" *) 
module design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI
   (S_AXI_AWREADY,
    S_AXI_WREADY,
    S_AXI_ARREADY,
    s00_axi_rdata,
    s00_axi_rvalid,
    s00_axi_bvalid,
    s00_axi_aclk,
    s00_axi_awaddr,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_arvalid,
    s00_axi_wstrb,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_rready);
  output S_AXI_AWREADY;
  output S_AXI_WREADY;
  output S_AXI_ARREADY;
  output [31:0]s00_axi_rdata;
  output s00_axi_rvalid;
  output s00_axi_bvalid;
  input s00_axi_aclk;
  input [2:0]s00_axi_awaddr;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input [31:0]s00_axi_wdata;
  input [2:0]s00_axi_araddr;
  input s00_axi_arvalid;
  input [3:0]s00_axi_wstrb;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_rready;

  wire S_AXI_ARREADY;
  wire S_AXI_AWREADY;
  wire S_AXI_WREADY;
  wire aw_en_i_1_n_0;
  wire aw_en_reg_n_0;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready0;
  wire \axi_awaddr[2]_i_1_n_0 ;
  wire \axi_awaddr[3]_i_1_n_0 ;
  wire \axi_awaddr[4]_i_1_n_0 ;
  wire axi_awready0;
  wire axi_bvalid_i_1_n_0;
  wire axi_rvalid_i_1_n_0;
  wire axi_wready0;
  wire [2:0]p_0_in;
  wire [31:7]p_1_in;
  wire [31:0]reg_data_out;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [2:0]sel0;
  wire [31:0]slv_reg0;
  wire [31:0]slv_reg1;
  wire \slv_reg1[15]_i_1_n_0 ;
  wire \slv_reg1[23]_i_1_n_0 ;
  wire \slv_reg1[31]_i_1_n_0 ;
  wire \slv_reg1[7]_i_1_n_0 ;
  wire [0:0]slv_reg2;
  wire \slv_reg2[15]_i_1_n_0 ;
  wire \slv_reg2[23]_i_1_n_0 ;
  wire \slv_reg2[31]_i_1_n_0 ;
  wire \slv_reg2[7]_i_1_n_0 ;
  wire \slv_reg2_reg_n_0_[10] ;
  wire \slv_reg2_reg_n_0_[11] ;
  wire \slv_reg2_reg_n_0_[12] ;
  wire \slv_reg2_reg_n_0_[13] ;
  wire \slv_reg2_reg_n_0_[14] ;
  wire \slv_reg2_reg_n_0_[15] ;
  wire \slv_reg2_reg_n_0_[16] ;
  wire \slv_reg2_reg_n_0_[17] ;
  wire \slv_reg2_reg_n_0_[18] ;
  wire \slv_reg2_reg_n_0_[19] ;
  wire \slv_reg2_reg_n_0_[1] ;
  wire \slv_reg2_reg_n_0_[20] ;
  wire \slv_reg2_reg_n_0_[21] ;
  wire \slv_reg2_reg_n_0_[22] ;
  wire \slv_reg2_reg_n_0_[23] ;
  wire \slv_reg2_reg_n_0_[24] ;
  wire \slv_reg2_reg_n_0_[25] ;
  wire \slv_reg2_reg_n_0_[26] ;
  wire \slv_reg2_reg_n_0_[27] ;
  wire \slv_reg2_reg_n_0_[28] ;
  wire \slv_reg2_reg_n_0_[29] ;
  wire \slv_reg2_reg_n_0_[2] ;
  wire \slv_reg2_reg_n_0_[30] ;
  wire \slv_reg2_reg_n_0_[31] ;
  wire \slv_reg2_reg_n_0_[3] ;
  wire \slv_reg2_reg_n_0_[4] ;
  wire \slv_reg2_reg_n_0_[5] ;
  wire \slv_reg2_reg_n_0_[6] ;
  wire \slv_reg2_reg_n_0_[7] ;
  wire \slv_reg2_reg_n_0_[8] ;
  wire \slv_reg2_reg_n_0_[9] ;
  wire [31:0]slv_reg6;
  wire \slv_reg6[15]_i_1_n_0 ;
  wire \slv_reg6[23]_i_1_n_0 ;
  wire \slv_reg6[31]_i_1_n_0 ;
  wire \slv_reg6[7]_i_1_n_0 ;
  wire [31:0]slv_reg7;
  wire \slv_reg7[15]_i_1_n_0 ;
  wire \slv_reg7[23]_i_1_n_0 ;
  wire \slv_reg7[31]_i_1_n_0 ;
  wire \slv_reg7[7]_i_1_n_0 ;
  wire slv_reg_rden;
  wire slv_reg_wren__2;
  wire u_mul32_core_n_0;

  LUT6 #(
    .INIT(64'hBFFFBF00BF00BF00)) 
    aw_en_i_1
       (.I0(S_AXI_AWREADY),
        .I1(s00_axi_awvalid),
        .I2(s00_axi_wvalid),
        .I3(aw_en_reg_n_0),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(aw_en_i_1_n_0));
  FDSE aw_en_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(aw_en_i_1_n_0),
        .Q(aw_en_reg_n_0),
        .S(u_mul32_core_n_0));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[0]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[1]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(s00_axi_arvalid),
        .I2(S_AXI_ARREADY),
        .I3(sel0[2]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDSE \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(sel0[0]),
        .S(u_mul32_core_n_0));
  FDSE \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(sel0[1]),
        .S(u_mul32_core_n_0));
  FDSE \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(sel0[2]),
        .S(u_mul32_core_n_0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT2 #(
    .INIT(4'h2)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .O(axi_arready0));
  FDRE axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready0),
        .Q(S_AXI_ARREADY),
        .R(u_mul32_core_n_0));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[2]_i_1 
       (.I0(s00_axi_awaddr[0]),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in[0]),
        .O(\axi_awaddr[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[3]_i_1 
       (.I0(s00_axi_awaddr[1]),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in[1]),
        .O(\axi_awaddr[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFBFFF00008000)) 
    \axi_awaddr[4]_i_1 
       (.I0(s00_axi_awaddr[2]),
        .I1(aw_en_reg_n_0),
        .I2(s00_axi_wvalid),
        .I3(s00_axi_awvalid),
        .I4(S_AXI_AWREADY),
        .I5(p_0_in[2]),
        .O(\axi_awaddr[4]_i_1_n_0 ));
  FDRE \axi_awaddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[2]_i_1_n_0 ),
        .Q(p_0_in[0]),
        .R(u_mul32_core_n_0));
  FDRE \axi_awaddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[3]_i_1_n_0 ),
        .Q(p_0_in[1]),
        .R(u_mul32_core_n_0));
  FDRE \axi_awaddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_awaddr[4]_i_1_n_0 ),
        .Q(p_0_in[2]),
        .R(u_mul32_core_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_awready_i_2
       (.I0(aw_en_reg_n_0),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(S_AXI_AWREADY),
        .O(axi_awready0));
  FDRE axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready0),
        .Q(S_AXI_AWREADY),
        .R(u_mul32_core_n_0));
  LUT6 #(
    .INIT(64'h0000FFFF80008000)) 
    axi_bvalid_i_1
       (.I0(s00_axi_awvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_wvalid),
        .I4(s00_axi_bready),
        .I5(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(u_mul32_core_n_0));
  LUT3 #(
    .INIT(8'h08)) 
    \axi_rdata[31]_i_1 
       (.I0(S_AXI_ARREADY),
        .I1(s00_axi_arvalid),
        .I2(s00_axi_rvalid),
        .O(slv_reg_rden));
  FDRE \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[16]),
        .Q(s00_axi_rdata[16]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[17]),
        .Q(s00_axi_rdata[17]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[18]),
        .Q(s00_axi_rdata[18]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[19]),
        .Q(s00_axi_rdata[19]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[20]),
        .Q(s00_axi_rdata[20]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[21]),
        .Q(s00_axi_rdata[21]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[22]),
        .Q(s00_axi_rdata[22]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[23]),
        .Q(s00_axi_rdata[23]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[24]),
        .Q(s00_axi_rdata[24]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[25]),
        .Q(s00_axi_rdata[25]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[26]),
        .Q(s00_axi_rdata[26]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[27]),
        .Q(s00_axi_rdata[27]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[28]),
        .Q(s00_axi_rdata[28]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[29]),
        .Q(s00_axi_rdata[29]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[30]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[31]),
        .Q(s00_axi_rdata[31]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(u_mul32_core_n_0));
  FDRE \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(slv_reg_rden),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(u_mul32_core_n_0));
  (* SOFT_HLUTNM = "soft_lutpair69" *) 
  LUT4 #(
    .INIT(16'h08F8)) 
    axi_rvalid_i_1
       (.I0(s00_axi_arvalid),
        .I1(S_AXI_ARREADY),
        .I2(s00_axi_rvalid),
        .I3(s00_axi_rready),
        .O(axi_rvalid_i_1_n_0));
  FDRE axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(u_mul32_core_n_0));
  (* SOFT_HLUTNM = "soft_lutpair68" *) 
  LUT4 #(
    .INIT(16'h0080)) 
    axi_wready_i_1
       (.I0(aw_en_reg_n_0),
        .I1(s00_axi_wvalid),
        .I2(s00_axi_awvalid),
        .I3(S_AXI_WREADY),
        .O(axi_wready0));
  FDRE axi_wready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_wready0),
        .Q(S_AXI_WREADY),
        .R(u_mul32_core_n_0));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[1]),
        .O(p_1_in[15]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[23]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[2]),
        .O(p_1_in[23]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[31]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[3]),
        .O(p_1_in[31]));
  LUT5 #(
    .INIT(32'h00020000)) 
    \slv_reg0[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[0]),
        .O(p_1_in[7]));
  FDRE \slv_reg0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg0[0]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg0[10]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg0[11]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[12] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg0[12]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[13] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg0[13]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[14] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg0[14]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[15] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg0[15]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[16] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg0[16]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[17] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg0[17]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[18] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg0[18]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[19] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg0[19]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg0[1]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[20] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg0[20]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[21] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg0[21]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[22] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg0[22]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[23] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[23]),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg0[23]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[24] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg0[24]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[25] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg0[25]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[26] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg0[26]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[27] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg0[27]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[28] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg0[28]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[29] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg0[29]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg0[2]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[30] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg0[30]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[31] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[31]),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg0[31]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg0[3]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg0[4]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg0[5]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg0[6]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[7]),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg0[7]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg0[8]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(p_1_in[15]),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg0[9]),
        .R(u_mul32_core_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[1]),
        .I4(p_0_in[0]),
        .O(\slv_reg1[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[23]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[2]),
        .I4(p_0_in[0]),
        .O(\slv_reg1[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[31]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[3]),
        .I4(p_0_in[0]),
        .O(\slv_reg1[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in[0]),
        .O(\slv_reg1[7]_i_1_n_0 ));
  FDRE \slv_reg1_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg1[0]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg1[10]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg1[11]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg1[12]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg1[13]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg1[14]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg1[15]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg1[16]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg1[17]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg1[18]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg1[19]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg1[1]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg1[20]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg1[21]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg1[22]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg1[23]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg1[24]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg1[25]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg1[26]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg1[27]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg1[28]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg1[29]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg1[2]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg1[30]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg1[31]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg1[3]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg1[4]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg1[5]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg1[6]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg1[7]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg1[8]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg1_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg1[9]),
        .R(u_mul32_core_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(s00_axi_wstrb[1]),
        .I4(p_0_in[1]),
        .O(\slv_reg2[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[23]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(s00_axi_wstrb[2]),
        .I4(p_0_in[1]),
        .O(\slv_reg2[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[31]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(s00_axi_wstrb[3]),
        .I4(p_0_in[1]),
        .O(\slv_reg2[31]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \slv_reg2[31]_i_2 
       (.I0(s00_axi_awvalid),
        .I1(S_AXI_AWREADY),
        .I2(S_AXI_WREADY),
        .I3(s00_axi_wvalid),
        .O(slv_reg_wren__2));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[2]),
        .I2(p_0_in[0]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in[1]),
        .O(\slv_reg2[7]_i_1_n_0 ));
  FDRE \slv_reg2_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg2),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\slv_reg2_reg_n_0_[10] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\slv_reg2_reg_n_0_[11] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\slv_reg2_reg_n_0_[12] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\slv_reg2_reg_n_0_[13] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(\slv_reg2_reg_n_0_[14] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(\slv_reg2_reg_n_0_[15] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(\slv_reg2_reg_n_0_[16] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(\slv_reg2_reg_n_0_[17] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(\slv_reg2_reg_n_0_[18] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(\slv_reg2_reg_n_0_[19] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\slv_reg2_reg_n_0_[1] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(\slv_reg2_reg_n_0_[20] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(\slv_reg2_reg_n_0_[21] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(\slv_reg2_reg_n_0_[22] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(\slv_reg2_reg_n_0_[23] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(\slv_reg2_reg_n_0_[24] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(\slv_reg2_reg_n_0_[25] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(\slv_reg2_reg_n_0_[26] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(\slv_reg2_reg_n_0_[27] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(\slv_reg2_reg_n_0_[28] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(\slv_reg2_reg_n_0_[29] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\slv_reg2_reg_n_0_[2] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(\slv_reg2_reg_n_0_[30] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(\slv_reg2_reg_n_0_[31] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\slv_reg2_reg_n_0_[3] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\slv_reg2_reg_n_0_[4] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\slv_reg2_reg_n_0_[5] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\slv_reg2_reg_n_0_[6] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\slv_reg2_reg_n_0_[7] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\slv_reg2_reg_n_0_[8] ),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg2_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\slv_reg2_reg_n_0_[9] ),
        .R(u_mul32_core_n_0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \slv_reg6[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[1]),
        .I4(p_0_in[2]),
        .O(\slv_reg6[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \slv_reg6[23]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[2]),
        .I4(p_0_in[2]),
        .O(\slv_reg6[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \slv_reg6[31]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[3]),
        .I4(p_0_in[2]),
        .O(\slv_reg6[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h20000000)) 
    \slv_reg6[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[0]),
        .I2(p_0_in[1]),
        .I3(s00_axi_wstrb[0]),
        .I4(p_0_in[2]),
        .O(\slv_reg6[7]_i_1_n_0 ));
  FDRE \slv_reg6_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg6[0]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg6[10]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg6[11]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg6[12]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg6[13]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg6[14]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg6[15]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg6[16]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg6[17]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg6[18]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg6[19]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg6[1]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg6[20]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg6[21]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg6[22]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg6[23]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg6[24]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg6[25]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg6[26]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg6[27]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg6[28]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg6[29]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg6[2]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg6[30]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg6[31]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg6[3]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg6[4]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg6[5]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg6[6]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg6[7]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg6[8]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg6_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg6[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg6[9]),
        .R(u_mul32_core_n_0));
  LUT5 #(
    .INIT(32'h80000000)) 
    \slv_reg7[15]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[1]),
        .O(\slv_reg7[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \slv_reg7[23]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[2]),
        .O(\slv_reg7[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \slv_reg7[31]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[3]),
        .O(\slv_reg7[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \slv_reg7[7]_i_1 
       (.I0(slv_reg_wren__2),
        .I1(p_0_in[1]),
        .I2(p_0_in[0]),
        .I3(p_0_in[2]),
        .I4(s00_axi_wstrb[0]),
        .O(\slv_reg7[7]_i_1_n_0 ));
  FDRE \slv_reg7_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg7[0]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg7[10]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg7[11]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg7[12]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg7[13]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg7[14]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg7[15]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg7[16]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg7[17]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg7[18]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg7[19]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg7[1]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg7[20]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg7[21]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg7[22]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg7[23]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg7[24]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg7[25]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg7[26]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg7[27]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg7[28]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg7[29]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg7[2]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg7[30]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg7[31]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg7[3]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg7[4]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg7[5]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg7[6]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg7[7]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg7[8]),
        .R(u_mul32_core_n_0));
  FDRE \slv_reg7_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg7[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg7[9]),
        .R(u_mul32_core_n_0));
  design_1_mul32_ip_0_0_mul32_core u_mul32_core
       (.D(reg_data_out),
        .Q({\slv_reg2_reg_n_0_[31] ,\slv_reg2_reg_n_0_[30] ,\slv_reg2_reg_n_0_[29] ,\slv_reg2_reg_n_0_[28] ,\slv_reg2_reg_n_0_[27] ,\slv_reg2_reg_n_0_[26] ,\slv_reg2_reg_n_0_[25] ,\slv_reg2_reg_n_0_[24] ,\slv_reg2_reg_n_0_[23] ,\slv_reg2_reg_n_0_[22] ,\slv_reg2_reg_n_0_[21] ,\slv_reg2_reg_n_0_[20] ,\slv_reg2_reg_n_0_[19] ,\slv_reg2_reg_n_0_[18] ,\slv_reg2_reg_n_0_[17] ,\slv_reg2_reg_n_0_[16] ,\slv_reg2_reg_n_0_[15] ,\slv_reg2_reg_n_0_[14] ,\slv_reg2_reg_n_0_[13] ,\slv_reg2_reg_n_0_[12] ,\slv_reg2_reg_n_0_[11] ,\slv_reg2_reg_n_0_[10] ,\slv_reg2_reg_n_0_[9] ,\slv_reg2_reg_n_0_[8] ,\slv_reg2_reg_n_0_[7] ,\slv_reg2_reg_n_0_[6] ,\slv_reg2_reg_n_0_[5] ,\slv_reg2_reg_n_0_[4] ,\slv_reg2_reg_n_0_[3] ,\slv_reg2_reg_n_0_[2] ,\slv_reg2_reg_n_0_[1] ,slv_reg2}),
        .SR(u_mul32_core_n_0),
        .\axi_rdata_reg[31] (slv_reg7),
        .\axi_rdata_reg[31]_0 (slv_reg6),
        .\mcand_reg[31]_0 (slv_reg0),
        .\mplier_reg[31]_0 (slv_reg1),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sel0(sel0));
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
