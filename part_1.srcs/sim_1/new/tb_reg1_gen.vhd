library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

entity tb_reg0_reg1 is
    generic (
        -- Remplace par le chemin absolu du fichier si Vivado ne le trouve pas
        G_REF_FILE : string := "/users/local/SECTI/part_1_student_2026/src/qr_code_ref_reg1.txt"
    );
end tb_reg0_reg1;

architecture Behavioral of tb_reg0_reg1 is

    component reg0_gen is
        Port (
            clk          : in  STD_LOGIC;
            module_x     : in  STD_LOGIC_VECTOR (4 downto 0);
            module_y     : in  STD_LOGIC_VECTOR (4 downto 0);
            rst_n        : in  STD_LOGIC;
            n            : in  STD_LOGIC_VECTOR (2 downto 0);
            VGA_R        : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_G        : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_B        : in  STD_LOGIC_VECTOR (3 downto 0);
            out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
            out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
            out_n        : out STD_LOGIC_VECTOR (2 downto 0);
            out_VGA_R    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B    : out STD_LOGIC_VECTOR (3 downto 0);
            reserved     : out STD_LOGIC
        );
    end component;

    component reg1_gen is
        Port (
            clk          : in  STD_LOGIC;
            rst_n        : in  STD_LOGIC;
            module_x     : in  STD_LOGIC_VECTOR (4 downto 0);
            module_y     : in  STD_LOGIC_VECTOR (4 downto 0);
            n            : in  STD_LOGIC_VECTOR (2 downto 0);
            VGA_R        : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_G        : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_B        : in  STD_LOGIC_VECTOR (3 downto 0);
            reserved     : in  STD_LOGIC;
            out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
            out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
            out_n        : out STD_LOGIC_VECTOR (2 downto 0);
            out_VGA_R    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B    : out STD_LOGIC_VECTOR (3 downto 0);
            out_reserved : out STD_LOGIC
        );
    end component;

    constant CLK_PERIOD : time    := 40 ns; -- 25 MHz
    constant IMG_SIZE   : integer := 200;   -- 25 modules * 8 pixels
    constant MAX_LOGS   : integer := 25;

    -- Entrées de reg0_gen
    signal clk          : std_logic := '0';
    signal rst_n        : std_logic := '0';
    signal module_x     : std_logic_vector(4 downto 0) := (others => '0');
    signal module_y     : std_logic_vector(4 downto 0) := (others => '0');
    signal n            : std_logic_vector(2 downto 0) := "111";
    signal VGA_R        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_G        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_B        : std_logic_vector(3 downto 0) := (others => '0');

    -- Signaux intermédiaires reg0_gen -> reg1_gen (étage +1 cycle)
    signal r0_mod_x     : std_logic_vector(4 downto 0);
    signal r0_mod_y     : std_logic_vector(4 downto 0);
    signal r0_n         : std_logic_vector(2 downto 0);
    signal r0_VGA_R     : std_logic_vector(3 downto 0);
    signal r0_VGA_G     : std_logic_vector(3 downto 0);
    signal r0_VGA_B     : std_logic_vector(3 downto 0);
    signal r0_reserved  : std_logic;

    -- Sorties finales de reg1_gen (étage +2 cycles)
    signal out_module_x : std_logic_vector(4 downto 0);
    signal out_module_y : std_logic_vector(4 downto 0);
    signal out_n        : std_logic_vector(2 downto 0);
    signal out_VGA_R    : std_logic_vector(3 downto 0);
    signal out_VGA_G    : std_logic_vector(3 downto 0);
    signal out_VGA_B    : std_logic_vector(3 downto 0);
    signal out_reserved : std_logic;

    -- Pipeline de référence (+2 cycles) pour la vérification au fil de l'eau
    signal in_valid     : std_logic := '0';
    signal cur_px       : integer range 0 to IMG_SIZE - 1 := 0;
    signal cur_py       : integer range 0 to IMG_SIZE - 1 := 0;

    signal valid_d1     : std_logic := '0';
    signal valid_d2     : std_logic := '0';
    signal px_d1, py_d1 : integer range 0 to IMG_SIZE - 1 := 0;
    signal px_d2, py_d2 : integer range 0 to IMG_SIZE - 1 := 0;

    signal base_errors  : integer := 0;
    signal stim_done    : boolean := false;
    signal sim_done     : boolean := false;

