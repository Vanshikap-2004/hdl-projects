# Verilog 4-Bit Full Adder

## Aim
To design and simulate a **4-bit Full Adder** using **Verilog HDL** and verify its functionality using a testbench.

---

## Theory
A full adder is a combinational logic circuit that adds two binary bits along with a carry input.

In a **4-bit full adder**:
- Inputs: Two 4-bit numbers `A` and `B`
- Carry input: `Cin`
- Outputs: 4-bit sum `Sum` and carry output `Cout`

The addition operation is given by:
{Cout, Sum} = A + B + Cin


---

## Files Included
- `4bitFA.v` – Verilog implementation of 4-bit Full Adder  
- `4bitFA_tb.v` – Testbench for simulation  
- `README.md` – Project documentation  

---

## Design Description
The 4-bit full adder is implemented using **behavioral modeling** in Verilog.
A 5-bit internal wire is used to store the result of addition:
- Lower 4 bits represent the sum
- The most significant bit represents the carry output

---

## Testbench Description
The testbench:
- Applies different combinations of inputs `A`, `B`, and `Cin`
- Observes the outputs `Sum` and `Cout`
- Confirms correct functionality through simulation

---

## Tools Used
- Verilog HDL  
- ModelSim 

---

## Result
The simulation results confirm that the 4-bit Full Adder produces the correct sum and carry output for all tested input combinations.

---

## Conclusion
The Verilog-based 4-bit Full Adder was successfully designed and verified using a testbench.  
This project demonstrates basic combinational logic design and simulation using Verilog HDL.
