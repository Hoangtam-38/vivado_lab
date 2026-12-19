-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
-- Date        : Sat Dec 19 15:25:34 2026
-- Host        : LAPTOP-917SGAVI running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/bai_tap/TK_HTN/lab8_IP/mul32_ip/mul32_ip.gen/sources_1/bd/design_1/ip/design_1_mul32_ip_0_0/design_1_mul32_ip_0_0_sim_netlist.vhdl
-- Design      : design_1_mul32_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mul32_ip_0_0_mul32_core is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    \mplier_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \mcand_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    sel0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \axi_rdata_reg[31]\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \axi_rdata_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_mul32_ip_0_0_mul32_core : entity is "mul32_core";
end design_1_mul32_ip_0_0_mul32_core;

architecture STRUCTURE of design_1_mul32_ip_0_0_mul32_core is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal acc : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \acc0_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__0_n_0\ : STD_LOGIC;
  signal \acc0_carry__0_n_1\ : STD_LOGIC;
  signal \acc0_carry__0_n_2\ : STD_LOGIC;
  signal \acc0_carry__0_n_3\ : STD_LOGIC;
  signal \acc0_carry__10_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__10_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__10_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__10_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__10_n_0\ : STD_LOGIC;
  signal \acc0_carry__10_n_1\ : STD_LOGIC;
  signal \acc0_carry__10_n_2\ : STD_LOGIC;
  signal \acc0_carry__10_n_3\ : STD_LOGIC;
  signal \acc0_carry__11_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__11_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__11_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__11_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__11_n_0\ : STD_LOGIC;
  signal \acc0_carry__11_n_1\ : STD_LOGIC;
  signal \acc0_carry__11_n_2\ : STD_LOGIC;
  signal \acc0_carry__11_n_3\ : STD_LOGIC;
  signal \acc0_carry__12_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__12_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__12_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__12_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__12_n_0\ : STD_LOGIC;
  signal \acc0_carry__12_n_1\ : STD_LOGIC;
  signal \acc0_carry__12_n_2\ : STD_LOGIC;
  signal \acc0_carry__12_n_3\ : STD_LOGIC;
  signal \acc0_carry__13_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__13_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__13_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__13_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__13_n_0\ : STD_LOGIC;
  signal \acc0_carry__13_n_1\ : STD_LOGIC;
  signal \acc0_carry__13_n_2\ : STD_LOGIC;
  signal \acc0_carry__13_n_3\ : STD_LOGIC;
  signal \acc0_carry__14_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__14_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__14_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__14_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__14_n_1\ : STD_LOGIC;
  signal \acc0_carry__14_n_2\ : STD_LOGIC;
  signal \acc0_carry__14_n_3\ : STD_LOGIC;
  signal \acc0_carry__1_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__1_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__1_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__1_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__1_n_0\ : STD_LOGIC;
  signal \acc0_carry__1_n_1\ : STD_LOGIC;
  signal \acc0_carry__1_n_2\ : STD_LOGIC;
  signal \acc0_carry__1_n_3\ : STD_LOGIC;
  signal \acc0_carry__2_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__2_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__2_n_0\ : STD_LOGIC;
  signal \acc0_carry__2_n_1\ : STD_LOGIC;
  signal \acc0_carry__2_n_2\ : STD_LOGIC;
  signal \acc0_carry__2_n_3\ : STD_LOGIC;
  signal \acc0_carry__3_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__3_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__3_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__3_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__3_n_0\ : STD_LOGIC;
  signal \acc0_carry__3_n_1\ : STD_LOGIC;
  signal \acc0_carry__3_n_2\ : STD_LOGIC;
  signal \acc0_carry__3_n_3\ : STD_LOGIC;
  signal \acc0_carry__4_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__4_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__4_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__4_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__4_n_0\ : STD_LOGIC;
  signal \acc0_carry__4_n_1\ : STD_LOGIC;
  signal \acc0_carry__4_n_2\ : STD_LOGIC;
  signal \acc0_carry__4_n_3\ : STD_LOGIC;
  signal \acc0_carry__5_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__5_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__5_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__5_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__5_n_0\ : STD_LOGIC;
  signal \acc0_carry__5_n_1\ : STD_LOGIC;
  signal \acc0_carry__5_n_2\ : STD_LOGIC;
  signal \acc0_carry__5_n_3\ : STD_LOGIC;
  signal \acc0_carry__6_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__6_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__6_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__6_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__6_n_0\ : STD_LOGIC;
  signal \acc0_carry__6_n_1\ : STD_LOGIC;
  signal \acc0_carry__6_n_2\ : STD_LOGIC;
  signal \acc0_carry__6_n_3\ : STD_LOGIC;
  signal \acc0_carry__7_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__7_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__7_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__7_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__7_n_0\ : STD_LOGIC;
  signal \acc0_carry__7_n_1\ : STD_LOGIC;
  signal \acc0_carry__7_n_2\ : STD_LOGIC;
  signal \acc0_carry__7_n_3\ : STD_LOGIC;
  signal \acc0_carry__8_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__8_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__8_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__8_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__8_n_0\ : STD_LOGIC;
  signal \acc0_carry__8_n_1\ : STD_LOGIC;
  signal \acc0_carry__8_n_2\ : STD_LOGIC;
  signal \acc0_carry__8_n_3\ : STD_LOGIC;
  signal \acc0_carry__9_i_1_n_0\ : STD_LOGIC;
  signal \acc0_carry__9_i_2_n_0\ : STD_LOGIC;
  signal \acc0_carry__9_i_3_n_0\ : STD_LOGIC;
  signal \acc0_carry__9_i_4_n_0\ : STD_LOGIC;
  signal \acc0_carry__9_n_0\ : STD_LOGIC;
  signal \acc0_carry__9_n_1\ : STD_LOGIC;
  signal \acc0_carry__9_n_2\ : STD_LOGIC;
  signal \acc0_carry__9_n_3\ : STD_LOGIC;
  signal acc0_carry_i_1_n_0 : STD_LOGIC;
  signal acc0_carry_i_2_n_0 : STD_LOGIC;
  signal acc0_carry_i_3_n_0 : STD_LOGIC;
  signal acc0_carry_i_4_n_0 : STD_LOGIC;
  signal acc0_carry_n_0 : STD_LOGIC;
  signal acc0_carry_n_1 : STD_LOGIC;
  signal acc0_carry_n_2 : STD_LOGIC;
  signal acc0_carry_n_3 : STD_LOGIC;
  signal \acc[63]_i_1_n_0\ : STD_LOGIC;
  signal \acc_reg_n_0_[0]\ : STD_LOGIC;
  signal \acc_reg_n_0_[10]\ : STD_LOGIC;
  signal \acc_reg_n_0_[11]\ : STD_LOGIC;
  signal \acc_reg_n_0_[12]\ : STD_LOGIC;
  signal \acc_reg_n_0_[13]\ : STD_LOGIC;
  signal \acc_reg_n_0_[14]\ : STD_LOGIC;
  signal \acc_reg_n_0_[15]\ : STD_LOGIC;
  signal \acc_reg_n_0_[16]\ : STD_LOGIC;
  signal \acc_reg_n_0_[17]\ : STD_LOGIC;
  signal \acc_reg_n_0_[18]\ : STD_LOGIC;
  signal \acc_reg_n_0_[19]\ : STD_LOGIC;
  signal \acc_reg_n_0_[1]\ : STD_LOGIC;
  signal \acc_reg_n_0_[20]\ : STD_LOGIC;
  signal \acc_reg_n_0_[21]\ : STD_LOGIC;
  signal \acc_reg_n_0_[22]\ : STD_LOGIC;
  signal \acc_reg_n_0_[23]\ : STD_LOGIC;
  signal \acc_reg_n_0_[24]\ : STD_LOGIC;
  signal \acc_reg_n_0_[25]\ : STD_LOGIC;
  signal \acc_reg_n_0_[26]\ : STD_LOGIC;
  signal \acc_reg_n_0_[27]\ : STD_LOGIC;
  signal \acc_reg_n_0_[28]\ : STD_LOGIC;
  signal \acc_reg_n_0_[29]\ : STD_LOGIC;
  signal \acc_reg_n_0_[2]\ : STD_LOGIC;
  signal \acc_reg_n_0_[30]\ : STD_LOGIC;
  signal \acc_reg_n_0_[31]\ : STD_LOGIC;
  signal \acc_reg_n_0_[3]\ : STD_LOGIC;
  signal \acc_reg_n_0_[4]\ : STD_LOGIC;
  signal \acc_reg_n_0_[5]\ : STD_LOGIC;
  signal \acc_reg_n_0_[6]\ : STD_LOGIC;
  signal \acc_reg_n_0_[7]\ : STD_LOGIC;
  signal \acc_reg_n_0_[8]\ : STD_LOGIC;
  signal \acc_reg_n_0_[9]\ : STD_LOGIC;
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[13]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_4_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_3_n_0\ : STD_LOGIC;
  signal count : STD_LOGIC_VECTOR ( 5 downto 1 );
  signal \count[0]_i_1_n_0\ : STD_LOGIC;
  signal \count[5]_i_1_n_0\ : STD_LOGIC;
  signal \count[5]_i_3_n_0\ : STD_LOGIC;
  signal \count[5]_i_4_n_0\ : STD_LOGIC;
  signal \count_reg_n_0_[0]\ : STD_LOGIC;
  signal \count_reg_n_0_[1]\ : STD_LOGIC;
  signal \count_reg_n_0_[2]\ : STD_LOGIC;
  signal \count_reg_n_0_[3]\ : STD_LOGIC;
  signal \count_reg_n_0_[4]\ : STD_LOGIC;
  signal \count_reg_n_0_[5]\ : STD_LOGIC;
  signal data4 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal data5 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal done_reg : STD_LOGIC;
  signal done_reg_i_1_n_0 : STD_LOGIC;
  signal in12 : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal in9 : STD_LOGIC_VECTOR ( 63 downto 1 );
  signal mcand : STD_LOGIC_VECTOR ( 63 downto 0 );
  signal \mcand_reg_n_0_[63]\ : STD_LOGIC;
  signal mplier : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \mplier[31]_i_1_n_0\ : STD_LOGIC;
  signal mplier_0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \mplier_reg_n_0_[0]\ : STD_LOGIC;
  signal p_1_in_0 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal start_d : STD_LOGIC;
  signal \NLW_acc0_carry__14_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "s_run:0010,s_done:0100,s_idle:0001,iSTATE:1000";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of acc0_carry : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__10\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__11\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__12\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__13\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__14\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__3\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__4\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__5\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__6\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__7\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__8\ : label is 35;
  attribute ADDER_THRESHOLD of \acc0_carry__9\ : label is 35;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \acc[0]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \acc[10]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \acc[11]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \acc[12]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \acc[13]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \acc[14]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \acc[15]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \acc[16]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \acc[17]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \acc[18]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \acc[19]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \acc[1]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \acc[20]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \acc[21]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \acc[22]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \acc[23]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \acc[24]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \acc[25]_i_1\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \acc[26]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \acc[27]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \acc[28]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \acc[29]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \acc[2]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \acc[30]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \acc[31]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \acc[32]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \acc[33]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \acc[34]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \acc[35]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \acc[36]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \acc[37]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \acc[38]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \acc[39]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \acc[3]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \acc[40]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \acc[41]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \acc[42]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \acc[43]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \acc[44]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \acc[45]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \acc[46]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \acc[47]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \acc[48]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \acc[49]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \acc[4]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \acc[50]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \acc[51]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \acc[52]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \acc[53]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \acc[54]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \acc[55]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \acc[56]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \acc[57]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \acc[58]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \acc[59]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \acc[5]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \acc[60]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \acc[61]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \acc[62]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \acc[63]_i_2\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \acc[6]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \acc[7]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \acc[8]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \acc[9]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \count[1]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \count[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \count[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \mcand[0]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \mcand[1]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \mcand[2]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \mcand[32]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \mcand[33]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \mcand[34]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \mcand[35]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \mcand[36]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \mcand[37]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \mcand[38]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \mcand[39]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \mcand[3]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \mcand[40]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \mcand[41]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \mcand[42]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \mcand[43]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \mcand[44]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \mcand[45]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \mcand[46]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \mcand[47]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \mcand[48]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \mcand[49]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \mcand[50]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \mcand[51]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \mcand[52]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \mcand[53]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \mcand[54]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \mcand[55]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \mcand[56]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \mcand[57]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \mcand[58]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \mcand[59]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \mcand[60]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \mcand[61]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \mcand[62]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \mcand[63]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \mplier[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \mplier[10]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \mplier[11]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \mplier[12]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \mplier[13]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \mplier[14]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \mplier[15]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \mplier[16]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \mplier[17]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \mplier[18]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \mplier[19]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \mplier[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \mplier[20]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \mplier[21]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \mplier[22]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \mplier[23]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \mplier[24]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \mplier[25]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \mplier[26]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \mplier[27]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \mplier[28]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \mplier[29]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \mplier[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \mplier[30]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \mplier[31]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \mplier[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \mplier[4]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \mplier[5]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \mplier[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \mplier[7]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \mplier[8]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \mplier[9]_i_1\ : label is "soft_lutpair10";
begin
  SR(0) <= \^sr\(0);
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7000FFFF70007070"
    )
        port map (
      I0 => \FSM_onehot_state[2]_i_2_n_0\,
      I1 => p_1_in_0(1),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => start_d,
      I4 => Q(0),
      I5 => done_reg,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C4F4F0F0C4F4C4C4"
    )
        port map (
      I0 => \FSM_onehot_state[2]_i_2_n_0\,
      I1 => p_1_in_0(1),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => start_d,
      I4 => Q(0),
      I5 => done_reg,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFCFCCCC88C88888"
    )
        port map (
      I0 => \FSM_onehot_state[2]_i_2_n_0\,
      I1 => p_1_in_0(1),
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => start_d,
      I4 => Q(0),
      I5 => done_reg,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2000000000000000"
    )
        port map (
      I0 => \count_reg_n_0_[4]\,
      I1 => \count_reg_n_0_[5]\,
      I2 => \count_reg_n_0_[1]\,
      I3 => \count_reg_n_0_[0]\,
      I4 => \count_reg_n_0_[3]\,
      I5 => \count_reg_n_0_[2]\,
      O => \FSM_onehot_state[2]_i_2_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[0]\,
      S => \^sr\(0)
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => p_1_in_0(1),
      R => \^sr\(0)
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => done_reg,
      R => \^sr\(0)
    );
acc0_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => acc0_carry_n_0,
      CO(2) => acc0_carry_n_1,
      CO(1) => acc0_carry_n_2,
      CO(0) => acc0_carry_n_3,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[3]\,
      DI(2) => \acc_reg_n_0_[2]\,
      DI(1) => \acc_reg_n_0_[1]\,
      DI(0) => \acc_reg_n_0_[0]\,
      O(3 downto 0) => in12(3 downto 0),
      S(3) => acc0_carry_i_1_n_0,
      S(2) => acc0_carry_i_2_n_0,
      S(1) => acc0_carry_i_3_n_0,
      S(0) => acc0_carry_i_4_n_0
    );
\acc0_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => acc0_carry_n_0,
      CO(3) => \acc0_carry__0_n_0\,
      CO(2) => \acc0_carry__0_n_1\,
      CO(1) => \acc0_carry__0_n_2\,
      CO(0) => \acc0_carry__0_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[7]\,
      DI(2) => \acc_reg_n_0_[6]\,
      DI(1) => \acc_reg_n_0_[5]\,
      DI(0) => \acc_reg_n_0_[4]\,
      O(3 downto 0) => in12(7 downto 4),
      S(3) => \acc0_carry__0_i_1_n_0\,
      S(2) => \acc0_carry__0_i_2_n_0\,
      S(1) => \acc0_carry__0_i_3_n_0\,
      S(0) => \acc0_carry__0_i_4_n_0\
    );
\acc0_carry__0_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[7]\,
      I1 => in9(8),
      O => \acc0_carry__0_i_1_n_0\
    );
\acc0_carry__0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[6]\,
      I1 => in9(7),
      O => \acc0_carry__0_i_2_n_0\
    );
\acc0_carry__0_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[5]\,
      I1 => in9(6),
      O => \acc0_carry__0_i_3_n_0\
    );
\acc0_carry__0_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[4]\,
      I1 => in9(5),
      O => \acc0_carry__0_i_4_n_0\
    );
