library ieee;
use ieee.std_logic_1164.all;

entity maquina_vendas_top is
    port (
        clk, reset, confirmar, cancelar, sel_prod : in std_logic;
        m25, m50, m100 : in std_logic;
        libera_A, libera_B, devolve_moeda, led_pronto, led_erro : out std_logic;
        valor_troco, estoque_out : out std_logic_vector(7 downto 0);
        em_config_A, em_config_B : out std_logic
    );
end entity;

architecture estrutural of maquina_vendas_top is
    signal ld_saldo : std_logic;
    signal sel_op : std_logic_vector(1 downto 0);
    signal ld_estoque_A, ld_estoque_B : std_logic;
    signal inc_estoque_A, inc_estoque_B : std_logic;
    signal cfg_A, cfg_B : std_logic;
    signal sel_efetivo : std_logic;
    signal moeda_detectada, saldo_maior_igual_preco, saldo_zero, tem_estoque : std_logic;
begin
    sel_efetivo <= '1' when cfg_A = '1' else
                   '0' when cfg_B = '1' else
                   sel_prod;

    em_config_A <= cfg_A;
    em_config_B <= cfg_B;

    U_CONTROLADORA : entity work.controladora
        port map (
            clk => clk, reset => reset,
            confirmar => confirmar, cancelar => cancelar, sel_prod => sel_efetivo,
            moeda_detectada => moeda_detectada,
            saldo_maior_igual_preco => saldo_maior_igual_preco,
            saldo_zero => saldo_zero, tem_estoque => tem_estoque,
            ld_saldo => ld_saldo, sel_op => sel_op,
            ld_estoque_A => ld_estoque_A, ld_estoque_B => ld_estoque_B,
            libera_A => libera_A, libera_B => libera_B,
            devolve_moeda => devolve_moeda,
            led_pronto => led_pronto, led_erro => led_erro,
            inc_estoque_A => inc_estoque_A, inc_estoque_B => inc_estoque_B,
            em_config_A => cfg_A, em_config_B => cfg_B
        );

    U_CAMINHO_DADOS : entity work.caminho_dados
        port map (
            clk => clk, reset => reset,
            m25 => m25, m50 => m50, m100 => m100, sel_prod => sel_efetivo,
            ld_saldo => ld_saldo, sel_op => sel_op,
            ld_estoque_A => ld_estoque_A, ld_estoque_B => ld_estoque_B,
            inc_estoque_A => inc_estoque_A, inc_estoque_B => inc_estoque_B,
            moeda_detectada => moeda_detectada,
            saldo_maior_igual_preco => saldo_maior_igual_preco,
            saldo_zero => saldo_zero, tem_estoque => tem_estoque,
            valor_troco => valor_troco, estoque_out => estoque_out
        );
end architecture;
