# Design and Functional Verification of a 4:1 Multiplexer using Verilog HDL

## 1. Project Overview

This project implements a 4:1 Multiplexer (MUX) using Verilog HDL and verifies its functionality through simulation.

A multiplexer is a combinational digital circuit that selects one of multiple input signals and forwards the selected signal to a single output based on select lines.

## 2. Design Specifications

| Parameter | Specification |
|---|---|
| Circuit | 4:1 Multiplexer |
| Data inputs | 4 |
| Select lines | 2 |
| Output | 1 |
| Design type | Combinational logic |
| HDL | Verilog |
| Simulator | Icarus Verilog |
| Waveform viewer | GTKWave |

## 3. Block Diagram

The multiplexer consists of four data inputs, two select lines and one output.

- S1S0 = 00 → Y = I0
- S1S0 = 01 → Y = I1
- S1S0 = 10 → Y = I2
- S1S0 = 11 → Y = I3

## 4. Truth Table

| S1 | S0 | Output |
|---|---|---|
| 0 | 0 | I0 |
| 0 | 1 | I1 |
| 1 | 0 | I2 |
| 1 | 1 | I3 |

## 5. RTL Implementation

The multiplexer is implemented using Verilog HDL and variable bit selection.

```verilog
assign Y = I[S];
```

## 6. Functional Verification

A testbench was developed to verify the functionality of the multiplexer.

The verification process covers:
- All 16 possible combinations of the four data inputs.
- All four combinations of the select lines.
- A total of 64 test cases.

The output is checked against the expected selected input using a conditional comparison.

## 7. Simulation Results

- Total test cases: 64
- Passed test cases: 64
- Failed test cases: 0
- Simulation status: Successful

## 8. Waveform Analysis

The design was simulated using Icarus Verilog, and the generated
waveform was analyzed using GTKWave.

### Simulation Waveform

![4:1 MUX Simulation Waveform](waveforms/mux4to1_waveform.png)

## 9. Tools Used

- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- GTKWave

## 10. Key Learning Outcomes

- Understanding combinational logic design.
- Implementing a multiplexer using Verilog HDL.
- Writing and executing Verilog testbenches.
- Performing functional verification.
- Generating and analyzing simulation waveforms.
## 11. How to Run the Project

### Prerequisites
- Icarus Verilog
- GTKWave
- Visual Studio Code (optional)

### Step 1: Clone the repository

```bash
git clone https://github.com/Sandhyakorada/4-to-1-Multiplexer-Verilog.git
```

### Step 2: Navigate to the project folder

```bash
cd 4-to-1-Multiplexer-Verilog
```

### Step 3: Compile the Verilog files

```bash
iverilog -o simulation/mux4to1_sim src/mux4to1.v testbench/tb_mux4to1.v
```

### Step 4: Run the simulation

```bash
vvp simulation/mux4to1_sim
```

### Step 5: View the waveform

```bash
gtkwave simulation/mux4to1.vcd
```

The GTKWave application displays the input signals, select lines and output waveform.

## 12. Author

Developed as part of a hands-on RTL design and verification learning project.
