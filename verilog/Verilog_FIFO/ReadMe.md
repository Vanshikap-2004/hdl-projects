# FIFO 8x9 Memory in Verilog

## Aim
To design and simulate an **8-depth, 9-bit wide FIFO (First-In First-Out) memory** using **Verilog HDL** and verify its operation using a testbench.

---

## Theory
A FIFO is a sequential memory structure where the **first data written is the first data read**.  
It is widely used in buffering, data transfer, and communication systems.

This FIFO uses:
- Separate **read and write pointers**
- Independent **read and write control signals**
- Clocked write operation and controlled read operation

---

## Inputs
- `clk` : Clock signal  
- `rst` : Reset signal  
- `WrPtrClr` : Clear write pointer  
- `RdPtrClr` : Clear read pointer  
- `WrInc` : Increment write pointer  
- `RdInc` : Increment read pointer  
- `DataIn` : 9-bit input data  
- `wren` : Write enable  
- `rden` : Read enable  

---

## Outputs
- `DataOut` : 9-bit output data  

---

## Files Included
- `FIFO8x9.v` – Verilog implementation of FIFO  
- `FIFO8x9_tb.v` – Testbench for simulation  
- `README.md` – Project documentation  

---

## Design Description
The FIFO consists of:
- An 8×9 memory array
- A 3-bit write pointer
- A 3-bit read pointer

Data is written into memory when `wren` is enabled and read when `rden` is enabled.  
Pointers are incremented using independent control signals.

---

## Testbench Description
The testbench:
- Generates a clock signal
- Writes multiple data values into the FIFO
- Reads the stored data sequentially
- Verifies FIFO behavior using waveform analysis

---

## Tools Used
- Verilog HDL  
- ModelSim 

---

## Result
Simulation results confirm correct FIFO operation:
- Data is read in the same order it is written
- Pointer control functions as expected

---

## Conclusion
The FIFO 8x9 memory was successfully designed and verified using Verilog HDL.  
This project demonstrates sequential logic design, memory handling, and pointer-based addressing.
