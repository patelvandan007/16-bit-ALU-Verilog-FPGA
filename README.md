# 16-bit ALU Design Using Verilog HDL

## 1. Project Overview

This project presents the design and implementation of a 16-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

The ALU performs 16 different arithmetic, logical, shift, rotation, and comparison operations. It accepts two 16-bit inputs and produces a 32-bit output along with seven status flags.

The design is verified using ModelSim and EDA Playground, with Quartus II used for FPGA synthesis and analysis.

## 2. Design Specifications

| Parameter | Description |
|---|---|
| Design | 16-bit ALU |
| HDL | Verilog |
| Input A, B | 16 bits each |
| Output | 32 bits |
| Select Signal | 4 bits |
| Operations | 16 |
| Architecture | Combinational |
| Status Flags | 7 |

## 3. Features

- 16 arithmetic and logical operations.
- Addition, subtraction, increment, and decrement.
- AND, OR, XOR, and NOT operations.
- Left/right shift and rotation.
- Operand transfer and comparison.
- 16-bit multiplication with 32-bit output.
- Division with zero detection.
- Seven status flags.
- Self-checking Verilog testbench.

## 4. ALU Operation Table

| Select | Operation | Function |
|---|---|---|
| 0000 | ADD | A + B |
| 0001 | SUB | A - B |
| 0010 | INC | A + 1 |
| 0011 | DEC | A - 1 |
| 0100 | AND | A & B |
| 0101 | OR | A \| B |
| 0110 | XOR | A ^ B |
| 0111 | NOT | ~A |
| 1000 | Rotate Left | Circular left rotation |
| 1001 | Rotate Right | Circular right rotation |
| 1010 | Arithmetic Right Shift | Sign-preserving shift |
| 1011 | Logical Left Shift | Left shift with zero fill |
| 1100 | Transfer | Output = A |
| 1101 | Compare | Equal, greater, or smaller |
| 1110 | Multiply | A × B |
| 1111 | Divide | A ÷ B |

## 5. Status Flags

The ALU generates seven flags to indicate operation results and special conditions.

| Flag | Description |
|---|---|
| Carry | Carry/borrow indication |
| Zero | Set when lower 16 output bits are zero |
| Sign | Represents the output sign bit |
| Overflow | Signed arithmetic overflow |
| Parity | Even parity of the lower 8 bits |
| Auxiliary Carry | Auxiliary carry indication |
| DivByZero | Division-by-zero detection |

**Note:** The original Auxiliary Carry logic does not correctly detect subtraction/decrement borrow due to unsigned expression handling. This behavior is preserved in the recovered RTL.

## 6. Project Directory Structure

```text
16-bit-ALU-Verilog-FPGA/
│
├── rtl/
│   └── alu_16bit.v
│
├── tb/
│   └── tb_alu_16bit.v
│
├── docs/
│   └── FPGA_PROJECT_REPORT.pdf
│
├── .gitignore
├── LICENSE
└── README.md
```

## 7. Tools and Technologies

- **Verilog HDL** – RTL design.
- **Quartus II 13.0 SP1 (64-bit)** – FPGA synthesis and analysis.
- **ModelSim** – Functional simulation and waveform verification.
- **EDA Playground** – Online Verilog simulation.

## 8. Simulation and Verification

A Verilog testbench is used to verify all 16 ALU operations and their status flags.

Test scenarios include:

- Arithmetic and logical operations.
- Shift and rotation operations.
- Comparison and multiplication.
- Normal division and division by zero.
- Flag generation and boundary conditions.

The testbench compares expected and actual results and displays PASS/FAIL messages.

## 9. FPGA Synthesis Using Quartus II

The ALU RTL design is compiled and analyzed using Quartus II 13.0 SP1.

The RTL Viewer and Technology Map Viewer can be used to inspect the generated hardware structure and logic implementation.

## 10. Applications

- Digital system design.
- Processor architecture.
- FPGA-based computing.
- Arithmetic and logical processing.
- Verilog HDL learning and implementation.

## 11. Future Scope

- Parameterized ALU for different data widths.
- Improved status flag logic.
- Signed multiplication and division.
- Pipelined architecture.
- Integration with a complete processor.
- FPGA hardware testing and optimization.

## 12. References

- *Digital Design* – M. Morris Mano.
- *Verilog HDL* – Samir Palnitkar.
- Intel Quartus II Documentation.
- ModelSim User Manual.

## 13. Author

**Vandan Patel**

**Project:** Design and Implementation of a 16-bit ALU with All Possible Flags.

**Technologies:** Verilog HDL | ModelSim | Quartus II | FPGA

---

⭐ If you find this project useful, consider giving the repository a star!
