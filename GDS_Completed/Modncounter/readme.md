
# RTL to GDSII Implementation of a Parameterized Mod-N Counter Using Cadence

## Overview

This project presents the complete **RTL-to-GDSII ASIC implementation** of a parameterized **Mod-N Counter** using **Cadence Genus and Innovus**. The design counts from `0` to `N-1` and automatically resets to zero upon reaching the terminal count value.

The project demonstrates a full custom ASIC design flow including RTL design, functional verification, logic synthesis, floorplanning, placement, clock tree synthesis (CTS), routing, physical verification, and final GDSII generation.

---

## Design Specifications

| Parameter | Value |
|------------|---------|
| Module Name | modn_counter |
| Counter Type | Mod-N Up Counter |
| Default Modulus | 10 |
| Counter Width | 4-bit |
| Clock | Positive Edge Triggered |
| Reset | Active-Low Asynchronous Reset |
| Enable Control | Yes |
| Terminal Count Output | Yes |

---

## Features

- Parameterized modulus (`N`)
- Parameterized counter width (`W`)
- Enable-controlled counting
- Asynchronous active-low reset
- Terminal count pulse generation
- Synthesizable Verilog RTL
- ASIC implementation using Cadence tools
- RTL-to-GDSII complete flow

---

## RTL Description

The Mod-N Counter increments on every positive clock edge when the enable signal is asserted.

### Inputs

- `clk` : System clock
- `rst_n` : Active-low asynchronous reset
- `en` : Counter enable

### Outputs

- `count` : Current counter value
- `tc` : Terminal count pulse

### Counter Operation

- Counter starts at `0`.
- Counts upward when `en = 1`.
- When count reaches `(N-1)`, it resets to `0`.
- Terminal count signal (`tc`) is asserted when the maximum count is reached.

---

## RTL Architecture

### Main Blocks

- Counter Register
- Comparator Logic
- Reset Logic
- Enable Logic
- Terminal Count Logic

### Terminal Count Generation

```verilog
assign tc = en && (count == (N-1));
```

This output generates a pulse whenever the counter reaches its maximum programmed value.

---

## Functional Verification

### Test Cases Performed

- Reset Verification
- Counter Enable Verification
- Terminal Count Verification
- Wrap-Around Operation
- Continuous Counting
- Multiple Reset Scenarios

### Verification Results

✅ Correct Counter Increment

✅ Proper Wrap-Around at N-1

✅ Correct Terminal Count Pulse

✅ Successful Reset Operation

✅ Functional RTL Validation Passed

---

# ASIC Physical Design Flow

The complete RTL-to-GDSII implementation was completed using Cadence EDA tools.

## 1. RTL Design

- Verilog HDL coding
- Code compilation and lint checking
- Functional simulation

## 2. Logic Synthesis (Cadence Genus)

- RTL elaboration
- Technology mapping
- Area optimization
- Timing optimization
- Gate-level netlist generation

## 3. Floorplanning (Cadence Innovus)

- Core area definition
- IO placement
- Power planning
- Power ring generation

## 4. Placement

- Standard cell placement
- Congestion analysis
- Placement optimization

## 5. Clock Tree Synthesis (CTS)

- Clock network generation
- Clock skew balancing
- Buffer insertion

## 6. Routing

- Global routing
- Detailed routing
- Timing optimization

## 7. Physical Verification

### DRC Verification

- Metal spacing verification
- Width verification
- Via verification

### LVS Verification

- Schematic vs Layout comparison
- Netlist consistency verification

## 8. GDSII Generation

- Final signoff verification
- Stream-out of GDSII database
- Tapeout-ready layout generation

---

## Tools Used

| Tool | Purpose |
|--------|----------|
| Cadence Genus | Logic Synthesis |
| Cadence Innovus | Physical Design |
| Cadence Virtuoso | Layout Visualization |
| Cadence Pegasus / Assura | DRC & LVS Verification |

---

## Results

### Design Achievements

✅ RTL Verified

✅ Synthesis Completed

✅ Floorplan Generated

✅ Placement Completed

✅ CTS Successfully Executed

✅ Routing Completed

✅ Timing Closure Achieved

✅ DRC Clean

✅ LVS Matched

✅ Final GDSII Generated

---

## Repository Structure

```text
ModN_Counter/
│
├── RTL/
│   ├── modn_counter.v
│   └── testbench.v
│
├── Synthesis/
│   ├── reports/
│   └── netlist/
│
├── Floorplan/
│
├── Placement/
│
├── CTS/
│
├── Routing/
│
├── Verification/
│   ├── DRC/
│   └── LVS/
│
├── GDS/
│   └── modn_counter.gds
│
├── Images/
│   ├── rtl_simulation.png
│   ├── synthesis_report.png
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

- Frequency Dividers
- Digital Clocks
- Event Counters
- Timing Circuits
- Finite State Machines
- Communication Systems
- Embedded ASIC Designs

---

## Future Enhancements

- Programmable Modulus Counter
- Up/Down Counter Support
- Low-Power Optimization
- Pipelined Counter Architecture
- Scan Chain Insertion for DFT

---

## Author

**Pradeep**

Complete RTL-to-GDSII implementation of a parameterized Mod-N Counter using Cadence Genus, Innovus, and industry-standard ASIC physical design methodologies.
