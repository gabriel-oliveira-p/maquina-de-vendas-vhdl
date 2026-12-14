library ieee;
use ieee.std_logic_1164.all;

entity tb_detector_zero is
end entity;

architecture teste of tb_detector_zero is
    signal a : std_logic_vector(7 downto 0) := "00000000";
    signal zero : std_logic;
begin
    uut : entity work.detector_zero
        port map (
            a => a,
            zero => zero
        );

    process
    begin
        a <= "00000000";
        wait for 10 ns;
        a <= "00000001";
        wait for 10 ns;
        a <= "00000110";
        wait for 10 ns;
        a <= "00001001";
        wait for 10 ns;
        a <= "00000000";
        wait for 10 ns;
        wait;
    end process;
end architecture;
