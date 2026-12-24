-- Portfolio regression, separate from the original waveform testbenches.
-- Both DUTs receive an accelerated clock directly. No internal state forcing.
library ieee;
use ieee.std_logic_1164.all;

entity lab3_check_tb is end;

architecture checks of lab3_check_tb is
    subtype triple is std_logic_vector(2 downto 0);
    type lamp_table is array (0 to 3) of triple;
    constant lamps : lamp_table := ("000", "001", "011", "111");

    -- Figure 1. Columns represent HT = 00, 01, 10, 11.
    type blink_table is array (0 to 3, 0 to 3) of natural;
    constant blink_next : blink_table := (
        (0, 1, 3, 3), (2, 2, 3, 3), (3, 3, 3, 3), (0, 0, 0, 0)
    );

    -- Pair number = 4 * left phase + right phase.
    type state_list is array (natural range <>) of natural;
    constant pairs : state_list := (0, 1, 2, 3, 4, 7, 8, 11, 12, 13, 14, 15);
    type row is array (0 to 5) of natural;
    type pair_table is array (0 to 15) of row;
    -- Columns: neither, L, R, brake, brake+L, brake+R. Hazard overrides below.
    constant pair_next : pair_table := (
         0 => ( 0,  4,  1, 15,  7, 13),
         1 => ( 2,  2,  2, 15,  7, 14),
         2 => ( 3,  3,  3, 15,  7, 15),
         3 => ( 0,  4,  0, 15,  7, 12),
         4 => ( 8,  8,  8, 15, 11, 13),
         7 => ( 8,  8,  8, 15, 11, 12),
         8 => (12, 12, 12, 15, 15, 13),
        11 => (12, 12, 12, 15, 15, 12),
        12 => ( 0,  0,  1, 15,  3, 13),
        13 => ( 2,  2,  2, 15,  3, 14),
        14 => ( 3,  3,  3, 15,  3, 15),
        15 => ( 0,  0,  0, 15,  3, 12),
        others => (others => 0)
    );

    signal clk, rst, t, h, b, l, r : std_logic := '0';
    signal z, zl, zr : triple;

    function bit_if(condition : boolean) return std_logic is
    begin
        if condition then return '1'; end if;
        return '0';
    end function;
begin
    day1 : entity work.Blink_FSM
        port map (Clock => clk, Reset => rst, T => t, H => h,
                  Z2 => z(2), Z1 => z(1), Z0 => z(0));

    day2 : entity work.Thunderbird
        port map (Clock => clk, Reset => rst, B => b, H => h, L => l, R => r,
                  L2 => zl(2), L1 => zl(1), L0 => zl(0),
                  R2 => zr(2), R1 => zr(1), R0 => zr(0));

    sweep : process
        procedure tick is
        begin
            wait for 4 ns;
            clk <= '1';
            wait for 5 ns;
            clk <= '0';
            wait for 1 ns;
        end procedure;

        procedure clear is
        begin
            rst <= '1';
            t <= '0'; h <= '0'; l <= '0'; r <= '0'; b <= '0';
            tick;
            rst <= '0';
            assert z = "000" and zl = "000" and zr = "000"
                report "Synchronous reset did not clear the outputs" severity failure;
        end procedure;

        procedure check_pair(code : natural) is
        begin
            assert zl = lamps(code / 4) and zr = lamps(code mod 4)
                report "Expected left/right state " & integer'image(code)
                    & ", got " & to_string(zl) & "/" & to_string(zr)
                severity failure;
        end procedure;

        procedure reach(code : natural) is
            constant lp : natural := code / 4;
            constant rp : natural := code mod 4;
        begin
            clear;
            if code = 15 then
                b <= '1';
                tick;
            elsif lp = 0 or (lp = 3 and rp > 0) then
                -- Right sweep, with the opposite brake lamps on or off.
                b <= bit_if(lp = 3);
                r <= '1';
                for i in 1 to rp loop tick; end loop;
            else
                -- Left sweep, including the left-full/right-dark phase.
                b <= bit_if(rp = 3);
                l <= '1';
                for i in 1 to lp loop tick; end loop;
            end if;
            check_pair(code);
        end procedure;

        variable code, expected, checked : natural := 0;
    begin
        for phase in 0 to 3 loop
            for ht in 0 to 4 loop
                clear;
                t <= '1';
                for i in 1 to phase loop tick; end loop;
                assert z = lamps(phase) severity failure;
                if ht = 4 then
                    rst <= '1';
                    wait for 1 ns;
                    assert z = lamps(phase) report "Blink reset acted early" severity failure;
                    tick;
                    assert z = "000" severity failure;
                else
                    h <= bit_if(ht >= 2); t <= bit_if(ht mod 2 = 1);
                    tick;
                    assert z = lamps(blink_next(phase, ht))
                        report "Blink failed in phase " & integer'image(phase)
                            & " for HT index " & integer'image(ht) severity failure;
                    checked := checked + 1;
                end if;
            end loop;
        end loop;

        for idx in pairs'range loop
            code := pairs(idx);
            for request in 0 to 11 loop
                reach(code);
                h <= bit_if(request >= 6);
                b <= bit_if(request mod 6 >= 3);
                l <= bit_if(request mod 3 = 1);
                r <= bit_if(request mod 3 = 2);
                if request < 6 then
                    expected := pair_next(code)(request);
                elsif code = 15 then
                    expected := 0;
                else
                    expected := 15;
                end if;
                tick;
                check_pair(expected);
                checked := checked + 1;
            end loop;

            reach(code);
            rst <= '1';
            wait for 1 ns;
            check_pair(code);
            tick;
            check_pair(0);
        end loop;

        assert checked = 160 severity failure;
        report "Lab 3 passed: 16 blink + 144 paired transitions, 16 reset cases";
        std.env.finish;
        wait;
    end process;
end architecture;
