library ieee;
use ieee.std_logic_1164.all;

entity tb_mux_estoque is
end entity;

architecture teste of tb_mux_estoque is
    signal sel_prod : std_logic := '0';
    signal estoque_A, estoque_B : std_logic_vector(3 downto 0) := "0000";
    signal estoque : std_logic_vector(3 downto 0);
begin
    uut : entity work.mux_estoque
        port map (
            sel_prod => sel_prod,
            estoque_A => estoque_A,
            estoque_B => estoque_B,
            estoque => estoque
        );

    process
    begin
        estoque_A <= "0101"; estoque_B <= "0011";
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
