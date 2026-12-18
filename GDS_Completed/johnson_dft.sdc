# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Fri Sep 12 12:48:04 IST 2025


# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design john_counter

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_load -pin_load 0.05 [get_ports {q[3]}]
set_load -pin_load 0.05 [get_ports {q[2]}]
set_load -pin_load 0.05 [get_ports {q[1]}]
set_load -pin_load 0.05 [get_ports {q[0]}]
set_false_path -from [get_ports rst_n]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports en]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports rst_n]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {q[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {q[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {q[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {q[0]}]
set_driving_cell -lib_cell INVX1 -library tsmc18 -pin "Y" [get_ports rst_n]
set_driving_cell -lib_cell INVX1 -library tsmc18 -pin "Y" [get_ports en]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.2 [get_clocks clk]
set_clock_uncertainty -hold 0.05 [get_clocks clk]
