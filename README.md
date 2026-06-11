# 4-bit ALU in Verilog

A 4-bit Arithmetic Logic Unit (ALU) designed in Verilog and simulated 
using Xilinx Vivado. Supports 5 operations selected by a 3-bit opcode.

## Operations

| sel | Operation | Description          |
|-----|-----------|----------------------|
| 000 | ADD       | a + b (with carry)   |
| 001 | SUB       | a - b (2's complement)|
| 010 | AND       | a & b                |
| 011 | OR        | a \| b                |
| 100 | XOR       | a ^ b                |

## Module Ports

| Port | Direction | Width | Description        |
|------|-----------|-------|--------------------|
| a    | input     | 4-bit | Operand A          |
| b    | input     | 4-bit | Operand B          |
| sel  | input     | 3-bit | Operation select   |
| out  | output    | 4-bit | Result             |
| cout | output    | 1-bit | Carry out          |

## Simulation Waveform

Simulated in Xilinx Vivado with two input test sets covering all 5 operations.

![ALU Simulation Waveform](waveform.png)

## Verification Results

**Test Set 1: a = 1010, b = 1111**

| Operation | Output | Carry |
|-----------|--------|-------|
| ADD       | 1001   | 1     |
| SUB       | 1011   | 0     |
| AND       | 1010   | 0     |
| OR        | 1111   | 0     |
| XOR       | 0101   | 0     |

**Test Set 2: a = 0110, b = 1101**

| Operation | Output | Carry |
|-----------|--------|-------|
| ADD       | 0011   | 1     |
| SUB       | 1001   | 0     |
| AND       | 0100   | 0     |
| OR        | 1111   | 0     |
| XOR       | 1011   | 0     |

## Tools Used

- Xilinx Vivado WebPACK (Simulation)
- VS Code with Verilog-HDL extension

## About

Built as part of a structured FPGA and digital design learning plan.  
**IIT Hyderabad — EE IC Design, Year 1**