\acc0_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__0_n_0\,
      CO(3) => \acc0_carry__1_n_0\,
      CO(2) => \acc0_carry__1_n_1\,
      CO(1) => \acc0_carry__1_n_2\,
      CO(0) => \acc0_carry__1_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[11]\,
      DI(2) => \acc_reg_n_0_[10]\,
      DI(1) => \acc_reg_n_0_[9]\,
      DI(0) => \acc_reg_n_0_[8]\,
      O(3 downto 0) => in12(11 downto 8),
      S(3) => \acc0_carry__1_i_1_n_0\,
      S(2) => \acc0_carry__1_i_2_n_0\,
      S(1) => \acc0_carry__1_i_3_n_0\,
      S(0) => \acc0_carry__1_i_4_n_0\
    );
\acc0_carry__10\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__9_n_0\,
      CO(3) => \acc0_carry__10_n_0\,
      CO(2) => \acc0_carry__10_n_1\,
      CO(1) => \acc0_carry__10_n_2\,
      CO(0) => \acc0_carry__10_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(15 downto 12),
      O(3 downto 0) => in12(47 downto 44),
      S(3) => \acc0_carry__10_i_1_n_0\,
      S(2) => \acc0_carry__10_i_2_n_0\,
      S(1) => \acc0_carry__10_i_3_n_0\,
      S(0) => \acc0_carry__10_i_4_n_0\
    );
\acc0_carry__10_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(15),
      I1 => in9(48),
      O => \acc0_carry__10_i_1_n_0\
    );
\acc0_carry__10_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(14),
      I1 => in9(47),
      O => \acc0_carry__10_i_2_n_0\
    );
\acc0_carry__10_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(13),
      I1 => in9(46),
      O => \acc0_carry__10_i_3_n_0\
    );
\acc0_carry__10_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(12),
      I1 => in9(45),
      O => \acc0_carry__10_i_4_n_0\
    );
\acc0_carry__11\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__10_n_0\,
      CO(3) => \acc0_carry__11_n_0\,
      CO(2) => \acc0_carry__11_n_1\,
      CO(1) => \acc0_carry__11_n_2\,
      CO(0) => \acc0_carry__11_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(19 downto 16),
      O(3 downto 0) => in12(51 downto 48),
      S(3) => \acc0_carry__11_i_1_n_0\,
      S(2) => \acc0_carry__11_i_2_n_0\,
      S(1) => \acc0_carry__11_i_3_n_0\,
      S(0) => \acc0_carry__11_i_4_n_0\
    );
\acc0_carry__11_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(19),
      I1 => in9(52),
      O => \acc0_carry__11_i_1_n_0\
    );
\acc0_carry__11_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(18),
      I1 => in9(51),
      O => \acc0_carry__11_i_2_n_0\
    );
\acc0_carry__11_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(17),
      I1 => in9(50),
      O => \acc0_carry__11_i_3_n_0\
    );
\acc0_carry__11_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(16),
      I1 => in9(49),
      O => \acc0_carry__11_i_4_n_0\
    );
\acc0_carry__12\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__11_n_0\,
      CO(3) => \acc0_carry__12_n_0\,
      CO(2) => \acc0_carry__12_n_1\,
      CO(1) => \acc0_carry__12_n_2\,
      CO(0) => \acc0_carry__12_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(23 downto 20),
      O(3 downto 0) => in12(55 downto 52),
      S(3) => \acc0_carry__12_i_1_n_0\,
      S(2) => \acc0_carry__12_i_2_n_0\,
      S(1) => \acc0_carry__12_i_3_n_0\,
      S(0) => \acc0_carry__12_i_4_n_0\
    );
\acc0_carry__12_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(23),
      I1 => in9(56),
      O => \acc0_carry__12_i_1_n_0\
    );
\acc0_carry__12_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(22),
      I1 => in9(55),
      O => \acc0_carry__12_i_2_n_0\
    );
\acc0_carry__12_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(21),
      I1 => in9(54),
      O => \acc0_carry__12_i_3_n_0\
    );
\acc0_carry__12_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(20),
      I1 => in9(53),
      O => \acc0_carry__12_i_4_n_0\
    );
\acc0_carry__13\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__12_n_0\,
      CO(3) => \acc0_carry__13_n_0\,
      CO(2) => \acc0_carry__13_n_1\,
      CO(1) => \acc0_carry__13_n_2\,
      CO(0) => \acc0_carry__13_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(27 downto 24),
      O(3 downto 0) => in12(59 downto 56),
      S(3) => \acc0_carry__13_i_1_n_0\,
      S(2) => \acc0_carry__13_i_2_n_0\,
      S(1) => \acc0_carry__13_i_3_n_0\,
      S(0) => \acc0_carry__13_i_4_n_0\
    );
\acc0_carry__13_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(27),
      I1 => in9(60),
      O => \acc0_carry__13_i_1_n_0\
    );
\acc0_carry__13_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(26),
      I1 => in9(59),
      O => \acc0_carry__13_i_2_n_0\
    );
\acc0_carry__13_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(25),
      I1 => in9(58),
      O => \acc0_carry__13_i_3_n_0\
    );
\acc0_carry__13_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(24),
      I1 => in9(57),
      O => \acc0_carry__13_i_4_n_0\
    );
\acc0_carry__14\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__13_n_0\,
      CO(3) => \NLW_acc0_carry__14_CO_UNCONNECTED\(3),
      CO(2) => \acc0_carry__14_n_1\,
      CO(1) => \acc0_carry__14_n_2\,
      CO(0) => \acc0_carry__14_n_3\,
      CYINIT => '0',
      DI(3) => '0',
      DI(2 downto 0) => data4(30 downto 28),
      O(3 downto 0) => in12(63 downto 60),
      S(3) => \acc0_carry__14_i_1_n_0\,
      S(2) => \acc0_carry__14_i_2_n_0\,
      S(1) => \acc0_carry__14_i_3_n_0\,
      S(0) => \acc0_carry__14_i_4_n_0\
    );
\acc0_carry__14_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(31),
      I1 => \mcand_reg_n_0_[63]\,
      O => \acc0_carry__14_i_1_n_0\
    );
\acc0_carry__14_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(30),
      I1 => in9(63),
      O => \acc0_carry__14_i_2_n_0\
    );
\acc0_carry__14_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(29),
      I1 => in9(62),
      O => \acc0_carry__14_i_3_n_0\
    );
\acc0_carry__14_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(28),
      I1 => in9(61),
      O => \acc0_carry__14_i_4_n_0\
    );
\acc0_carry__1_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[11]\,
      I1 => in9(12),
      O => \acc0_carry__1_i_1_n_0\
    );
\acc0_carry__1_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[10]\,
      I1 => in9(11),
      O => \acc0_carry__1_i_2_n_0\
    );
\acc0_carry__1_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[9]\,
      I1 => in9(10),
      O => \acc0_carry__1_i_3_n_0\
    );
\acc0_carry__1_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[8]\,
      I1 => in9(9),
      O => \acc0_carry__1_i_4_n_0\
    );
\acc0_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__1_n_0\,
      CO(3) => \acc0_carry__2_n_0\,
      CO(2) => \acc0_carry__2_n_1\,
      CO(1) => \acc0_carry__2_n_2\,
      CO(0) => \acc0_carry__2_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[15]\,
      DI(2) => \acc_reg_n_0_[14]\,
      DI(1) => \acc_reg_n_0_[13]\,
      DI(0) => \acc_reg_n_0_[12]\,
      O(3 downto 0) => in12(15 downto 12),
      S(3) => \acc0_carry__2_i_1_n_0\,
      S(2) => \acc0_carry__2_i_2_n_0\,
      S(1) => \acc0_carry__2_i_3_n_0\,
      S(0) => \acc0_carry__2_i_4_n_0\
    );
\acc0_carry__2_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[15]\,
      I1 => in9(16),
      O => \acc0_carry__2_i_1_n_0\
    );
\acc0_carry__2_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[14]\,
      I1 => in9(15),
      O => \acc0_carry__2_i_2_n_0\
    );
\acc0_carry__2_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[13]\,
      I1 => in9(14),
      O => \acc0_carry__2_i_3_n_0\
    );
