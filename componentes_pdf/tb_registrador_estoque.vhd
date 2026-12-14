library ieee;
use ieee.std_logic_1164.all;

entity tb_registrador_estoque is
end entity;

architecture teste of tb_registrador_estoque is
    signal clk, reset, en : std_logic := '0';
    signal d, q : std_logic_vector(3 downto 0) := "0000";
begin
    uut : entity work.registrador_estoque port map (clk, reset, en, d, q);

    clk <= not clk after 5 ns;

    process
    begin
        reset <= '1'; en <= '0'; d <= "0000";
        wait for 12 ns;
        reset <= '0'; en <= '1'; d <= "0100";
        wait for 10 ns;
        en <= '0'; d <= "1111";
        wait for 10 ns;
        wait;
    end process;
end architecture;
