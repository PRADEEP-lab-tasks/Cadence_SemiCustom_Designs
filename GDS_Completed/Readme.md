
# RTL-to-GDSII ASIC Designs using Cadence Genus and Innovus

This directory collects semi-custom digital ASIC design exercises implemented through a **Verilog RTL-to-physical-layout flow**. **Cadence Genus** is used for logic synthesis and **Cadence Innovus** for physical design and layout generation. Individual design folders contain available source code, constraints, synthesis/implementation outputs, reports, logs, and screenshots.

> **Scope:** The repository includes implementation artifacts, but the exact completion status, DRC/LVS results, PPA figures, and availability of a final GDSII file vary by design. Check each project's reports and outputs before treating it as sign-off ready.

## Designs


| Design | Description |
| --- | --- |
| [Divider](Divider/) | Digital divider implementation. |
| [Mod-N Counter](Modncounter/) | Parameterizable counter that wraps after N states. |
| [Ring Counter with DFT](Ring_counter_DFT/) | Ring counter with scan/DFT-related work. |
| [Johnson Counter](johnson_counter/) | Twisted-ring counter using inverted feedback. |
| [Multiplier](multiplier/) | Digital multiplier with synthesized and physical-design artifacts. |
| [Priority Encoder](priority_encoder/) | Priority-based encoding logic. |
| [Shift Register](shift%20register/) | Sequential data-shifting circuit. |
| [Structural Multiplier](structural_multiplier/) | Multiplier described using structural logic. |

See each design's own README (where available) for architecture, interfaces, testing details, and results.

## Tools and Inputs

- **RTL:** Verilog HDL (`.v`), supported by per-design testbenches where provided.
- **Logic synthesis:** Cadence Genus, with available Tcl scripts, standard-cell technology libraries, and timing constraints.
- **Physical implementation:** Cadence Innovus, using synthesized gate-level netlists, timing constraints, and technology/physical library data.
- **Verification and review:** Functional simulation artifacts, timing/area/power reports, physical verification reports, and layout screenshots where present.
- **Final layout format:** GDSII (`.gds`) or a design-specific stream-out artifact, where included.

**Note:** PDKs, library paths, tool versions, top-module names, and constraints are environment-dependent and are not standardized across these folders.

## Typical RTL-to-GDSII Flow

The following is a **general workflow overview**, not a claim that every stage or sign-off check succeeded for every design.

1. **RTL design and simulation:** Write the Verilog module, run a testbench, and inspect waveforms for expected behavior.
2. **Synthesis in Genus:** Read RTL and libraries, elaborate the specified top module, apply SDC timing constraints, map logic to standard cells, and write a gate-level netlist and synthesis reports.
3. **Design import to Innovus:** Load netlist, technology/LEF libraries, and timing constraints; initialize the design.
4. **Floorplanning and power planning:** Define core/die dimensions, arrange I/O pins, and establish power distribution as required.
5. **Placement:** Place cells and optimize for timing, utilization, and congestion.
6. **Clock tree synthesis:** Build and optimize the clock distribution network for sequential designs.
7. **Routing and post-route optimization:** Route signal/power connections and review extracted timing and design-rule status.
8. **Physical verification and stream-out:** Review DRC, LVS, and other checks as applicable, then export GDSII if the flow is complete.

## Repository Files

Common file types visible across the design folders include:

| File / directory | Purpose |
| --- | --- |
| `*.v` | RTL, testbench, and/or synthesized/layout netlists. |
| `*.sdc` | Clock and input/output timing constraints. |
| `genus*.tcl`, `genus.cmd*`, `genus.log*` | Genus scripts or session logs. |
| `innovus.cmd*`, `innovus.log*` | Innovus commands and session logs. |
| `*.enc`, `*.enc.dat` | Saved physical-design state or related implementation data. |
| `*.gds` or design-specific GDS/stream-out files | Layout exchange output, if present. |
| `*.drc.rpt` | Design-rule-check reports; inspect their contents for actual results. |
| `synthesis_area.txt`, `synthesis_power.txt`, `synthesis_timing.txt` | Available synthesis PPA reports (file names may differ). |
| `reports/`, `timingReports/`, `outputs/` | Analysis reports and tool-generated outputs, where present. |
| `Screenshot*.png` | Visual records of simulation, synthesis, or layout stages. |

At this directory level, shared files also include [`genus.tcl`](genus.tcl), [`genus_script.tcl`](genus_script.tcl), [`genus_script1.tcl`](genus_script1.tcl), and timing constraints such as [`johnson_dft.sdc`](johnson_dft.sdc), [`ring_dft.sdc`](ring_dft.sdc), and [`modn_outpu.sdc`](modn_outpu.sdc). These are examples of available inputs, **not a single universal run script** for all the designs.

## Reproducing a Design

1. Open the target project directory and read its own documentation.
2. Identify the RTL top module, testbench, synthesis script, and matching SDC file.
3. Set up licensed Cadence tools and the required PDK, Liberty, LEF, and other technology files locally.
4. Update any machine-specific library paths and file references in the scripts.
5. Run simulation, then synthesis in Genus, followed by physical implementation in Innovus using that design's configuration.
6. Inspect tool logs, timing/area/power reports, DRC/LVS status, and the exported layout if available.

Do **not** assume the checked-in scripts run unchanged on another machine or process node.

## Learning Outcomes

These projects provide hands-on practice with synthesizable RTL design, testbench-based verification, timing constraints, technology mapping, standard-cell physical design, clock tree synthesis, routing, and interpreting implementation reports. The ring-counter project additionally provides exposure to DFT/scan concepts.

## Repository

[Cadence_SemiCustom_Designs](https://github.com/PRADEEP-lab-tasks/Cadence_SemiCustom_Designs) | [GDS_Completed directory](https://github.com/PRADEEP-lab-tasks/Cadence_SemiCustom_Designs/tree/main/GDS_Completed)

Maintained under **PRADEEP-lab-tasks**.
