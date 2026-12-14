
set_db init_lib_search_path /home/install/FOUNDRY/digital/90nm/dig/lib

set_db library  slow.lib
    
read_hdl {./universal_shift_register.v}

elaborate

read_sdc ./constraints.sdc


set_db  syn_generic_effort medium
set_db syn_map_effort  medium
set_db  syn_opt_effort  medium



syn_generic
syn_map
syn_opt



write_hdl > shift_register_netlist.v
write_sdc  > shift_register_tool.sdc
   
gui_show

report timing > shift_register_timing.rpt
report power > shift_register_power.rpt
report area > shift_register_cell.rpt
report gates > shift_register_gates.rpt
   
