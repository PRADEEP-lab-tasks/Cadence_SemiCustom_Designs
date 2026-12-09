#Define clock
create_clock -name clk -period 10.000 [get_ports clk]

# clock uncertainty
set_clock_uncertainty -setup 0.20 [get_clocks clk]
set_clock_uncertainty -hold  0.05 [get_clocks clk]

# Input delays 
set_input_delay  -clock clk 2.000 [get_ports en]
set_input_delay  -clock clk 2.000 [get_ports rst_n]

# Output delay 
set_output_delay -clock clk 2.000 [get_ports {q[*]}]

# Reset is asynchronous control; don't time it through logic
set_false_path -from [get_ports rst_n]

# Drive/load modeling (generic; replace with interface-accurate values)
set_driving_cell -lib_cell INVX1    [get_ports en]
set_driving_cell -lib_cell INVX1    [get_ports rst_n]
set_load 0.05 [get_ports {q[*]}]    ;# 50 fF per output bit (example)
