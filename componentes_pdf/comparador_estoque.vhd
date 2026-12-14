library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity comparador_estoque is
    port (
        a : in std_logic_vector(3 downto 0);
        tem_estoque : out std_logic
    );
end entity;

architecture comportamento of comparador_estoque is
begin
    tem_estoque <= '1' when unsigned(a) > 0 else '0';
end architecture;
