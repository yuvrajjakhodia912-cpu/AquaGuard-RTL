\# AquaGuard-RTL FSM State Transition Diagram



The controller uses three states:



\- IDLE (00): Pump is OFF.

\- IRRIGATING (01): Pump can operate when safety conditions are valid.

\- FAULT (10): Pump is OFF and a fault is latched.



```mermaid

stateDiagram-v2

&#x20;   \[\*] --> IDLE



&#x20;   IDLE --> IRRIGATING: soil\_dry and sensor\_valid and no current\_fault



&#x20;   IRRIGATING --> IDLE: soil is not dry

&#x20;   IRRIGATING --> IDLE: manual\_stop



&#x20;   IRRIGATING --> FAULT: sensor invalid

&#x20;   IRRIGATING --> FAULT: current fault

&#x20;   IRRIGATING --> FAULT: flow timeout



&#x20;   FAULT --> IDLE: fault\_reset and safe conditions