\acc0_carry__2_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[12]\,
      I1 => in9(13),
      O => \acc0_carry__2_i_4_n_0\
    );
\acc0_carry__3\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__2_n_0\,
      CO(3) => \acc0_carry__3_n_0\,
      CO(2) => \acc0_carry__3_n_1\,
      CO(1) => \acc0_carry__3_n_2\,
      CO(0) => \acc0_carry__3_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[19]\,
      DI(2) => \acc_reg_n_0_[18]\,
      DI(1) => \acc_reg_n_0_[17]\,
      DI(0) => \acc_reg_n_0_[16]\,
      O(3 downto 0) => in12(19 downto 16),
      S(3) => \acc0_carry__3_i_1_n_0\,
      S(2) => \acc0_carry__3_i_2_n_0\,
      S(1) => \acc0_carry__3_i_3_n_0\,
      S(0) => \acc0_carry__3_i_4_n_0\
    );
\acc0_carry__3_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[19]\,
      I1 => in9(20),
      O => \acc0_carry__3_i_1_n_0\
    );
\acc0_carry__3_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[18]\,
      I1 => in9(19),
      O => \acc0_carry__3_i_2_n_0\
    );
\acc0_carry__3_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[17]\,
      I1 => in9(18),
      O => \acc0_carry__3_i_3_n_0\
    );
\acc0_carry__3_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[16]\,
      I1 => in9(17),
      O => \acc0_carry__3_i_4_n_0\
    );
\acc0_carry__4\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__3_n_0\,
      CO(3) => \acc0_carry__4_n_0\,
      CO(2) => \acc0_carry__4_n_1\,
      CO(1) => \acc0_carry__4_n_2\,
      CO(0) => \acc0_carry__4_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[23]\,
      DI(2) => \acc_reg_n_0_[22]\,
      DI(1) => \acc_reg_n_0_[21]\,
      DI(0) => \acc_reg_n_0_[20]\,
      O(3 downto 0) => in12(23 downto 20),
      S(3) => \acc0_carry__4_i_1_n_0\,
      S(2) => \acc0_carry__4_i_2_n_0\,
      S(1) => \acc0_carry__4_i_3_n_0\,
      S(0) => \acc0_carry__4_i_4_n_0\
    );
\acc0_carry__4_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[23]\,
      I1 => in9(24),
      O => \acc0_carry__4_i_1_n_0\
    );
\acc0_carry__4_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[22]\,
      I1 => in9(23),
      O => \acc0_carry__4_i_2_n_0\
    );
\acc0_carry__4_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[21]\,
      I1 => in9(22),
      O => \acc0_carry__4_i_3_n_0\
    );
\acc0_carry__4_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[20]\,
      I1 => in9(21),
      O => \acc0_carry__4_i_4_n_0\
    );
\acc0_carry__5\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__4_n_0\,
      CO(3) => \acc0_carry__5_n_0\,
      CO(2) => \acc0_carry__5_n_1\,
      CO(1) => \acc0_carry__5_n_2\,
      CO(0) => \acc0_carry__5_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[27]\,
      DI(2) => \acc_reg_n_0_[26]\,
      DI(1) => \acc_reg_n_0_[25]\,
      DI(0) => \acc_reg_n_0_[24]\,
      O(3 downto 0) => in12(27 downto 24),
      S(3) => \acc0_carry__5_i_1_n_0\,
      S(2) => \acc0_carry__5_i_2_n_0\,
      S(1) => \acc0_carry__5_i_3_n_0\,
      S(0) => \acc0_carry__5_i_4_n_0\
    );
\acc0_carry__5_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[27]\,
      I1 => in9(28),
      O => \acc0_carry__5_i_1_n_0\
    );
\acc0_carry__5_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[26]\,
      I1 => in9(27),
      O => \acc0_carry__5_i_2_n_0\
    );
\acc0_carry__5_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[25]\,
      I1 => in9(26),
      O => \acc0_carry__5_i_3_n_0\
    );
\acc0_carry__5_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[24]\,
      I1 => in9(25),
      O => \acc0_carry__5_i_4_n_0\
    );
\acc0_carry__6\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__5_n_0\,
      CO(3) => \acc0_carry__6_n_0\,
      CO(2) => \acc0_carry__6_n_1\,
      CO(1) => \acc0_carry__6_n_2\,
      CO(0) => \acc0_carry__6_n_3\,
      CYINIT => '0',
      DI(3) => \acc_reg_n_0_[31]\,
      DI(2) => \acc_reg_n_0_[30]\,
      DI(1) => \acc_reg_n_0_[29]\,
      DI(0) => \acc_reg_n_0_[28]\,
      O(3 downto 0) => in12(31 downto 28),
      S(3) => \acc0_carry__6_i_1_n_0\,
      S(2) => \acc0_carry__6_i_2_n_0\,
      S(1) => \acc0_carry__6_i_3_n_0\,
      S(0) => \acc0_carry__6_i_4_n_0\
    );
\acc0_carry__6_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[31]\,
      I1 => in9(32),
      O => \acc0_carry__6_i_1_n_0\
    );
\acc0_carry__6_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[30]\,
      I1 => in9(31),
      O => \acc0_carry__6_i_2_n_0\
    );
\acc0_carry__6_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[29]\,
      I1 => in9(30),
      O => \acc0_carry__6_i_3_n_0\
    );
\acc0_carry__6_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[28]\,
      I1 => in9(29),
      O => \acc0_carry__6_i_4_n_0\
    );
\acc0_carry__7\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__6_n_0\,
      CO(3) => \acc0_carry__7_n_0\,
      CO(2) => \acc0_carry__7_n_1\,
      CO(1) => \acc0_carry__7_n_2\,
      CO(0) => \acc0_carry__7_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(3 downto 0),
      O(3 downto 0) => in12(35 downto 32),
      S(3) => \acc0_carry__7_i_1_n_0\,
      S(2) => \acc0_carry__7_i_2_n_0\,
      S(1) => \acc0_carry__7_i_3_n_0\,
      S(0) => \acc0_carry__7_i_4_n_0\
    );
\acc0_carry__7_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(3),
      I1 => in9(36),
      O => \acc0_carry__7_i_1_n_0\
    );
\acc0_carry__7_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(2),
      I1 => in9(35),
      O => \acc0_carry__7_i_2_n_0\
    );
\acc0_carry__7_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(1),
      I1 => in9(34),
      O => \acc0_carry__7_i_3_n_0\
    );
\acc0_carry__7_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(0),
      I1 => in9(33),
      O => \acc0_carry__7_i_4_n_0\
    );
\acc0_carry__8\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__7_n_0\,
      CO(3) => \acc0_carry__8_n_0\,
      CO(2) => \acc0_carry__8_n_1\,
      CO(1) => \acc0_carry__8_n_2\,
      CO(0) => \acc0_carry__8_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(7 downto 4),
      O(3 downto 0) => in12(39 downto 36),
      S(3) => \acc0_carry__8_i_1_n_0\,
      S(2) => \acc0_carry__8_i_2_n_0\,
      S(1) => \acc0_carry__8_i_3_n_0\,
      S(0) => \acc0_carry__8_i_4_n_0\
    );
\acc0_carry__8_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(7),
      I1 => in9(40),
      O => \acc0_carry__8_i_1_n_0\
    );
\acc0_carry__8_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(6),
      I1 => in9(39),
      O => \acc0_carry__8_i_2_n_0\
    );
\acc0_carry__8_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(5),
      I1 => in9(38),
      O => \acc0_carry__8_i_3_n_0\
    );
\acc0_carry__8_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(4),
      I1 => in9(37),
      O => \acc0_carry__8_i_4_n_0\
    );
\acc0_carry__9\: unisim.vcomponents.CARRY4
     port map (
      CI => \acc0_carry__8_n_0\,
      CO(3) => \acc0_carry__9_n_0\,
      CO(2) => \acc0_carry__9_n_1\,
      CO(1) => \acc0_carry__9_n_2\,
      CO(0) => \acc0_carry__9_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => data4(11 downto 8),
      O(3 downto 0) => in12(43 downto 40),
      S(3) => \acc0_carry__9_i_1_n_0\,
      S(2) => \acc0_carry__9_i_2_n_0\,
      S(1) => \acc0_carry__9_i_3_n_0\,
      S(0) => \acc0_carry__9_i_4_n_0\
    );
\acc0_carry__9_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(11),
      I1 => in9(44),
      O => \acc0_carry__9_i_1_n_0\
    );
\acc0_carry__9_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(10),
      I1 => in9(43),
      O => \acc0_carry__9_i_2_n_0\
    );
\acc0_carry__9_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(9),
      I1 => in9(42),
      O => \acc0_carry__9_i_3_n_0\
    );
\acc0_carry__9_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => data4(8),
      I1 => in9(41),
      O => \acc0_carry__9_i_4_n_0\
    );
acc0_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[3]\,
      I1 => in9(4),
      O => acc0_carry_i_1_n_0
    );
acc0_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[2]\,
      I1 => in9(3),
      O => acc0_carry_i_2_n_0
    );
acc0_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[1]\,
      I1 => in9(2),
      O => acc0_carry_i_3_n_0
    );
acc0_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \acc_reg_n_0_[0]\,
      I1 => in9(1),
      O => acc0_carry_i_4_n_0
    );
\acc[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(0),
      O => acc(0)
    );
\acc[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(10),
      O => acc(10)
    );
\acc[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(11),
      O => acc(11)
    );
\acc[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(12),
      O => acc(12)
    );
\acc[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(13),
      O => acc(13)
    );
\acc[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(14),
      O => acc(14)
    );
\acc[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(15),
      O => acc(15)
    );
\acc[16]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(16),
      O => acc(16)
    );
\acc[17]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(17),
      O => acc(17)
    );
\acc[18]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(18),
      O => acc(18)
    );
\acc[19]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(19),
      O => acc(19)
    );
\acc[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(1),
      O => acc(1)
    );
\acc[20]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(20),
      O => acc(20)
    );
\acc[21]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(21),
      O => acc(21)
    );
\acc[22]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(22),
      O => acc(22)
    );
\acc[23]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(23),
      O => acc(23)
    );
\acc[24]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(24),
      O => acc(24)
    );
\acc[25]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(25),
      O => acc(25)
    );
\acc[26]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(26),
      O => acc(26)
    );
\acc[27]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(27),
      O => acc(27)
    );
\acc[28]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(28),
      O => acc(28)
    );
\acc[29]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(29),
      O => acc(29)
    );
\acc[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(2),
      O => acc(2)
    );
\acc[30]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(30),
      O => acc(30)
    );
\acc[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(31),
      O => acc(31)
    );
\acc[32]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(32),
      O => acc(32)
    );
\acc[33]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(33),
      O => acc(33)
    );
\acc[34]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(34),
      O => acc(34)
    );
\acc[35]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(35),
      O => acc(35)
    );
\acc[36]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(36),
      O => acc(36)
    );
\acc[37]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(37),
      O => acc(37)
    );
\acc[38]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(38),
      O => acc(38)
    );
\acc[39]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(39),
      O => acc(39)
    );
\acc[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(3),
      O => acc(3)
    );
\acc[40]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(40),
      O => acc(40)
    );
\acc[41]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(41),
      O => acc(41)
    );
\acc[42]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(42),
      O => acc(42)
    );
\acc[43]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(43),
      O => acc(43)
    );
\acc[44]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(44),
      O => acc(44)
    );
\acc[45]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(45),
      O => acc(45)
    );
\acc[46]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(46),
      O => acc(46)
    );
\acc[47]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(47),
      O => acc(47)
    );
\acc[48]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(48),
      O => acc(48)
    );
\acc[49]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(49),
      O => acc(49)
    );
\acc[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(4),
      O => acc(4)
    );
\acc[50]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(50),
      O => acc(50)
    );
\acc[51]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(51),
      O => acc(51)
    );
\acc[52]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(52),
      O => acc(52)
    );
\acc[53]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(53),
      O => acc(53)
    );
\acc[54]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(54),
      O => acc(54)
    );
\acc[55]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(55),
      O => acc(55)
    );
\acc[56]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(56),
      O => acc(56)
    );
\acc[57]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(57),
      O => acc(57)
    );
\acc[58]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(58),
      O => acc(58)
    );
