# Digital Electronics 1

**[Eduard Lych](https://github.com/DoubelKiller) · Technical University of Denmark · DTU 02138 · Autumn 2025**

A driver turns left, brakes and then switches on the hazard lights. Which of the six lamps should light up at each step? Our team built a VHDL controller for this sequence on a Basys 3 FPGA. We also built a four-bit adder and a number classifier, then explored the timing and area costs of different logic designs.

[Project files](README.md) · [Rear light controller](lab3) · [Arithmetic circuits](lab2) · [Reproduce the checks](README.md#run-the-tests)

![Simulation of a left turn, a left turn while braking, then hazard lights](assets/rear-lights.svg)

*Each row shows one controller update. The two banks mirror each other, with bit 0 closest to the centre. The image comes from a simulation of the synthesised logic.*

## Designing the lamp sequence

I worked with two teammates on the state diagrams, Karnaugh maps, VHDL, testbenches, pin constraints and simulation. We started with a manually clocked bank of three LEDs. Two state bits encode how many lamps are on, so each output pattern follows directly from the registered state.

| Phase | State bits | Lamps, outer to inner |
| --- | --- | --- |
| Idle | 00 | 000 |
| First lamp | 01 | 001 |
| First two lamps | 10 | 011 |
| All three lamps | 11 | 111 |

The [two-bank design](lab3/rtl/thunderbird.vhd) adds braking and hazard requests. During a left turn with the brake held, the right bank stays lit while the left bank continues its sweep. Edge 8 is the useful test. The left bank must clear even though the brake remains asserted. The hazard request then drives the two banks together.

```mermaid
flowchart TD
    SW["Turn, brake, hazard and reset switches"] --> I["One input register per switch"]
    C["100 MHz board clock"] --> I
    C --> D["25-bit counter"]
    D -->|"Bit 24"| F["Paired state machine"]
    I --> F
    F --> L["Left LEDs"]
    F --> R["Right LEDs"]
```

The [board wrapper](lab3/rtl/lab3top.vhd) samples the controls at 100 MHz. Rising edges of counter bit 24 arrive every 2²⁵ input cycles, or **335.54 ms**. A four-step turn therefore repeats every **1.34 s**. This follows from the divider and the [10 ns clock constraint](lab3/board/lab3top.xdc).

Four state bits allow 16 pairs of lamp patterns. Under the lab assumption that left and right requests cannot coincide, both sides cannot be partway through a sweep at once. That leaves **12 reachable pairs**. For each pair, the new regression tries three direction choices, two brake levels and two hazard levels. All **144 cases** passed. The test drives the controller clock directly. On a future board revision I would replace the divided clock with a clock enable and use two-stage input synchronisers.

## Checking a carry all the way to the LEDs

We connected two groups of four switches to a chain of [four full adders](lab2/rtl/adder.vhd). The first stage receives a zero carry. Each subsequent stage receives the previous carry. Five LEDs expose the complete result, including the final carry.

| <img src="lab2/board/sum-8.jpg" alt="Basys 3 switches and LEDs showing a sum of eight" width="360"> | <img src="lab2/board/sum-10.jpg" alt="Basys 3 switches and LEDs showing a sum of ten" width="360"> |
| --- | --- |
| **3 + 5 = 8** · 01000 | **9 + 1 = 10** · 01010 |

*Original board photographs from Lab 2, Figure 5.*

The five examples in our original adder testbench included 15 + 15. The portfolio check covers **all 256 pairs**. Of these, 120 require the fifth LED. A revealing example is 15 + 1. With only the four sum bits visible, the result would look exactly like zero.

## When the truth table is wrong

Our [prime detector](lab2/rtl/prime.vhd) matched every row in the original four-bit table. An independent trial-division check exposed one false positive. Both the table and the circuit classified 1 as prime.

The first product term matched 1, 3, 5 and 7. Adding a condition on bit 1 narrows it to 3 and 7, while a different term still covers 5. The [revised circuit](lab2/rtl/prime_corrected.vhd) changes one output and matches the mathematical reference on **16 of 16 inputs**. Both versions remain available for comparison.

## What the written designs added

| Coursework | Design decision | Evidence |
| --- | --- | --- |
| [Set 1](logic) | Removed a redundant branch from a four-input network. | All 16 inputs agree. In the course model, area fell from 17 to 6 units and delay from 2.70 to 1.70 ns. |
| [Set 2](logic) | Added a consensus term to a latch to cover a static hazard. | All eight steady-state input combinations agree. The check does not measure transient pulse width. |
| [Set 3](designs) | Computed both upper sums of an eight-bit carry-select adder in parallel. | The Python reference model matches integer addition for 131,072 operand and carry combinations. |
| [Set 4](designs) | Grouped equivalent states in a Moore controller. | The submitted design used five states. A fresh partition-refinement check reduces seven defined states to four and preserves all 14 transitions. |

## Authorship and verification

Our reports credit the three-person team. Lab 3, Table 1, explicitly records shared work on all seven activities. My earlier GitHub commits for the [controller](https://github.com/DoubelKiller/Lab3-Digital/commit/46aa863a202254400a4f8226de8ec595d135487d) and [top level](https://github.com/DoubelKiller/Lab3-Digital/commit/d5dae97c38be86c4ccae19b25f2fb62caf91b783) date to 2023. The source folders follow the 2025 reports and preserve the group implementation.

The new checks, corrected classifier, one-bit pin adapter and additional state reduction belong to this portfolio review. GHDL analysed the VHDL and synthesised the logic. Icarus Verilog simulated the exported cores with an [independent testbench](checks/netlist_tb.sv). Timing figures are calculations from the designs. The original photos document the board tests performed during the course.
