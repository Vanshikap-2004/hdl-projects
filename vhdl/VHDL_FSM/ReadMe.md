# FSM based Control Logic in VHDL

## Description
This project implements a simple Finite State Machine (FSM) using VHDL.  
The FSM monitors a 6-bit input and produces a 4-bit output based on the current state.

## Inputs
- clk : Clock signal  
- rst : Reset signal  
- a : 4-bit input data  
- c : 6-bit control input  

## Output
- b : 4-bit output data  

## Working
- The design is implemented as a Moore FSM
- The FSM has two states: IDLE and PASS
- On reset, the FSM enters the IDLE state
- If input `c` equals `"111111"`, the FSM transitions to the PASS state
- In PASS state, output `b` follows input `a`
- If `c` is not `"111111"`, the FSM remains or returns to IDLE state and outputs `"0101"`

## Files
- `FSM.vhd` : FSM design file
- `FSM_tb.vhd` : Testbench for verification

## Tools Used
- VHDL
- ModelSim 
- IEEE `std_logic_1164` and `numeric_std` libraries

## Verification
The FSM was verified using a VHDL testbench.  
Simulation waveforms confirm correct state transitions and output behavior.

## Author
Vanshika Prakash
