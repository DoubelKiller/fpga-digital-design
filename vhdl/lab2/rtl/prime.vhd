-- Team report, listing 1. Intentionally reproduces the original high output at 1.
library ieee;
use ieee.std_logic_1164.all;

entity prime is
    port (number  : in  std_logic_vector(3 downto 0);
          isprime : out std_logic);
end prime;

architecture boole of prime is
begin
    isprime <= (((number(0) and not number(3)) or
                ((number(1) and not number(3)) and not number(2))) or
                 (not number(2) and number(1) and number(0))) or
                 (number(2) and not number(1) and number(0));
end boole;
