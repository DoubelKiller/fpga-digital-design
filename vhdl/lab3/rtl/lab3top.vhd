-- DTU 02138, Lab 3, Listing 4. Completed course wrapper.
-- Based on the supplied lab3top template by Jens Sparso, October 2018.
-- Use named port associations. The 2023 copy on GitHub orders inputs differently.
library ieee;
use ieee.std_logic_1164.all;

entity lab3top is
    port (
        Res, clk, Brake, Left, Right, Hazard : in  std_logic;
        L0, L1, L2, R0, R1, R2              : out std_logic
    );
end lab3top;

architecture Structure of lab3top is
    signal Clock, B, L, R, H, Reset : std_logic := '0';

    component input_synchronizer is
        port (
            Clock, Brake, Left, Right, Hazard, Res : in  std_logic;
            B, L, R, H, Reset                      : out std_logic
        );
    end component;

    component clock_divider is
        port (clk : in std_logic; Clock : out std_logic);
    end component;

    component Thunderbird is
        port (
            B, L, R, H, Reset, Clock : in  std_logic;
            L0, L1, L2, R0, R1, R2  : out std_logic
        );
    end component;
begin
    input_synchronizer1 : input_synchronizer
        port map (
            Clock => clk, Brake => Brake, Left => Left, Right => Right,
            Hazard => Hazard, Res => Res,
            B => B, L => L, R => R, H => H, Reset => Reset
        );

    clock_manage : clock_divider
        port map (clk => clk, Clock => Clock);

    Thunderbirds : Thunderbird
        port map (
            Clock => Clock, Reset => Reset, B => B, L => L, R => R, H => H,
            L0 => L0, L1 => L1, L2 => L2, R0 => R0, R1 => R1, R2 => R2
        );
end Structure;
