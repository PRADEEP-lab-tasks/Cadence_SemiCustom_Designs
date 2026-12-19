

if {![info exists TOP]}      { set TOP mul }
if {![info exists FILELIST]} { set FILELIST [list rtl/mul.v] }
if {![info exists SDC]}      { set SDC constraints/constraints.sdc }

set_db init_lib_search_path [list ./lib]
set_db init_hdl_search_path [list ./rtl]

define_design_lib WORK -path ./work

read_hdl -verilog $FILELIST
elaborate $TOP
check_design -all

read_sdc $SDC

syn_generic
syn_map
syn_opt

report_timing > reports/${TOP}_timing.rpt
report_area   > reports/${TOP}_area.rpt

file mkdir netlist
write_hdl -mapped > netlist/${TOP}_syn.v
write_sdc          netlist/${TOP}.sdc
write_sdf          netlist/${TOP}.sdf
write_design -innovus -base_name netlist/${TOP}

exit
Cadence Innovus Script
tcl


Copy
# scripts/innovus.tcl
if {![info exists TOP]}     { set TOP mul }
if {![info exists NETLIST]} { set NETLIST netlist/${TOP}_syn.v }
if {![info exists SDC]}     { set SDC     netlist/${TOP}.sdc }
if {![info exists TECH_LEF]}{ set TECH_LEF [list ./tech/tech.lef] }
if {![info exists LIB_LEF]} { set LIB_LEF  [list ./lef/standard_cells.lef] }
if {![info exists MACRO_LEF]} { set MACRO_LEF [list] }

init_design

floorPlan -site CORE -r 1.0 0.60 10 10 10 10

placeDesign

ccopt_design -cts

optDesign -postCTS
routeDesign
optDesign -postRoute
timeDesign -postRoute -expandedViews

file mkdir results
saveDesign results/${TOP}.enc
write_def   results/${TOP}.def
write_sdf   results/${TOP}.sdf
write_sdc   results/${TOP}_postroute.sdc
streamOut   results/${TOP}.gds -mapFile gds.map -units 1000 -mode ALL

