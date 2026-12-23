# 32-bit ALU Design and Verification

A combinational arithmetic logic unit implemented in Verilog HDL. The design performs seven arithmetic, bitwise and logical shift operations, and exposes a zero-result flag.

## Architecture

```text
A[31:0] ------+
B[31:0] ------+--> operation selector --> ALU_Out[31:0] --> Zero
ALU_Sel[2:0] -+
```

| Opcode | Operation | Expression |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | Bitwise AND | A & B |
| 011 | Bitwise OR | A \| B |
| 100 | Bitwise XOR | A ^ B |
| 101 | Logical shift left | A << B[4:0] |
| 110 | Logical shift right | A >> B[4:0] |
| 111 | Reserved | 0 |

Arithmetic wraps modulo 2^32. The five least significant bits of B select the shift amount (0–31). Zero is high whenever the result is zero. The module does not claim signed overflow or carry outputs and has no clock or reset.

## Files

- `rtl/ALU_32bit.v`: synthesizable combinational RTL
- `tb/ALU_32bit_tb.v`: self-checking directed testbench, VCD dump
- `Makefile`: simulation and cleanup targets
- `.github/workflows/test.yml`: GitHub Actions simulation workflow

## Run in Icarus Verilog

Install Icarus Verilog (iverilog and vvp), and open a terminal in this project directory. For Windows, these same commands work in PowerShell when Icarus is on PATH.

```sh
iverilog -g2012 -Wall -s ALU_32bit_tb -o sim.out rtl/ALU_32bit.v tb/ALU_32bit_tb.v
vvp sim.out
```

On Linux, macOS or an environment with Make, `make test` runs both commands. The testbench checks 16 directed cases, including addition overflow/wraparound, subtract underflow, zero detection, bitwise operations, logical shifts, 31-bit shifts and reserved opcodes. Any mismatch produces a nonzero exit code. On a successful run the final line contains:

```text
ALL TESTS PASSED (16 checks)
```

Open the generated waveform with GTKWave:

```sh
gtkwave alu.vcd
```

Inspect A, B, ALU_Sel, ALU_Out and Zero. Output and VCD files are generated locally and ignored by Git.

## Scope and validation

This is an educational RTL implementation reconstructed from the project's earlier opcode specification. The testbench is provided for functional simulation; the package was prepared without an HDL simulator, so run the simulation locally or in GitHub Actions before representing it as verified. No FPGA or ASIC implementation results are claimed.
