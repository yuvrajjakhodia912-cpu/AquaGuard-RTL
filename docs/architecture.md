
# AquaGuard-RTL Architecture

## 1. Overview

AquaGuard-RTL is a Verilog-based fault-aware
irrigation controller using a Finite State Machine (FSM).

## 2. Controller Inputs

| Input | Purpose |
|---|---|
| clk | System clock |
| rst | Reset |
| soil_dry | Indicates dry soil |
| flow_detected | Indicates water flow |
| sensor_valid | Indicates valid sensor data |
| current_fault | Indicates abnormal current |
| manual_stop | Manual pump shutdown |
| fault_reset | Fault reset request |

## 3. Controller Outputs

| Output | Purpose |
|---|---|
| pump_enable | Controls the pump enable signal |
| fault_latched | Indicates a stored fault |

## 4. FSM States

| State | Encoding | Description |
|---|---|---|
| IDLE | 00 | Pump disabled |
| IRRIGATING | 01 | Irrigation active |
| FAULT | 10 | Fault condition; pump disabled |

## 5. Fault Detection

The controller considers:
- Missing water flow
- Invalid sensor data
- Abnormal current
- Manual stop

## 6. Verification

The design was tested using a Verilog testbench
with 11 reported passing test cases.

GTKWave was used to inspect simulation waveforms.

## 7. Design Limitations

This is an RTL simulation project.
Physical sensors require external signal conditioning.
A suitable driver is required for real pump control.
