----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/08/2026 10:45:17 AM
-- Design Name: 
-- Module Name: reg0_gen - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity reg0_gen is
    Port ( clk : in STD_LOGIC;
           module_x : in STD_LOGIC_VECTOR (4 downto 0);
           module_y : in STD_LOGIC_VECTOR (4 downto 0);
           rst_n : in STD_LOGIC;
           n : in STD_LOGIC_VECTOR (2 downto 0);
           VGA_R : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_G : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_B : in STD_LOGIC_VECTOR (3 downto 0);
           out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
           out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
           out_n : out STD_LOGIC_VECTOR (2 downto 0);
           out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
           reserved : out STD_LOGIC);
           
end reg0_gen;

architecture Behavioral of reg0_gen is

begin


end Behavioral;
