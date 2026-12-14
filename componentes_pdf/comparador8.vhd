library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparador8 is
    port (
        a, b : in std_logic_vector(7 downto 0);
        maior_igual : out std_logic
    );
end entity;

architecture comportamento of comparador8 is
begin
    maior_igual <= '1' when unsigned(a) >= unsigned(b) else '0';
end architecture;
