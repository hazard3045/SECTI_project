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
use IEEE.NUMERIC_STD.ALL;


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
    process(clk)
        variable x : integer range 0 to 3 := 0;
        variable y : integer range 0 to 2 := 0;
        variable n : integer range 0 to 7 := 0;
        variable module_x_temp : std_logic_vector(9 downto 0);
        variable module_y_temp : std_logic_vector(9 downto 0);
    begin
        if(rising_edge(clk)) then
            if(rst_n = '0') then
                module_x <= "00000";
                module_y <= "00000";
                region <= "111";
            else
                if(unsigned(pixel_y) >= 60 and unsigned(pixel_y) < 260) then
                    y := 1;
                elsif(unsigned(pixel_y) >= 270 and unsigned(pixel_y) < 470) then
                    y := 2;
                else
                    y := 0;
                end if;
                
                if(unsigned(pixel_x) >= 10 and unsigned(pixel_x) < 210) then 
                    x := 1;
                elsif( unsigned(pixel_x) >= 220 and unsigned(pixel_x) < 420) then
                    x := 2;
                elsif( unsigned(pixel_x) >= 430 and unsigned(pixel_x) < 630) then
                    x := 3;
                else
                    x := 0;
                end if;
                
                if(y = 0 or x = 0) then
                    n := 7;
                elsif(y = 1) then
                    n := x-1;
                elsif (y = 2) then
                    n := x + 2;
                end if;
                
                if(x = 1) then
                    module_x_temp := std_logic_vector(to_unsigned(to_integer(unsigned(pixel_x)) - 10, 10));
                    
                elsif (x=2) then
                    module_x_temp := std_logic_vector(to_unsigned(to_integer(unsigned(pixel_x)) -220, 10));
                elsif(x=3) then
                    module_x_temp := std_logic_vector(to_unsigned(to_integer(unsigned(pixel_x)) - 430, 10));
                else 
                    module_x_temp := "0000000000";
                end if;
                
                if(y = 1) then
                    module_y_temp := std_logic_vector(to_unsigned(to_integer(unsigned(pixel_y)) - 60, 10));
                elsif (y=2) then
                    module_y_temp := std_logic_vector(to_unsigned(to_integer(unsigned(pixel_y)) -270, 10));
                else 
                    module_y_temp := "0000000000";
                end if;
                
                if(ven = '1') then
                    module_x <= module_x_temp(7 downto 3);
                    module_y <= module_y_temp(7 downto 3);
                    region <= std_logic_vector(to_unsigned(n, 3));
                else 
                    module_x <= "00000";
                    module_y <= "00000";
                    region <= "111";
            end if;
        end if;
        end if;
    end process;
    

end Behavioral;
