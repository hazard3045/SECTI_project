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
use IEEE.numeric_std.all;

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
    signal x : natural range 0 to 31;
    signal y : natural range 0 to 31;
    
    begin
        -- Assignations concurrentes (combinatoires, 0 cycle de retard)
        x <= to_integer(unsigned(module_x));
        y <= to_integer(unsigned(module_y));

    process(clk)
        begin
            if(rising_edge(clk)) then
                if (rst_n = '0') then
                    out_n <= "111";
                    out_VGA_R <= (others => '0') ;
                    out_VGA_G <= (others => '0') ;
                    out_VGA_B <= (others => '0') ;
                    reserved <= '0';
                    out_module_x <= (others => '0');
                    out_module_y <= (others => '0');
                else
                    out_n <= n;
                    out_module_x <= module_x;
                    out_module_y <= module_y;
                    if to_integer(unsigned(n)) <6 then --dans une région
                        if x <= 7 and y <= 7 then -- dans le carré en haut à gauche
                            reserved <= '1';
                 
                            if ((x = 0 or x=6 or y = 0 or y = 6) or -- bord du finding pattern
                            ((x >=2 and x <5) and (y >=2 and y < 5))) and --carré intérieur du finding pattern
                            (x <7 and y <7) then -- pas la bordure
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            else 
                                out_VGA_R <= "1111" ;
                                out_VGA_G <= "1111" ;
                                out_VGA_B <= "1111" ;
                            end if;
                            
                        elsif x <= 7 and y >= 17 then --dans le carré en bas à gauche
                            reserved <= '1';
                      
                            if ((x = 0 or x= 6 or y = 18 or y = 18 + 6) or -- bord du finding pattern
                            ((x >=2 and x <5) and (y >= 18+ 2 and y < 18 + 5))) and--carré intérieur du finding pattern
                            (x <7 and y>=18) then -- pas la bordure
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            else 
                                out_VGA_R <= "1111" ;
                                out_VGA_G <= "1111" ;
                                out_VGA_B <= "1111" ;
                            end if;

                        elsif x >= 17 and y <= 7 then -- dans le carré en haut à droite
                            reserved <= '1';
                                                    
                            if ((x = 18 or x= 18 + 6 or y = 0 or y = 6) or -- bord du finding pattern
                            ((x >=2 + 18 and x <5 + 18) and (y >=2 and y < 5))) and --carré intérieur du finding pattern
                            (x>=18 and y <7) then --pas la bordure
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
                        reserved <= '0';
                    end if;
                end if;
            end if;
        end process;

end Behavioral;
