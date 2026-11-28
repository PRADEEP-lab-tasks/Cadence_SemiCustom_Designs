# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Tue Sep 30 10:08:40 2025
# Host: CadenceServer (x86_64 w/Linux 4.18.0-425.3.1.el8.x86_64) (4cores*4cpus*1physical cpu*Intel(R) Core(TM) i5-7400 CPU @ 3.00GHz 6144KB)
# OS:   Red Hat Enterprise Linux release 8.7 (Ootpa)

read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl divider.v
read_hdl divder.v
elaborate'
elaborate
read_sdc costraint.sdc
read_sdc constraint.sdc
gui_show
syn_generic
syn-map
syn_map
syn_opt
syn_map
syn_opt
report_area > sythesis_area.txt
report_power > sythesis_power.txt
report_timing > sythesis_timing.txt
write_sdc > synth_output.sdc
write_hdl > synth_netlist.v
