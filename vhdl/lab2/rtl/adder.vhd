-- Team report, listing 7. A four-stage combinational carry chain.
library ieee;
use ieee.std_logic_1164.all;

entity adder is
    port (x, y : in  std_logic_vector(3 downto 0);
          s    : out std_logic_vector(4 downto 0));
end adder;

architecture struct of adder is
    signal m : std_logic_vector(2 downto 0);
    component full_adder
        port (A, B, C : in  std_logic;
              T, S    : out std_logic);
    end component;
begin
    gate1 : full_adder port map (A => x(0), B => y(0), C => '0',  T => m(0), S => s(0));
    gate2 : full_adder port map (A => x(1), B => y(1), C => m(0), T => m(1), S => s(1));
    gate3 : full_adder port map (A => x(2), B => y(2), C => m(1), T => m(2), S => s(2));
    gate4 : full_adder port map (A => x(3), B => y(3), C => m(2), T => s(4), S => s(3));
end struct;
