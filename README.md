# SAR ADC Controller in Verilog

This repository contains the RTL implementation and verification environment for a Successive Approximation Register (SAR) Analog-to-Digital Converter (ADC) controller. The design is implemented in Verilog and simulated using Xilinx Vivado.

## Project Structure

The repository is organized to contain only the essential source code and project configurations, keeping it lightweight and clean:

```text
sar_adc/
├── sar_adc.srcs/               # Verilog source and simulation files
│   ├── sources_1/new/
│   │   └── sar_controller.v    # Main RTL module for the SAR ADC logic
│   └── sim_1/new/
│       └── tb_sar.v            # Testbench for verifying the controller
├── .gitignore                  # Ignores Vivado cache and build artifacts
├── sar_adc.xpr                 # Vivado Project File
└── tb_sar_behav.wcfg           # Vivado Waveform Configuration File