\acc[59]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(59),
      O => acc(59)
    );
\acc[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(5),
      O => acc(5)
    );
\acc[60]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(60),
      O => acc(60)
    );
\acc[61]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(61),
      O => acc(61)
    );
\acc[62]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(62),
      O => acc(62)
    );
\acc[63]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF202020"
    )
        port map (
      I0 => Q(0),
      I1 => start_d,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \mplier_reg_n_0_[0]\,
      I4 => p_1_in_0(1),
      O => \acc[63]_i_1_n_0\
    );
\acc[63]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(63),
      O => acc(63)
    );
\acc[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(6),
      O => acc(6)
    );
\acc[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(7),
      O => acc(7)
    );
\acc[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(8),
      O => acc(8)
    );
\acc[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in12(9),
      O => acc(9)
    );
\acc_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(0),
      Q => \acc_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\acc_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(10),
      Q => \acc_reg_n_0_[10]\,
      R => \^sr\(0)
    );
\acc_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(11),
      Q => \acc_reg_n_0_[11]\,
      R => \^sr\(0)
    );
\acc_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(12),
      Q => \acc_reg_n_0_[12]\,
      R => \^sr\(0)
    );
\acc_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(13),
      Q => \acc_reg_n_0_[13]\,
      R => \^sr\(0)
    );
\acc_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(14),
      Q => \acc_reg_n_0_[14]\,
      R => \^sr\(0)
    );
\acc_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(15),
      Q => \acc_reg_n_0_[15]\,
      R => \^sr\(0)
    );
\acc_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(16),
      Q => \acc_reg_n_0_[16]\,
      R => \^sr\(0)
    );
\acc_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(17),
      Q => \acc_reg_n_0_[17]\,
      R => \^sr\(0)
    );
\acc_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(18),
      Q => \acc_reg_n_0_[18]\,
      R => \^sr\(0)
    );
\acc_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(19),
      Q => \acc_reg_n_0_[19]\,
      R => \^sr\(0)
    );
\acc_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(1),
      Q => \acc_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\acc_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(20),
      Q => \acc_reg_n_0_[20]\,
      R => \^sr\(0)
    );
\acc_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(21),
      Q => \acc_reg_n_0_[21]\,
      R => \^sr\(0)
    );
\acc_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(22),
      Q => \acc_reg_n_0_[22]\,
      R => \^sr\(0)
    );
\acc_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(23),
      Q => \acc_reg_n_0_[23]\,
      R => \^sr\(0)
    );
\acc_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(24),
      Q => \acc_reg_n_0_[24]\,
      R => \^sr\(0)
    );
\acc_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(25),
      Q => \acc_reg_n_0_[25]\,
      R => \^sr\(0)
    );
\acc_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(26),
      Q => \acc_reg_n_0_[26]\,
      R => \^sr\(0)
    );
\acc_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(27),
      Q => \acc_reg_n_0_[27]\,
      R => \^sr\(0)
    );
\acc_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(28),
      Q => \acc_reg_n_0_[28]\,
      R => \^sr\(0)
    );
\acc_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(29),
      Q => \acc_reg_n_0_[29]\,
      R => \^sr\(0)
    );
\acc_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(2),
      Q => \acc_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\acc_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(30),
      Q => \acc_reg_n_0_[30]\,
      R => \^sr\(0)
    );
\acc_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(31),
      Q => \acc_reg_n_0_[31]\,
      R => \^sr\(0)
    );
\acc_reg[32]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(32),
      Q => data4(0),
      R => \^sr\(0)
    );
\acc_reg[33]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(33),
      Q => data4(1),
      R => \^sr\(0)
    );
\acc_reg[34]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(34),
      Q => data4(2),
      R => \^sr\(0)
    );
\acc_reg[35]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(35),
      Q => data4(3),
      R => \^sr\(0)
    );
\acc_reg[36]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(36),
      Q => data4(4),
      R => \^sr\(0)
    );
\acc_reg[37]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(37),
      Q => data4(5),
      R => \^sr\(0)
    );
\acc_reg[38]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(38),
      Q => data4(6),
      R => \^sr\(0)
    );
\acc_reg[39]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(39),
      Q => data4(7),
      R => \^sr\(0)
    );
\acc_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(3),
      Q => \acc_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\acc_reg[40]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(40),
      Q => data4(8),
      R => \^sr\(0)
    );
\acc_reg[41]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(41),
      Q => data4(9),
      R => \^sr\(0)
    );
\acc_reg[42]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(42),
      Q => data4(10),
      R => \^sr\(0)
    );
\acc_reg[43]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(43),
      Q => data4(11),
      R => \^sr\(0)
    );
\acc_reg[44]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(44),
      Q => data4(12),
      R => \^sr\(0)
    );
\acc_reg[45]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(45),
      Q => data4(13),
      R => \^sr\(0)
    );
\acc_reg[46]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(46),
      Q => data4(14),
      R => \^sr\(0)
    );
\acc_reg[47]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(47),
      Q => data4(15),
      R => \^sr\(0)
    );
\acc_reg[48]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(48),
      Q => data4(16),
      R => \^sr\(0)
    );
\acc_reg[49]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(49),
      Q => data4(17),
      R => \^sr\(0)
    );
\acc_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(4),
      Q => \acc_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\acc_reg[50]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(50),
      Q => data4(18),
      R => \^sr\(0)
    );
\acc_reg[51]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(51),
      Q => data4(19),
      R => \^sr\(0)
    );
\acc_reg[52]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(52),
      Q => data4(20),
      R => \^sr\(0)
    );
\acc_reg[53]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(53),
      Q => data4(21),
      R => \^sr\(0)
    );
\acc_reg[54]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(54),
      Q => data4(22),
      R => \^sr\(0)
    );
\acc_reg[55]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(55),
      Q => data4(23),
      R => \^sr\(0)
    );
\acc_reg[56]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(56),
      Q => data4(24),
      R => \^sr\(0)
    );
\acc_reg[57]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(57),
      Q => data4(25),
      R => \^sr\(0)
    );
\acc_reg[58]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(58),
      Q => data4(26),
      R => \^sr\(0)
    );
\acc_reg[59]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(59),
      Q => data4(27),
      R => \^sr\(0)
    );
\acc_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(5),
      Q => \acc_reg_n_0_[5]\,
      R => \^sr\(0)
    );
\acc_reg[60]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(60),
      Q => data4(28),
      R => \^sr\(0)
    );
\acc_reg[61]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(61),
      Q => data4(29),
      R => \^sr\(0)
    );
\acc_reg[62]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(62),
      Q => data4(30),
      R => \^sr\(0)
    );
\acc_reg[63]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(63),
      Q => data4(31),
      R => \^sr\(0)
    );
\acc_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(6),
      Q => \acc_reg_n_0_[6]\,
      R => \^sr\(0)
    );
\acc_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(7),
      Q => \acc_reg_n_0_[7]\,
      R => \^sr\(0)
    );
\acc_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(8),
      Q => \acc_reg_n_0_[8]\,
      R => \^sr\(0)
    );
\acc_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \acc[63]_i_1_n_0\,
      D => acc(9),
      Q => \acc_reg_n_0_[9]\,
      R => \^sr\(0)
    );
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^sr\(0)
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[0]\,
      I1 => Q(0),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(0),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(0),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(0),
      I1 => \axi_rdata_reg[31]_0\(0),
      I2 => sel0(1),
      I3 => data5(0),
      I4 => sel0(0),
      I5 => data4(0),
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[10]\,
      I1 => Q(10),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(10),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(10),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[10]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(10),
      I1 => \axi_rdata_reg[31]_0\(10),
      I2 => sel0(1),
      I3 => data4(10),
      I4 => sel0(0),
      O => \axi_rdata[10]_i_3_n_0\
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[11]\,
      I1 => Q(11),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(11),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(11),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[11]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(11),
      I1 => \axi_rdata_reg[31]_0\(11),
      I2 => sel0(1),
      I3 => data4(11),
      I4 => sel0(0),
      O => \axi_rdata[11]_i_3_n_0\
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[12]\,
      I1 => Q(12),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(12),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(12),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[12]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(12),
      I1 => \axi_rdata_reg[31]_0\(12),
      I2 => sel0(1),
      I3 => data4(12),
      I4 => sel0(0),
      O => \axi_rdata[12]_i_3_n_0\
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[13]\,
      I1 => Q(13),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(13),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(13),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[13]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(13),
      I1 => \axi_rdata_reg[31]_0\(13),
      I2 => sel0(1),
      I3 => data4(13),
      I4 => sel0(0),
      O => \axi_rdata[13]_i_3_n_0\
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[14]\,
      I1 => Q(14),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(14),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(14),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[14]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(14),
      I1 => \axi_rdata_reg[31]_0\(14),
      I2 => sel0(1),
      I3 => data4(14),
      I4 => sel0(0),
      O => \axi_rdata[14]_i_3_n_0\
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[15]\,
      I1 => Q(15),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(15),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(15),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[15]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(15),
      I1 => \axi_rdata_reg[31]_0\(15),
      I2 => sel0(1),
      I3 => data4(15),
      I4 => sel0(0),
      O => \axi_rdata[15]_i_3_n_0\
    );
\axi_rdata[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[16]\,
      I1 => Q(16),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(16),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(16),
      O => \axi_rdata[16]_i_2_n_0\
    );
\axi_rdata[16]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(16),
      I1 => \axi_rdata_reg[31]_0\(16),
      I2 => sel0(1),
      I3 => data4(16),
      I4 => sel0(0),
      O => \axi_rdata[16]_i_3_n_0\
    );
\axi_rdata[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[17]\,
      I1 => Q(17),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(17),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(17),
      O => \axi_rdata[17]_i_2_n_0\
    );
\axi_rdata[17]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(17),
      I1 => \axi_rdata_reg[31]_0\(17),
      I2 => sel0(1),
      I3 => data4(17),
      I4 => sel0(0),
      O => \axi_rdata[17]_i_3_n_0\
    );
\axi_rdata[18]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[18]\,
      I1 => Q(18),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(18),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(18),
      O => \axi_rdata[18]_i_2_n_0\
    );
\axi_rdata[18]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(18),
      I1 => \axi_rdata_reg[31]_0\(18),
      I2 => sel0(1),
      I3 => data4(18),
      I4 => sel0(0),
      O => \axi_rdata[18]_i_3_n_0\
    );
\axi_rdata[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[19]\,
      I1 => Q(19),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(19),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(19),
      O => \axi_rdata[19]_i_2_n_0\
    );
\axi_rdata[19]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(19),
      I1 => \axi_rdata_reg[31]_0\(19),
      I2 => sel0(1),
      I3 => data4(19),
      I4 => sel0(0),
      O => \axi_rdata[19]_i_3_n_0\
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[1]\,
      I1 => Q(1),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(1),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(1),
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(1),
      I1 => \axi_rdata_reg[31]_0\(1),
      I2 => sel0(1),
      I3 => p_1_in_0(1),
      I4 => sel0(0),
      I5 => data4(1),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[20]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[20]\,
      I1 => Q(20),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(20),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(20),
      O => \axi_rdata[20]_i_2_n_0\
    );
\axi_rdata[20]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(20),
      I1 => \axi_rdata_reg[31]_0\(20),
      I2 => sel0(1),
      I3 => data4(20),
      I4 => sel0(0),
      O => \axi_rdata[20]_i_3_n_0\
    );
\axi_rdata[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[21]\,
      I1 => Q(21),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(21),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(21),
      O => \axi_rdata[21]_i_2_n_0\
    );
\axi_rdata[21]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(21),
      I1 => \axi_rdata_reg[31]_0\(21),
      I2 => sel0(1),
      I3 => data4(21),
      I4 => sel0(0),
      O => \axi_rdata[21]_i_3_n_0\
    );
\axi_rdata[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[22]\,
      I1 => Q(22),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(22),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(22),
      O => \axi_rdata[22]_i_2_n_0\
    );
\axi_rdata[22]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(22),
      I1 => \axi_rdata_reg[31]_0\(22),
      I2 => sel0(1),
      I3 => data4(22),
      I4 => sel0(0),
      O => \axi_rdata[22]_i_3_n_0\
    );
\axi_rdata[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[23]\,
      I1 => Q(23),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(23),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(23),
      O => \axi_rdata[23]_i_2_n_0\
    );
