# Carry-select arithmetic and state minimisation

**DTU 02138 · Digital Electronics 1 · Problem sets 3 and 4 · Autumn 2025**

Our team compared alternative gate networks and reduced synchronous controllers by hand. Rechecking the designs for this portfolio uncovered an extra state merge. **Four states preserve the behaviour of all seven defined states.** The original five-state solution also passes the equivalence checks.

[Run the eight checks](#reproduce-the-checks) · [Read the reference models](verify.py)

## When can two states share one encoding?

In exercise 22, we merged S3 with S4 and S6 with S7. Each pair had identical output and successor labels. The remaining opportunity is easier to see after the first two merges.

S1 and S6 both output 0. On input 0, they go to S0. On input 1, S1 goes to S6 and S6 goes to itself in the five-state machine. The destinations therefore belong to the same group. The new model merges S1 with the group containing S6 and S7.

| Original states | New code | Output | Next on 0 | Next on 1 |
| --- | --- | --- | --- | --- |
| S0 | 00 | 0 | 00 | 11 |
| S1, S6, S7 | 01 | 0 | 00 | 01 |
| S2 | 10 | 1 | 01 | 00 |
| S3, S4 | 11 | 1 | 11 | 10 |

The model checks each output and **all 14 transitions** against both reductions. The old encoding `101` has no row in the original specification. Behaviour from that unused encoding remains unspecified.

No further merge is possible. Input 1 separates the two groups with output 0. Input 0 separates the two groups with output 1. Four states fit in two binary state bits, while five require three. Actual flip-flop use depends on the synthesis tool's encoding choice.

## How the carry-select adder trades hardware for time

While the lower adder processes the low four bits, two upper adders calculate both possible results in parallel. The lower carry selects the upper sum and final carry together.

```mermaid
flowchart TD
    L["Low four bits and carry-in"] --> R["4-bit ripple adder"]
    H["High four bits"] --> A["4-bit adder with carry 0"]
    H --> B["4-bit adder with carry 1"]
    R -->|"Select"| M["2-to-1 multiplexer"]
    A --> M
    B --> M
    R -->|"Low sum"| Y["8-bit sum and carry-out"]
    M -->|"High sum and carry"| Y
```

For `0xAF + 0x51`, the low nibbles give `0x10`. The two upper candidates are `0xF` and `0x10`. Selecting the second gives **sum 0x00 and carry-out 1**. The host model checks both outputs against integer addition for all 256 × 256 operand pairs and both carry inputs, **131,072 combinations**.

Our gate model assigned 1,350 ps per carry stage and 350 ps to the multiplexer. The estimated path through four stages and the selector was **5.75 ns**. This calculation excludes FPGA placement and routing.

## Three implementations of one Boolean function

Exercise 15 asked how the same five inputs could drive a smaller, faster network. The model compares the two multiplexer designs with the sum of products on all 32 input combinations.

| Implementation | Area in course units | Estimated worst path |
| --- | ---: | ---: |
| Two cascaded 2-to-1 multiplexers and shared logic | 16 | 730 ps |
| One 4-to-1 multiplexer and shared logic | 19 | 880 ps |
| Sum of products | 19 | 995 ps |

The cascaded design has the lowest area and shortest estimated delay under these assumptions. The slowest path in the first design passes through an inverter, a two-input AND and the final selector. This path takes 730 ps, longer than the 600 ps through both multiplexers.

## Reproduce the checks

Run from this directory with Python 3 and its standard library.

```sh
python3 verify.py
```

The [test suite](verify.py) also checks specified Karnaugh-map entries, two XOR implementations, a four-state controller and the recorded trace of a separate six-state detector. Partition refinement confirms that all six detector states are distinguishable.

## Evidence and authorship

Eduard Lych, Yurii P. and Hans K. co-authored the two coursework reports. The reports contain circuit diagrams, state tables and timing calculations. The Python models, automated checks and four-state reduction were added for this portfolio.

| Team report | Evidence, counting the cover as PDF page 1 |
| --- | --- |
| Set 3, 29 October 2025 | Exercise 12 on p. 2 gives the adder path. Exercises 13–15 on pp. 3–9 cover the maps, XOR and multiplexer designs. |
| Set 4, 12 November 2025 | Figures 2–4 on pp. 3–5 describe the controller. Figures 8–10 on pp. 8–9 show the detector. Figures 11, 14 and 15 on pp. 10, 13 and 14 give the original table, grouping and five-state machine. |

[Back to all designs](../)
