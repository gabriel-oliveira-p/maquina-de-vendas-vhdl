library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity incrementador_estoque is
    port (
        a : in std_logic_vector(3 downto 0);
        s : out std_logic_vector(3 downto 0)
    );
end entity;

architecture comportamento of incrementador_estoque is
begin
    s <= std_logic_vector(unsigned(a) + 1) when unsigned(a) < 9 else a;
end architecture;
