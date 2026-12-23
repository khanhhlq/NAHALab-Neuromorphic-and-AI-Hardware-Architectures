-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
-- Date        : Sat Aug 29 05:45:20 2026
-- Host        : MSI running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               d:/_Workspace/Research/AI_HUY/11.CNN_KR260/cnn_kr260/cnn_kr260.gen/sources_1/bd/design_1/ip/design_1_LeNet5_Conv_IP_0_0_1/design_1_LeNet5_Conv_IP_0_0_sim_netlist.vhdl
-- Design      : design_1_LeNet5_Conv_IP_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xck26-sfvc784-2LV-c
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine is
  port (
    c3s4_start : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \FSM_sequential_state_reg[0]_0\ : in STD_LOGIC;
    \FSM_sequential_state_reg[0]_1\ : in STD_LOGIC;
    c3s4_done : in STD_LOGIC;
    aclk : in STD_LOGIC;
    done_reg_0 : in STD_LOGIC;
    \FSM_sequential_state_reg[0]_2\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine : entity is "conv1_pool1_engine";
end design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine is
  signal \FSM_sequential_state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2__0_n_0\ : STD_LOGIC;
  signal c1s2_done : STD_LOGIC;
  signal \done_i_1__0_n_0\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal weight_cnt : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \weight_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \weight_cnt[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \weight_cnt[7]_i_3_n_0\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[7]\ : STD_LOGIC;
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of c3s4_start_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \done_i_1__0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \weight_cnt[0]_i_1__0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \weight_cnt[1]_i_1__0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \weight_cnt[2]_i_1__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \weight_cnt[3]_i_1__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \weight_cnt[6]_i_1__0\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \weight_cnt[7]_i_2\ : label is "soft_lutpair1";
begin
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state(1),
      O => \state__0\(0)
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CA0F0A0F0A0F0A0F"
    )
        port map (
      I0 => \FSM_sequential_state_reg[0]_2\,
      I1 => \FSM_sequential_state[1]_i_2__0_n_0\,
      I2 => state(1),
      I3 => state(0),
      I4 => \weight_cnt_reg_n_0_[1]\,
      I5 => \weight_cnt_reg_n_0_[0]\,
      O => \FSM_sequential_state[1]_i_1__0_n_0\
    );
\FSM_sequential_state[1]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0AAFFCCF0AA00CC"
    )
        port map (
      I0 => c1s2_done,
      I1 => \FSM_sequential_state_reg[0]_0\,
      I2 => \FSM_sequential_state_reg[0]_1\,
      I3 => Q(1),
      I4 => Q(0),
      I5 => c3s4_done,
      O => E(0)
    );
\FSM_sequential_state[1]_i_2__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000002000000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[4]\,
      I1 => \weight_cnt_reg_n_0_[5]\,
      I2 => \weight_cnt_reg_n_0_[3]\,
      I3 => \weight_cnt_reg_n_0_[2]\,
      I4 => \weight_cnt_reg_n_0_[6]\,
      I5 => \weight_cnt_reg_n_0_[7]\,
      O => \FSM_sequential_state[1]_i_2__0_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => aclk,
      CE => \FSM_sequential_state[1]_i_1__0_n_0\,
      D => \state__0\(0),
      PRE => done_reg_0,
      Q => state(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \FSM_sequential_state[1]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => state(0),
      Q => state(1)
    );
c3s4_start_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => Q(1),
      I1 => Q(0),
      I2 => c1s2_done,
      O => c3s4_start
    );
\done_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8B"
    )
        port map (
      I0 => c1s2_done,
      I1 => state(1),
      I2 => state(0),
      O => \done_i_1__0_n_0\
    );
done_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => done_reg_0,
      D => \done_i_1__0_n_0\,
      Q => c1s2_done
    );
\weight_cnt[0]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[0]\,
      O => weight_cnt(0)
    );
\weight_cnt[1]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"48"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[0]\,
      I1 => state(1),
      I2 => \weight_cnt_reg_n_0_[1]\,
      O => weight_cnt(1)
    );
\weight_cnt[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7080"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[0]\,
      I1 => \weight_cnt_reg_n_0_[1]\,
      I2 => state(1),
      I3 => \weight_cnt_reg_n_0_[2]\,
      O => weight_cnt(2)
    );
\weight_cnt[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7F008000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[1]\,
      I1 => \weight_cnt_reg_n_0_[0]\,
      I2 => \weight_cnt_reg_n_0_[2]\,
      I3 => state(1),
      I4 => \weight_cnt_reg_n_0_[3]\,
      O => weight_cnt(3)
    );
\weight_cnt[4]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFF000080000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[2]\,
      I1 => \weight_cnt_reg_n_0_[0]\,
      I2 => \weight_cnt_reg_n_0_[1]\,
      I3 => \weight_cnt_reg_n_0_[3]\,
      I4 => state(1),
      I5 => \weight_cnt_reg_n_0_[4]\,
      O => weight_cnt(4)
    );
\weight_cnt[5]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFF000020000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[3]\,
      I1 => \weight_cnt[5]_i_2_n_0\,
      I2 => \weight_cnt_reg_n_0_[2]\,
      I3 => \weight_cnt_reg_n_0_[4]\,
      I4 => state(1),
      I5 => \weight_cnt_reg_n_0_[5]\,
      O => weight_cnt(5)
    );
\weight_cnt[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[0]\,
      I1 => \weight_cnt_reg_n_0_[1]\,
      O => \weight_cnt[5]_i_2_n_0\
    );
\weight_cnt[6]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"84"
    )
        port map (
      I0 => \weight_cnt[7]_i_3_n_0\,
      I1 => state(1),
      I2 => \weight_cnt_reg_n_0_[6]\,
      O => weight_cnt(6)
    );
\weight_cnt[7]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => state(1),
      I1 => \FSM_sequential_state_reg[0]_2\,
      I2 => state(0),
      O => \weight_cnt[7]_i_1__0_n_0\
    );
\weight_cnt[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B040"
    )
        port map (
      I0 => \weight_cnt[7]_i_3_n_0\,
      I1 => \weight_cnt_reg_n_0_[6]\,
      I2 => state(1),
      I3 => \weight_cnt_reg_n_0_[7]\,
      O => weight_cnt(7)
    );
\weight_cnt[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[4]\,
      I1 => \weight_cnt_reg_n_0_[2]\,
      I2 => \weight_cnt_reg_n_0_[0]\,
      I3 => \weight_cnt_reg_n_0_[1]\,
      I4 => \weight_cnt_reg_n_0_[3]\,
      I5 => \weight_cnt_reg_n_0_[5]\,
      O => \weight_cnt[7]_i_3_n_0\
    );
\weight_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(0),
      Q => \weight_cnt_reg_n_0_[0]\
    );
\weight_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(1),
      Q => \weight_cnt_reg_n_0_[1]\
    );
\weight_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(2),
      Q => \weight_cnt_reg_n_0_[2]\
    );
\weight_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(3),
      Q => \weight_cnt_reg_n_0_[3]\
    );
\weight_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(4),
      Q => \weight_cnt_reg_n_0_[4]\
    );
\weight_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(5),
      Q => \weight_cnt_reg_n_0_[5]\
    );
\weight_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(6),
      Q => \weight_cnt_reg_n_0_[6]\
    );
\weight_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[7]_i_1__0_n_0\,
      CLR => done_reg_0,
      D => weight_cnt(7),
      Q => \weight_cnt_reg_n_0_[7]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine is
  port (
    c3s4_done : out STD_LOGIC;
    fc_start : out STD_LOGIC;
    aclk : in STD_LOGIC;
    \FSM_sequential_state_reg[1]_0\ : in STD_LOGIC;
    \weight_cnt_reg[11]_0\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine : entity is "conv2_pool2_engine";
end design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine is
  signal \FSM_sequential_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_sequential_state[1]_i_6_n_0\ : STD_LOGIC;
  signal \^c3s4_done\ : STD_LOGIC;
  signal ch_cnt : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \ch_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \ch_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \ch_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \ch_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \ch_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \ch_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \ch_cnt[4]_i_3_n_0\ : STD_LOGIC;
  signal \conv_col_reg_n_0_[0]\ : STD_LOGIC;
  signal \conv_row_reg_n_0_[0]\ : STD_LOGIC;
  signal conv_valid_comb : STD_LOGIC;
  signal conv_valid_d : STD_LOGIC;
  signal done_i_1_n_0 : STD_LOGIC;
  signal flatten_wr_addr0_out : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \flatten_wr_addr[2]_i_2_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[3]_i_2_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[6]_i_2_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[6]_i_3_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[6]_i_4_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[6]_i_5_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[6]_i_6_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[8]_i_1_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[8]_i_3_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[8]_i_4_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr[8]_i_5_n_0\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[0]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[1]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[2]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[3]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[4]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[5]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[6]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[7]\ : STD_LOGIC;
  signal \flatten_wr_addr_reg_n_0_[8]\ : STD_LOGIC;
  signal flatten_wr_en_i_1_n_0 : STD_LOGIC;
  signal flatten_wr_en_reg_n_0 : STD_LOGIC;
  signal in_ch : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \in_ch[0]_i_1_n_0\ : STD_LOGIC;
  signal \in_ch[1]_i_1_n_0\ : STD_LOGIC;
  signal \in_ch[2]_i_2_n_0\ : STD_LOGIC;
  signal \in_ch[2]_i_7_n_0\ : STD_LOGIC;
  signal \in_col[0]_i_1_n_0\ : STD_LOGIC;
  signal \in_col[1]_i_1_n_0\ : STD_LOGIC;
  signal \in_col[2]_i_1_n_0\ : STD_LOGIC;
  signal \in_col[3]_i_1_n_0\ : STD_LOGIC;
  signal \in_col[3]_i_2_n_0\ : STD_LOGIC;
  signal \in_col_reg_n_0_[0]\ : STD_LOGIC;
  signal \in_col_reg_n_0_[1]\ : STD_LOGIC;
  signal \in_col_reg_n_0_[2]\ : STD_LOGIC;
  signal \in_col_reg_n_0_[3]\ : STD_LOGIC;
  signal \in_row[0]_i_1_n_0\ : STD_LOGIC;
  signal \in_row[1]_i_1_n_0\ : STD_LOGIC;
  signal \in_row[2]_i_1_n_0\ : STD_LOGIC;
  signal \in_row[3]_i_1_n_0\ : STD_LOGIC;
  signal \in_row[3]_i_2_n_0\ : STD_LOGIC;
  signal \in_row[3]_i_3_n_0\ : STD_LOGIC;
  signal \in_row_reg_n_0_[0]\ : STD_LOGIC;
  signal \in_row_reg_n_0_[1]\ : STD_LOGIC;
  signal \in_row_reg_n_0_[2]\ : STD_LOGIC;
  signal \in_row_reg_n_0_[3]\ : STD_LOGIC;
  signal p_0_in7_in : STD_LOGIC;
  signal pipe_ch : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal pipe_col : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal pipe_row : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal pixel_valid_d : STD_LOGIC;
  signal pixel_valid_d0 : STD_LOGIC;
  signal pixel_valid_d_i_3_n_0 : STD_LOGIC;
  signal pixel_valid_d_i_4_n_0 : STD_LOGIC;
  signal pixel_valid_d_i_5_n_0 : STD_LOGIC;
  signal pixel_valid_d_i_6_n_0 : STD_LOGIC;
  signal pixel_valid_d_i_7_n_0 : STD_LOGIC;
  signal pool_valid : STD_LOGIC;
  signal pool_valid4_out : STD_LOGIC;
  signal \pooled_pixel_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \pooled_pixel_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \pooled_pixel_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \pooled_pixel_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \pooled_pixel_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \pooled_pixel_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal read_cnt : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \read_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[10]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[10]_i_2_n_0\ : STD_LOGIC;
  signal \read_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \read_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[8]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[9]_i_1_n_0\ : STD_LOGIC;
  signal \read_cnt[9]_i_2_n_0\ : STD_LOGIC;
  signal read_cnt_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \s2_rd_addr0__1\ : STD_LOGIC;
  signal s2_rd_addr19_out : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state1 : STD_LOGIC;
  signal \state__1\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal weight_cnt : STD_LOGIC_VECTOR ( 11 downto 0 );
  signal \weight_cnt[10]_i_2_n_0\ : STD_LOGIC;
  signal \weight_cnt[11]_i_1_n_0\ : STD_LOGIC;
  signal \weight_cnt[11]_i_3_n_0\ : STD_LOGIC;
  signal \weight_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \weight_cnt[8]_i_2_n_0\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[10]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[11]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[8]\ : STD_LOGIC;
  signal \weight_cnt_reg_n_0_[9]\ : STD_LOGIC;
  signal \window_reg[5][4][3]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal writing_flatten : STD_LOGIC;
  signal writing_flatten_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_4\ : label is "soft_lutpair7";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_IDLE:01,S_LOAD_WEIGHTS:11,S_PROCESS:10,S_DONE:00";
  attribute SOFT_HLUTNM of \ch_cnt[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \ch_cnt[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \ch_cnt[3]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \ch_cnt[4]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of done_i_1 : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of fc_start_i_1 : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \flatten_wr_addr[0]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \flatten_wr_addr[2]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \flatten_wr_addr[3]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \flatten_wr_addr[4]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \flatten_wr_addr[5]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \flatten_wr_addr[6]_i_4\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \flatten_wr_addr[6]_i_6\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \flatten_wr_addr[7]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \flatten_wr_addr[8]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of flatten_wr_en_i_1 : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \in_ch[0]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \in_ch[1]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \in_ch[2]_i_2\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \in_ch[2]_i_5\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \in_col[0]_i_1\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \in_col[1]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \in_col[2]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \in_col[3]_i_2\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \in_row[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \in_row[1]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \in_row[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \in_row[3]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \in_row[3]_i_3\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of pixel_valid_d_i_2 : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of pixel_valid_d_i_6 : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of pixel_valid_d_i_7 : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \pooled_pixel_cnt[1]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \read_cnt[0]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \read_cnt[10]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \read_cnt[10]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \read_cnt[1]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \read_cnt[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \read_cnt[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \read_cnt[5]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \read_cnt[5]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \read_cnt[6]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \read_cnt[7]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \read_cnt[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \weight_cnt[0]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \weight_cnt[10]_i_2\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \weight_cnt[11]_i_2\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \weight_cnt[1]_i_1\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \weight_cnt[2]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \weight_cnt[3]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \weight_cnt[5]_i_1\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \weight_cnt[6]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \weight_cnt[7]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \weight_cnt[8]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of writing_flatten_i_1 : label is "soft_lutpair20";
begin
  c3s4_done <= \^c3s4_done\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state(1),
      O => \state__1\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"3330BBBB"
    )
        port map (
      I0 => \weight_cnt_reg[11]_0\,
      I1 => \FSM_sequential_state[1]_i_2_n_0\,
      I2 => state1,
      I3 => state(0),
      I4 => state(1),
      O => \FSM_sequential_state[1]_i_1_n_0\
    );
\FSM_sequential_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAA2AAAAAAAAAA"
    )
        port map (
      I0 => state(0),
      I1 => \weight_cnt_reg_n_0_[11]\,
      I2 => \weight_cnt_reg_n_0_[7]\,
      I3 => \weight_cnt_reg_n_0_[5]\,
      I4 => \FSM_sequential_state[1]_i_4_n_0\,
      I5 => \FSM_sequential_state[1]_i_5_n_0\,
      O => \FSM_sequential_state[1]_i_2_n_0\
    );
\FSM_sequential_state[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \flatten_wr_addr_reg_n_0_[8]\,
      I1 => \flatten_wr_addr_reg_n_0_[7]\,
      I2 => \FSM_sequential_state[1]_i_6_n_0\,
      I3 => \flatten_wr_addr_reg_n_0_[5]\,
      I4 => flatten_wr_en_reg_n_0,
      O => state1
    );
\FSM_sequential_state[1]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[3]\,
      I1 => \weight_cnt_reg_n_0_[2]\,
      I2 => \weight_cnt_reg_n_0_[0]\,
      I3 => \weight_cnt_reg_n_0_[1]\,
      O => \FSM_sequential_state[1]_i_4_n_0\
    );
\FSM_sequential_state[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0100000000000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[9]\,
      I1 => \weight_cnt_reg_n_0_[10]\,
      I2 => \weight_cnt_reg_n_0_[4]\,
      I3 => state(1),
      I4 => \weight_cnt_reg_n_0_[6]\,
      I5 => \weight_cnt_reg_n_0_[8]\,
      O => \FSM_sequential_state[1]_i_5_n_0\
    );
\FSM_sequential_state[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000000"
    )
        port map (
      I0 => \flatten_wr_addr_reg_n_0_[4]\,
      I1 => \flatten_wr_addr_reg_n_0_[3]\,
      I2 => \flatten_wr_addr_reg_n_0_[1]\,
      I3 => \flatten_wr_addr_reg_n_0_[0]\,
      I4 => \flatten_wr_addr_reg_n_0_[2]\,
      I5 => \flatten_wr_addr_reg_n_0_[6]\,
      O => \FSM_sequential_state[1]_i_6_n_0\
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDPE
     port map (
      C => aclk,
      CE => \FSM_sequential_state[1]_i_1_n_0\,
      D => \state__1\(0),
      PRE => \FSM_sequential_state_reg[1]_0\,
      Q => state(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \FSM_sequential_state[1]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => state(0),
      Q => state(1)
    );
\ch_cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00F1"
    )
        port map (
      I0 => ch_cnt(4),
      I1 => ch_cnt(0),
      I2 => pool_valid,
      I3 => s2_rd_addr19_out,
      O => \ch_cnt[0]_i_1_n_0\
    );
\ch_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000014"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(1),
      I2 => ch_cnt(0),
      I3 => ch_cnt(4),
      I4 => s2_rd_addr19_out,
      O => \ch_cnt[1]_i_1_n_0\
    );
\ch_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001444"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(2),
      I2 => ch_cnt(1),
      I3 => ch_cnt(0),
      I4 => ch_cnt(4),
      I5 => s2_rd_addr19_out,
      O => \ch_cnt[2]_i_1_n_0\
    );
\ch_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000014"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(3),
      I2 => \ch_cnt[4]_i_3_n_0\,
      I3 => ch_cnt(4),
      I4 => s2_rd_addr19_out,
      O => \ch_cnt[3]_i_1_n_0\
    );
\ch_cnt[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => writing_flatten,
      I2 => pool_valid,
      O => \ch_cnt[4]_i_1_n_0\
    );
\ch_cnt[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(3),
      I2 => \ch_cnt[4]_i_3_n_0\,
      I3 => ch_cnt(4),
      I4 => s2_rd_addr19_out,
      O => \ch_cnt[4]_i_2_n_0\
    );
\ch_cnt[4]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => ch_cnt(2),
      I1 => ch_cnt(0),
      I2 => ch_cnt(1),
      O => \ch_cnt[4]_i_3_n_0\
    );
\ch_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \ch_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \ch_cnt[0]_i_1_n_0\,
      Q => ch_cnt(0)
    );
\ch_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \ch_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \ch_cnt[1]_i_1_n_0\,
      Q => ch_cnt(1)
    );
\ch_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \ch_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \ch_cnt[2]_i_1_n_0\,
      Q => ch_cnt(2)
    );
\ch_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \ch_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \ch_cnt[3]_i_1_n_0\,
      Q => ch_cnt(3)
    );
\ch_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \ch_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \ch_cnt[4]_i_2_n_0\,
      Q => ch_cnt(4)
    );
\conv_col[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E000E000E0000000"
    )
        port map (
      I0 => pipe_col(3),
      I1 => pipe_col(2),
      I2 => pixel_valid_d,
      I3 => \window_reg[5][4][3]_0\(0),
      I4 => pipe_row(3),
      I5 => pipe_row(2),
      O => conv_valid_comb
    );
\conv_col[0]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => pipe_ch(1),
      I1 => pipe_ch(0),
      I2 => pipe_ch(2),
      O => \window_reg[5][4][3]_0\(0)
    );
\conv_col_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => conv_valid_comb,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => pipe_col(0),
      Q => \conv_col_reg_n_0_[0]\
    );
\conv_row_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => conv_valid_comb,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => pipe_row(0),
      Q => \conv_row_reg_n_0_[0]\
    );
conv_valid_d_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => conv_valid_comb,
      Q => conv_valid_d
    );
done_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8B"
    )
        port map (
      I0 => \^c3s4_done\,
      I1 => state(1),
      I2 => state(0),
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => done_i_1_n_0,
      Q => \^c3s4_done\
    );
fc_start_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => Q(0),
      I1 => \^c3s4_done\,
      I2 => Q(1),
      O => fc_start
    );
\flatten_wr_addr[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00D2"
    )
        port map (
      I0 => ch_cnt(0),
      I1 => pool_valid,
      I2 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I3 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(0)
    );
\flatten_wr_addr[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000A99A9A9A"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I1 => pool_valid,
      I2 => ch_cnt(1),
      I3 => ch_cnt(0),
      I4 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I5 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(1)
    );
\flatten_wr_addr[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000659A"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I1 => pool_valid,
      I2 => ch_cnt(2),
      I3 => \flatten_wr_addr[2]_i_2_n_0\,
      I4 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(2)
    );
\flatten_wr_addr[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"54404040"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(1),
      I2 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I3 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I4 => ch_cnt(0),
      O => \flatten_wr_addr[2]_i_2_n_0\
    );
\flatten_wr_addr[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000005665A99A"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[3]\,
      I1 => pool_valid,
      I2 => ch_cnt(0),
      I3 => ch_cnt(3),
      I4 => \flatten_wr_addr[3]_i_2_n_0\,
      I5 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(3)
    );
\flatten_wr_addr[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F440"
    )
        port map (
      I0 => pool_valid,
      I1 => ch_cnt(2),
      I2 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I3 => \flatten_wr_addr[2]_i_2_n_0\,
      O => \flatten_wr_addr[3]_i_2_n_0\
    );
\flatten_wr_addr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0096"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I1 => \flatten_wr_addr[6]_i_4_n_0\,
      I2 => \flatten_wr_addr[6]_i_3_n_0\,
      I3 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(4)
    );
\flatten_wr_addr[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000566A"
    )
        port map (
      I0 => \flatten_wr_addr[6]_i_2_n_0\,
      I1 => \flatten_wr_addr[6]_i_4_n_0\,
      I2 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I3 => \flatten_wr_addr[6]_i_3_n_0\,
      I4 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(5)
    );
\flatten_wr_addr[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000577FA880"
    )
        port map (
      I0 => \flatten_wr_addr[6]_i_2_n_0\,
      I1 => \flatten_wr_addr[6]_i_3_n_0\,
      I2 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I3 => \flatten_wr_addr[6]_i_4_n_0\,
      I4 => \flatten_wr_addr[6]_i_5_n_0\,
      I5 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(6)
    );
\flatten_wr_addr[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000002DD2B4D2"
    )
        port map (
      I0 => ch_cnt(1),
      I1 => ch_cnt(4),
      I2 => ch_cnt(2),
      I3 => ch_cnt(0),
      I4 => ch_cnt(3),
      I5 => pool_valid,
      O => \flatten_wr_addr[6]_i_2_n_0\
    );
\flatten_wr_addr[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E888E888EEE8E888"
    )
        port map (
      I0 => \flatten_wr_addr[6]_i_6_n_0\,
      I1 => \pooled_pixel_cnt_reg_n_0_[3]\,
      I2 => \flatten_wr_addr[2]_i_2_n_0\,
      I3 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I4 => ch_cnt(2),
      I5 => pool_valid,
      O => \flatten_wr_addr[6]_i_3_n_0\
    );
\flatten_wr_addr[6]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006966"
    )
        port map (
      I0 => ch_cnt(1),
      I1 => ch_cnt(4),
      I2 => ch_cnt(3),
      I3 => ch_cnt(0),
      I4 => pool_valid,
      O => \flatten_wr_addr[6]_i_4_n_0\
    );
\flatten_wr_addr[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000025D2B4DA"
    )
        port map (
      I0 => ch_cnt(2),
      I1 => ch_cnt(0),
      I2 => ch_cnt(3),
      I3 => ch_cnt(1),
      I4 => ch_cnt(4),
      I5 => pool_valid,
      O => \flatten_wr_addr[6]_i_5_n_0\
    );
\flatten_wr_addr[6]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => ch_cnt(3),
      I1 => ch_cnt(0),
      I2 => pool_valid,
      O => \flatten_wr_addr[6]_i_6_n_0\
    );
\flatten_wr_addr[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \flatten_wr_addr[8]_i_4_n_0\,
      I1 => \flatten_wr_addr[8]_i_5_n_0\,
      I2 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(7)
    );
\flatten_wr_addr[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFAE"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => writing_flatten,
      I2 => ch_cnt(4),
      I3 => pool_valid,
      O => \flatten_wr_addr[8]_i_1_n_0\
    );
\flatten_wr_addr[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => \flatten_wr_addr[8]_i_3_n_0\,
      I1 => \flatten_wr_addr[8]_i_4_n_0\,
      I2 => \flatten_wr_addr[8]_i_5_n_0\,
      I3 => s2_rd_addr19_out,
      O => flatten_wr_addr0_out(8)
    );
\flatten_wr_addr[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000D242424A"
    )
        port map (
      I0 => ch_cnt(4),
      I1 => ch_cnt(2),
      I2 => ch_cnt(3),
      I3 => ch_cnt(1),
      I4 => ch_cnt(0),
      I5 => pool_valid,
      O => \flatten_wr_addr[8]_i_3_n_0\
    );
\flatten_wr_addr[8]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000024D2B4DA"
    )
        port map (
      I0 => ch_cnt(3),
      I1 => ch_cnt(1),
      I2 => ch_cnt(4),
      I3 => ch_cnt(2),
      I4 => ch_cnt(0),
      I5 => pool_valid,
      O => \flatten_wr_addr[8]_i_4_n_0\
    );
