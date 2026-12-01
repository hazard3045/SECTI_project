library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.all;

-------------------------------------------------------------------------------
-- Frame composition
--
-- Generates the colour of the pixel at position (pixel_x, pixel_y).
-- All signals are synchronous to clk (25 MHz pixel clock).
-------------------------------------------------------------------------------
entity frame_composition is
    generic (
        -- Header memory initialization file. create_project.tcl sets this
        -- generic to the absolute path of src/SEH_QR_Code_Demo.txt, so that
        -- synthesis and simulation find the file. If you move the project,
        -- update the parameter of the block design cell (or set it in your
        -- testbench when you simulate this module on its own).
        G_HEADER_FILE : string := "SEH_QR_Code_Demo.txt"
    );
    port ( clk     : in  std_logic;                     -- pixel clock (25 MHz)
           rst_n   : in  std_logic;                     -- reset, active low (from proc_sys_reset)
           pixel_x : in  std_logic_vector(9 downto 0);  -- column of the current pixel (from vga_timing)
           pixel_y : in  std_logic_vector(9 downto 0);  -- line of the current pixel (from vga_timing)
           ven     : in  std_logic;                     -- video enable: '1' while (pixel_x, pixel_y) is in the visible area
           VGA_R   : out std_logic_vector(3 downto 0);  -- red   (4 bits per channel on the ZedBoard)
           VGA_G   : out std_logic_vector(3 downto 0);  -- green
           VGA_B   : out std_logic_vector(3 downto 0)   -- blue
    );
end frame_composition;

architecture Behavioral of frame_composition is

    -- Component Declaration
    component SinglePortROMFileInitGeneric is
     generic (
              G_MemoryWidth  : Integer;
              G_MemoryDepth  : Integer;
              G_AddressWidth : Integer;
              G_InitFileName : String
              );
    port (
            I_clk   : In  std_logic;
            I_en    : In  std_logic;
            I_addr  : In  std_logic_vector(G_AddressWidth - 1 Downto 0);
            O_dout  : Out std_logic_vector(G_MemoryWidth - 1 Downto 0)
          );
    end component;

    -- Header memory interface
    signal header_en   : std_logic;
    signal header_addr : std_logic_vector(15 downto 0);
    signal header_dout : std_logic_vector(23 downto 0);  -- 24-bit RGB, red in the most significant byte

begin

    -- Header ROM Instantiation
    img_rom : SinglePortROMFileInitGeneric
    generic map (G_MemoryWidth => 24, G_MemoryDepth => 40960, G_AddressWidth => 16, G_InitFileName => G_HEADER_FILE)
    port map (
        I_clk  => clk,
        I_en   => header_en,
        I_addr => header_addr,
        O_dout => header_dout
    );

    -- TODO: drive header_en and header_addr, and compose VGA_R, VGA_G and VGA_B.
    -- The placeholder below keeps the screen black.
    VGA_R <= (others => '0');
    VGA_G <= (others => '0');
    VGA_B <= (others => '0');

end Behavioral;
