



# RTL to GDSII Implementation of an 8-Bit Universal Shift Register with DFT Using Cadence

## Overview

This project demonstrates the complete **RTL-to-GDSII implementation** of an **8-bit Universal Shift Register (USR)** using Verilog HDL and Cadence ASIC design tools.

The Universal Shift Register supports four modes of operation:

- Hold
- Shift Left
- Shift Right
- Parallel Load

The design was successfully implemented through the complete ASIC flow including synthesis, DFT insertion, floorplanning, placement, clock tree synthesis (CTS), routing, DRC/LVS verification, and GDSII generation.

---

# Design Specifications

| Parameter | Value |
|------------|---------|
| Module Name | universal_shift_register |
| Width | 8-bit |
| Clock | Positive Edge Triggered |
| Reset | Active-Low Asynchronous Reset |
| Shift Modes | Left & Right |
| Data Loading | Parallel Load |
| DFT | Scan Chain Inserted |
| Tools Used | Genus, Modus, Innovus |

---

# Features

✅ Hold Operation

✅ Shift Left Operation

✅ Shift Right Operation

✅ Parallel Load Operation

✅ Serial Data Inputs

✅ Serial Data Outputs

✅ Active-Low Reset

✅ Scan Chain Insertion

✅ DRC/LVS Clean Layout

✅ Final GDSII Generated

---

# Functional Description

The Universal Shift Register can perform multiple operations based on the `mode` signal.

## Inputs

| Signal | Width | Description |
|----------|----------|-------------|
| clk | 1 | System Clock |
| rst_n | 1 | Active-Low Reset |
| mode | 2 | Mode Selection |
| serial_in_l | 1 | Shift-Left Serial Input |
| serial_in_r | 1 | Shift-Right Serial Input |
| parallel_in | 8 | Parallel Data Input |

---

## Outputs

| Signal | Width | Description |
|----------|----------|-------------|
| data_out | 8 | Register Contents |
| serial_out_l | 1 | Left Serial Output |
| serial_out_r | 1 | Right Serial Output |

---

# Operating Modes

| mode[1:0] | Operation |
|------------|------------|
| 00 | Hold Current State |
| 01 | Shift Right |
| 10 | Shift Left |
| 11 | Parallel Load |

---

## Mode 00: Hold

The current register value remains unchanged.

Example:

```text
Current Data = 10110011

Next Data = 10110011
```

---

## Mode 01: Shift Right

Data shifts toward LSB.

```text
Before : 10110011
After  : 11011001
```

`serial_in_l` enters through MSB.

---

## Mode 10: Shift Left

Data shifts toward MSB.

```text
Before : 10110011
After  : 01100110
```

`serial_in_r` enters through LSB.

---

## Mode 11: Parallel Load

Loads external input directly.

```text
parallel_in = 11001010

data_out = 11001010
```

---

# RTL Verification

## Test Cases Verified

### Reset Verification

```text
rst_n = 0

data_out = 00000000
```

---

### Hold Mode

```text
mode = 00

Register contents remain unchanged.
```

---

### Shift Right Mode

```text
mode = 01

Serial data enters from left side.
```

---

### Shift Left Mode

```text
mode = 10

Serial data enters from right side.
```

---

### Parallel Load

```text
mode = 11

parallel_in transferred to data_out.
```

---

### Continuous Shift Operations

- Multiple shift cycles verified.
- Serial output correctness verified.

---

## Verification Results

✅ Hold Mode Verified

✅ Shift Left Verified

✅ Shift Right Verified

✅ Parallel Load Verified

✅ Reset Verified

✅ Functional Simulation Passed

---

# Simulation Instructions

## Compile RTL

Using Icarus Verilog:

```bash
iverilog -o usr_tb universal_shift_register.v usr_tb.v
```

---

## Run Simulation

```bash
vvp usr_tb
```

---

## Open Waveform

```bash
gtkwave universal_shift_register.vcd
```

---

## Sample Verification Sequence

```text
Reset
↓

Parallel Load 10101010
↓

Shift Left
↓

Shift Right
↓

Hold
↓

Verify Outputs
```

