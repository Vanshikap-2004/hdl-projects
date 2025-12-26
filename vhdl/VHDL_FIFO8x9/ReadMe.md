# FIFO 8x9 using VHDL

## Description
This project implements an 8-depth, 9-bit wide FIFO (First-In First-Out) memory using VHDL.  
The FIFO supports synchronous read and write operations controlled by read and write enable signals.

## Inputs
- clk : Clock signal  
- rst : Reset signal  
- WrPtrClr : Clears write pointer  
- RdPtrClr : Clears read pointer  
- WrInc : Increment write pointer  
- RdInc : Increment read pointer  
- wren : Write enable  
- rden : Read enable  
- DataIn : 9-bit input data  

## Output
- DataOut : 9-bit output data  

## Working
- Data is written into FIFO memory when `wren` is high
- Data is read from FIFO memory when `rden` is high
- Read and write pointers are incremented using control signals
- FIFO operates on the rising edge of the clock
- Reset clears both read and write pointers

## Files
- `FIFO8x9.vhd` : FIFO design file
- `FIFO8x9_tb.vhd` : Testbench for verification

## Tools Used
- VHDL
- ModelSim 
- IEEE `std_logic_1164` and `numeric_std` libraries

## Verification
The design was verified using a VHDL testbench.  
Simulation waveforms confirm correct FIFO write and read operation.

## Author
Vanshika Prakash
