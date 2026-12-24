# FPGA vending machine

**Digital Electronics 2 · DTU 02139 · Group 12 · May 2024**  
Chisel / Scala · Verilog · Basys 3 · ChiselTest · Icarus Verilog

A 4 kr drink, 10 kr in credit and just one can left. Hold **Buy** and the machine sells the can once. Press **Buy** again and it raises the alarm even though the balance is sufficient. A refill restores all 14 cans and preserves the remaining 6 kr.

[Engineering case study](CASE-STUDY.md) · [Chisel source](archive/design) · [Generated Verilog](generated/VendingMachine.v) · [Tests](verification)

![Selected events in the RTL simulation of the last sale, a refused purchase and a refill](assets/last-can.svg)

The rows are selected events from [the complete machine test](verification/machine_tb.sv). The test releases the button between separate attempts. Each illuminated inventory LED stands for one can.

## Try it in a browser

Open [Vending-Machine.html](Vending-Machine.html) on GitHub, choose **Download raw file** and open the saved file in a browser. It works offline. Select **Last can**, hold **Buy**, release it, then buy again. Try **Refill** and see what happens to the balance.

This new interactive model processes one transaction at a time. Use the RTL tests for clock-level behaviour.

## Run the tests

From the repository root, switch to this directory before running the commands below.

```sh
cd vending-machine
make check
```

| Command | Requirements | What runs |
| --- | --- | --- |
| `make check` | Make and Icarus Verilog with `vvp` | Two self-checking SystemVerilog benches against the included Verilog |
| `sbt test` | JDK and sbt | The original waveform driver and four new display tests |
| `make regenerate` | Both toolchains | Rebuilds the archived top level in the working directory and reruns the two RTL benches |

The reproduction uses JDK 21, sbt 1.10.7, Scala 2.13.12, Chisel 3.6.1, ChiselTest 0.6.2 and Icarus Verilog 12. The build pins the older Chisel API used by the report. Its Verilog emitter produces a deprecation warning. The generated top level uses the original display. The first sbt run downloads the build dependencies.

### What passed

| Test | Scope | Observed result |
| --- | --- | --- |
| [Controller](verification/controller_tb.sv) | 100 credit values × 32 prices × 15 stock levels | 37,842 releases and 10,158 alarms, all matching the expected decision, credit and inventory |
| Coin arithmetic | 100 credit values × 2 denominations | 200 matches, including saturation at 99 kr |
| [Complete machine](verification/machine_tb.sv) | Button sequences starting at reset | Holds, stock depletion, refill, insufficient funds, idle text entry and zero price |
| [Original display](verification/DisplaySpec.scala) | 3,200 credit and price pairs, four digits per pair | All settled digits matched. A separate test reproduced a one-clock mismatch at both source changes. |
| Scrolling text | Ten four-character windows plus wraparound | All windows matched |
| [Revised display](revision/AlignedDisplay.scala) | 3,200 pairs × 4 positions × 3 clocks | 38,400 matching digit and anode samples |

The controller test drives the external credit input of `FSM` and reaches each stock level by actual sales. Setup sales are excluded from the count. The test checks a fresh Buy edge from idle for each combination. It does not enumerate every input history. The full-machine test drives only the board inputs, observes the internal credit register and verifies the LED outputs. The display tests use a shorter scan interval for speed.

## How the machine works

- The five price switches represent 0–31 kr. The top-level seven-bit register stores 0–99 kr. The controller adds 2 or 5 kr on a coin event and saturates at 99.
- In idle, a purchase requires positive credit, credit at least equal to the price and at least one can. At price zero, positive credit permits a free sale. Zero credit still triggers the alarm.
- Each sale shifts the 14-bit inventory mask left. Refill restores every bit without clearing credit. Reset also clears credit.
- The release and alarm LEDs stay on until Buy goes low. Edge detection prevents a held button from being counted repeatedly. A noisy physical button can still produce several edges.
- The display scans price on the right and credit on the left. When both values are zero the top level selects scrolling text. The standalone revision registers the position and packed decimal data together.

## Source and authorship

The source is the four-person DTU Group 12 report, *Vending Machine Project*, dated 26 May 2024. The team included Eduard Lych, Signe L., Laurits H. and Rissi T. The preface credits Signe and Laurits with most design, implementation, testing and debugging, and Signe, Laurits and Rissi with the report. The course report records simulation and tests on a Basys 3 board.

| Source in the report | Archived code |
| --- | --- |
| Appendix A, pp. 13–14 | [VendingMachine.scala](archive/design/VendingMachine.scala) |
| pp. 15–18 | [BCD.scala](archive/design/BCD.scala) and [dispTxt.scala](archive/design/dispTxt.scala) |
| pp. 19–21 | [FSM.scala](archive/design/FSM.scala) |
| pp. 22–23 | [SevenSegDec.scala](archive/design/SevenSegDec.scala) and [SevenSegTxt.scala](archive/design/SevenSegTxt.scala) |
| Appendix B, §12.1, p. 24 | [VendingTester.scala](archive/tests/VendingTester.scala) |

The transcriptions restore spacing, underscores, quotes and operators lost in PDF extraction. The BCD table follows Martin Schoeberl, *Digital Design with Chisel*, 2nd edition, p. 145, as cited in the report. The original waveform driver sets price to 4, runs 100 clocks and writes a VCD without checking outputs.

The build, generated Verilog, browser demo, new tests, diagram and display revision were prepared for this portfolio. The course-provided graphical simulator is excluded. The report did not include a complete board constraints file or bitstream. This reconstruction was verified by simulation, with no new FPGA programming or timing measurements.
