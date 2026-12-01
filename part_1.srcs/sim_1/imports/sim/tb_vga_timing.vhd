library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-------------------------------------------------------------------------------
-- Testbench skeleton for vga_timing
--
-- Provides the clock and the reset only. Add the checks you need
-- (see Annex "Testing" of the project description).
-- Note: one frame takes 800 x 525 clock cycles, i.e. about 16.8 ms.
-------------------------------------------------------------------------------
entity tb_vga_timing is
end tb_vga_timing;

architecture sim of tb_vga_timing is

    constant C_CLK_PERIOD : time := 40 ns;  -- 25 MHz pixel clock

    signal clk     : std_logic := '0';
    signal rst_n   : std_logic := '0';
    signal hsync   : std_logic;
    signal vsync   : std_logic;
    signal pixel_x : std_logic_vector(9 downto 0);
    signal pixel_y : std_logic_vector(9 downto 0);
    signal ven     : std_logic;

begin

    -- Device under test
    dut : entity work.vga_timing
        port map (
            clk     => clk,
            rst_n   => rst_n,
            hsync   => hsync,
            vsync   => vsync,
            pixel_x => pixel_x,
            pixel_y => pixel_y,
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
