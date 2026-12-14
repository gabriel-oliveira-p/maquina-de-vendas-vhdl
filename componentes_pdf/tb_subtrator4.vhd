library ieee;
use ieee.std_logic_1164.all;

entity tb_subtrator4 is
end entity;

architecture teste of tb_subtrator4 is
    signal a, b : std_logic_vector(3 downto 0) := "0000";
    signal s : std_logic_vector(3 downto 0);
begin
    uut : entity work.subtrator4
        port map (
            a => a,
            b => b,
            s => s
        );

    process
    begin
        b <= "0001";
        a <= "0101";
        wait for 10 ns;
        a <= "0100";
        wait for 10 ns;
        a <= "0010";
        wait for 10 ns;
        a <= "0001";
        wait for 10 ns;
        wait;
    end process;
end architecture;
