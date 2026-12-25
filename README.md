# FPGA design and verification

[![Automated checks](https://github.com/DoubelKiller/fpga-digital-design/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/DoubelKiller/fpga-digital-design/actions/workflows/ci.yml) · [Engineering portfolio](https://github.com/DoubelKiller)

**[Eduard Lych](https://github.com/DoubelKiller) · Technical University of Denmark · Basys 3**

A brake signal arrives partway through a turn. A customer holds the Buy button while taking the last can. In both designs, getting the next clock edge right matters as much as getting the final output right.

[Rear lights and arithmetic](vhdl/CASE-STUDY.md) · [Vending machine](vending-machine/CASE-STUDY.md) · [Run the checks](#run-the-checks) · [Original Lab3-Digital repository](https://github.com/DoubelKiller/Lab3-Digital)

## A left turn under braking

![Six simulated lamp outputs during a turn, braking and hazards](vhdl/assets/rear-lights.svg)

Read down each panel. On **edge 8**, the left bank goes dark to finish its sweep. The right bank stays lit because the driver is still braking. The [six-lamp controller](vhdl/lab3/rtl/thunderbird.vhd) has 12 reachable states when the two turn requests are mutually exclusive. The [testbench](vhdl/lab3/tests/lab3_check_tb.vhd) tries 12 input combinations from each state.

## Selling the last can

![Credit, inventory and alarm signals for a held button, an empty machine and a refill](vending-machine/assets/last-can.svg)

Holding Buy takes the balance from **10 kr to 6 kr** exactly once. A second press raises the alarm. Refilling restores the 14 inventory LEDs and leaves the balance at 6 kr. The [machine test](vending-machine/verification/machine_tb.sv) reaches this state through coin and button inputs. Try the same sequence in the [offline demo](vending-machine/README.md#try-it-in-a-browser).

## Two bugs hidden by passing tests

| What passed | What the next check caught | Change |
| --- | --- | --- |
| The four-bit prime detector matched its truth table. | The table and circuit both classified 1 as prime. An independent arithmetic check caught the error. | [Corrected VHDL](vhdl/lab2/rtl/prime_corrected.vhd) agrees on all 16 inputs. |
| All four display digits were correct after settling. | At the first clock of a new slot, the original decoder could show the previous digit. | [Aligning the position and data registers](vending-machine/revision/AlignedDisplay.scala) passed 38,400 samples in the [Chisel display tests](vending-machine/verification/DisplaySpec.scala). |

## Run the checks

From the repository root, with Make, Python 3 and Icarus Verilog (`iverilog` and `vvp`) on the path, run

```sh
make check
```

| Command | Scope |
| --- | --- |
| `make check` | Python checks of VHDL equations and coursework models, including 144 paired lamp transitions and 256 adder inputs. Icarus runs the checked-in Verilog through 48,000 purchase decisions, 200 coin updates and a full transaction sequence. |
| `make sim` | Two self-checking VHDL-2008 benches using GHDL. |
| `make -C vending-machine test` | Four Chisel display tests and the original waveform driver using JDK 21 and sbt 1.10.7. |

[GitHub Actions](.github/workflows/ci.yml) runs all three commands on pushes and pull requests. The Chisel job reproduces the one-clock mismatch in the original display, checks the revised display across 38,400 clocks and confirms that the archived driver writes a waveform. The revision stays separate from the archived top level. Switch bounce, timing closure and electrical behaviour require further hardware tests.

## Project history

- **[Digital Electronics 1](vhdl/) · DTU 02138.** I worked with two teammates on the VHDL, board interfaces and tests. The [original repository](https://github.com/DoubelKiller/Lab3-Digital) preserves my earlier [controller](https://github.com/DoubelKiller/Lab3-Digital/commit/46aa863a202254400a4f8226de8ec595d135487d) and [board wrapper](https://github.com/DoubelKiller/Lab3-Digital/commit/d5dae97c38be86c4ccae19b25f2fb62caf91b783) commits. The lab folders follow the 2025 reports.
- **[Digital Electronics 2](vending-machine/) · DTU 02139.** I was part of the four-person team. The [authorship notes](vending-machine/README.md#source-and-authorship) identify the original designers and distinguish the 2024 team listings from the portfolio tests, demo and display revision. The [earlier publication](https://github.com/DoubelKiller/DoubelKiller/tree/b7ab5c37e064162a05cf3bcc3a42bfd51f29cc54/projects/FPGA%20Vending%20Machine) records the source snapshot.
