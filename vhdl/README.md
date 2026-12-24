# Digital Electronics 1 · FPGA projects

**[Eduard Lych](https://github.com/DoubelKiller) · Technical University of Denmark · DTU 02138 · VHDL · Basys 3**

Our team designed a six-lamp rear light controller and built arithmetic circuits on a Basys 3 FPGA. The projects below connect the Boolean equations to the VHDL, board pins and tests. The four problem sets explain the design decisions behind the labs.

[Engineering case study](CASE-STUDY.md) · [Controller RTL](lab3/rtl/thunderbird.vhd) · [Adder RTL](lab2/rtl/adder.vhd) · [Run the tests](#run-the-tests)

![Simulated six-lamp outputs for a left turn, a left turn while braking, and hazards](assets/rear-lights.svg)

*The controller starts with both sides off. Read each group from top to bottom. Each row is a rising clock edge. At edge 8 the left bank goes dark while all three brake lamps on the right stay lit. The [testbench](checks/netlist_tb.sv) produces the twelve samples shown here.*

## Explore the designs

| Project | Engineering question | Verified result |
| --- | --- | --- |
| [Sequential rear lights](lab3/) · Lab 3 | How should braking interact with a turn already in progress? | 144 state/input cases for the two banks and 16 for the single-bank prototype. |
| [Arithmetic and prime detection](lab2/) · Lab 2 | How can a circuit agree with its truth table and still be wrong? | 256 correct sums and one false positive in the original detector. The corrected version matches all 16 inputs. |
| [Logic minimisation and timing](logic/) · Sets 1 and 2 | Which paths disappear after Boolean simplification? | Equivalent on all 16 input patterns. The exercise model predicts a change from 2.70 ns to 1.70 ns. |
| [Carry-select arithmetic and controllers](designs/) · Sets 3 and 4 | When do two state labels describe the same behaviour? | A Python model verifies the reported five-state controller and a new four-state reduction. It also checks 131,072 adder inputs. |

## Run the tests

The commands in this section run from the `vhdl/` directory. The first check needs only Python 3 and Make.

```sh
cd vhdl
make check
```

| Command | Tools | What it does |
| --- | --- | --- |
| `make check` | Python 3 and Make | Checks the report models and evaluates the lab equations read from the VHDL. |
| `make sim` | GHDL with VHDL-2008 | Runs the new self-checking VHDL benches and writes two VCD waveforms under `build/`. |
| `make netlist` | GHDL with Verilog export, Icarus Verilog and VVP | Synthesises six designs and simulates them against a [SystemVerilog testbench](checks/netlist_tb.sv). |
| `make trace` | Netlist tools and Python 3 | Regenerates the lamp diagram from the simulation and compares it with the published SVG. |

The portfolio results use Python checks and simulation of the synthesised cores with GHDL 6.1.0 and Icarus Verilog. The controller checks drive the clock directly. They exclude the 100 MHz board divider, pin delays and switch bounce. The original [board photographs](lab2/) document the lab hardware.

## Source history

I completed the 2025 coursework with Yurii P. and Hans K. Each project identifies the report pages and figures behind it. The two labs include transcriptions of **18 original listings** comprising eight design files, five stimulus benches and five XDC files. The added testbenches, checks, board adapter and detector correction are marked separately.

The original 2023 files [Lab3top](Lab3top) and [Tunderbird](Tunderbird) remain here for comparison. For a build, use the `.vhd` files in the relevant lab directory and select the matching XDC file. Compiling the historical copies alongside the newer files would duplicate design units.
