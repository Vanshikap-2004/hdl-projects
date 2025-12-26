# Verilog 74LS161 4-Bit Synchronous Counter

## Aim
To design and simulate a **4-bit synchronous binary counter (74LS161 equivalent)** using **Verilog HDL** and verify its operation using a testbench.

---

## Theory
The **74LS161** is a 4-bit synchronous counter with:
- Asynchronous active-low clear
- Parallel data loading
- Count enable controls
- Ripple Carry Output (RCO)

### Key Features:
- **CLR_n**: Active-low asynchronous reset
- **LOAD_n**: Active-low parallel load enable
- **ENP & ENT**: Both must be HIGH for counting
- **RCO**: Goes HIGH when count reaches `1111` and `ENT = 1`

---

## Files Included
- `LS161a.v` – Verilog implementation of the 74LS161 counter  
- `LS161a_tb.v` – Testbench for simulation  
- `README.md` – Project documentation  

---

## Design Description
The counter increments synchronously on the **rising edge of the clock** when both enable signals are HIGH.
- If `CLR_n = 0`, the counter resets to `0000`
- If `LOAD_n = 0`, parallel data `D` is loaded into `Q`
- If `ENP = 1` and `ENT = 1`, the counter increments
- `RCO` is asserted when the counter reaches terminal count (`1111`)

---

## Testbench Description
The testbench performs the following:
- Applies asynchronous reset
- Loads a parallel value
- Enables counting
- Verifies counter increment and RCO assertion
- Stops simulation after verification

---

## Tools Used
- Verilog HDL  
- ModelSim 

---

## Result
Simulation results confirm:
- Correct reset behavior
- Successful parallel loading
- Proper counting operation
- Correct generation of Ripple Carry Output (RCO)

---

## Conclusion
The 4-bit synchronous counter was successfully implemented and verified using Verilog HDL.  
This project demonstrates practical understanding of **counters, control signals, and synchronous digital design**.
