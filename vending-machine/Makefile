RTL ?= generated/VendingMachine.v
IVERILOG ?= iverilog
VVP ?= vvp
SBT ?= sbt
.PHONY: check controller_tb machine_tb test regenerate

check: controller_tb machine_tb

controller_tb machine_tb:
	@mkdir -p target
	$(IVERILOG) -g2012 -s $@ -o target/$@.vvp $(RTL) verification/$@.sv
	$(VVP) target/$@.vvp

test:
	$(SBT) test

regenerate:
	$(SBT) "runMain VendingMachine"
	$(MAKE) check RTL=VendingMachine.v
