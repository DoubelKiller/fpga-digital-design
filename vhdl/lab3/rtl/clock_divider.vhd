-- DTU 02138, Lab 3, Listing 7. Bit 24 of a free-running binary counter.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity clock_divider is
    port (clk : in std_logic; Clock : out std_logic);
end clock_divider;

architecture rtl of clock_divider is
    signal cnt : unsigned(24 downto 0) := (others => '0');
begin
    process (clk)
    begin
        if rising_edge(clk) then
            cnt <= cnt + 1;
        end if;
    end process;
    Clock <= std_logic(cnt(24));
end rtl;
