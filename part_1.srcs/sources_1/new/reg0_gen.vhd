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
           reserved : out STD_LOGIC); --si 1 les régions d'après ne peuvent plus y toucher
           
end reg0_gen;

architecture Behavioral of reg0_gen is

begin

    process(clk)
        begin
            if(rising_edge(clk)) then
                out_n <= n;
                out_module_x <= module_x;
                out_module_y <= module_y;
                if (rst_n = '0') then
                    out_n <= 7;
                    out_VGA_R <= (others => '0') ;
                    out_VGA_G <= (others => '0') ;
                    out_VGA_B <= (others => '0') ;
                    reserved <= '0';
                else
                    if to_integer(unsigned(n)) <6 then --dans une région
                        if (to_integer(unsigned(module_x)) < 7 and to_integer(unsigned(module_y)) < 7) then -- dans le carré en haut à gauche
                            reserved <= '1';
                 
                            if (module_x =  or module_x >= 7) or (j < 8 or j >= 56 - 8) or 
                            (2 * 8 <= i < 5 * 8 and 2 * 8 <= j < 5 * 8) then
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            else 
                                out_VGA_R <= "1111" ;
                                out_VGA_G <= "1111" ;
                                out_VGA_B <= "1111" ;
                            end if;
                            
                        else if (to_integer(unsigned(module_x)) < 7 and to_integer(unsigned(module_y)) >= 20) then --dans le carré en bas à gauche
                            reserved <= '1';
                      
                            if to_integer(unsigned(module_x)) and to_integer(unsigned(module_y)) then
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            else 
                                out_VGA_R <= "1111" ;
                                out_VGA_G <= "1111" ;
                                out_VGA_B <= "1111" ;
                            end if;

                        else if (to_integer(unsigned(module_x)) >= 20 and to_integer(unsigned(module_y)) < 7) then -- dans le carré en haut à droite
                            reserved <= '1';
                                                    
                            if to_integer(unsigned(module_x)) and to_integer(unsigned(module_y)) then
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            else 
                                out_VGA_R <= "1111" ;
                                out_VGA_G <= "1111" ;
                                out_VGA_B <= "1111" ;
                            end if;

                        else
                            out_VGA_R <= "1111" ;
                            out_VGA_G <= "1111" ;
                            out_VGA_B <= "1111" ;
                            reserved <= '0';
                        end if;
                    else 
                        out_VGA_R <= VGA_R;
                        out_VGA_G <= VGA_G;
                        out_VGA_B <= VGA_B;
                    end if;
                end if;
            end if;
        end process;

end Behavioral;
