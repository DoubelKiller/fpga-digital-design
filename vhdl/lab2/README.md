# A four-bit adder and a prime detector on Basys 3

**DTU 02138 · Digital Electronics 1 · Lab 2 · 23 October 2025**

Our team wired two four-bit numbers from the board switches into a chain of full adders. Five LEDs displayed the result. We also used the same board to classify numbers from 0 to 15.

The original adder simulation showed five examples. A new check of the VHDL equations and connections covers **all 256 operand pairs**. Every sum agrees with unsigned addition, including the 120 cases that light the carry LED.

| <img src="board/sum-8.jpg" width="360" alt="Basys 3 with LD3 lit for the sum eight"> | <img src="board/sum-10.jpg" width="360" alt="Basys 3 with LD3 and LD1 lit for the sum ten"> |
| --- | --- |
| **3 + 5 = 8** · `0011 + 0101 = 01000` | **9 + 1 = 10** · `1001 + 0001 = 01010` |

*Basys 3 board photos from our lab report, Figure 5.*

[Adder RTL](rtl/adder.vhd) · [Prime detector RTL](rtl/prime.vhd) · [VHDL checks](tb/lab2_checks.vhd) · [Python checks](verify.py)

## How a carry travels through four stages

The [one-bit cell](rtl/full_adder.vhd) computes the sum with two XOR operations. It raises the carry output when at least two of the three inputs are high. Four copies share three internal carry wires. The first carry input is tied low and the final carry drives LD4.

For **15 + 1**, every output bit of the four-bit sum is zero. Only the fifth LED distinguishes the correct result, 16, from zero.

| Stage | Operand bits | Carry in | Sum bit | Carry out |
| --- | --- | --- | --- | --- |
| 0 | 1 + 1 | 0 | 0 | 1 on `m(0)` |
| 1 | 1 + 0 | 1 | 0 | 1 on `m(1)` |
| 2 | 1 + 0 | 1 | 0 | 1 on `m(2)` |
| 3 | 1 + 0 | 1 | 0 | 1 on `s(4)` |

The [carry-select design](../designs/README.md) explores another way to handle that dependency in an eight-bit adder.

## Why input 1 matters

The original detector reproduces all 16 entries of our earlier truth table. Both the table and the simulated waveform classify `0001` as prime. Standard primality excludes 1. This gives a useful example of how a circuit and its reference table can agree while sharing the same error.

In the [original equation](rtl/prime.vhd), the first product term selects 1, 3, 5 and 7. The [portfolio revision](rtl/prime_corrected.vhd) also requires bit 1 to be high. That narrows this term to 3 and 7. Another term already covers 5 and 13, so only the output for 1 changes.

| Design | Comparison reference | Matching inputs |
| --- | --- | ---: |
| Original prime detector | Team truth table | 16 / 16 |
| Original prime detector | Standard primality | 15 / 16 |
| Revised prime detector | Standard primality | 16 / 16 |
| Full adder through board adapter | Number of high inputs | 8 / 8 |
| Four-bit adder | Five-bit unsigned sum | 256 / 256 |

## Reproduce the checks

Run `python3 verify.py` from this directory. The standard-library script reads the Boolean expressions and named port connections directly from the VHDL. It compares binary outputs with trial division and integer addition. It does not model propagation delay or VHDL signal scheduling.

The [netlist regression](../checks/netlist_tb.sv) separately exercised all 256 operand pairs, eight full-adder inputs and both detector versions after synthesis.

For a separate RTL simulation, run the self-checking bench with GHDL and VHDL-2008.

```sh
ghdl -a --std=08 rtl/*.vhd tb/*.vhd
ghdl -e --std=08 lab2_checks
ghdl -r --std=08 lab2_checks --assert-level=error --vcd=lab2.vcd
```

The [new bench](tb/lab2_checks.vhd) explicitly expects the original detector to assert at 1 and the revision to clear it. The [three original benches](tb/) preserve the stimulus patterns and delays used for the report waveforms.

## Board connections

Select one top-level design and its matching XDC file. These circuits use switches and LEDs without a clock.

| Top level | Switches | Outputs | Constraints |
| --- | --- | --- | --- |
| `prime` or `prime_corrected` | SW3–SW0 | LD0 | [prime.xdc](constraints/prime.xdc) |
| `full_adder_basys3` | SW2–SW0 | LD0 carry, LD1 sum | [full_adder.xdc](constraints/full_adder.xdc) |
| `adder` | SW3–SW0 for x, SW7–SW4 for y | LD4–LD0 | [adder.xdc](constraints/adder.xdc) |

The lab's one-bit XDC calls the carry output `c`, while the full adder uses `C` for carry-in and `T` for carry-out. A [new wrapper](rtl/full_adder_basys3.vhd) maps the pin names to the correct directions without changing either original interface.

## Evidence and authorship

Eduard Lych, Yurii P. and Hans K. co-authored the coursework. The RTL, stimulus benches and pin assignments were transcribed from the report with formatting normalised. The corrected detector, board adapter and automated checks were added for this portfolio. The photos document the original lab hardware. The new checks cover binary logic only.

| Source | Evidence, counting the cover as PDF page 1 |
| --- | --- |
| Problem set 1, 23 September 2025 | Page 4, equation (6), gives the original truth table. |
| Lab 2, pages 2–4 | Listings 1–3 and Figures 1–2 document the detector and its board examples. |
| Lab 2, pages 4–5 | Listings 4–6 and Figure 3 cover the full adder, pin names and stimulus. |
| Lab 2, pages 6–8 | Listings 7–9 and Figures 4–5 show the carry chain, simulated sums and board results. |

[Back to all designs](../)
