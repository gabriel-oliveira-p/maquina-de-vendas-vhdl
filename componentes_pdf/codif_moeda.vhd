library ieee;
use ieee.std_logic_1164.all;

entity codif_moeda is
    port (
        m25, m50, m100 : in std_logic;
        valor : out std_logic_vector(7 downto 0);
        moeda_detectada : out std_logic
    );
end entity;

architecture comportamento of codif_moeda is
begin
    valor <= "00000001" when m25 = '1' else
             "00000010" when m50 = '1' else
             "00000100" when m100 = '1' else
             "00000000";
    moeda_detectada <= m25 or m50 or m100;
end architecture;
