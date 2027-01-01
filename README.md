# Swynex_vlsi_task_3
# Swynex VLSI Design Internship — Task 03: Simulate Testbench

## Overview
This repository contains the Verilog testbench simulation and validation documentation for **Task 03 (Simulate testbench)** of the Swynex Technologies VLSI Design Internship (Curriculum V2). The project simulates a fictional digital controller (`digital_controller`) against all 16 synthetic vectors provided in `practice-data.csv`, plus edge-case and constraint-violation checks.

* **Note on Task 02 Reuse:** The testbench (`controller_tb.v`) was initially built during Task 02 and is reused here as the baseline verification environment for Task 03.

## Repository Contents
* `controller_tb.v` — Verilog testbench driving all 16 vectors plus unknown-input and constraint-violation checks.
* `digital_controller.v` — Device Under Test (DUT) implementing the combinational controller logic (`out = (~reset) & enable & input_a & input_b`). *(Ensure this file is present when compiling.)*
* `practice-data.csv` — Original synthetic input dataset (16 records, 6 fields).
* `data-dictionary.csv` — Field definitions and units for the synthetic dataset.
* `validation-template.csv` — Filled validation summary covering normal, missing/unknown, and constraint-violation cases.
* `sim.log` — Captured console output from running the simulation.

## Input Fields & Data Notice
All data used in this repository is **synthetic** practice data only. No credentials, API keys, or personal/client records are included.

| Field | Example | Description |
| :--- | :--- | :--- |
| `case_id` | `T01` | Synthetic identifier (preserved as text) |
| `reset` | `0` | Active-high reset signal |
| `enable` | `0` | Enable signal |
| `input_a` | `0` | Primary input A |
| `input_b` | `0` | Primary input B |
| `expected_output` | `0` | Expected controller output |

## Tools & How to Reproduce
* **Language:** Verilog HDL (`timescale 1ns/1ps`)
* **Recommended Simulator:** Icarus Verilog (`iverilog` + `vvp`) — or any standard IEEE 1364-compatible Verilog simulator (ModelSim, Questa, EDA Playground).

### Compile and Run
```bash
iverilog -o sim.vvp digital_controller.v controller_tb.v
vvp sim.vvp | tee sim.log
