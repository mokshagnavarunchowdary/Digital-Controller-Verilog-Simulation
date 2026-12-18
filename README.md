
# Digital Controller – Simulated Project

## 1. Project Overview
This project implements and verifies a combinational digital controller
using Verilog HDL.

The controller produces an output based on reset, enable,
input_a and input_b.

## 2. Input and Output Signals

Inputs:
- reset
- enable
- input_a
- input_b

Output:
- output_y

## 3. Boolean Logic

The derived Boolean expression is:

Y = ~reset & enable & input_a & input_b

The output becomes HIGH only when:
- reset = 0
- enable = 1
- input_a = 1
- input_b = 1

For all other combinations, output is LOW.

## 4. Design Decisions and Assumptions

- Reset is treated as active HIGH.
- Reset forces the output LOW.
- Enable must be HIGH for operation.
- Both data inputs must be HIGH.
- The design is combinational.
- No clock signal is specified in the supplied requirements.

## 5. Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave

## 6. Verification

- 16 input combinations tested.
- Expected and observed outputs compared.
- Simulation completed successfully.
- GTKWave used for waveform inspection.

Reported result:
- Passed: 16
- Failed: 0

## 7. Limitations

- Verification is limited to the supplied 16 test cases.
- No clocked or sequential behaviour was specified.
- No timing or hardware implementation analysis was performed.
- The design is a simulated logic model.

## 8. Project Structure

02_Logic_Design/
03_Verilog_Code/
04_validation/
05_evidence/

## 9. Conclusion

The digital controller was implemented using
a Boolean expression in Verilog HDL.

Simulation results matched the expected outputs
for all 16 supplied test cases.
