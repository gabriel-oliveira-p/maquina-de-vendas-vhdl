library ieee;
use ieee.std_logic_1164.all;

entity estica_pulso is
    generic (
        CICLOS : natural := 25000000
    );
    port (
        clk     : in  std_logic;
        entrada : in  std_logic;
        saida   : out std_logic
    );
end entity;

architecture rtl of estica_pulso is
    signal cnt : natural range 0 to CICLOS := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if entrada = '1' then
                cnt <= CICLOS;
            elsif cnt > 0 then
                cnt <= cnt - 1;
            end if;
        end if;
    end process;

    saida <= '1' when cnt > 0 else '0';
end architecture;
