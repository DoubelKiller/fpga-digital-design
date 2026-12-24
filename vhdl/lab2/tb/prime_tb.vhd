-- Team report, listing 3. Stimulus for the waveform in figure 1.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity prime_tb is end prime_tb;

architecture behavioral of prime_tb is
    component prime is
        port (number  : in  std_logic_vector(3 downto 0);
              isprime : out std_logic);
    end component;
    signal input  : std_logic_vector(3 downto 0);
    signal output : std_logic;
begin
    dut : prime port map (number => input, isprime => output);

    test_process : process
    begin
        input <= "0000"; wait for 10 ns;
        input <= "0001"; wait for 10 ns;
        input <= "0010"; wait for 10 ns;
        input <= "0011"; wait for 10 ns;
        input <= "0100"; wait for 10 ns;
        input <= "0101"; wait for 10 ns;
        input <= "0110"; wait for 10 ns;
        input <= "0111"; wait for 10 ns;
        input <= "1000"; wait for 10 ns;
        input <= "1001"; wait for 10 ns;
        input <= "1010"; wait for 10 ns;
        input <= "1011"; wait for 10 ns;
        input <= "1100"; wait for 10 ns;
        input <= "1101"; wait for 10 ns;
        input <= "1110"; wait for 10 ns;
        input <= "1111"; wait for 10 ns;
        std.env.stop(0);
    end process;
end behavioral;
