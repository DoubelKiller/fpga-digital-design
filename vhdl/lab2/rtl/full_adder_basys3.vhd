-- Portfolio adapter for the port names in the team's listing 5 XDC.
library ieee;
use ieee.std_logic_1164.all;

entity full_adder_basys3 is
    port (x, y, z : in  std_logic;
          c, s    : out std_logic);
end full_adder_basys3;

architecture board of full_adder_basys3 is
begin
    bit_adder : entity work.full_adder
        port map (A => x, B => y, C => z, T => c, S => s);
end board;
