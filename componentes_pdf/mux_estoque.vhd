library ieee;
use ieee.std_logic_1164.all;

entity mux_estoque is
    port (
        sel_prod : in std_logic;
        estoque_A : in std_logic_vector(3 downto 0);
        estoque_B : in std_logic_vector(3 downto 0);
        estoque : out std_logic_vector(3 downto 0)
    );
end entity;

architecture comportamento of mux_estoque is
begin
    estoque <= estoque_A when sel_prod = '1' else estoque_B;
end architecture;
