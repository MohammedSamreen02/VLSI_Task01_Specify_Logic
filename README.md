# VLSI Task 01: Specify Logic (`digital_controller`)

## Overview
This project implements and verifies a 2-input AND digital controller with active-high synchronous/combinational reset (`rst`) and enable (`en`) control signals in Verilog HDL.

## Port Specification

| Signal | Direction | Description |
| :--- | :--- | :--- |
| `a` | Input | First data input |
| `b` | Input | Second data input |
| `en` | Input | Active-high enable (`1` = enabled, `0` = disabled) |
| `rst` | Input | Active-high reset (`1` = forces output `y` to `0`) |
| `y` | Output | Controller output (`a & b` when `rst=0` and `en=1`, else `0`) |

## Functional Behavior & Design Decisions
- **Priority of Reset:** Active-high `rst` overrides `en` and forces `y = 0` immediately.
- **Enable Gating:** When `rst = 0` and `en = 0`, the output stays `0` regardless of `a` and `b`.
- **Active Operation:** Only when `rst = 0` and `en = 1` does `y = a & b` (`y = 1` at `a=1, b=1`).
- **Limitations:** Purely combinational behavior without clock-edge synchronization or setup/hold timing modeling.

## Verification & Simulation
Simulated across all 16 input combinations (`0000` to `1111`) using **Icarus Verilog (`iverilog` / `vvp`)** and inspected in **GTKWave (`wave.vcd`)**. All test cases in `validation-template.csv` passed (`y = 1` exclusively at `80000 ps` when `rst=0, en=1, a=1, b=1`).

## Files Included
- `digital_controller.v` – RTL design module
- `tb_digital_controller.v` – Exhaustive 16-case testbench
- `validation-template.csv` – Completed validation test results
- `wave.vcd` – VCD waveform dump