# Create clock tree synthesis
set_clock_tree_options -target_skew 0.1 -target_latency 1.0
set_clock_uncertainty 0.2 [get_clocks clk]

# CTS execution
create_clock_tree -clock clk

# Buffer insertion
set_buffer_options -max_fanout 10 -buffer_cells {BUFX2 BUFX4}

# Finalize
report_clock_tree -summary