\flatten_wr_addr[8]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8800000"
    )
        port map (
      I0 => \flatten_wr_addr[6]_i_5_n_0\,
      I1 => \flatten_wr_addr[6]_i_4_n_0\,
      I2 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I3 => \flatten_wr_addr[6]_i_3_n_0\,
      I4 => \flatten_wr_addr[6]_i_2_n_0\,
      O => \flatten_wr_addr[8]_i_5_n_0\
    );
\flatten_wr_addr_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(0),
      Q => \flatten_wr_addr_reg_n_0_[0]\
    );
\flatten_wr_addr_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(1),
      Q => \flatten_wr_addr_reg_n_0_[1]\
    );
\flatten_wr_addr_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(2),
      Q => \flatten_wr_addr_reg_n_0_[2]\
    );
\flatten_wr_addr_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(3),
      Q => \flatten_wr_addr_reg_n_0_[3]\
    );
\flatten_wr_addr_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(4),
      Q => \flatten_wr_addr_reg_n_0_[4]\
    );
\flatten_wr_addr_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(5),
      Q => \flatten_wr_addr_reg_n_0_[5]\
    );
\flatten_wr_addr_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(6),
      Q => \flatten_wr_addr_reg_n_0_[6]\
    );
\flatten_wr_addr_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(7),
      Q => \flatten_wr_addr_reg_n_0_[7]\
    );
\flatten_wr_addr_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \flatten_wr_addr[8]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_addr0_out(8),
      Q => \flatten_wr_addr_reg_n_0_[8]\
    );
flatten_wr_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00F2"
    )
        port map (
      I0 => writing_flatten,
      I1 => ch_cnt(4),
      I2 => pool_valid,
      I3 => s2_rd_addr19_out,
      O => flatten_wr_en_i_1_n_0
    );
flatten_wr_en_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => flatten_wr_en_i_1_n_0,
      Q => flatten_wr_en_reg_n_0
    );
\in_ch[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => in_ch(0),
      I1 => s2_rd_addr19_out,
      O => \in_ch[0]_i_1_n_0\
    );
\in_ch[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"001A"
    )
        port map (
      I0 => in_ch(1),
      I1 => in_ch(2),
      I2 => in_ch(0),
      I3 => s2_rd_addr19_out,
      O => \in_ch[1]_i_1_n_0\
    );
\in_ch[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => \s2_rd_addr0__1\,
      O => read_cnt(0)
    );
\in_ch[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"002C"
    )
        port map (
      I0 => in_ch(1),
      I1 => in_ch(2),
      I2 => in_ch(0),
      I3 => s2_rd_addr19_out,
      O => \in_ch[2]_i_2_n_0\
    );
\in_ch[2]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg[11]_0\,
      I2 => state(0),
      O => s2_rd_addr19_out
    );
\in_ch[2]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"222222A2"
    )
        port map (
      I0 => p_0_in7_in,
      I1 => read_cnt_reg(10),
      I2 => \in_ch[2]_i_7_n_0\,
      I3 => read_cnt_reg(9),
      I4 => read_cnt_reg(8),
      O => \s2_rd_addr0__1\
    );
\in_ch[2]_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0007FFFF"
    )
        port map (
      I0 => read_cnt_reg(3),
      I1 => read_cnt_reg(4),
      I2 => read_cnt_reg(5),
      I3 => read_cnt_reg(6),
      I4 => read_cnt_reg(7),
      O => \in_ch[2]_i_7_n_0\
    );
\in_ch_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_ch[0]_i_1_n_0\,
      Q => in_ch(0)
    );
\in_ch_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_ch[1]_i_1_n_0\,
      Q => in_ch(1)
    );
\in_ch_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_ch[2]_i_2_n_0\,
      Q => in_ch(2)
    );
\in_col[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \in_col_reg_n_0_[0]\,
      I1 => s2_rd_addr19_out,
      O => \in_col[0]_i_1_n_0\
    );
\in_col[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000F70"
    )
        port map (
      I0 => \in_col_reg_n_0_[3]\,
      I1 => \in_col_reg_n_0_[2]\,
      I2 => \in_col_reg_n_0_[0]\,
      I3 => \in_col_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_col[1]_i_1_n_0\
    );
\in_col[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00003C4C"
    )
        port map (
      I0 => \in_col_reg_n_0_[3]\,
      I1 => \in_col_reg_n_0_[2]\,
      I2 => \in_col_reg_n_0_[0]\,
      I3 => \in_col_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_col[2]_i_1_n_0\
    );
\in_col[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAAAAAAA"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => in_ch(1),
      I2 => in_ch(2),
      I3 => in_ch(0),
      I4 => \s2_rd_addr0__1\,
      O => \in_col[3]_i_1_n_0\
    );
\in_col[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006A2A"
    )
        port map (
      I0 => \in_col_reg_n_0_[3]\,
      I1 => \in_col_reg_n_0_[2]\,
      I2 => \in_col_reg_n_0_[0]\,
      I3 => \in_col_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_col[3]_i_2_n_0\
    );
\in_col_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_col[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col[0]_i_1_n_0\,
      Q => \in_col_reg_n_0_[0]\
    );
\in_col_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_col[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col[1]_i_1_n_0\,
      Q => \in_col_reg_n_0_[1]\
    );
\in_col_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_col[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col[2]_i_1_n_0\,
      Q => \in_col_reg_n_0_[2]\
    );
\in_col_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_col[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col[3]_i_2_n_0\,
      Q => \in_col_reg_n_0_[3]\
    );
\in_row[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \in_row_reg_n_0_[0]\,
      I1 => s2_rd_addr19_out,
      O => \in_row[0]_i_1_n_0\
    );
\in_row[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000F70"
    )
        port map (
      I0 => \in_row_reg_n_0_[3]\,
      I1 => \in_row_reg_n_0_[2]\,
      I2 => \in_row_reg_n_0_[0]\,
      I3 => \in_row_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_row[1]_i_1_n_0\
    );
\in_row[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00003C4C"
    )
        port map (
      I0 => \in_row_reg_n_0_[3]\,
      I1 => \in_row_reg_n_0_[2]\,
      I2 => \in_row_reg_n_0_[0]\,
      I3 => \in_row_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_row[2]_i_1_n_0\
    );
\in_row[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAABAAAAAAAAA"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => \in_col_reg_n_0_[1]\,
      I2 => in_ch(2),
      I3 => in_ch(1),
      I4 => \in_row[3]_i_3_n_0\,
      I5 => \s2_rd_addr0__1\,
      O => \in_row[3]_i_1_n_0\
    );
\in_row[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006A2A"
    )
        port map (
      I0 => \in_row_reg_n_0_[3]\,
      I1 => \in_row_reg_n_0_[2]\,
      I2 => \in_row_reg_n_0_[0]\,
      I3 => \in_row_reg_n_0_[1]\,
      I4 => s2_rd_addr19_out,
      O => \in_row[3]_i_2_n_0\
    );
\in_row[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \in_col_reg_n_0_[2]\,
      I1 => \in_col_reg_n_0_[3]\,
      I2 => \in_col_reg_n_0_[0]\,
      I3 => in_ch(0),
      O => \in_row[3]_i_3_n_0\
    );
\in_row_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_row[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row[0]_i_1_n_0\,
      Q => \in_row_reg_n_0_[0]\
    );
\in_row_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_row[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row[1]_i_1_n_0\,
      Q => \in_row_reg_n_0_[1]\
    );
\in_row_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_row[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row[2]_i_1_n_0\,
      Q => \in_row_reg_n_0_[2]\
    );
\in_row_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \in_row[3]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row[3]_i_2_n_0\,
      Q => \in_row_reg_n_0_[3]\
    );
\pipe_ch_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => in_ch(0),
      Q => pipe_ch(0)
    );
\pipe_ch_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => in_ch(1),
      Q => pipe_ch(1)
    );
\pipe_ch_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => in_ch(2),
      Q => pipe_ch(2)
    );
\pipe_col_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col_reg_n_0_[0]\,
      Q => pipe_col(0)
    );
\pipe_col_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col_reg_n_0_[2]\,
      Q => pipe_col(2)
    );
\pipe_col_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_col_reg_n_0_[3]\,
      Q => pipe_col(3)
    );
\pipe_row_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row_reg_n_0_[0]\,
      Q => pipe_row(0)
    );
\pipe_row_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row_reg_n_0_[2]\,
      Q => pipe_row(2)
    );
\pipe_row_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \in_row_reg_n_0_[3]\,
      Q => pipe_row(3)
    );
pixel_valid_d_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA800000000"
    )
        port map (
      I0 => p_0_in7_in,
      I1 => read_cnt_reg(2),
      I2 => read_cnt_reg(3),
      I3 => read_cnt_reg(1),
      I4 => pixel_valid_d_i_3_n_0,
      I5 => pixel_valid_d_i_4_n_0,
      O => pixel_valid_d0
    );
pixel_valid_d_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(1),
      I1 => state(0),
      O => p_0_in7_in
    );
pixel_valid_d_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => read_cnt_reg(6),
      I1 => read_cnt_reg(7),
      I2 => read_cnt_reg(4),
      I3 => read_cnt_reg(5),
      I4 => pixel_valid_d_i_5_n_0,
      O => pixel_valid_d_i_3_n_0
    );
pixel_valid_d_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"01005555FFFFFFFF"
    )
        port map (
      I0 => pixel_valid_d_i_6_n_0,
      I1 => read_cnt_reg(5),
      I2 => read_cnt_reg(6),
      I3 => pixel_valid_d_i_7_n_0,
      I4 => read_cnt_reg(7),
      I5 => read_cnt_reg(10),
      O => pixel_valid_d_i_4_n_0
    );
pixel_valid_d_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => read_cnt_reg(9),
      I1 => read_cnt_reg(8),
      I2 => read_cnt_reg(0),
      I3 => read_cnt_reg(10),
      O => pixel_valid_d_i_5_n_0
    );
pixel_valid_d_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => read_cnt_reg(8),
      I1 => read_cnt_reg(9),
      O => pixel_valid_d_i_6_n_0
    );
pixel_valid_d_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"01FFFFFF"
    )
        port map (
      I0 => read_cnt_reg(0),
      I1 => read_cnt_reg(1),
      I2 => read_cnt_reg(2),
      I3 => read_cnt_reg(4),
      I4 => read_cnt_reg(3),
      O => pixel_valid_d_i_7_n_0
    );
pixel_valid_d_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => pixel_valid_d0,
      Q => pixel_valid_d
    );
pool_valid_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => conv_valid_d,
      I1 => \conv_col_reg_n_0_[0]\,
      I2 => \conv_row_reg_n_0_[0]\,
      O => pool_valid4_out
    );
pool_valid_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => pool_valid4_out,
      Q => pool_valid
    );
\pooled_pixel_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055515555"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I1 => \pooled_pixel_cnt_reg_n_0_[3]\,
      I2 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I3 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I4 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I5 => s2_rd_addr19_out,
      O => \pooled_pixel_cnt[0]_i_1_n_0\
    );
\pooled_pixel_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I1 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I2 => s2_rd_addr19_out,
      O => \pooled_pixel_cnt[1]_i_1_n_0\
    );
\pooled_pixel_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0078"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I1 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I2 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I3 => s2_rd_addr19_out,
      O => \pooled_pixel_cnt[2]_i_1_n_0\
    );
\pooled_pixel_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006AA86AAA"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[3]\,
      I1 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I2 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I3 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I4 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I5 => s2_rd_addr19_out,
      O => \pooled_pixel_cnt[3]_i_1_n_0\
    );
\pooled_pixel_cnt[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BAAA"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => pool_valid,
      I2 => writing_flatten,
      I3 => ch_cnt(4),
      O => \pooled_pixel_cnt[4]_i_1_n_0\
    );
\pooled_pixel_cnt[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000007FFD8000"
    )
        port map (
      I0 => \pooled_pixel_cnt_reg_n_0_[3]\,
      I1 => \pooled_pixel_cnt_reg_n_0_[1]\,
      I2 => \pooled_pixel_cnt_reg_n_0_[0]\,
      I3 => \pooled_pixel_cnt_reg_n_0_[2]\,
      I4 => \pooled_pixel_cnt_reg_n_0_[4]\,
      I5 => s2_rd_addr19_out,
      O => \pooled_pixel_cnt[4]_i_2_n_0\
    );
\pooled_pixel_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \pooled_pixel_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \pooled_pixel_cnt[0]_i_1_n_0\,
      Q => \pooled_pixel_cnt_reg_n_0_[0]\
    );
\pooled_pixel_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \pooled_pixel_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \pooled_pixel_cnt[1]_i_1_n_0\,
      Q => \pooled_pixel_cnt_reg_n_0_[1]\
    );
\pooled_pixel_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \pooled_pixel_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \pooled_pixel_cnt[2]_i_1_n_0\,
      Q => \pooled_pixel_cnt_reg_n_0_[2]\
    );
\pooled_pixel_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \pooled_pixel_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \pooled_pixel_cnt[3]_i_1_n_0\,
      Q => \pooled_pixel_cnt_reg_n_0_[3]\
    );
\pooled_pixel_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \pooled_pixel_cnt[4]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \pooled_pixel_cnt[4]_i_2_n_0\,
      Q => \pooled_pixel_cnt_reg_n_0_[4]\
    );
\read_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => read_cnt_reg(0),
      I1 => s2_rd_addr19_out,
      O => \read_cnt[0]_i_1_n_0\
    );
\read_cnt[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => read_cnt_reg(10),
      I1 => read_cnt_reg(9),
      I2 => \read_cnt[10]_i_2_n_0\,
      I3 => s2_rd_addr19_out,
      O => \read_cnt[10]_i_1_n_0\
    );
\read_cnt[10]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => read_cnt_reg(8),
      I1 => read_cnt_reg(6),
      I2 => \read_cnt[9]_i_2_n_0\,
      I3 => read_cnt_reg(7),
      O => \read_cnt[10]_i_2_n_0\
    );
\read_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => read_cnt_reg(1),
      I1 => read_cnt_reg(0),
      I2 => s2_rd_addr19_out,
      O => \read_cnt[1]_i_1_n_0\
    );
\read_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => read_cnt_reg(2),
      I1 => read_cnt_reg(1),
      I2 => read_cnt_reg(0),
      I3 => s2_rd_addr19_out,
      O => \read_cnt[2]_i_1_n_0\
    );
\read_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006AAA"
    )
        port map (
      I0 => read_cnt_reg(3),
      I1 => read_cnt_reg(2),
      I2 => read_cnt_reg(0),
      I3 => read_cnt_reg(1),
      I4 => s2_rd_addr19_out,
      O => \read_cnt[3]_i_1_n_0\
    );
\read_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006AAAAAAA"
    )
        port map (
      I0 => read_cnt_reg(4),
      I1 => read_cnt_reg(3),
      I2 => read_cnt_reg(1),
      I3 => read_cnt_reg(0),
      I4 => read_cnt_reg(2),
      I5 => s2_rd_addr19_out,
      O => \read_cnt[4]_i_1_n_0\
    );
\read_cnt[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => read_cnt_reg(5),
      I1 => \read_cnt[5]_i_2_n_0\,
      I2 => s2_rd_addr19_out,
      O => \read_cnt[5]_i_1_n_0\
    );
\read_cnt[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => read_cnt_reg(4),
      I1 => read_cnt_reg(2),
      I2 => read_cnt_reg(0),
      I3 => read_cnt_reg(1),
      I4 => read_cnt_reg(3),
      O => \read_cnt[5]_i_2_n_0\
    );
\read_cnt[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"06"
    )
        port map (
      I0 => read_cnt_reg(6),
      I1 => \read_cnt[9]_i_2_n_0\,
      I2 => s2_rd_addr19_out,
      O => \read_cnt[6]_i_1_n_0\
    );
\read_cnt[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006A"
    )
        port map (
      I0 => read_cnt_reg(7),
      I1 => read_cnt_reg(6),
      I2 => \read_cnt[9]_i_2_n_0\,
      I3 => s2_rd_addr19_out,
      O => \read_cnt[7]_i_1_n_0\
    );
\read_cnt[8]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00006AAA"
    )
        port map (
      I0 => read_cnt_reg(8),
      I1 => read_cnt_reg(7),
      I2 => \read_cnt[9]_i_2_n_0\,
      I3 => read_cnt_reg(6),
      I4 => s2_rd_addr19_out,
      O => \read_cnt[8]_i_1_n_0\
    );
\read_cnt[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000006AAAAAAA"
    )
        port map (
      I0 => read_cnt_reg(9),
      I1 => read_cnt_reg(8),
      I2 => read_cnt_reg(6),
      I3 => \read_cnt[9]_i_2_n_0\,
      I4 => read_cnt_reg(7),
      I5 => s2_rd_addr19_out,
      O => \read_cnt[9]_i_1_n_0\
    );
\read_cnt[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => read_cnt_reg(5),
      I1 => read_cnt_reg(3),
      I2 => read_cnt_reg(1),
      I3 => read_cnt_reg(0),
      I4 => read_cnt_reg(2),
      I5 => read_cnt_reg(4),
      O => \read_cnt[9]_i_2_n_0\
    );
\read_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[0]_i_1_n_0\,
      Q => read_cnt_reg(0)
    );
\read_cnt_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[10]_i_1_n_0\,
      Q => read_cnt_reg(10)
    );
\read_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[1]_i_1_n_0\,
      Q => read_cnt_reg(1)
    );
\read_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[2]_i_1_n_0\,
      Q => read_cnt_reg(2)
    );
\read_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[3]_i_1_n_0\,
      Q => read_cnt_reg(3)
    );
\read_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[4]_i_1_n_0\,
      Q => read_cnt_reg(4)
    );
\read_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[5]_i_1_n_0\,
      Q => read_cnt_reg(5)
    );
\read_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[6]_i_1_n_0\,
      Q => read_cnt_reg(6)
    );
\read_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[7]_i_1_n_0\,
      Q => read_cnt_reg(7)
    );
\read_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[8]_i_1_n_0\,
      Q => read_cnt_reg(8)
    );
\read_cnt_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => read_cnt(0),
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \read_cnt[9]_i_1_n_0\,
      Q => read_cnt_reg(9)
    );
\weight_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[0]\,
      O => weight_cnt(0)
    );
\weight_cnt[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[9]\,
      I2 => \weight_cnt[10]_i_2_n_0\,
      I3 => \weight_cnt_reg_n_0_[8]\,
      I4 => \weight_cnt_reg_n_0_[7]\,
      I5 => \weight_cnt_reg_n_0_[10]\,
      O => weight_cnt(10)
    );
\weight_cnt[10]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \weight_cnt[8]_i_2_n_0\,
      I1 => \weight_cnt_reg_n_0_[5]\,
      I2 => \weight_cnt_reg_n_0_[6]\,
      O => \weight_cnt[10]_i_2_n_0\
    );
\weight_cnt[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state(0),
      I1 => state(1),
      I2 => \weight_cnt_reg[11]_0\,
      O => \weight_cnt[11]_i_1_n_0\
    );
\weight_cnt[11]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt[11]_i_3_n_0\,
      I2 => \weight_cnt_reg_n_0_[10]\,
      I3 => \weight_cnt_reg_n_0_[11]\,
      O => weight_cnt(11)
    );
\weight_cnt[11]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[9]\,
      I1 => \weight_cnt[8]_i_2_n_0\,
      I2 => \weight_cnt_reg_n_0_[5]\,
      I3 => \weight_cnt_reg_n_0_[6]\,
      I4 => \weight_cnt_reg_n_0_[8]\,
      I5 => \weight_cnt_reg_n_0_[7]\,
      O => \weight_cnt[11]_i_3_n_0\
    );
\weight_cnt[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"60"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[0]\,
      I1 => \weight_cnt_reg_n_0_[1]\,
      I2 => state(1),
      O => \weight_cnt[1]_i_1_n_0\
    );
\weight_cnt[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[1]\,
      I2 => \weight_cnt_reg_n_0_[0]\,
      I3 => \weight_cnt_reg_n_0_[2]\,
      O => weight_cnt(2)
    );
\weight_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[0]\,
      I2 => \weight_cnt_reg_n_0_[1]\,
      I3 => \weight_cnt_reg_n_0_[2]\,
      I4 => \weight_cnt_reg_n_0_[3]\,
      O => weight_cnt(3)
    );
\weight_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[3]\,
      I2 => \weight_cnt_reg_n_0_[2]\,
      I3 => \weight_cnt_reg_n_0_[0]\,
      I4 => \weight_cnt_reg_n_0_[1]\,
      I5 => \weight_cnt_reg_n_0_[4]\,
      O => weight_cnt(4)
    );
\weight_cnt[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt[8]_i_2_n_0\,
      I2 => \weight_cnt_reg_n_0_[5]\,
      O => weight_cnt(5)
    );
\weight_cnt[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2A80"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt[8]_i_2_n_0\,
      I2 => \weight_cnt_reg_n_0_[5]\,
      I3 => \weight_cnt_reg_n_0_[6]\,
      O => weight_cnt(6)
    );
\weight_cnt[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt[8]_i_2_n_0\,
      I2 => \weight_cnt_reg_n_0_[5]\,
      I3 => \weight_cnt_reg_n_0_[6]\,
      I4 => \weight_cnt_reg_n_0_[7]\,
      O => weight_cnt(7)
    );
\weight_cnt[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAA80000000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[6]\,
      I2 => \weight_cnt_reg_n_0_[5]\,
      I3 => \weight_cnt[8]_i_2_n_0\,
      I4 => \weight_cnt_reg_n_0_[7]\,
      I5 => \weight_cnt_reg_n_0_[8]\,
      O => weight_cnt(8)
    );
\weight_cnt[8]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \weight_cnt_reg_n_0_[4]\,
      I1 => \weight_cnt_reg_n_0_[1]\,
      I2 => \weight_cnt_reg_n_0_[0]\,
      I3 => \weight_cnt_reg_n_0_[2]\,
      I4 => \weight_cnt_reg_n_0_[3]\,
      O => \weight_cnt[8]_i_2_n_0\
    );
\weight_cnt[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2AAA8000"
    )
        port map (
      I0 => state(1),
      I1 => \weight_cnt_reg_n_0_[7]\,
      I2 => \weight_cnt_reg_n_0_[8]\,
      I3 => \weight_cnt[10]_i_2_n_0\,
      I4 => \weight_cnt_reg_n_0_[9]\,
      O => weight_cnt(9)
    );
\weight_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(0),
      Q => \weight_cnt_reg_n_0_[0]\
    );
\weight_cnt_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(10),
      Q => \weight_cnt_reg_n_0_[10]\
    );
\weight_cnt_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(11),
      Q => \weight_cnt_reg_n_0_[11]\
    );
\weight_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => \weight_cnt[1]_i_1_n_0\,
      Q => \weight_cnt_reg_n_0_[1]\
    );
\weight_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(2),
      Q => \weight_cnt_reg_n_0_[2]\
    );
\weight_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(3),
      Q => \weight_cnt_reg_n_0_[3]\
    );
\weight_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(4),
      Q => \weight_cnt_reg_n_0_[4]\
    );
\weight_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(5),
      Q => \weight_cnt_reg_n_0_[5]\
    );
\weight_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(6),
      Q => \weight_cnt_reg_n_0_[6]\
    );
\weight_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(7),
      Q => \weight_cnt_reg_n_0_[7]\
    );
\weight_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(8),
      Q => \weight_cnt_reg_n_0_[8]\
    );
\weight_cnt_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \weight_cnt[11]_i_1_n_0\,
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => weight_cnt(9),
      Q => \weight_cnt_reg_n_0_[9]\
    );
writing_flatten_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5504"
    )
        port map (
      I0 => s2_rd_addr19_out,
      I1 => writing_flatten,
      I2 => ch_cnt(4),
      I3 => pool_valid,
      O => writing_flatten_i_1_n_0
    );
writing_flatten_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \FSM_sequential_state_reg[1]_0\,
      D => writing_flatten_i_1_n_0,
      Q => writing_flatten
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS is
  port (
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 3 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    aclk : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS : entity is "lenet5_conv_ip_v1_0_M_AXIS";
end design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS is
  signal M_AXIS_TVALID_i_2_n_0 : STD_LOGIC;
  signal \^m_axis_tvalid\ : STD_LOGIC;
begin
  m_axis_tvalid <= \^m_axis_tvalid\;
\M_AXIS_TDATA_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => E(0),
      D => D(0),
      Q => m_axis_tdata(0),
      R => SR(0)
    );
\M_AXIS_TDATA_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => E(0),
      D => D(1),
      Q => m_axis_tdata(1),
      R => SR(0)
    );
\M_AXIS_TDATA_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => E(0),
      D => D(2),
      Q => m_axis_tdata(2),
      R => SR(0)
    );
\M_AXIS_TDATA_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => E(0),
      D => D(3),
      Q => m_axis_tdata(3),
      R => SR(0)
    );
M_AXIS_TVALID_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => m_axis_tready,
      I1 => \^m_axis_tvalid\,
      I2 => E(0),
      O => M_AXIS_TVALID_i_2_n_0
    );
M_AXIS_TVALID_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => M_AXIS_TVALID_i_2_n_0,
      Q => \^m_axis_tvalid\,
      R => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    ctrl_soft_rst_n : out STD_LOGIC;
    s_axi_bvalid : out STD_LOGIC;
    ctrl_soft_rst_n_reg_0 : out STD_LOGIC;
    sys_rst_n : out STD_LOGIC;
    \FSM_sequential_state_reg[1]\ : out STD_LOGIC;
    ctrl_start_reg_0 : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : out STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    aclk : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    busy_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    aresetn : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    img_loaded : in STD_LOGIC;
    D : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI : entity is "lenet5_conv_ip_v1_0_S_AXI";
