library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use std.textio.all;

entity tb_full_chain is
    generic (
        G_MSG      : string               := "Hello world!";
        G_MASK     : integer range 0 to 7 := 5;
        -- Niveau de correction d'erreur encodé dans reg3_gen : 'L', 'M', 'Q' ou 'H'
        G_ECL      : character            := 'L';
        G_PPM_FILE : string               := "qr_frame.ppm"
    );
end tb_full_chain;

architecture Behavioral of tb_full_chain is

    ---------------------------------------------------------------------------
    -- Composants de la chaîne complète du Block Design :
    --   vga_timing -> frame_composition + optimus -> reg0..reg5 -> prime
    ---------------------------------------------------------------------------
    component vga_timing is
        Port (
            clk     : in  STD_LOGIC;
            rst_n   : in  STD_LOGIC;
            hsync   : out STD_LOGIC;
            vsync   : out STD_LOGIC;
            pixel_x : out STD_LOGIC_VECTOR (9 downto 0);
            pixel_y : out STD_LOGIC_VECTOR (9 downto 0);
            ven     : out STD_LOGIC
        );
    end component;

    component frame_composition is
        Port (
            clk     : in  STD_LOGIC;
            rst_n   : in  STD_LOGIC;
            pixel_x : in  STD_LOGIC_VECTOR (9 downto 0);
            pixel_y : in  STD_LOGIC_VECTOR (9 downto 0);
            ven     : in  STD_LOGIC;
            VGA_R   : out STD_LOGIC_VECTOR (3 downto 0);
            VGA_G   : out STD_LOGIC_VECTOR (3 downto 0);
            VGA_B   : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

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

    component prime is
        Port (
            clk       : in  STD_LOGIC;
            rst_n     : in  STD_LOGIC;
            hsync     : in  STD_LOGIC;
            vsync     : in  STD_LOGIC;
            VGA_R     : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_G     : in  STD_LOGIC_VECTOR (3 downto 0);
            VGA_B     : in  STD_LOGIC_VECTOR (3 downto 0);
            out_hsync : out STD_LOGIC;
            out_vsync : out STD_LOGIC;
            out_VGA_R : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_G : out STD_LOGIC_VECTOR (3 downto 0);
            out_VGA_B : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    ---------------------------------------------------------------------------
    -- Paramètres VGA 640x480 @ 60 Hz (pour le moniteur PPM de sortie)
    ---------------------------------------------------------------------------
    constant CLK_PERIOD : time    := 40 ns; -- 25 MHz
    constant H_ACTIVE   : integer := 640;
    constant H_BP       : integer := 48;
    constant H_TOTAL    : integer := 800;
    constant V_ACTIVE   : integer := 480;
    constant V_BP       : integer := 33;
    constant V_TOTAL    : integer := 525;
    -- Sécurité : coupe la simulation après ~2.2 trames si out_vsync ne bascule pas
    constant MAX_CYCLES : integer := 2 * V_TOTAL * H_TOTAL + 100000;

    type t_matrice_25x25 is array (0 to 24) of std_logic_vector(24 downto 0);
    type int_arr_t       is array (natural range <>) of integer;
    type mod_arr_t       is array (0 to 4) of std_logic_vector(4 downto 0);
    type n_arr_t         is array (0 to 4) of std_logic_vector(2 downto 0);
    type vga_arr_t       is array (0 to 5) of std_logic_vector(3 downto 0);

    ---------------------------------------------------------------------------
    -- Encodeur QR Code Version 2 (25x25, mode Byte + Reed-Solomon GF(256))
    ---------------------------------------------------------------------------
    function gf_mul(a, b : integer) return integer is
        variable res : unsigned(7 downto 0) := (others => '0');
        variable aa  : unsigned(7 downto 0) := to_unsigned(a, 8);
        variable bb  : unsigned(7 downto 0) := to_unsigned(b, 8);
        variable msb : std_logic;
    begin
        for i in 0 to 7 loop
            if bb(0) = '1' then
                res := res xor aa;
            end if;
            msb := aa(7);
            aa  := aa(6 downto 0) & '0';
            if msb = '1' then
                aa := aa xor x"1D"; -- x^8 + x^4 + x^3 + x^2 + 1
            end if;
            bb := '0' & bb(7 downto 1);
        end loop;
        return to_integer(res);
    end function;

    function is_reserved_v2(x, y : integer) return boolean is
    begin
        if (x <= 8 and y <= 8) then return true; end if;
        if (x >= 17 and y <= 8) then return true; end if;
        if (x <= 8 and y >= 17) then return true; end if;
        if (x = 6 or y = 6) then return true; end if;
        if (x >= 16 and x <= 20 and y >= 16 and y <= 20) then return true; end if;
        return false;
    end function;

    function encode_qr_v2(msg : string; ecl : character) return t_matrice_25x25 is
        variable mat      : t_matrice_25x25 := (others => (others => '0'));
        variable bits     : std_logic_vector(0 to 271) := (others => '0');
        variable cw       : int_arr_t(0 to 43) := (others => 0);
        variable gen      : int_arr_t(0 to 28) := (others => 0);
        variable rs_rem   : int_arr_t(0 to 27) := (others => 0);
        variable n_data   : integer;
        variable n_ec     : integer;
        variable pos      : integer := 0;
        variable root     : integer;
        variable factor   : integer;
        variable col      : integer;
        variable x, y     : integer;
        variable bit_idx  : integer;
        variable going_up : boolean;
        variable cw_vec   : std_logic_vector(7 downto 0);
    begin
        case ecl is
            when 'L' => n_data := 34; n_ec := 10;
            when 'M' => n_data := 28; n_ec := 16;
            when 'Q' => n_data := 22; n_ec := 22;
            when 'H' => n_data := 16; n_ec := 28;
            when others => n_data := 34; n_ec := 10;
        end case;

        -- 1. Mode Byte ("0100") + longueur + caractères ASCII
        bits(0 to 3)  := "0100";
        bits(4 to 11) := std_logic_vector(to_unsigned(msg'length, 8));
        pos           := 12;

        for i in msg'range loop
            bits(pos to pos + 7) := std_logic_vector(to_unsigned(character'pos(msg(i)), 8));
            pos := pos + 8;
        end loop;

        -- 2. Terminateur + alignement octet
        for k in 0 to 3 loop
            if pos < n_data * 8 then
                bits(pos) := '0';
                pos       := pos + 1;
            end if;
        end loop;
        while (pos mod 8) /= 0 loop
            bits(pos) := '0';
            pos       := pos + 1;
        end loop;

        -- 3. Octets de données + bourrage (0xEC, 0x11)
        for b in 0 to n_data - 1 loop
            if b * 8 < pos then
                cw(b) := to_integer(unsigned(bits(b * 8 to b * 8 + 7)));
            elsif ((b - (pos / 8)) mod 2) = 0 then
                cw(b) := 16#EC#;
            else
                cw(b) := 16#11#;
            end if;
        end loop;

        -- 4. Polynôme générateur Reed-Solomon
        gen(0) := 1;
        root   := 1;
        for i in 0 to n_ec - 1 loop
            for j in i + 1 downto 1 loop
                gen(j) := to_integer(to_unsigned(gen(j), 8) xor
                                     to_unsigned(gf_mul(gen(j - 1), root), 8));
            end loop;
            root := gf_mul(root, 2);
        end loop;

        -- 5. Octets de correction d'erreur
        for i in 0 to n_data - 1 loop
            factor := to_integer(to_unsigned(cw(i), 8) xor to_unsigned(rs_rem(0), 8));
            for j in 0 to n_ec - 2 loop
                rs_rem(j) := rs_rem(j + 1);
            end loop;
            rs_rem(n_ec - 1) := 0;
            for j in 0 to n_ec - 1 loop
                rs_rem(j) := to_integer(to_unsigned(rs_rem(j), 8) xor
                                        to_unsigned(gf_mul(gen(j + 1), factor), 8));
            end loop;
        end loop;

        for j in 0 to n_ec - 1 loop
            cw(n_data + j) := rs_rem(j);
        end loop;

        -- 6. Placement en zigzag dans la matrice 25x25 (colonne 0 = bit 24)
        col      := 24;
        going_up := true;
        bit_idx  := 0;

        while col > 0 loop
            if col = 6 then
                col := col - 1;
            end if;

            for step in 0 to 24 loop
                if going_up then
                    y := 24 - step;
                else
                    y := step;
                end if;

                for dx in 0 to 1 loop
                    x := col - dx;
                    if not is_reserved_v2(x, y) then
                        if bit_idx < 352 then
                            cw_vec := std_logic_vector(to_unsigned(cw(bit_idx / 8), 8));
                            mat(y)(24 - x) := cw_vec(7 - (bit_idx mod 8));
                        else
                            mat(y)(24 - x) := '0';
                        end if;
                        bit_idx := bit_idx + 1;
                    end if;
                end loop;
            end loop;

            col      := col - 2;
            going_up := not going_up;
        end loop;

        return mat;
    end function;

    constant DATA_MAT : t_matrice_25x25 := encode_qr_v2(G_MSG, G_ECL);

    ---------------------------------------------------------------------------
    -- Signaux internes
    ---------------------------------------------------------------------------
    signal clk          : std_logic := '0';
    signal rst_n        : std_logic := '0';

    -- Sorties de vga_timing
    signal vga_hsync    : std_logic;
    signal vga_vsync    : std_logic;
    signal vga_pixel_x  : std_logic_vector(9 downto 0);
    signal vga_pixel_y  : std_logic_vector(9 downto 0);
    signal vga_ven      : std_logic;

    -- Sorties de frame_composition et Transformer (optimus)
    signal fc_VGA_R     : std_logic_vector(3 downto 0);
    signal fc_VGA_G     : std_logic_vector(3 downto 0);
    signal fc_VGA_B     : std_logic_vector(3 downto 0);
    signal tr_mod_x     : std_logic_vector(4 downto 0);
    signal tr_mod_y     : std_logic_vector(4 downto 0);
    signal tr_region    : std_logic_vector(2 downto 0);

    -- Signaux inter-étages reg0 -> reg5
    signal s_mod_x      : mod_arr_t := (others => (others => '0'));
    signal s_mod_y      : mod_arr_t := (others => (others => '0'));
    signal s_n          : n_arr_t   := (others => "111");
    signal s_VGA_R      : vga_arr_t := (others => (others => '0'));
    signal s_VGA_G      : vga_arr_t := (others => (others => '0'));
    signal s_VGA_B      : vga_arr_t := (others => (others => '0'));
    signal s_reserved   : std_logic_vector(0 to 4) := (others => '0');

    -- Interface simulée de data_processing_0
    signal s_mask_id    : std_logic_vector(2 downto 0) := std_logic_vector(to_unsigned(G_MASK, 3));
    signal s_ready      : std_logic := '1';
    signal s_data       : std_logic := '0';
    signal s_addrx      : std_logic_vector(4 downto 0);
    signal s_addry      : std_logic_vector(4 downto 0);

    -- Sorties finales de Sync (prime)
    signal out_hsync    : std_logic;
    signal out_vsync    : std_logic;
    signal out_VGA_R    : std_logic_vector(3 downto 0);
    signal out_VGA_G    : std_logic_vector(3 downto 0);
    signal out_VGA_B    : std_logic_vector(3 downto 0);

    -- Contrôle de simulation
    signal cycle_cnt    : integer := 0;
    signal capture_done : boolean := false;
    signal stim_timeout : boolean := false;
    signal sim_done     : boolean := false;

begin

    sim_done <= capture_done or stim_timeout;

    -- Émulation de data_processing_0 (même convention de bits que dechargement)
    s_data <= DATA_MAT(to_integer(unsigned(s_addry)))(24 - to_integer(unsigned(s_addrx)))
              when (unsigned(s_addrx) <= 24 and unsigned(s_addry) <= 24)
              else '0';

    ---------------------------------------------------------------------------
    -- Instanciation de la chaîne matérielle complète
    ---------------------------------------------------------------------------
    u_vga_timing : vga_timing
        port map (
            clk     => clk,
            rst_n   => rst_n,
            hsync   => vga_hsync,
            vsync   => vga_vsync,
            pixel_x => vga_pixel_x,
            pixel_y => vga_pixel_y,
            ven     => vga_ven
        );

    u_frame_comp : frame_composition
        port map (
            clk     => clk,
            rst_n   => rst_n,
            pixel_x => vga_pixel_x,
            pixel_y => vga_pixel_y,
            ven     => vga_ven,
            VGA_R   => fc_VGA_R,
            VGA_G   => fc_VGA_G,
            VGA_B   => fc_VGA_B
        );

    u_transformer : optimus
        port map (
            clk      => clk,
            rst_n    => rst_n,
            ven      => vga_ven,
            pixel_x  => vga_pixel_x,
            pixel_y  => vga_pixel_y,
            module_x => tr_mod_x,
            module_y => tr_mod_y,
            region   => tr_region
        );

    u_reg0 : reg0_gen
        port map (
            clk          => clk,
            module_x     => tr_mod_x,
            module_y     => tr_mod_y,
            rst_n        => rst_n,
            n            => tr_region,
            VGA_R        => fc_VGA_R,
            VGA_G        => fc_VGA_G,
            VGA_B        => fc_VGA_B,
            out_module_x => s_mod_x(0),
            out_module_y => s_mod_y(0),
            out_n        => s_n(0),
            out_VGA_R    => s_VGA_R(0),
            out_VGA_G    => s_VGA_G(0),
            out_VGA_B    => s_VGA_B(0),
            reserved     => s_reserved(0)
        );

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

    u_sync : prime
        port map (
            clk       => clk,
            rst_n     => rst_n,
            hsync     => vga_hsync,
            vsync     => vga_vsync,
            VGA_R     => s_VGA_R(5),
            VGA_G     => s_VGA_G(5),
            VGA_B     => s_VGA_B(5),
            out_hsync => out_hsync,
            out_vsync => out_vsync,
            out_VGA_R => out_VGA_R,
            out_VGA_G => out_VGA_G,
            out_VGA_B => out_VGA_B
        );

    ---------------------------------------------------------------------------
    -- Horloge 25 MHz et compteur de cycles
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

    cnt_proc : process(clk)
    begin
        if rising_edge(clk) then
            cycle_cnt <= cycle_cnt + 1;
        end if;
    end process;

    ---------------------------------------------------------------------------
    -- Reset initial + garde-fou de durée maximale
    ---------------------------------------------------------------------------
    stim_proc : process
    begin
        wait until falling_edge(clk);
        rst_n     <= '0';
        s_ready   <= '1';
        s_mask_id <= std_logic_vector(to_unsigned(G_MASK, 3));

        for i in 1 to 10 loop
            wait until rising_edge(clk);
        end loop;

        wait until falling_edge(clk);
        rst_n <= '1';

        for i in 1 to MAX_CYCLES loop
            wait until rising_edge(clk);
            exit when capture_done;
        end loop;

        if not capture_done then
            report "TIMEOUT : aucune trame complete capturee sur out_vsync/out_hsync."
                severity error;
            stim_timeout <= true;
        end if;

        wait;
    end process;

    ---------------------------------------------------------------------------
    -- Mesure de la latence de Sync (vga_hsync/vga_vsync -> out_hsync/out_vsync)
    ---------------------------------------------------------------------------
    latency_proc : process
        variable prev_in_v, prev_out_v : std_logic;
        variable prev_in_h, prev_out_h : std_logic;
        variable t_in_v, t_out_v       : integer := -1;
        variable t_in_h, t_out_h       : integer := -1;
    begin
        wait until rst_n = '1';
        for i in 1 to 25 loop
            wait until rising_edge(clk);
        end loop;
        wait for 1 ns;

        prev_in_v  := vga_vsync;
        prev_out_v := out_vsync;
        prev_in_h  := vga_hsync;
        prev_out_h := out_hsync;

        while not sim_done loop
            wait until rising_edge(clk);
            wait for 1 ns;

            if t_in_v = -1 and prev_in_v = '1' and vga_vsync = '0' then
                t_in_v := cycle_cnt;
            end if;
            if t_out_v = -1 and t_in_v /= -1 and prev_out_v = '1' and out_vsync = '0' then
                t_out_v := cycle_cnt;
                report "Latence mesuree sur Sync (vsync -> out_vsync) : " &
                       integer'image(t_out_v - t_in_v) & " cycle(s)." severity note;
            end if;

            if t_in_h = -1 and prev_in_h = '1' and vga_hsync = '0' then
                t_in_h := cycle_cnt;
            end if;
            if t_out_h = -1 and t_in_h /= -1 and prev_out_h = '1' and out_hsync = '0' then
                t_out_h := cycle_cnt;
                report "Latence mesuree sur Sync (hsync -> out_hsync) : " &
                       integer'image(t_out_h - t_in_h) & " cycle(s)." severity note;
            end if;

            prev_in_v  := vga_vsync;
            prev_out_v := out_vsync;
            prev_in_h  := vga_hsync;
            prev_out_h := out_hsync;
        end loop;
        wait;
    end process;

    ---------------------------------------------------------------------------
    -- Capture d'une trame VGA complète (640x480) dans un fichier PPM (P3)
    ---------------------------------------------------------------------------
    capture_proc : process
        file ppm_file       : text;
        variable status     : file_open_status;
        variable line_buf   : line;
        variable prev_v     : std_logic;
        variable prev_h     : std_logic;
        variable skip_lines : integer;
        variable pix_cnt    : integer := 0;
        variable r_val      : integer;
        variable g_val      : integer;
        variable b_val      : integer;
    begin
        -- Attente de la sortie de reset et de la purge initiale du pipeline
        wait until rst_n = '1';
        for i in 1 to 25 loop
            wait until rising_edge(clk);
        end loop;
        wait for 1 ns;

        prev_v := out_vsync;

        -- 1. Attente du front descendant puis montant de out_vsync (fin du pulse VSYNC)
        while not stim_timeout loop
            wait until rising_edge(clk);
            wait for 1 ns;
            if prev_v = '1' and out_vsync = '0' then
                exit;
            end if;
            prev_v := out_vsync;
        end loop;

        if stim_timeout then
            wait;
        end if;

        prev_v := out_vsync;
        while not stim_timeout loop
            wait until rising_edge(clk);
            wait for 1 ns;
            if prev_v = '0' and out_vsync = '1' then
                exit;
            end if;
            prev_v := out_vsync;
        end loop;

        if stim_timeout then
            wait;
        end if;

        -- Adaptation automatique à la convention de vga_timing :
        --   Sync->BP->Active->FP : out_hsync='0' au front montant de out_vsync (33 pulses à sauter)
        --   Active->FP->Sync->BP : out_hsync='1' au front montant de out_vsync (32 pulses à sauter)
        if out_hsync = '0' then
            skip_lines := V_BP;
        else
            skip_lines := V_BP - 1;
        end if;

        -- 2. Ouverture du fichier PPM (maxval = 15 pour les 4 bits VGA)
        file_open(status, ppm_file, G_PPM_FILE, write_mode);
        assert status = open_ok
            report "Impossible de creer le fichier PPM : " & G_PPM_FILE
            severity failure;

        write(line_buf, string'("P3"));
        writeline(ppm_file, line_buf);
        write(line_buf, H_ACTIVE);
        write(line_buf, string'(" "));
        write(line_buf, V_ACTIVE);
        writeline(ppm_file, line_buf);
        write(line_buf, integer'(15));
        writeline(ppm_file, line_buf);

        -- 3. Saut du Vertical Back Porch
        prev_h := out_hsync;
        for skip_l in 1 to skip_lines loop
            while not stim_timeout loop
                wait until rising_edge(clk);
                wait for 1 ns;
                if prev_h = '0' and out_hsync = '1' then
                    prev_h := out_hsync;
                    exit;
                end if;
                prev_h := out_hsync;
            end loop;
        end loop;

        -- 4. Capture des 480 lignes actives x 640 pixels
        for row in 0 to V_ACTIVE - 1 loop
            while not stim_timeout loop
                wait until rising_edge(clk);
                wait for 1 ns;
                if prev_h = '0' and out_hsync = '1' then
                    prev_h := out_hsync;
                    exit;
                end if;
                prev_h := out_hsync;
            end loop;

            exit when stim_timeout;

            -- Fin du Horizontal Back Porch (48 cycles au total)
            for bp in 1 to H_BP - 1 loop
                wait until rising_edge(clk);
            end loop;

            for col in 0 to H_ACTIVE - 1 loop
                wait until rising_edge(clk);
                wait for 1 ns;

                if is_x(out_VGA_R) or is_x(out_VGA_G) or is_x(out_VGA_B) then
                    r_val := 15; g_val := 0; b_val := 0; -- Rouge vif si signal X/U
                else
                    r_val := to_integer(unsigned(out_VGA_R));
                    g_val := to_integer(unsigned(out_VGA_G));
                    b_val := to_integer(unsigned(out_VGA_B));
                end if;

                write(line_buf, r_val);
                write(line_buf, string'(" "));
                write(line_buf, g_val);
                write(line_buf, string'(" "));
                write(line_buf, b_val);
                if col < H_ACTIVE - 1 then
                    write(line_buf, string'(" "));
                end if;
                pix_cnt := pix_cnt + 1;
            end loop;

            writeline(ppm_file, line_buf);
            prev_h := out_hsync;
        end loop;

        file_close(ppm_file);

        if not stim_timeout then
            report "CAPTURE TERMINEE : " & integer'image(pix_cnt) &
                   " pixels ecrits dans " & G_PPM_FILE &
                   " (message=""" & G_MSG & """, mask=" & integer'image(G_MASK) &
                   ", ECL=" & G_ECL & ")."
                severity note;
            capture_done <= true;
        end if;

        wait;
    end process;

end Behavioral;