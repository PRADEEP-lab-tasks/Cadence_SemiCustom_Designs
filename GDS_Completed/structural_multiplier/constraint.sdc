# constraints/constraints.sdc

#create_clock -name clk -period 10 [get_ports clk]

#set_input_delay  -clock clk 2 [get_ports in1]
#set_input_delay  -clock clk 2 [get_ports in2] 

#set_output_delay -clock clk 1 [get_ports out]

#set_clock_uncertainty -setup 0.1 [get_clocks clk]
#set_clock_uncertainty -hold  0.5 [get_clocks clk]

#set_max_capacitance 0.5 [all_inputs]
#set_max_transition 0.3 [all_inputs]




# Define clock
create_clock -name clk -period 10 [get_ports clk]

# Input and output delay constraints
set_input_delay 2 -clock clk [get_ports in1]
set_input_delay 2 -clock clk [get_ports in2]
set_output_delay 2 -clock clk [get_ports out]

# False paths (if needed)
# set_false_path -from [get_ports in1] -to [get_ports out]
