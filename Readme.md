# AquaGuard-RTL

### Fault-Aware Smart Irrigation Controller Using Verilog HDL

**AquaGuard-RTL** is a Verilog HDL-based digital controller that models an automated irrigation system with fault detection, flow monitoring, and safety-oriented pump control.

The design uses a Finite State Machine (FSM) to manage irrigation and respond to abnormal operating conditions.

## 1. Project Features

- Automatic irrigation control based on soil moisture status.
- Water-flow monitoring.
- Missing-flow timeout detection.
- Invalid sensor detection.
- Abnormal current fault input.
- Manual emergency stop.
- Fault latching and controlled fault reset.
- Safety-based pump output control.

## 2. Controller Architecture

The controller uses three FSM states:

| State | Encoding | Function |
|---|---|---|
| IDLE | 00 | Pump disabled |
| IRRIGATING | 01 | Irrigation operation |
| FAULT | 10 | Fault condition; pump disabled |

### Controller Inputs

- `clk` – Clock signal
- `rst` – Reset signal
- `soil_dry` – Soil dryness indication
- `flow_detected` – Water-flow indication
- `current_fault` – Abnormal current indication
- `sensor_valid` – Sensor validity indication
- `manual_stop` – Manual emergency stop
- `fault_reset` – Fault reset request

### Controller Outputs

- `pump_enable` – Pump control output
- `fault_latched` – Latched fault indication
- `state` – Current FSM state

## 3. Verification and Simulation

The design was tested using Icarus Verilog.

**Simulation result: 16/16 test cases passed.**

The verification covers:

1. Reset operation.
2. Starting irrigation when soil is dry.
3. Normal water-flow detection.
4. Stopping irrigation when soil is no longer dry.
5. Missing-flow timeout detection.
6. Safe fault reset.
7. Invalid sensor detection.
8. Sensor recovery and fault reset.
9. Abnormal current detection.
10. Current fault reset.
11. Manual emergency stop.
12. Sensor failure during irrigation.
13. Fault reset blocked by invalid sensor.
14. Current fault during irrigation.
15. Fault reset blocked by abnormal current.
16. Simultaneous sensor and current faults.

GTKWave was used to inspect simulation waveforms.

## 4. Synthesis Results

Generic RTL synthesis was performed using Yosys.

**Tool version:** Yosys 0.72+141

| Parameter | Result |
|---|---:|
| Total wires | 63 |
| Wire bits | 135 |
| Public wires | 12 |
| Public wire bits | 44 |
| Ports | 11 |
| Port bits | 12 |
| Generic logic cells | 56 |
| Yosys check problems | 0 |

### Selected Generic Cell Statistics

| Cell Type | Count |
|---|---:|
| Multiplexers | 16 |
| Logic AND | 5 |
| Logic NOT | 5 |
| Logic OR | 1 |
| Equality | 2 |
| Inequality | 10 |
| Sequential cells | 4 |
| Adders | 1 |

These are generic synthesis statistics, not FPGA-specific resource utilisation or physical ASIC area.

## 5. Tools and Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Yosys
- Git and GitHub
- GitHub Actions
- Visual Studio Code

## 6. Project Structure

```text
AquaGuard-RTL/
│
├── rtl/
│   └── aquaguard_controller.v
│
├── testbench/
│   └── aquaguard_controller_tb.v
│
├── simulation/
│   ├── aquaguard.vcd
│   └── test_results.txt
│
├── docs/
│   ├── architecture.md
│   ├── fsm_diagram.md
│   └── synthesis_report.md
│
├── .github/
│   └── workflows/
│       └── synthesis.yml
│
└── README.md
```

## 7. Running the Simulation

Install Icarus Verilog and GTKWave.

From the project directory, run:

```bash
iverilog -g2012 -o simulation/aquaguard.vvp rtl/aquaguard_controller.v testbench/aquaguard_controller_tb.v
```

Run the simulation:

```bash
vvp simulation/aquaguard.vvp
```

Open the waveform:

```bash
gtkwave simulation/aquaguard.vcd
```

## 8. Automated Synthesis

The repository includes a GitHub Actions workflow that runs Yosys synthesis automatically when changes are pushed to the `main` branch.

The workflow generates:

- A Yosys synthesis report.
- A synthesised Verilog netlist.
- A downloadable GitHub Actions artifact.

## 9. Design Limitations

- The current project is an RTL simulation and synthesis implementation.
- Physical soil moisture and flow sensors are not integrated into this RTL design.
- A real pump requires an appropriate external driver circuit and power supply.
- Input synchronisation and signal conditioning are required for practical hardware integration.
- FPGA-specific mapping and timing analysis have not yet been performed.

## 10. Future Improvements

- FPGA implementation.
- SystemVerilog-based verification.
- Advanced timing analysis.
- Hardware integration with physical sensors.
- Further RTL optimisation.

## 11. Project Status

**Version:** 1.0.0

**Status:** Initial student project implementation, simulation-verified and successfully synthesised using Yosys.

This project demonstrates practical application of Verilog HDL, FSM design, fault handling, simulation-based verification, and generic RTL synthesis.