\axi_rdata[23]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(23),
      I1 => \axi_rdata_reg[31]_0\(23),
      I2 => sel0(1),
      I3 => data4(23),
      I4 => sel0(0),
      O => \axi_rdata[23]_i_3_n_0\
    );
\axi_rdata[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[24]\,
      I1 => Q(24),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(24),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(24),
      O => \axi_rdata[24]_i_2_n_0\
    );
\axi_rdata[24]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(24),
      I1 => \axi_rdata_reg[31]_0\(24),
      I2 => sel0(1),
      I3 => data4(24),
      I4 => sel0(0),
      O => \axi_rdata[24]_i_3_n_0\
    );
\axi_rdata[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[25]\,
      I1 => Q(25),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(25),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(25),
      O => \axi_rdata[25]_i_2_n_0\
    );
\axi_rdata[25]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(25),
      I1 => \axi_rdata_reg[31]_0\(25),
      I2 => sel0(1),
      I3 => data4(25),
      I4 => sel0(0),
      O => \axi_rdata[25]_i_3_n_0\
    );
\axi_rdata[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[26]\,
      I1 => Q(26),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(26),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(26),
      O => \axi_rdata[26]_i_2_n_0\
    );
\axi_rdata[26]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(26),
      I1 => \axi_rdata_reg[31]_0\(26),
      I2 => sel0(1),
      I3 => data4(26),
      I4 => sel0(0),
      O => \axi_rdata[26]_i_3_n_0\
    );
\axi_rdata[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[27]\,
      I1 => Q(27),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(27),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(27),
      O => \axi_rdata[27]_i_2_n_0\
    );
\axi_rdata[27]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(27),
      I1 => \axi_rdata_reg[31]_0\(27),
      I2 => sel0(1),
      I3 => data4(27),
      I4 => sel0(0),
      O => \axi_rdata[27]_i_3_n_0\
    );
\axi_rdata[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[28]\,
      I1 => Q(28),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(28),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(28),
      O => \axi_rdata[28]_i_2_n_0\
    );
\axi_rdata[28]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(28),
      I1 => \axi_rdata_reg[31]_0\(28),
      I2 => sel0(1),
      I3 => data4(28),
      I4 => sel0(0),
      O => \axi_rdata[28]_i_3_n_0\
    );
\axi_rdata[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[29]\,
      I1 => Q(29),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(29),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(29),
      O => \axi_rdata[29]_i_2_n_0\
    );
\axi_rdata[29]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(29),
      I1 => \axi_rdata_reg[31]_0\(29),
      I2 => sel0(1),
      I3 => data4(29),
      I4 => sel0(0),
      O => \axi_rdata[29]_i_3_n_0\
    );
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[2]\,
      I1 => Q(2),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(2),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(2),
      O => \axi_rdata[2]_i_2_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(2),
      I1 => \axi_rdata_reg[31]_0\(2),
      I2 => sel0(1),
      I3 => data4(2),
      I4 => sel0(0),
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[30]\,
      I1 => Q(30),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(30),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(30),
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata[30]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(30),
      I1 => \axi_rdata_reg[31]_0\(30),
      I2 => sel0(1),
      I3 => data4(30),
      I4 => sel0(0),
      O => \axi_rdata[30]_i_3_n_0\
    );
\axi_rdata[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[31]\,
      I1 => Q(31),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(31),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(31),
      O => \axi_rdata[31]_i_3_n_0\
    );
\axi_rdata[31]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(31),
      I1 => \axi_rdata_reg[31]_0\(31),
      I2 => sel0(1),
      I3 => data4(31),
      I4 => sel0(0),
      O => \axi_rdata[31]_i_4_n_0\
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[3]\,
      I1 => Q(3),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(3),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(3),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(3),
      I1 => \axi_rdata_reg[31]_0\(3),
      I2 => sel0(1),
      I3 => data4(3),
      I4 => sel0(0),
      O => \axi_rdata[3]_i_3_n_0\
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[4]\,
      I1 => Q(4),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(4),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(4),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(4),
      I1 => \axi_rdata_reg[31]_0\(4),
      I2 => sel0(1),
      I3 => data4(4),
      I4 => sel0(0),
      O => \axi_rdata[4]_i_3_n_0\
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[5]\,
      I1 => Q(5),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(5),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(5),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[5]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(5),
      I1 => \axi_rdata_reg[31]_0\(5),
      I2 => sel0(1),
      I3 => data4(5),
      I4 => sel0(0),
      O => \axi_rdata[5]_i_3_n_0\
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[6]\,
      I1 => Q(6),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(6),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(6),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(6),
      I1 => \axi_rdata_reg[31]_0\(6),
      I2 => sel0(1),
      I3 => data4(6),
      I4 => sel0(0),
      O => \axi_rdata[6]_i_3_n_0\
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[7]\,
      I1 => Q(7),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(7),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(7),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(7),
      I1 => \axi_rdata_reg[31]_0\(7),
      I2 => sel0(1),
      I3 => data4(7),
      I4 => sel0(0),
      O => \axi_rdata[7]_i_3_n_0\
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[8]\,
      I1 => Q(8),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(8),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(8),
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[8]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(8),
      I1 => \axi_rdata_reg[31]_0\(8),
      I2 => sel0(1),
      I3 => data4(8),
      I4 => sel0(0),
      O => \axi_rdata[8]_i_3_n_0\
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \acc_reg_n_0_[9]\,
      I1 => Q(9),
      I2 => sel0(1),
      I3 => \mplier_reg[31]_0\(9),
      I4 => sel0(0),
      I5 => \mcand_reg[31]_0\(9),
      O => \axi_rdata[9]_i_2_n_0\
    );
\axi_rdata[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0CFC0"
    )
        port map (
      I0 => \axi_rdata_reg[31]\(9),
      I1 => \axi_rdata_reg[31]_0\(9),
      I2 => sel0(1),
      I3 => data4(9),
      I4 => sel0(0),
      O => \axi_rdata[9]_i_3_n_0\
    );
\axi_rdata_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[0]_i_2_n_0\,
      I1 => \axi_rdata[0]_i_3_n_0\,
      O => D(0),
      S => sel0(2)
    );
\axi_rdata_reg[10]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[10]_i_2_n_0\,
      I1 => \axi_rdata[10]_i_3_n_0\,
      O => D(10),
      S => sel0(2)
    );
\axi_rdata_reg[11]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[11]_i_2_n_0\,
      I1 => \axi_rdata[11]_i_3_n_0\,
      O => D(11),
      S => sel0(2)
    );
\axi_rdata_reg[12]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[12]_i_2_n_0\,
      I1 => \axi_rdata[12]_i_3_n_0\,
      O => D(12),
      S => sel0(2)
    );
\axi_rdata_reg[13]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[13]_i_2_n_0\,
      I1 => \axi_rdata[13]_i_3_n_0\,
      O => D(13),
      S => sel0(2)
    );
\axi_rdata_reg[14]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[14]_i_2_n_0\,
      I1 => \axi_rdata[14]_i_3_n_0\,
      O => D(14),
      S => sel0(2)
    );
\axi_rdata_reg[15]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[15]_i_2_n_0\,
      I1 => \axi_rdata[15]_i_3_n_0\,
      O => D(15),
      S => sel0(2)
    );
\axi_rdata_reg[16]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[16]_i_2_n_0\,
      I1 => \axi_rdata[16]_i_3_n_0\,
      O => D(16),
      S => sel0(2)
    );
\axi_rdata_reg[17]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[17]_i_2_n_0\,
      I1 => \axi_rdata[17]_i_3_n_0\,
      O => D(17),
      S => sel0(2)
    );
\axi_rdata_reg[18]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[18]_i_2_n_0\,
      I1 => \axi_rdata[18]_i_3_n_0\,
      O => D(18),
      S => sel0(2)
    );
\axi_rdata_reg[19]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[19]_i_2_n_0\,
      I1 => \axi_rdata[19]_i_3_n_0\,
      O => D(19),
      S => sel0(2)
    );
\axi_rdata_reg[1]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[1]_i_2_n_0\,
      I1 => \axi_rdata[1]_i_3_n_0\,
      O => D(1),
      S => sel0(2)
    );
\axi_rdata_reg[20]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[20]_i_2_n_0\,
      I1 => \axi_rdata[20]_i_3_n_0\,
      O => D(20),
      S => sel0(2)
    );
\axi_rdata_reg[21]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[21]_i_2_n_0\,
      I1 => \axi_rdata[21]_i_3_n_0\,
      O => D(21),
      S => sel0(2)
    );
\axi_rdata_reg[22]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[22]_i_2_n_0\,
      I1 => \axi_rdata[22]_i_3_n_0\,
      O => D(22),
      S => sel0(2)
    );
\axi_rdata_reg[23]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[23]_i_2_n_0\,
      I1 => \axi_rdata[23]_i_3_n_0\,
      O => D(23),
      S => sel0(2)
    );
\axi_rdata_reg[24]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[24]_i_2_n_0\,
      I1 => \axi_rdata[24]_i_3_n_0\,
      O => D(24),
      S => sel0(2)
    );
\axi_rdata_reg[25]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[25]_i_2_n_0\,
      I1 => \axi_rdata[25]_i_3_n_0\,
      O => D(25),
      S => sel0(2)
    );
\axi_rdata_reg[26]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[26]_i_2_n_0\,
      I1 => \axi_rdata[26]_i_3_n_0\,
      O => D(26),
      S => sel0(2)
    );
\axi_rdata_reg[27]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[27]_i_2_n_0\,
      I1 => \axi_rdata[27]_i_3_n_0\,
      O => D(27),
      S => sel0(2)
    );
\axi_rdata_reg[28]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[28]_i_2_n_0\,
      I1 => \axi_rdata[28]_i_3_n_0\,
      O => D(28),
      S => sel0(2)
    );
\axi_rdata_reg[29]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[29]_i_2_n_0\,
      I1 => \axi_rdata[29]_i_3_n_0\,
      O => D(29),
      S => sel0(2)
    );
\axi_rdata_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[2]_i_2_n_0\,
      I1 => \axi_rdata[2]_i_3_n_0\,
      O => D(2),
      S => sel0(2)
    );
\axi_rdata_reg[30]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[30]_i_2_n_0\,
      I1 => \axi_rdata[30]_i_3_n_0\,
      O => D(30),
      S => sel0(2)
    );
\axi_rdata_reg[31]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[31]_i_3_n_0\,
      I1 => \axi_rdata[31]_i_4_n_0\,
      O => D(31),
      S => sel0(2)
    );
\axi_rdata_reg[3]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[3]_i_2_n_0\,
      I1 => \axi_rdata[3]_i_3_n_0\,
      O => D(3),
      S => sel0(2)
    );
\axi_rdata_reg[4]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[4]_i_2_n_0\,
      I1 => \axi_rdata[4]_i_3_n_0\,
      O => D(4),
      S => sel0(2)
    );
\axi_rdata_reg[5]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[5]_i_2_n_0\,
      I1 => \axi_rdata[5]_i_3_n_0\,
      O => D(5),
      S => sel0(2)
    );
\axi_rdata_reg[6]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[6]_i_2_n_0\,
      I1 => \axi_rdata[6]_i_3_n_0\,
      O => D(6),
      S => sel0(2)
    );
\axi_rdata_reg[7]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[7]_i_2_n_0\,
      I1 => \axi_rdata[7]_i_3_n_0\,
      O => D(7),
      S => sel0(2)
    );
\axi_rdata_reg[8]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[8]_i_2_n_0\,
      I1 => \axi_rdata[8]_i_3_n_0\,
      O => D(8),
      S => sel0(2)
    );
\axi_rdata_reg[9]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \axi_rdata[9]_i_2_n_0\,
      I1 => \axi_rdata[9]_i_3_n_0\,
      O => D(9),
      S => sel0(2)
    );
\count[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[0]\,
      O => \count[0]_i_1_n_0\
    );
\count[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[0]\,
      O => count(1)
    );
\count[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[2]\,
      I2 => \count_reg_n_0_[1]\,
      I3 => \count_reg_n_0_[0]\,
      O => count(2)
    );
\count[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[3]\,
      I2 => \count_reg_n_0_[2]\,
      I3 => \count_reg_n_0_[0]\,
      I4 => \count_reg_n_0_[1]\,
      O => count(3)
    );
