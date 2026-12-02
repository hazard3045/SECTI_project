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
    
    signal pixel_y_change : std_logic_vector(9 downto 0);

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
        
        assert pixel_x = "0000000000"
        report "Error : Reset_n = 0 but pixel_x != 0";
               
        assert pixel_y = "0000000000"
        report "Error : Reset_n = 0 but pixel_y != 0";
               
        assert ven = '0'
        report "Error : Reset_n = 0 but ven != 0";
        
        rst_n <= '1';
        wait for 10 * C_CLK_PERIOD + C_CLK_PERIOD/3;
        rst_n <= '0';
        wait for 10 * C_CLK_PERIOD + C_CLK_PERIOD/3;
        
        assert pixel_x = "0000000000"
        report "Error : Reset_n = 0 but pixel_x != 0";
               
        assert pixel_y = "0000000000"
        report "Error : Reset_n = 0 but pixel_y != 0";
               
        assert ven = '0'
        report "Error : Reset_n = 0 but ven != 0";
        
        rst_n <= '1';
        wait;
    end process;
    
    -- TODO: checks
    check_proc: process(rst_n, pixel_x, pixel_y, ven, vsync, hsync)
    begin
            if(rst_n = '1') then 
                if(660 <= unsigned(pixel_x) and unsigned(pixel_x) < 756) then
                    assert hsync = '0'
                    report "Error : 660<=pixel_x<756 but hsync != 0";
                else
                    assert hsync = '1'
                    report "Error : pixel_x<660 or 756<=pixel_x but hsync != 0";
                end if;
                
                if(494 <= unsigned(pixel_y) and unsigned(pixel_y) < 495) then
                    assert vsync = '0'
                    report "Error : 494<=pixel_y<495 but vsync != 0";
                else
                    assert vsync = '1'
                    report "Error : pixel_x<494 or 495<=pixel_x but vsync != 0";
                end if;   
                
                if(pixel_y /= pixel_y_change) then
                    --report "On entre";
                                    
                    assert pixel_x = "0000000000"
                    report "Error : pixel_y change but pixel_x isn't 0";
                    
                    pixel_y_change <= pixel_y;
                end if;
        end if;
        
        assert unsigned(pixel_x) < 800 or unsigned(pixel_x) < 0
        report "Error : pixel_x is out of bound";
        
        assert unsigned(pixel_y) < 640 or unsigned(pixel_y) < 0
        report "Error : pixel_y is out of bound";
        
    end process;
    
end sim;
