
# RTL to GDSII Implementation of a Structural Multiplier Using Cadence

## Overview

This project demonstrates the complete **RTL-to-GDSII implementation** of a **Structural Multiplier** using Verilog HDL and Cadence ASIC design tools. The design was implemented using a gate-level structural architecture and taken through the complete ASIC flow including synthesis, DFT insertion, floorplanning, placement, clock tree synthesis (CTS), routing, physical verification, and GDSII generation.

The project showcases the practical implementation of arithmetic datapath circuits and their physical realization in an ASIC design environment.

---

# Design Specifications

| Parameter | Value |
|------------|---------|
| Design Name | Structural Multiplier |
| Architecture | Structural Gate-Level Multiplier |
| Design Style | Structural Verilog |
| Clock | Positive Edge Triggered |
| Reset | Active-Low Reset |
| Verification | Functional and Gate-Level |
| DFT | Scan Chain Insertion |
| Flow | RTL to GDSII |

---

# Project Objectives

- Design a structural multiplier using Verilog HDL
- Verify functionality through simulation
- Perform logic synthesis using Cadence Genus
- Insert scan chains for testability
- Complete physical implementation in Innovus
- Achieve DRC and LVS clean layout
- Generate tapeout-ready GDSII

---

# Architecture

The multiplier is constructed using structural building blocks rather than behavioral arithmetic operators.

### Major Components

- Partial Product Generation
- Half Adders
- Full Adders
- Intermediate Carry Logic
- Final Product Generation

The architecture follows a combinational multiplication approach where partial products are generated and summed to produce the final output.

---

# Features

✅ Structural Verilog Design

✅ Gate-Level Multiplier Architecture

✅ Synthesis Ready

✅ Scan Insertion Supported

✅ Timing Driven Physical Design

✅ DRC Clean Layout

✅ LVS Matched

✅ Final GDSII Generated

---

# Functional Description

The multiplier generates a product from two binary operands:

```text
Product = Multiplicand × Multiplier
```

The multiplication operation is realized through:

1. Partial product generation
2. Carry propagation
3. Product accumulation
4. Final output generation

---

# RTL Verification

## Functional Tests

The following scenarios were verified:

### Basic Multiplication

```text
5 × 3 = 15
```

### Multiplication by Zero

```text
A × 0 = 0
```

### Maximum Input Values

```text
Maximum Operand × Maximum Operand
```

### Random Test Vectors

Multiple random input combinations were applied to verify correctness.

---

## Verification Results

✅ Correct Product Generation

✅ No Functional Errors

✅ Waveform Verification Completed

✅ RTL Simulation Passed

---

# Simulation Instructions

## Compile RTL

Example using Icarus Verilog:

```bash
iverilog -o multiplier_tb structural_multiplier.v multiplier_tb.v
```

## Run Simulation

```bash
vvp multiplier_tb
```

## Generate Waveform

```bash
gtkwave multiplier.vcd
```

### Verification Checklist

- Product output correctness
- Carry propagation verification
- Boundary condition testing
- Reset behavior verification

Results:

✅ Simulation Passed

---

# Design for Testability (DFT)

To improve silicon testability and fault coverage, scan-based DFT was implemented.

---

## DFT Features

- Scan Chain Insertion
- Scan Flip-Flop Replacement
- ATPG Compatibility
- Stuck-at Fault Coverage
- Transition Fault Support

---

## Scan Test Flow

### Shift Phase

```text
scan_enable = 1
```

Test vectors are shifted through scan chains.

---

### Capture Phase

```text
scan_enable = 0
```

Functional clock captures circuit response.

---

### Scan-Out Phase

Captured responses are shifted out and compared with expected values.

---

## DFT Results

✅ Scan Chains Inserted

✅ DFT Rules Passed

✅ Fault Coverage Verified

✅ ATPG Ready

---

# ASIC Implementation Flow

## 1. RTL Development

- Structural Verilog Coding
- Lint Checks
- RTL Verification

