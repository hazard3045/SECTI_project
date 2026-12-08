-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec  8 14:25:10 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_optimus_0_0_sim_netlist.vhdl
-- Design      : part_1_optimus_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus is
  port (
    pixel_y_7_sp_1 : out STD_LOGIC;
    \pixel_y[9]\ : out STD_LOGIC;
    pixel_x_7_sp_1 : out STD_LOGIC;
    \pixel_x[9]\ : out STD_LOGIC;
    region : out STD_LOGIC_VECTOR ( 2 downto 0 );
    pixel_x : in STD_LOGIC_VECTOR ( 8 downto 0 );
    pixel_y : in STD_LOGIC_VECTOR ( 8 downto 0 );
    ven : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus is
  signal \module_x[4]_INST_0_i_11_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_12_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_13_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_14_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_15_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_16_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_17_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_18_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_5_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_6_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_7_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_8_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal n : STD_LOGIC;
  signal \n_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \n_reg[2]_i_3_n_0\ : STD_LOGIC;
  signal \n_reg_n_0_[0]\ : STD_LOGIC;
  signal \n_reg_n_0_[1]\ : STD_LOGIC;
  signal \n_reg_n_0_[2]\ : STD_LOGIC;
  signal \^pixel_x[9]\ : STD_LOGIC;
  signal pixel_x_7_sn_1 : STD_LOGIC;
  signal \^pixel_y[9]\ : STD_LOGIC;
  signal pixel_y_7_sn_1 : STD_LOGIC;
  signal x0 : STD_LOGIC;
  signal x16_out : STD_LOGIC;
  signal x19_out : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_14\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_16\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_17\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_3\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_7\ : label is "soft_lutpair0";
  attribute XILINX_LEGACY_PRIM : string;
  attribute XILINX_LEGACY_PRIM of \n_reg[0]\ : label is "LDP";
  attribute SOFT_HLUTNM of \n_reg[0]_i_1\ : label is "soft_lutpair3";
  attribute XILINX_LEGACY_PRIM of \n_reg[1]\ : label is "LDP";
  attribute SOFT_HLUTNM of \n_reg[1]_i_1\ : label is "soft_lutpair2";
  attribute XILINX_LEGACY_PRIM of \n_reg[2]\ : label is "LDP";
  attribute SOFT_HLUTNM of \n_reg[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \n_reg[2]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \region[1]_INST_0\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \region[2]_INST_0\ : label is "soft_lutpair5";
begin
  \pixel_x[9]\ <= \^pixel_x[9]\;
  pixel_x_7_sp_1 <= pixel_x_7_sn_1;
  \pixel_y[9]\ <= \^pixel_y[9]\;
  pixel_y_7_sp_1 <= pixel_y_7_sn_1;
\module_x[4]_INST_0_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEEEEEEEAAAAAAAA"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(3),
      I2 => pixel_x(1),
      I3 => pixel_x(2),
      I4 => pixel_x(0),
      I5 => pixel_x(4),
      O => \module_x[4]_INST_0_i_11_n_0\
    );
\module_x[4]_INST_0_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"07FFFFFFFFFFFFFF"
    )
        port map (
      I0 => pixel_x(0),
      I1 => pixel_x(1),
      I2 => pixel_x(2),
      I3 => pixel_x(4),
      I4 => pixel_x(5),
      I5 => pixel_x(3),
      O => \module_x[4]_INST_0_i_12_n_0\
    );
\module_x[4]_INST_0_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A888888800000000"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(4),
      I2 => pixel_x(2),
      I3 => pixel_x(3),
      I4 => pixel_x(1),
      I5 => pixel_x(6),
      O => \module_x[4]_INST_0_i_13_n_0\
    );
\module_x[4]_INST_0_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00005557"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(3),
      I2 => pixel_x(2),
      I3 => pixel_x(1),
      I4 => pixel_x(5),
      O => \module_x[4]_INST_0_i_14_n_0\
    );
\module_x[4]_INST_0_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEFEFEEE"
    )
        port map (
      I0 => pixel_x(7),
      I1 => pixel_x(6),
      I2 => pixel_x(2),
      I3 => pixel_x(0),
      I4 => pixel_x(1),
      I5 => pixel_x(8),
      O => \module_x[4]_INST_0_i_15_n_0\
    );
\module_x[4]_INST_0_i_16\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(5),
      I2 => pixel_x(4),
      O => \module_x[4]_INST_0_i_16_n_0\
    );
