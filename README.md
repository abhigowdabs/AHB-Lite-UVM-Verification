# AHB-Lite UVM Verification Environment

## Overview
This project implements a complete UVM-based verification environment for an AHB-Lite Slave DUT. The verification environment uses constrained random verification, assertions (SVA), scoreboard-based checking, and functional coverage to verify protocol compliance and data integrity.

---

## Features
- UVM Testbench Architecture
- Driver, Sequencer, Monitor, Agent, Environment
- Scoreboard with Reference Memory Model
- Functional Coverage Collection
- SystemVerilog Assertions (SVA)
- Constrained Random Verification
- Regression Testing
- Multiple Testcases Support

---

## Verification Components

### UVM Components
- Sequence Item
- Sequences
- Sequencer
- Driver
- Monitor
- Agent
- Environment
- Scoreboard
- Testcases

### Assertions Implemented
- Address Stability Check
- HTRANS Protocol Check
- Address Alignment Check
- X/Z Detection Checks
- Response Validation Checks

### Functional Coverage
- Read/Write Coverage
- Transfer Type Coverage
- Address Coverage
- Burst Type Coverage
- Transfer Size Coverage

---

## Testcases Implemented

| Testcase | Description | Status |
|-----------|-------------|---------|
| WRITE_ONLY | Verifies write transactions | ✅ PASS |
| READ_ONLY | Verifies read transactions | ✅ PASS |
| MIXED | Random read/write transactions | ✅ PASS |
| WRITE_READ | Write followed by read verification | ✅ PASS |

---

## Regression Summary

```text
Compilation  : PASS
Simulation   : PASS
Assertions   : PASS
Coverage     : PASS
Regression   : PASS
```

---

## Tools Used
- SystemVerilog
- UVM 1.1d
- QuestaSim 10.6c

---

## Project Structure

```text
AHB-Lite-UVM-Verification
│
├── ahb_interface.sv
├── ahb_sequence_item.sv
├── ahb_sequence.sv
├── ahb_sequencer.sv
├── ahb_driver.sv
├── ahb_monitor.sv
├── ahb_agent.sv
├── ahb_scoreboard.sv
├── ahb_env.sv
├── ahb_test.sv
├── ahb_assert_checker.sv
├── ahb_cov_collector.sv
├── ahb_bind_all.sv
├── ahb_lite_slave.sv
├── ahb_tb_top.sv
├── ahb_top.svh
└── regression_run.do
```

---

## Verification Methodology
- Constrained Random Verification (CRV)
- Assertion Based Verification (ABV)
- Coverage Driven Verification (CDV)
- Scoreboard Based Data Checking

---

## Future Enhancements
- Wait State Verification
- Error Response Verification
- Burst Transfer Verification
- Code Coverage Integration
- Advanced AHB Protocol Scenarios

---

## Connect With Me

**Abhi Gowda B S**

VLSI Design & Verification Enthusiast

🔗 GitHub: https://github.com/abhigowdabs  
🔗 LinkedIn: https://www.linkedin.com/in/abhigowdabs  

⭐ If you found this project useful, consider giving it a star.