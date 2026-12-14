library ieee;
use ieee.std_logic_1164.all;

entity tb_codif_moeda is
end entity;

architecture teste of tb_codif_moeda is
    signal m25, m50, m100 : std_logic := '0';
    signal valor : std_logic_vector(7 downto 0);
    signal moeda_detectada : std_logic;
begin
    uut : entity work.codif_moeda
        port map (
            m25 => m25,
            m50 => m50,
            m100 => m100,
            valor => valor,
            moeda_detectada => moeda_detectada
        );

    process
    begin
        m25 <= '0'; m50 <= '0'; m100 <= '0';
        wait for 10 ns;
        m25 <= '1';
        wait for 10 ns;
        m25 <= '0'; m50 <= '1';
        wait for 10 ns;
        m50 <= '0'; m100 <= '1';
        wait for 10 ns;
        m100 <= '0';
        wait for 10 ns;
        wait;
    end process;
end architecture;