end design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI is
  signal \S_AXI_ARREADY0__0\ : STD_LOGIC;
  signal S_AXI_AWREADY0 : STD_LOGIC;
  signal S_AXI_BVALID_i_1_n_0 : STD_LOGIC;
  signal S_AXI_RVALID_i_1_n_0 : STD_LOGIC;
  signal \^ctrl_soft_rst_n\ : STD_LOGIC;
  signal ctrl_soft_rst_n1_out : STD_LOGIC;
  signal ctrl_start : STD_LOGIC;
  signal ctrl_start3_out : STD_LOGIC;
  signal ctrl_start_i_2_n_0 : STD_LOGIC;
  signal \^ctrl_start_reg_0\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 4 );
  signal \^s_axi_arready\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 4 );
  signal \^sys_rst_n\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of M_AXIS_TVALID_i_1 : label is "soft_lutpair99";
  attribute SOFT_HLUTNM of S_AXI_AWREADY_i_2 : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[10]_i_1\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[11]_i_1\ : label is "soft_lutpair88";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[12]_i_1\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[13]_i_1\ : label is "soft_lutpair89";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[14]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[15]_i_1\ : label is "soft_lutpair90";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[16]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[17]_i_1\ : label is "soft_lutpair91";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[18]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[19]_i_1\ : label is "soft_lutpair92";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[20]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[21]_i_1\ : label is "soft_lutpair93";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[22]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[23]_i_1\ : label is "soft_lutpair94";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[24]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[25]_i_1\ : label is "soft_lutpair95";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[26]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[27]_i_1\ : label is "soft_lutpair96";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[28]_i_1\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[29]_i_1\ : label is "soft_lutpair97";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[30]_i_1\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[31]_i_1\ : label is "soft_lutpair98";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[4]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[5]_i_1\ : label is "soft_lutpair85";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[6]_i_1\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[7]_i_1\ : label is "soft_lutpair86";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[8]_i_1\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of \S_AXI_RDATA[9]_i_1\ : label is "soft_lutpair87";
  attribute SOFT_HLUTNM of ctrl_start_i_2 : label is "soft_lutpair84";
  attribute SOFT_HLUTNM of \in_ch[2]_i_6\ : label is "soft_lutpair99";
begin
  ctrl_soft_rst_n <= \^ctrl_soft_rst_n\;
  ctrl_start_reg_0 <= \^ctrl_start_reg_0\;
  s_axi_arready <= \^s_axi_arready\;
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rvalid <= \^s_axi_rvalid\;
  sys_rst_n <= \^sys_rst_n\;
\FSM_sequential_state[1]_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ctrl_start,
      I1 => img_loaded,
      O => \^ctrl_start_reg_0\
    );
M_AXIS_TVALID_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => aresetn,
      I1 => \^ctrl_soft_rst_n\,
      O => SR(0)
    );
S_AXI_ARREADY0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \^s_axi_rvalid\,
      I1 => s_axi_arvalid,
      I2 => \^s_axi_arready\,
      O => \S_AXI_ARREADY0__0\
    );
S_AXI_ARREADY_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => \S_AXI_ARREADY0__0\,
      Q => \^s_axi_arready\,
      R => p_0_in
    );
S_AXI_AWREADY_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
S_AXI_AWREADY_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => \^s_axi_awready\,
      I1 => s_axi_wvalid,
      I2 => \^s_axi_bvalid\,
      I3 => s_axi_awvalid,
      O => S_AXI_AWREADY0
    );
S_AXI_AWREADY_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => S_AXI_AWREADY0,
      Q => \^s_axi_awready\,
      R => p_0_in
    );
S_AXI_BVALID_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000080AAAA0080"
    )
        port map (
      I0 => aresetn,
      I1 => s_axi_awvalid,
      I2 => s_axi_wvalid,
      I3 => \^s_axi_awready\,
      I4 => \^s_axi_bvalid\,
      I5 => s_axi_bready,
      O => S_AXI_BVALID_i_1_n_0
    );
S_AXI_BVALID_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => S_AXI_BVALID_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => '0'
    );
\S_AXI_RDATA[10]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(10),
      O => p_1_in(10)
    );
\S_AXI_RDATA[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(11),
      O => p_1_in(11)
    );
\S_AXI_RDATA[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(12),
      O => p_1_in(12)
    );
\S_AXI_RDATA[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(13),
      O => p_1_in(13)
    );
\S_AXI_RDATA[14]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(14),
      O => p_1_in(14)
    );
\S_AXI_RDATA[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(15),
      O => p_1_in(15)
    );
\S_AXI_RDATA[16]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(16),
      O => p_1_in(16)
    );
\S_AXI_RDATA[17]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(17),
      O => p_1_in(17)
    );
\S_AXI_RDATA[18]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(18),
      O => p_1_in(18)
    );
\S_AXI_RDATA[19]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(19),
      O => p_1_in(19)
    );
\S_AXI_RDATA[20]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(20),
      O => p_1_in(20)
    );
\S_AXI_RDATA[21]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(21),
      O => p_1_in(21)
    );
\S_AXI_RDATA[22]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(22),
      O => p_1_in(22)
    );
\S_AXI_RDATA[23]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(23),
      O => p_1_in(23)
    );
\S_AXI_RDATA[24]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(24),
      O => p_1_in(24)
    );
\S_AXI_RDATA[25]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(25),
      O => p_1_in(25)
    );
\S_AXI_RDATA[26]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(26),
      O => p_1_in(26)
    );
\S_AXI_RDATA[27]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(27),
      O => p_1_in(27)
    );
\S_AXI_RDATA[28]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(28),
      O => p_1_in(28)
    );
\S_AXI_RDATA[29]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(29),
      O => p_1_in(29)
    );
\S_AXI_RDATA[30]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(30),
      O => p_1_in(30)
    );
\S_AXI_RDATA[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(31),
      O => p_1_in(31)
    );
\S_AXI_RDATA[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(4),
      O => p_1_in(4)
    );
\S_AXI_RDATA[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(5),
      O => p_1_in(5)
    );
\S_AXI_RDATA[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(6),
      O => p_1_in(6)
    );
\S_AXI_RDATA[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(7),
      O => p_1_in(7)
    );
\S_AXI_RDATA[8]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(8),
      O => p_1_in(8)
    );
\S_AXI_RDATA[9]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => s_axi_araddr(1),
      I1 => s_axi_araddr(0),
      I2 => slv_reg0(9),
      O => p_1_in(9)
    );
\S_AXI_RDATA_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => D(0),
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\S_AXI_RDATA_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(10),
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\S_AXI_RDATA_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(11),
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\S_AXI_RDATA_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(12),
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\S_AXI_RDATA_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(13),
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\S_AXI_RDATA_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(14),
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\S_AXI_RDATA_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(15),
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\S_AXI_RDATA_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(16),
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\S_AXI_RDATA_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(17),
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\S_AXI_RDATA_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(18),
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\S_AXI_RDATA_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(19),
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\S_AXI_RDATA_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => D(1),
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\S_AXI_RDATA_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(20),
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\S_AXI_RDATA_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(21),
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\S_AXI_RDATA_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(22),
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\S_AXI_RDATA_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(23),
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\S_AXI_RDATA_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(24),
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\S_AXI_RDATA_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(25),
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\S_AXI_RDATA_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(26),
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\S_AXI_RDATA_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(27),
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\S_AXI_RDATA_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(28),
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\S_AXI_RDATA_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(29),
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\S_AXI_RDATA_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => D(2),
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\S_AXI_RDATA_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(30),
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\S_AXI_RDATA_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(31),
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\S_AXI_RDATA_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => D(3),
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\S_AXI_RDATA_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(4),
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\S_AXI_RDATA_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(5),
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\S_AXI_RDATA_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(6),
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\S_AXI_RDATA_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(7),
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\S_AXI_RDATA_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(8),
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\S_AXI_RDATA_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \S_AXI_ARREADY0__0\,
      D => p_1_in(9),
      Q => s_axi_rdata(9),
      R => p_0_in
    );
S_AXI_RVALID_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"04F4"
    )
        port map (
      I0 => \^s_axi_arready\,
      I1 => s_axi_arvalid,
      I2 => \^s_axi_rvalid\,
      I3 => s_axi_rready,
      O => S_AXI_RVALID_i_1_n_0
    );
S_AXI_RVALID_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => S_AXI_RVALID_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => p_0_in
    );
busy_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^ctrl_start_reg_0\,
      I1 => busy_reg(0),
      O => \FSM_sequential_state_reg[1]\
    );
ctrl_soft_rst_n_reg: unisim.vcomponents.FDSE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(1),
      Q => \^ctrl_soft_rst_n\,
      S => p_0_in
    );
ctrl_start_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000800000"
    )
        port map (
      I0 => ctrl_start_i_2_n_0,
      I1 => s_axi_awvalid,
      I2 => s_axi_wvalid,
      I3 => s_axi_awaddr(0),
      I4 => s_axi_wdata(0),
      I5 => \^s_axi_awready\,
      O => ctrl_start3_out
    );
ctrl_start_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s_axi_awaddr(1),
      I1 => \^s_axi_bvalid\,
      O => ctrl_start_i_2_n_0
    );
ctrl_start_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => ctrl_start3_out,
      Q => ctrl_start,
      R => p_0_in
    );
\in_ch[2]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^sys_rst_n\,
      O => ctrl_soft_rst_n_reg_0
    );
\in_ch[2]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^ctrl_soft_rst_n\,
      I1 => aresetn,
      O => \^sys_rst_n\
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000020"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_wvalid,
      I3 => \^s_axi_awready\,
      I4 => \^s_axi_bvalid\,
      I5 => s_axi_awaddr(1),
      O => ctrl_soft_rst_n1_out
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(0),
      Q => Q(0),
      R => p_0_in
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(10),
      Q => slv_reg0(10),
      R => p_0_in
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(11),
      Q => slv_reg0(11),
      R => p_0_in
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(12),
      Q => slv_reg0(12),
      R => p_0_in
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(13),
      Q => slv_reg0(13),
      R => p_0_in
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(14),
      Q => slv_reg0(14),
      R => p_0_in
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(15),
      Q => slv_reg0(15),
      R => p_0_in
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(16),
      Q => slv_reg0(16),
      R => p_0_in
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(17),
      Q => slv_reg0(17),
      R => p_0_in
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(18),
      Q => slv_reg0(18),
      R => p_0_in
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(19),
      Q => slv_reg0(19),
      R => p_0_in
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(20),
      Q => slv_reg0(20),
      R => p_0_in
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(21),
      Q => slv_reg0(21),
      R => p_0_in
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(22),
      Q => slv_reg0(22),
      R => p_0_in
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(23),
      Q => slv_reg0(23),
      R => p_0_in
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(24),
      Q => slv_reg0(24),
      R => p_0_in
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(25),
      Q => slv_reg0(25),
      R => p_0_in
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(26),
      Q => slv_reg0(26),
      R => p_0_in
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(27),
      Q => slv_reg0(27),
      R => p_0_in
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(28),
      Q => slv_reg0(28),
      R => p_0_in
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(29),
      Q => slv_reg0(29),
      R => p_0_in
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(2),
      Q => Q(1),
      R => p_0_in
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(30),
      Q => slv_reg0(30),
      R => p_0_in
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(31),
      Q => slv_reg0(31),
      R => p_0_in
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(3),
      Q => Q(2),
      R => p_0_in
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(4),
      Q => slv_reg0(4),
      R => p_0_in
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(5),
      Q => slv_reg0(5),
      R => p_0_in
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(6),
      Q => slv_reg0(6),
      R => p_0_in
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(7),
      Q => slv_reg0(7),
      R => p_0_in
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(8),
      Q => slv_reg0(8),
      R => p_0_in
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => ctrl_soft_rst_n1_out,
      D => s_axi_wdata(9),
      Q => slv_reg0(9),
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS is
  port (
    img_loaded : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    aclk : in STD_LOGIC;
    s_axis_tlast : in STD_LOGIC;
    ctrl_soft_rst_n : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    core_busy : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS : entity is "lenet5_conv_ip_v1_0_S_AXIS";
end design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS is
  signal \^img_loaded\ : STD_LOGIC;
  signal img_loaded_i_1_n_0 : STD_LOGIC;
  signal \img_wr_addr[2]_i_1_n_0\ : STD_LOGIC;
  signal \img_wr_addr[6]_i_2_n_0\ : STD_LOGIC;
  signal \img_wr_addr[9]_i_1_n_0\ : STD_LOGIC;
  signal \img_wr_addr[9]_i_2_n_0\ : STD_LOGIC;
  signal \img_wr_addr[9]_i_4_n_0\ : STD_LOGIC;
  signal \img_wr_addr[9]_i_5_n_0\ : STD_LOGIC;
  signal \img_wr_addr[9]_i_6_n_0\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[0]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[1]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[2]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[3]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[4]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[5]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[6]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[7]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[8]\ : STD_LOGIC;
  signal \img_wr_addr_reg_n_0_[9]\ : STD_LOGIC;
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \img_wr_addr[1]_i_1\ : label is "soft_lutpair103";
  attribute SOFT_HLUTNM of \img_wr_addr[2]_i_1\ : label is "soft_lutpair102";
  attribute SOFT_HLUTNM of \img_wr_addr[3]_i_1\ : label is "soft_lutpair102";
  attribute SOFT_HLUTNM of \img_wr_addr[4]_i_1\ : label is "soft_lutpair100";
  attribute SOFT_HLUTNM of \img_wr_addr[6]_i_2\ : label is "soft_lutpair103";
  attribute SOFT_HLUTNM of \img_wr_addr[8]_i_1\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \img_wr_addr[9]_i_3\ : label is "soft_lutpair101";
  attribute SOFT_HLUTNM of \img_wr_addr[9]_i_4\ : label is "soft_lutpair100";
begin
  img_loaded <= \^img_loaded\;
img_loaded_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFF80000FF00"
    )
        port map (
      I0 => \img_wr_addr[9]_i_4_n_0\,
      I1 => \img_wr_addr[9]_i_5_n_0\,
      I2 => s_axis_tlast,
      I3 => \^img_loaded\,
      I4 => core_busy,
      I5 => s_axis_tvalid,
      O => img_loaded_i_1_n_0
    );
img_loaded_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => img_loaded_i_1_n_0,
      Q => \^img_loaded\,
      R => SR(0)
    );
\img_wr_addr[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[0]\,
      O => \p_0_in__0\(0)
    );
\img_wr_addr[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[0]\,
      I1 => \img_wr_addr_reg_n_0_[1]\,
      O => \p_0_in__0\(1)
    );
\img_wr_addr[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[1]\,
      I1 => \img_wr_addr_reg_n_0_[0]\,
      I2 => \img_wr_addr_reg_n_0_[2]\,
      O => \img_wr_addr[2]_i_1_n_0\
    );
\img_wr_addr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[2]\,
      I1 => \img_wr_addr_reg_n_0_[0]\,
      I2 => \img_wr_addr_reg_n_0_[1]\,
      I3 => \img_wr_addr_reg_n_0_[3]\,
      O => \p_0_in__0\(3)
    );
\img_wr_addr[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[3]\,
      I1 => \img_wr_addr_reg_n_0_[1]\,
      I2 => \img_wr_addr_reg_n_0_[0]\,
      I3 => \img_wr_addr_reg_n_0_[2]\,
      I4 => \img_wr_addr_reg_n_0_[4]\,
      O => \p_0_in__0\(4)
    );
\img_wr_addr[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[4]\,
      I1 => \img_wr_addr_reg_n_0_[2]\,
      I2 => \img_wr_addr_reg_n_0_[0]\,
      I3 => \img_wr_addr_reg_n_0_[1]\,
      I4 => \img_wr_addr_reg_n_0_[3]\,
      I5 => \img_wr_addr_reg_n_0_[5]\,
      O => \p_0_in__0\(5)
    );
\img_wr_addr[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[5]\,
      I1 => \img_wr_addr_reg_n_0_[3]\,
      I2 => \img_wr_addr[6]_i_2_n_0\,
      I3 => \img_wr_addr_reg_n_0_[2]\,
      I4 => \img_wr_addr_reg_n_0_[4]\,
      I5 => \img_wr_addr_reg_n_0_[6]\,
      O => \p_0_in__0\(6)
    );
\img_wr_addr[6]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[0]\,
      I1 => \img_wr_addr_reg_n_0_[1]\,
      O => \img_wr_addr[6]_i_2_n_0\
    );
\img_wr_addr[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[6]\,
      I1 => \img_wr_addr[9]_i_6_n_0\,
      I2 => \img_wr_addr_reg_n_0_[7]\,
      O => \p_0_in__0\(7)
    );
\img_wr_addr[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[7]\,
      I1 => \img_wr_addr[9]_i_6_n_0\,
      I2 => \img_wr_addr_reg_n_0_[6]\,
      I3 => \img_wr_addr_reg_n_0_[8]\,
      O => \p_0_in__0\(8)
    );
\img_wr_addr[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F800FFFFFFFFFFFF"
    )
        port map (
      I0 => \img_wr_addr[9]_i_4_n_0\,
      I1 => \img_wr_addr[9]_i_5_n_0\,
      I2 => s_axis_tlast,
      I3 => \img_wr_addr[9]_i_2_n_0\,
      I4 => ctrl_soft_rst_n,
      I5 => aresetn,
      O => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr[9]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"10"
    )
        port map (
      I0 => \^img_loaded\,
      I1 => core_busy,
      I2 => s_axis_tvalid,
      O => \img_wr_addr[9]_i_2_n_0\
    );
\img_wr_addr[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[8]\,
      I1 => \img_wr_addr_reg_n_0_[6]\,
      I2 => \img_wr_addr[9]_i_6_n_0\,
      I3 => \img_wr_addr_reg_n_0_[7]\,
      I4 => \img_wr_addr_reg_n_0_[9]\,
      O => \p_0_in__0\(9)
    );
\img_wr_addr[9]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[1]\,
      I1 => \img_wr_addr_reg_n_0_[0]\,
      I2 => \img_wr_addr_reg_n_0_[3]\,
      I3 => \img_wr_addr_reg_n_0_[2]\,
      O => \img_wr_addr[9]_i_4_n_0\
    );
\img_wr_addr[9]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[4]\,
      I1 => \img_wr_addr_reg_n_0_[5]\,
      I2 => \img_wr_addr_reg_n_0_[6]\,
      I3 => \img_wr_addr_reg_n_0_[7]\,
      I4 => \img_wr_addr_reg_n_0_[9]\,
      I5 => \img_wr_addr_reg_n_0_[8]\,
      O => \img_wr_addr[9]_i_5_n_0\
    );
\img_wr_addr[9]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \img_wr_addr_reg_n_0_[4]\,
      I1 => \img_wr_addr_reg_n_0_[2]\,
      I2 => \img_wr_addr_reg_n_0_[0]\,
      I3 => \img_wr_addr_reg_n_0_[1]\,
      I4 => \img_wr_addr_reg_n_0_[3]\,
      I5 => \img_wr_addr_reg_n_0_[5]\,
      O => \img_wr_addr[9]_i_6_n_0\
    );
\img_wr_addr_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(0),
      Q => \img_wr_addr_reg_n_0_[0]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(1),
      Q => \img_wr_addr_reg_n_0_[1]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \img_wr_addr[2]_i_1_n_0\,
      Q => \img_wr_addr_reg_n_0_[2]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(3),
      Q => \img_wr_addr_reg_n_0_[3]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(4),
      Q => \img_wr_addr_reg_n_0_[4]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(5),
      Q => \img_wr_addr_reg_n_0_[5]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(6),
      Q => \img_wr_addr_reg_n_0_[6]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(7),
      Q => \img_wr_addr_reg_n_0_[7]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(8),
      Q => \img_wr_addr_reg_n_0_[8]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
\img_wr_addr_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \img_wr_addr[9]_i_2_n_0\,
      D => \p_0_in__0\(9),
      Q => \img_wr_addr_reg_n_0_[9]\,
      R => \img_wr_addr[9]_i_1_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2\ is
  port (
    \mac_acc_reg[20]\ : out STD_LOGIC;
    \mac_acc_reg[19]\ : out STD_LOGIC;
    \mac_acc_reg[18]\ : out STD_LOGIC;
    \mac_acc_reg[17]\ : out STD_LOGIC;
    \mac_acc_reg[16]\ : out STD_LOGIC;
    \mac_acc_reg[15]\ : out STD_LOGIC;
    \mac_acc_reg[14]\ : out STD_LOGIC;
    \mac_acc_reg[31]\ : out STD_LOGIC;
    \mac_acc_reg[21]\ : out STD_LOGIC;
    \mac_acc_reg[31]_0\ : out STD_LOGIC;
    \mac_acc_reg[21]_0\ : out STD_LOGIC;
    \mac_acc_reg[31]_1\ : out STD_LOGIC;
    \mac_acc_reg[21]_1\ : out STD_LOGIC;
    \mac_acc_reg[31]_2\ : out STD_LOGIC;
    \mac_acc_reg[21]_2\ : out STD_LOGIC;
    \mac_acc_reg[31]_3\ : out STD_LOGIC;
    \mac_acc_reg[21]_3\ : out STD_LOGIC;
    \mac_acc_reg[31]_4\ : out STD_LOGIC;
    \mac_acc_reg[21]_4\ : out STD_LOGIC;
    \mac_acc_reg[31]_5\ : out STD_LOGIC;
    \mac_acc_reg[21]_5\ : out STD_LOGIC;
    \mac_acc_reg[31]_6\ : out STD_LOGIC;
    \mac_acc_reg[21]_6\ : out STD_LOGIC;
    \mac_acc_reg[31]_7\ : out STD_LOGIC;
    \mac_acc_reg[21]_7\ : out STD_LOGIC;
    \mac_acc_reg[31]_8\ : out STD_LOGIC;
    \mac_acc_reg[21]_8\ : out STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S : in STD_LOGIC_VECTOR ( 4 downto 0 );
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[9][0]\ : in STD_LOGIC;
    \fc3_buf_reg[9]_1\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[8][0]\ : in STD_LOGIC;
    \fc3_buf_reg[8]_2\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[7][0]\ : in STD_LOGIC;
    \fc3_buf_reg[7]_3\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[6][0]\ : in STD_LOGIC;
    \fc3_buf_reg[6]_4\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[5][0]\ : in STD_LOGIC;
    \fc3_buf_reg[5]_5\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[4][0]\ : in STD_LOGIC;
    \fc3_buf_reg[4]_6\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[3][0]\ : in STD_LOGIC;
    \fc3_buf_reg[3]_7\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[2][0]\ : in STD_LOGIC;
    \fc3_buf_reg[2]_8\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[1][0]\ : in STD_LOGIC;
    \fc3_buf_reg[1]_9\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    \fc3_buf_reg[0][0]\ : in STD_LOGIC;
    \fc3_buf_reg[0]_10\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2\ : entity is "quant_scale_sat";
end \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2\;

architecture STRUCTURE of \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2\ is
  signal data_out10_in : STD_LOGIC;
  signal \data_out1_carry__0_n_4\ : STD_LOGIC;
  signal \data_out1_carry__0_n_5\ : STD_LOGIC;
  signal \data_out1_carry__0_n_6\ : STD_LOGIC;
  signal \data_out1_carry__0_n_7\ : STD_LOGIC;
  signal \data_out1_carry_i_10__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_11__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_i_12_n_0 : STD_LOGIC;
  signal data_out1_carry_i_13_n_0 : STD_LOGIC;
  signal data_out1_carry_i_1_n_0 : STD_LOGIC;
  signal data_out1_carry_i_2_n_0 : STD_LOGIC;
  signal \data_out1_carry_i_3__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_4__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_i_5_n_0 : STD_LOGIC;
  signal \data_out1_carry_i_6__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_7__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_8__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_9__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_n_0 : STD_LOGIC;
  signal data_out1_carry_n_1 : STD_LOGIC;
  signal data_out1_carry_n_2 : STD_LOGIC;
  signal data_out1_carry_n_3 : STD_LOGIC;
  signal data_out1_carry_n_4 : STD_LOGIC;
  signal data_out1_carry_n_5 : STD_LOGIC;
  signal data_out1_carry_n_6 : STD_LOGIC;
  signal data_out1_carry_n_7 : STD_LOGIC;
  signal NLW_data_out1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_data_out1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 5 );
  signal \NLW_data_out1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of data_out1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \data_out1_carry__0\ : label is 11;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \fc3_buf[0][6]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \fc3_buf[0][7]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \fc3_buf[1][6]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \fc3_buf[1][7]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \fc3_buf[2][6]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \fc3_buf[2][7]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \fc3_buf[3][6]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \fc3_buf[3][7]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \fc3_buf[4][6]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \fc3_buf[4][7]_i_1\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \fc3_buf[5][6]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \fc3_buf[5][7]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \fc3_buf[6][6]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \fc3_buf[6][7]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \fc3_buf[7][6]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \fc3_buf[7][7]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \fc3_buf[8][6]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \fc3_buf[8][7]_i_1\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \fc3_buf[9][1]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \fc3_buf[9][2]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \fc3_buf[9][3]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \fc3_buf[9][4]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \fc3_buf[9][5]_i_1\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \fc3_buf[9][6]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \fc3_buf[9][6]_i_3\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \fc3_buf[9][7]_i_1\ : label is "soft_lutpair32";