\count[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[4]\,
      I2 => \count_reg_n_0_[3]\,
      I3 => \count_reg_n_0_[1]\,
      I4 => \count_reg_n_0_[0]\,
      I5 => \count_reg_n_0_[2]\,
      O => count(4)
    );
\count[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF202020"
    )
        port map (
      I0 => Q(0),
      I1 => start_d,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \count[5]_i_3_n_0\,
      I4 => p_1_in_0(1),
      O => \count[5]_i_1_n_0\
    );
\count[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8888288888888888"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => \count_reg_n_0_[5]\,
      I2 => \count_reg_n_0_[4]\,
      I3 => \count_reg_n_0_[2]\,
      I4 => \count[5]_i_4_n_0\,
      I5 => \count_reg_n_0_[3]\,
      O => count(5)
    );
\count[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF7FFFFFFFFFFFFF"
    )
        port map (
      I0 => \count_reg_n_0_[0]\,
      I1 => \count_reg_n_0_[1]\,
      I2 => \count_reg_n_0_[2]\,
      I3 => \count_reg_n_0_[5]\,
      I4 => \count_reg_n_0_[3]\,
      I5 => \count_reg_n_0_[4]\,
      O => \count[5]_i_3_n_0\
    );
\count[5]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \count_reg_n_0_[1]\,
      I1 => \count_reg_n_0_[0]\,
      O => \count[5]_i_4_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => \count[0]_i_1_n_0\,
      Q => \count_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\count_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => count(1),
      Q => \count_reg_n_0_[1]\,
      R => \^sr\(0)
    );
\count_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => count(2),
      Q => \count_reg_n_0_[2]\,
      R => \^sr\(0)
    );
\count_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => count(3),
      Q => \count_reg_n_0_[3]\,
      R => \^sr\(0)
    );
\count_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => count(4),
      Q => \count_reg_n_0_[4]\,
      R => \^sr\(0)
    );
\count_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \count[5]_i_1_n_0\,
      D => count(5),
      Q => \count_reg_n_0_[5]\,
      R => \^sr\(0)
    );
done_reg_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FBFFAAAA"
    )
        port map (
      I0 => done_reg,
      I1 => Q(0),
      I2 => start_d,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      I4 => data5(0),
      O => done_reg_i_1_n_0
    );
done_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => done_reg_i_1_n_0,
      Q => data5(0),
      R => \^sr\(0)
    );
\mcand[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \mcand_reg[31]_0\(0),
      O => mcand(0)
    );
\mcand[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(10),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(10),
      I3 => p_1_in_0(1),
      O => mcand(10)
    );
\mcand[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(11),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(11),
      I3 => p_1_in_0(1),
      O => mcand(11)
    );
\mcand[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(12),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(12),
      I3 => p_1_in_0(1),
      O => mcand(12)
    );
\mcand[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(13),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(13),
      I3 => p_1_in_0(1),
      O => mcand(13)
    );
\mcand[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(14),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(14),
      I3 => p_1_in_0(1),
      O => mcand(14)
    );
\mcand[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(15),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(15),
      I3 => p_1_in_0(1),
      O => mcand(15)
    );
\mcand[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(16),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(16),
      I3 => p_1_in_0(1),
      O => mcand(16)
    );
\mcand[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(17),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(17),
      I3 => p_1_in_0(1),
      O => mcand(17)
    );
\mcand[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(18),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(18),
      I3 => p_1_in_0(1),
      O => mcand(18)
    );
\mcand[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(19),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(19),
      I3 => p_1_in_0(1),
      O => mcand(19)
    );
\mcand[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(1),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(1),
      I3 => p_1_in_0(1),
      O => mcand(1)
    );
\mcand[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(20),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(20),
      I3 => p_1_in_0(1),
      O => mcand(20)
    );
\mcand[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(21),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(21),
      I3 => p_1_in_0(1),
      O => mcand(21)
    );
\mcand[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(22),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(22),
      I3 => p_1_in_0(1),
      O => mcand(22)
    );
\mcand[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(23),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(23),
      I3 => p_1_in_0(1),
      O => mcand(23)
    );
\mcand[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(24),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(24),
      I3 => p_1_in_0(1),
      O => mcand(24)
    );
\mcand[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(25),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(25),
      I3 => p_1_in_0(1),
      O => mcand(25)
    );
\mcand[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(26),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(26),
      I3 => p_1_in_0(1),
      O => mcand(26)
    );
\mcand[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(27),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(27),
      I3 => p_1_in_0(1),
      O => mcand(27)
    );
\mcand[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(28),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(28),
      I3 => p_1_in_0(1),
      O => mcand(28)
    );
\mcand[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(29),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(29),
      I3 => p_1_in_0(1),
      O => mcand(29)
    );
\mcand[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(2),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(2),
      I3 => p_1_in_0(1),
      O => mcand(2)
    );
\mcand[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(30),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(30),
      I3 => p_1_in_0(1),
      O => mcand(30)
    );
\mcand[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(31),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(31),
      I3 => p_1_in_0(1),
      O => mcand(31)
    );
\mcand[32]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(32),
      O => mcand(32)
    );
\mcand[33]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(33),
      O => mcand(33)
    );
\mcand[34]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(34),
      O => mcand(34)
    );
\mcand[35]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(35),
      O => mcand(35)
    );
\mcand[36]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(36),
      O => mcand(36)
    );
\mcand[37]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(37),
      O => mcand(37)
    );
\mcand[38]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(38),
      O => mcand(38)
    );
\mcand[39]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(39),
      O => mcand(39)
    );
\mcand[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(3),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(3),
      I3 => p_1_in_0(1),
      O => mcand(3)
    );
\mcand[40]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(40),
      O => mcand(40)
    );
\mcand[41]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(41),
      O => mcand(41)
    );
\mcand[42]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(42),
      O => mcand(42)
    );
\mcand[43]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(43),
      O => mcand(43)
    );
\mcand[44]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(44),
      O => mcand(44)
    );
\mcand[45]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(45),
      O => mcand(45)
    );
\mcand[46]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(46),
      O => mcand(46)
    );
\mcand[47]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(47),
      O => mcand(47)
    );
\mcand[48]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(48),
      O => mcand(48)
    );
\mcand[49]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(49),
      O => mcand(49)
    );
\mcand[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(4),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(4),
      I3 => p_1_in_0(1),
      O => mcand(4)
    );
\mcand[50]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(50),
      O => mcand(50)
    );
\mcand[51]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(51),
      O => mcand(51)
    );
\mcand[52]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(52),
      O => mcand(52)
    );
\mcand[53]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(53),
      O => mcand(53)
    );
\mcand[54]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(54),
      O => mcand(54)
    );
\mcand[55]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(55),
      O => mcand(55)
    );
\mcand[56]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(56),
      O => mcand(56)
    );
\mcand[57]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(57),
      O => mcand(57)
    );
\mcand[58]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(58),
      O => mcand(58)
    );
\mcand[59]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(59),
      O => mcand(59)
    );
\mcand[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(5),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(5),
      I3 => p_1_in_0(1),
      O => mcand(5)
    );
\mcand[60]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(60),
      O => mcand(60)
    );
\mcand[61]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(61),
      O => mcand(61)
    );
\mcand[62]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(62),
      O => mcand(62)
    );
\mcand[63]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => in9(63),
      O => mcand(63)
    );
\mcand[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(6),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(6),
      I3 => p_1_in_0(1),
      O => mcand(6)
    );
\mcand[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(7),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(7),
      I3 => p_1_in_0(1),
      O => mcand(7)
    );
\mcand[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(8),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(8),
      I3 => p_1_in_0(1),
      O => mcand(8)
    );
\mcand[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mcand_reg[31]_0\(9),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => in9(9),
      I3 => p_1_in_0(1),
      O => mcand(9)
    );
\mcand_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(0),
      Q => in9(1),
      R => \^sr\(0)
    );
\mcand_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(10),
      Q => in9(11),
      R => \^sr\(0)
    );
\mcand_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(11),
      Q => in9(12),
      R => \^sr\(0)
    );
\mcand_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(12),
      Q => in9(13),
      R => \^sr\(0)
    );
\mcand_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(13),
      Q => in9(14),
      R => \^sr\(0)
    );
\mcand_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(14),
      Q => in9(15),
      R => \^sr\(0)
    );
\mcand_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(15),
      Q => in9(16),
      R => \^sr\(0)
    );
\mcand_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(16),
      Q => in9(17),
      R => \^sr\(0)
    );
\mcand_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(17),
      Q => in9(18),
      R => \^sr\(0)
    );
\mcand_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(18),
      Q => in9(19),
      R => \^sr\(0)
    );
\mcand_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(19),
      Q => in9(20),
      R => \^sr\(0)
    );
\mcand_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(1),
      Q => in9(2),
      R => \^sr\(0)
    );
\mcand_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(20),
      Q => in9(21),
      R => \^sr\(0)
    );
\mcand_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(21),
      Q => in9(22),
      R => \^sr\(0)
    );
\mcand_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(22),
      Q => in9(23),
      R => \^sr\(0)
    );
\mcand_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(23),
      Q => in9(24),
      R => \^sr\(0)
    );
\mcand_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(24),
      Q => in9(25),
      R => \^sr\(0)
    );
\mcand_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(25),
      Q => in9(26),
      R => \^sr\(0)
    );
\mcand_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(26),
      Q => in9(27),
      R => \^sr\(0)
    );
\mcand_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(27),
      Q => in9(28),
      R => \^sr\(0)
    );
\mcand_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(28),
      Q => in9(29),
      R => \^sr\(0)
    );
\mcand_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(29),
      Q => in9(30),
      R => \^sr\(0)
    );
\mcand_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(2),
      Q => in9(3),
      R => \^sr\(0)
    );
\mcand_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(30),
      Q => in9(31),
      R => \^sr\(0)
    );
\mcand_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(31),
      Q => in9(32),
      R => \^sr\(0)
    );
\mcand_reg[32]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(32),
      Q => in9(33),
      R => \^sr\(0)
    );
\mcand_reg[33]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(33),
      Q => in9(34),
      R => \^sr\(0)
    );
\mcand_reg[34]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(34),
      Q => in9(35),
      R => \^sr\(0)
    );
\mcand_reg[35]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(35),
      Q => in9(36),
      R => \^sr\(0)
    );
\mcand_reg[36]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(36),
      Q => in9(37),
      R => \^sr\(0)
    );
\mcand_reg[37]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(37),
      Q => in9(38),
      R => \^sr\(0)
    );
\mcand_reg[38]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(38),
      Q => in9(39),
      R => \^sr\(0)
    );
\mcand_reg[39]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(39),
      Q => in9(40),
      R => \^sr\(0)
    );
\mcand_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(3),
      Q => in9(4),
      R => \^sr\(0)
    );
\mcand_reg[40]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(40),
      Q => in9(41),
      R => \^sr\(0)
    );
\mcand_reg[41]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(41),
      Q => in9(42),
      R => \^sr\(0)
    );
\mcand_reg[42]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(42),
      Q => in9(43),
      R => \^sr\(0)
    );
\mcand_reg[43]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(43),
      Q => in9(44),
      R => \^sr\(0)
    );
\mcand_reg[44]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(44),
      Q => in9(45),
      R => \^sr\(0)
    );
\mcand_reg[45]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(45),
      Q => in9(46),
      R => \^sr\(0)
    );
\mcand_reg[46]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(46),
      Q => in9(47),
      R => \^sr\(0)
    );
\mcand_reg[47]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(47),
      Q => in9(48),
      R => \^sr\(0)
    );
\mcand_reg[48]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(48),
      Q => in9(49),
      R => \^sr\(0)
    );
\mcand_reg[49]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(49),
      Q => in9(50),
      R => \^sr\(0)
    );
\mcand_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(4),
      Q => in9(5),
      R => \^sr\(0)
    );
\mcand_reg[50]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(50),
      Q => in9(51),
      R => \^sr\(0)
    );
\mcand_reg[51]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(51),
      Q => in9(52),
      R => \^sr\(0)
    );
\mcand_reg[52]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(52),
      Q => in9(53),
      R => \^sr\(0)
    );
\mcand_reg[53]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(53),
      Q => in9(54),
      R => \^sr\(0)
    );
