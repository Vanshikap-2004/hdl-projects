# RAM 128×32 Memory in Verilog

## Aim
To design and simulate a **128-word × 32-bit RAM** using **Verilog HDL** and verify its read and write operations using a testbench.

---

## Theory
Random Access Memory (RAM) is a memory device that allows data to be read from or written to any address location.

This design implements:
- 128 memory locations
- Each location stores 32-bit data
- Synchronous write operation
- Asynchronous read operation

---

## Parameters
- `Data_width` = 32 bits  
- `Addr_width` = 7 bits (2⁷ = 128 locations)

---

## Inputs
- `clk` : Clock signal  
- `we` : Write enable  
- `address` : Address input  
- `d` : Data input  

---

## Output
- `q` : Data output  

---

## Files Included
- `RAM128x32.v` – Verilog implementation of RAM  
- `RAM128x32_tb.v` – Testbench for simulation  
- `README.md` – Project documentation  

---

## Design Description
The RAM is implemented using a register array with 128 entries of 32-bit width.

- Data is written on the **rising edge of the clock** when `we` is enabled.
- When write enable is disabled, memory contents are preserved.
- The read operation is **asynchronous**, and the output reflects the data stored at the given address.

---

## Testbench Description
The testbench:
- Generates a clock signal
- Writes data to different memory addresses
- Reads the stored data back
- Verifies correct RAM functionality through waveform analysis

---

## Tools Used
- Verilog HDL  
- ModelSim / QuestaSim  

---

## Result
Simulation results confirm that data is correctly written to and read from the RAM for all tested addresses.

---

## Conclusion
The RAM 128×32 was successfully designed and verified using Verilog HDL.  
This project demonstrates memory modeling, synchronous write operation, and parameterized design.
