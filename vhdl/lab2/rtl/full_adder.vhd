-- Team report, listing 4. C is carry-in, T is carry-out.
library ieee;
use ieee.std_logic_1164.all;

entity full_adder is
    port (A, B, C : in  std_logic;
          T, S    : out std_logic);
end full_adder;

architecture Ligninger of full_adder is
begin
    S <= (A xor B) xor C;
    T <= (A and B) or (B and C) or (A and C);
end Ligninger;
