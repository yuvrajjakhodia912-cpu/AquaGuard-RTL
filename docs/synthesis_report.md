

\# AquaGuard-RTL Synthesis Report



\## 1. Overview



AquaGuard-RTL was synthesised using Yosys to evaluate its generic hardware logic representation.



\## 2. Synthesis Environment



\- Tool: Yosys

\- Version: 0.72+141

\- HDL: Verilog

\- Top module: aquaguard\_controller

\- Platform: GitHub Actions (Ubuntu)



\## 3. Synthesis Results



| Parameter | Result |

|---|---:|

| Total wires | 63 |

| Total wire bits | 135 |

| Public wires | 12 |

| Public wire bits | 44 |

| Input/output ports | 11 |

| Port bits | 12 |

| Total generic cells | 56 |

| Yosys check problems | 0 |



\## 4. Important Logic Statistics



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



\## 5. Synthesis Observations



\- Verilog parsing completed successfully.

\- The design hierarchy was checked.

\- Process conversion and optimisation completed.

\- Sequential logic was identified.

\- Yosys reported zero problems during the check pass.

\- A synthesised Verilog netlist was generated.



\## 6. Limitations



These statistics represent generic Yosys synthesis results.



They do not represent:

\- Actual FPGA LUT utilisation.

\- Physical chip area.

\- Maximum operating frequency.

\- Power consumption.

\- ASIC fabrication results.



Technology-specific mapping and timing analysis are future improvements.



\## 7. Conclusion



AquaGuard-RTL successfully passed the generic Yosys synthesis flow.



The synthesis results provide an initial assessment of the controller's hardware logic structure and establish a baseline for future optimisation.



