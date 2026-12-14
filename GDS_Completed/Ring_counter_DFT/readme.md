


# Simulation Instructions

## Prerequisites

Any Verilog simulator can be used:

- Cadence Xcelium
- Synopsys VCS
- ModelSim / QuestaSim
- Icarus Verilog

---

## Running RTL Simulation

### Compile the Design

```bash
iverilog -o ring_tb ring.v ring_tb.v
```

### Run Simulation

```bash
vvp ring_tb
```

### Generate Waveform

```bash
gtkwave ring.vcd
```

---

## Expected Ring Counter Output

For N = 4:

```text
Clock Cycle    Output q

Reset          0001
1              0010
2              0100
3              1000
4              0001
5              0010
...
```

Only one bit should be HIGH at any time.

---

## Verification Checklist

- Reset initializes counter to `0001`
- Enable signal rotates the one-hot bit
- Disable signal holds current state
- Counter completes full circular sequence
- No invalid states observed

Results:

✅ Functional Verification Passed

---

# Scan Test Instructions (DFT)

## DFT Overview

Scan insertion was performed to improve controllability and observability of internal flip-flops.

The original register elements were replaced with scan-enabled flip-flops during DFT synthesis.

---

## Scan Signals

Typical scan interface includes:

| Signal | Description |
|----------|-------------|
| scan_in | Serial test input |
| scan_out | Serial test output |
| scan_enable | Enables scan mode |
| scan_clk | Scan clock |
| rst_n | Reset |

---

## Scan Shift Operation

### Enter Scan Mode

```text
scan_enable = 1
```

In scan mode:

- Flip-flops are connected as a shift register.
- Test patterns are shifted into the scan chain.
- Responses are shifted out for observation.

---

## Scan Capture Operation

### Functional Capture

```text
scan_enable = 0
```

The circuit operates normally for one or more clock cycles to capture functional responses.

---

## Basic Scan Test Flow

### Step 1: Reset Design

```text
rst_n = 0
```

### Step 2: Enter Scan Mode

```text
scan_enable = 1
```

### Step 3: Shift Test Pattern

```text
scan_in → FF1 → FF2 → FF3 → ... → scan_out
```

### Step 4: Capture Response

```text
scan_enable = 0
Apply Functional Clock
```

### Step 5: Shift Out Response

```text
scan_enable = 1
Observe scan_out
```

---

## DFT Verification

### Checks Performed

- Scan chain connectivity verification
- Scan shift operation verification
- Scan capture verification
- Scan chain integrity checks
- DFT rule checks (DRC)

Results:

✅ Scan Chain Connected

✅ Scan Shift Verified

✅ Capture Cycle Verified

✅ DFT Rules Passed

✅ ATPG Ready Design

---

## ATPG Preparation

The scan-enabled netlist can be used with ATPG tools to generate:

- Stuck-at Fault Patterns
- Transition Fault Patterns
- Path Delay Tests
- Manufacturing Test Vectors

Example flow:

```text
RTL
 ↓
Synthesis
 ↓
Scan Insertion
 ↓
ATPG Pattern Generation
 ↓
Fault Simulation
 ↓
Tester Application
```

---

# Reproducing the Complete Flow

```text
RTL Design
    ↓
RTL Simulation
    ↓
Synthesis (Genus)
    ↓
DFT Insertion (Modus)
    ↓
Floorplanning
    ↓
Placement
    ↓
CTS
    ↓
Routing
    ↓
DRC
    ↓
LVS
    ↓
GDSII Generation
```

Final Results:

✅ Functional RTL Verified

✅ Scan Tested

✅ ATPG Ready

✅ DRC Clean

✅ LVS Matched

✅ Tapeout-Ready GDSII Generated

