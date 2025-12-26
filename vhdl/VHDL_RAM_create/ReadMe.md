# 128x32 RAM using VHDL

## Description
This project implements a 128-word, 32-bit wide single-port RAM using VHDL.  
The memory supports synchronous write and asynchronous read operations.

## Inputs
- address : 7-bit address input
- clock : Clock signal
- data : 32-bit input data
- wren : Write enable signal

## Output
- q : 32-bit data output

## Working
- Data is written into memory on the rising edge of the clock when `wren` is high
- Read operation is asynchronous; output `q` reflects memory contents at the given address
- Address input selects one of 128 memory locations

## Files
- `RAM128x32.vhd` : RAM design file
- `RAM128x32_tb.vhd` : Testbench for verification

## Tools Used
- VHDL
- ModelSim
- IEEE `std_logic_1164` and `numeric_std` libraries

## Verification
The RAM was verified using a VHDL testbench.  
Simulation waveforms confirm correct write and read functionality.

## Author
Vanshika Prakash
