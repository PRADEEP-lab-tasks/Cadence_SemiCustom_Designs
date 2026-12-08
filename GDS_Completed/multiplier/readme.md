# RTL to GDSII Implementation of a Parameterized Multiplier Using Cadence

## Overview

This project demonstrates the complete **RTL-to-GDSII ASIC design flow** of a parameterized synchronous **Multiplier** implemented in Verilog HDL and realized using Cadence EDA tools.

The design accepts two unsigned input operands and produces their product through a registered output stage. The complete implementation includes RTL design, functional verification, logic synthesis, floorplanning, placement, clock tree synthesis (CTS), routing, physical verification, and final GDSII generation.

---

# Design Specifications

| Parameter | Value |
|------------|---------|
| Module Name | multiplier |
| Architecture | Combinational Multiplier with Registered Output |
| Input Width | 16-bit (Default) |
| Output Width | 32-bit |
| Clock | Positive Edge Triggered |
| Reset | Active-Low Asynchronous Reset |
| Handshake | valid_in / valid_out |
| Technology Flow | Cadence RTL-to-GDSII |

---

# Features

- Parameterized operand width (`W`)
- Supports large operand sizes through parameterization
- Registered output for synchronous operation
- Valid signal propagation
- Fully synthesizable Verilog RTL
- ASIC implementation using Cadence design tools
- Timing-driven physical design flow
- DRC and LVS verified

---

# Functional Description

The multiplier computes:

```text
Y = A × B
```

where:

- A = W-bit input operand
- B = W-bit input operand
- Y = 2W-bit multiplication result

The multiplication operation is performed combinationally:

```verilog
assign prod_d = a * b;
```

The result is captured on the rising edge of the clock and forwarded to the output register.

---

# Interface Description

## Inputs

| Signal | Width | Description |
|----------|----------|-------------|
| clk | 1 | System Clock |
| rst_n | 1 | Active-Low Reset |
| valid_in | 1 | Input Valid Signal |
| a | W | Operand A |
| b | W | Operand B |

## Outputs

| Signal | Width | Description |
|----------|----------|-------------|
| valid_out | 1 | Output Valid Signal |
| y | 2W | Multiplication Result |

---

# RTL Verification

## Functional Verification

The following test cases were verified:

- Basic Multiplication
- Zero Input Multiplication
- Maximum Operand Multiplication
- Random Input Patterns
- Reset Verification
- Valid Signal Propagation

### Example

```text
A = 15
B = 10

Y = 150
```

---

## Verification Results

✅ Correct Product Generation

✅ Proper Reset Operation

✅ Valid Signal Synchronization

✅ Successful Functional Simulation

✅ RTL Passed All Test Cases

---

# RTL-to-GDSII Design Flow

The complete ASIC implementation was carried out using Cadence tools.

## 1. RTL Design

- Verilog HDL development
- Syntax checking
- Functional simulation

## 2. Logic Synthesis (Cadence Genus)

- RTL elaboration
- Technology mapping
- Area optimization
- Timing optimization
- Gate-level netlist generation

### Generated Reports

- Area Report
- Timing Report
- Power Report
- Utilization Report

---

## 3. Floorplanning (Cadence Innovus)

- Core area creation
- IO placement
- Power planning
- Power ring generation

---

## 4. Placement

- Standard cell placement
- Congestion optimization
- Timing optimization

---

## 5. Clock Tree Synthesis (CTS)

- Clock buffering
- Skew optimization
- Clock latency balancing

---

## 6. Routing

- Global Routing
- Detailed Routing
- Routing Optimization

---

## 7. Physical Verification

### Design Rule Check (DRC)

Verification of:

- Minimum width rules
- Spacing rules
- Via rules
- Density rules

Results:

✅ DRC Clean Layout

---

### Layout Versus Schematic (LVS)

Verification between:

- Synthesized Netlist
- Extracted Layout Netlist

Results:

✅ LVS Matched

---

## 8. GDSII Generation

Final tapeout-ready layout generated after successful signoff checks.

Results:

✅ Stream-Out Completed

✅ Final GDSII Generated

---

# Tools Used

| Tool | Purpose |
|--------|----------|
| Cadence Genus | Logic Synthesis |
| Cadence Innovus | Physical Design |
| Cadence Virtuoso | Layout Visualization |
| Pegasus / Assura | DRC & LVS Verification |

---

# Design Results

## Achievements

✅ RTL Verified

✅ Logic Synthesis Completed

✅ Floorplanning Completed

✅ Placement Completed

✅ CTS Successfully Executed

✅ Routing Successfully Completed

✅ Timing Closure Achieved

✅ DRC Clean

✅ LVS Matched

✅ Final GDSII Generated

---

# Repository Structure

```text
Multiplier/
│
├── RTL/
│   ├── multiplier.v
│   └── multiplier_tb.v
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
├── DRC/
│
├── LVS/
│
├── GDS/
│   └── multiplier.gds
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

# Applications

- Digital Signal Processing (DSP)
- Arithmetic Logic Units (ALU)
- Image Processing Accelerators
- Machine Learning Hardware
- Cryptographic Accelerators
- Embedded Processors
- ASIC and SoC Designs

---

# Future Improvements

- Pipelined Multiplier Architecture
- Booth Multiplier Implementation
- Wallace Tree Multiplier
- Low-Power Optimization
- High-Speed Parallel Multipliers

---

# Author

**Pradeep**

Complete RTL-to-GDSII implementation of a parameterized multiplier using Cadence Genus, Innovus, DRC/LVS verification, and GDSII generation flow as part of ASIC Physical Design and VLSI implementation studies.