\module_x[4]_INST_0_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pixel_x(7),
      I1 => pixel_x(8),
      O => \module_x[4]_INST_0_i_17_n_0\
    );
\module_x[4]_INST_0_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00005557"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(2),
      I2 => pixel_x(1),
      I3 => pixel_x(0),
      I4 => pixel_x(4),
      O => \module_x[4]_INST_0_i_18_n_0\
    );
\module_x[4]_INST_0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"0E"
    )
        port map (
      I0 => x0,
      I1 => x16_out,
      I2 => x19_out,
      O => \^pixel_x[9]\
    );
\module_x[4]_INST_0_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => x19_out,
      I1 => x16_out,
      I2 => x0,
      O => pixel_x_7_sn_1
    );
\module_x[4]_INST_0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"220000C0"
    )
        port map (
      I0 => \module_x[4]_INST_0_i_11_n_0\,
      I1 => pixel_x(8),
      I2 => \module_x[4]_INST_0_i_12_n_0\,
      I3 => pixel_x(7),
      I4 => pixel_x(6),
      O => x0
    );
\module_x[4]_INST_0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"30223322"
    )
        port map (
      I0 => \module_x[4]_INST_0_i_13_n_0\,
      I1 => pixel_x(8),
      I2 => \module_x[4]_INST_0_i_14_n_0\,
      I3 => pixel_x(7),
      I4 => pixel_x(6),
      O => x16_out
    );
\module_x[4]_INST_0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0E000E0E0E0E0E0E"
    )
        port map (
      I0 => \module_x[4]_INST_0_i_15_n_0\,
      I1 => \module_x[4]_INST_0_i_16_n_0\,
      I2 => \module_x[4]_INST_0_i_17_n_0\,
      I3 => \module_x[4]_INST_0_i_18_n_0\,
      I4 => pixel_x(6),
      I5 => pixel_x(5),
      O => x19_out
    );
\module_y[4]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAA88888"
    )
        port map (
      I0 => \module_y[4]_INST_0_i_5_n_0\,
      I1 => pixel_y(8),
      I2 => pixel_y(3),
      I3 => \module_y[4]_INST_0_i_6_n_0\,
      I4 => pixel_y(7),
      I5 => pixel_y_7_sn_1,
      O => \^pixel_y[9]\
    );
\module_y[4]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00FF000000FE00FE"
    )
        port map (
      I0 => pixel_y(6),
      I1 => \module_y[4]_INST_0_i_7_n_0\,
      I2 => pixel_y(5),
      I3 => pixel_y(8),
      I4 => \module_y[4]_INST_0_i_8_n_0\,
      I5 => pixel_y(7),
      O => pixel_y_7_sn_1
    );
\module_y[4]_INST_0_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FF7F"
    )
        port map (
      I0 => pixel_y(5),
      I1 => pixel_y(7),
      I2 => pixel_y(6),
      I3 => \module_y[4]_INST_0_i_9_n_0\,
      I4 => pixel_y(8),
      O => \module_y[4]_INST_0_i_5_n_0\
    );
\module_y[4]_INST_0_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEEEEEEE"
    )
        port map (
      I0 => pixel_y(5),
      I1 => pixel_y(4),
      I2 => pixel_y(0),
      I3 => pixel_y(2),
      I4 => pixel_y(1),
      I5 => pixel_y(6),
      O => \module_y[4]_INST_0_i_6_n_0\
    );
\module_y[4]_INST_0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAAAAAAA"
    )
        port map (
      I0 => pixel_y(8),
      I1 => pixel_y(3),
      I2 => pixel_y(4),
      I3 => pixel_y(1),
      I4 => pixel_y(2),
      O => \module_y[4]_INST_0_i_7_n_0\
    );
\module_y[4]_INST_0_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(3),
      I2 => pixel_y(6),
      I3 => pixel_y(5),
      I4 => pixel_y(2),
      I5 => pixel_y(1),
      O => \module_y[4]_INST_0_i_8_n_0\
    );
\module_y[4]_INST_0_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00005777"
    )
        port map (
      I0 => pixel_y(3),
      I1 => pixel_y(2),
      I2 => pixel_y(1),
      I3 => pixel_y(0),
      I4 => pixel_y(4),
      O => \module_y[4]_INST_0_i_9_n_0\
    );
\n_reg[0]\: unisim.vcomponents.LDPE
    generic map(
      INIT => '0'
    )
        port map (
      D => \n_reg[0]_i_1_n_0\,
      G => n,
      GE => '1',
      PRE => \n_reg[2]_i_3_n_0\,
      Q => \n_reg_n_0_[0]\
    );
