library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity maquina_vendas_de10 is
    generic (
        CICLOS_DEBOUNCE : natural := 500000;
        CICLOS_LED      : natural := 25000000;
        CICLOS_POR      : natural := 65535
    );
    port (
        MAX10_CLK1_50 : in  std_logic;
        KEY  : in  std_logic_vector(1 downto 0);
        SW   : in  std_logic_vector(9 downto 0);
        LEDR : out std_logic_vector(9 downto 0);
        HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of maquina_vendas_de10 is
    signal clk : std_logic;

    signal por_cnt : natural range 0 to CICLOS_POR := 0;
    signal rst_bruto : std_logic;
    signal rst_ff1, rst_ff2 : std_logic := '1';
    signal reset_int : std_logic;

    signal p_m25, p_m50, p_m100, p_confirmar, p_cancelar : std_logic;
    signal n_sel_prod, n_mostra_troco : std_logic;

    signal libera_A, libera_B, devolve_moeda, led_pronto, led_erro : std_logic;
    signal cfg_A, cfg_B, em_cfg, ponto_h2 : std_logic;
    signal valor_troco, estoque_out : std_logic_vector(7 downto 0);

    signal estica_A, estica_B, estica_dev : std_logic;

    signal devolve_ant : std_logic := '0';
    signal troco_ultimo : std_logic_vector(7 downto 0) := (others => '0');
    signal valor_exibir : std_logic_vector(7 downto 0);
    signal centavos : unsigned(12 downto 0);
    signal bcd : std_logic_vector(15 downto 0);
    signal dig0, dig1, dig2, dig3, dig4, dig5 : std_logic_vector(3 downto 0);
begin
    clk <= MAX10_CLK1_50;

    process(clk)
    begin
        if rising_edge(clk) then
            if por_cnt < CICLOS_POR then
                por_cnt <= por_cnt + 1;
            end if;
        end if;
    end process;

    rst_bruto <= '1' when (por_cnt < CICLOS_POR) or (KEY(0) = '0') else '0';

    process(clk)
    begin
        if rising_edge(clk) then
            rst_ff1 <= rst_bruto;
            rst_ff2 <= rst_ff1;
        end if;
    end process;
    reset_int <= rst_ff2;

    U_M25 : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(0), pulso => p_m25, nivel => open);

    U_M50 : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(1), pulso => p_m50, nivel => open);

    U_M100 : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(2), pulso => p_m100, nivel => open);

    U_CANCELAR : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(3), pulso => p_cancelar, nivel => open);

    U_CONFIRMAR : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => true, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => KEY(1), pulso => p_confirmar, nivel => open);

    U_PRODUTO : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(4), pulso => open, nivel => n_sel_prod);

    U_MOSTRA : entity work.debounce_pulso
        generic map (ATIVO_BAIXO => false, CICLOS => CICLOS_DEBOUNCE)
        port map (clk => clk, rst => reset_int, entrada => SW(9), pulso => open, nivel => n_mostra_troco);

    U_NUCLEO : entity work.maquina_vendas_top
        port map (
            clk => clk, reset => reset_int,
            confirmar => p_confirmar, cancelar => p_cancelar, sel_prod => n_sel_prod,
            m25 => p_m25, m50 => p_m50, m100 => p_m100,
            libera_A => libera_A, libera_B => libera_B,
            devolve_moeda => devolve_moeda,
            led_pronto => led_pronto, led_erro => led_erro,
            valor_troco => valor_troco, estoque_out => estoque_out,
            em_config_A => cfg_A, em_config_B => cfg_B
        );

    process(clk)
    begin
        if rising_edge(clk) then
            devolve_ant <= devolve_moeda;
            if reset_int = '1' then
                troco_ultimo <= (others => '0');
            elsif (libera_A = '1') or (libera_B = '1') then
                troco_ultimo <= (others => '0');
            elsif (devolve_moeda = '1') and (devolve_ant = '0') then
                troco_ultimo <= valor_troco;
            end if;
        end if;
    end process;

    U_LED_A : entity work.estica_pulso
        generic map (CICLOS => CICLOS_LED)
        port map (clk => clk, entrada => libera_A, saida => estica_A);

    U_LED_B : entity work.estica_pulso
        generic map (CICLOS => CICLOS_LED)
        port map (clk => clk, entrada => libera_B, saida => estica_B);

    U_LED_DEV : entity work.estica_pulso
        generic map (CICLOS => CICLOS_LED)
        port map (clk => clk, entrada => devolve_moeda, saida => estica_dev);

    LEDR(0) <= led_pronto;
    LEDR(1) <= led_erro;
    LEDR(2) <= estica_A;
    LEDR(3) <= estica_B;
    LEDR(4) <= estica_dev;
    LEDR(5) <= cfg_A;
    LEDR(6) <= cfg_B;
    LEDR(8 downto 7) <= (others => '0');
    LEDR(9) <= n_mostra_troco;

    valor_exibir <= troco_ultimo when n_mostra_troco = '1' else valor_troco;
    centavos     <= to_unsigned(25, 5) * unsigned(valor_exibir);

    U_BCD : entity work.bin_para_bcd
        port map (bin => std_logic_vector(centavos), bcd => bcd);

    em_cfg   <= cfg_A or cfg_B;
    ponto_h2 <= not em_cfg;

    dig0 <= "1111" when em_cfg = '1' else bcd(3 downto 0);
    dig1 <= "1111" when em_cfg = '1' else bcd(7 downto 4);
    dig2 <= "1111" when em_cfg = '1' else bcd(11 downto 8);
    dig3 <= "1111" when (em_cfg = '1') or (bcd(15 downto 12) = "0000") else bcd(15 downto 12);
    dig4 <= estoque_out(3 downto 0);
    dig5 <= "1010" when (cfg_A = '1') or ((cfg_B = '0') and (n_sel_prod = '1')) else "1011";

    U_H0 : entity work.dec7seg port map (digito => dig0, ponto => '0', seg => HEX0);
    U_H1 : entity work.dec7seg port map (digito => dig1, ponto => '0', seg => HEX1);
    U_H2 : entity work.dec7seg port map (digito => dig2, ponto => ponto_h2, seg => HEX2);
    U_H3 : entity work.dec7seg port map (digito => dig3, ponto => '0', seg => HEX3);
    U_H4 : entity work.dec7seg port map (digito => dig4, ponto => '0', seg => HEX4);
    U_H5 : entity work.dec7seg port map (digito => dig5, ponto => '0', seg => HEX5);
end architecture;
