SWYNEX Internship – Task 2

Digital Controller Using Verilog HDL

1. Project Overview

This project implements a simple digital controller using Verilog HDL. The controller generates an output based on reset, enable, and two input signals.

2. Objective

To design and verify a combinational logic circuit using Verilog HDL.

3. Tools Used

- Xilinx Vivado
- Verilog HDL
- Vivado Behavioral Simulation

4. Design Description

The digital controller has four inputs:

- reset
- enable
- input_a
- input_b

It has one output:

- controller_out

5. Boolean Expression

controller_out = (~reset) & enable & input_a & input_b

6. Verification

A Verilog testbench was created to verify the design using 16 test cases.

Simulation results:

- Total test cases: 16
- Passed test cases: 16
- Failed test cases: 0

7. Conclusion

The digital controller was successfully designed and verified using Verilog HDL in Xilinx Vivado. All 16 test cases passed successfully.