\n_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D2"
    )
        port map (
      I0 => pixel_y_7_sn_1,
      I1 => \^pixel_y[9]\,
      I2 => pixel_x_7_sn_1,
      O => \n_reg[0]_i_1_n_0\
    );
\n_reg[1]\: unisim.vcomponents.LDPE
    generic map(
      INIT => '0'
    )
        port map (
      D => \n_reg[1]_i_1_n_0\,
      G => n,
      GE => '1',
      PRE => \n_reg[2]_i_3_n_0\,
      Q => \n_reg_n_0_[1]\
    );
\n_reg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08F7"
    )
        port map (
      I0 => pixel_x_7_sn_1,
      I1 => pixel_y_7_sn_1,
      I2 => \^pixel_y[9]\,
      I3 => \^pixel_x[9]\,
      O => \n_reg[1]_i_1_n_0\
    );
\n_reg[2]\: unisim.vcomponents.LDPE
    generic map(
      INIT => '0'
    )
        port map (
      D => \n_reg[2]_i_1_n_0\,
      G => n,
      GE => '1',
      PRE => \n_reg[2]_i_3_n_0\,
      Q => \n_reg_n_0_[2]\
    );
\n_reg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F304"
    )
        port map (
      I0 => pixel_x_7_sn_1,
      I1 => pixel_y_7_sn_1,
      I2 => \^pixel_y[9]\,
      I3 => \^pixel_x[9]\,
      O => \n_reg[2]_i_1_n_0\
    );
\n_reg[2]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => pixel_y_7_sn_1,
      I1 => \^pixel_y[9]\,
      O => n
    );
\n_reg[2]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"111F"
    )
        port map (
      I0 => \^pixel_y[9]\,
      I1 => pixel_y_7_sn_1,
      I2 => \^pixel_x[9]\,
      I3 => pixel_x_7_sn_1,
      O => \n_reg[2]_i_3_n_0\
    );
\region[0]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \n_reg_n_0_[0]\,
      I1 => ven,
      O => region(0)
    );
\region[1]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \n_reg_n_0_[1]\,
      I1 => ven,
      O => region(1)
    );
\region[2]_INST_0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \n_reg_n_0_[2]\,
      I1 => ven,
      O => region(2)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    ven : in STD_LOGIC;
    pixel_x : in STD_LOGIC_VECTOR ( 9 downto 0 );
    pixel_y : in STD_LOGIC_VECTOR ( 9 downto 0 );
    module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    region : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "part_1_optimus_0_0,optimus,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "optimus,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal U0_n_0 : STD_LOGIC;
  signal U0_n_1 : STD_LOGIC;
  signal U0_n_2 : STD_LOGIC;
  signal U0_n_3 : STD_LOGIC;
  signal \module_x[1]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_x[1]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \module_x[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \module_x[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_x[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_x[3]_INST_0_i_3_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_10_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_4_n_0\ : STD_LOGIC;
  signal \module_x[4]_INST_0_i_9_n_0\ : STD_LOGIC;
  signal module_x_temp0 : STD_LOGIC_VECTOR ( 7 downto 5 );
  signal module_x_temp00_in : STD_LOGIC_VECTOR ( 7 downto 4 );
  signal \module_y[1]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \module_y[1]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_y[2]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \module_y[2]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_y[3]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \module_y[3]_INST_0_i_2_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_1_n_0\ : STD_LOGIC;
  signal \module_y[4]_INST_0_i_4_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \module_x[1]_INST_0_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \module_x[1]_INST_0_i_3\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \module_x[2]_INST_0_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \module_x[2]_INST_0_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \module_x[2]_INST_0_i_3\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \module_x[3]_INST_0_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_10\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_4\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_5\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \module_x[4]_INST_0_i_9\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \module_y[1]_INST_0_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \module_y[1]_INST_0_i_2\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \module_y[2]_INST_0_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \module_y[2]_INST_0_i_2\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \module_y[3]_INST_0_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \module_y[3]_INST_0_i_2\ : label is "soft_lutpair10";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus
     port map (
      pixel_x(8 downto 0) => pixel_x(9 downto 1),
      \pixel_x[9]\ => U0_n_3,
      pixel_x_7_sp_1 => U0_n_2,
      pixel_y(8 downto 0) => pixel_y(9 downto 1),
      \pixel_y[9]\ => U0_n_1,
      pixel_y_7_sp_1 => U0_n_0,
      region(2 downto 0) => region(2 downto 0),
      ven => ven
    );
\module_x[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"280A2800A0282800"
    )
        port map (
      I0 => ven,
      I1 => pixel_x(2),
      I2 => pixel_x(3),
      I3 => U0_n_3,
      I4 => U0_n_2,
      I5 => pixel_x(1),
      O => module_x(0)
    );
\module_x[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80A0800A800080"
    )
        port map (
      I0 => ven,
      I1 => module_x_temp00_in(4),
      I2 => U0_n_3,
      I3 => U0_n_2,
      I4 => \module_x[1]_INST_0_i_2_n_0\,
      I5 => \module_x[1]_INST_0_i_3_n_0\,
      O => module_x(1)
    );
\module_x[1]_INST_0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => pixel_x(2),
      I1 => pixel_x(3),
      I2 => pixel_x(4),
      O => module_x_temp00_in(4)
    );
\module_x[1]_INST_0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"E01F"
    )
        port map (
      I0 => pixel_x(1),
      I1 => pixel_x(2),
      I2 => pixel_x(3),
      I3 => pixel_x(4),
      O => \module_x[1]_INST_0_i_2_n_0\
    );
\module_x[1]_INST_0_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"807F"
    )
        port map (
      I0 => pixel_x(2),
      I1 => pixel_x(1),
      I2 => pixel_x(3),
      I3 => pixel_x(4),
      O => \module_x[1]_INST_0_i_3_n_0\
    );
