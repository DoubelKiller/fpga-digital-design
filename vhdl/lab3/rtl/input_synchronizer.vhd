-- DTU 02138, Lab 3, Listing 6. One register per input.
library ieee;
use ieee.std_logic_1164.all;

entity input_synchronizer is
    port (
        clock, Brake, Left, Right, Hazard, Res : in  std_logic;
        B, L, R, H, Reset                      : out std_logic
    );
end input_synchronizer;

architecture Structure of input_synchronizer is
begin
    process (clock)
    begin
        if rising_edge(clock) then
            Reset <= Res;
            B <= Brake;
            L <= Left;
            R <= Right;
            H <= Hazard;
        end if;
    end process;
end Structure;
