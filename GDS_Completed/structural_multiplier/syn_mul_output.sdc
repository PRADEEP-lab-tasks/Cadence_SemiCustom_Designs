# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Wed Oct 08 11:36:02 IST 2025

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design multiplier

create_clock -name "clk" -period 10.0 -waveform {0.0 5.0} [get_ports clk]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in1[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in1[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in1[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in1[0]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in2[3]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in2[2]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in2[1]}]
set_input_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {in2[0]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[7]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[6]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[5]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[4]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[3]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[2]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[1]}]
set_output_delay -clock [get_clocks clk] -add_delay 2.0 [get_ports {out[0]}]
set_wire_load_mode "enclosed"