\module_x[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA20A0200A200020"
    )
        port map (
      I0 => ven,
      I1 => \module_x[2]_INST_0_i_1_n_0\,
      I2 => U0_n_3,
      I3 => U0_n_2,
      I4 => \module_x[2]_INST_0_i_2_n_0\,
      I5 => module_x_temp0(5),
      O => module_x(2)
    );
\module_x[2]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(2),
      I2 => pixel_x(4),
      I3 => pixel_x(5),
      O => \module_x[2]_INST_0_i_1_n_0\
    );
\module_x[2]_INST_0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEA1115"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(3),
      I2 => pixel_x(2),
      I3 => pixel_x(1),
      I4 => pixel_x(5),
      O => \module_x[2]_INST_0_i_2_n_0\
    );
\module_x[2]_INST_0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1555EAAA"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(3),
      I2 => pixel_x(1),
      I3 => pixel_x(2),
      I4 => pixel_x(5),
      O => module_x_temp0(5)
    );
\module_x[3]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80A0800A800080"
    )
        port map (
      I0 => ven,
      I1 => module_x_temp00_in(6),
      I2 => U0_n_3,
      I3 => U0_n_2,
      I4 => \module_x[3]_INST_0_i_2_n_0\,
      I5 => \module_x[3]_INST_0_i_3_n_0\,
      O => module_x(3)
    );
\module_x[3]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1555EAAA"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(4),
      I2 => pixel_x(2),
      I3 => pixel_x(3),
      I4 => pixel_x(6),
      O => module_x_temp00_in(6)
    );
\module_x[3]_INST_0_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFEAA00000155"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(1),
      I2 => pixel_x(2),
      I3 => pixel_x(3),
      I4 => pixel_x(4),
      I5 => pixel_x(6),
      O => \module_x[3]_INST_0_i_2_n_0\
    );
\module_x[3]_INST_0_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF800000007FFFFF"
    )
        port map (
      I0 => pixel_x(2),
      I1 => pixel_x(1),
      I2 => pixel_x(3),
      I3 => pixel_x(4),
      I4 => pixel_x(5),
      I5 => pixel_x(6),
      O => \module_x[3]_INST_0_i_3_n_0\
    );
\module_x[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80A0800A800080"
    )
        port map (
      I0 => ven,
      I1 => module_x_temp00_in(7),
      I2 => U0_n_3,
      I3 => U0_n_2,
      I4 => \module_x[4]_INST_0_i_4_n_0\,
      I5 => module_x_temp0(7),
      O => module_x(4)
    );
\module_x[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"007FFFFFFF800000"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(2),
      I2 => pixel_x(4),
      I3 => pixel_x(5),
      I4 => pixel_x(6),
      I5 => pixel_x(7),
      O => module_x_temp00_in(7)
    );
\module_x[4]_INST_0_i_10\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A8888888"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(4),
      I2 => pixel_x(3),
      I3 => pixel_x(1),
      I4 => pixel_x(2),
      O => \module_x[4]_INST_0_i_10_n_0\
    );
