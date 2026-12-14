library ieee;
use ieee.std_logic_1164.all;

entity debounce_pulso is
    generic (
        ATIVO_BAIXO : boolean := false;
        CICLOS      : natural := 500000
    );
    port (
        clk, rst : in  std_logic;
        entrada  : in  std_logic;
        pulso    : out std_logic;
        nivel    : out std_logic
    );
end entity;

architecture rtl of debounce_pulso is
    signal s1, s2, estavel, anterior : std_logic := '0';
    signal cnt : natural range 0 to CICLOS := 0;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if ATIVO_BAIXO then
                s1 <= not entrada;
            else
                s1 <= entrada;
            end if;
            s2 <= s1;

            if rst = '1' then
                estavel  <= s2;
                anterior <= s2;
                cnt      <= 0;
            else
                anterior <= estavel;
                if s2 = estavel then
                    cnt <= 0;
                elsif cnt = CICLOS then
                    estavel <= s2;
                    cnt     <= 0;
                else
                    cnt <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    pulso <= estavel and (not anterior);
    nivel <= estavel;
end architecture;
