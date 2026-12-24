# Run from the repository root. Generated files stay in build/.
PYTHON ?= python3
GHDL ?= ghdl
IVERILOG ?= iverilog
VVP ?= vvp
HDL := --std=08
LAB2 := $(sort $(wildcard lab2/rtl/*.vhd))
LAB3 := $(sort $(wildcard lab3/rtl/*.vhd))
NETS := prime prime_corrected full_adder adder blink_fsm thunderbird
NETFILES := $(addprefix build/,$(addsuffix .v,$(NETS)))

.PHONY: check sim netlist trace
check:
	$(PYTHON) logic/verify.py
	$(PYTHON) designs/verify.py
	$(PYTHON) lab2/verify.py
	$(PYTHON) lab3/tests/check_equations.py

build:
	mkdir -p build

sim: | build
	cd build && $(GHDL) -a $(HDL) ../lab2/rtl/*.vhd ../lab2/tb/*.vhd
	cd build && $(GHDL) -a $(HDL) ../lab3/rtl/*.vhd ../lab3/sim/*.vhd ../lab3/tests/*.vhd
	cd build && $(GHDL) -e $(HDL) lab3top
	cd build && $(GHDL) -e $(HDL) lab2_checks
	cd build && $(GHDL) -r $(HDL) lab2_checks --assert-level=error --vcd=lab2.vcd
	cd build && $(GHDL) -e $(HDL) lab3_check_tb
	cd build && $(GHDL) -r $(HDL) lab3_check_tb --assert-level=error --vcd=lab3.vcd

.DELETE_ON_ERROR:
build/%.v: $(LAB2) $(LAB3) | build
	$(GHDL) --synth $(HDL) --out=verilog $^ -e $* > $@

netlist: $(NETFILES)
	$(IVERILOG) -g2012 -s netlist_tb -o build/controller.vvp $(NETFILES) checks/netlist_tb.sv
	$(VVP) build/controller.vvp > build/trace.txt
	cat build/trace.txt

trace: netlist
	$(PYTHON) checks/render_trace.py build/trace.txt build/rear-lights.svg
	cmp build/rear-lights.svg assets/rear-lights.svg
