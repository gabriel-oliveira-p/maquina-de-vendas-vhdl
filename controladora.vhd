library ieee;
use ieee.std_logic_1164.all;

entity controladora is
    port (
        clk, reset, confirmar, cancelar, sel_prod : in std_logic;
        moeda_detectada, saldo_maior_igual_preco, saldo_zero, tem_estoque : in std_logic;
        ld_saldo : out std_logic;
        sel_op : out std_logic_vector(1 downto 0);
        ld_estoque_A, ld_estoque_B : out std_logic;
        libera_A, libera_B, devolve_moeda, led_pronto, led_erro : out std_logic;
        inc_estoque_A, inc_estoque_B : out std_logic;
        em_config_A, em_config_B : out std_logic
    );
end entity;

architecture rtl of controladora is
    type estado_t is (INIT, CONFIG_A, CONFIG_B, ESPERA, VERIFICA_ESTOQUE, ERRO_SEM_ESTOQUE,
                      VERIFICA_PRECO, SALDO_INSUFICIENTE, VENDE, TROCO, CANCELA);
    signal estado_atual, proximo_estado : estado_t;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            estado_atual <= INIT;
        elsif rising_edge(clk) then
            estado_atual <= proximo_estado;
        end if;
    end process;

    process(estado_atual, confirmar, cancelar, sel_prod,
            moeda_detectada, saldo_maior_igual_preco, saldo_zero, tem_estoque)
    begin
        proximo_estado <= estado_atual;
        ld_saldo <= '0';
        sel_op <= "00";
        ld_estoque_A <= '0';
        ld_estoque_B <= '0';
        libera_A <= '0';
        libera_B <= '0';
        devolve_moeda <= '0';
        led_pronto <= '0';
        led_erro <= '0';
        inc_estoque_A <= '0';
        inc_estoque_B <= '0';
        em_config_A <= '0';
        em_config_B <= '0';

        case estado_atual is
            when INIT =>
                proximo_estado <= CONFIG_A;

            when CONFIG_A =>
                em_config_A <= '1';
                if cancelar = '1' then
                    proximo_estado <= CONFIG_B;
                elsif confirmar = '1' then
                    inc_estoque_A <= '1';
                end if;

            when CONFIG_B =>
                em_config_B <= '1';
                if cancelar = '1' then
                    proximo_estado <= ESPERA;
                elsif confirmar = '1' then
                    inc_estoque_B <= '1';
                end if;

            when ESPERA =>
                led_pronto <= '1';
                if moeda_detectada = '1' then
                    ld_saldo <= '1';
                    sel_op <= "00";
                end if;
                if cancelar = '1' then
                    if saldo_zero = '0' then
                        proximo_estado <= CANCELA;
                    end if;
                elsif confirmar = '1' then
                    proximo_estado <= VERIFICA_ESTOQUE;
                end if;

            when VERIFICA_ESTOQUE =>
                if tem_estoque = '1' then
                    proximo_estado <= VERIFICA_PRECO;
                else
                    proximo_estado <= ERRO_SEM_ESTOQUE;
                end if;

            when ERRO_SEM_ESTOQUE =>
                led_erro <= '1';
                if moeda_detectada = '1' then
                    ld_saldo <= '1';
                    sel_op <= "00";
                end if;
                if cancelar = '1' then
                    if saldo_zero = '0' then
                        proximo_estado <= CANCELA;
                    else
                        proximo_estado <= ESPERA;
                    end if;
                end if;

            when VERIFICA_PRECO =>
                if saldo_maior_igual_preco = '1' then
                    proximo_estado <= VENDE;
                else
                    proximo_estado <= SALDO_INSUFICIENTE;
                end if;

            when SALDO_INSUFICIENTE =>
                led_erro <= '1';
                if moeda_detectada = '1' then
                    ld_saldo <= '1';
                    sel_op <= "00";
                    proximo_estado <= ESPERA;
                elsif cancelar = '1' then
                    if saldo_zero = '0' then
                        proximo_estado <= CANCELA;
                    else
                        proximo_estado <= ESPERA;
                    end if;
                end if;

            when VENDE =>
                ld_saldo <= '1';
                sel_op <= "01";
                if sel_prod = '1' then
                    ld_estoque_A <= '1';
                    libera_A <= '1';
                else
                    ld_estoque_B <= '1';
                    libera_B <= '1';
                end if;
                proximo_estado <= TROCO;

            when TROCO =>
                if saldo_zero = '0' then
                    ld_saldo <= '1';
                    sel_op <= "10";
                    devolve_moeda <= '1';
                    proximo_estado <= TROCO;
                else
                    proximo_estado <= ESPERA;
                end if;

            when CANCELA =>
                if saldo_zero = '0' then
                    ld_saldo <= '1';
                    sel_op <= "10";
                    devolve_moeda <= '1';
                    proximo_estado <= CANCELA;
                else
                    proximo_estado <= ESPERA;
                end if;
        end case;
    end process;
end architecture;
