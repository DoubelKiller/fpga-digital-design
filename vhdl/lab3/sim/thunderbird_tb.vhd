-- DTU 02138, Lab 3, Listing 8. Original waveform stimulus.
library ieee;
use ieee.std_logic_1164.all;

entity Thunderbird_tb is end;
architecture tb of Thunderbird_tb is
    signal R, L, H, B, clk, Res : std_logic := '0';
    signal L0, L1, L2, R0, R1, R2 : std_logic;
begin
    clk_gen : process
    begin
        clk <= '0'; wait for 10 ns;
        clk <= '1'; wait for 10 ns;
    end process;

    uut : entity work.Thunderbird
        port map (
            B => B, L => L, R => R, H => H, Reset => Res, Clock => clk,
            L0 => L0, L1 => L1, L2 => L2, R0 => R0, R1 => R1, R2 => R2
        );

    stim : process
    begin
        R <= '0'; L <= '0'; H <= '0'; B <= '0'; Res <= '0';
        wait for 50 ns;

        Res <= '1'; wait for 10 ns;
        Res <= '0';
        wait for 50 ns;

        L <= '1'; wait for 40 ns;
        L <= '0'; wait for 20 ns;

        R <= '1'; wait for 40 ns;
        R <= '0'; wait for 20 ns;

        H <= '1'; wait for 40 ns;
        H <= '0'; wait for 20 ns;

        B <= '1'; wait for 20 ns;
        B <= '0'; wait for 20 ns;

        L <= '1'; B <= '1'; wait for 40 ns;
        L <= '0'; B <= '0'; wait for 20 ns;

        R <= '1'; B <= '1'; wait for 40 ns;
        R <= '0'; B <= '0'; wait for 20 ns;

        H <= '1'; B <= '1'; wait for 40 ns;
        H <= '0'; B <= '0'; wait for 20 ns;

        L <= '1'; wait for 20 ns;
        L <= '0'; R <= '1'; wait for 20 ns;
        R <= '0'; wait for 20 ns;

        R <= '1'; wait for 20 ns;
        R <= '0'; L <= '1'; wait for 20 ns;
        L <= '0'; wait for 20 ns;

        L <= '1'; wait for 20 ns;
        H <= '1'; wait for 30 ns;
        L <= '0'; H <= '0'; wait for 20 ns;

        H <= '1'; wait for 20 ns;
        B <= '1'; wait for 20 ns;
        B <= '0'; wait for 20 ns;
        H <= '0'; wait for 20 ns;

        L <= '1'; R <= '1'; wait for 40 ns;
        L <= '0'; R <= '0'; wait for 20 ns;

        L <= '1'; R <= '1'; B <= '1'; wait for 40 ns;
        L <= '0'; R <= '0'; B <= '0'; wait for 20 ns;

        R <= '1'; wait for 15 ns;
        R <= '0'; wait for 20 ns;

        H <= '1'; wait for 15 ns;
        H <= '0'; wait for 20 ns;

        wait for 10 us;
        std.env.stop;
    end process;
end;
