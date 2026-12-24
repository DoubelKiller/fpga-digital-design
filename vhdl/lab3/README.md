# Sequential rear lights on a Basys 3

**Eduard Lych · DTU 02138 · Lab 3 · VHDL · November 2025**

What should the right lamps do when the driver brakes during a left turn? Our controller holds all three right lamps on while the left bank completes its sweep. A hazard request makes both banks flash together.

We built the controller in two stages. First we derived the equations for a manually clocked three-lamp indicator from a state table and Karnaugh maps. Then we combined two lamp banks with brake and hazard inputs, registered the board controls and divided the FPGA clock.

**My contribution.** I worked with two teammates on the diagrams, logic minimisation, VHDL, testbenches, constraints, simulation and report. Table 1 of the lab report credits all three of us for each task. We completed a supplied top-level wrapper. The automated checks below were added for this portfolio.

![A twelve-edge trace of left, left plus brake and hazard requests](../assets/rear-lights.svg)

*Each row shows the six LED outputs after one clock edge. Read down each group, then move right. The inner lamps are L0 and R0.*

## From two state bits to three lamps

Each bank stores the number of illuminated lamps in two flip-flops. The outputs depend on the registered state. In the [one-bank prototype](rtl/blink_fsm.vhd), a turn request starts a sweep that continues even after the request drops. Hazard can interrupt it on the next rising edge. Reset is synchronous.

```mermaid
flowchart TD
    A["00 · off · 000"] -->|"Turn"| B["01 · one · 001"]
    B -->|"Next edge"| C["10 · two · 011"]
    C -->|"Next edge"| D["11 · three · 111"]
    D -->|"Next edge"| A
    A -->|"Hazard"| D
    B -->|"Hazard"| D
```

The diagram omits the idle self-loop and reset paths. Lamp triples use bit order 2, 1, 0.

## How the two banks interact

The [six-lamp controller](rtl/thunderbird.vhd) has four state bits and **12 reachable states** when left and right are mutually exclusive. The two banks cannot both be midway through a sweep under that assumption. This excludes four of the 16 possible pairs.

These are the first four updates from all lamps off with each request held. Each cell shows **left / right**.

| Request | Edge 1 | Edge 2 | Edge 3 | Edge 4 |
| --- | --- | --- | --- | --- |
| Left | `001 / 000` | `011 / 000` | `111 / 000` | `000 / 000` |
| Left + brake | `001 / 111` | `011 / 111` | `111 / 111` | `000 / 111` |
| Brake | `111 / 111` | `111 / 111` | `111 / 111` | `111 / 111` |
| Hazard + brake | `111 / 111` | `000 / 000` | `111 / 111` | `000 / 000` |

### Timing on the board

The [top level](rtl/lab3top.vhd) samples the switches through [one register per input](rtl/input_synchronizer.vhd) at 100 MHz. Bit 24 of a [25-bit counter](rtl/clock_divider.vhd) clocks the state machine. Consecutive rising edges are **335.54432 ms apart** (2²⁵ cycles at 10 ns). A four-step turn repeats every **1.342 s**. A two-step hazard flash repeats every **0.671 s**. These periods follow from the design, without a board measurement.

A switch pulse between two controller edges can go unnoticed. For a revision, I would use one clock domain with a clock enable, two-stage input synchronisers and an explicit policy for short requests and simultaneous turns.

## Verification

| Check | Coverage and scope |
| --- | --- |
| [Original one-bank stimulus](sim/blink_fsm_tb.vhd) | 26 input intervals of 50 ns. Figure 4 records the original waveform. |
| [Original six-lamp stimulus](sim/thunderbird_tb.vhd) | Turns, braking, hazards, direction changes, conflicting inputs and short pulses. Figures 6 and 7 show the waveforms. |
| [New equation checks](tests/check_equations.py) | Passed 16 one-bank and 144 two-bank state/input cases. The script reads the Boolean expressions from the VHDL and compares them with the state table and a separate behavioural model. |
| [Synthesised logic simulation](../checks/netlist_tb.sv) | GHDL translated the controller cores to Verilog. Icarus Verilog passed all 16 + 144 transition cases, driving the cores directly and bypassing the board divider. |
| [New VHDL regression](tests/lab3_check_tb.vhd) | Drives both controllers from reset through their input ports. Checks the same 160 cases plus synchronous reset from each of the 16 starting states across the two designs. |

The 144 cases cover 12 reachable states × 3 directions (idle, left, right) × 2 brake levels × 2 hazard levels. The original waveform bench also drives both turn inputs high. Figure 5 gives no specified response for that combination, so the new regression excludes it.

Run from this directory with Python 3 and GHDL supporting VHDL-2008.

```sh
python3 tests/check_equations.py
ghdl -a --std=08 rtl/*.vhd sim/*.vhd tests/lab3_check_tb.vhd
ghdl -e --std=08 lab3top
ghdl -e --std=08 lab3_check_tb
ghdl -r --std=08 lab3_check_tb --assert-level=error
```

To inspect the original waveforms, run the following commands after analysis. Both benches drive the FSM directly at an accelerated rate.

```sh
ghdl -e --std=08 Blink_FSM_tb
ghdl -r --std=08 Blink_FSM_tb --stop-time=1300ns --vcd=blink.vcd
ghdl -e --std=08 Thunderbird_tb
ghdl -r --std=08 Thunderbird_tb --vcd=thunderbird.vcd
```

## Source record

The transcriptions preserve the logic and stimulus of the group report *Labøvelse 3*, 28 November 2025. Formatting, PDF line wraps and operator spacing were normalised. PDF page numbers include the cover.

| Source | Files and evidence |
| --- | --- |
| PDF pp. 2–3 | Table 1, the one-bank state table and Karnaugh maps (Figures 1–2). |
| PDF pp. 4–7 | Listings 1–3, prototype, stimulus and [manual-clock constraints](board/blink_fsm.xdc). Figure 5 gives the two-bank state diagram. |
| PDF pp. 8–11 | Listings 4–7, board wrapper, controller, input registers and divider. |
| PDF pp. 12–14 | Listings 8–9, testbench and [100 MHz board constraints](board/lab3top.xdc). |

For Vivado, select only the XDC file for the chosen top entity. The manual-clock design uses `Blink_FSM`. The two-bank design uses `lab3top`.

My earlier GitHub commits [Tunderbird](https://github.com/DoubelKiller/Lab3-Digital/commit/46aa863a202254400a4f8226de8ec595d135487d) and [Lab3top](https://github.com/DoubelKiller/Lab3-Digital/commit/d5dae97c38be86c4ccae19b25f2fb62caf91b783) date from November 2023. The older controller has the same output and next-state equations. The wrapper orders its external inputs differently, so this version follows Listing 4 and uses named port mappings.

[Back to all designs](../)
