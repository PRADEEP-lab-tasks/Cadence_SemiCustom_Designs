# SDC Constraints for Universal Shift Register
# Compatible with Cadence 21.15

# Clock definition
create_clock -period 10.0 -name sys_clk [get_ports clk]

# Input delays (assuming external setup/hold requirements)
set_input_delay -clock sys_clk -min 1.0 [get_ports {rst_n mode serial_in_l serial_in_r parallel_in}]
set_input_delay -clock sys_clk -max 2.0 [get_ports {rst_n mode serial_in_l serial_in_r parallel_in}]

# Output delays (assuming external requirements)
set_output_delay -clock sys_clk -min 1.0 [get_ports {data_out serial_out_l serial_out_r}]
set_output_delay -clock sys_clk -max 2.0 [get_ports {data_out serial_out_l serial_out_r}]

# Clock uncertainty (to account for clock jitter and skew)
set_clock_uncertainty 0.2 [get_clocks sys_clk]

# Clock transition
set_clock_transition 0.1 [get_clocks sys_clk]

# Input transition constraints
set_input_transition 0.2 [get_ports {rst_n mode serial_in_l serial_in_r parallel_in}]

# Output load constraints (assuming typical load)
set_load 0.05 [get_ports {data_out serial_out_l serial_out_r}]

# Maximum transition time
set_max_transition 0.5 [current_design]

# Maximum fanout
set_max_fanout 16 [current_design]

# Maximum capacitance
set_max_capacitance 0.2 [current_design]

# Don't touch constraints for critical paths (if any)
# set_dont_touch [get_cells critical_cell_name]

# False paths (if any asynchronous paths exist)
# Reset is asynchronous, so we don't constrain the reset assertion
set_false_path -from [get_ports rst_n] -to [get_registers *]

# Multi-cycle paths (if any)
# Example: if mode change takes 2 cycles to take effect
# set_multicycle_path -setup 2 -from [get_ports mode] -to [get_registers *data_out*]
# set_multicycle_path -hold 1 -from [get_ports mode] -to [get_registers *data_out*]

# Case analysis (if certain modes are not used simultaneously)
# set_case_analysis 0 [get_ports mode[0]]

# Virtual clocks (if interfacing with different clock domains)
 create_clock -period 8.0 -name virt_clk

# Generated clocks (if any clock dividers are present)
# create_generated_clock -name div_clk -source [get_ports clk] -divide_by 2 [get_pins div_reg/Q]

# Clock groups (for different clock domains)
# set_clock_groups -asynchronous -group {sys_clk} -group {other_clk}

# Power optimization constraints
# set_power_prediction true
# set_dynamic_power_optimization true

# Area constraints (if needed)
# set_max_area 1000

# Timing exceptions for specific paths
# set_disable_timing [get_cells buffer_cell] -from A -to Y