begin
data_out1_carry: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => data_out1_carry_n_0,
      CO(6) => data_out1_carry_n_1,
      CO(5) => data_out1_carry_n_2,
      CO(4) => data_out1_carry_n_3,
      CO(3) => data_out1_carry_n_4,
      CO(2) => data_out1_carry_n_5,
      CO(1) => data_out1_carry_n_6,
      CO(0) => data_out1_carry_n_7,
      DI(7) => Q(17),
      DI(6) => Q(17),
      DI(5) => data_out1_carry_i_1_n_0,
      DI(4) => data_out1_carry_i_2_n_0,
      DI(3) => \data_out1_carry_i_3__0_n_0\,
      DI(2) => \data_out1_carry_i_4__0_n_0\,
      DI(1) => data_out1_carry_i_5_n_0,
      DI(0) => Q(7),
      O(7 downto 0) => NLW_data_out1_carry_O_UNCONNECTED(7 downto 0),
      S(7) => \data_out1_carry_i_6__0_n_0\,
      S(6) => \data_out1_carry_i_7__0_n_0\,
      S(5) => \data_out1_carry_i_8__0_n_0\,
      S(4) => \data_out1_carry_i_9__0_n_0\,
      S(3) => \data_out1_carry_i_10__0_n_0\,
      S(2) => \data_out1_carry_i_11__0_n_0\,
      S(1) => data_out1_carry_i_12_n_0,
      S(0) => data_out1_carry_i_13_n_0
    );
\data_out1_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => data_out1_carry_n_0,
      CI_TOP => '0',
      CO(7 downto 5) => \NLW_data_out1_carry__0_CO_UNCONNECTED\(7 downto 5),
      CO(4) => data_out10_in,
      CO(3) => \data_out1_carry__0_n_4\,
      CO(2) => \data_out1_carry__0_n_5\,
      CO(1) => \data_out1_carry__0_n_6\,
      CO(0) => \data_out1_carry__0_n_7\,
      DI(7 downto 4) => B"0000",
      DI(3) => Q(17),
      DI(2) => Q(17),
      DI(1) => Q(17),
      DI(0) => Q(17),
      O(7 downto 0) => \NLW_data_out1_carry__0_O_UNCONNECTED\(7 downto 0),
      S(7 downto 5) => B"000",
      S(4 downto 0) => S(4 downto 0)
    );
data_out1_carry_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(17),
      I1 => Q(16),
      O => data_out1_carry_i_1_n_0
    );
\data_out1_carry_i_10__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(13),
      I1 => Q(12),
      O => \data_out1_carry_i_10__0_n_0\
    );
\data_out1_carry_i_11__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(11),
      I1 => Q(10),
      O => \data_out1_carry_i_11__0_n_0\
    );
data_out1_carry_i_12: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(9),
      I1 => Q(8),
      O => data_out1_carry_i_12_n_0
    );
data_out1_carry_i_13: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      O => data_out1_carry_i_13_n_0
    );
data_out1_carry_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(14),
      I1 => Q(15),
      O => data_out1_carry_i_2_n_0
    );
\data_out1_carry_i_3__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(12),
      I1 => Q(13),
      O => \data_out1_carry_i_3__0_n_0\
    );
\data_out1_carry_i_4__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => \data_out1_carry_i_4__0_n_0\
    );
data_out1_carry_i_5: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => data_out1_carry_i_5_n_0
    );
\data_out1_carry_i_6__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(17),
      O => \data_out1_carry_i_6__0_n_0\
    );
\data_out1_carry_i_7__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(17),
      O => \data_out1_carry_i_7__0_n_0\
    );
\data_out1_carry_i_8__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(16),
      I1 => Q(17),
      O => \data_out1_carry_i_8__0_n_0\
    );
\data_out1_carry_i_9__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(15),
      I1 => Q(14),
      O => \data_out1_carry_i_9__0_n_0\
    );
\fc3_buf[0][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[0][0]\,
      O => \mac_acc_reg[31]_8\
    );
\fc3_buf[0][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[0][0]\,
      I4 => \fc3_buf_reg[0]_10\(0),
      O => \mac_acc_reg[21]_8\
    );
\fc3_buf[1][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[1][0]\,
      O => \mac_acc_reg[31]_7\
    );
\fc3_buf[1][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[1][0]\,
      I4 => \fc3_buf_reg[1]_9\(0),
      O => \mac_acc_reg[21]_7\
    );
\fc3_buf[2][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[2][0]\,
      O => \mac_acc_reg[31]_6\
    );
\fc3_buf[2][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[2][0]\,
      I4 => \fc3_buf_reg[2]_8\(0),
      O => \mac_acc_reg[21]_6\
    );
\fc3_buf[3][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[3][0]\,
      O => \mac_acc_reg[31]_5\
    );
\fc3_buf[3][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[3][0]\,
      I4 => \fc3_buf_reg[3]_7\(0),
      O => \mac_acc_reg[21]_5\
    );
\fc3_buf[4][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[4][0]\,
      O => \mac_acc_reg[31]_4\
    );
\fc3_buf[4][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[4][0]\,
      I4 => \fc3_buf_reg[4]_6\(0),
      O => \mac_acc_reg[21]_4\
    );
\fc3_buf[5][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[5][0]\,
      O => \mac_acc_reg[31]_3\
    );
\fc3_buf[5][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[5][0]\,
      I4 => \fc3_buf_reg[5]_5\(0),
      O => \mac_acc_reg[21]_3\
    );
\fc3_buf[6][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[6][0]\,
      O => \mac_acc_reg[31]_2\
    );
\fc3_buf[6][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[6][0]\,
      I4 => \fc3_buf_reg[6]_4\(0),
      O => \mac_acc_reg[21]_2\
    );
\fc3_buf[7][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[7][0]\,
      O => \mac_acc_reg[31]_1\
    );
\fc3_buf[7][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[7][0]\,
      I4 => \fc3_buf_reg[7]_3\(0),
      O => \mac_acc_reg[21]_1\
    );
\fc3_buf[8][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[8][0]\,
      O => \mac_acc_reg[31]_0\
    );
\fc3_buf[8][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[8][0]\,
      I4 => \fc3_buf_reg[8]_2\(0),
      O => \mac_acc_reg[21]_0\
    );
\fc3_buf[9][0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(0),
      I1 => data_out10_in,
      O => \mac_acc_reg[14]\
    );
\fc3_buf[9][1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => data_out10_in,
      I1 => Q(1),
      O => \mac_acc_reg[15]\
    );
\fc3_buf[9][2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(2),
      I1 => data_out10_in,
      O => \mac_acc_reg[16]\
    );
\fc3_buf[9][3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(3),
      I1 => data_out10_in,
      O => \mac_acc_reg[17]\
    );
\fc3_buf[9][4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(4),
      I1 => data_out10_in,
      O => \mac_acc_reg[18]\
    );
\fc3_buf[9][5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(5),
      I1 => data_out10_in,
      O => \mac_acc_reg[19]\
    );
\fc3_buf[9][6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => data_out10_in,
      I1 => CO(0),
      I2 => \fc3_buf_reg[9][0]\,
      O => \mac_acc_reg[31]\
    );
\fc3_buf[9][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => Q(6),
      I1 => data_out10_in,
      O => \mac_acc_reg[20]\
    );
\fc3_buf[9][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"32FF3200"
    )
        port map (
      I0 => Q(7),
      I1 => data_out10_in,
      I2 => CO(0),
      I3 => \fc3_buf_reg[9][0]\,
      I4 => \fc3_buf_reg[9]_1\(0),
      O => \mac_acc_reg[21]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3\ is
  port (
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    Q : in STD_LOGIC_VECTOR ( 11 downto 0 );
    DI : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3\ : entity is "quant_scale_sat";
end \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3\;

architecture STRUCTURE of \design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3\ is
  signal \data_out1_carry__0_n_4\ : STD_LOGIC;
  signal \data_out1_carry__0_n_5\ : STD_LOGIC;
  signal \data_out1_carry__0_n_6\ : STD_LOGIC;
  signal \data_out1_carry__0_n_7\ : STD_LOGIC;
  signal data_out1_carry_i_10_n_0 : STD_LOGIC;
  signal data_out1_carry_i_11_n_0 : STD_LOGIC;
  signal \data_out1_carry_i_12__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_13__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_i_14_n_0 : STD_LOGIC;
  signal \data_out1_carry_i_1__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry_i_2__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_i_3_n_0 : STD_LOGIC;
  signal data_out1_carry_i_4_n_0 : STD_LOGIC;
  signal \data_out1_carry_i_5__0_n_0\ : STD_LOGIC;
  signal data_out1_carry_i_6_n_0 : STD_LOGIC;
  signal data_out1_carry_i_7_n_0 : STD_LOGIC;
  signal data_out1_carry_i_8_n_0 : STD_LOGIC;
  signal data_out1_carry_i_9_n_0 : STD_LOGIC;
  signal data_out1_carry_n_0 : STD_LOGIC;
  signal data_out1_carry_n_1 : STD_LOGIC;
  signal data_out1_carry_n_2 : STD_LOGIC;
  signal data_out1_carry_n_3 : STD_LOGIC;
  signal data_out1_carry_n_4 : STD_LOGIC;
  signal data_out1_carry_n_5 : STD_LOGIC;
  signal data_out1_carry_n_6 : STD_LOGIC;
  signal data_out1_carry_n_7 : STD_LOGIC;
  signal NLW_data_out1_carry_O_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_data_out1_carry__0_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 5 );
  signal \NLW_data_out1_carry__0_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of data_out1_carry : label is 11;
  attribute COMPARATOR_THRESHOLD of \data_out1_carry__0\ : label is 11;
begin
data_out1_carry: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => data_out1_carry_n_0,
      CO(6) => data_out1_carry_n_1,
      CO(5) => data_out1_carry_n_2,
      CO(4) => data_out1_carry_n_3,
      CO(3) => data_out1_carry_n_4,
      CO(2) => data_out1_carry_n_5,
      CO(1) => data_out1_carry_n_6,
      CO(0) => data_out1_carry_n_7,
      DI(7) => \data_out1_carry_i_1__0_n_0\,
      DI(6) => \data_out1_carry_i_2__0_n_0\,
      DI(5) => data_out1_carry_i_3_n_0,
      DI(4) => data_out1_carry_i_4_n_0,
      DI(3) => \data_out1_carry_i_5__0_n_0\,
      DI(2) => data_out1_carry_i_6_n_0,
      DI(1) => data_out1_carry_i_7_n_0,
      DI(0) => data_out1_carry_i_8_n_0,
      O(7 downto 0) => NLW_data_out1_carry_O_UNCONNECTED(7 downto 0),
      S(7) => Q(11),
      S(6) => Q(11),
      S(5) => data_out1_carry_i_9_n_0,
      S(4) => data_out1_carry_i_10_n_0,
      S(3) => data_out1_carry_i_11_n_0,
      S(2) => \data_out1_carry_i_12__0_n_0\,
      S(1) => \data_out1_carry_i_13__0_n_0\,
      S(0) => data_out1_carry_i_14_n_0
    );
\data_out1_carry__0\: unisim.vcomponents.CARRY8
     port map (
      CI => data_out1_carry_n_0,
      CI_TOP => '0',
      CO(7 downto 5) => \NLW_data_out1_carry__0_CO_UNCONNECTED\(7 downto 5),
      CO(4) => CO(0),
      CO(3) => \data_out1_carry__0_n_4\,
      CO(2) => \data_out1_carry__0_n_5\,
      CO(1) => \data_out1_carry__0_n_6\,
      CO(0) => \data_out1_carry__0_n_7\,
      DI(7 downto 4) => B"0000",
      DI(3 downto 0) => DI(3 downto 0),
      O(7 downto 0) => \NLW_data_out1_carry__0_O_UNCONNECTED\(7 downto 0),
      S(7 downto 5) => B"000",
      S(4) => Q(11),
      S(3) => Q(11),
      S(2) => Q(11),
      S(1) => Q(11),
      S(0) => Q(11)
    );
data_out1_carry_i_10: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(9),
      I1 => Q(8),
      O => data_out1_carry_i_10_n_0
    );
data_out1_carry_i_11: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(7),
      I1 => Q(6),
      O => data_out1_carry_i_11_n_0
    );
\data_out1_carry_i_12__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(5),
      I1 => Q(4),
      O => \data_out1_carry_i_12__0_n_0\
    );
\data_out1_carry_i_13__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(3),
      I1 => Q(2),
      O => \data_out1_carry_i_13__0_n_0\
    );
data_out1_carry_i_14: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(1),
      I1 => Q(0),
      O => data_out1_carry_i_14_n_0
    );
\data_out1_carry_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(11),
      O => \data_out1_carry_i_1__0_n_0\
    );
\data_out1_carry_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(11),
      O => \data_out1_carry_i_2__0_n_0\
    );
data_out1_carry_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(11),
      I1 => Q(10),
      O => data_out1_carry_i_3_n_0
    );
data_out1_carry_i_4: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(8),
      I1 => Q(9),
      O => data_out1_carry_i_4_n_0
    );
\data_out1_carry_i_5__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(6),
      I1 => Q(7),
      O => \data_out1_carry_i_5__0_n_0\
    );
data_out1_carry_i_6: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(4),
      I1 => Q(5),
      O => data_out1_carry_i_6_n_0
    );
data_out1_carry_i_7: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(2),
      I1 => Q(3),
      O => data_out1_carry_i_7_n_0
    );
data_out1_carry_i_8: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(1),
      O => data_out1_carry_i_8_n_0
    );
data_out1_carry_i_9: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => data_out1_carry_i_9_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_fc_layers_engine is
  port (
    D : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 3 downto 0 );
    done_reg_0 : out STD_LOGIC;
    done_reg_1 : out STD_LOGIC;
    \FSM_sequential_state_reg[1]\ : out STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    core_busy : in STD_LOGIC;
    \S_AXI_RDATA_reg[3]\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    core_done : in STD_LOGIC;
    ctrl_soft_rst_n : in STD_LOGIC;
    done_reg_2 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    aclk : in STD_LOGIC;
    \max_score_reg[7]_0\ : in STD_LOGIC;
    \neuron_cnt_reg[6]_0\ : in STD_LOGIC;
    sys_rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_fc_layers_engine : entity is "fc_layers_engine";
end design_1_LeNet5_Conv_IP_0_0_fc_layers_engine;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_fc_layers_engine is
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[3]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[5]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[5]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[5]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_5_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_6_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[7]_i_7_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[5]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[7]\ : STD_LOGIC;
  signal \^q\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal best_class : STD_LOGIC_VECTOR ( 0 to 0 );
  signal best_class0 : STD_LOGIC;
  signal \best_class[0]_i_1_n_0\ : STD_LOGIC;
  signal \best_class[1]_i_1_n_0\ : STD_LOGIC;
  signal \best_class[2]_i_1_n_0\ : STD_LOGIC;
  signal \best_class[3]_i_1_n_0\ : STD_LOGIC;
  signal \best_class_reg_n_0_[0]\ : STD_LOGIC;
  signal \best_class_reg_n_0_[1]\ : STD_LOGIC;
  signal \best_class_reg_n_0_[2]\ : STD_LOGIC;
  signal \best_class_reg_n_0_[3]\ : STD_LOGIC;
  signal \class_out[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_1__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_1_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_2__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_2_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_3__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_3_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_4__0_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_4_n_0\ : STD_LOGIC;
  signal \data_out1_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \done_i_1__1_n_0\ : STD_LOGIC;
  signal \^done_reg_0\ : STD_LOGIC;
  signal fc1_buf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal fc2_buf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal fc3_buf : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \fc3_buf[0][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[1][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[2][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[2][6]_i_3_n_0\ : STD_LOGIC;
  signal \fc3_buf[3][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[4][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[5][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[5][6]_i_3_n_0\ : STD_LOGIC;
  signal \fc3_buf[6][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[6][6]_i_3_n_0\ : STD_LOGIC;
  signal \fc3_buf[7][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[7][6]_i_3_n_0\ : STD_LOGIC;
  signal \fc3_buf[8][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[8][6]_i_3_n_0\ : STD_LOGIC;
  signal \fc3_buf[9][6]_i_2_n_0\ : STD_LOGIC;
  signal \fc3_buf[9][6]_i_4_n_0\ : STD_LOGIC;
  signal \fc3_buf[9][6]_i_5_n_0\ : STD_LOGIC;
  signal \fc3_buf[9][6]_i_6_n_0\ : STD_LOGIC;
  signal \fc3_buf_reg[0]_10\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[1]_9\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[2]_8\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[3]_7\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[4]_6\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[5]_5\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[6]_4\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[7]_3\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[8]_2\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \fc3_buf_reg[9]_1\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal input_cnt : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \input_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \input_cnt[8]_i_2_n_0\ : STD_LOGIC;
  signal \input_cnt[8]_i_3_n_0\ : STD_LOGIC;
  signal \input_cnt[8]_i_4_n_0\ : STD_LOGIC;
  signal \input_cnt[8]_i_5_n_0\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[0]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[1]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[2]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[3]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[4]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[5]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[6]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[7]\ : STD_LOGIC;
  signal \input_cnt_reg_n_0_[8]\ : STD_LOGIC;
  signal mac_acc : STD_LOGIC_VECTOR ( 0 to 0 );
  signal mac_acc1 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \mac_acc[0]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[10]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[11]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[12]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[13]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[14]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_10_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_11_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_14_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_15_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_16_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_17_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_18_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_19_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_20_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_21_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_22_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_23_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_24_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_25_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_26_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_27_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_28_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_29_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_30_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_31_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_32_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_33_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_34_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_4_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_5_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_6_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_7_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_8_n_0\ : STD_LOGIC;
  signal \mac_acc[15]_i_9_n_0\ : STD_LOGIC;
  signal \mac_acc[16]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[17]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[18]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[19]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[1]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[20]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[21]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[22]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_10_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_11_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_3_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_4_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_5_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_6_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_7_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_8_n_0\ : STD_LOGIC;
  signal \mac_acc[23]_i_9_n_0\ : STD_LOGIC;
  signal \mac_acc[24]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[25]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[26]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[27]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[28]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[29]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[2]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[30]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_10_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_11_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_2_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_4_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_5_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_6_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_7_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_8_n_0\ : STD_LOGIC;
  signal \mac_acc[31]_i_9_n_0\ : STD_LOGIC;
  signal \mac_acc[3]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[4]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[5]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[6]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_10_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_3_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_4_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_5_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_6_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_7_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_8_n_0\ : STD_LOGIC;
  signal \mac_acc[7]_i_9_n_0\ : STD_LOGIC;
  signal \mac_acc[8]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc[9]_i_1_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_12_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_13_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_13_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_13_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_2_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_35_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_36_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_36_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_36_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_36_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_37_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_37_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_37_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_37_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_3_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_3_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[15]_i_3_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[23]_i_2_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[31]_i_3_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_11_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_12_n_9\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_1\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_10\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_11\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_12\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_13\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_14\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_15\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_2\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_3\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_4\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_5\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_6\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_7\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_8\ : STD_LOGIC;
  signal \mac_acc_reg[7]_i_2_n_9\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[0]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[10]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[11]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[12]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[13]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[14]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[15]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[16]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[17]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[18]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[19]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[1]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[20]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[21]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[22]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[23]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[24]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[25]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[26]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[27]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[28]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[29]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[2]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[30]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[3]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[4]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[5]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[6]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[7]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[8]\ : STD_LOGIC;
  signal \mac_acc_reg_n_0_[9]\ : STD_LOGIC;
  signal mac_en : STD_LOGIC;
  signal mac_en_i_2_n_0 : STD_LOGIC;
  signal mac_en_i_3_n_0 : STD_LOGIC;
  signal mac_en_i_4_n_0 : STD_LOGIC;
  signal mac_en_reg_n_0 : STD_LOGIC;
  signal \max_score[0]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[0]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[0]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[0]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[1]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[1]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[1]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[1]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[2]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[2]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[2]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[2]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[3]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[3]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[3]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[3]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[4]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[4]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[4]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[4]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[5]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[5]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[5]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[5]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[6]_i_1_n_0\ : STD_LOGIC;
  signal \max_score[6]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[6]_i_3_n_0\ : STD_LOGIC;
  signal \max_score[6]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_10_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_11_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_12_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_13_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_14_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_15_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_16_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_2_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_4_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_5_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_6_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_7_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_8_n_0\ : STD_LOGIC;
  signal \max_score[7]_i_9_n_0\ : STD_LOGIC;
  signal \max_score_reg[7]_i_3_n_5\ : STD_LOGIC;
  signal \max_score_reg[7]_i_3_n_6\ : STD_LOGIC;
  signal \max_score_reg[7]_i_3_n_7\ : STD_LOGIC;
  signal \max_score_reg_n_0_[0]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[1]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[2]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[3]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[4]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[5]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[6]\ : STD_LOGIC;
  signal \max_score_reg_n_0_[7]\ : STD_LOGIC;
  signal neuron_cnt : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal \neuron_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \neuron_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \neuron_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \neuron_cnt[2]_i_2_n_0\ : STD_LOGIC;
  signal \neuron_cnt[2]_i_3_n_0\ : STD_LOGIC;
  signal \neuron_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \neuron_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal \neuron_cnt[3]_i_3_n_0\ : STD_LOGIC;
  signal \neuron_cnt[3]_i_4_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_2_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_3_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_4_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_5_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_6_n_0\ : STD_LOGIC;
  signal \neuron_cnt[4]_i_7_n_0\ : STD_LOGIC;
  signal \neuron_cnt[5]_i_2_n_0\ : STD_LOGIC;
  signal \neuron_cnt[5]_i_3_n_0\ : STD_LOGIC;
  signal \neuron_cnt[5]_i_4_n_0\ : STD_LOGIC;
  signal \neuron_cnt[5]_i_5_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_2_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_3_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_4_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_5_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_6_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_7_n_0\ : STD_LOGIC;
  signal \neuron_cnt[6]_i_8_n_0\ : STD_LOGIC;
  signal \neuron_cnt__0\ : STD_LOGIC_VECTOR ( 5 downto 4 );
  signal p_0_in0 : STD_LOGIC;
  signal u_quant_fc2_n_0 : STD_LOGIC;
  signal u_quant_fc2_n_1 : STD_LOGIC;
  signal u_quant_fc2_n_10 : STD_LOGIC;
  signal u_quant_fc2_n_11 : STD_LOGIC;
  signal u_quant_fc2_n_12 : STD_LOGIC;
  signal u_quant_fc2_n_13 : STD_LOGIC;
  signal u_quant_fc2_n_14 : STD_LOGIC;
  signal u_quant_fc2_n_15 : STD_LOGIC;
  signal u_quant_fc2_n_16 : STD_LOGIC;
  signal u_quant_fc2_n_17 : STD_LOGIC;
  signal u_quant_fc2_n_18 : STD_LOGIC;
  signal u_quant_fc2_n_19 : STD_LOGIC;
  signal u_quant_fc2_n_2 : STD_LOGIC;
  signal u_quant_fc2_n_20 : STD_LOGIC;
  signal u_quant_fc2_n_21 : STD_LOGIC;
  signal u_quant_fc2_n_22 : STD_LOGIC;
  signal u_quant_fc2_n_23 : STD_LOGIC;
  signal u_quant_fc2_n_24 : STD_LOGIC;
  signal u_quant_fc2_n_25 : STD_LOGIC;
  signal u_quant_fc2_n_26 : STD_LOGIC;
  signal u_quant_fc2_n_3 : STD_LOGIC;
  signal u_quant_fc2_n_4 : STD_LOGIC;
  signal u_quant_fc2_n_5 : STD_LOGIC;
  signal u_quant_fc2_n_6 : STD_LOGIC;
  signal u_quant_fc2_n_7 : STD_LOGIC;
  signal u_quant_fc2_n_8 : STD_LOGIC;
  signal u_quant_fc2_n_9 : STD_LOGIC;
  signal u_quant_fc3_n_0 : STD_LOGIC;
  signal \NLW_mac_acc_reg[15]_i_13_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \NLW_mac_acc_reg[15]_i_13_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 3 );
  signal \NLW_mac_acc_reg[15]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal \NLW_mac_acc_reg[15]_i_36_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_mac_acc_reg[15]_i_36_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_mac_acc_reg[15]_i_37_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_mac_acc_reg[15]_i_37_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 2 );
  signal \NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_max_score_reg[7]_i_3_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal \NLW_max_score_reg[7]_i_3_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state[1]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \FSM_onehot_state[3]_i_1\ : label is "soft_lutpair71";
  attribute SOFT_HLUTNM of \FSM_onehot_state[3]_i_4\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \FSM_onehot_state[5]_i_1\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \FSM_onehot_state[7]_i_4\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \FSM_onehot_state[7]_i_5\ : label is "soft_lutpair47";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[3]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[4]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[5]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[6]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[7]\ : label is "S_IDLE:00000001,S_FC1_MAC:00000100,S_FC2_MAC:00010000,S_FC3_MAC:01000000,S_FC1_BIAS:00000010,S_FC2_BIAS:00001000,S_FC3_BIAS:00100000,S_ARGMAX:10000000";
  attribute SOFT_HLUTNM of \best_class[0]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \best_class[1]_i_1\ : label is "soft_lutpair82";
  attribute SOFT_HLUTNM of \best_class[2]_i_1\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \best_class[3]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \done_i_1__1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \done_i_1__2\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \fc3_buf[2][6]_i_3\ : label is "soft_lutpair81";
  attribute SOFT_HLUTNM of \fc3_buf[5][6]_i_3\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \fc3_buf[6][6]_i_3\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \fc3_buf[7][6]_i_3\ : label is "soft_lutpair80";
  attribute SOFT_HLUTNM of \fc3_buf[8][6]_i_3\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \fc3_buf[9][6]_i_4\ : label is "soft_lutpair79";
  attribute SOFT_HLUTNM of \input_cnt[0]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \input_cnt[1]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \input_cnt[3]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \input_cnt[8]_i_2\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \input_cnt[8]_i_3\ : label is "soft_lutpair74";
  attribute SOFT_HLUTNM of \input_cnt[8]_i_4\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \mac_acc[0]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \mac_acc[10]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \mac_acc[11]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \mac_acc[12]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \mac_acc[13]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \mac_acc[14]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \mac_acc[15]_i_1\ : label is "soft_lutpair60";
  attribute HLUTNM : string;
  attribute HLUTNM of \mac_acc[15]_i_22\ : label is "lutpair0";
  attribute HLUTNM of \mac_acc[15]_i_31\ : label is "lutpair0";
  attribute SOFT_HLUTNM of \mac_acc[16]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \mac_acc[17]_i_1\ : label is "soft_lutpair61";
  attribute SOFT_HLUTNM of \mac_acc[18]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \mac_acc[19]_i_1\ : label is "soft_lutpair62";
  attribute SOFT_HLUTNM of \mac_acc[1]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \mac_acc[20]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \mac_acc[21]_i_1\ : label is "soft_lutpair63";
  attribute SOFT_HLUTNM of \mac_acc[22]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \mac_acc[23]_i_1\ : label is "soft_lutpair64";
  attribute SOFT_HLUTNM of \mac_acc[24]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \mac_acc[25]_i_1\ : label is "soft_lutpair65";
  attribute SOFT_HLUTNM of \mac_acc[26]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \mac_acc[27]_i_1\ : label is "soft_lutpair66";
  attribute SOFT_HLUTNM of \mac_acc[28]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \mac_acc[29]_i_1\ : label is "soft_lutpair67";
  attribute SOFT_HLUTNM of \mac_acc[2]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \mac_acc[30]_i_1\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \mac_acc[31]_i_2\ : label is "soft_lutpair68";
  attribute SOFT_HLUTNM of \mac_acc[3]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \mac_acc[4]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \mac_acc[5]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \mac_acc[6]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \mac_acc[7]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \mac_acc[8]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \mac_acc[9]_i_1\ : label is "soft_lutpair57";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \mac_acc_reg[15]_i_12\ : label is 35;
  attribute ADDER_THRESHOLD of \mac_acc_reg[15]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \mac_acc_reg[15]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \mac_acc_reg[23]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \mac_acc_reg[31]_i_3\ : label is 35;
  attribute ADDER_THRESHOLD of \mac_acc_reg[7]_i_2\ : label is 35;
  attribute SOFT_HLUTNM of mac_en_i_2 : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \max_score[0]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \max_score[1]_i_1\ : label is "soft_lutpair75";
  attribute SOFT_HLUTNM of \max_score[2]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \max_score[3]_i_1\ : label is "soft_lutpair76";
  attribute SOFT_HLUTNM of \max_score[4]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \max_score[5]_i_1\ : label is "soft_lutpair78";
  attribute SOFT_HLUTNM of \max_score[6]_i_1\ : label is "soft_lutpair77";
  attribute SOFT_HLUTNM of \max_score[7]_i_15\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \max_score[7]_i_2\ : label is "soft_lutpair74";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \max_score_reg[7]_i_3\ : label is 11;
  attribute SOFT_HLUTNM of \neuron_cnt[2]_i_2\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \neuron_cnt[3]_i_2\ : label is "soft_lutpair69";
  attribute SOFT_HLUTNM of \neuron_cnt[3]_i_3\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \neuron_cnt[3]_i_4\ : label is "soft_lutpair72";
  attribute SOFT_HLUTNM of \neuron_cnt[4]_i_6\ : label is "soft_lutpair73";
  attribute SOFT_HLUTNM of \neuron_cnt[4]_i_7\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \neuron_cnt[5]_i_2\ : label is "soft_lutpair70";
  attribute SOFT_HLUTNM of \neuron_cnt[5]_i_3\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \neuron_cnt[5]_i_4\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \neuron_cnt[6]_i_2\ : label is "soft_lutpair50";
begin
  Q(3 downto 0) <= \^q\(3 downto 0);
  done_reg_0 <= \^done_reg_0\;
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => \FSM_onehot_state[3]_i_3_n_0\,
      I2 => fc1_buf(0),
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \FSM_onehot_state[3]_i_2_n_0\,
      I1 => fc1_buf(0),
      I2 => \FSM_onehot_state[3]_i_3_n_0\,
      O => \FSM_onehot_state[3]_i_1_n_0\
    );
\FSM_onehot_state[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA8AAAAAAAAAAAAA"
    )
        port map (
      I0 => fc2_buf(0),
      I1 => \FSM_onehot_state[3]_i_4_n_0\,
      I2 => neuron_cnt(4),
      I3 => neuron_cnt(2),
      I4 => \fc3_buf[7][6]_i_3_n_0\,
      I5 => neuron_cnt(6),
      O => \FSM_onehot_state[3]_i_2_n_0\
    );
\FSM_onehot_state[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => \fc3_buf[7][6]_i_3_n_0\,
      I1 => neuron_cnt(2),
      I2 => neuron_cnt(4),
      I3 => neuron_cnt(6),
      I4 => neuron_cnt(5),
      I5 => neuron_cnt(3),
      O => \FSM_onehot_state[3]_i_3_n_0\
    );
\FSM_onehot_state[3]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => neuron_cnt(5),
      I1 => neuron_cnt(4),
      I2 => neuron_cnt(3),
      O => \FSM_onehot_state[3]_i_4_n_0\
    );
\FSM_onehot_state[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => \FSM_onehot_state[5]_i_2_n_0\,
      I1 => fc2_buf(0),
      I2 => \FSM_onehot_state[5]_i_3_n_0\,
      O => \FSM_onehot_state[5]_i_1_n_0\
    );
\FSM_onehot_state[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAAAAAAAAAAAAA"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => neuron_cnt(2),
      I2 => neuron_cnt(1),
      I3 => \FSM_onehot_state[7]_i_5_n_0\,
      I4 => neuron_cnt(3),
      I5 => neuron_cnt(0),
      O => \FSM_onehot_state[5]_i_2_n_0\
    );
\FSM_onehot_state[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000800"
    )
        port map (
      I0 => neuron_cnt(6),
      I1 => \fc3_buf[7][6]_i_3_n_0\,
      I2 => neuron_cnt(2),
      I3 => neuron_cnt(4),
      I4 => neuron_cnt(5),
      I5 => neuron_cnt(3),
      O => \FSM_onehot_state[5]_i_3_n_0\
    );
\FSM_onehot_state[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFD5FF"
    )
        port map (
      I0 => \FSM_onehot_state[7]_i_3_n_0\,
      I1 => \neuron_cnt_reg[6]_0\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \FSM_onehot_state[7]_i_4_n_0\,
      I4 => \class_out[3]_i_1_n_0\,
      O => \FSM_onehot_state[7]_i_1_n_0\
    );
\FSM_onehot_state[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000000000000000"
    )
        port map (
      I0 => neuron_cnt(2),
      I1 => neuron_cnt(1),
      I2 => \FSM_onehot_state[7]_i_5_n_0\,
      I3 => neuron_cnt(3),
      I4 => neuron_cnt(0),
      I5 => fc3_buf(0),
      O => \FSM_onehot_state[7]_i_2_n_0\
    );
\FSM_onehot_state[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000077707770777"
    )
        port map (
      I0 => \fc3_buf[9][6]_i_5_n_0\,
      I1 => fc3_buf(0),
      I2 => \FSM_onehot_state[7]_i_6_n_0\,
      I3 => fc2_buf(0),
      I4 => \FSM_onehot_state[7]_i_7_n_0\,
      I5 => fc1_buf(0),
      O => \FSM_onehot_state[7]_i_3_n_0\
    );
\FSM_onehot_state[7]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[5]\,
      I1 => \FSM_onehot_state_reg_n_0_[3]\,
      I2 => \FSM_onehot_state_reg_n_0_[1]\,
      O => \FSM_onehot_state[7]_i_4_n_0\
    );
\FSM_onehot_state[7]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => neuron_cnt(5),
      I1 => neuron_cnt(4),
      I2 => neuron_cnt(6),
      O => \FSM_onehot_state[7]_i_5_n_0\
    );
\FSM_onehot_state[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000020"
    )
        port map (
      I0 => \input_cnt[8]_i_5_n_0\,
      I1 => \input_cnt_reg_n_0_[2]\,
      I2 => \input_cnt_reg_n_0_[0]\,
      I3 => \input_cnt_reg_n_0_[1]\,
      I4 => \input_cnt_reg_n_0_[8]\,
      I5 => \input_cnt_reg_n_0_[7]\,
      O => \FSM_onehot_state[7]_i_6_n_0\
    );
\FSM_onehot_state[7]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0020000000000000"
    )
        port map (
      I0 => \fc3_buf[9][6]_i_6_n_0\,
      I1 => \input_cnt_reg_n_0_[2]\,
      I2 => \input_cnt_reg_n_0_[4]\,
      I3 => \input_cnt_reg_n_0_[6]\,
      I4 => \input_cnt_reg_n_0_[8]\,
      I5 => \input_cnt_reg_n_0_[7]\,
      O => \FSM_onehot_state[7]_i_7_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDPE
    generic map(
      INIT => '1'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      D => \FSM_onehot_state_reg_n_0_[7]\,
      PRE => \max_score_reg[7]_0\,
      Q => \FSM_onehot_state_reg_n_0_[0]\
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[1]\
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state_reg_n_0_[1]\,
      Q => fc1_buf(0)
    );
\FSM_onehot_state_reg[3]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state[3]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[3]\
    );
\FSM_onehot_state_reg[4]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state_reg_n_0_[3]\,
      Q => fc2_buf(0)
    );
\FSM_onehot_state_reg[5]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state[5]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[5]\
    );
\FSM_onehot_state_reg[6]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state_reg_n_0_[5]\,
      Q => fc3_buf(0)
    );
