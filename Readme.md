
# AquaGuard-RTL

## Fault-Aware Smart Irrigation Controller Using Verilog HDL

### Project Overview
AquaGuard-RTL is a digital controller designed to
manage irrigation and detect abnormal operating
conditions using Verilog HDL.

### Main Features
- Automatic irrigation control
- Soil moisture status input
- Water-flow monitoring
- Missing-flow timeout detection
- Sensor fault detection
- Pump current fault input
- Manual emergency stop
- Fault latching and reset

### Controller States

| State      | Encoding | Function |
|------------|----------|----------|
|    IDLE    |    00    | Pump OFF |
| IRRIGATING |    01    | Pump ON  |
|   FAULT    |    10    | Pump OFF |

### Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

### Verification
The initial testbench contains 11 test cases.

Reported simulation result: 11/11 passed.

### Project Structure
- rtl: Main Verilog design
- testbench: Verification code
- simulation: Simulation outputs
- docs: Engineering documentation