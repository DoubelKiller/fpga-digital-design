-- DTU 02138, Lab 3, Listing 1. One turn indicator, manually clocked.
library ieee;
use ieee.std_logic_1164.all;

entity Blink_FSM is
    port (
        T, H, Clock, Reset : in  std_logic;
        Z2, Z1, Z0         : out std_logic
    );
end Blink_FSM;

architecture Behavioral of Blink_FSM is
    signal y1, y0           : std_logic := '0';
    signal y1_next, y0_next : std_logic;
begin
    Z2 <= y0 and y1;
    Z1 <= y1;
    Z0 <= y1 or y0;

    y0_next <= (y1 and not(y0)) or (not(y1) and H) or (not(y0) and T);
    y1_next <= (y1 and not(y0)) or (not(y1) and y0) or (not(y1) and H);

    process (Clock, Reset)
    begin
        if rising_edge(Clock) then
            if Reset = '1' then
                y1 <= '0';
                y0 <= '0';
            else
                y1 <= y1_next;
                y0 <= y0_next;
            end if;
        end if;
    end process;
end Behavioral;
