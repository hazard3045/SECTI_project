library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

entity tb_reg_chain is
    generic (
        -- Dernier module à inclure dans la chaîne :
        --   1 -> reg0 -> reg1              (latence 2 cycles)
        --   2 -> reg0 -> ... -> reg2       (latence 3 cycles)
        --   3 -> reg0 -> ... -> reg3       (latence 4 cycles)
        --   4 -> reg0 -> ... -> reg4       (latence 5 cycles)
        --   5 -> reg0 -> ... -> reg5       (latence 6 cycles avec reg5_gen corrigé à 1 cycle)
        G_LAST_REG      : integer range 1 to 5 := 5;

        -- true  : vérifie toutes les régions de 0 à G_LAST_REG
        -- false : vérifie uniquement la région G_LAST_REG
        G_TEST_ALL_REGS : boolean := true;

        mask            : integer range 0 to 7 := 5
    );
end tb_reg_chain;

architecture Behavioral of tb_reg_chain is

    constant G_REF_PREFIX : string := "/users/local/SECTI/part_1_student_2026/tests/qr_code_" & integer'image(mask) & "_reg";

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

    component reg2_gen is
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

    component reg3_gen is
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
            mask_id      : in  STD_LOGIC_VECTOR (2 downto 0);
            out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
            out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
            out_n        : out STD_LOGIC_VECTOR (2 downto 0);
            out_VGA_R    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B    : out STD_LOGIC_VECTOR (3 downto 0);
            out_reserved : out STD_LOGIC
        );
    end component;

    component reg4_gen is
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
            mask_id      : in  STD_LOGIC_VECTOR (2 downto 0);
            out_module_x : out STD_LOGIC_VECTOR (4 downto 0);
            out_module_y : out STD_LOGIC_VECTOR (4 downto 0);
            out_n        : out STD_LOGIC_VECTOR (2 downto 0);
            out_VGA_R    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G    : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B    : out STD_LOGIC_VECTOR (3 downto 0);
            out_reserved : out STD_LOGIC
        );
    end component;

    component reg5_gen is
        Port (
            clk       : in  STD_LOGIC;
            rst_n     : in  STD_LOGIC;
            module_x  : in  STD_LOGIC_VECTOR (4 downto 0);
            module_y  : in  STD_LOGIC_VECTOR (4 downto 0);
            n         : in  STD_LOGIC_VECTOR (2 downto 0);
            VGA_R     : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_G     : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_B     : in  STD_LOGIC_VECTOR (3 downto 0);
            reserved  : in  STD_LOGIC;
            data      : in  STD_LOGIC;
            ready     : in  STD_LOGIC;
            out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0);
            addrx     : out STD_LOGIC_VECTOR (4 downto 0);
            addry     : out STD_LOGIC_VECTOR (4 downto 0)
        );
    end component;

    constant CLK_PERIOD       : time    := 40 ns; -- 25 MHz
    constant IMG_SIZE         : integer := 200;   -- 25 modules * 8 pixels
    constant LATENCY          : integer := G_LAST_REG + 1;
    constant MAX_LOGS_PER_REG : integer := 15;

    type mod_arr_t       is array (0 to 5) of std_logic_vector(4 downto 0);
    type n_arr_t         is array (0 to 5) of std_logic_vector(2 downto 0);
    type vga_arr_t       is array (0 to 5) of std_logic_vector(3 downto 0);
    type int_pipe_t      is array (1 to LATENCY) of integer range 0 to IMG_SIZE - 1;
    type reg_pipe_t      is array (1 to LATENCY) of integer range 0 to 5;
    type t_matrice_25x25 is array (0 to 24) of std_logic_vector(24 downto 0);

    -- Matrice de données simulée pour reg5 (remplacer par les 25 lignes de votre QR code)
    constant DATA_MAT : t_matrice_25x25 := (others => (others => '0'));

    -- Entrées de la chaîne (reg0_gen)
    signal clk          : std_logic := '0';
    signal rst_n        : std_logic := '0';
    signal module_x     : std_logic_vector(4 downto 0) := (others => '0');
    signal module_y     : std_logic_vector(4 downto 0) := (others => '0');
    signal n            : std_logic_vector(2 downto 0) := "111";
    signal VGA_R        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_G        : std_logic_vector(3 downto 0) := (others => '0');
    signal VGA_B        : std_logic_vector(3 downto 0) := (others => '0');

    -- Signaux fournis par data_processing_0 sur le schéma
    signal s_mask_id    : std_logic_vector(2 downto 0) := std_logic_vector(to_unsigned(mask, 3));
    signal s_ready      : std_logic := '1'; -- actif à 1
    signal s_data       : std_logic := '0';
    signal s_addrx      : std_logic_vector(4 downto 0) := (others => '0');
    signal s_addry      : std_logic_vector(4 downto 0) := (others => '0');

    -- Signaux inter-étages (indice k = sortie de regk_gen)
    signal s_mod_x      : mod_arr_t := (others => (others => '0'));
    signal s_mod_y      : mod_arr_t := (others => (others => '0'));
    signal s_n          : n_arr_t   := (others => "111");
    signal s_VGA_R      : vga_arr_t := (others => (others => '0'));
    signal s_VGA_G      : vga_arr_t := (others => (others => '0'));
    signal s_VGA_B      : vga_arr_t := (others => (others => '0'));
    signal s_reserved   : std_logic_vector(0 to 5) := (others => '0');

    -- Sorties finales de l'étage G_LAST_REG
    signal out_module_x : std_logic_vector(4 downto 0);
    signal out_module_y : std_logic_vector(4 downto 0);
    signal out_n        : std_logic_vector(2 downto 0);
    signal out_VGA_R    : std_logic_vector(3 downto 0);
    signal out_VGA_G    : std_logic_vector(3 downto 0);
    signal out_VGA_B    : std_logic_vector(3 downto 0);
    signal out_reserved : std_logic;

    -- Ligne à retard de référence (LATENCY cycles)
    signal in_valid     : std_logic := '0';
    signal cur_px       : integer range 0 to IMG_SIZE - 1 := 0;
    signal cur_py       : integer range 0 to IMG_SIZE - 1 := 0;
    signal cur_reg      : integer range 0 to 5 := 0;

    signal valid_pipe   : std_logic_vector(1 to LATENCY) := (others => '0');
    signal px_pipe      : int_pipe_t := (others => 0);
    signal py_pipe      : int_pipe_t := (others => 0);
    signal reg_pipe     : reg_pipe_t := (others => 0);

    signal base_errors  : integer := 0;
    signal stim_done    : boolean := false;
    signal sim_done     : boolean := false;

