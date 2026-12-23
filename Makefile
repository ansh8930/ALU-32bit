.PHONY: test clean
test:
	iverilog -g2012 -Wall -s ALU_32bit_tb -o sim.out rtl/ALU_32bit.v tb/ALU_32bit_tb.v
	vvp sim.out

clean:
	rm -f sim.out alu.vcd