\FSM_onehot_state_reg[7]\: unisim.vcomponents.FDCE
    generic map(
      INIT => '0'
    )
        port map (
      C => aclk,
      CE => \FSM_onehot_state[7]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \FSM_onehot_state[7]_i_2_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[7]\
    );
\S_AXI_RDATA[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(0),
      I1 => s_axi_araddr(1),
      I2 => core_busy,
      I3 => s_axi_araddr(0),
      I4 => \S_AXI_RDATA_reg[3]\(0),
      O => D(0)
    );
\S_AXI_RDATA[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(1),
      I1 => s_axi_araddr(1),
      I2 => core_done,
      I3 => s_axi_araddr(0),
      I4 => ctrl_soft_rst_n,
      O => D(1)
    );
\S_AXI_RDATA[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30BB3088"
    )
        port map (
      I0 => \^q\(2),
      I1 => s_axi_araddr(1),
      I2 => \^done_reg_0\,
      I3 => s_axi_araddr(0),
      I4 => \S_AXI_RDATA_reg[3]\(1),
      O => D(2)
    );
\S_AXI_RDATA[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0A0C"
    )
        port map (
      I0 => \^q\(3),
      I1 => \S_AXI_RDATA_reg[3]\(2),
      I2 => s_axi_araddr(0),
      I3 => s_axi_araddr(1),
      O => D(3)
    );
\best_class[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(0),
      O => \best_class[0]_i_1_n_0\
    );
\best_class[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(1),
      O => \best_class[1]_i_1_n_0\
    );
\best_class[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(2),
      O => \best_class[2]_i_1_n_0\
    );
\best_class[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(3),
      O => \best_class[3]_i_1_n_0\
    );
\best_class_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \best_class[0]_i_1_n_0\,
      Q => \best_class_reg_n_0_[0]\
    );
\best_class_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \best_class[1]_i_1_n_0\,
      Q => \best_class_reg_n_0_[1]\
    );
\best_class_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \best_class[2]_i_1_n_0\,
      Q => \best_class_reg_n_0_[2]\
    );
\best_class_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \best_class[3]_i_1_n_0\,
      Q => \best_class_reg_n_0_[3]\
    );
busy_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"83"
    )
        port map (
      I0 => \^done_reg_0\,
      I1 => done_reg_2(0),
      I2 => done_reg_2(1),
      O => done_reg_1
    );
\class_out[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAA08"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(3),
      I2 => \fc3_buf[8][6]_i_3_n_0\,
      I3 => neuron_cnt(5),
      I4 => neuron_cnt(4),
      I5 => neuron_cnt(6),
      O => \class_out[3]_i_1_n_0\
    );
\class_out_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \class_out[3]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \best_class_reg_n_0_[0]\,
      Q => \^q\(0)
    );
\class_out_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \class_out[3]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \best_class_reg_n_0_[1]\,
      Q => \^q\(1)
    );
\class_out_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \class_out[3]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \best_class_reg_n_0_[2]\,
      Q => \^q\(2)
    );
\class_out_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \class_out[3]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \best_class_reg_n_0_[3]\,
      Q => \^q\(3)
    );
\data_out1_carry__0_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_1_n_0\
    );
\data_out1_carry__0_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_1__0_n_0\
    );
\data_out1_carry__0_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_2_n_0\
    );
\data_out1_carry__0_i_2__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_2__0_n_0\
    );
\data_out1_carry__0_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_3_n_0\
    );
\data_out1_carry__0_i_3__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_3__0_n_0\
    );
\data_out1_carry__0_i_4\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_4_n_0\
    );
\data_out1_carry__0_i_4__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_4__0_n_0\
    );
\data_out1_carry__0_i_5\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => p_0_in0,
      O => \data_out1_carry__0_i_5_n_0\
    );
\done_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"ABA8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => \FSM_onehot_state_reg_n_0_[0]\,
      I2 => \class_out[3]_i_1_n_0\,
      I3 => \^done_reg_0\,
      O => \done_i_1__1_n_0\
    );
\done_i_1__2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => done_reg_2(1),
      I1 => \^done_reg_0\,
      O => \FSM_sequential_state_reg[1]\
    );
done_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \max_score_reg[7]_0\,
      D => \done_i_1__1_n_0\,
      Q => \^done_reg_0\
    );
\fc3_buf[0][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000008000"
    )
        port map (
      I0 => \fc3_buf[8][6]_i_3_n_0\,
      I1 => sys_rst_n,
      I2 => \fc3_buf[9][6]_i_5_n_0\,
      I3 => fc3_buf(0),
      I4 => neuron_cnt(0),
      I5 => neuron_cnt(3),
      O => \fc3_buf[0][6]_i_2_n_0\
    );
\fc3_buf[1][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(0),
      I2 => \fc3_buf[2][6]_i_3_n_0\,
      I3 => sys_rst_n,
      I4 => \fc3_buf[9][6]_i_5_n_0\,
      I5 => fc3_buf(0),
      O => \fc3_buf[1][6]_i_2_n_0\
    );
\fc3_buf[2][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000000000000000"
    )
        port map (
      I0 => neuron_cnt(0),
      I1 => neuron_cnt(1),
      I2 => \fc3_buf[2][6]_i_3_n_0\,
      I3 => sys_rst_n,
      I4 => \fc3_buf[9][6]_i_5_n_0\,
      I5 => fc3_buf(0),
      O => \fc3_buf[2][6]_i_2_n_0\
    );
\fc3_buf[2][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => neuron_cnt(2),
      I1 => neuron_cnt(3),
      O => \fc3_buf[2][6]_i_3_n_0\
    );
\fc3_buf[3][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000008000000000"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => \fc3_buf[9][6]_i_5_n_0\,
      I2 => sys_rst_n,
      I3 => neuron_cnt(2),
      I4 => neuron_cnt(3),
      I5 => \fc3_buf[7][6]_i_3_n_0\,
      O => \fc3_buf[3][6]_i_2_n_0\
    );
\fc3_buf[4][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000010000000"
    )
        port map (
      I0 => neuron_cnt(0),
      I1 => neuron_cnt(1),
      I2 => sys_rst_n,
      I3 => \fc3_buf[9][6]_i_5_n_0\,
      I4 => fc3_buf(0),
      I5 => \fc3_buf[5][6]_i_3_n_0\,
      O => \fc3_buf[4][6]_i_2_n_0\
    );
\fc3_buf[5][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000040000000"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(0),
      I2 => sys_rst_n,
      I3 => \fc3_buf[9][6]_i_5_n_0\,
      I4 => fc3_buf(0),
      I5 => \fc3_buf[5][6]_i_3_n_0\,
      O => \fc3_buf[5][6]_i_2_n_0\
    );
\fc3_buf[5][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => neuron_cnt(3),
      I1 => neuron_cnt(2),
      O => \fc3_buf[5][6]_i_3_n_0\
    );
\fc3_buf[6][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000080"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => \fc3_buf[9][6]_i_5_n_0\,
      I2 => sys_rst_n,
      I3 => neuron_cnt(3),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf[6][6]_i_3_n_0\,
      O => \fc3_buf[6][6]_i_2_n_0\
    );
\fc3_buf[6][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(2),
      O => \fc3_buf[6][6]_i_3_n_0\
    );
\fc3_buf[7][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => \fc3_buf[9][6]_i_5_n_0\,
      I2 => sys_rst_n,
      I3 => \fc3_buf[7][6]_i_3_n_0\,
      I4 => neuron_cnt(3),
      I5 => neuron_cnt(2),
      O => \fc3_buf[7][6]_i_2_n_0\
    );
\fc3_buf[7][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(0),
      O => \fc3_buf[7][6]_i_3_n_0\
    );
\fc3_buf[8][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000800000000000"
    )
        port map (
      I0 => \fc3_buf[8][6]_i_3_n_0\,
      I1 => sys_rst_n,
      I2 => \fc3_buf[9][6]_i_5_n_0\,
      I3 => fc3_buf(0),
      I4 => neuron_cnt(0),
      I5 => neuron_cnt(3),
      O => \fc3_buf[8][6]_i_2_n_0\
    );
\fc3_buf[8][6]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(2),
      O => \fc3_buf[8][6]_i_3_n_0\
    );
\fc3_buf[9][6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0200000000000000"
    )
        port map (
      I0 => \fc3_buf[9][6]_i_4_n_0\,
      I1 => neuron_cnt(1),
      I2 => neuron_cnt(2),
      I3 => sys_rst_n,
      I4 => \fc3_buf[9][6]_i_5_n_0\,
      I5 => fc3_buf(0),
      O => \fc3_buf[9][6]_i_2_n_0\
    );
\fc3_buf[9][6]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => neuron_cnt(3),
      I1 => neuron_cnt(0),
      O => \fc3_buf[9][6]_i_4_n_0\
    );
\fc3_buf[9][6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0008000000000000"
    )
        port map (
      I0 => \fc3_buf[9][6]_i_6_n_0\,
      I1 => \input_cnt_reg_n_0_[6]\,
      I2 => \input_cnt_reg_n_0_[7]\,
      I3 => \input_cnt_reg_n_0_[8]\,
      I4 => \input_cnt_reg_n_0_[4]\,
      I5 => \input_cnt_reg_n_0_[2]\,
      O => \fc3_buf[9][6]_i_5_n_0\
    );
\fc3_buf[9][6]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0010"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[3]\,
      I1 => \input_cnt_reg_n_0_[5]\,
      I2 => \input_cnt_reg_n_0_[0]\,
      I3 => \input_cnt_reg_n_0_[1]\,
      O => \fc3_buf[9][6]_i_6_n_0\
    );
\fc3_buf_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[0]_10\(0),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[0]_10\(1),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[0]_10\(2),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[0]_10\(3),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[0]_10\(4),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[0]_10\(5),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[0][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[0]_10\(6),
      R => u_quant_fc2_n_25
    );
\fc3_buf_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_26,
      Q => \fc3_buf_reg[0]_10\(7),
      R => '0'
    );
\fc3_buf_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[1]_9\(0),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[1]_9\(1),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[1]_9\(2),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[1]_9\(3),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[1]_9\(4),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[1]_9\(5),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[1][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[1]_9\(6),
      R => u_quant_fc2_n_23
    );
\fc3_buf_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_24,
      Q => \fc3_buf_reg[1]_9\(7),
      R => '0'
    );
\fc3_buf_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[2]_8\(0),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[2]_8\(1),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[2]_8\(2),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[2]_8\(3),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[2]_8\(4),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[2]_8\(5),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[2][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[2]_8\(6),
      R => u_quant_fc2_n_21
    );
\fc3_buf_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_22,
      Q => \fc3_buf_reg[2]_8\(7),
      R => '0'
    );
\fc3_buf_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[3]_7\(0),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[3]_7\(1),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[3]_7\(2),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[3]_7\(3),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[3]_7\(4),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[3]_7\(5),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[3][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[3]_7\(6),
      R => u_quant_fc2_n_19
    );
\fc3_buf_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_20,
      Q => \fc3_buf_reg[3]_7\(7),
      R => '0'
    );
\fc3_buf_reg[4][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[4]_6\(0),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[4]_6\(1),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[4]_6\(2),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[4]_6\(3),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[4]_6\(4),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[4]_6\(5),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[4][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[4]_6\(6),
      R => u_quant_fc2_n_17
    );
\fc3_buf_reg[4][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_18,
      Q => \fc3_buf_reg[4]_6\(7),
      R => '0'
    );
\fc3_buf_reg[5][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[5]_5\(0),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[5]_5\(1),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[5]_5\(2),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[5]_5\(3),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[5]_5\(4),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[5]_5\(5),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[5][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[5]_5\(6),
      R => u_quant_fc2_n_15
    );
\fc3_buf_reg[5][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_16,
      Q => \fc3_buf_reg[5]_5\(7),
      R => '0'
    );
\fc3_buf_reg[6][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[6]_4\(0),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[6]_4\(1),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[6]_4\(2),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[6]_4\(3),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[6]_4\(4),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[6]_4\(5),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[6][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[6]_4\(6),
      R => u_quant_fc2_n_13
    );
\fc3_buf_reg[6][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_14,
      Q => \fc3_buf_reg[6]_4\(7),
      R => '0'
    );
\fc3_buf_reg[7][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[7]_3\(0),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[7]_3\(1),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[7]_3\(2),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[7]_3\(3),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[7]_3\(4),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[7]_3\(5),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[7][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[7]_3\(6),
      R => u_quant_fc2_n_11
    );
\fc3_buf_reg[7][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_12,
      Q => \fc3_buf_reg[7]_3\(7),
      R => '0'
    );
\fc3_buf_reg[8][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[8]_2\(0),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[8]_2\(1),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[8]_2\(2),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[8]_2\(3),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[8]_2\(4),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[8]_2\(5),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[8][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[8]_2\(6),
      R => u_quant_fc2_n_9
    );
\fc3_buf_reg[8][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_10,
      Q => \fc3_buf_reg[8]_2\(7),
      R => '0'
    );
\fc3_buf_reg[9][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_6,
      Q => \fc3_buf_reg[9]_1\(0),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_5,
      Q => \fc3_buf_reg[9]_1\(1),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_4,
      Q => \fc3_buf_reg[9]_1\(2),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_3,
      Q => \fc3_buf_reg[9]_1\(3),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_2,
      Q => \fc3_buf_reg[9]_1\(4),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_1,
      Q => \fc3_buf_reg[9]_1\(5),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \fc3_buf[9][6]_i_2_n_0\,
      D => u_quant_fc2_n_0,
      Q => \fc3_buf_reg[9]_1\(6),
      R => u_quant_fc2_n_7
    );
\fc3_buf_reg[9][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => u_quant_fc2_n_8,
      Q => \fc3_buf_reg[9]_1\(7),
      R => '0'
    );
\input_cnt[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5554"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[0]\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \input_cnt[0]_i_1_n_0\
    );
\input_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FEFE00"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => fc2_buf(0),
      I2 => fc3_buf(0),
      I3 => \input_cnt_reg_n_0_[0]\,
      I4 => \input_cnt_reg_n_0_[1]\,
      O => \input_cnt[1]_i_1_n_0\
    );
\input_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FEFEFEFE000000"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => fc2_buf(0),
      I2 => fc3_buf(0),
      I3 => \input_cnt_reg_n_0_[1]\,
      I4 => \input_cnt_reg_n_0_[0]\,
      I5 => \input_cnt_reg_n_0_[2]\,
      O => \input_cnt[2]_i_1_n_0\
    );
\input_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt_reg_n_0_[2]\,
      I2 => \input_cnt_reg_n_0_[0]\,
      I3 => \input_cnt_reg_n_0_[1]\,
      I4 => \input_cnt_reg_n_0_[3]\,
      O => \input_cnt[3]_i_1_n_0\
    );
\input_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555555540000000"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt_reg_n_0_[1]\,
      I2 => \input_cnt_reg_n_0_[0]\,
      I3 => \input_cnt_reg_n_0_[2]\,
      I4 => \input_cnt_reg_n_0_[3]\,
      I5 => \input_cnt_reg_n_0_[4]\,
      O => \input_cnt[4]_i_1_n_0\
    );
\input_cnt[5]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt[8]_i_4_n_0\,
      I2 => \input_cnt_reg_n_0_[3]\,
      I3 => \input_cnt_reg_n_0_[4]\,
      I4 => \input_cnt_reg_n_0_[5]\,
      O => \input_cnt[5]_i_1_n_0\
    );
\input_cnt[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1555555540000000"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt_reg_n_0_[4]\,
      I2 => \input_cnt_reg_n_0_[3]\,
      I3 => \input_cnt[8]_i_4_n_0\,
      I4 => \input_cnt_reg_n_0_[5]\,
      I5 => \input_cnt_reg_n_0_[6]\,
      O => \input_cnt[6]_i_1_n_0\
    );
\input_cnt[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1444444444444444"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt_reg_n_0_[7]\,
      I2 => \input_cnt_reg_n_0_[2]\,
      I3 => \input_cnt_reg_n_0_[0]\,
      I4 => \input_cnt_reg_n_0_[1]\,
      I5 => \input_cnt[8]_i_5_n_0\,
      O => \input_cnt[7]_i_1_n_0\
    );
\input_cnt[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[3]\,
      I2 => \FSM_onehot_state_reg_n_0_[5]\,
      I3 => fc1_buf(0),
      I4 => fc2_buf(0),
      I5 => fc3_buf(0),
      O => input_cnt(0)
    );
\input_cnt[8]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15554000"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => \input_cnt_reg_n_0_[7]\,
      I2 => \input_cnt[8]_i_4_n_0\,
      I3 => \input_cnt[8]_i_5_n_0\,
      I4 => \input_cnt_reg_n_0_[8]\,
      O => \input_cnt[8]_i_2_n_0\
    );
