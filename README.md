# SWYNEX VLSI Design Internship - Task 02: Write Verilog

## Overview
This repository contains my work for Task 02 of the SWYNEX VLSI Design Internship. Building on the logic specification and 16-state truth table from Task 01 (`practice-data.csv`), I implemented a small, synthesizable Verilog RTL module (`digital_controller.v`) for the simulated Digital Controller.

## Module Architecture & Logic
The controller is modeled as a synchronous, rising-edge-triggered digital circuit with active-high reset priority:

* **Boolean Equation:** `out = (~reset) & enable & input_a & input_b`
* **Ports:**
  * `clk` (input wire): Rising-edge clock signal.
  * `reset` (input wire): Synchronous active-high reset (`1` forces `out` to `0`, overriding all other inputs).
  * `enable` (input wire): Active-high enable (`0` holds `out` at `0`).
  * `input_a`, `input_b` (input wire): Single-bit binary data inputs.
  * `out` (output reg): Registered 1-bit output updated on `posedge clk`.

## Tools & Workflow
1. Reviewed the supplied Task 02 files (`practice-data.csv`, `data-dictionary.csv`, and `validation-template.csv`) alongside the Task 01 specification.
2. Wrote the synthesizable RTL module in `digital_controller.v` using standard Verilog-2001 syntax.
3. Verified the RTL branching against normal operation (`T08`), reset override (`T16`), missing-input handling, and non-binary input constraints, recording all observations in `validation-results.csv`.

## Assumptions & Limitations
* **Clock & Reset:** `practice-data.csv` does not include a clock column, so state updates are assumed to occur on the positive edge of `clk` with a synchronous active-high reset.
* **Signal Format:** All inputs and outputs are strictly 1-bit binary signals (`0` or `1`). Blank or non-binary values are treated as invalid inputs rather than silently replaced with `0`.
* **Simulation Scope:** This task covers RTL coding and static logic verification. Full testbench waveform simulation is scheduled for Task 03.
* **Timing:** Propagation delays, setup/hold times, and clock frequency constraints are not defined in the supplied dataset.

## Files Included
* `digital_controller.v` — Synthesizable Verilog module implementing the Digital Controller logic.
* `practice-data.csv` — Original 16-row synthetic input dataset (unchanged).
* `data-dictionary.csv` — Field definitions for the input dataset.
* `validation-template.csv` — Original validation template provided for the task.
* `validation-results.csv` — Completed validation log with expected vs. observed results.