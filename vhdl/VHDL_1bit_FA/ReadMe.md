# 1-Bit Full Adder in VHDL

## Description
This project implements a 1-bit full adder using behavioral VHDL.  
The full adder adds two input bits and a carry-in and produces a sum and carry-out.

## Inputs
- A : First input bit
- B : Second input bit
- Cin : Carry input

## Outputs
- Sum : Sum output
- Cout : Carry output

## Logic Equations
- Sum = A ⊕ B ⊕ Cin  
- Cout = (A · B) + (A · Cin) + (B · Cin)

## Files
- `1bitFA.vhd` : 1-bit full adder design
- `1bitFA_tb.vhd` : Testbench for simulation

## Tools Used
- VHDL
- ModelSim 

## Verification
All possible input combinations were applied using a testbench, and the outputs were verified through simulation waveforms.

## Author
Vanshika Prakash
