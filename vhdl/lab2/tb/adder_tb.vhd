-- Team report, listing 9. Stimulus for the waveform in figure 4.
library ieee;
use ieee.std_logic_1164.all;

entity adder_tb is end adder_tb;

architecture behavioral of adder_tb is
    component adder is
        port (x, y : in  std_logic_vector(3 downto 0);
              s    : out std_logic_vector(4 downto 0));
    end component;
    signal x_in, y_in : std_logic_vector(3 downto 0);
    signal s_out      : std_logic_vector(4 downto 0);
begin
    dut : adder port map (x => x_in, y => y_in, s => s_out);

    test_process : process
    begin
        x_in <= "0000"; y_in <= "0000"; wait for 50 ns; -- 0 + 0 = 00000
        x_in <= "0010"; y_in <= "0011"; wait for 50 ns; -- 2 + 3 = 00101
        x_in <= "0100"; y_in <= "0101"; wait for 50 ns; -- 4 + 5 = 01001
        x_in <= "0111"; y_in <= "1000"; wait for 50 ns; -- 7 + 8 = 01111
        x_in <= "1111"; y_in <= "1111"; wait for 50 ns; -- 15 + 15 = 11110
        wait;
    end process;
end behavioral;
