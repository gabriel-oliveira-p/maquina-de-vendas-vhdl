library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bin_para_bcd is
    port (
        bin : in  std_logic_vector(12 downto 0);
        bcd : out std_logic_vector(15 downto 0)
    );
end entity;

architecture rtl of bin_para_bcd is
begin
    process(bin)
        variable s : unsigned(28 downto 0);
    begin
        s := (others => '0');
        s(12 downto 0) := unsigned(bin);
        for i in 0 to 12 loop
            for d in 0 to 3 loop
                if s(16 + 4*d downto 13 + 4*d) > 4 then
                    s(16 + 4*d downto 13 + 4*d) := s(16 + 4*d downto 13 + 4*d) + 3;
                end if;
            end loop;
            s := s(27 downto 0) & '0';
        end loop;
        bcd <= std_logic_vector(s(28 downto 13));
    end process;
end architecture;