begin

    -- Lecture simulée de la matrice de données (émule data_processing_0)
    s_data <= DATA_MAT(to_integer(unsigned(s_addry)))(24 - to_integer(unsigned(s_addrx)))
              when (unsigned(s_addrx) <= 24 and unsigned(s_addry) <= 24) else '0';

    ---------------------------------------------------------------------------
    -- Instanciation en chaîne : reg0_gen -> ... -> reg<G_LAST_REG>_gen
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
            out_module_x => s_mod_x(0),
            out_module_y => s_mod_y(0),
            out_n        => s_n(0),
            out_VGA_R    => s_VGA_R(0),
            out_VGA_G    => s_VGA_G(0),
            out_VGA_B    => s_VGA_B(0),
            reserved     => s_reserved(0)
        );

    gen_reg1 : if G_LAST_REG >= 1 generate
        u_reg1 : reg1_gen
            port map (
                clk          => clk,
                rst_n        => rst_n,
                module_x     => s_mod_x(0),
                module_y     => s_mod_y(0),
                n            => s_n(0),
                VGA_R        => s_VGA_R(0),
                VGA_G        => s_VGA_G(0),
                VGA_B        => s_VGA_B(0),
                reserved     => s_reserved(0),
                out_module_x => s_mod_x(1),
                out_module_y => s_mod_y(1),
                out_n        => s_n(1),
                out_VGA_R    => s_VGA_R(1),
                out_VGA_G    => s_VGA_G(1),
                out_VGA_B    => s_VGA_B(1),
                out_reserved => s_reserved(1)
            );
    end generate;

    gen_reg2 : if G_LAST_REG >= 2 generate
        u_reg2 : reg2_gen
            port map (
                clk          => clk,
                rst_n        => rst_n,
                module_x     => s_mod_x(1),
                module_y     => s_mod_y(1),
                n            => s_n(1),
                VGA_R        => s_VGA_R(1),
                VGA_G        => s_VGA_G(1),
                VGA_B        => s_VGA_B(1),
                reserved     => s_reserved(1),
                out_module_x => s_mod_x(2),
                out_module_y => s_mod_y(2),
                out_n        => s_n(2),
                out_VGA_R    => s_VGA_R(2),
                out_VGA_G    => s_VGA_G(2),
                out_VGA_B    => s_VGA_B(2),
                out_reserved => s_reserved(2)
            );
    end generate;

    gen_reg3 : if G_LAST_REG >= 3 generate
        u_reg3 : reg3_gen
            port map (
                clk          => clk,
                rst_n        => rst_n,
                module_x     => s_mod_x(2),
                module_y     => s_mod_y(2),
                n            => s_n(2),
                VGA_R        => s_VGA_R(2),
                VGA_G        => s_VGA_G(2),
                VGA_B        => s_VGA_B(2),
                reserved     => s_reserved(2),
                mask_id      => s_mask_id,
                out_module_x => s_mod_x(3),
                out_module_y => s_mod_y(3),
                out_n        => s_n(3),
                out_VGA_R    => s_VGA_R(3),
                out_VGA_G    => s_VGA_G(3),
                out_VGA_B    => s_VGA_B(3),
                out_reserved => s_reserved(3)
            );
    end generate;

    gen_reg4 : if G_LAST_REG >= 4 generate
        u_reg4 : reg4_gen
            port map (
                clk          => clk,
                rst_n        => rst_n,
                module_x     => s_mod_x(3),
                module_y     => s_mod_y(3),
                n            => s_n(3),
                VGA_R        => s_VGA_R(3),
                VGA_G        => s_VGA_G(3),
                VGA_B        => s_VGA_B(3),
                reserved     => s_reserved(3),
                mask_id      => s_mask_id,
                out_module_x => s_mod_x(4),
                out_module_y => s_mod_y(4),
                out_n        => s_n(4),
                out_VGA_R    => s_VGA_R(4),
                out_VGA_G    => s_VGA_G(4),
                out_VGA_B    => s_VGA_B(4),
                out_reserved => s_reserved(4)
            );
    end generate;

    gen_reg5 : if G_LAST_REG >= 5 generate
        u_reg5 : reg5_gen
            port map (
                clk       => clk,
                rst_n     => rst_n,
                module_x  => s_mod_x(4),
                module_y  => s_mod_y(4),
                n         => s_n(4),
                VGA_R     => s_VGA_R(4),
                VGA_G     => s_VGA_G(4),
                VGA_B     => s_VGA_B(4),
                reserved  => s_reserved(4),
                data      => s_data,
                ready     => s_ready,
                out_VGA_R => s_VGA_R(5),
                out_VGA_G => s_VGA_G(5),
                out_VGA_B => s_VGA_B(5),
                addrx     => s_addrx,
                addry     => s_addry
            );
    end generate;

    -- Sélection automatique de la sortie finale
    out_module_x <= s_mod_x(G_LAST_REG);
    out_module_y <= s_mod_y(G_LAST_REG);
    out_n        <= s_n(G_LAST_REG);
    out_VGA_R    <= s_VGA_R(G_LAST_REG);
    out_VGA_G    <= s_VGA_G(G_LAST_REG);
    out_VGA_B    <= s_VGA_B(G_LAST_REG);
    out_reserved <= s_reserved(G_LAST_REG);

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
    -- Ligne à retard de LATENCY cycles alignée avec les sorties finales
    ---------------------------------------------------------------------------
    pipe_proc : process(clk)
    begin
        if rising_edge(clk) then
            if rst_n = '0' then
                valid_pipe <= (others => '0');
                px_pipe    <= (others => 0);
                py_pipe    <= (others => 0);
                reg_pipe   <= (others => 0);
            else
                valid_pipe(1) <= in_valid;
                px_pipe(1)    <= cur_px;
                py_pipe(1)    <= cur_py;
                reg_pipe(1)   <= cur_reg;

                for i in 2 to LATENCY loop
                    valid_pipe(i) <= valid_pipe(i - 1);
                    px_pipe(i)    <= px_pipe(i - 1);
                    py_pipe(i)    <= py_pipe(i - 1);
                    reg_pipe(i)   <= reg_pipe(i - 1);
                end loop;
            end if;
        end if;
    end process;

    ---------------------------------------------------------------------------
    -- Stimuli : reset, hors région, puis balayage 200x200 de chaque région
    ---------------------------------------------------------------------------
    stim_proc : process
        variable start_reg : integer;
        variable err       : integer := 0;
    begin
        if G_TEST_ALL_REGS then
            start_reg := 0;
        else
            start_reg := G_LAST_REG;
        end if;

        -- 1. Test du reset (rst_n = '0')
        wait until falling_edge(clk);
        rst_n     <= '0';
        s_ready   <= '1';
        s_mask_id <= std_logic_vector(to_unsigned(mask, 3));
        in_valid  <= '0';
        n         <= std_logic_vector(to_unsigned(G_LAST_REG, 3));
        module_x  <= "00000";
        module_y  <= "00000";
        VGA_R     <= "1010";
        VGA_G     <= "0101";
        VGA_B     <= "1100";

        for i in 1 to LATENCY loop
            wait until rising_edge(clk);
        end loop;
        wait for 1 ns;

        if out_VGA_R /= "0000" or out_VGA_G /= "0000" or out_VGA_B /= "0000" or
           (G_LAST_REG < 4 and out_n /= "111") then
            report "ERREUR reset : sorties finales non reinitialisees." severity error;
            err := err + 1;
        end if;

        -- 2. Test hors région (n = "111") : transparence VGA sur LATENCY cycles
        wait until falling_edge(clk);
        rst_n    <= '1';
        n        <= "111";
        module_x <= "00000";
        module_y <= "00000";
        VGA_R    <= "1010";
        VGA_G    <= "0101";
        VGA_B    <= "1100";

        for i in 1 to LATENCY loop
            wait until rising_edge(clk);
        end loop;
        wait for 1 ns;

        if out_VGA_R /= "1010" or out_VGA_G /= "0101" or out_VGA_B /= "1100" or
           (G_LAST_REG < 5 and out_n /= "111") then
            report "ERREUR hors region (n=7) : passthrough VGA ou out_n incorrect."
                severity error;
            err := err + 1;
        end if;

        base_errors <= err;

        -- 3. Balayage complet 200x200 pour chaque région testée (1 pixel par cycle)
        for r in start_reg to G_LAST_REG loop
            for py in 0 to IMG_SIZE - 1 loop
                for px in 0 to IMG_SIZE - 1 loop
                    wait until falling_edge(clk);
                    rst_n    <= '1';
                    in_valid <= '1';
                    cur_reg  <= r;
                    n        <= std_logic_vector(to_unsigned(r, 3));
                    cur_px   <= px;
                    cur_py   <= py;
                    module_x <= std_logic_vector(to_unsigned(px / 8, 5));
                    module_y <= std_logic_vector(to_unsigned(py / 8, 5));
                    VGA_R    <= "1010";
                    VGA_G    <= "0101";
                    VGA_B    <= "1100";
                end loop;
            end loop;
        end loop;

        -- Vidage du pipeline (LATENCY étages)
        wait until falling_edge(clk);
        in_valid <= '0';
        for i in 1 to LATENCY + 1 loop
            wait until rising_edge(clk);
        end loop;

        stim_done <= true;
        wait;
    end process;

    ---------------------------------------------------------------------------
    -- Vérification pixel par pixel contre qr_code_<mask>_reg<r>.txt
    ---------------------------------------------------------------------------
    check_proc : process
        type ref_img_t  is array (0 to IMG_SIZE - 1) of string(1 to IMG_SIZE);
        type all_ref_t  is array (0 to G_LAST_REG) of ref_img_t;
        type reg_cnt_t  is array (0 to G_LAST_REG) of integer;

        variable ref_imgs     : all_ref_t;
        variable reg_logs     : reg_cnt_t := (others => 0);
        variable err_color    : reg_cnt_t := (others => 0);
        variable err_pipe     : reg_cnt_t := (others => 0);
        variable reg_checked  : reg_cnt_t := (others => 0);
        variable start_reg    : integer;
        variable reg_total    : integer;
        variable total_errors : integer := 0;

        file ref_file         : text;
        variable status       : file_open_status;
        variable line_buf     : line;

        variable r, px, py    : integer;
        variable mx, my       : integer;
        variable exp_rgb      : std_logic_vector(3 downto 0);

        procedure log_reg_error(reg_i : in integer; msg : in string) is
        begin
            reg_logs(reg_i) := reg_logs(reg_i) + 1;
            if reg_logs(reg_i) <= MAX_LOGS_PER_REG then
                report "[REG " & integer'image(reg_i) & "] " & msg severity error;
            end if;
        end procedure;
    begin
        if G_TEST_ALL_REGS then
            start_reg := 0;
        else
            start_reg := G_LAST_REG;
        end if;

        -- Chargement de chaque fichier de référence requis
        for idx in start_reg to G_LAST_REG loop
            file_open(status, ref_file, G_REF_PREFIX & integer'image(idx) & ".txt", read_mode);
            assert status = open_ok
                report "Impossible d'ouvrir le fichier : " &
                       G_REF_PREFIX & integer'image(idx) & ".txt"
                severity failure;

            for row in 0 to IMG_SIZE - 1 loop
                assert not endfile(ref_file)
                    report "Fin de fichier prematuree dans reg" & integer'image(idx) &
                           " a la ligne " & integer'image(row)
                    severity failure;
                readline(ref_file, line_buf);
                read(line_buf, ref_imgs(idx)(row));
            end loop;

            file_close(ref_file);
        end loop;

        -- Comparaison au fil de l'eau sur toutes les régions
        while not stim_done loop
            wait until rising_edge(clk);
            wait for 1 ns;

            -- Vérification combinatoire de addrx / addry sur reg5_gen (étage 5)
            if G_LAST_REG = 5 and valid_pipe(LATENCY - 1) = '1' then
                if to_integer(unsigned(s_addrx)) /= (px_pipe(LATENCY - 1) / 8) or
                   to_integer(unsigned(s_addry)) /= (py_pipe(LATENCY - 1) / 8) then
                    err_pipe(reg_pipe(LATENCY - 1)) := err_pipe(reg_pipe(LATENCY - 1)) + 1;
                    log_reg_error(reg_pipe(LATENCY - 1),
                                  "ERREUR addrx/addry en sortie de reg5_gen");
                end if;
            end if;

            if valid_pipe(LATENCY) = '1' then
                r  := reg_pipe(LATENCY);
                px := px_pipe(LATENCY);
                py := py_pipe(LATENCY);
                mx := px / 8;
                my := py / 8;

                reg_checked(r) := reg_checked(r) + 1;

                if ref_imgs(r)(py)(px + 1) = '0' then
                    exp_rgb := "0000";
                else
                    exp_rgb := "1111";
                end if;

                if out_VGA_R /= exp_rgb or out_VGA_G /= exp_rgb or out_VGA_B /= exp_rgb then
                    err_color(r) := err_color(r) + 1;
                    log_reg_error(r, "ERREUR couleur pixel (" & integer'image(px) & "," &
                                     integer'image(py) & ") / module (" & integer'image(mx) & "," &
                                     integer'image(my) & ") | ref='" & ref_imgs(r)(py)(px + 1) & "'");
                end if;

                -- Vérification des sorties de contrôle (absentes sur reg5_gen)
                if G_LAST_REG < 5 then
                    if to_integer(unsigned(out_n)) /= r or
                       to_integer(unsigned(out_module_x)) /= mx or
                       to_integer(unsigned(out_module_y)) /= my then
                        err_pipe(r) := err_pipe(r) + 1;
                        log_reg_error(r, "ERREUR pipeline (n/module_x/module_y) a module (" &
                                         integer'image(mx) & "," & integer'image(my) & ")");
                    end if;
                end if;
            end if;
        end loop;

        -- Bilan détaillé par région dans la console Tcl
        total_errors := base_errors;
        for idx in start_reg to G_LAST_REG loop
            reg_total := err_color(idx) + err_pipe(idx);

            if reg_checked(idx) /= IMG_SIZE * IMG_SIZE then
                report "[REG " & integer'image(idx) & "] Nombre de pixels verifies incorrect : " &
                       integer'image(reg_checked(idx)) severity error;
                reg_total := reg_total + 1;
            end if;

            total_errors := total_errors + reg_total;

            if reg_total = 0 then
                report "Bilan REG " & integer'image(idx) & " : OK (40 000 pixels, 0 erreur)."
                    severity note;
            else
                report "Bilan REG " & integer'image(idx) & " : ECHEC (" &
                       integer'image(reg_total) & " erreur(s) -> couleur=" &
                       integer'image(err_color(idx)) & ", pipeline=" &
                       integer'image(err_pipe(idx)) & ")."
                    severity warning;
            end if;
        end loop;

        if total_errors = 0 then
            report "SIMULATION REUSSIE : chaine reg0 -> reg" & integer'image(G_LAST_REG) &
                   " validee (0 erreur)." severity note;
        else
            report "SIMULATION TERMINEE AVEC " & integer'image(total_errors) & " ERREUR(S)."
                severity warning;
        end if;

        sim_done <= true;
        wait;
    end process;

end Behavioral;