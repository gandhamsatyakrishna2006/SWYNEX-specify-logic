# Digital Logic Controller – VLSI Internship

## 1. Project Objective
The objective of this project is to design and validate a simple digital logic controller using Verilog HDL.

## 2. Inputs and Output

| Signal | Description |
|---|---|
| reset | Reset input |
| enable | Enable input |
| input_a | Input A |
| input_b | Input B |
| Y | Output |

## 3. Boolean Expression

Y = (~reset) & enable & input_a & input_b

The output becomes HIGH only when reset=0, enable=1, input_a=1 and input_b=1.

## 4. Design Assumptions
- Reset is assumed to be active HIGH.
- When reset=1, output Y is 0.
- No clock input is specified in the provided dataset.
- Therefore, the current design is treated as a combinational circuit.
- Synchronous or asynchronous reset behavior is not specified.

## 5. Tools Used
- Ubuntu 20.04.6 LTS
- Visual Studio Code
- Icarus Verilog
- GTKWave

## 6. Project Files
- logic_design.v – Verilog design
- logic_design_tb.v – Testbench
- truth_table.csv – Complete truth table
- assumptions.txt – Design assumptions
- validation_results.csv – Simulation validation results
- logic_wave.vcd – Waveform data
- waveform_evidence.png – Waveform screenshot

## 7. Validation Summary

Four simulation cases were checked:
1. Normal input – Expected 1, Observed 1.
2. Enable disabled – Expected 0, Observed 0.
3. Reset asserted – Expected 0, Observed 0.
4. Unknown input – Expected X, Observed X.

All four observed results matched their expected simulation results.

## 8. Limitations
- The unknown input test represents an undefined digital input (X). It is not exactly equivalent to a blank or missing CSV field.
- Missing or empty input handling requires a separately defined specification.
- Clock-based and sequential behavior are not included because no clock signal is provided.

## 9. Conclusion
The Boolean logic was implemented using Verilog HDL and successfully simulated using Icarus Verilog. The simulation output was inspected using GTKWave.