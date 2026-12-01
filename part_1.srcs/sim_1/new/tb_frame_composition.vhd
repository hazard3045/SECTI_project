library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-------------------------------------------------------------------------------
-- Testbench for tb_frame_composition
-------------------------------------------------------------------------------
entity tb_frame_composition is
end tb_frame_composition;

architecture sim of tb_frame_composition is

    constant C_CLK_PERIOD : time := 40 ns;  -- 25 MHz pixel clock

    signal clk     : std_logic := '0';
    signal rst_n   : std_logic := '0';
    signal pixel_x : std_logic_vector(9 downto 0) := "0000000000";
    signal pixel_y : std_logic_vector(9 downto 0) := "0000000000";
    signal ven     : std_logic := '1';
    signal VGA_R   : std_logic_vector(3 downto 0);  -- red   (4 bits per channel on the ZedBoard)
    signal VGA_G   : std_logic_vector(3 downto 0);  -- green
    signal VGA_B   : std_logic_vector(3 downto 0);
    signal hsync   : std_logic;
    signal vsync   : std_logic;

begin

    -- Device under test
    dut1 : entity work.vga_timing
        port map (
            clk     => clk,
            rst_n   => rst_n,
            hsync   => hsync,
            vsync   => vsync,
            pixel_x => pixel_x,
            pixel_y => pixel_y,
            ven     => ven
        );
        
    dut2 : entity work.frame_composition
        generic map (
            -- Header memory initialization file. create_project.tcl sets this
            -- generic to the absolute path of src/SEH_QR_Code_Demo.txt, so that
            -- synthesis and simulation find the file. If you move the project,
            -- update the parameter of the block design cell (or set it in your
            -- testbench when you simulate this module on its own).
            nb_lines => 640,
            nb_col  => 480,
            G_HEADER_FILE => "/users/local/SECTI/part_1_student_2026/src/SEH_QR_Code_Demo.txt"
        )
        port map (
            clk       => clk,
            rst_n     => rst_n,
            pixel_x   => pixel_x,
            pixel_y   => pixel_y,
            ven       => ven,
            VGA_R     => VGA_R,
            VGA_G     => VGA_G,
            VGA_B     => VGA_B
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
