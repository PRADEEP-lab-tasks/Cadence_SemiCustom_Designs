# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Tue Oct 07 13:43:47 IST 2025

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design priority_encoder

create_clock -name "clk" -period 5.0 -waveform {0.0 2.5} [get_ports clk]
set_load -pin_load 0.01 [get_ports valid]
set_load -pin_load 0.01 [get_ports {index[3]}]
set_load -pin_load 0.01 [get_ports {index[2]}]
set_load -pin_load 0.01 [get_ports {index[1]}]
set_load -pin_load 0.01 [get_ports {index[0]}]
set_false_path -from [get_ports rst_n]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[15]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[14]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[13]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[12]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[11]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[10]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[9]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[8]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[7]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[6]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[5]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[4]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {in[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports valid]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {index[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {index[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {index[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 1.0 [get_ports {index[0]}]
set_input_transition 0.1 [get_ports {in[15]}]
set_input_transition 0.1 [get_ports {in[14]}]
set_input_transition 0.1 [get_ports {in[13]}]
set_input_transition 0.1 [get_ports {in[12]}]
set_input_transition 0.1 [get_ports {in[11]}]
set_input_transition 0.1 [get_ports {in[10]}]
set_input_transition 0.1 [get_ports {in[9]}]
set_input_transition 0.1 [get_ports {in[8]}]
set_input_transition 0.1 [get_ports {in[7]}]
set_input_transition 0.1 [get_ports {in[6]}]
set_input_transition 0.1 [get_ports {in[5]}]
set_input_transition 0.1 [get_ports {in[4]}]
set_input_transition 0.1 [get_ports {in[3]}]
set_input_transition 0.1 [get_ports {in[2]}]
set_input_transition 0.1 [get_ports {in[1]}]
set_input_transition 0.1 [get_ports {in[0]}]
set_wire_load_mode "enclosed"
set_clock_uncertainty -setup 0.05 [get_clocks clk]
set_clock_uncertainty -hold 0.02 [get_clocks clk]
