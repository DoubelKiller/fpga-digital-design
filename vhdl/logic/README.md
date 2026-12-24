# Logic minimisation and timing

**DTU 02138 · Digital Electronics 1 · Problem sets 1 and 2 · Autumn 2025**

A repeated signal can hide a redundant path. In one of our four-input circuits, simplifying the Boolean expression removed an entire branch and cut the modelled worst-case delay from **2.70 ns to 1.70 ns**. The [new reference checks](verify.py) compare both networks on all 16 input combinations.

## Why the branch can disappear

The original network was `F = ((a OR NOT b) AND (NOT c OR d)) OR (c OR d)`.

If either c or d is high, the last OR already drives F high. If both are low, the second factor of the AND is high and the result depends only on a and b. Both cases reduce to **a OR NOT b OR c OR d**.

| Course model | Initial network | Reduced network |
| --- | ---: | ---: |
| Gate count | 7 | 2 |
| Area units | 17 | 6 |
| Longest path | 2,700 ps | 1,700 ps |

The area estimate falls by 64.7% and the delay estimate by 37.0%. The path still includes the inverter on b. These values use the exercise's gate library. Actual FPGA timing depends on mapping and routing.

## Implementing a second function in two lookup tables

The four-variable truth table in set 1, exercise 4 has a useful split on d. When d is low, the output is a OR b. When d is high, it is NOT c. One small lookup table (LUT) produces the intermediate signal g. The second uses g, c and d as its address.

| LUT | Address from high to low | Stored bits in ascending address order |
| --- | --- | --- |
| 1 | 0, a, b | 0, 1, 1, 1. Addresses 4 to 7 are unused. |
| 2 | g, c, d | 0, 1, 0, 0, 1, 1, 1, 0 |

All 16 inputs give the same result in the original expression, its simplified form and the two-table implementation.

## Where steady-state tests stop

In set 2 we studied a level-sensitive D latch. The next output is `D·C + q·NOT C`, where q is the previous value. When D and q are both high, the output should stay high as C falls. The direct and inverted paths have different delays, so both product terms can briefly drop to zero. The report identified a 2 ns window in the path model.

Adding the consensus term `D·q` keeps a high term independent of C during that transition. The new check proves steady-state equivalence on all eight D, C and q combinations. Measuring a glitch would require a delay-aware simulation or a physical trace.

## Reproduce the checks

Run `python3 verify.py` in this directory. The standard-library tests also cover the two-of-four threshold, the NAND parity network, the original decimal detector table, a CMOS inverter reduction and the four-output BCD to excess-3 encoder for digits 0 through 9. Inputs 10 through 15 were unspecified for that encoder.

One detail connects the written work to the [FPGA lab](../lab2/). Set 1's detector table included 1. The submitted VHDL follows that table. The new lab regression also checks the mathematical definition and records the difference.

## Sources and scope

Eduard Lych, Yurii P. and Hans K. co-authored the two reports. Both contain calculations and diagrams. The Python models and equivalence tests were added for this portfolio. Page numbers include the cover.

| Report | Evidence |
| --- | --- |
| Set 1, 23 September 2025 | Pages 2–5 cover threshold logic, parity and detector maps. Pages 6–9 describe the LUTs. Pages 9–11 compare the two critical paths. |
| Set 2, 8 October 2025 | Pages 2–5 give the CMOS expression and digit encoder. Pages 7–9 cover the latch. Pages 10–13 compare the output delays of 15, 28 and 24 ns in a separate circuit. |

[Back to all designs](../)