\input_cnt[8]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => fc2_buf(0),
      I2 => fc1_buf(0),
      O => \input_cnt[8]_i_3_n_0\
    );
\input_cnt[8]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[2]\,
      I1 => \input_cnt_reg_n_0_[0]\,
      I2 => \input_cnt_reg_n_0_[1]\,
      O => \input_cnt[8]_i_4_n_0\
    );
\input_cnt[8]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[3]\,
      I1 => \input_cnt_reg_n_0_[4]\,
      I2 => \input_cnt_reg_n_0_[6]\,
      I3 => \input_cnt_reg_n_0_[5]\,
      O => \input_cnt[8]_i_5_n_0\
    );
\input_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[0]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[0]\
    );
\input_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[1]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[1]\
    );
\input_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[2]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[2]\
    );
\input_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[3]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[3]\
    );
\input_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[4]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[4]\
    );
\input_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[5]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[5]\
    );
\input_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[6]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[6]\
    );
\input_cnt_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[7]_i_1_n_0\,
      Q => \input_cnt_reg_n_0_[7]\
    );
\input_cnt_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => \input_cnt[8]_i_2_n_0\,
      Q => \input_cnt_reg_n_0_[8]\
    );
\mac_acc[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_15\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[0]_i_1_n_0\
    );
\mac_acc[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_13\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[10]_i_1_n_0\
    );
\mac_acc[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_12\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[11]_i_1_n_0\
    );
\mac_acc[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_11\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[12]_i_1_n_0\
    );
\mac_acc[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_10\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[13]_i_1_n_0\
    );
\mac_acc[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_9\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[14]_i_1_n_0\
    );
\mac_acc[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_8\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[15]_i_1_n_0\
    );
\mac_acc[15]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[9]\,
      I1 => mac_acc1(9),
      O => \mac_acc[15]_i_10_n_0\
    );
\mac_acc[15]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[8]\,
      I1 => mac_acc1(8),
      O => \mac_acc[15]_i_11_n_0\
    );
\mac_acc[15]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_9\,
      I1 => \mac_acc_reg[15]_i_36_n_14\,
      O => \mac_acc[15]_i_14_n_0\
    );
\mac_acc[15]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_10\,
      I1 => \mac_acc_reg[15]_i_36_n_15\,
      O => \mac_acc[15]_i_15_n_0\
    );
\mac_acc[15]_i_16\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_36_n_6\,
      I1 => \mac_acc_reg[15]_i_35_n_8\,
      I2 => \mac_acc_reg[15]_i_13_n_15\,
      O => \mac_acc[15]_i_16_n_0\
    );
\mac_acc[15]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_36_n_14\,
      I1 => \mac_acc_reg[15]_i_35_n_9\,
      I2 => \mac_acc_reg[15]_i_36_n_6\,
      I3 => \mac_acc_reg[15]_i_35_n_8\,
      O => \mac_acc[15]_i_17_n_0\
    );
\mac_acc[15]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_36_n_15\,
      I1 => \mac_acc_reg[15]_i_35_n_10\,
      I2 => \mac_acc_reg[15]_i_36_n_14\,
      I3 => \mac_acc_reg[15]_i_35_n_9\,
      O => \mac_acc[15]_i_18_n_0\
    );
\mac_acc[15]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_11\,
      I1 => \mac_acc_reg[15]_i_37_n_6\,
      I2 => \mac_acc_reg[7]_i_12_n_8\,
      O => \mac_acc[15]_i_19_n_0\
    );
\mac_acc[15]_i_20\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_12\,
      I1 => \mac_acc_reg[15]_i_37_n_14\,
      I2 => \mac_acc_reg[7]_i_12_n_9\,
      O => \mac_acc[15]_i_20_n_0\
    );
\mac_acc[15]_i_21\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_13\,
      I1 => \mac_acc_reg[15]_i_37_n_15\,
      I2 => \mac_acc_reg[7]_i_12_n_10\,
      O => \mac_acc[15]_i_21_n_0\
    );
\mac_acc[15]_i_22\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_14\,
      I1 => \mac_acc_reg[7]_i_11_n_8\,
      I2 => \mac_acc_reg[7]_i_12_n_11\,
      O => \mac_acc[15]_i_22_n_0\
    );
\mac_acc[15]_i_23\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_15\,
      I1 => \mac_acc_reg[7]_i_11_n_9\,
      I2 => \mac_acc_reg[7]_i_12_n_12\,
      O => \mac_acc[15]_i_23_n_0\
    );
\mac_acc[15]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_12_n_13\,
      I1 => \mac_acc_reg[7]_i_11_n_10\,
      O => \mac_acc[15]_i_24_n_0\
    );
\mac_acc[15]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_12_n_14\,
      I1 => \mac_acc_reg[7]_i_11_n_11\,
      O => \mac_acc[15]_i_25_n_0\
    );
\mac_acc[15]_i_26\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_12_n_15\,
      I1 => \mac_acc_reg[7]_i_11_n_12\,
      O => \mac_acc[15]_i_26_n_0\
    );
\mac_acc[15]_i_27\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E81717E8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_12_n_8\,
      I1 => \mac_acc_reg[15]_i_37_n_6\,
      I2 => \mac_acc_reg[15]_i_35_n_11\,
      I3 => \mac_acc_reg[15]_i_36_n_15\,
      I4 => \mac_acc_reg[15]_i_35_n_10\,
      O => \mac_acc[15]_i_27_n_0\
    );
\mac_acc[15]_i_28\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \mac_acc[15]_i_20_n_0\,
      I1 => \mac_acc_reg[15]_i_35_n_11\,
      I2 => \mac_acc_reg[15]_i_37_n_6\,
      I3 => \mac_acc_reg[7]_i_12_n_8\,
      O => \mac_acc[15]_i_28_n_0\
    );
\mac_acc[15]_i_29\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_12\,
      I1 => \mac_acc_reg[15]_i_37_n_14\,
      I2 => \mac_acc_reg[7]_i_12_n_9\,
      I3 => \mac_acc[15]_i_21_n_0\,
      O => \mac_acc[15]_i_29_n_0\
    );
\mac_acc[15]_i_30\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_13\,
      I1 => \mac_acc_reg[15]_i_37_n_15\,
      I2 => \mac_acc_reg[7]_i_12_n_10\,
      I3 => \mac_acc[15]_i_22_n_0\,
      O => \mac_acc[15]_i_30_n_0\
    );
\mac_acc[15]_i_31\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_14\,
      I1 => \mac_acc_reg[7]_i_11_n_8\,
      I2 => \mac_acc_reg[7]_i_12_n_11\,
      I3 => \mac_acc[15]_i_23_n_0\,
      O => \mac_acc[15]_i_31_n_0\
    );
\mac_acc[15]_i_32\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_35_n_15\,
      I1 => \mac_acc_reg[7]_i_11_n_9\,
      I2 => \mac_acc_reg[7]_i_12_n_12\,
      I3 => \mac_acc[15]_i_24_n_0\,
      O => \mac_acc[15]_i_32_n_0\
    );
\mac_acc[15]_i_33\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9666"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_12_n_13\,
      I1 => \mac_acc_reg[7]_i_11_n_10\,
      I2 => \mac_acc_reg[7]_i_11_n_11\,
      I3 => \mac_acc_reg[7]_i_12_n_14\,
      O => \mac_acc[15]_i_33_n_0\
    );
\mac_acc[15]_i_34\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8778"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_11_n_12\,
      I1 => \mac_acc_reg[7]_i_12_n_15\,
      I2 => \mac_acc_reg[7]_i_11_n_11\,
      I3 => \mac_acc_reg[7]_i_12_n_14\,
      O => \mac_acc[15]_i_34_n_0\
    );
\mac_acc[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => mac_acc1(15),
      I1 => \mac_acc_reg_n_0_[15]\,
      O => \mac_acc[15]_i_4_n_0\
    );
\mac_acc[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[14]\,
      I1 => mac_acc1(14),
      O => \mac_acc[15]_i_5_n_0\
    );
\mac_acc[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[13]\,
      I1 => mac_acc1(13),
      O => \mac_acc[15]_i_6_n_0\
    );
\mac_acc[15]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[12]\,
      I1 => mac_acc1(12),
      O => \mac_acc[15]_i_7_n_0\
    );
\mac_acc[15]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[11]\,
      I1 => mac_acc1(11),
      O => \mac_acc[15]_i_8_n_0\
    );
\mac_acc[15]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[10]\,
      I1 => mac_acc1(10),
      O => \mac_acc[15]_i_9_n_0\
    );
\mac_acc[16]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_15\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[16]_i_1_n_0\
    );
\mac_acc[17]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_14\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[17]_i_1_n_0\
    );
\mac_acc[18]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_13\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[18]_i_1_n_0\
    );
\mac_acc[19]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_12\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[19]_i_1_n_0\
    );
\mac_acc[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_14\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[1]_i_1_n_0\
    );
\mac_acc[20]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_11\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[20]_i_1_n_0\
    );
\mac_acc[21]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_10\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[21]_i_1_n_0\
    );
\mac_acc[22]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_9\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[22]_i_1_n_0\
    );
\mac_acc[23]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[23]_i_2_n_8\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[23]_i_1_n_0\
    );
\mac_acc[23]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[16]\,
      I1 => \mac_acc_reg_n_0_[17]\,
      O => \mac_acc[23]_i_10_n_0\
    );
\mac_acc[23]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => mac_acc1(15),
      I1 => \mac_acc_reg_n_0_[16]\,
      O => \mac_acc[23]_i_11_n_0\
    );
\mac_acc[23]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => mac_acc1(15),
      O => \mac_acc[23]_i_3_n_0\
    );
\mac_acc[23]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[22]\,
      I1 => \mac_acc_reg_n_0_[23]\,
      O => \mac_acc[23]_i_4_n_0\
    );
\mac_acc[23]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[21]\,
      I1 => \mac_acc_reg_n_0_[22]\,
      O => \mac_acc[23]_i_5_n_0\
    );
\mac_acc[23]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[20]\,
      I1 => \mac_acc_reg_n_0_[21]\,
      O => \mac_acc[23]_i_6_n_0\
    );
\mac_acc[23]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[19]\,
      I1 => \mac_acc_reg_n_0_[20]\,
      O => \mac_acc[23]_i_7_n_0\
    );
\mac_acc[23]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[18]\,
      I1 => \mac_acc_reg_n_0_[19]\,
      O => \mac_acc[23]_i_8_n_0\
    );
\mac_acc[23]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[17]\,
      I1 => \mac_acc_reg_n_0_[18]\,
      O => \mac_acc[23]_i_9_n_0\
    );
\mac_acc[24]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_15\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[24]_i_1_n_0\
    );
\mac_acc[25]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_14\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[25]_i_1_n_0\
    );
\mac_acc[26]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_13\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[26]_i_1_n_0\
    );
\mac_acc[27]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_12\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[27]_i_1_n_0\
    );
\mac_acc[28]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_11\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[28]_i_1_n_0\
    );
\mac_acc[29]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_10\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[29]_i_1_n_0\
    );
\mac_acc[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_13\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[2]_i_1_n_0\
    );
\mac_acc[30]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_9\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[30]_i_1_n_0\
    );
\mac_acc[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFF4"
    )
        port map (
      I0 => \input_cnt[8]_i_3_n_0\,
      I1 => mac_en_reg_n_0,
      I2 => \FSM_onehot_state_reg_n_0_[5]\,
      I3 => \FSM_onehot_state_reg_n_0_[3]\,
      I4 => \FSM_onehot_state_reg_n_0_[1]\,
      O => mac_acc(0)
    );
\mac_acc[31]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[24]\,
      I1 => \mac_acc_reg_n_0_[25]\,
      O => \mac_acc[31]_i_10_n_0\
    );
\mac_acc[31]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[23]\,
      I1 => \mac_acc_reg_n_0_[24]\,
      O => \mac_acc[31]_i_11_n_0\
    );
\mac_acc[31]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[31]_i_3_n_8\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[31]_i_2_n_0\
    );
\mac_acc[31]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[30]\,
      I1 => p_0_in0,
      O => \mac_acc[31]_i_4_n_0\
    );
\mac_acc[31]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[29]\,
      I1 => \mac_acc_reg_n_0_[30]\,
      O => \mac_acc[31]_i_5_n_0\
    );
\mac_acc[31]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[28]\,
      I1 => \mac_acc_reg_n_0_[29]\,
      O => \mac_acc[31]_i_6_n_0\
    );
\mac_acc[31]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[27]\,
      I1 => \mac_acc_reg_n_0_[28]\,
      O => \mac_acc[31]_i_7_n_0\
    );
\mac_acc[31]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[26]\,
      I1 => \mac_acc_reg_n_0_[27]\,
      O => \mac_acc[31]_i_8_n_0\
    );
\mac_acc[31]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[25]\,
      I1 => \mac_acc_reg_n_0_[26]\,
      O => \mac_acc[31]_i_9_n_0\
    );
\mac_acc[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_12\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[3]_i_1_n_0\
    );
\mac_acc[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_11\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[4]_i_1_n_0\
    );
\mac_acc[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_10\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[5]_i_1_n_0\
    );
\mac_acc[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_9\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[6]_i_1_n_0\
    );
\mac_acc[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[7]_i_2_n_8\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[7]_i_1_n_0\
    );
\mac_acc[7]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[0]\,
      I1 => mac_acc1(0),
      O => \mac_acc[7]_i_10_n_0\
    );
\mac_acc[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[7]\,
      I1 => mac_acc1(7),
      O => \mac_acc[7]_i_3_n_0\
    );
\mac_acc[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[6]\,
      I1 => mac_acc1(6),
      O => \mac_acc[7]_i_4_n_0\
    );
\mac_acc[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[5]\,
      I1 => mac_acc1(5),
      O => \mac_acc[7]_i_5_n_0\
    );
\mac_acc[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[4]\,
      I1 => mac_acc1(4),
      O => \mac_acc[7]_i_6_n_0\
    );
\mac_acc[7]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[3]\,
      I1 => \mac_acc_reg[7]_i_11_n_12\,
      I2 => \mac_acc_reg[7]_i_12_n_15\,
      O => \mac_acc[7]_i_7_n_0\
    );
\mac_acc[7]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[2]\,
      I1 => mac_acc1(2),
      O => \mac_acc[7]_i_8_n_0\
    );
\mac_acc[7]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \mac_acc_reg_n_0_[1]\,
      I1 => mac_acc1(1),
      O => \mac_acc[7]_i_9_n_0\
    );
\mac_acc[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_15\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[8]_i_1_n_0\
    );
\mac_acc[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AAA8"
    )
        port map (
      I0 => \mac_acc_reg[15]_i_2_n_14\,
      I1 => fc1_buf(0),
      I2 => fc2_buf(0),
      I3 => fc3_buf(0),
      O => \mac_acc[9]_i_1_n_0\
    );
\mac_acc_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[0]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[0]\
    );
\mac_acc_reg[10]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[10]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[10]\
    );
\mac_acc_reg[11]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[11]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[11]\
    );
\mac_acc_reg[12]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[12]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[12]\
    );
\mac_acc_reg[13]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[13]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[13]\
    );
\mac_acc_reg[14]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[14]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[14]\
    );
\mac_acc_reg[15]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[15]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[15]\
    );
\mac_acc_reg[15]_i_12\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[15]_i_12_n_0\,
      CO(6) => \mac_acc_reg[15]_i_12_n_1\,
      CO(5) => \mac_acc_reg[15]_i_12_n_2\,
      CO(4) => \mac_acc_reg[15]_i_12_n_3\,
      CO(3) => \mac_acc_reg[15]_i_12_n_4\,
      CO(2) => \mac_acc_reg[15]_i_12_n_5\,
      CO(1) => \mac_acc_reg[15]_i_12_n_6\,
      CO(0) => \mac_acc_reg[15]_i_12_n_7\,
      DI(7) => \mac_acc[15]_i_19_n_0\,
      DI(6) => \mac_acc[15]_i_20_n_0\,
      DI(5) => \mac_acc[15]_i_21_n_0\,
      DI(4) => \mac_acc[15]_i_22_n_0\,
      DI(3) => \mac_acc[15]_i_23_n_0\,
      DI(2) => \mac_acc[15]_i_24_n_0\,
      DI(1) => \mac_acc[15]_i_25_n_0\,
      DI(0) => \mac_acc[15]_i_26_n_0\,
      O(7 downto 0) => mac_acc1(11 downto 4),
      S(7) => \mac_acc[15]_i_27_n_0\,
      S(6) => \mac_acc[15]_i_28_n_0\,
      S(5) => \mac_acc[15]_i_29_n_0\,
      S(4) => \mac_acc[15]_i_30_n_0\,
      S(3) => \mac_acc[15]_i_31_n_0\,
      S(2) => \mac_acc[15]_i_32_n_0\,
      S(1) => \mac_acc[15]_i_33_n_0\,
      S(0) => \mac_acc[15]_i_34_n_0\
    );
\mac_acc_reg[15]_i_13\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[15]_i_35_n_0\,
      CI_TOP => '0',
      CO(7 downto 1) => \NLW_mac_acc_reg[15]_i_13_CO_UNCONNECTED\(7 downto 1),
      CO(0) => \mac_acc_reg[15]_i_13_n_7\,
      DI(7 downto 0) => B"00000001",
      O(7 downto 2) => \NLW_mac_acc_reg[15]_i_13_O_UNCONNECTED\(7 downto 2),
      O(1) => \mac_acc_reg[15]_i_13_n_14\,
      O(0) => \mac_acc_reg[15]_i_13_n_15\,
      S(7 downto 0) => B"00000011"
    );
\mac_acc_reg[15]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[7]_i_2_n_0\,
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[15]_i_2_n_0\,
      CO(6) => \mac_acc_reg[15]_i_2_n_1\,
      CO(5) => \mac_acc_reg[15]_i_2_n_2\,
      CO(4) => \mac_acc_reg[15]_i_2_n_3\,
      CO(3) => \mac_acc_reg[15]_i_2_n_4\,
      CO(2) => \mac_acc_reg[15]_i_2_n_5\,
      CO(1) => \mac_acc_reg[15]_i_2_n_6\,
      CO(0) => \mac_acc_reg[15]_i_2_n_7\,
      DI(7) => mac_acc1(15),
      DI(6) => \mac_acc_reg_n_0_[14]\,
      DI(5) => \mac_acc_reg_n_0_[13]\,
      DI(4) => \mac_acc_reg_n_0_[12]\,
      DI(3) => \mac_acc_reg_n_0_[11]\,
      DI(2) => \mac_acc_reg_n_0_[10]\,
      DI(1) => \mac_acc_reg_n_0_[9]\,
      DI(0) => \mac_acc_reg_n_0_[8]\,
      O(7) => \mac_acc_reg[15]_i_2_n_8\,
      O(6) => \mac_acc_reg[15]_i_2_n_9\,
      O(5) => \mac_acc_reg[15]_i_2_n_10\,
      O(4) => \mac_acc_reg[15]_i_2_n_11\,
      O(3) => \mac_acc_reg[15]_i_2_n_12\,
      O(2) => \mac_acc_reg[15]_i_2_n_13\,
      O(1) => \mac_acc_reg[15]_i_2_n_14\,
      O(0) => \mac_acc_reg[15]_i_2_n_15\,
      S(7) => \mac_acc[15]_i_4_n_0\,
      S(6) => \mac_acc[15]_i_5_n_0\,
      S(5) => \mac_acc[15]_i_6_n_0\,
      S(4) => \mac_acc[15]_i_7_n_0\,
      S(3) => \mac_acc[15]_i_8_n_0\,
      S(2) => \mac_acc[15]_i_9_n_0\,
      S(1) => \mac_acc[15]_i_10_n_0\,
      S(0) => \mac_acc[15]_i_11_n_0\
    );
\mac_acc_reg[15]_i_3\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[15]_i_12_n_0\,
      CI_TOP => '0',
      CO(7 downto 3) => \NLW_mac_acc_reg[15]_i_3_CO_UNCONNECTED\(7 downto 3),
      CO(2) => \mac_acc_reg[15]_i_3_n_5\,
      CO(1) => \mac_acc_reg[15]_i_3_n_6\,
      CO(0) => \mac_acc_reg[15]_i_3_n_7\,
      DI(7 downto 3) => B"00000",
      DI(2) => \mac_acc_reg[15]_i_13_n_15\,
      DI(1) => \mac_acc[15]_i_14_n_0\,
      DI(0) => \mac_acc[15]_i_15_n_0\,
      O(7 downto 4) => \NLW_mac_acc_reg[15]_i_3_O_UNCONNECTED\(7 downto 4),
      O(3 downto 0) => mac_acc1(15 downto 12),
      S(7 downto 4) => B"0000",
      S(3) => \mac_acc_reg[15]_i_13_n_14\,
      S(2) => \mac_acc[15]_i_16_n_0\,
      S(1) => \mac_acc[15]_i_17_n_0\,
      S(0) => \mac_acc[15]_i_18_n_0\
    );
\mac_acc_reg[15]_i_35\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[15]_i_35_n_0\,
      CO(6) => \mac_acc_reg[15]_i_35_n_1\,
      CO(5) => \mac_acc_reg[15]_i_35_n_2\,
      CO(4) => \mac_acc_reg[15]_i_35_n_3\,
      CO(3) => \mac_acc_reg[15]_i_35_n_4\,
      CO(2) => \mac_acc_reg[15]_i_35_n_5\,
      CO(1) => \mac_acc_reg[15]_i_35_n_6\,
      CO(0) => \mac_acc_reg[15]_i_35_n_7\,
      DI(7 downto 0) => B"00001010",
      O(7) => \mac_acc_reg[15]_i_35_n_8\,
      O(6) => \mac_acc_reg[15]_i_35_n_9\,
      O(5) => \mac_acc_reg[15]_i_35_n_10\,
      O(4) => \mac_acc_reg[15]_i_35_n_11\,
      O(3) => \mac_acc_reg[15]_i_35_n_12\,
      O(2) => \mac_acc_reg[15]_i_35_n_13\,
      O(1) => \mac_acc_reg[15]_i_35_n_14\,
      O(0) => \mac_acc_reg[15]_i_35_n_15\,
      S(7 downto 0) => B"01110010"
    );
\mac_acc_reg[15]_i_36\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[7]_i_12_n_0\,
      CI_TOP => '0',
      CO(7 downto 2) => \NLW_mac_acc_reg[15]_i_36_CO_UNCONNECTED\(7 downto 2),
      CO(1) => \mac_acc_reg[15]_i_36_n_6\,
      CO(0) => \mac_acc_reg[15]_i_36_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 2) => \NLW_mac_acc_reg[15]_i_36_O_UNCONNECTED\(7 downto 2),
      O(1) => \mac_acc_reg[15]_i_36_n_14\,
      O(0) => \mac_acc_reg[15]_i_36_n_15\,
      S(7 downto 0) => B"00000011"
    );
\mac_acc_reg[15]_i_37\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[7]_i_11_n_0\,
      CI_TOP => '0',
      CO(7 downto 2) => \NLW_mac_acc_reg[15]_i_37_CO_UNCONNECTED\(7 downto 2),
      CO(1) => \mac_acc_reg[15]_i_37_n_6\,
      CO(0) => \mac_acc_reg[15]_i_37_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 2) => \NLW_mac_acc_reg[15]_i_37_O_UNCONNECTED\(7 downto 2),
      O(1) => \mac_acc_reg[15]_i_37_n_14\,
      O(0) => \mac_acc_reg[15]_i_37_n_15\,
      S(7 downto 0) => B"00000011"
    );
\mac_acc_reg[16]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[16]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[16]\
    );
\mac_acc_reg[17]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[17]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[17]\
    );
\mac_acc_reg[18]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[18]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[18]\
    );
\mac_acc_reg[19]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[19]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[19]\
    );
\mac_acc_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[1]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[1]\
    );
\mac_acc_reg[20]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[20]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[20]\
    );
\mac_acc_reg[21]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[21]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[21]\
    );
\mac_acc_reg[22]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[22]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[22]\
    );
\mac_acc_reg[23]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[23]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[23]\
    );
\mac_acc_reg[23]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[15]_i_2_n_0\,
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[23]_i_2_n_0\,
      CO(6) => \mac_acc_reg[23]_i_2_n_1\,
      CO(5) => \mac_acc_reg[23]_i_2_n_2\,
      CO(4) => \mac_acc_reg[23]_i_2_n_3\,
      CO(3) => \mac_acc_reg[23]_i_2_n_4\,
      CO(2) => \mac_acc_reg[23]_i_2_n_5\,
      CO(1) => \mac_acc_reg[23]_i_2_n_6\,
      CO(0) => \mac_acc_reg[23]_i_2_n_7\,
      DI(7) => \mac_acc_reg_n_0_[22]\,
      DI(6) => \mac_acc_reg_n_0_[21]\,
      DI(5) => \mac_acc_reg_n_0_[20]\,
      DI(4) => \mac_acc_reg_n_0_[19]\,
      DI(3) => \mac_acc_reg_n_0_[18]\,
      DI(2) => \mac_acc_reg_n_0_[17]\,
      DI(1) => \mac_acc_reg_n_0_[16]\,
      DI(0) => \mac_acc[23]_i_3_n_0\,
      O(7) => \mac_acc_reg[23]_i_2_n_8\,
      O(6) => \mac_acc_reg[23]_i_2_n_9\,
      O(5) => \mac_acc_reg[23]_i_2_n_10\,
      O(4) => \mac_acc_reg[23]_i_2_n_11\,
      O(3) => \mac_acc_reg[23]_i_2_n_12\,
      O(2) => \mac_acc_reg[23]_i_2_n_13\,
      O(1) => \mac_acc_reg[23]_i_2_n_14\,
      O(0) => \mac_acc_reg[23]_i_2_n_15\,
      S(7) => \mac_acc[23]_i_4_n_0\,
      S(6) => \mac_acc[23]_i_5_n_0\,
      S(5) => \mac_acc[23]_i_6_n_0\,
      S(4) => \mac_acc[23]_i_7_n_0\,
      S(3) => \mac_acc[23]_i_8_n_0\,
      S(2) => \mac_acc[23]_i_9_n_0\,
      S(1) => \mac_acc[23]_i_10_n_0\,
      S(0) => \mac_acc[23]_i_11_n_0\
    );
