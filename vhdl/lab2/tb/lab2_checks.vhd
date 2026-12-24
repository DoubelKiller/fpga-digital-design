-- Portfolio verification, added after the original waveform benches.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity lab2_checks is end entity;

architecture verification of lab2_checks is
    signal number : std_logic_vector(3 downto 0);
    signal original_flag, revised_flag : std_logic;
    signal bits : std_logic_vector(2 downto 0);
    signal pair : std_logic_vector(1 downto 0);
    signal x, y : std_logic_vector(3 downto 0);
    signal result : std_logic_vector(4 downto 0);
begin
    original : entity work.prime
        port map (number => number, isprime => original_flag);
    revised : entity work.prime_corrected
        port map (number => number, isprime => revised_flag);
    one_bit : entity work.full_adder_basys3
        port map (x => bits(2), y => bits(1), z => bits(0), c => pair(1), s => pair(0));
    four_bits : entity work.adder
        port map (x => x, y => y, s => result);

    checks : process
        variable expected_flag : std_logic;
        variable ones : natural range 0 to 3;
    begin
        for n in 0 to 15 loop
            number <= std_logic_vector(to_unsigned(n, number'length));
            wait for 10 ns;
            case n is
                when 2 | 3 | 5 | 7 | 11 | 13 => expected_flag := '1';
                when others => expected_flag := '0';
            end case;
            if n = 1 then
                assert original_flag = '1'
                    report "Expected the original false positive at 1" severity failure;
            else
                assert original_flag = expected_flag
                    report "Unexpected original output at " & integer'image(n) severity failure;
            end if;
            assert revised_flag = expected_flag
                report "Incorrect revised output at " & integer'image(n) severity failure;
        end loop;
        report "Prime: original mismatch only at 1; corrected 16/16" severity note;

        for n in 0 to 7 loop
            bits <= std_logic_vector(to_unsigned(n, bits'length));
            wait for 10 ns;
            ones := n / 4 + (n / 2) mod 2 + n mod 2;
            assert pair = std_logic_vector(to_unsigned(ones, pair'length))
                report "Full adder mismatch at vector " & integer'image(n) severity failure;
        end loop;
        report "Full adder including board adapter: 8/8" severity note;

        for a in 0 to 15 loop
            for b in 0 to 15 loop
                x <= std_logic_vector(to_unsigned(a, x'length));
                y <= std_logic_vector(to_unsigned(b, y'length));
                wait for 10 ns;
                assert result = std_logic_vector(to_unsigned(a + b, result'length))
                    report "Four-bit adder mismatch at " & integer'image(a) & " + " &
                           integer'image(b) severity failure;
            end loop;
        end loop;
        report "Four-bit adder: 256/256" severity note;
        std.env.finish;
        wait;
    end process;
end architecture;