Expected behavior should match selected mode operations.

---

# Design for Testability (DFT)

To improve test quality and fault observability, scan-based DFT was inserted.

---

## DFT Features

- Scan Flip-Flop Replacement
- Scan Chain Insertion
- ATPG Compatibility
- Stuck-at Fault Testability
- Transition Fault Test Support

---

## Scan Signals

| Signal | Function |
|----------|-----------|
| scan_in | Serial Scan Input |
| scan_out | Serial Scan Output |
| scan_enable | Scan Mode Control |
| scan_clk | Scan Clock |

---

# Scan Test Procedure

## Step 1: Apply Reset

```text
rst_n = 0
```

---

## Step 2: Enter Scan Mode

```text
scan_enable = 1
```

---

## Step 3: Shift Test Pattern

Example:

```text
10101100
```

Shift pattern into scan chain using scan clock.

---

## Step 4: Functional Capture

```text
scan_enable = 0
```

Apply one or more functional clocks.

The design captures logic responses.

---

## Step 5: Shift Out Response

```text
scan_enable = 1
```

Shift captured data through:

```text
scan_out
```

Compare against expected ATPG response.

---

# ASIC Implementation Flow

## 1. RTL Design

- Verilog Coding
- Lint Checks
- RTL Simulation

---

## 2. Logic Synthesis (Cadence Genus)

Tasks:

- RTL Elaboration
- Technology Mapping
- Timing Optimization
- Area Optimization

Outputs:

- Gate-Level Netlist
- Timing Reports
- Area Reports

---

## 3. DFT Insertion (Cadence Modus)

Tasks:

- Scan Chain Creation
- Scan Stitching
- DFT Rule Checking
- ATPG Preparation

Results:

✅ Scan Inserted Successfully

✅ DFT Rules Passed

---

## 4. Floorplanning (Innovus)

- Core Definition
- Power Planning
- IO Placement

---

## 5. Placement

- Standard Cell Placement
- Congestion Optimization

---

## 6. Clock Tree Synthesis (CTS)

- Clock Buffer Insertion
- Clock Skew Optimization

---

## 7. Routing

- Global Routing
- Detailed Routing
- Timing Optimization

---

## 8. Physical Verification

### DRC

Checks Performed:

- Metal Width
- Metal Spacing
- Via Rules
- Density Rules

Result:

✅ DRC Clean

---

### LVS

Compared:

- Layout Netlist
- Schematic Netlist

Result:

✅ LVS Matched

---

## 9. Signoff and GDSII Generation

Final tapeout database generated successfully.

Results:

✅ Signoff Completed

✅ GDSII Generated

✅ Tapeout Ready

---

# Tools Used

| Tool | Purpose |
|--------|----------|
| Cadence Genus | Logic Synthesis |
| Cadence Modus | DFT & ATPG |
| Cadence Innovus | Physical Design |
| Cadence Virtuoso | Layout Visualization |
| Cadence Pegasus / Assura | DRC & LVS |

---

# Repository Structure

```text
Universal_Shift_Register/
│
├── RTL/
│   ├── universal_shift_register.v
│   └── usr_tb.v
│
├── DFT/
│   ├── scan_reports/
│   ├── atpg_reports/
│   └── scan_patterns/
│
├── Synthesis/
│   ├── netlist/
│   └── reports/
│
├── Floorplan/
├── Placement/
├── CTS/
├── Routing/
├── DRC/
├── LVS/
├── GDS/
│   └── universal_shift_register.gds
│
├── Images/
│   ├── simulation_waveform.png
│   ├── scan_chain.png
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

- Serial Communication Systems
- Data Buffers
- Digital Signal Processing
- Scan Chain Architectures
- Pattern Generators
- Data Converters
- Embedded Controllers
- Processor Datapaths

---

# Author

**Pradeep**

RTL-to-GDSII implementation of an 8-bit Universal Shift Register with scan-based Design for Testability (DFT) using Cadence Genus, Modus, Innovus, DRC/LVS verification, and signoff GDSII generation.
