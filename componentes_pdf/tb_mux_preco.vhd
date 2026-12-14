library ieee;
use ieee.std_logic_1164.all;

entity tb_mux_preco is
end entity;

architecture teste of tb_mux_preco is
    signal sel_prod : std_logic := '0';
    signal preco_A, preco_B : std_logic_vector(7 downto 0) := "00000000";
    signal preco_out : std_logic_vector(7 downto 0);
begin
    uut : entity work.mux_preco port map (sel_prod, preco_A, preco_B, preco_out);

    process
    begin
        preco_A <= "00000110";
        preco_B <= "00001010";
        sel_prod <= '1';
        wait for 10 ns;
        sel_prod <= '0';
        wait for 10 ns;
        sel_prod <= '1';
        wait for 10 ns;
        sel_prod <= '0';
        wait for 10 ns;
        wait;
    end process;
end architecture;
