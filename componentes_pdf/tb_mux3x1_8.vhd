library ieee;
use ieee.std_logic_1164.all;

entity tb_mux3x1_8 is
end entity;

architecture teste of tb_mux3x1_8 is
    signal e0, e1, e2 : std_logic_vector(7 downto 0) := "00000000";
    signal sel : std_logic_vector(1 downto 0) := "00";
    signal y : std_logic_vector(7 downto 0);
begin
    uut : entity work.mux3x1_8
        port map (
            e0 => e0,
            e1 => e1,
            e2 => e2,
            sel => sel,
            y => y
        );

    process
    begin
        e0 <= "00000111"; e1 <= "00000011"; e2 <= "00001000";
        sel <= "00";
        wait for 10 ns;
        sel <= "01";
        wait for 10 ns;
        sel <= "10";
        wait for 10 ns;
        sel <= "00";
        wait for 10 ns;
        wait;
    end process;
end architecture;
