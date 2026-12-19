
# 4-bit ALU Design using Verilog

## Project Description
This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL.

## Operations
1. Addition
2. Subtraction
3. AND
4. OR
5. XOR
6. NOT
7. Left Shift
8. Right Shift

## Tools Used
- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

## Inputs
- A: 4-bit input
- B: 4-bit input
- Opcode: 3-bit control input

## Output
- Result: 4-bit output
- Carry_out: Carry output

## Simulation
The design was simulated using Icarus Verilog.
All eight operations were tested using a testbench.

## EDA Playground
https://www.edaplayground.com/x/94Ey

## Full Adder Design

A 1-bit Full Adder adds three inputs:
A, B, and Carry-in (Cin).

Sum = A XOR B XOR Cin

Carry-out = (A AND B) OR
            (A AND Cin) OR
            (B AND Cin)

## 4-bit Ripple Carry Adder

The 4-bit Ripple Carry Adder consists of
four 1-bit Full Adders connected in series.

The first Full Adder receives the initial
carry input as 0.

Each Full Adder generates a carry output
that becomes the carry input of the next
Full Adder.

The carry propagates from the least
significant bit (LSB) to the most
significant bit (MSB).

The final carry is the carry-out of
the 4-bit addition.


