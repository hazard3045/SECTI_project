----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/08/2026 10:57:48 AM
-- Design Name: 
-- Module Name: prime - Behavioral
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

entity prime is
    generic (
        delay : integer := 2
    );
    Port ( clk : in STD_LOGIC;
           rst_n : in STD_LOGIC;
           hsync : in STD_LOGIC;
           vsync : in STD_LOGIC;
           VGA_R : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_G : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_B : in STD_LOGIC_VECTOR (3 downto 0);
           out_hsync : out STD_LOGIC;
           out_vsync : out STD_LOGIC;
           out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0));
end prime;

architecture Behavioral of prime is

    signal delay_hsync : STD_LOGIC_VECTOR (delay downto 0) := (others => '1') ;
    signal delay_vsync : STD_LOGIC_VECTOR (delay downto 0) := (others => '1') ;

begin

    process(clk) 
        begin
            if (RISING_EDGE(clk)) then
                if (rst_n = '0') then 
                    out_hsync <= '1';
                    out_vsync <= '1';
                    out_VGA_R <= (others => '0');
                    out_VGA_G <= (others => '0');
                    out_VGA_B <= (others => '0');
                else 
                    out_hsync <= delay_hsync(delay);
                    out_vsync <= delay_vsync(delay);
                    delay_hsync(delay downto 1) <= delay_hsync(delay-1 downto 0);
                    delay_hsync(0) <= hsync;
                    delay_vsync(delay downto 1) <= delay_vsync(delay-1 downto 0);
                    delay_vsync(0) <= vsync;
                    out_VGA_R <= VGA_R;
                    out_VGA_G <= VGA_G;
                    out_VGA_B <= VGA_B;
                end if;
            end if;
        end process;

end Behavioral;
