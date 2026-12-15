library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity reg5_gen is
    Port (
        clk       : in  STD_LOGIC;
        rst_n     : in  STD_LOGIC;
        module_x  : in  STD_LOGIC_VECTOR (4 downto 0);
        module_y  : in  STD_LOGIC_VECTOR (4 downto 0);
        n         : in  STD_LOGIC_VECTOR (2 downto 0);
        VGA_R     : in  STD_LOGIC_VECTOR (3 downto 0);
        VGA_G     : in  STD_LOGIC_VECTOR (3 downto 0);
        VGA_B     : in  STD_LOGIC_VECTOR (3 downto 0);
        reserved  : in  STD_LOGIC;
        data      : in  STD_LOGIC;
        ready     : in  STD_LOGIC;
        out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
        out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
        out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
        addrx     : out STD_LOGIC_VECTOR (4 downto 0);
        addry     : out STD_LOGIC_VECTOR (4 downto 0)
    );
end reg5_gen;

architecture Behavioral of reg5_gen is
begin
    -- Assignations combinatoires vers data_processing_0 (0 cycle de retard)
    addrx <= module_x;
    addry <= module_y;

    process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                out_VGA_R <= (others => '0');
                out_VGA_G <= (others => '0');
                out_VGA_B <= (others => '0');
            else
                if to_integer(unsigned(n)) = 5 and reserved = '0' and ready = '1' and data = '1' then
                    out_VGA_R <= not VGA_R;
                    out_VGA_G <= not VGA_G;
                    out_VGA_B <= not VGA_B;
                else
                    out_VGA_R <= VGA_R;
                    out_VGA_G <= VGA_G;
                    out_VGA_B <= VGA_B;
                end if;
            end if;
        end if;
    end process;
end Behavioral;