\mac_acc_reg[24]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[24]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[24]\
    );
\mac_acc_reg[25]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[25]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[25]\
    );
\mac_acc_reg[26]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[26]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[26]\
    );
\mac_acc_reg[27]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[27]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[27]\
    );
\mac_acc_reg[28]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[28]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[28]\
    );
\mac_acc_reg[29]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[29]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[29]\
    );
\mac_acc_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[2]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[2]\
    );
\mac_acc_reg[30]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[30]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[30]\
    );
\mac_acc_reg[31]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[31]_i_2_n_0\,
      Q => p_0_in0
    );
\mac_acc_reg[31]_i_3\: unisim.vcomponents.CARRY8
     port map (
      CI => \mac_acc_reg[23]_i_2_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_mac_acc_reg[31]_i_3_CO_UNCONNECTED\(7),
      CO(6) => \mac_acc_reg[31]_i_3_n_1\,
      CO(5) => \mac_acc_reg[31]_i_3_n_2\,
      CO(4) => \mac_acc_reg[31]_i_3_n_3\,
      CO(3) => \mac_acc_reg[31]_i_3_n_4\,
      CO(2) => \mac_acc_reg[31]_i_3_n_5\,
      CO(1) => \mac_acc_reg[31]_i_3_n_6\,
      CO(0) => \mac_acc_reg[31]_i_3_n_7\,
      DI(7) => '0',
      DI(6) => \mac_acc_reg_n_0_[29]\,
      DI(5) => \mac_acc_reg_n_0_[28]\,
      DI(4) => \mac_acc_reg_n_0_[27]\,
      DI(3) => \mac_acc_reg_n_0_[26]\,
      DI(2) => \mac_acc_reg_n_0_[25]\,
      DI(1) => \mac_acc_reg_n_0_[24]\,
      DI(0) => \mac_acc_reg_n_0_[23]\,
      O(7) => \mac_acc_reg[31]_i_3_n_8\,
      O(6) => \mac_acc_reg[31]_i_3_n_9\,
      O(5) => \mac_acc_reg[31]_i_3_n_10\,
      O(4) => \mac_acc_reg[31]_i_3_n_11\,
      O(3) => \mac_acc_reg[31]_i_3_n_12\,
      O(2) => \mac_acc_reg[31]_i_3_n_13\,
      O(1) => \mac_acc_reg[31]_i_3_n_14\,
      O(0) => \mac_acc_reg[31]_i_3_n_15\,
      S(7) => \mac_acc[31]_i_4_n_0\,
      S(6) => \mac_acc[31]_i_5_n_0\,
      S(5) => \mac_acc[31]_i_6_n_0\,
      S(4) => \mac_acc[31]_i_7_n_0\,
      S(3) => \mac_acc[31]_i_8_n_0\,
      S(2) => \mac_acc[31]_i_9_n_0\,
      S(1) => \mac_acc[31]_i_10_n_0\,
      S(0) => \mac_acc[31]_i_11_n_0\
    );
\mac_acc_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[3]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[3]\
    );
\mac_acc_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[4]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[4]\
    );
\mac_acc_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[5]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[5]\
    );
\mac_acc_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[6]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[6]\
    );
\mac_acc_reg[7]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[7]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[7]\
    );
\mac_acc_reg[7]_i_11\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[7]_i_11_n_0\,
      CO(6) => \mac_acc_reg[7]_i_11_n_1\,
      CO(5) => \mac_acc_reg[7]_i_11_n_2\,
      CO(4) => \mac_acc_reg[7]_i_11_n_3\,
      CO(3) => \mac_acc_reg[7]_i_11_n_4\,
      CO(2) => \mac_acc_reg[7]_i_11_n_5\,
      CO(1) => \mac_acc_reg[7]_i_11_n_6\,
      CO(0) => \mac_acc_reg[7]_i_11_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \mac_acc_reg[7]_i_11_n_8\,
      O(6) => \mac_acc_reg[7]_i_11_n_9\,
      O(5) => \mac_acc_reg[7]_i_11_n_10\,
      O(4) => \mac_acc_reg[7]_i_11_n_11\,
      O(3) => \mac_acc_reg[7]_i_11_n_12\,
      O(2 downto 0) => mac_acc1(2 downto 0),
      S(7 downto 0) => B"10000000"
    );
\mac_acc_reg[7]_i_12\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[7]_i_12_n_0\,
      CO(6) => \mac_acc_reg[7]_i_12_n_1\,
      CO(5) => \mac_acc_reg[7]_i_12_n_2\,
      CO(4) => \mac_acc_reg[7]_i_12_n_3\,
      CO(3) => \mac_acc_reg[7]_i_12_n_4\,
      CO(2) => \mac_acc_reg[7]_i_12_n_5\,
      CO(1) => \mac_acc_reg[7]_i_12_n_6\,
      CO(0) => \mac_acc_reg[7]_i_12_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \mac_acc_reg[7]_i_12_n_8\,
      O(6) => \mac_acc_reg[7]_i_12_n_9\,
      O(5) => \mac_acc_reg[7]_i_12_n_10\,
      O(4) => \mac_acc_reg[7]_i_12_n_11\,
      O(3) => \mac_acc_reg[7]_i_12_n_12\,
      O(2) => \mac_acc_reg[7]_i_12_n_13\,
      O(1) => \mac_acc_reg[7]_i_12_n_14\,
      O(0) => \mac_acc_reg[7]_i_12_n_15\,
      S(7 downto 0) => B"10000000"
    );
\mac_acc_reg[7]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \mac_acc_reg[7]_i_2_n_0\,
      CO(6) => \mac_acc_reg[7]_i_2_n_1\,
      CO(5) => \mac_acc_reg[7]_i_2_n_2\,
      CO(4) => \mac_acc_reg[7]_i_2_n_3\,
      CO(3) => \mac_acc_reg[7]_i_2_n_4\,
      CO(2) => \mac_acc_reg[7]_i_2_n_5\,
      CO(1) => \mac_acc_reg[7]_i_2_n_6\,
      CO(0) => \mac_acc_reg[7]_i_2_n_7\,
      DI(7) => \mac_acc_reg_n_0_[7]\,
      DI(6) => \mac_acc_reg_n_0_[6]\,
      DI(5) => \mac_acc_reg_n_0_[5]\,
      DI(4) => \mac_acc_reg_n_0_[4]\,
      DI(3) => \mac_acc_reg_n_0_[3]\,
      DI(2) => \mac_acc_reg_n_0_[2]\,
      DI(1) => \mac_acc_reg_n_0_[1]\,
      DI(0) => \mac_acc_reg_n_0_[0]\,
      O(7) => \mac_acc_reg[7]_i_2_n_8\,
      O(6) => \mac_acc_reg[7]_i_2_n_9\,
      O(5) => \mac_acc_reg[7]_i_2_n_10\,
      O(4) => \mac_acc_reg[7]_i_2_n_11\,
      O(3) => \mac_acc_reg[7]_i_2_n_12\,
      O(2) => \mac_acc_reg[7]_i_2_n_13\,
      O(1) => \mac_acc_reg[7]_i_2_n_14\,
      O(0) => \mac_acc_reg[7]_i_2_n_15\,
      S(7) => \mac_acc[7]_i_3_n_0\,
      S(6) => \mac_acc[7]_i_4_n_0\,
      S(5) => \mac_acc[7]_i_5_n_0\,
      S(4) => \mac_acc[7]_i_6_n_0\,
      S(3) => \mac_acc[7]_i_7_n_0\,
      S(2) => \mac_acc[7]_i_8_n_0\,
      S(1) => \mac_acc[7]_i_9_n_0\,
      S(0) => \mac_acc[7]_i_10_n_0\
    );
\mac_acc_reg[8]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[8]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[8]\
    );
\mac_acc_reg[9]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => mac_acc(0),
      CLR => \max_score_reg[7]_0\,
      D => \mac_acc[9]_i_1_n_0\,
      Q => \mac_acc_reg_n_0_[9]\
    );
mac_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEAEEEAEA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[0]\,
      I1 => mac_en_i_2_n_0,
      I2 => mac_en_i_3_n_0,
      I3 => \input_cnt[8]_i_5_n_0\,
      I4 => fc2_buf(0),
      I5 => mac_en_i_4_n_0,
      O => mac_en
    );
mac_en_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[8]\,
      I1 => \input_cnt_reg_n_0_[7]\,
      O => mac_en_i_2_n_0
    );
mac_en_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00044444CCCCCCCC"
    )
        port map (
      I0 => \input_cnt_reg_n_0_[5]\,
      I1 => fc3_buf(0),
      I2 => \input_cnt_reg_n_0_[2]\,
      I3 => \input_cnt_reg_n_0_[3]\,
      I4 => \input_cnt_reg_n_0_[4]\,
      I5 => \input_cnt_reg_n_0_[6]\,
      O => mac_en_i_3_n_0
    );
mac_en_i_4: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0002AAAAAAAAAAAA"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => \input_cnt_reg_n_0_[6]\,
      I2 => \input_cnt_reg_n_0_[5]\,
      I3 => \input_cnt_reg_n_0_[4]\,
      I4 => \input_cnt_reg_n_0_[8]\,
      I5 => \input_cnt_reg_n_0_[7]\,
      O => mac_en_i_4_n_0
    );
mac_en_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => input_cnt(0),
      CLR => \max_score_reg[7]_0\,
      D => mac_en,
      Q => mac_en_reg_n_0
    );
\max_score[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[0]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[0]_i_1_n_0\
    );
\max_score[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(0),
      I1 => \fc3_buf_reg[8]_2\(0),
      I2 => neuron_cnt(3),
      I3 => \max_score[0]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[0]_i_4_n_0\,
      O => \max_score[0]_i_2_n_0\
    );
\max_score[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(0),
      I1 => \fc3_buf_reg[6]_4\(0),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(0),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(0),
      O => \max_score[0]_i_3_n_0\
    );
\max_score[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(0),
      I1 => \fc3_buf_reg[2]_8\(0),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(0),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(0),
      O => \max_score[0]_i_4_n_0\
    );
\max_score[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[1]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[1]_i_1_n_0\
    );
\max_score[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(1),
      I1 => \fc3_buf_reg[8]_2\(1),
      I2 => neuron_cnt(3),
      I3 => \max_score[1]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[1]_i_4_n_0\,
      O => \max_score[1]_i_2_n_0\
    );
\max_score[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(1),
      I1 => \fc3_buf_reg[6]_4\(1),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(1),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(1),
      O => \max_score[1]_i_3_n_0\
    );
\max_score[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(1),
      I1 => \fc3_buf_reg[2]_8\(1),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(1),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(1),
      O => \max_score[1]_i_4_n_0\
    );
\max_score[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[2]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[2]_i_1_n_0\
    );
\max_score[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(2),
      I1 => \fc3_buf_reg[8]_2\(2),
      I2 => neuron_cnt(3),
      I3 => \max_score[2]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[2]_i_4_n_0\,
      O => \max_score[2]_i_2_n_0\
    );
\max_score[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(2),
      I1 => \fc3_buf_reg[6]_4\(2),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(2),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(2),
      O => \max_score[2]_i_3_n_0\
    );
\max_score[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(2),
      I1 => \fc3_buf_reg[2]_8\(2),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(2),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(2),
      O => \max_score[2]_i_4_n_0\
    );
\max_score[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[3]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[3]_i_1_n_0\
    );
\max_score[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(3),
      I1 => \fc3_buf_reg[8]_2\(3),
      I2 => neuron_cnt(3),
      I3 => \max_score[3]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[3]_i_4_n_0\,
      O => \max_score[3]_i_2_n_0\
    );
\max_score[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(3),
      I1 => \fc3_buf_reg[6]_4\(3),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(3),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(3),
      O => \max_score[3]_i_3_n_0\
    );
\max_score[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(3),
      I1 => \fc3_buf_reg[2]_8\(3),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(3),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(3),
      O => \max_score[3]_i_4_n_0\
    );
\max_score[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[4]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[4]_i_1_n_0\
    );
\max_score[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(4),
      I1 => \fc3_buf_reg[8]_2\(4),
      I2 => neuron_cnt(3),
      I3 => \max_score[4]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[4]_i_4_n_0\,
      O => \max_score[4]_i_2_n_0\
    );
\max_score[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(4),
      I1 => \fc3_buf_reg[6]_4\(4),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(4),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(4),
      O => \max_score[4]_i_3_n_0\
    );
\max_score[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(4),
      I1 => \fc3_buf_reg[2]_8\(4),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(4),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(4),
      O => \max_score[4]_i_4_n_0\
    );
\max_score[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[5]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[5]_i_1_n_0\
    );
\max_score[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(5),
      I1 => \fc3_buf_reg[8]_2\(5),
      I2 => neuron_cnt(3),
      I3 => \max_score[5]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[5]_i_4_n_0\,
      O => \max_score[5]_i_2_n_0\
    );
\max_score[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(5),
      I1 => \fc3_buf_reg[6]_4\(5),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(5),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(5),
      O => \max_score[5]_i_3_n_0\
    );
\max_score[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(5),
      I1 => \fc3_buf_reg[2]_8\(5),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(5),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(5),
      O => \max_score[5]_i_4_n_0\
    );
\max_score[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \max_score[6]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      O => \max_score[6]_i_1_n_0\
    );
\max_score[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(6),
      I1 => \fc3_buf_reg[8]_2\(6),
      I2 => neuron_cnt(3),
      I3 => \max_score[6]_i_3_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[6]_i_4_n_0\,
      O => \max_score[6]_i_2_n_0\
    );
\max_score[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(6),
      I1 => \fc3_buf_reg[6]_4\(6),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(6),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(6),
      O => \max_score[6]_i_3_n_0\
    );
\max_score[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(6),
      I1 => \fc3_buf_reg[2]_8\(6),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(6),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(6),
      O => \max_score[6]_i_4_n_0\
    );
\max_score[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF80808080808080"
    )
        port map (
      I0 => \neuron_cnt[6]_i_3_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      I2 => best_class0,
      I3 => \max_score[7]_i_4_n_0\,
      I4 => fc3_buf(0),
      I5 => \fc3_buf[9][6]_i_5_n_0\,
      O => best_class(0)
    );
\max_score[7]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \max_score_reg_n_0_[7]\,
      I1 => \max_score[7]_i_5_n_0\,
      I2 => \max_score[6]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[6]\,
      O => \max_score[7]_i_10_n_0\
    );
\max_score[7]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \max_score_reg_n_0_[5]\,
      I1 => \max_score[5]_i_2_n_0\,
      I2 => \max_score[4]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[4]\,
      O => \max_score[7]_i_11_n_0\
    );
\max_score[7]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \max_score_reg_n_0_[3]\,
      I1 => \max_score[3]_i_2_n_0\,
      I2 => \max_score[2]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[2]\,
      O => \max_score[7]_i_12_n_0\
    );
\max_score[7]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \max_score_reg_n_0_[1]\,
      I1 => \max_score[1]_i_2_n_0\,
      I2 => \max_score[0]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[0]\,
      O => \max_score[7]_i_13_n_0\
    );
\max_score[7]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[7]_3\(7),
      I1 => \fc3_buf_reg[6]_4\(7),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[5]_5\(7),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[4]_6\(7),
      O => \max_score[7]_i_14_n_0\
    );
\max_score[7]_i_15\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"CA"
    )
        port map (
      I0 => neuron_cnt(2),
      I1 => neuron_cnt(0),
      I2 => neuron_cnt(3),
      O => \max_score[7]_i_15_n_0\
    );
\max_score[7]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[3]_7\(7),
      I1 => \fc3_buf_reg[2]_8\(7),
      I2 => neuron_cnt(1),
      I3 => \fc3_buf_reg[1]_9\(7),
      I4 => neuron_cnt(0),
      I5 => \fc3_buf_reg[0]_10\(7),
      O => \max_score[7]_i_16_n_0\
    );
\max_score[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      I2 => \max_score[7]_i_5_n_0\,
      O => \max_score[7]_i_2_n_0\
    );
\max_score[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000002"
    )
        port map (
      I0 => \fc3_buf[9][6]_i_4_n_0\,
      I1 => neuron_cnt(5),
      I2 => neuron_cnt(4),
      I3 => neuron_cnt(6),
      I4 => neuron_cnt(1),
      I5 => neuron_cnt(2),
      O => \max_score[7]_i_4_n_0\
    );
\max_score[7]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \fc3_buf_reg[9]_1\(7),
      I1 => \fc3_buf_reg[8]_2\(7),
      I2 => neuron_cnt(3),
      I3 => \max_score[7]_i_14_n_0\,
      I4 => \max_score[7]_i_15_n_0\,
      I5 => \max_score[7]_i_16_n_0\,
      O => \max_score[7]_i_5_n_0\
    );
\max_score[7]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"22B2"
    )
        port map (
      I0 => \max_score_reg_n_0_[7]\,
      I1 => \max_score[7]_i_5_n_0\,
      I2 => \max_score[6]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[6]\,
      O => \max_score[7]_i_6_n_0\
    );
\max_score[7]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \max_score_reg_n_0_[5]\,
      I1 => \max_score[5]_i_2_n_0\,
      I2 => \max_score[4]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[4]\,
      O => \max_score[7]_i_7_n_0\
    );
\max_score[7]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \max_score_reg_n_0_[3]\,
      I1 => \max_score[3]_i_2_n_0\,
      I2 => \max_score[2]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[2]\,
      O => \max_score[7]_i_8_n_0\
    );
\max_score[7]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \max_score_reg_n_0_[1]\,
      I1 => \max_score[1]_i_2_n_0\,
      I2 => \max_score[0]_i_2_n_0\,
      I3 => \max_score_reg_n_0_[0]\,
      O => \max_score[7]_i_9_n_0\
    );
\max_score_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[0]_i_1_n_0\,
      Q => \max_score_reg_n_0_[0]\
    );
\max_score_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[1]_i_1_n_0\,
      Q => \max_score_reg_n_0_[1]\
    );
\max_score_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[2]_i_1_n_0\,
      Q => \max_score_reg_n_0_[2]\
    );
\max_score_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[3]_i_1_n_0\,
      Q => \max_score_reg_n_0_[3]\
    );
\max_score_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[4]_i_1_n_0\,
      Q => \max_score_reg_n_0_[4]\
    );
\max_score_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[5]_i_1_n_0\,
      Q => \max_score_reg_n_0_[5]\
    );
\max_score_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => best_class(0),
      CLR => \max_score_reg[7]_0\,
      D => \max_score[6]_i_1_n_0\,
      Q => \max_score_reg_n_0_[6]\
    );
\max_score_reg[7]\: unisim.vcomponents.FDPE
     port map (
      C => aclk,
      CE => best_class(0),
      D => \max_score[7]_i_2_n_0\,
      PRE => \max_score_reg[7]_0\,
      Q => \max_score_reg_n_0_[7]\
    );
\max_score_reg[7]_i_3\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7 downto 4) => \NLW_max_score_reg[7]_i_3_CO_UNCONNECTED\(7 downto 4),
      CO(3) => best_class0,
      CO(2) => \max_score_reg[7]_i_3_n_5\,
      CO(1) => \max_score_reg[7]_i_3_n_6\,
      CO(0) => \max_score_reg[7]_i_3_n_7\,
      DI(7 downto 4) => B"0000",
      DI(3) => \max_score[7]_i_6_n_0\,
      DI(2) => \max_score[7]_i_7_n_0\,
      DI(1) => \max_score[7]_i_8_n_0\,
      DI(0) => \max_score[7]_i_9_n_0\,
      O(7 downto 0) => \NLW_max_score_reg[7]_i_3_O_UNCONNECTED\(7 downto 0),
      S(7 downto 4) => B"0000",
      S(3) => \max_score[7]_i_10_n_0\,
      S(2) => \max_score[7]_i_11_n_0\,
      S(1) => \max_score[7]_i_12_n_0\,
      S(0) => \max_score[7]_i_13_n_0\
    );
\neuron_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFEFFFFFFFF"
    )
        port map (
      I0 => fc3_buf(0),
      I1 => fc2_buf(0),
      I2 => fc1_buf(0),
      I3 => \FSM_onehot_state_reg_n_0_[7]\,
      I4 => neuron_cnt(0),
      I5 => \FSM_onehot_state[7]_i_4_n_0\,
      O => \neuron_cnt[0]_i_1_n_0\
    );
\neuron_cnt[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FDFD00FFFFFFFF"
    )
        port map (
      I0 => \neuron_cnt[5]_i_2_n_0\,
      I1 => fc1_buf(0),
      I2 => \FSM_onehot_state_reg_n_0_[7]\,
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(0),
      I5 => \FSM_onehot_state[7]_i_4_n_0\,
      O => \neuron_cnt[1]_i_1_n_0\
    );
\neuron_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0DDDD000FFFFFFFF"
    )
        port map (
      I0 => \neuron_cnt[2]_i_2_n_0\,
      I1 => \neuron_cnt[2]_i_3_n_0\,
      I2 => neuron_cnt(1),
      I3 => neuron_cnt(0),
      I4 => neuron_cnt(2),
      I5 => \FSM_onehot_state[7]_i_4_n_0\,
      O => \neuron_cnt[2]_i_1_n_0\
    );
\neuron_cnt[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \FSM_onehot_state[5]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      I2 => fc1_buf(0),
      O => \neuron_cnt[2]_i_2_n_0\
    );
\neuron_cnt[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFDFFFF00000000"
    )
        port map (
      I0 => neuron_cnt(6),
      I1 => neuron_cnt(5),
      I2 => neuron_cnt(3),
      I3 => neuron_cnt(2),
      I4 => neuron_cnt(4),
      I5 => fc2_buf(0),
      O => \neuron_cnt[2]_i_3_n_0\
    );
\neuron_cnt[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0DD0FFFF"
    )
        port map (
      I0 => \neuron_cnt[3]_i_2_n_0\,
      I1 => \neuron_cnt[3]_i_3_n_0\,
      I2 => neuron_cnt(3),
      I3 => \neuron_cnt[3]_i_4_n_0\,
      I4 => \FSM_onehot_state[7]_i_4_n_0\,
      O => \neuron_cnt[3]_i_1_n_0\
    );
\neuron_cnt[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \FSM_onehot_state[5]_i_2_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[7]\,
      I2 => \FSM_onehot_state[3]_i_2_n_0\,
      O => \neuron_cnt[3]_i_2_n_0\
    );
\neuron_cnt[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8AAAAAAA"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => neuron_cnt(3),
      I2 => neuron_cnt(5),
      I3 => neuron_cnt(4),
      I4 => neuron_cnt(6),
      O => \neuron_cnt[3]_i_3_n_0\
    );
\neuron_cnt[3]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => neuron_cnt(0),
      I1 => neuron_cnt(2),
      I2 => neuron_cnt(1),
      O => \neuron_cnt[3]_i_4_n_0\
    );
\neuron_cnt[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBBBBBBBBBBBBBBB"
    )
        port map (
      I0 => \neuron_cnt[4]_i_2_n_0\,
      I1 => \FSM_onehot_state[7]_i_4_n_0\,
      I2 => \neuron_cnt[4]_i_3_n_0\,
      I3 => neuron_cnt(6),
      I4 => neuron_cnt(1),
      I5 => neuron_cnt(4),
      O => \neuron_cnt__0\(4)
    );
\neuron_cnt[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6666060066666666"
    )
        port map (
      I0 => \neuron_cnt[5]_i_4_n_0\,
      I1 => neuron_cnt(4),
      I2 => \neuron_cnt[4]_i_4_n_0\,
      I3 => fc2_buf(0),
      I4 => \neuron_cnt[4]_i_5_n_0\,
      I5 => \neuron_cnt[6]_i_8_n_0\,
      O => \neuron_cnt[4]_i_2_n_0\
    );
\neuron_cnt[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000020200300"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => \neuron_cnt[4]_i_6_n_0\,
      I2 => neuron_cnt(5),
      I3 => fc2_buf(0),
      I4 => neuron_cnt(2),
      I5 => \fc3_buf[7][6]_i_3_n_0\,
      O => \neuron_cnt[4]_i_3_n_0\
    );
\neuron_cnt[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000080000"
    )
        port map (
      I0 => neuron_cnt(1),
      I1 => neuron_cnt(6),
      I2 => neuron_cnt(3),
      I3 => neuron_cnt(5),
      I4 => neuron_cnt(4),
      I5 => neuron_cnt(2),
      O => \neuron_cnt[4]_i_4_n_0\
    );
\neuron_cnt[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => fc1_buf(0),
      I1 => \neuron_cnt[4]_i_7_n_0\,
      I2 => neuron_cnt(6),
      I3 => neuron_cnt(2),
      I4 => neuron_cnt(4),
      I5 => neuron_cnt(1),
      O => \neuron_cnt[4]_i_5_n_0\
    );
\neuron_cnt[4]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => neuron_cnt(3),
      I1 => neuron_cnt(4),
      O => \neuron_cnt[4]_i_6_n_0\
    );
