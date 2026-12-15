# Cadence Genus(TM) Synthesis Solution, Version 21.14-s082_1, built Jun 23 2022 14:32:08

# Date: Wed Oct 08 11:26:35 2025
# Host: CadenceServer (x86_64 w/Linux 4.18.0-425.3.1.el8.x86_64) (4cores*4cpus*1physical cpu*Intel(R) Core(TM) i5-7400 CPU @ 3.00GHz 6144KB)
# OS:   Red Hat Enterprise Linux release 8.7 (Ootpa)

read_libs /home/install/FOUNDRY/digital/90nm/dig/lib/slow.lib
read_hdl multiplier.v
elaborate
gui_show
read_sdc constraint.sdc
syn_generic
syn_map
syn_opt
report_timing > reports/timing.rpt
report_area > synthesis_Area.rpt
report_power > synthesis_power.rpt
write_hdl > syn_mul_netlist.v
write_sdc > syn_mul_output.sdc
exit