\mcand_reg[54]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(54),
      Q => in9(55),
      R => \^sr\(0)
    );
\mcand_reg[55]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(55),
      Q => in9(56),
      R => \^sr\(0)
    );
\mcand_reg[56]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(56),
      Q => in9(57),
      R => \^sr\(0)
    );
\mcand_reg[57]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(57),
      Q => in9(58),
      R => \^sr\(0)
    );
\mcand_reg[58]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(58),
      Q => in9(59),
      R => \^sr\(0)
    );
\mcand_reg[59]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(59),
      Q => in9(60),
      R => \^sr\(0)
    );
\mcand_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(5),
      Q => in9(6),
      R => \^sr\(0)
    );
\mcand_reg[60]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(60),
      Q => in9(61),
      R => \^sr\(0)
    );
\mcand_reg[61]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(61),
      Q => in9(62),
      R => \^sr\(0)
    );
\mcand_reg[62]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(62),
      Q => in9(63),
      R => \^sr\(0)
    );
\mcand_reg[63]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(63),
      Q => \mcand_reg_n_0_[63]\,
      R => \^sr\(0)
    );
\mcand_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(6),
      Q => in9(7),
      R => \^sr\(0)
    );
\mcand_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(7),
      Q => in9(8),
      R => \^sr\(0)
    );
\mcand_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(8),
      Q => in9(9),
      R => \^sr\(0)
    );
\mcand_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mcand(9),
      Q => in9(10),
      R => \^sr\(0)
    );
\mplier[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(0),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(1),
      I3 => p_1_in_0(1),
      O => mplier_0(0)
    );
\mplier[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(10),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(11),
      I3 => p_1_in_0(1),
      O => mplier_0(10)
    );
\mplier[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(11),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(12),
      I3 => p_1_in_0(1),
      O => mplier_0(11)
    );
\mplier[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(12),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(13),
      I3 => p_1_in_0(1),
      O => mplier_0(12)
    );
\mplier[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(13),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(14),
      I3 => p_1_in_0(1),
      O => mplier_0(13)
    );
\mplier[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(14),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(15),
      I3 => p_1_in_0(1),
      O => mplier_0(14)
    );
\mplier[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(15),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(16),
      I3 => p_1_in_0(1),
      O => mplier_0(15)
    );
\mplier[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(16),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(17),
      I3 => p_1_in_0(1),
      O => mplier_0(16)
    );
\mplier[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(17),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(18),
      I3 => p_1_in_0(1),
      O => mplier_0(17)
    );
\mplier[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(18),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(19),
      I3 => p_1_in_0(1),
      O => mplier_0(18)
    );
\mplier[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(19),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(20),
      I3 => p_1_in_0(1),
      O => mplier_0(19)
    );
\mplier[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(1),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(2),
      I3 => p_1_in_0(1),
      O => mplier_0(1)
    );
\mplier[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(20),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(21),
      I3 => p_1_in_0(1),
      O => mplier_0(20)
    );
\mplier[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(21),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(22),
      I3 => p_1_in_0(1),
      O => mplier_0(21)
    );
\mplier[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(22),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(23),
      I3 => p_1_in_0(1),
      O => mplier_0(22)
    );
\mplier[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(23),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(24),
      I3 => p_1_in_0(1),
      O => mplier_0(23)
    );
\mplier[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(24),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(25),
      I3 => p_1_in_0(1),
      O => mplier_0(24)
    );
\mplier[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(25),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(26),
      I3 => p_1_in_0(1),
      O => mplier_0(25)
    );
\mplier[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(26),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(27),
      I3 => p_1_in_0(1),
      O => mplier_0(26)
    );
\mplier[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(27),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(28),
      I3 => p_1_in_0(1),
      O => mplier_0(27)
    );
\mplier[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(28),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(29),
      I3 => p_1_in_0(1),
      O => mplier_0(28)
    );
\mplier[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(29),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(30),
      I3 => p_1_in_0(1),
      O => mplier_0(29)
    );
\mplier[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(2),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(3),
      I3 => p_1_in_0(1),
      O => mplier_0(2)
    );
\mplier[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(30),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(31),
      I3 => p_1_in_0(1),
      O => mplier_0(30)
    );
\mplier[31]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AEAA"
    )
        port map (
      I0 => p_1_in_0(1),
      I1 => Q(0),
      I2 => start_d,
      I3 => \FSM_onehot_state_reg_n_0_[0]\,
      O => \mplier[31]_i_1_n_0\
    );
\mplier[31]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \mplier_reg[31]_0\(31),
      O => mplier_0(31)
    );
\mplier[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(3),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(4),
      I3 => p_1_in_0(1),
      O => mplier_0(3)
    );
\mplier[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(4),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(5),
      I3 => p_1_in_0(1),
      O => mplier_0(4)
    );
\mplier[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(5),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(6),
      I3 => p_1_in_0(1),
      O => mplier_0(5)
    );
\mplier[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(6),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(7),
      I3 => p_1_in_0(1),
      O => mplier_0(6)
    );
\mplier[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(7),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(8),
      I3 => p_1_in_0(1),
      O => mplier_0(7)
    );
\mplier[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(8),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(9),
      I3 => p_1_in_0(1),
      O => mplier_0(8)
    );
\mplier[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \mplier_reg[31]_0\(9),
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => mplier(10),
      I3 => p_1_in_0(1),
      O => mplier_0(9)
    );
\mplier_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(0),
      Q => \mplier_reg_n_0_[0]\,
      R => \^sr\(0)
    );
\mplier_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(10),
      Q => mplier(10),
      R => \^sr\(0)
    );
\mplier_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(11),
      Q => mplier(11),
      R => \^sr\(0)
    );
\mplier_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(12),
      Q => mplier(12),
      R => \^sr\(0)
    );
\mplier_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(13),
      Q => mplier(13),
      R => \^sr\(0)
    );
\mplier_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(14),
      Q => mplier(14),
      R => \^sr\(0)
    );
\mplier_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(15),
      Q => mplier(15),
      R => \^sr\(0)
    );
\mplier_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(16),
      Q => mplier(16),
      R => \^sr\(0)
    );
\mplier_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(17),
      Q => mplier(17),
      R => \^sr\(0)
    );
\mplier_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(18),
      Q => mplier(18),
      R => \^sr\(0)
    );
\mplier_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(19),
      Q => mplier(19),
      R => \^sr\(0)
    );
\mplier_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(1),
      Q => mplier(1),
      R => \^sr\(0)
    );
\mplier_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(20),
      Q => mplier(20),
      R => \^sr\(0)
    );
\mplier_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(21),
      Q => mplier(21),
      R => \^sr\(0)
    );
\mplier_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(22),
      Q => mplier(22),
      R => \^sr\(0)
    );
\mplier_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(23),
      Q => mplier(23),
      R => \^sr\(0)
    );
\mplier_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(24),
      Q => mplier(24),
      R => \^sr\(0)
    );
\mplier_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(25),
      Q => mplier(25),
      R => \^sr\(0)
    );
\mplier_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(26),
      Q => mplier(26),
      R => \^sr\(0)
    );
\mplier_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(27),
      Q => mplier(27),
      R => \^sr\(0)
    );
\mplier_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(28),
      Q => mplier(28),
      R => \^sr\(0)
    );
\mplier_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(29),
      Q => mplier(29),
      R => \^sr\(0)
    );
\mplier_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(2),
      Q => mplier(2),
      R => \^sr\(0)
    );
\mplier_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(30),
      Q => mplier(30),
      R => \^sr\(0)
    );
\mplier_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(31),
      Q => mplier(31),
      R => \^sr\(0)
    );
\mplier_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(3),
      Q => mplier(3),
      R => \^sr\(0)
    );
\mplier_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(4),
      Q => mplier(4),
      R => \^sr\(0)
    );
\mplier_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(5),
      Q => mplier(5),
      R => \^sr\(0)
    );
\mplier_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(6),
      Q => mplier(6),
      R => \^sr\(0)
    );
\mplier_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(7),
      Q => mplier(7),
      R => \^sr\(0)
    );
\mplier_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(8),
      Q => mplier(8),
      R => \^sr\(0)
    );
\mplier_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \mplier[31]_i_1_n_0\,
      D => mplier_0(9),
      Q => mplier(9),
      R => \^sr\(0)
    );
start_d_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => Q(0),
      Q => start_d,
      R => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI : entity is "mul32_ip_v1_0_S00_AXI";
end design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI;

architecture STRUCTURE of design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI is
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_wready\ : STD_LOGIC;
  signal aw_en_i_1_n_0 : STD_LOGIC;
  signal aw_en_reg_n_0 : STD_LOGIC;
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready0 : STD_LOGIC;
  signal \axi_awaddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_awaddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_awready0 : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal axi_wready0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal sel0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal slv_reg1 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg1[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[10]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[11]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[12]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[13]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[14]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[15]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[16]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[17]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[18]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[19]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[1]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[20]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[21]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[22]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[23]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[24]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[25]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[26]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[27]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[28]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[29]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[2]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[30]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[31]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[3]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[4]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[5]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[6]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[7]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[8]\ : STD_LOGIC;
  signal \slv_reg2_reg_n_0_[9]\ : STD_LOGIC;
  signal slv_reg6 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg6[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg6[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg7 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg7[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg7[7]_i_1_n_0\ : STD_LOGIC;
  signal slv_reg_rden : STD_LOGIC;
  signal \slv_reg_wren__2\ : STD_LOGIC;
  signal u_mul32_core_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of axi_arready_i_1 : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of axi_awready_i_2 : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of axi_rvalid_i_1 : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of axi_wready_i_1 : label is "soft_lutpair68";
begin
  S_AXI_ARREADY <= \^s_axi_arready\;
  S_AXI_AWREADY <= \^s_axi_awready\;
  S_AXI_WREADY <= \^s_axi_wready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
aw_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFFFBF00BF00BF00"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => s00_axi_awvalid,
      I2 => s00_axi_wvalid,
      I3 => aw_en_reg_n_0,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => aw_en_i_1_n_0
    );
aw_en_reg: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => aw_en_i_1_n_0,
      Q => aw_en_reg_n_0,
      S => u_mul32_core_n_0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(0),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(1),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => s00_axi_arvalid,
      I2 => \^s_axi_arready\,
      I3 => sel0(2),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => sel0(0),
      S => u_mul32_core_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => sel0(1),
      S => u_mul32_core_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDSE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => sel0(2),
      S => u_mul32_core_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      O => axi_arready0
    );
axi_arready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready0,
      Q => \^s_axi_arready\,
      R => u_mul32_core_n_0
    );
\axi_awaddr[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(0),
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s_axi_awready\,
      I5 => p_0_in(0),
      O => \axi_awaddr[2]_i_1_n_0\
    );
\axi_awaddr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(1),
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s_axi_awready\,
      I5 => p_0_in(1),
      O => \axi_awaddr[3]_i_1_n_0\
    );
\axi_awaddr[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFFF00008000"
    )
        port map (
      I0 => s00_axi_awaddr(2),
      I1 => aw_en_reg_n_0,
      I2 => s00_axi_wvalid,
      I3 => s00_axi_awvalid,
      I4 => \^s_axi_awready\,
      I5 => p_0_in(2),
      O => \axi_awaddr[4]_i_1_n_0\
    );
\axi_awaddr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[2]_i_1_n_0\,
      Q => p_0_in(0),
      R => u_mul32_core_n_0
    );
\axi_awaddr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[3]_i_1_n_0\,
      Q => p_0_in(1),
      R => u_mul32_core_n_0
    );
\axi_awaddr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_awaddr[4]_i_1_n_0\,
      Q => p_0_in(2),
      R => u_mul32_core_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => \^s_axi_awready\,
      O => axi_awready0
    );
axi_awready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready0,
      Q => \^s_axi_awready\,
      R => u_mul32_core_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFF80008000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_wvalid,
      I4 => s00_axi_bready,
      I5 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => u_mul32_core_n_0
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"08"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s00_axi_arvalid,
      I2 => \^s00_axi_rvalid\,
      O => slv_reg_rden
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => u_mul32_core_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => slv_reg_rden,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => u_mul32_core_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F8"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \^s_axi_arready\,
      I2 => \^s00_axi_rvalid\,
      I3 => s00_axi_rready,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => u_mul32_core_n_0
    );
