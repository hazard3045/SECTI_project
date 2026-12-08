library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-------------------------------------------------------------------------------
-- Testbench for tb_frame_composition
-------------------------------------------------------------------------------
entity tb_optimus is
end tb_optimus;

architecture sim of tb_optimus is

    constant C_CLK_PERIOD : time := 40 ns;  -- 25 MHz pixel clock

    signal clk     : std_logic := '0';
    signal rst_n   : std_logic := '0';
    signal pixel_x : std_logic_vector(9 downto 0) := "0000000000";
    signal pixel_y : std_logic_vector(9 downto 0) := "0000000000";
    signal module_x : std_logic_vector(4 downto 0) := "00000";
    signal module_y : std_logic_vector(4 downto 0) := "00000";
    signal region : std_logic_vector(2 downto 0) := "000";
    signal ven     : std_logic := '1';

begin

    -- Device under test
    dut1 : entity work.optimus
        port map (
            clk     => clk,
            rst_n   => rst_n,
            pixel_x => pixel_x,
            pixel_y => pixel_y,
            module_x => module_x,
            module_y => module_y,
            region => region,
            ven     => ven
        );
        

    -- Clock generation
    clk <= not clk after C_CLK_PERIOD / 2;

    -- Reset
    reset_proc : process
    begin
        rst_n <= '0';
        wait for 10 * C_CLK_PERIOD + C_CLK_PERIOD/3;
        rst_n <= '1';
        wait for 10 * C_CLK_PERIOD + C_CLK_PERIOD/3;
        rst_n <= '0';
        wait for 10 * C_CLK_PERIOD + C_CLK_PERIOD/3;
        rst_n <= '1';
        wait;
    end process;

    -- TODO: checks
end sim;
