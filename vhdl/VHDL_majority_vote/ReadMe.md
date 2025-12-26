# Majority Voter using VHDL

## Description
This project implements a 3-input majority voter using VHDL.  
The output becomes high when two or more input signals are high.

## Inputs
- A : Input bit
- B : Input bit
- C : Input bit

## Output
- Y : Majority output

## Working
- The circuit is purely combinational
- Output `Y` is logic 1 when at least two inputs are 1
- Implemented using basic AND and OR logic

## Files
- `majorityvote.vhd` : Majority voter design
- `majorityvote_tb.vhd` : Testbench for verification

## Tools Used
- VHDL
- ModelSim
- IEEE `std_logic_1164` library

## Verification
The design was verified using a VHDL testbench.  
Simulation results confirm correct majority voting behavior.

## Author
Vanshika Prakash
