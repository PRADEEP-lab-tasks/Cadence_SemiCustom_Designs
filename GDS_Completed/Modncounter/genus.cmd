# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Fri Sep 26 16:22:09 2025
# Host: CadenceServer (x86_64 w/Linux 4.18.0-425.3.1.el8.x86_64) (4cores*4cpus*1physical cpu*Intel(R) Core(TM) i5-7400 CPU @ 3.00GHz 6144KB)
# OS:   Red Hat Enterprise Linux release 8.7 (Ootpa)

read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl modn_counter.v
elaborate
read_sdc modn_constraint.sdc
syn_generic
gui_show
syn_map
syn_opt
report_area > synthesis_area.txt
report_power > synthesis_power.txt
report_timing > synthesis_timing.txt
write_hdl > modn_netlist.v
write_sdc > modn_constraint.sdc
