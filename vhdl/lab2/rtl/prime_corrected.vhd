-- Portfolio revision. The first term of listing 1 covered 1, 3, 5 and 7.
-- Requiring bit 1 retains 3 and 7. The final term still covers 5 and 13.
library ieee;
use ieee.std_logic_1164.all;

entity prime_corrected is
    port (number  : in  std_logic_vector(3 downto 0);
          isprime : out std_logic);
end prime_corrected;

architecture boole of prime_corrected is
begin
    isprime <= (number(0) and not number(3) and number(1)) or
               (number(1) and not number(3) and not number(2)) or
               (not number(2) and number(1) and number(0)) or
               (number(2) and not number(1) and number(0));
end boole;
