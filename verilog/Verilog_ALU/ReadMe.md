# 32-Bit ALU in Verilog

## Aim
To design and simulate a **32-bit Arithmetic Logic Unit (ALU)** using **Verilog HDL** and verify its functionality using a testbench.

---

## Theory
An Arithmetic Logic Unit (ALU) is a combinational circuit that performs arithmetic and logical operations on binary data.

This ALU supports:
- Data transfer
- Arithmetic operations
- Logical operations

The operation performed is selected using a **3-bit opcode**.

---

## Inputs
- `A` : 32-bit input operand  
- `B` : 32-bit input operand  
- `Op_code` : 3-bit control signal to select the operation  

---

## Outputs
- `Y` : 32-bit result output  

---

## Operation Table

| Op_code| Operation         | Description        
|-------|------------------  |--------------------
| 000   | Pass A             | Output = A 
| 001   | Addition           | A + B 
| 010   | Subtraction        | A − B 
| 011   | AND                | Bitwise AND 
| 100   | OR                 | Bitwise OR 
| 101   | Increment          | A + 1 
| 110   | Decrement          | A − 1 
| 111   | Pass B             | Output = B 

---

## Files Included
- `ALU.v` – Verilog implementation of 32-bit ALU  
- `ALU_tb.v` – Testbench for simulation  
- `README.md` – Project documentation  

---

## Design Description
The ALU is implemented using **combinational logic** with a `case` statement inside an `always @(*)` block.  
Each opcode selects a specific arithmetic or logical operation, and the corresponding result is assigned to the output.

---

## Testbench Description
The testbench:
- Applies different values of `A` and `B`
- Changes `Op_code` to test all ALU operations
- Verifies output `Y` through waveform analysis

---

## Tools Used
- Verilog HDL  
- ModelSim /

---

## Result
Simulation results confirm that the ALU performs all arithmetic and logical operations correctly for the applied test cases.

---

## Conclusion
The 32-bit ALU was successfully designed and verified using Verilog HDL.  
This project demonstrates fundamental concepts of combinational logic design and verification.
