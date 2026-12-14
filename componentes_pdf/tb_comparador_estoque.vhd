library ieee;
use ieee.std_logic_1164.all;

entity tb_comparador_estoque is
end entity;

architecture teste of tb_comparador_estoque is
    signal a : std_logic_vector(3 downto 0) := "0000";
    signal tem_estoque : std_logic;
begin
    uut : entity work.comparador_estoque
        port map (
            a => a,
            tem_estoque => tem_estoque
        );

    process
    begin
        a <= "0000";
        wait for 10 ns;
        a <= "0001";
        wait for 10 ns;
        a <= "0101";
        wait for 10 ns;
        a <= "0000";
        wait for 10 ns;
        wait;
    end process;
end architecture;
