library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-------------------------------------------------------------------------------
-- VGA timing, 640x480 at 60 Hz (timing values: see the project description)
--
-- All signals are synchronous to clk (25 MHz pixel clock).
-------------------------------------------------------------------------------
entity vga_timing is
    Port (
        clk     : in  STD_LOGIC;                     -- pixel clock (25 MHz)
        rst_n   : in  STD_LOGIC;                     -- reset, active low (from proc_sys_reset)
        hsync   : out STD_LOGIC;                     -- horizontal sync pulse to the monitor
        vsync   : out STD_LOGIC;                     -- vertical sync pulse to the monitor
        pixel_x : out STD_LOGIC_VECTOR(9 downto 0);  -- column of the current pixel
        pixel_y : out STD_LOGIC_VECTOR(9 downto 0);  -- line of the current pixel
        ven     : out std_logic                      -- video enable: '1' while the current pixel is in the visible area
    );
end vga_timing;

architecture Behavioral of vga_timing is


begin


end Behavioral;