\module_x[4]_INST_0_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E1"
    )
        port map (
      I0 => pixel_x(6),
      I1 => \module_x[4]_INST_0_i_9_n_0\,
      I2 => pixel_x(7),
      O => \module_x[4]_INST_0_i_4_n_0\
    );
\module_x[4]_INST_0_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1E"
    )
        port map (
      I0 => pixel_x(6),
      I1 => \module_x[4]_INST_0_i_10_n_0\,
      I2 => pixel_x(7),
      O => module_x_temp0(7)
    );
\module_x[4]_INST_0_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEEEA"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(3),
      I2 => pixel_x(2),
      I3 => pixel_x(1),
      I4 => pixel_x(5),
      O => \module_x[4]_INST_0_i_9_n_0\
    );
\module_y[0]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000AA02A800000"
    )
        port map (
      I0 => ven,
      I1 => pixel_y(1),
      I2 => pixel_y(2),
      I3 => pixel_y(3),
      I4 => U0_n_1,
      I5 => U0_n_0,
      O => module_y(0)
    );
\module_y[1]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00A08200000A8200"
    )
        port map (
      I0 => ven,
      I1 => \module_y[1]_INST_0_i_1_n_0\,
      I2 => pixel_y(4),
      I3 => U0_n_1,
      I4 => U0_n_0,
      I5 => \module_y[1]_INST_0_i_2_n_0\,
      O => module_y(1)
    );
\module_y[1]_INST_0_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => pixel_y(3),
      I1 => pixel_y(1),
      I2 => pixel_y(2),
      O => \module_y[1]_INST_0_i_1_n_0\
    );
\module_y[1]_INST_0_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => pixel_y(2),
      I1 => pixel_y(3),
      O => \module_y[1]_INST_0_i_2_n_0\
    );
\module_y[2]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000A820000A08200"
    )
        port map (
      I0 => ven,
      I1 => \module_y[2]_INST_0_i_1_n_0\,
      I2 => pixel_y(5),
      I3 => U0_n_1,
      I4 => U0_n_0,
      I5 => \module_y[2]_INST_0_i_2_n_0\,
      O => module_y(2)
    );
\module_y[2]_INST_0_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF80"
    )
        port map (
      I0 => pixel_y(2),
      I1 => pixel_y(1),
      I2 => pixel_y(3),
      I3 => pixel_y(4),
      O => \module_y[2]_INST_0_i_1_n_0\
    );
\module_y[2]_INST_0_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(3),
      I2 => pixel_y(2),
      O => \module_y[2]_INST_0_i_2_n_0\
    );
\module_y[3]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00A08200000A8200"
    )
        port map (
      I0 => ven,
      I1 => \module_y[3]_INST_0_i_1_n_0\,
      I2 => pixel_y(6),
      I3 => U0_n_1,
      I4 => U0_n_0,
      I5 => \module_y[3]_INST_0_i_2_n_0\,
      O => module_y(3)
    );
\module_y[3]_INST_0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEAAA"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(3),
      I2 => pixel_y(1),
      I3 => pixel_y(2),
      I4 => pixel_y(5),
      O => \module_y[3]_INST_0_i_1_n_0\
    );
\module_y[3]_INST_0_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => pixel_y(5),
      I1 => pixel_y(2),
      I2 => pixel_y(3),
      I3 => pixel_y(4),
      O => \module_y[3]_INST_0_i_2_n_0\
    );
\module_y[4]_INST_0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000820000AA8200"
    )
        port map (
      I0 => ven,
      I1 => \module_y[4]_INST_0_i_1_n_0\,
      I2 => pixel_y(7),
      I3 => U0_n_1,
      I4 => U0_n_0,
      I5 => \module_y[4]_INST_0_i_4_n_0\,
      O => module_y(4)
    );
\module_y[4]_INST_0_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFEAAA"
    )
        port map (
      I0 => pixel_y(5),
      I1 => pixel_y(2),
      I2 => pixel_y(1),
      I3 => pixel_y(3),
      I4 => pixel_y(4),
      I5 => pixel_y(6),
      O => \module_y[4]_INST_0_i_1_n_0\
    );
\module_y[4]_INST_0_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"15555555EAAAAAAA"
    )
        port map (
      I0 => pixel_y(6),
      I1 => pixel_y(5),
      I2 => pixel_y(2),
      I3 => pixel_y(3),
      I4 => pixel_y(4),
      I5 => pixel_y(7),
      O => \module_y[4]_INST_0_i_4_n_0\
    );
end STRUCTURE;
