library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-------------------------------------------------------------------------------
-- VGA timing, 640x480 at 60 Hz (timing values: see the project description)
--
-- All signals are synchronous to clk (25 MHz pixel clock).
-------------------------------------------------------------------------------
entity vga_timing is
    generic (
        h_size : integer := 800;
        h_active : integer := 640;
        h_f_porch : integer := 660;
        h_syncpulse : integer := 756;
        
        v_size : integer := 525;
        v_active : integer := 480;
        v_f_porch : integer := 494;
        v_syncpulse : integer := 495
    );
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

    signal hcounter : integer range 0 to h_size := 0;
    signal vcounter : integer range 0 to v_size := 0;


begin
    increase_counters: process(clk) 
    begin
        if (rising_edge(clk)) then
            if (rst_n = '0') then 
                hcounter <= 0;
                vcounter <= 0;
            else
                if (hcounter = h_size-1) then
                    hcounter <= 0;
                    if (vcounter = v_size-1) then
                        vcounter <= 0;
                    else
                        vcounter <= vcounter + 1;
                    end if;
                else
                    hcounter <= hcounter + 1;
                end if;
            end if;
 
        end if;
    end process;
    
    

    
    ven <= '1' when (hcounter < h_active and vcounter < v_active and rst_n='1') else '0';
    hsync <= '1' when (hcounter < h_f_porch or hcounter >= h_syncpulse  ) else '0';
    vsync <= '1' when (vcounter < v_f_porch  or vcounter >= v_syncpulse  ) else '0';
    pixel_x <= std_logic_vector(to_unsigned(hcounter,10));
    pixel_y <= std_logic_vector(to_unsigned(vcounter,10));

end Behavioral;