---

## 2. Logic Synthesis (Cadence Genus)

Tasks:

- RTL Elaboration
- Technology Mapping
- Timing Optimization
- Area Optimization

Generated Reports:

- Area Report
- Timing Report
- Power Report

Results:

✅ Successful Synthesis

---

## 3. DFT Insertion (Cadence Modus)

Tasks:

- Scan Chain Creation
- Scan Stitching
- DFT Rule Checking

Results:

✅ Scan Inserted Successfully

---

## 4. Floorplanning (Cadence Innovus)

Tasks:

- Core Definition
- IO Placement
- Power Planning
- Power Ring Generation

Results:

✅ Floorplan Completed

---

## 5. Placement

Tasks:

- Standard Cell Placement
- Congestion Optimization
- Timing Optimization

Results:

✅ Placement Completed

---

## 6. Clock Tree Synthesis (CTS)

Tasks:

- Clock Buffer Insertion
- Clock Skew Balancing
- Clock Latency Optimization

Results:

✅ CTS Completed

---

## 7. Routing

Tasks:

- Global Routing
- Detailed Routing
- Timing Closure Optimization

Results:

✅ Routing Completed

---

## 8. Physical Verification

### Design Rule Check (DRC)

Verification of:

- Metal Width Rules
- Spacing Rules
- Via Rules
- Density Rules

Result:

✅ DRC Clean

---

### Layout Versus Schematic (LVS)

Verification between:

- Layout Netlist
- Schematic Netlist

Result:

✅ LVS Matched

---

# Signoff Results

| Check | Status |
|---------|---------|
| Functional Verification | ✅ Pass |
| Synthesis | ✅ Pass |
| Scan Insertion | ✅ Pass |
| Floorplanning | ✅ Pass |
| Placement | ✅ Pass |
| CTS | ✅ Pass |
| Routing | ✅ Pass |
| DRC | ✅ Clean |
| LVS | ✅ Matched |
| GDSII Generation | ✅ Completed |

---

# Tools Used

| Tool | Purpose |
|--------|----------|
| Cadence Genus | Logic Synthesis |
| Cadence Modus | DFT and ATPG |
| Cadence Innovus | Physical Design |
| Cadence Virtuoso | Layout Viewing |
| Cadence Pegasus / Assura | DRC & LVS |

---

# Repository Structure

```text
Structural_Multiplier/
│
├── RTL/
│   ├── structural_multiplier.v
│   └── multiplier_tb.v
│
├── DFT/
│   ├── scan_reports/
│   ├── fault_reports/
│   └── atpg_patterns/
│
├── Synthesis/
│   ├── netlist/
│   ├── constraints/
│   └── reports/
│
├── Floorplan/
├── Placement/
├── CTS/
├── Routing/
├── DRC/
├── LVS/
├── GDS/
│   └── structural_multiplier.gds
│
├── Images/
│   ├── rtl_waveform.png
│   ├── scan_chain.png
│   ├── floorplan.png
│   ├── placement.png
│   ├── cts.png
│   ├── routing.png
│   ├── drc_clean.png
│   ├── lvs_match.png
│   └── final_layout.png
│
└── README.md
```

---

# Applications

- Digital Signal Processing (DSP)
- Arithmetic Logic Units (ALU)
- Embedded Systems
- Image Processing Hardware
- AI/ML Accelerators
- Cryptographic Hardware
- ASIC Datapaths
- SoC Design

---

# Future Improvements

- Booth Multiplier Architecture
- Wallace Tree Multiplier
- Dadda Multiplier
- Pipelined Multiplier Design
- Low-Power Optimization
- High-Speed Arithmetic Architecture

---

# Author

**Pradeep**

Complete RTL-to-GDSII implementation of a Structural Multiplier using Cadence Genus, Modus, Innovus, DRC/LVS verification, scan-based DFT methodology, and final GDSII generation as part of ASIC Physical Design and VLSI Design flow.
