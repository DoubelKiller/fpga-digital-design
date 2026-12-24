.PHONY: check logic rtl sim

check: logic rtl

logic:
	$(MAKE) -C vhdl check

rtl:
	$(MAKE) -C vending-machine check

sim:
	$(MAKE) -C vhdl sim
