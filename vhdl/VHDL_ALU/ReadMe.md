# 32-bit ALU in VHDL

## Description
This project implements a 32-bit Arithmetic Logic Unit (ALU) using behavioral VHDL.  
The ALU performs arithmetic and logical operations based on a 3-bit opcode input.

## Inputs
- Op_code (3-bit): Selects the operation
- A (32-bit): First operand
- B (32-bit): Second operand

## Output
- Y (32-bit): Result of the selected operation

## Supported Operations

| Op_code | Operation        |
|-------  |------------------|
| 000     | Pass A           |
| 001     | A + B            |
| 010     | A − B            |
| 011     | A AND B          |
| 100     | A OR B           |
| 101     | Increment A      |
| 110     | Decrement A      |
| 111     | Pass B           |

## Files
- `ALU.vhd` : 32-bit ALU design
- `ALU_tb.vhd` : Testbench for verification

## Tools Used
- VHDL
- ModelSim
- IEEE `numeric_std` package

## Verification
The ALU functionality was verified using a VHDL testbench by applying different opcodes and input values.  
Simulation waveforms confirm correct operation for all supported functions.

## Author
Vanshika Prakash
