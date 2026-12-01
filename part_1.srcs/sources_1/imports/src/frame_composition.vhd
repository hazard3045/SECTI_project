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
        nb_lines : integer := 640;
        nb_col : integer := 480;
        G_HEADER_FILE : string := "/users/local/SECTI/part_1_student_2026/src/SEH_QR_Code_Demo.txt"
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
    
    -- temp signal to detect changes in pixel displayed
    signal pixel_temp : std_logic_vector(9 downto 0);

    -- Header memory interface
    signal header_en   : std_logic := '1';
    signal header_addr : std_logic_vector(15 downto 0) := "0000000000000000";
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
    
    
    process(clk)
        variable addr_count : integer range 0 to nb_lines*nb_col := 0;
    begin
            if (rising_edge(clk)) then
                if rst_n = '0' then
                    addr_count  := 1;
                    pixel_temp  <= (others => '0');
                    header_addr <= (others => '0');
                else
                    if pixel_x = "0000000000" and pixel_y = "0000000000" then
                        addr_count := 1;
                        pixel_temp <= pixel_x;
                    elsif pixel_temp /= pixel_x and ven = '1' then
                        if addr_count < 38399 then
                            addr_count := addr_count + 1;
                        elsif addr_count = 38399 then
                            addr_count := 0;
                        end if;
                        pixel_temp <= pixel_x;
                    end if;
                    header_addr <= std_logic_vector(to_unsigned(addr_count,16));
                    header_en <= ven;
                end if;
            end if;
    end process;
    

    --pixel_y < "0000111100" 
    
   
    process(ven, pixel_x, pixel_y, header_dout) -- ou process(all) en VHDL-2008
        begin
            -- Valeurs par défaut : indispensables pour ne pas inférer de latch
            VGA_R <= (others => '0');
            VGA_G <= (others => '0');
            VGA_B <= (others => '0');
        
            if ven = '1' then
                if to_integer(unsigned(pixel_y)) < 60 then
                    -- Cas 1 : bandeau header depuis la ROM
                    VGA_R <= header_dout(23 downto 20);
                    VGA_G <= header_dout(15 downto 12);
                    VGA_B <= header_dout(7 downto 4);
                elsif (to_integer(unsigned(pixel_y)) >= 60 and to_integer(unsigned(pixel_y)) < 260 and to_integer(unsigned(pixel_x)) >= 10  and  to_integer(unsigned(pixel_x)) < 210 ) then 
                    VGA_R <= (others => '1');
                    VGA_G <= (others => '0');
                    VGA_B <= (others => '0');
                elsif (to_integer(unsigned(pixel_y)) >= 60 and to_integer(unsigned(pixel_y)) < 260 and to_integer(unsigned(pixel_x)) >= 220  and  to_integer(unsigned(pixel_x)) < 420 ) then 
                    VGA_R <= (others => '0');
                    VGA_G <= (others => '1');
                    VGA_B <= (others => '0');
                elsif (to_integer(unsigned(pixel_y)) >= 60 and to_integer(unsigned(pixel_y)) < 260 and to_integer(unsigned(pixel_x)) >= 430  and  to_integer(unsigned(pixel_x)) < 630 ) then 
                    VGA_R <= (others => '0');
                    VGA_G <= (others => '0');
                    VGA_B <= (others => '1');
                elsif (to_integer(unsigned(pixel_y)) >= 270 and to_integer(unsigned(pixel_y)) < 470 and to_integer(unsigned(pixel_x)) >= 10  and  to_integer(unsigned(pixel_x)) < 210 ) then 
                    VGA_R <= (others => '1');
                    VGA_G <= (others => '1');
                    VGA_B <= (others => '0');
                elsif (to_integer(unsigned(pixel_y)) >= 270 and to_integer(unsigned(pixel_y)) < 470 and to_integer(unsigned(pixel_x)) >= 220  and  to_integer(unsigned(pixel_x)) < 420 ) then 
                    VGA_R <= (others => '0');
                    VGA_G <= (others => '1');
                    VGA_B <= (others => '1');
                elsif (to_integer(unsigned(pixel_y)) >= 270 and to_integer(unsigned(pixel_y)) < 470 and to_integer(unsigned(pixel_x)) >= 430  and  to_integer(unsigned(pixel_x)) < 630 ) then 
                    VGA_R <= (others => '1');
                    VGA_G <= (others => '0');
                    VGA_B <= (others => '1');
                else
                    -- Fond par défaut dans la zone visible (blanc)
                    VGA_R <= (others => '1');
                    VGA_G <= (others => '1');
                    VGA_B <= (others => '1');
                end if;
            end if;
    end process;
    
    
--    VGA_R <= header_dout(23 downto 20) when (to_integer(unsigned(pixel_y)) < 60 and ven ='1') else (others => '1');
--    VGA_G <= header_dout(15 downto 12) when (to_integer(unsigned(pixel_y)) < 60 and ven ='1' ) else (others => '1');
--    VGA_B <= header_dout(7 downto 4) when (to_integer(unsigned(pixel_y)) < 60 and ven ='1' ) else (others => '1');

    -- TODO: drive header_en and header_addr, and compose VGA_R, VGA_G and VGA_B.
    -- The placeholder below keeps the screen black.
--    VGA_R <= (others => '1') when ( (unsigned(pixel_x) < 640 and unsigned(pixel_y) < 480) and ven = '1') else (others => '0');
--    VGA_G <= (others => '0') when ((unsigned(pixel_x) < 640 and unsigned(pixel_y) < 480) and ven = '1') else (others => '0');
--    VGA_B <= (others => '0') when ((unsigned(pixel_x) < 640 and unsigned(pixel_y) < 480) and ven = '1') else (others => '0');
    
--    VGA_R <= (others => '1') when (ven = '1') else (others => '0');
--    VGA_G <= (others => '0') when (ven = '1') else (others => '0');
--    VGA_B <= (others => '0') when (ven = '1') else (others => '0');

end Behavioral;
