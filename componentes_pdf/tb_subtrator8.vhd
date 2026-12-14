library ieee;
use ieee.std_logic_1164.all;

entity tb_subtrator8 is
end entity;

architecture teste of tb_subtrator8 is
    signal a, b : std_logic_vector(7 downto 0) := "00000000";
    signal s : std_logic_vector(7 downto 0);
begin
    uut : entity work.subtrator8
        port map (
            a => a,
            b => b,
            s => s
        );

    process
    begin
        a <= "00000000"; b <= "00000000";
        wait for 10 ns;
        a <= "00001001"; b <= "00000110";
        wait for 10 ns;
        a <= "00000110"; b <= "00000110";
        wait for 10 ns;
        a <= "00000011"; b <= "00000001";
        wait for 10 ns;
        a <= "00000001"; b <= "00000001";
        wait for 10 ns;
        wait;
    end process;
end architecture;
