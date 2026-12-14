library ieee;
use ieee.std_logic_1164.all;

entity mux3x1_8 is
    port (
        e0, e1, e2 : in std_logic_vector(7 downto 0);
        sel : in std_logic_vector(1 downto 0);
        y : out std_logic_vector(7 downto 0)
    );
end entity;

architecture comportamento of mux3x1_8 is
begin
    y <= e0 when sel = "00" else
         e1 when sel = "01" else
         e2;
end architecture;
