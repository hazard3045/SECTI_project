library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

entity tb_reg0_gen is
    generic (
        -- Remplace par le chemin absolu du fichier si Vivado ne le trouve pas
        G_REF_FILE : string := "/users/local/SECTI/part_1_student_2026/src/qr_code_ref_reg0.txt"
    );
end tb_reg0_gen;

architecture Behavioral of tb_reg0_gen is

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

    constant CLK_PERIOD : time    := 40 ns; -- 25 MHz
    constant IMG_SIZE   : integer := 200;   -- 25 modules * 8 pixels
    constant MAX_LOGS   : integer := 20;    -- évite de saturer la console Tcl

    signal clk          : std_logic := '0';
    signal rst_n        : std_logic := '0';
    signal module_x     : std_logic_vector(4 downto 0) := (others => '0');
    signal module_y     : std_logic_vector(4 downto 0) := (others => '0');
    signal n            : std_logic_vector(2 downto 0) := "111";
    signal VGA_R        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_G        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_B        : std_logic_vector(3 downto 0) := (others => '0');

    signal out_module_x : std_logic_vector(4 downto 0);
    signal out_module_y : std_logic_vector(4 downto 0);
    signal out_n        : std_logic_vector(2 downto 0);
    signal out_VGA_R    : std_logic_vector(3 downto 0);
    signal out_VGA_G    : std_logic_vector(3 downto 0);
    signal out_VGA_B    : std_logic_vector(3 downto 0);
    signal reserved     : std_logic;

    signal sim_done     : boolean := false;

begin

    uut : reg0_gen
        port map (
            clk          => clk,
            module_x     => module_x,
            module_y     => module_y,
            rst_n        => rst_n,
            n            => n,
            VGA_R        => VGA_R,
            VGA_G        => VGA_G,
            VGA_B        => VGA_B,
            out_module_x => out_module_x,
            out_module_y => out_module_y,
            out_n        => out_n,
            out_VGA_R    => out_VGA_R,
            out_VGA_G    => out_VGA_G,
            out_VGA_B    => out_VGA_B,
            reserved     => reserved
        );

    -- Horloge 25 MHz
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

    -- Scénario de test + comparaison au fichier de référence
    stim_proc : process
        file ref_file     : text;
        variable status   : file_open_status;
        variable line_buf : line;
        variable row_str  : string(1 to IMG_SIZE);

        variable mx, my      : integer;
        variable exp_rgb     : std_logic_vector(3 downto 0);
        variable exp_res     : std_logic;
        variable error_count : integer := 0;

        procedure log_error(msg : in string) is
        begin
            error_count := error_count + 1;
            if error_count <= MAX_LOGS then
                report msg severity error;
            end if;
        end procedure;
    begin
        -----------------------------------------------------------------------
        -- 1. Test du reset (rst_n = '0')
        -----------------------------------------------------------------------
        wait until falling_edge(clk);
        rst_n    <= '0';
        n        <= "000";
        module_x <= "00000";
        module_y <= "00000";
        VGA_R    <= "1010";
        VGA_G    <= "0101";
        VGA_B    <= "1100";

        wait until rising_edge(clk);
        wait for 1 ns;

        if out_n /= "111" or out_VGA_R /= "0000" or out_VGA_G /= "0000" or
           out_VGA_B /= "0000" or reserved /= '0' then
            log_error("ERREUR reset : sorties non reinitialisees.");
        end if;

        -----------------------------------------------------------------------
        -- 2. Test hors région (n = "111" puis "110") : transparence VGA_R/G/B
        -----------------------------------------------------------------------
        wait until falling_edge(clk);
        rst_n    <= '1';
        n        <= "111";
        module_x <= "00000"; -- coordonnée qui serait noire si n < 6
        module_y <= "00000";
        VGA_R    <= "1010";
        VGA_G    <= "0101";
        VGA_B    <= "1100";

        wait until rising_edge(clk);
        wait for 1 ns;

        if out_VGA_R /= "1010" or out_VGA_G /= "0101" or out_VGA_B /= "1100" or
           reserved /= '0' or out_n /= "111" then
            log_error("ERREUR hors region (n=7) : passthrough VGA ou reserved incorrect.");
        end if;

        -----------------------------------------------------------------------
        -- 3. Comparaison pixel par pixel de la région 0 avec qr_code_ref_reg0.txt
        -----------------------------------------------------------------------
        file_open(status, ref_file, G_REF_FILE, read_mode);
        assert status = open_ok
            report "Impossible d'ouvrir le fichier de reference : " & G_REF_FILE
            severity failure;

        for py in 0 to IMG_SIZE - 1 loop
            assert not endfile(ref_file)
                report "Fin de fichier prematuree a la ligne " & integer'image(py)
                severity failure;

            readline(ref_file, line_buf);
            read(line_buf, row_str);

            my := py / 8;

            for px in 0 to IMG_SIZE - 1 loop
                mx := px / 8;

                -- Couleur attendue d'après le fichier ('0' = noir, '1' = blanc)
                if row_str(px + 1) = '0' then
                    exp_rgb := "0000";
                else
                    exp_rgb := "1111";
                end if;

                -- Zone réservée attendue (3 carrés 8x8 : finder 7x7 + séparateur 1 module)
                if (mx <= 7 and my <= 7) or
                   (mx <= 7 and my >= 17) or
                   (mx >= 17 and my <= 7) then
                    exp_res := '1';
                else
                    exp_res := '0';
                end if;

                -- Application des entrées sur front descendant
                wait until falling_edge(clk);
                rst_n    <= '1';
                n        <= "000"; -- région 0
                module_x <= std_logic_vector(to_unsigned(mx, 5));
                module_y <= std_logic_vector(to_unsigned(my, 5));
                VGA_R    <= "1010"; -- motif distinct pour vérifier qu'il est bien écrasé
                VGA_G    <= "0101";
                VGA_B    <= "1100";

                -- Vérification après le front montant (latence de 1 cycle)
                wait until rising_edge(clk);
                wait for 1 ns;

                if out_VGA_R /= exp_rgb or out_VGA_G /= exp_rgb or out_VGA_B /= exp_rgb then
                    log_error("ERREUR couleur a pixel (" & integer'image(px) & "," & integer'image(py) &
                              ") / module (" & integer'image(mx) & "," & integer'image(my) &
                              ") | ref='" & row_str(px + 1) & "'");
                end if;

                if reserved /= exp_res then
                    log_error("ERREUR reserved a module (" & integer'image(mx) & "," & integer'image(my) &
                              ") | attendu=" & std_logic'image(exp_res) &
                              " obtenu=" & std_logic'image(reserved));
                end if;

                if out_module_x /= module_x or out_module_y /= module_y or out_n /= "000" then
                    log_error("ERREUR pipeline coordonnees/n a pixel (" &
                              integer'image(px) & "," & integer'image(py) & ")");
                end if;
            end loop;
        end loop;

        file_close(ref_file);

        -----------------------------------------------------------------------
        -- Bilan dans la console Tcl
        -----------------------------------------------------------------------
        if error_count = 0 then
            report "SIMULATION REUSSIE : les 40 000 pixels correspondent a qr_code_ref_reg0.txt (0 erreur)."
                severity note;
        else
            report "SIMULATION TERMINEE AVEC " & integer'image(error_count) & " ERREUR(S)."
                severity warning;
        end if;

        sim_done <= true;
        wait;
    end process;

end Behavioral;