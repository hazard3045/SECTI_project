library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_optimus is
end tb_optimus;

architecture Behavioral of tb_optimus is

    component optimus is
        Port (
            clk      : in  STD_LOGIC;
            rst_n    : in  STD_LOGIC;
            ven      : in  STD_LOGIC;
            pixel_x  : in  STD_LOGIC_VECTOR (9 downto 0);
            pixel_y  : in  STD_LOGIC_VECTOR (9 downto 0);
            module_x : out STD_LOGIC_VECTOR (4 downto 0);
            module_y : out STD_LOGIC_VECTOR (4 downto 0);
            region   : out STD_LOGIC_VECTOR (2 downto 0)
        );
    end component;

    constant CLK_PERIOD : time := 40 ns; -- 25 MHz

    signal clk      : std_logic := '0';
    signal rst_n    : std_logic := '0';
    signal ven      : std_logic := '0';
    signal pixel_x  : std_logic_vector(9 downto 0) := (others => '0');
    signal pixel_y  : std_logic_vector(9 downto 0) := (others => '0');
    signal module_x : std_logic_vector(4 downto 0);
    signal module_y : std_logic_vector(4 downto 0);
    signal region   : std_logic_vector(2 downto 0);

    signal sim_done : boolean := false;

begin

    -- Instanciation du module sous test (UUT)
    uut : optimus
        port map (
            clk      => clk,
            rst_n    => rst_n,
            ven      => ven,
            pixel_x  => pixel_x,
            pixel_y  => pixel_y,
            module_x => module_x,
            module_y => module_y,
            region   => region
        );

    -- Horloge 25 MHz (s'arrête proprement à la fin du scénario)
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

    -- Stimuli et vérifications automatiques
    stim_proc : process
        variable error_count : integer := 0;

        procedure check_case(
            px        : in integer;
            py        : in integer;
            v         : in std_logic;
            rst       : in std_logic;
            exp_reg   : in integer;
            exp_mx    : in integer;
            exp_my    : in integer;
            check_mod : in boolean := true
        ) is
            variable got_reg : integer;
            variable got_mx  : integer;
            variable got_my  : integer;
        begin
            wait until falling_edge(clk);
            rst_n   <= rst;
            ven     <= v;
            pixel_x <= std_logic_vector(to_unsigned(px, 10));
            pixel_y <= std_logic_vector(to_unsigned(py, 10));

            wait until rising_edge(clk);
            wait for 1 ns;

            got_reg := to_integer(unsigned(region));
            got_mx  := to_integer(unsigned(module_x));
            got_my  := to_integer(unsigned(module_y));

            if got_reg /= exp_reg then
                report "ERREUR region a (" & integer'image(px) & "," & integer'image(py) &
                       ") ven=" & std_logic'image(v) & " rst_n=" & std_logic'image(rst) &
                       " | attendu=" & integer'image(exp_reg) &
                       " obtenu=" & integer'image(got_reg)
                    severity error;
                error_count := error_count + 1;
            end if;

            if check_mod then
                if got_mx /= exp_mx then
                    report "ERREUR module_x a (" & integer'image(px) & "," & integer'image(py) &
                           ") ven=" & std_logic'image(v) & " rst_n=" & std_logic'image(rst) &
                           " | attendu=" & integer'image(exp_mx) &
                           " obtenu=" & integer'image(got_mx)
                        severity error;
                    error_count := error_count + 1;
                end if;

                if got_my /= exp_my then
                    report "ERREUR module_y a (" & integer'image(px) & "," & integer'image(py) &
                           ") ven=" & std_logic'image(v) & " rst_n=" & std_logic'image(rst) &
                           " | attendu=" & integer'image(exp_my) &
                           " obtenu=" & integer'image(got_my)
                        severity error;
                    error_count := error_count + 1;
                end if;
            end if;
        end procedure;

    begin
        -- 1. Reset actif (y compris avec ven='1' sur un pixel dans une région)
        check_case(  0,   0, '0', '0', 7,  0,  0);
        check_case( 50, 100, '1', '0', 7,  0,  0);

        -- 2. Hors régions : bandeau, marges et espacements entre carrés
        check_case(100,  30, '1', '1', 7,  0,  0, false); -- bandeau (y < 60)
        check_case(  9,  60, '1', '1', 7,  0,  0, false); -- juste à gauche de R0
        check_case(210, 100, '1', '1', 7,  0,  0, false); -- juste à droite de R0
        check_case(219, 100, '1', '1', 7,  0,  0, false); -- juste à gauche de R1
        check_case(100, 260, '1', '1', 7,  0,  0, false); -- espace entre ligne 1 et 2
        check_case(100, 269, '1', '1', 7,  0,  0, false); -- juste au-dessus de R3
        check_case(630, 270, '1', '1', 7,  0,  0, false); -- marge droite
        check_case(430, 470, '1', '1', 7,  0,  0, false); -- marge basse

        -- 3. Région 0 (x: 10..209, y: 60..259) + vérification du pas de 8 pixels par module
        check_case( 10,  60, '1', '1', 0,  0,  0); -- premier pixel du module (0,0)
        check_case( 17,  67, '1', '1', 0,  0,  0); -- dernier pixel du module (0,0)
        check_case( 18,  68, '1', '1', 0,  1,  1); -- bascule au module (1,1)
        check_case(209, 259, '1', '1', 0, 24, 24); -- dernier pixel (module 24,24)

        -- 4. Région 1 (x: 220..419, y: 60..259)
        check_case(220,  60, '1', '1', 1,  0,  0);
        check_case(419, 259, '1', '1', 1, 24, 24);

        -- 5. Région 2 (x: 430..629, y: 60..259)
        check_case(430,  60, '1', '1', 2,  0,  0);
        check_case(629, 259, '1', '1', 2, 24, 24);

        -- 6. Région 3 (x: 10..209, y: 270..469)
        check_case( 10, 270, '1', '1', 3,  0,  0);
        check_case(209, 469, '1', '1', 3, 24, 24);

        -- 7. Région 4 (x: 220..419, y: 270..469)
        check_case(220, 270, '1', '1', 4,  0,  0);
        check_case(419, 469, '1', '1', 4, 24, 24);

        -- 8. Région 5 (x: 430..629, y: 270..469)
        check_case(430, 270, '1', '1', 5,  0,  0);
        check_case(629, 469, '1', '1', 5, 24, 24);

        -- 9. Passage de ven à '0' sans changer pixel_x ni pixel_y
        check_case(629, 469, '0', '1', 7,  0,  0);

        -- Bilan dans la console Tcl
        if error_count = 0 then
            report "SIMULATION REUSSIE : 0 erreur." severity note;
        else
            report "SIMULATION TERMINEE AVEC " & integer'image(error_count) & " ERREUR(S)."
                severity warning;
        end if;

        sim_done <= true;
        wait;
    end process;

end Behavioral;