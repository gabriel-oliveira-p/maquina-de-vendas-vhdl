library ieee;
use ieee.std_logic_1164.all;

entity tb_registrador8 is
end entity;

architecture teste of tb_registrador8 is
    signal clk : std_logic := '0';
    signal reset : std_logic := '0';
    signal en : std_logic := '0';
    signal d : std_logic_vector(7 downto 0) := "00000000";
    signal q : std_logic_vector(7 downto 0);
begin
    uut : entity work.registrador8
        port map (
            clk => clk,
            reset => reset,
            en => en,
            d => d,
            q => q
        );

    clk <= not clk after 5 ns;

    process
    begin
        reset <= '1'; en <= '0'; d <= "00000000";
        wait for 12 ns;
        reset <= '0'; en <= '1'; d <= "00000101";
        wait for 10 ns;
        en <= '0'; d <= "00001111";
        wait for 10 ns;
        wait;
    end process;
end architecture;