begin

    ---------------------------------------------------------------------------
    -- Chaîne sous test : reg0_gen -> reg1_gen
    ---------------------------------------------------------------------------
    u_reg0 : reg0_gen
        port map (
            clk          => clk,
            module_x     => module_x,
            module_y     => module_y,
            rst_n        => rst_n,
            n            => n,
            VGA_R        => VGA_R,
            VGA_G        => VGA_G,
            VGA_B        => VGA_B,
            out_module_x => r0_mod_x,
            out_module_y => r0_mod_y,
            out_n        => r0_n,
            out_VGA_R    => r0_VGA_R,
            out_VGA_G    => r0_VGA_G,
            out_VGA_B    => r0_VGA_B,
            reserved     => r0_reserved
        );

    u_reg1 : reg1_gen
        port map (
            clk          => clk,
            rst_n        => rst_n,
            module_x     => r0_mod_x,
            module_y     => r0_mod_y,
            n            => r0_n,
            VGA_R        => r0_VGA_R,
            VGA_G        => r0_VGA_G,
            VGA_B        => r0_VGA_B,
            reserved     => r0_reserved,
            out_module_x => out_module_x,
            out_module_y => out_module_y,
            out_n        => out_n,
            out_VGA_R    => out_VGA_R,
            out_VGA_G    => out_VGA_G,
            out_VGA_B    => out_VGA_B,
            out_reserved => out_reserved
        );

    ---------------------------------------------------------------------------
    -- Horloge 25 MHz
    ---------------------------------------------------------------------------
    clk_proc : process
    begin
        while not sim_done loop
            clk <= '0';
            wait for CLK_PERIOD / 2;
            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    ---------------------------------------------------------------------------
    -- Ligne à retard de 2 cycles alignée avec les sorties de reg1_gen
    ---------------------------------------------------------------------------
    pipe_proc : process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                valid_d1 <= '0';
                valid_d2 <= '0';
                px_d1    <= 0;
                py_d1    <= 0;
                px_d2    <= 0;
                py_d2    <= 0;
            else
                valid_d1 <= in_valid;
                px_d1    <= cur_px;
                py_d1    <= cur_py;

                valid_d2 <= valid_d1;
                px_d2    <= px_d1;
                py_d2    <= py_d1;
            end if;
        end if;
    end process;

    ---------------------------------------------------------------------------
    -- Stimuli : tests unitaires de la chaîne + balayage complet 200x200
    ---------------------------------------------------------------------------
    stim_proc : process
        variable err : integer := 0;
    begin
        -- 1. Test du reset (rst_n = '0')
        wait until falling_edge(clk);
        rst_n    <= '0';
        in_valid <= '0';
        n        <= "001";
        module_x <= "00000";
        module_y <= "00000";
        VGA_R    <= "1010";
        VGA_G    <= "0101";
        VGA_B    <= "1100";

        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;

        if out_n /= "111" or out_VGA_R /= "0000" or out_VGA_G /= "0000" or
           out_VGA_B /= "0000" or out_reserved /= '0' then
            report "ERREUR reset : sorties de reg1_gen non reinitialisees." severity error;
            err := err + 1;
        end if;

        -- 2. Test hors région (n = "111") : transparence VGA sur 2 cycles
        wait until falling_edge(clk);
        rst_n    <= '1';
        n        <= "111";
        module_x <= "00000";
        module_y <= "00000";
        VGA_R    <= "1010";
        VGA_G    <= "0101";
        VGA_B    <= "1100";

        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;

        if out_n /= "111" or out_VGA_R /= "1010" or out_VGA_G /= "0101" or
           out_VGA_B /= "1100" or out_reserved /= '0' then
            report "ERREUR hors region (n=7) : passthrough VGA ou out_reserved incorrect." severity error;
            err := err + 1;
        end if;

        -- 3. Test région 0 (n = "000") : reg1_gen ne doit pas modifier la région 0
        -- 3a. Module (0, 0) : finder pattern noir + reserved = '1' préservé
        wait until falling_edge(clk);
        n        <= "000";
        module_x <= std_logic_vector(to_unsigned(0, 5));
        module_y <= std_logic_vector(to_unsigned(0, 5));
        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;

        if out_VGA_R /= "0000" or out_VGA_G /= "0000" or out_VGA_B /= "0000" or out_reserved /= '1' then
            report "ERREUR region 0 (0,0) : couleur ou propagation de reserved cassee par reg1_gen."
                severity error;
            err := err + 1;
        end if;

        -- 3b. Module (19, 19) : doit rester blanc en région 0
        wait until falling_edge(clk);
        n        <= "000";
        module_x <= std_logic_vector(to_unsigned(19, 5));
        module_y <= std_logic_vector(to_unsigned(19, 5));
        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;

        if out_VGA_R /= "1111" or out_VGA_G /= "1111" or out_VGA_B /= "1111" then
            report "ERREUR region 0 (19,19) : reg1_gen a ecrase la region 0." severity error;
            err := err + 1;
        end if;

        base_errors <= err;

        -- 4. Balayage complet 200x200 en région 1 (n = "001"), 1 pixel par cycle
        for py in 0 to IMG_SIZE - 1 loop
            for px in 0 to IMG_SIZE - 1 loop
                wait until falling_edge(clk);
                rst_n    <= '1';
                in_valid <= '1';
                n        <= "001";
                cur_px   <= px;
                cur_py   <= py;
                module_x <= std_logic_vector(to_unsigned(px / 8, 5));
                module_y <= std_logic_vector(to_unsigned(py / 8, 5));
                VGA_R    <= "1010";
                VGA_G    <= "0101";
                VGA_B    <= "1100";
            end loop;
        end loop;

        -- Vidage des 2 étages de pipeline
        wait until falling_edge(clk);
        in_valid <= '0';
        for i in 1 to 3 loop
            wait until rising_edge(clk);
        end loop;

        stim_done <= true;
        wait;
    end process;

    ---------------------------------------------------------------------------
    -- Vérification des 40 000 pixels contre qr_code_ref_reg1.txt
    ---------------------------------------------------------------------------
    check_proc : process
        type ref_img_t is array (0 to IMG_SIZE - 1) of string(1 to IMG_SIZE);
        variable ref_img     : ref_img_t;

        file ref_file        : text;
        variable status      : file_open_status;
        variable line_buf    : line;

        variable mx, my      : integer;
        variable exp_rgb     : std_logic_vector(3 downto 0);
        variable checked_px  : integer := 0;
        variable error_count : integer := 0;

        procedure log_error(msg : in string) is
        begin
            error_count := error_count + 1;
            if error_count <= MAX_LOGS then
                report msg severity error;
            end if;
        end procedure;
    begin
        -- Chargement de la référence 200x200
        file_open(status, ref_file, G_REF_FILE, read_mode);
        assert status = open_ok
            report "Impossible d'ouvrir le fichier de reference : " & G_REF_FILE
            severity failure;

        for row in 0 to IMG_SIZE - 1 loop
            assert not endfile(ref_file)
                report "Fin de fichier prematuree a la ligne " & integer'image(row)
                severity failure;
            readline(ref_file, line_buf);
            read(line_buf, ref_img(row));
        end loop;
        file_close(ref_file);

        -- Comparaison pixel par pixel
        while not stim_done loop
            wait until rising_edge(clk);
            wait for 1 ns;

            if valid_d2 = '1' then
                checked_px := checked_px + 1;
                mx := px_d2 / 8;
                my := py_d2 / 8;

                if ref_img(py_d2)(px_d2 + 1) = '0' then
                    exp_rgb := "0000";
                else
                    exp_rgb := "1111";
                end if;

                if out_VGA_R /= exp_rgb or out_VGA_G /= exp_rgb or out_VGA_B /= exp_rgb then
                    log_error("ERREUR couleur a pixel (" & integer'image(px_d2) & "," &
                              integer'image(py_d2) & ") / module (" & integer'image(mx) & "," &
                              integer'image(my) & ") | ref='" & ref_img(py_d2)(px_d2 + 1) & "'");
                end if;

                if out_n /= "001" or
                   to_integer(unsigned(out_module_x)) /= mx or
                   to_integer(unsigned(out_module_y)) /= my then
                    log_error("ERREUR pipeline (n/module_x/module_y) a module (" &
                              integer'image(mx) & "," & integer'image(my) & ")");
                end if;

                -- Vérifie que reg1_gen préserve reserved = '1' sur les finder patterns de reg0_gen
                if ((mx <= 7 and my <= 7) or
                    (mx <= 7 and my >= 17) or
                    (mx >= 17 and my <= 7)) and out_reserved /= '1' then
                    log_error("ERREUR out_reserved='0' sur finder pattern a module (" &
                              integer'image(mx) & "," & integer'image(my) & ")");
                end if;
            end if;
        end loop;

        if checked_px /= IMG_SIZE * IMG_SIZE then
            log_error("Nombre de pixels verifies incorrect : " & integer'image(checked_px));
        end if;

        if error_count + base_errors = 0 then
            report "SIMULATION REUSSIE : reg0_gen -> reg1_gen valide sur les 40 000 pixels (0 erreur)."
                severity note;
        else
            report "SIMULATION TERMINEE AVEC " & integer'image(error_count + base_errors) &
                   " ERREUR(S)."
                severity warning;
        end if;

        sim_done <= true;
        wait;
    end process;

end Behavioral;