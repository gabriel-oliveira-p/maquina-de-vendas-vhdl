library ieee;
use ieee.std_logic_1164.all;

entity tb_comparador8 is
end entity;

architecture teste of tb_comparador8 is
    signal a, b : std_logic_vector(7 downto 0) := "00000000";
    signal maior_igual : std_logic;
begin
    uut : entity work.comparador8
        port map (
            a => a,
            b => b,
            maior_igual => maior_igual
        );

    process
    begin
        b <= "00001010";
        a <= "00000000";
        wait for 10 ns;
        a <= "00001001";
        wait for 10 ns;
        a <= "00001010";
        wait for 10 ns;
        a <= "00001011";
        wait for 10 ns;
        a <= "00001101";
        wait for 10 ns;
        b <= "00000110";
        a <= "00000101";
        wait for 10 ns;
        a <= "00000110";
        wait for 10 ns;
        wait;
    end process;
end architecture;
