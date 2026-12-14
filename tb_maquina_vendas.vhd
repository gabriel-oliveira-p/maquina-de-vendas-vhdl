library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_maquina_vendas is
end entity;

architecture sim of tb_maquina_vendas is
    signal clk : std_logic := '0';
    signal reset, confirmar, cancelar, sel_prod : std_logic := '0';
    signal m25, m50, m100 : std_logic := '0';
    signal libera_A, libera_B, devolve_moeda, led_pronto, led_erro : std_logic;
    signal valor_troco, estoque_out : std_logic_vector(7 downto 0);
    constant Tclk : time := 20 ns;
begin
    clk <= not clk after Tclk/2;

    DUT : entity work.maquina_vendas_top
        port map (
            clk => clk, reset => reset,
            confirmar => confirmar, cancelar => cancelar, sel_prod => sel_prod,
            m25 => m25, m50 => m50, m100 => m100,
            libera_A => libera_A, libera_B => libera_B,
            devolve_moeda => devolve_moeda,
            led_pronto => led_pronto, led_erro => led_erro,
            valor_troco => valor_troco, estoque_out => estoque_out,
            em_config_A => open, em_config_B => open
        );

    estimulos : process
    begin
        reset <= '1';
        wait for 2*Tclk;
        reset <= '0';
        wait for 3*Tclk;

        assert estoque_out = x"00"
            report "ERRO: estoque deveria iniciar em 0 na configuracao de A." severity error;
        for i in 1 to 5 loop
            confirmar <= '1'; wait for Tclk; confirmar <= '0'; wait for 2*Tclk;
        end loop;
        assert estoque_out = x"05"
            report "ERRO: estoque A deveria ser 5 apos 5 cliques." severity error;
        cancelar <= '1'; wait for Tclk; cancelar <= '0'; wait for 2*Tclk;
        assert estoque_out = x"00"
            report "ERRO: estoque B deveria iniciar em 0." severity error;
        for i in 1 to 5 loop
            confirmar <= '1'; wait for Tclk; confirmar <= '0'; wait for 2*Tclk;
        end loop;
        assert estoque_out = x"05"
            report "ERRO: estoque B deveria ser 5 apos 5 cliques." severity error;
        cancelar <= '1'; wait for Tclk; cancelar <= '0'; wait for 3*Tclk;

        assert valor_troco = x"00"
            report "ERRO: saldo inicial diferente de zero." severity error;
        assert estoque_out = x"05"
            report "ERRO: estoque inicial de A deveria ser 5." severity error;

        sel_prod <= '1';
        m100 <= '1';
        wait for Tclk;
        m100 <= '0';
        wait for 2*Tclk;

        m100 <= '1';
        wait for Tclk;
        m100 <= '0';
        wait for 3*Tclk;

        assert valor_troco = x"08"
            report "ERRO: saldo deveria ser 8 antes da confirmacao." severity error;

        confirmar <= '1';
        wait for Tclk;
        confirmar <= '0';

        wait until libera_A = '1';
        wait for Tclk;

        assert estoque_out = x"04"
            report "ERRO: estoque A deveria ser 4 apos a venda." severity error;

        wait until valor_troco = x"00";
        wait for 2*Tclk;

        assert estoque_out = x"04"
            report "ERRO: estoque A mudou indevidamente durante o troco." severity error;

        sel_prod <= '0';
        m50 <= '1';
        wait for Tclk;
        m50 <= '0';
        wait for 2*Tclk;

        assert valor_troco = x"02"
            report "ERRO: saldo deveria ser 2 antes do cancelamento." severity error;

        cancelar <= '1';
        wait for Tclk;
        cancelar <= '0';

        wait until valor_troco = x"00";
        wait for 2*Tclk;

        assert estoque_out = x"05"
            report "ERRO: cancelamento nao deve alterar estoque B." severity error;

        report "SIMULACAO CONCLUIDA: compra com troco e cancelamento verificados."
            severity note;
        wait;
    end process;
end architecture;
