----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/02/2026 03:44:16 PM
-- Design Name: 
-- Module Name: optimus - Behavioral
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

entity optimus is
    Port ( clk : in STD_LOGIC;
           rst_n : in STD_LOGIC;
           ven : in STD_LOGIC;
           pixel_x : in STD_LOGIC_VECTOR (9 downto 0);
           pixel_y : in STD_LOGIC_VECTOR (9 downto 0);
           module_x : out STD_LOGIC_VECTOR (4 downto 0);
           module_y : out STD_LOGIC_VECTOR (4 downto 0);
           region : out STD_LOGIC_VECTOR (2 downto 0));
end optimus;

architecture Behavioral of optimus is

begin


end Behavioral;
