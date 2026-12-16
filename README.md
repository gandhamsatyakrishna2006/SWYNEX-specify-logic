SWYNEX VLSI Internship – Task 1: Specify Logic

1. Project Objective

To derive a digital logic function from the supplied synthetic practice dataset, create its truth table, implement the logic using Verilog HDL, and verify its behaviour through simulation.

2. Input and Output Signals

- reset
- enable
- input_a
- input_b
- Y (Output)

3. Derived Boolean Expression

Based on the 16 rows in the supplied practice dataset:

Y = (~reset) & enable & input_a & input_b

The output is 1 only when reset = 0, enable = 1, input_a = 1, and input_b = 1.

4. Design Assumptions

- Reset is assumed to be active-high.
- When reset = 1, output Y is 0.
- No clock signal is included in the supplied dataset.
- The implemented design is combinational.
- Synchronous or asynchronous reset behaviour is not specified.
- The Boolean expression is derived from the supplied expected-output values and should be confirmed if required by the mentor.

5. Tools Used

- Ubuntu Linux
- Visual Studio Code
- Verilog HDL
- Icarus Verilog
- GTKWave

6. Project Files

- logic_design.v – Verilog design.
- logic_design_tb.v – Simulation testbench.
- truth_table.csv – Complete truth table.
- assumptions.txt – Design assumptions.
- validation_results.csv – Validation records.
- logic_wave.vcd – Simulation waveform data.
- waveform_evidence.png – Waveform screenshot.

7. Validation

Three simulation cases were executed:

1. Normal input – PASS.
2. Enable disabled – PASS.
3. Reset asserted – PASS.

Missing or empty input behaviour has not been tested because it is not defined in the supplied dataset.

8. Limitations

- The dataset is synthetic practice data.
- Clock behaviour is not specified.
- Reset timing behaviour is not specified.
- Missing-input handling requires clarification.

9. Conclusion

The derived logic was implemented using Verilog HDL and verified using Icarus Verilog. The generated waveform was inspected using GTKWave.