\neuron_cnt[4]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => neuron_cnt(4),
      I1 => neuron_cnt(3),
      I2 => neuron_cnt(5),
      O => \neuron_cnt[4]_i_7_n_0\
    );
\neuron_cnt[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0DD0D0D0"
    )
        port map (
      I0 => \neuron_cnt[5]_i_2_n_0\,
      I1 => \neuron_cnt[5]_i_3_n_0\,
      I2 => neuron_cnt(5),
      I3 => neuron_cnt(4),
      I4 => \neuron_cnt[5]_i_4_n_0\,
      I5 => \neuron_cnt[5]_i_5_n_0\,
      O => \neuron_cnt__0\(5)
    );
\neuron_cnt[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fc2_buf(0),
      I1 => \FSM_onehot_state[5]_i_2_n_0\,
      O => \neuron_cnt[5]_i_2_n_0\
    );
\neuron_cnt[5]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFFAAAA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => neuron_cnt(5),
      I2 => neuron_cnt(6),
      I3 => neuron_cnt(4),
      I4 => fc1_buf(0),
      O => \neuron_cnt[5]_i_3_n_0\
    );
\neuron_cnt[5]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => neuron_cnt(0),
      I1 => neuron_cnt(3),
      I2 => neuron_cnt(2),
      I3 => neuron_cnt(1),
      O => \neuron_cnt[5]_i_4_n_0\
    );
\neuron_cnt[5]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"40000000FFFFFFFF"
    )
        port map (
      I0 => \neuron_cnt[3]_i_4_n_0\,
      I1 => neuron_cnt(4),
      I2 => neuron_cnt(6),
      I3 => neuron_cnt(5),
      I4 => fc1_buf(0),
      I5 => \FSM_onehot_state[7]_i_4_n_0\,
      O => \neuron_cnt[5]_i_5_n_0\
    );
\neuron_cnt[6]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFD5D5D5"
    )
        port map (
      I0 => \FSM_onehot_state[7]_i_3_n_0\,
      I1 => \neuron_cnt_reg[6]_0\,
      I2 => \FSM_onehot_state_reg_n_0_[0]\,
      I3 => \FSM_onehot_state_reg_n_0_[7]\,
      I4 => \neuron_cnt[6]_i_3_n_0\,
      O => \neuron_cnt[6]_i_1_n_0\
    );
\neuron_cnt[6]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \neuron_cnt[6]_i_4_n_0\,
      I1 => \FSM_onehot_state_reg_n_0_[1]\,
      I2 => \FSM_onehot_state_reg_n_0_[3]\,
      I3 => \FSM_onehot_state_reg_n_0_[5]\,
      O => \neuron_cnt[6]_i_2_n_0\
    );
\neuron_cnt[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000101010101"
    )
        port map (
      I0 => neuron_cnt(6),
      I1 => neuron_cnt(4),
      I2 => neuron_cnt(5),
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(2),
      I5 => neuron_cnt(3),
      O => \neuron_cnt[6]_i_3_n_0\
    );
\neuron_cnt[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FAF8FAFAFA00FAFA"
    )
        port map (
      I0 => \neuron_cnt[6]_i_5_n_0\,
      I1 => \neuron_cnt[6]_i_6_n_0\,
      I2 => \neuron_cnt[6]_i_7_n_0\,
      I3 => \FSM_onehot_state[3]_i_2_n_0\,
      I4 => \neuron_cnt[6]_i_8_n_0\,
      I5 => fc1_buf(0),
      O => \neuron_cnt[6]_i_4_n_0\
    );
\neuron_cnt[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => neuron_cnt(6),
      I1 => \fc3_buf[9][6]_i_4_n_0\,
      I2 => neuron_cnt(2),
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(4),
      I5 => neuron_cnt(5),
      O => \neuron_cnt[6]_i_5_n_0\
    );
\neuron_cnt[6]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFFFFFFFFFF"
    )
        port map (
      I0 => neuron_cnt(4),
      I1 => neuron_cnt(5),
      I2 => neuron_cnt(3),
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(2),
      I5 => neuron_cnt(0),
      O => \neuron_cnt[6]_i_6_n_0\
    );
\neuron_cnt[6]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000080000000"
    )
        port map (
      I0 => neuron_cnt(2),
      I1 => neuron_cnt(4),
      I2 => \fc3_buf[9][6]_i_4_n_0\,
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(5),
      I5 => neuron_cnt(6),
      O => \neuron_cnt[6]_i_7_n_0\
    );
\neuron_cnt[6]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000004055555555"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[7]\,
      I1 => \fc3_buf[9][6]_i_4_n_0\,
      I2 => \FSM_onehot_state[7]_i_5_n_0\,
      I3 => neuron_cnt(1),
      I4 => neuron_cnt(2),
      I5 => fc3_buf(0),
      O => \neuron_cnt[6]_i_8_n_0\
    );
\neuron_cnt_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt[0]_i_1_n_0\,
      Q => neuron_cnt(0)
    );
\neuron_cnt_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt[1]_i_1_n_0\,
      Q => neuron_cnt(1)
    );
\neuron_cnt_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt[2]_i_1_n_0\,
      Q => neuron_cnt(2)
    );
\neuron_cnt_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt[3]_i_1_n_0\,
      Q => neuron_cnt(3)
    );
\neuron_cnt_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt__0\(4),
      Q => neuron_cnt(4)
    );
\neuron_cnt_reg[5]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt__0\(5),
      Q => neuron_cnt(5)
    );
\neuron_cnt_reg[6]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => \neuron_cnt[6]_i_1_n_0\,
      CLR => \max_score_reg[7]_0\,
      D => \neuron_cnt[6]_i_2_n_0\,
      Q => neuron_cnt(6)
    );
u_quant_fc2: entity work.\design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized2\
     port map (
      CO(0) => u_quant_fc3_n_0,
      Q(17) => p_0_in0,
      Q(16) => \mac_acc_reg_n_0_[30]\,
      Q(15) => \mac_acc_reg_n_0_[29]\,
      Q(14) => \mac_acc_reg_n_0_[28]\,
      Q(13) => \mac_acc_reg_n_0_[27]\,
      Q(12) => \mac_acc_reg_n_0_[26]\,
      Q(11) => \mac_acc_reg_n_0_[25]\,
      Q(10) => \mac_acc_reg_n_0_[24]\,
      Q(9) => \mac_acc_reg_n_0_[23]\,
      Q(8) => \mac_acc_reg_n_0_[22]\,
      Q(7) => \mac_acc_reg_n_0_[21]\,
      Q(6) => \mac_acc_reg_n_0_[20]\,
      Q(5) => \mac_acc_reg_n_0_[19]\,
      Q(4) => \mac_acc_reg_n_0_[18]\,
      Q(3) => \mac_acc_reg_n_0_[17]\,
      Q(2) => \mac_acc_reg_n_0_[16]\,
      Q(1) => \mac_acc_reg_n_0_[15]\,
      Q(0) => \mac_acc_reg_n_0_[14]\,
      S(4) => \data_out1_carry__0_i_1__0_n_0\,
      S(3) => \data_out1_carry__0_i_2_n_0\,
      S(2) => \data_out1_carry__0_i_3_n_0\,
      S(1) => \data_out1_carry__0_i_4_n_0\,
      S(0) => \data_out1_carry__0_i_5_n_0\,
      \fc3_buf_reg[0][0]\ => \fc3_buf[0][6]_i_2_n_0\,
      \fc3_buf_reg[0]_10\(0) => \fc3_buf_reg[0]_10\(7),
      \fc3_buf_reg[1][0]\ => \fc3_buf[1][6]_i_2_n_0\,
      \fc3_buf_reg[1]_9\(0) => \fc3_buf_reg[1]_9\(7),
      \fc3_buf_reg[2][0]\ => \fc3_buf[2][6]_i_2_n_0\,
      \fc3_buf_reg[2]_8\(0) => \fc3_buf_reg[2]_8\(7),
      \fc3_buf_reg[3][0]\ => \fc3_buf[3][6]_i_2_n_0\,
      \fc3_buf_reg[3]_7\(0) => \fc3_buf_reg[3]_7\(7),
      \fc3_buf_reg[4][0]\ => \fc3_buf[4][6]_i_2_n_0\,
      \fc3_buf_reg[4]_6\(0) => \fc3_buf_reg[4]_6\(7),
      \fc3_buf_reg[5][0]\ => \fc3_buf[5][6]_i_2_n_0\,
      \fc3_buf_reg[5]_5\(0) => \fc3_buf_reg[5]_5\(7),
      \fc3_buf_reg[6][0]\ => \fc3_buf[6][6]_i_2_n_0\,
      \fc3_buf_reg[6]_4\(0) => \fc3_buf_reg[6]_4\(7),
      \fc3_buf_reg[7][0]\ => \fc3_buf[7][6]_i_2_n_0\,
      \fc3_buf_reg[7]_3\(0) => \fc3_buf_reg[7]_3\(7),
      \fc3_buf_reg[8][0]\ => \fc3_buf[8][6]_i_2_n_0\,
      \fc3_buf_reg[8]_2\(0) => \fc3_buf_reg[8]_2\(7),
      \fc3_buf_reg[9][0]\ => \fc3_buf[9][6]_i_2_n_0\,
      \fc3_buf_reg[9]_1\(0) => \fc3_buf_reg[9]_1\(7),
      \mac_acc_reg[14]\ => u_quant_fc2_n_6,
      \mac_acc_reg[15]\ => u_quant_fc2_n_5,
      \mac_acc_reg[16]\ => u_quant_fc2_n_4,
      \mac_acc_reg[17]\ => u_quant_fc2_n_3,
      \mac_acc_reg[18]\ => u_quant_fc2_n_2,
      \mac_acc_reg[19]\ => u_quant_fc2_n_1,
      \mac_acc_reg[20]\ => u_quant_fc2_n_0,
      \mac_acc_reg[21]\ => u_quant_fc2_n_8,
      \mac_acc_reg[21]_0\ => u_quant_fc2_n_10,
      \mac_acc_reg[21]_1\ => u_quant_fc2_n_12,
      \mac_acc_reg[21]_2\ => u_quant_fc2_n_14,
      \mac_acc_reg[21]_3\ => u_quant_fc2_n_16,
      \mac_acc_reg[21]_4\ => u_quant_fc2_n_18,
      \mac_acc_reg[21]_5\ => u_quant_fc2_n_20,
      \mac_acc_reg[21]_6\ => u_quant_fc2_n_22,
      \mac_acc_reg[21]_7\ => u_quant_fc2_n_24,
      \mac_acc_reg[21]_8\ => u_quant_fc2_n_26,
      \mac_acc_reg[31]\ => u_quant_fc2_n_7,
      \mac_acc_reg[31]_0\ => u_quant_fc2_n_9,
      \mac_acc_reg[31]_1\ => u_quant_fc2_n_11,
      \mac_acc_reg[31]_2\ => u_quant_fc2_n_13,
      \mac_acc_reg[31]_3\ => u_quant_fc2_n_15,
      \mac_acc_reg[31]_4\ => u_quant_fc2_n_17,
      \mac_acc_reg[31]_5\ => u_quant_fc2_n_19,
      \mac_acc_reg[31]_6\ => u_quant_fc2_n_21,
      \mac_acc_reg[31]_7\ => u_quant_fc2_n_23,
      \mac_acc_reg[31]_8\ => u_quant_fc2_n_25
    );
u_quant_fc3: entity work.\design_1_LeNet5_Conv_IP_0_0_quant_scale_sat__parameterized3\
     port map (
      CO(0) => u_quant_fc3_n_0,
      DI(3) => \data_out1_carry__0_i_1_n_0\,
      DI(2) => \data_out1_carry__0_i_2__0_n_0\,
      DI(1) => \data_out1_carry__0_i_3__0_n_0\,
      DI(0) => \data_out1_carry__0_i_4__0_n_0\,
      Q(11) => p_0_in0,
      Q(10) => \mac_acc_reg_n_0_[30]\,
      Q(9) => \mac_acc_reg_n_0_[29]\,
      Q(8) => \mac_acc_reg_n_0_[28]\,
      Q(7) => \mac_acc_reg_n_0_[27]\,
      Q(6) => \mac_acc_reg_n_0_[26]\,
      Q(5) => \mac_acc_reg_n_0_[25]\,
      Q(4) => \mac_acc_reg_n_0_[24]\,
      Q(3) => \mac_acc_reg_n_0_[23]\,
      Q(2) => \mac_acc_reg_n_0_[22]\,
      Q(1) => \mac_acc_reg_n_0_[21]\,
      Q(0) => \mac_acc_reg_n_0_[20]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core is
  port (
    core_busy : out STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 3 downto 0 );
    Q : out STD_LOGIC_VECTOR ( 3 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \FSM_sequential_state_reg[1]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk : in STD_LOGIC;
    \max_score_reg[7]\ : in STD_LOGIC;
    busy_reg_0 : in STD_LOGIC;
    img_loaded : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \S_AXI_RDATA_reg[3]\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    ctrl_soft_rst_n : in STD_LOGIC;
    \FSM_sequential_state_reg[0]_0\ : in STD_LOGIC;
    sys_rst_n : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core : entity is "lenet5_pipeline_core";
end design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^fsm_sequential_state_reg[1]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal c1s2_start : STD_LOGIC;
  signal c1s2_start_reg_n_0 : STD_LOGIC;
  signal c3s4_done : STD_LOGIC;
  signal c3s4_start : STD_LOGIC;
  signal c3s4_start_reg_n_0 : STD_LOGIC;
  signal \^core_busy\ : STD_LOGIC;
  signal core_done : STD_LOGIC;
  signal fc_start : STD_LOGIC;
  signal fc_start_reg_n_0 : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal u_conv1_pool1_n_1 : STD_LOGIC;
  signal u_fc_engine_n_10 : STD_LOGIC;
  signal u_fc_engine_n_9 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[0]_i_1__1\ : label is "soft_lutpair83";
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_2__1\ : label is "soft_lutpair83";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "S_IDLE:00,S_CONV1_POOL1:01,S_CONV2_POOL2:10,S_FC_ENGINE:11";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "S_IDLE:00,S_CONV1_POOL1:01,S_CONV2_POOL2:10,S_FC_ENGINE:11";
begin
  E(0) <= \^e\(0);
  \FSM_sequential_state_reg[1]_0\(0) <= \^fsm_sequential_state_reg[1]_0\(0);
  core_busy <= \^core_busy\;
\FSM_sequential_state[0]_i_1__1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state(0),
      O => \state__0\(0)
    );
\FSM_sequential_state[1]_i_2__1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => state(0),
      I1 => \^fsm_sequential_state_reg[1]_0\(0),
      O => \state__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => u_conv1_pool1_n_1,
      CLR => \max_score_reg[7]\,
      D => \state__0\(0),
      Q => state(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => u_conv1_pool1_n_1,
      CLR => \max_score_reg[7]\,
      D => \state__0\(1),
      Q => \^fsm_sequential_state_reg[1]_0\(0)
    );
busy_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => u_fc_engine_n_9,
      CLR => \max_score_reg[7]\,
      D => busy_reg_0,
      Q => \^core_busy\
    );
c1s2_start_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"02"
    )
        port map (
      I0 => \FSM_sequential_state_reg[0]_0\,
      I1 => state(0),
      I2 => \^fsm_sequential_state_reg[1]_0\(0),
      O => c1s2_start
    );
c1s2_start_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \max_score_reg[7]\,
      D => c1s2_start,
      Q => c1s2_start_reg_n_0
    );
c3s4_start_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \max_score_reg[7]\,
      D => c3s4_start,
      Q => c3s4_start_reg_n_0
    );
done_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => u_fc_engine_n_9,
      CLR => \max_score_reg[7]\,
      D => u_fc_engine_n_10,
      Q => core_done
    );
fc_start_reg: unisim.vcomponents.FDCE
     port map (
      C => aclk,
      CE => '1',
      CLR => \max_score_reg[7]\,
      D => fc_start,
      Q => fc_start_reg_n_0
    );
s_axis_tready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^core_busy\,
      I1 => img_loaded,
      O => s_axis_tready
    );
u_conv1_pool1: entity work.design_1_LeNet5_Conv_IP_0_0_conv1_pool1_engine
     port map (
      E(0) => u_conv1_pool1_n_1,
      \FSM_sequential_state_reg[0]_0\ => \FSM_sequential_state_reg[0]_0\,
      \FSM_sequential_state_reg[0]_1\ => \^e\(0),
      \FSM_sequential_state_reg[0]_2\ => c1s2_start_reg_n_0,
      Q(1) => \^fsm_sequential_state_reg[1]_0\(0),
      Q(0) => state(0),
      aclk => aclk,
      c3s4_done => c3s4_done,
      c3s4_start => c3s4_start,
      done_reg_0 => \max_score_reg[7]\
    );
u_conv2_pool2: entity work.design_1_LeNet5_Conv_IP_0_0_conv2_pool2_engine
     port map (
      \FSM_sequential_state_reg[1]_0\ => \max_score_reg[7]\,
      Q(1) => \^fsm_sequential_state_reg[1]_0\(0),
      Q(0) => state(0),
      aclk => aclk,
      c3s4_done => c3s4_done,
      fc_start => fc_start,
      \weight_cnt_reg[11]_0\ => c3s4_start_reg_n_0
    );
u_fc_engine: entity work.design_1_LeNet5_Conv_IP_0_0_fc_layers_engine
     port map (
      D(3 downto 0) => D(3 downto 0),
      \FSM_sequential_state_reg[1]\ => u_fc_engine_n_10,
      Q(3 downto 0) => Q(3 downto 0),
      \S_AXI_RDATA_reg[3]\(2 downto 0) => \S_AXI_RDATA_reg[3]\(2 downto 0),
      aclk => aclk,
      core_busy => \^core_busy\,
      core_done => core_done,
      ctrl_soft_rst_n => ctrl_soft_rst_n,
      done_reg_0 => \^e\(0),
      done_reg_1 => u_fc_engine_n_9,
      done_reg_2(1) => \^fsm_sequential_state_reg[1]_0\(0),
      done_reg_2(0) => state(0),
      \max_score_reg[7]_0\ => \max_score_reg[7]\,
      \neuron_cnt_reg[6]_0\ => fc_start_reg_n_0,
      s_axi_araddr(1 downto 0) => s_axi_araddr(1 downto 0),
      sys_rst_n => sys_rst_n
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0 is
  port (
    s_axi_awready : out STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m_axis_tdata : out STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    m_axis_tvalid : out STD_LOGIC;
    aclk : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    aresetn : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axis_tlast : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    m_axis_tready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0 : entity is "lenet5_conv_ip_v1_0";
end design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0 is
  signal core_busy : STD_LOGIC;
  signal core_class_out : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal core_out_valid : STD_LOGIC;
  signal ctrl_soft_rst_n : STD_LOGIC;
  signal img_loaded : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal slv_reg0 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal sys_rst_n : STD_LOGIC;
  signal u_s_axi_n_5 : STD_LOGIC;
  signal u_s_axi_n_7 : STD_LOGIC;
  signal u_s_axi_n_8 : STD_LOGIC;
  signal u_s_axi_n_9 : STD_LOGIC;
begin
u_lenet5_core: entity work.design_1_LeNet5_Conv_IP_0_0_lenet5_pipeline_core
     port map (
      D(3 downto 0) => p_1_in(3 downto 0),
      E(0) => core_out_valid,
      \FSM_sequential_state_reg[0]_0\ => u_s_axi_n_8,
      \FSM_sequential_state_reg[1]_0\(0) => state(1),
      Q(3 downto 0) => core_class_out(3 downto 0),
      \S_AXI_RDATA_reg[3]\(2 downto 1) => slv_reg0(3 downto 2),
      \S_AXI_RDATA_reg[3]\(0) => slv_reg0(0),
      aclk => aclk,
      busy_reg_0 => u_s_axi_n_7,
      core_busy => core_busy,
      ctrl_soft_rst_n => ctrl_soft_rst_n,
      img_loaded => img_loaded,
      \max_score_reg[7]\ => u_s_axi_n_5,
      s_axi_araddr(1 downto 0) => s_axi_araddr(1 downto 0),
      s_axis_tready => s_axis_tready,
      sys_rst_n => sys_rst_n
    );
u_m_axis: entity work.design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_M_AXIS
     port map (
      D(3 downto 0) => core_class_out(3 downto 0),
      E(0) => core_out_valid,
      SR(0) => u_s_axi_n_9,
      aclk => aclk,
      m_axis_tdata(3 downto 0) => m_axis_tdata(3 downto 0),
      m_axis_tready => m_axis_tready,
      m_axis_tvalid => m_axis_tvalid
    );
u_s_axi: entity work.design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXI
     port map (
      D(3 downto 0) => p_1_in(3 downto 0),
      \FSM_sequential_state_reg[1]\ => u_s_axi_n_7,
      Q(2 downto 1) => slv_reg0(3 downto 2),
      Q(0) => slv_reg0(0),
      SR(0) => u_s_axi_n_9,
      aclk => aclk,
      aresetn => aresetn,
      busy_reg(0) => state(1),
      ctrl_soft_rst_n => ctrl_soft_rst_n,
      ctrl_soft_rst_n_reg_0 => u_s_axi_n_5,
      ctrl_start_reg_0 => u_s_axi_n_8,
      img_loaded => img_loaded,
      s_axi_araddr(1 downto 0) => s_axi_araddr(1 downto 0),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(1 downto 0) => s_axi_awaddr(1 downto 0),
      s_axi_awready => s_axi_awready,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      sys_rst_n => sys_rst_n
    );
u_s_axis: entity work.design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0_S_AXIS
     port map (
      SR(0) => u_s_axi_n_9,
      aclk => aclk,
      aresetn => aresetn,
      core_busy => core_busy,
      ctrl_soft_rst_n => ctrl_soft_rst_n,
      img_loaded => img_loaded,
      s_axis_tlast => s_axis_tlast,
      s_axis_tvalid => s_axis_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_LeNet5_Conv_IP_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    s_axis_tready : out STD_LOGIC;
    s_axis_tdata : in STD_LOGIC_VECTOR ( 7 downto 0 );
    s_axis_tlast : in STD_LOGIC;
    s_axis_tvalid : in STD_LOGIC;
    m_axis_tvalid : out STD_LOGIC;
    m_axis_tdata : out STD_LOGIC_VECTOR ( 7 downto 0 );
    m_axis_tlast : out STD_LOGIC;
    m_axis_tready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_LeNet5_Conv_IP_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_LeNet5_Conv_IP_0_0 : entity is "design_1_LeNet5_Conv_IP_0_0,lenet5_conv_ip_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_1_LeNet5_Conv_IP_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_1_LeNet5_Conv_IP_0_0 : entity is "package_project";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_1_LeNet5_Conv_IP_0_0 : entity is "lenet5_conv_ip_v1_0,Vivado 2025.2";
end design_1_LeNet5_Conv_IP_0_0;

architecture STRUCTURE of design_1_LeNet5_Conv_IP_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF m_axis:s_axis:s_axi, ASSOCIATED_RESET aresetn, FREQ_HZ 99999001, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_MODE of aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m_axis_tlast : signal is "xilinx.com:interface:axis:1.0 m_axis TLAST";
  attribute X_INTERFACE_INFO of m_axis_tready : signal is "xilinx.com:interface:axis:1.0 m_axis TREADY";
  attribute X_INTERFACE_INFO of m_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 m_axis TVALID";
  attribute X_INTERFACE_MODE of m_axis_tvalid : signal is "master";
  attribute X_INTERFACE_PARAMETER of m_axis_tvalid : signal is "XIL_INTERFACENAME m_axis, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute X_INTERFACE_INFO of s_axis_tlast : signal is "xilinx.com:interface:axis:1.0 s_axis TLAST";
  attribute X_INTERFACE_INFO of s_axis_tready : signal is "xilinx.com:interface:axis:1.0 s_axis TREADY";
  attribute X_INTERFACE_MODE of s_axis_tready : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axis_tready : signal is "XIL_INTERFACENAME s_axis, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 99999001, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 s_axis TVALID";
  attribute X_INTERFACE_INFO of m_axis_tdata : signal is "xilinx.com:interface:axis:1.0 m_axis TDATA";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s_axi ARPROT";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 99999001, ID_WIDTH 0, ADDR_WIDTH 4, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s_axi AWPROT";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
  attribute X_INTERFACE_INFO of s_axis_tdata : signal is "xilinx.com:interface:axis:1.0 s_axis TDATA";
begin
  m_axis_tdata(7) <= \<const0>\;
  m_axis_tdata(6) <= \<const0>\;
  m_axis_tdata(5) <= \<const0>\;
  m_axis_tdata(4) <= \<const0>\;
  m_axis_tdata(3 downto 0) <= \^m_axis_tdata\(3 downto 0);
  m_axis_tlast <= \^m_axis_tvalid\;
  m_axis_tvalid <= \^m_axis_tvalid\;
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \^s_axi_awready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_1_LeNet5_Conv_IP_0_0_lenet5_conv_ip_v1_0
     port map (
      aclk => aclk,
      aresetn => aresetn,
      m_axis_tdata(3 downto 0) => \^m_axis_tdata\(3 downto 0),
      m_axis_tready => m_axis_tready,
      m_axis_tvalid => \^m_axis_tvalid\,
      s_axi_araddr(1 downto 0) => s_axi_araddr(3 downto 2),
      s_axi_arready => s_axi_arready,
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(1 downto 0) => s_axi_awaddr(3 downto 2),
      s_axi_awready => \^s_axi_awready\,
      s_axi_awvalid => s_axi_awvalid,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wvalid => s_axi_wvalid,
      s_axis_tlast => s_axis_tlast,
      s_axis_tready => s_axis_tready,
      s_axis_tvalid => s_axis_tvalid
    );
end STRUCTURE;
