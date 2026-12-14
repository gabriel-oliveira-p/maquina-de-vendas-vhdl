library ieee;
use ieee.std_logic_1164.all;

entity tb_maquina_vendas_de10 is
end entity;

architecture sim of tb_maquina_vendas_de10 is
    signal clk  : std_logic := '0';
    signal KEY  : std_logic_vector(1 downto 0) := "11";
    signal SW   : std_logic_vector(9 downto 0) := (others => '0');
    signal LEDR : std_logic_vector(9 downto 0);
    signal HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : std_logic_vector(7 downto 0);
    constant Tclk : time := 20 ns;
begin
    clk <= not clk after Tclk/2;

    DUT : entity work.maquina_vendas_de10
        generic map (CICLOS_DEBOUNCE => 4, CICLOS_LED => 10, CICLOS_POR => 5)
        port map (MAX10_CLK1_50 => clk, KEY => KEY, SW => SW, LEDR => LEDR,
                  HEX0 => HEX0, HEX1 => HEX1, HEX2 => HEX2,
                  HEX3 => HEX3, HEX4 => HEX4, HEX5 => HEX5);

    estimulos : process
    begin
        wait for 20*Tclk;

        assert HEX5 = x"88" and HEX4 = x"C0" and HEX3 = x"FF"
            report "ERRO: configuracao de A deveria mostrar A, estoque 0, valor apagado." severity error;
        for i in 1 to 5 loop
            KEY(1) <= '0'; wait for 30*Tclk; KEY(1) <= '1'; wait for 30*Tclk;
        end loop;
        assert HEX4 = x"92" report "ERRO: estoque A deveria ser 5 apos 5 cliques." severity error;

        SW(3) <= '1'; wait for 30*Tclk; SW(3) <= '0'; wait for 30*Tclk;
        assert HEX5 = x"83" and HEX4 = x"C0"
            report "ERRO: configuracao de B deveria mostrar b e estoque 0." severity error;
        for i in 1 to 5 loop
            KEY(1) <= '0'; wait for 30*Tclk; KEY(1) <= '1'; wait for 30*Tclk;
        end loop;
        assert HEX4 = x"92" report "ERRO: estoque B deveria ser 5 apos 5 cliques." severity error;

        SW(3) <= '1'; wait for 30*Tclk; SW(3) <= '0'; wait for 30*Tclk;

        SW(4) <= '1';
        wait for 30*Tclk;
        assert HEX5 = x"88" report "ERRO: HEX5 deveria mostrar A." severity error;
        assert HEX4 = x"92" report "ERRO: estoque inicial deveria ser 5." severity error;

        SW(2) <= '1'; wait for 30*Tclk; SW(2) <= '0'; wait for 30*Tclk;
        SW(2) <= '1'; wait for 30*Tclk; SW(2) <= '0'; wait for 30*Tclk;
        assert HEX3 = x"FF" report "ERRO: HEX3 deveria estar apagado." severity error;
        assert HEX2 = x"24" report "ERRO: saldo deveria ser 2.00 (HEX2)." severity error;
        assert HEX1 = x"C0" and HEX0 = x"C0" report "ERRO: centavos deveriam ser 00." severity error;

        KEY(1) <= '0'; wait for 30*Tclk; KEY(1) <= '1'; wait for 30*Tclk;
        assert HEX4 = x"99" report "ERRO: estoque deveria ser 4 apos a venda." severity error;
        assert HEX2 = x"40" and HEX1 = x"C0" and HEX0 = x"C0"
            report "ERRO: saldo deveria ser 0.00 apos o troco." severity error;

        SW(9) <= '1'; wait for 30*Tclk;
        assert HEX2 = x"40" and HEX1 = x"92" and HEX0 = x"C0"
            report "ERRO: ultimo troco deveria ser 0.50." severity error;

        report "Fim da simulacao." severity note;
        wait;
    end process;
end architecture;
