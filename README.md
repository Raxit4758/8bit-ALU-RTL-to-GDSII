cat > README.md <<'EOF'

# 8-bit ALU RTL-to-GDSII Design

## Project Overview
Design and physical implementation of an 8-bit Arithmetic Logic Unit using Verilog HDL and OpenLane 2 with Sky130 PDK.

## ALU Operations

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | AND |
| 011 | OR |
| 100 | XOR |
| 101 | NOT A |
| 110 | Shift Left |
| 111 | Shift Right |

## Inputs and Outputs
- Inputs: A[7:0], B[7:0], alu_sel[2:0]
- Outputs: result[7:0], carry_out, zero

## Tools
- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- OpenLane 2
- OpenROAD
- Sky130 PDK
- KLayout

## Functional Verification
All 8 directed test cases passed.

## Physical Design Results
- GDSII generated successfully.
- Magic DRC: 0 violations.
- KLayout DRC: 0 violations.
- Antenna checker: No violations reported.
- Setup WNS: -0.01194 ns.
- Setup TNS: -0.01194 ns.
- Max slew: 10 violations.

Note: Minor timing and slew violations remain.

## Project Structure
- src/alu_8bit.v
- tb/tb_alu_8bit.v
- results/alu_8bit.vcd
- config.json
- README.md

## Run Simulation

```bash
iverilog -o results/alu_test src/alu_8bit.v tb/tb_alu_8bit.v
vvp results/alu_test
gtkwave results/alu_8bit.vcd
