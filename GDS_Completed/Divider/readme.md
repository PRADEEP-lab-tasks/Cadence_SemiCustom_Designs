
# RTL to GDSII Implementation of a Parameterized Divider Using Cadence

## Overview

This project demonstrates the complete **RTL-to-GDSII physical design flow** of a parameterized binary divider implemented using **Cadence EDA tools**. The design performs unsigned integer division using the **Restoring Division Algorithm**, generating both quotient and remainder outputs. The project covers all stages from RTL design and functional verification to synthesis, floorplanning, placement, clock tree synthesis (CTS), routing, physical verification, and final GDSII generation.

## Design Specifications

| Parameter | Value |
|-----------|--------|
| Module Name | divider |
| Algorithm | Restoring Division |
| Data Width | 16-bit (parameterizable) |
| Inputs | clk, rst_n, start, dividend, divisor |
| Outputs | quotient, remainder, busy, done, div_by_zero |
| Design Style | Synchronous FSM-based Architecture |

---

## Features

- Parameterized data width (`W`)
- Finite State Machine (FSM) controlled operation
- Supports quotient and remainder generation
- Division-by-zero detection
- Busy and done status indicators
- Fully synthesizable Verilog RTL
- Complete RTL-to-GDSII implementation using Cadence tools

---

## RTL Architecture

The divider consists of:

### Control Unit (FSM)

Three states are implemented:

- **IDLE**: Waits for the start signal
- **RUN**: Performs restoring division iterations
- **DONE**: Outputs final quotient and remainder

### Datapath Components

- Quotient Register (`Q`)
- Divisor Register (`D`)
- Remainder Register (`R`)
- Iteration Counter (`cnt`)
- State Registers

The design repeatedly shifts and subtracts the divisor from the partial remainder to generate the quotient bits.

---

## RTL Simulation

### Test Cases Verified

- Normal Division
- Division by One
- Dividend Less Than Divisor
- Equal Dividend and Divisor
- Division by Zero
- Randomized Input Testing

### Functional Verification Results

The RTL successfully produced:

- Correct Quotients
- Correct Remainders
- Proper FSM State Transitions
- Accurate Division-by-Zero Detection

---

## RTL-to-GDS Flow

The complete ASIC implementation was carried out using Cadence tools.

### 1. RTL Design
- Verilog HDL coding
- Lint and syntax verification
- Functional simulation

### 2. Logic Synthesis
- Technology mapping
- Area and timing optimization
- Netlist generation

### 3. Floorplanning
- Core area definition
- IO placement
- Power planning

### 4. Placement
- Standard cell placement
- Congestion optimization

### 5. Clock Tree Synthesis (CTS)
- Clock distribution network generation
- Clock skew optimization

### 6. Routing
- Global routing
- Detailed routing
- Design Rule Check (DRC) clean routing

### 7. Physical Verification
- DRC Verification
- Layout Versus Schematic (LVS) Verification

### 8. GDSII Generation
- Final tapeout-ready GDS file generation

---

## Cadence Tools Used

- Cadence Genus (Synthesis)
- Cadence Innovus (Physical Design)
- Cadence Virtuoso (Layout Visualization)
- Cadence Pegasus/Assura (Physical Verification)

---

## Results

### Achievements

✅ Functional RTL Verification

✅ Successful Logic Synthesis

✅ Timing Closure Achieved

✅ CTS Completed

✅ Routing Completed

✅ DRC Clean Layout

✅ LVS Matched

✅ Final GDSII Generated

---

## Repository Structure

```text
Divider/
│
├── RTL/
│   ├── divider.v
│   └── testbench.v
│
├── Synthesis/
│   ├── reports/
│   └── netlist/
│
├── Physical_Design/
│   ├── floorplan/
│   ├── placement/
│   ├── cts/
│   ├── routing/
│   └── reports/
│
├── GDS/
│   └── divider.gds
│
├── Images/
│   ├── rtl_simulation.png
│   ├── floorplan.png
│   ├── placement.png
│   ├── cts.png
│   ├── routing.png
│   └── final_layout.png
│
└── README.md
```

---

## Applications

- Arithmetic Processing Units
- Embedded Systems
- DSP Architectures
- Custom ASIC Design Projects
- Digital VLSI Education and Research

---

## Future Improvements

- Signed Division Support
- Higher Throughput Architecture
- Pipelined Divider Implementation
- Low-Power Optimization
- Performance Comparison with Non-Restoring Divider

---

## Author

**Pradeep**

RTL to GDSII implementation carried out using Cadence EDA tools as part of a VLSI Physical Design and ASIC Design workflow.