axi_wready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => aw_en_reg_n_0,
      I1 => s00_axi_wvalid,
      I2 => s00_axi_awvalid,
      I3 => \^s_axi_wready\,
      O => axi_wready0
    );
axi_wready_reg: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_wready0,
      Q => \^s_axi_wready\,
      R => u_mul32_core_n_0
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(1),
      O => p_1_in(15)
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(2),
      O => p_1_in(23)
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(3),
      O => p_1_in(31)
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(0),
      O => p_1_in(7)
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(0),
      Q => slv_reg0(0),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(10),
      Q => slv_reg0(10),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(11),
      Q => slv_reg0(11),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(12),
      Q => slv_reg0(12),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(13),
      Q => slv_reg0(13),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(14),
      Q => slv_reg0(14),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(15),
      Q => slv_reg0(15),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(16),
      Q => slv_reg0(16),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(17),
      Q => slv_reg0(17),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(18),
      Q => slv_reg0(18),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(19),
      Q => slv_reg0(19),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(1),
      Q => slv_reg0(1),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(20),
      Q => slv_reg0(20),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(21),
      Q => slv_reg0(21),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(22),
      Q => slv_reg0(22),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(23),
      D => s00_axi_wdata(23),
      Q => slv_reg0(23),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(24),
      Q => slv_reg0(24),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(25),
      Q => slv_reg0(25),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(26),
      Q => slv_reg0(26),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(27),
      Q => slv_reg0(27),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(28),
      Q => slv_reg0(28),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(29),
      Q => slv_reg0(29),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(2),
      Q => slv_reg0(2),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(30),
      Q => slv_reg0(30),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(31),
      D => s00_axi_wdata(31),
      Q => slv_reg0(31),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(3),
      Q => slv_reg0(3),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(4),
      Q => slv_reg0(4),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(5),
      Q => slv_reg0(5),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(6),
      Q => slv_reg0(6),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(7),
      D => s00_axi_wdata(7),
      Q => slv_reg0(7),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(8),
      Q => slv_reg0(8),
      R => u_mul32_core_n_0
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => p_1_in(15),
      D => s00_axi_wdata(9),
      Q => slv_reg0(9),
      R => u_mul32_core_n_0
    );
\slv_reg1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(1),
      I4 => p_0_in(0),
      O => \slv_reg1[15]_i_1_n_0\
    );
\slv_reg1[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(2),
      I4 => p_0_in(0),
      O => \slv_reg1[23]_i_1_n_0\
    );
\slv_reg1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(3),
      I4 => p_0_in(0),
      O => \slv_reg1[31]_i_1_n_0\
    );
\slv_reg1[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(0),
      I4 => p_0_in(0),
      O => \slv_reg1[7]_i_1_n_0\
    );
\slv_reg1_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg1(0),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg1(10),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg1(11),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg1(12),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg1(13),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg1(14),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg1(15),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg1(16),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg1(17),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg1(18),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg1(19),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg1(1),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg1(20),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg1(21),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg1(22),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg1(23),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg1(24),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg1(25),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg1(26),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg1(27),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg1(28),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg1(29),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg1(2),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg1(30),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg1(31),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg1(3),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg1(4),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg1(5),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg1(6),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg1(7),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg1(8),
      R => u_mul32_core_n_0
    );
\slv_reg1_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg1(9),
      R => u_mul32_core_n_0
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(1),
      I4 => p_0_in(1),
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(2),
      I4 => p_0_in(1),
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(3),
      I4 => p_0_in(1),
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => s00_axi_awvalid,
      I1 => \^s_axi_awready\,
      I2 => \^s_axi_wready\,
      I3 => s00_axi_wvalid,
      O => \slv_reg_wren__2\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(2),
      I2 => p_0_in(0),
      I3 => s00_axi_wstrb(0),
      I4 => p_0_in(1),
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg2(0),
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \slv_reg2_reg_n_0_[10]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \slv_reg2_reg_n_0_[11]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \slv_reg2_reg_n_0_[12]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \slv_reg2_reg_n_0_[13]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => \slv_reg2_reg_n_0_[14]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => \slv_reg2_reg_n_0_[15]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => \slv_reg2_reg_n_0_[16]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => \slv_reg2_reg_n_0_[17]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => \slv_reg2_reg_n_0_[18]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => \slv_reg2_reg_n_0_[19]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \slv_reg2_reg_n_0_[1]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => \slv_reg2_reg_n_0_[20]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => \slv_reg2_reg_n_0_[21]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => \slv_reg2_reg_n_0_[22]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => \slv_reg2_reg_n_0_[23]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => \slv_reg2_reg_n_0_[24]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => \slv_reg2_reg_n_0_[25]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => \slv_reg2_reg_n_0_[26]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => \slv_reg2_reg_n_0_[27]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => \slv_reg2_reg_n_0_[28]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => \slv_reg2_reg_n_0_[29]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \slv_reg2_reg_n_0_[2]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => \slv_reg2_reg_n_0_[30]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => \slv_reg2_reg_n_0_[31]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \slv_reg2_reg_n_0_[3]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \slv_reg2_reg_n_0_[4]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \slv_reg2_reg_n_0_[5]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \slv_reg2_reg_n_0_[6]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \slv_reg2_reg_n_0_[7]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \slv_reg2_reg_n_0_[8]\,
      R => u_mul32_core_n_0
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \slv_reg2_reg_n_0_[9]\,
      R => u_mul32_core_n_0
    );
\slv_reg6[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(1),
      I4 => p_0_in(2),
      O => \slv_reg6[15]_i_1_n_0\
    );
\slv_reg6[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(2),
      I4 => p_0_in(2),
      O => \slv_reg6[23]_i_1_n_0\
    );
\slv_reg6[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(3),
      I4 => p_0_in(2),
      O => \slv_reg6[31]_i_1_n_0\
    );
\slv_reg6[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(0),
      I2 => p_0_in(1),
      I3 => s00_axi_wstrb(0),
      I4 => p_0_in(2),
      O => \slv_reg6[7]_i_1_n_0\
    );
\slv_reg6_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg6(0),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg6(10),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg6(11),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg6(12),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg6(13),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg6(14),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg6(15),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg6(16),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg6(17),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg6(18),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg6(19),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg6(1),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg6(20),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg6(21),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg6(22),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg6(23),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg6(24),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg6(25),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg6(26),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg6(27),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg6(28),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg6(29),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg6(2),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg6(30),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg6(31),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg6(3),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg6(4),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg6(5),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg6(6),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg6(7),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg6(8),
      R => u_mul32_core_n_0
    );
\slv_reg6_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg6[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg6(9),
      R => u_mul32_core_n_0
    );
\slv_reg7[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(1),
      O => \slv_reg7[15]_i_1_n_0\
    );
\slv_reg7[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(2),
      O => \slv_reg7[23]_i_1_n_0\
    );
\slv_reg7[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(3),
      O => \slv_reg7[31]_i_1_n_0\
    );
\slv_reg7[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \slv_reg_wren__2\,
      I1 => p_0_in(1),
      I2 => p_0_in(0),
      I3 => p_0_in(2),
      I4 => s00_axi_wstrb(0),
      O => \slv_reg7[7]_i_1_n_0\
    );
\slv_reg7_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg7(0),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg7(10),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg7(11),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg7(12),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg7(13),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg7(14),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg7(15),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg7(16),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg7(17),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg7(18),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg7(19),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg7(1),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg7(20),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg7(21),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg7(22),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg7(23),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg7(24),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg7(25),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg7(26),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg7(27),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg7(28),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg7(29),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg7(2),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg7(30),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg7(31),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg7(3),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg7(4),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg7(5),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg7(6),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg7(7),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg7(8),
      R => u_mul32_core_n_0
    );
\slv_reg7_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => s00_axi_aclk,
      CE => \slv_reg7[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg7(9),
      R => u_mul32_core_n_0
    );
u_mul32_core: entity work.design_1_mul32_ip_0_0_mul32_core
     port map (
      D(31 downto 0) => reg_data_out(31 downto 0),
      Q(31) => \slv_reg2_reg_n_0_[31]\,
      Q(30) => \slv_reg2_reg_n_0_[30]\,
      Q(29) => \slv_reg2_reg_n_0_[29]\,
      Q(28) => \slv_reg2_reg_n_0_[28]\,
      Q(27) => \slv_reg2_reg_n_0_[27]\,
      Q(26) => \slv_reg2_reg_n_0_[26]\,
      Q(25) => \slv_reg2_reg_n_0_[25]\,
      Q(24) => \slv_reg2_reg_n_0_[24]\,
      Q(23) => \slv_reg2_reg_n_0_[23]\,
      Q(22) => \slv_reg2_reg_n_0_[22]\,
      Q(21) => \slv_reg2_reg_n_0_[21]\,
      Q(20) => \slv_reg2_reg_n_0_[20]\,
      Q(19) => \slv_reg2_reg_n_0_[19]\,
      Q(18) => \slv_reg2_reg_n_0_[18]\,
      Q(17) => \slv_reg2_reg_n_0_[17]\,
      Q(16) => \slv_reg2_reg_n_0_[16]\,
      Q(15) => \slv_reg2_reg_n_0_[15]\,
      Q(14) => \slv_reg2_reg_n_0_[14]\,
      Q(13) => \slv_reg2_reg_n_0_[13]\,
      Q(12) => \slv_reg2_reg_n_0_[12]\,
      Q(11) => \slv_reg2_reg_n_0_[11]\,
      Q(10) => \slv_reg2_reg_n_0_[10]\,
      Q(9) => \slv_reg2_reg_n_0_[9]\,
      Q(8) => \slv_reg2_reg_n_0_[8]\,
      Q(7) => \slv_reg2_reg_n_0_[7]\,
      Q(6) => \slv_reg2_reg_n_0_[6]\,
      Q(5) => \slv_reg2_reg_n_0_[5]\,
      Q(4) => \slv_reg2_reg_n_0_[4]\,
      Q(3) => \slv_reg2_reg_n_0_[3]\,
      Q(2) => \slv_reg2_reg_n_0_[2]\,
      Q(1) => \slv_reg2_reg_n_0_[1]\,
      Q(0) => slv_reg2(0),
      SR(0) => u_mul32_core_n_0,
      \axi_rdata_reg[31]\(31 downto 0) => slv_reg7(31 downto 0),
      \axi_rdata_reg[31]_0\(31 downto 0) => slv_reg6(31 downto 0),
      \mcand_reg[31]_0\(31 downto 0) => slv_reg0(31 downto 0),
      \mplier_reg[31]_0\(31 downto 0) => slv_reg1(31 downto 0),
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sel0(2 downto 0) => sel0(2 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mul32_ip_0_0_mul32_ip_v1_0 is
  port (
    S_AXI_AWREADY : out STD_LOGIC;
    S_AXI_WREADY : out STD_LOGIC;
    S_AXI_ARREADY : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_mul32_ip_0_0_mul32_ip_v1_0 : entity is "mul32_ip_v1_0";
end design_1_mul32_ip_0_0_mul32_ip_v1_0;

architecture STRUCTURE of design_1_mul32_ip_0_0_mul32_ip_v1_0 is
begin
mul32_ip_v1_0_S00_AXI_inst: entity work.design_1_mul32_ip_0_0_mul32_ip_v1_0_S00_AXI
     port map (
      S_AXI_ARREADY => S_AXI_ARREADY,
      S_AXI_AWREADY => S_AXI_AWREADY,
      S_AXI_WREADY => S_AXI_WREADY,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_mul32_ip_0_0 is
  port (
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_mul32_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_mul32_ip_0_0 : entity is "design_1_mul32_ip_0_0,mul32_ip_v1_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_mul32_ip_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_1_mul32_ip_0_0 : entity is "mul32_ip_v1_0,Vivado 2022.2";
end design_1_mul32_ip_0_0;

architecture STRUCTURE of design_1_mul32_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_aclk_0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 8, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_aclk_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_mul32_ip_0_0_mul32_ip_v1_0
     port map (
      S_AXI_ARREADY => s00_axi_arready,
      S_AXI_AWREADY => s00_axi_awready,
      S_AXI_WREADY => s00_axi_wready,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
end STRUCTURE;
