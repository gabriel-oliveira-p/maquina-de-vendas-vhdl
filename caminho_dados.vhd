library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity caminho_dados is
    port (
        clk, reset : in std_logic;
        m25, m50, m100, sel_prod : in std_logic;
        ld_saldo : in std_logic;
        sel_op : in std_logic_vector(1 downto 0);
        ld_estoque_A, ld_estoque_B : in std_logic;
        inc_estoque_A, inc_estoque_B : in std_logic;
        moeda_detectada, saldo_maior_igual_preco, saldo_zero, tem_estoque : out std_logic;
        valor_troco, estoque_out : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of caminho_dados is
    signal valor_moeda : unsigned(7 downto 0);
    signal saldo : unsigned(7 downto 0) := (others => '0');
    signal estoque_A, estoque_B : unsigned(3 downto 0) := to_unsigned(0, 4);
    signal preco_atual : unsigned(7 downto 0);
    signal estoque_atual : unsigned(3 downto 0);
begin
    process(m25, m50, m100)
    begin
        valor_moeda <= (others => '0');
        if m25 = '1' then
            valor_moeda <= to_unsigned(1, 8);
        elsif m50 = '1' then
            valor_moeda <= to_unsigned(2, 8);
        elsif m100 = '1' then
            valor_moeda <= to_unsigned(4, 8);
        end if;
    end process;

    moeda_detectada <= m25 or m50 or m100;
    preco_atual <= to_unsigned(6, 8) when sel_prod = '1'
                   else to_unsigned(10, 8);
    estoque_atual <= estoque_A when sel_prod = '1' else estoque_B;

    saldo_maior_igual_preco <= '1' when saldo >= preco_atual else '0';
    saldo_zero <= '1' when saldo = 0 else '0';
    tem_estoque <= '1' when estoque_atual > 0 else '0';

    valor_troco <= std_logic_vector(saldo);
    estoque_out <= "0000" & std_logic_vector(estoque_atual);

    process(clk, reset)
    begin
        if reset = '1' then
            saldo <= (others => '0');
            estoque_A <= to_unsigned(0, 4);
            estoque_B <= to_unsigned(0, 4);
        elsif rising_edge(clk) then
            if ld_saldo = '1' then
                case sel_op is
                    when "00" => saldo <= saldo + valor_moeda;
                    when "01" => saldo <= saldo - preco_atual;
                    when "10" =>
                        if saldo > 0 then
                            saldo <= saldo - 1;
                        end if;
                    when others => null;
                end case;
            end if;

            if ld_estoque_A = '1' and estoque_A > 0 then
                estoque_A <= estoque_A - 1;
            elsif inc_estoque_A = '1' and estoque_A < 9 then
                estoque_A <= estoque_A + 1;
            end if;
            if ld_estoque_B = '1' and estoque_B > 0 then
                estoque_B <= estoque_B - 1;
            elsif inc_estoque_B = '1' and estoque_B < 9 then
                estoque_B <= estoque_B + 1;
            end if;
        end if;
    end process;
end architecture;
