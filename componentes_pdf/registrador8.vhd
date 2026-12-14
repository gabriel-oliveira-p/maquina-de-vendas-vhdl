library ieee;
use ieee.std_logic_1164.all;

entity registrador8 is
    port (
        clk, reset, en : in std_logic;
        d : in std_logic_vector(7 downto 0);
        q : out std_logic_vector(7 downto 0)
    );
end entity;

architecture comportamento of registrador8 is
begin
    process (clk, reset)
    begin
        if reset = '1' then
            q <= "00000000";
        elsif rising_edge(clk) then
            if en = '1' then
                q <= d;
            end if;
        end if;
    end process;
end architecture;
