----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/08/2026 02:00:41 PM
-- Design Name: 
-- Module Name: reg1_gen - Behavioral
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

entity reg1_gen is
    Port ( clk : in STD_LOGIC;
           rst_n : in STD_LOGIC;
           module_x : in STD_LOGIC_VECTOR (4 downto 0);
           module_y : in STD_LOGIC_VECTOR (4 downto 0);
           n : in STD_LOGIC_VECTOR (2 downto 0);
           VGA_R : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_G : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_B : in STD_LOGIC_VECTOR (3 downto 0);
           reserved : in STD_LOGIC;
           out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
           out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
           out_n : out STD_LOGIC_VECTOR (2 downto 0);
           out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
           out_reserved : out STD_LOGIC);
end reg1_gen;

architecture Behavioral of reg1_gen is

  signal x : natural range 0 to 31;
   signal y : natural range 0 to 31;
    
   begin
        -- Assignations concurrentes (combinatoires, 0 cycle de retard)
        x <= to_integer(unsigned(module_x));
        y <= to_integer(unsigned(module_y));

    process(clk)
        begin
            if(rising_edge(clk)) then
                out_n <= n;
                out_module_x <= module_x;
                out_module_y <= module_y;
                if (rst_n = '0') then
                    out_n <= "111";
                    out_VGA_R <= (others => '0') ;
                    out_VGA_G <= (others => '0') ;
                    out_VGA_B <= (others => '0') ;
                    out_reserved <= '0';
                else
                    if to_integer(unsigned(n)) <6 and to_integer(unsigned(n)) > 0  then --dans une région
                        if( 
                            (x >= 17 and x <= 21 and y = 17) or
                            (x = 17 and y >=  17 and y <= 21) or
                            (x >= 17 and x <=  21 and y = 21) or
                            (x = 21 and y >=  17 and y <= 21) or
                            (x = 19 and y = 19 )
                        ) then
                            out_VGA_R <= "0000";
                            out_VGA_G <= "0000";
                            out_VGA_B <= "0000";
                            out_reserved <= '1';
                        elsif( (x = 20 and y = 20) or 
                               (x = 19 and y = 20) or 
                               (x = 18 and y = 20) or
                               (x = 20 and y = 18) or 
                               (x = 19 and y = 18) or 
                               (x = 18 and y = 18) or
                               (x = 20 and y = 20) or 
                               (x = 19 and y = 20) or 
                               (x = 18 and y = 20) or
                               (x = 20 and y = 18) or 
                               (x = 19 and y = 18) or 
                               (x = 18 and y = 18)) then
                            out_VGA_R <= "1111";
                            out_VGA_G <= "1111";
                            out_VGA_B <= "1111";
                            out_reserved <= '1';
                        else 
                            out_VGA_R <= VGA_R;
                            out_VGA_G <= VGA_G;
                            out_VGA_B <= VGA_B;
                            out_reserved <= '0';
                        end if;
                    else 
                        out_VGA_R <= VGA_R;
                        out_VGA_G <= VGA_G;
                        out_VGA_B <= VGA_B;
                        out_reserved <= '0';
                    end if;
                end if;
            end if;
        end process;


end Behavioral;
