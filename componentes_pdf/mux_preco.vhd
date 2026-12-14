library ieee;
use ieee.std_logic_1164.all;

entity mux_preco is
    port (
        sel_prod : in std_logic;
        preco_A : in std_logic_vector(7 downto 0);
        preco_B : in std_logic_vector(7 downto 0);
        preco_out : out std_logic_vector(7 downto 0)
    );
end entity;

architecture comportamento of mux_preco is
begin
    preco_out <= preco_A when sel_prod = '1' else preco_B;
end architecture;
