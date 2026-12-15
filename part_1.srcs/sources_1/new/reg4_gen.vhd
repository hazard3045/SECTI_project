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

entity reg4_gen is
    Port ( clk : in STD_LOGIC;
           rst_n : in STD_LOGIC;
           module_x : in STD_LOGIC_VECTOR (4 downto 0);
           module_y : in STD_LOGIC_VECTOR (4 downto 0);
           n : in STD_LOGIC_VECTOR (2 downto 0);
           VGA_R : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_G : in STD_LOGIC_VECTOR (3 downto 0);
           VGA_B : in STD_LOGIC_VECTOR (3 downto 0);
           reserved : in STD_LOGIC;
           mask_id : in STD_LOGIC_VECTOR(2 downto 0);
           out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
           out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
           out_n : out STD_LOGIC_VECTOR (2 downto 0);
           out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
           out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
           out_reserved : out STD_LOGIC);
end reg4_gen;

architecture Behavioral of reg4_gen is

   signal x : natural range 0 to 31;
   signal y : natural range 0 to 31;
   signal mask : natural range 0 to 7 := 5;
    
   begin
        -- Assignations concurrentes (combinatoires, 0 cycle de retard)
        
        x <= to_integer(unsigned(module_x));
        y <= to_integer(unsigned(module_y)); 
        mask <= to_integer(unsigned(mask_id));


    process(clk)
        begin
            if(rising_edge(clk)) then
                if (rst_n = '0') then
                    out_VGA_R <= (others => '0') ;
                    out_VGA_G <= (others => '0') ;
                    out_VGA_B <= (others => '0') ;                    
                    out_module_x <= (others => '0');
                    out_module_y <= (others => '0');
                    out_reserved <= '0';
                else
                    out_n <= n;
                    out_module_x <= module_x;
                    out_module_y <= module_y;
                    out_reserved <= reserved;
                    if to_integer(unsigned(n)) = 4 or to_integer(unsigned(n)) = 5 then 
                        if reserved = '0' then
                            case mask is
                                when 0 =>
                                    if (x + y) mod 2 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 1 =>
                                    if x mod 2 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 2 =>
                                    if y mod 3 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 3 =>
                                    if (x + y) mod 3 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 4 =>
                                    if (x/2 + y/3) mod 2 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 5 =>
                                    if ((x*y) mod 2) + ((x*y) mod 3) = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 6 =>
                                    if (((x*y) mod 2) + ((x*y) mod 3)) mod 2 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when 7 =>
                                    if (((x + y) mod 2) + ((x*y) mod 3)) mod 2 = 0 then
                                        out_VGA_R <= "0000" ;
                                        out_VGA_G <= "0000" ;
                                        out_VGA_B <= "0000" ; 
                                    else 
                                        out_VGA_R <= "1111" ;
                                        out_VGA_G <= "1111" ;
                                        out_VGA_B <= "1111" ; 
                                    end if;
                                when others => 
                                    out_VGA_R <= VGA_R ;
                                    out_VGA_G <= VGA_G ;
                                    out_VGA_B <= VGA_B ;
                                end case;
                        else
                            out_VGA_R <= VGA_R ;
                            out_VGA_G <= VGA_G ;
                            out_VGA_B <= VGA_B ;
                        end if;
                    else 
                        out_VGA_R <= VGA_R ;
                        out_VGA_G <= VGA_G ;
                        out_VGA_B <= VGA_B ;
                    end if;
                end if;
            end if;
        end process;


end Behavioral;
