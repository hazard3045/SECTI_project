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

entity reg3_gen is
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
           out_reserved : out STD_LOGIC;
           mask_id : in STD_LOGIC_VECTOR(2 downto 0));
end reg3_gen;

architecture Behavioral of reg3_gen is

   signal x : natural range 0 to 31;
   signal y : natural range 0 to 31;
   signal mask_val : std_logic_vector(14 downto 0);
   signal mask : integer range 0 to 7;
   
   begin
        -- Assignations concurrentes (combinatoires, 0 cycle de retard)
        x <= to_integer(unsigned(module_x));
        y <= to_integer(unsigned(module_y));
        mask <= to_integer(unsigned(mask_id));
        mask_val <= "111011111000100" when mask = 0 else 
                    "111001011110011" when mask = 1 else
                    "111110110101010" when mask = 2 else
                    "111100010011101" when mask = 3 else
                    "110011000101111" when mask = 4 else
                    "110001100011000" when mask = 5 else
                    "110110001000001" when mask = 6 else
                    "110100101110110" when mask = 7;

    process(clk)
        variable index : integer range -1 to 15;
        variable val : integer range 0 to 1;
        begin
            if(rising_edge(clk)) then
                if (rst_n = '0') then
                    out_n <= "111";
                    out_VGA_R <= (others => '0') ;
                    out_VGA_G <= (others => '0') ;
                    out_VGA_B <= (others => '0') ;
                    out_reserved <= '0';                    
                    out_module_x <= (others => '0');
                    out_module_y <= (others => '0');
                else
                    out_n <= n;
                    out_module_x <= module_x;
                    out_module_y <= module_y;
                    if( to_integer(unsigned(n)) > 2 and to_integer(unsigned(n)) <6 ) then
                        index := 0;
                        if(x = 8 and y /= 6 and (y <= 8 or y >= 17) ) then
                            out_reserved <= '1';
                            
                            if( y <= 5) then
                                index := y;
                            elsif( y >= 7 and y <= 8) then
                                index := y-1;
                            elsif(y = 17) then
                                index := 15;
                            elsif(y >= 17) then
                                index := y - 10;
                            else 
                                index := -1;
                            end if;
                            
                            if (index = 15) then
                                out_VGA_R <= "0000";
                                out_VGA_G <= "0000";
                                out_VGA_B <= "0000";
                            elsif (index >= 0) then
                                out_VGA_R <= (others => (not mask_val(index)) );
                                out_VGA_G <= (others => (not mask_val(index)) );
                                out_VGA_B <= (others => (not mask_val(index)) );
                            else
                                out_VGA_R <= "1111";
                                out_VGA_G <= "1111";
                                out_VGA_B <= "1111";
                            end if;
                            


                        elsif(y = 8 and x /= 6 and (x <=7 or x >= 17) ) then 
                            out_reserved <= '1';
                            if ( x <= 5) then
                                index := x;
                            elsif( x = 7) then
                                index := x - 1;
                            elsif(x >= 17) then
                                index := x - 10;
                            else
                                index := -1;
                            end if;
                            
                            if(index >= 0) then
                                out_VGA_R <= (others => (not mask_val(14-index)) );
                                out_VGA_G <= (others => (not mask_val(14-index)) );
                                out_VGA_B <= (others => (not mask_val(14-index)) );
                            else 
                                out_VGA_R <= "1111";
                                out_VGA_G <= "1111";
                                out_VGA_B <= "1111";
                            end if;
                        else 
                            out_VGA_R <= VGA_R ;
                            out_VGA_G <= VGA_G ;
                            out_VGA_B <= VGA_B ;
                            out_reserved <= reserved;
                        end if;
                    else 
                        out_VGA_R <= VGA_R ;
                        out_VGA_G <= VGA_G ;
                        out_VGA_B <= VGA_B ;
                        out_reserved <= reserved;
                    end if;
                end if;
            end if;
        end process;


end Behavioral;
