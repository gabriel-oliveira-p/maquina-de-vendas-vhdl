library ieee;
use ieee.std_logic_1164.all;

entity detector_zero is
    port (
        a : in std_logic_vector(7 downto 0);
        zero : out std_logic
    );
end entity;

architecture comportamento of detector_zero is
begin
    zero <= '1' when a = "00000000" else '0';
end architecture;
