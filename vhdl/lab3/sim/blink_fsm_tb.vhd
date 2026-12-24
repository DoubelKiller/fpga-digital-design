-- DTU 02138, Lab 3, Listing 2. Original 26-step waveform stimulus.
library ieee;
use ieee.std_logic_1164.all;

entity Blink_FSM_tb is
end Blink_FSM_tb;

architecture Behavioral of Blink_FSM_tb is
    signal T, H, Clock, Reset : std_logic := '0';
    signal Z0, Z1, Z2 : std_logic;

    component Blink_FSM is
        port (
            T, H, Clock, Reset : in  std_logic;
            Z2, Z1, Z0         : out std_logic
        );
    end component;
begin
    DUT : Blink_FSM
        port map (
            T => T, H => H, Clock => Clock, Reset => Reset,
            Z2 => Z2, Z1 => Z1, Z0 => Z0
        );

    Clock <= not Clock after 25 ns;
    process
    begin
        H <= '0'; T <= '0'; wait for 50 ns;
        H <= '0'; T <= '0'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '0'; wait for 50 ns;
        H <= '1'; T <= '0'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '0'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '0'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '0'; wait for 50 ns;
        H <= '0'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '1'; T <= '1'; wait for 50 ns;
        H <= '0'; T <= '0'; wait for 50 ns;
        wait;
    end process;
end Behavioral;
