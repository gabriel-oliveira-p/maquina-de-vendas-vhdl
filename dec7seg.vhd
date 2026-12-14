library ieee;
use ieee.std_logic_1164.all;

entity dec7seg is
    port (
        digito : in  std_logic_vector(3 downto 0);
        ponto  : in  std_logic;
        seg    : out std_logic_vector(7 downto 0)
    );
end entity;

architecture rtl of dec7seg is
    signal codigo : std_logic_vector(6 downto 0);
begin
    with digito select
        codigo <= "0111111" when "0000",
                  "0000110" when "0001",
                  "1011011" when "0010",
                  "1001111" when "0011",
                  "1100110" when "0100",
                  "1101101" when "0101",
                  "1111101" when "0110",
                  "0000111" when "0111",
                  "1111111" when "1000",
                  "1101111" when "1001",
                  "1110111" when "1010",
                  "1111100" when "1011",
                  "0000000" when others;

    seg <= not (ponto & codigo);
end architecture;
