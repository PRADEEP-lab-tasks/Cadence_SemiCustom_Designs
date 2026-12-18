# Genus Synthesis Script



# --- library Setup
set_db init_lib_search_path {/home/install/FOUNDRY/digital/180nm/dig/lib}
set_db init_hdl_search_path {/home/students/projects/Digital/Ring_counter}
set_db library {slow.lib}   ;# Replace with your tech lib

# ---RTL and timing constraints ---
read_hdl ring.v
elaborate ring
read_sdc constraints.sdc

#generic netlist view
gui_show 


# --- DFT / Scan Insertion Settings ---
set_db dft_scan_style muxed_scan
set_db dft_prefix SCAN_

# Create scan enable port
define_shift_enable -name SE -active high -create_port SE

# Define one scan chain with scan in/out ports
define_scan_chain -name chain0 \
    -sdi scan_in \
    -sdo scan_out \
    -create_ports

# --- Check DFT rules before synthesis ---
check_dft_rules

# --- Synthesis Flow ---
syn_generic
write_hdl > outputs/ring_generic.v

syn_map
write_hdl > outputs/ring_map.v

syn_opt
write_hdl > outputs/ring_opt.v

# --- Connect scan chains automatically into the defined chain ---
connect_scan_chains -auto_create_chains -chains chain0

# --- Check DFT rules after insertion ---
check_dft_rules

# --- Reports ---
report_scan_chains > reports/scan_chains.rpt
report_timing       > reports/timing.rpt

# --- Write out netlist, constraints, and scan chain definition ---
write_hdl     > outputs/ring_dft.v
write_sdc     > outputs/ring_dft.sdc
write_sdf     > outputs/ring_dft.sdf
write_scandef > outputs/ring_dft.scandef

