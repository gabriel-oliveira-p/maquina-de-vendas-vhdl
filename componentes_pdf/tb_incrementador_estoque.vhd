library ieee;
use ieee.std_logic_1164.all;

entity tb_incrementador_estoque is
end entity;

architecture teste of tb_incrementador_estoque is
    signal a : std_logic_vector(3 downto 0) := "0000";
    signal s : std_logic_vector(3 downto 0);
begin
    uut : entity work.incrementador_estoque
        port map (
            a => a,
            s => s
        );

    process
    begin
        a <= "0000";
        wait for 10 ns;

        a <= "0100";
        wait for 10 ns;

        a <= "1000";
        wait for 10 ns;

        a <= "1001";
        wait for 10 ns;

        wait;
    end process;
end architecture;
