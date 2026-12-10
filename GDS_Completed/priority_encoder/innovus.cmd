#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Wed Oct  8 10:08:03 2025                
#                                                     
#######################################################


#@(#)CDS: Innovus v21.15-s110_1 (64bit) 09/23/2022 13:08 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.15-s110_1 NR220912-2004/21_15-UB (database version 18.20.592) {superthreading v2.17}
#@(#)CDS: AAE 21.15-s039 (64bit) 09/23/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.15-s038_1 () Sep 20 2022 11:42:13 ( )
#@(#)CDS: SYNTECH 21.15-s012_1 () Sep  5 2022 10:25:51 ( )
#@(#)CDS: CPE v21.15-s076
#@(#)CDS: IQuantus/TQuantus 21.1.1-s867 (64bit) Sun Jun 26 22:12:54 PDT 2022 (Linux 3.10.0-693.el7.x86_64)

set_global _enable_mmmc_by_default_flow      $CTE::mmmc_default
suppressMessage ENCEXT-2799
getVersion
win
save_global Default.globals
set init_gnd_net VSS
set init_lef_file ../../../../install/FOUNDRY/digital/180nm/dig/lef/all.lef
set init_verilog outputs/priority_encoder_netlist.v
set init_mmmc_file Default.view
set init_pwr_net VDD
init_design
getIoFlowFlag
setIoFlowFlag 0
floorPlan -coreMarginsBy die -site tsm3site -r 1 0.699948 8 8 8 8
uiSetTool select
getIoFlowFlag
fit
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
uiSetTool stretchWire
setAddRingMode -ring_target default -extend_over_row 0 -ignore_rows 0 -avoid_short 0 -skip_crossing_trunks none -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape }
addRing -nets {VDD VSS} -type core_rings -follow core -layer {top Metal6 bottom Metal6 left Metal5 right Metal5} -width {top 1.8 bottom 1.8 left 1.8 right 1.8} -spacing {top 0.46 bottom 0.46 left 0.28 right 0.28} -offset {top 1.8 bottom 1.8 left 1.8 right 1.8} -center 1 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid None
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
set sprCreateIeRingOffset 1.0
set sprCreateIeRingThreshold 1.0
set sprCreateIeRingJogDistance 1.0
set sprCreateIeRingLayers {}
set sprCreateIeStripeWidth 10.0
set sprCreateIeStripeThreshold 1.0
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal5 -direction horizontal -width 1.8 -spacing 0.28 -set_to_set_distance 100 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal6 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal6 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal5 -direction horizontal -width 1.8 -spacing 0.28 -number_of_sets 2 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal6 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal6 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal5 -direction horizontal -width 1.8 -spacing 0.28 -number_of_sets 2 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal6 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal6 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
selectWire 4.4300 8.4000 51.6700 10.2000 5 VDD
selectWire 7.1300 10.4800 48.9700 12.2800 5 VSS
selectWire 2.3500 10.4800 8.9300 12.2800 6 VSS
selectWire 47.1700 10.4800 53.7500 12.2800 6 VSS
uiSetTool moveWire
getExtractRCMode -relative_c_th -quiet
getExtractRCMode -coupling_c_th -quiet
getExtractRCMode -total_c_th -quiet
getDesignMode -pessimisticMode -quiet
getExtractRCMode -lefTechFileMap -quiet
getExtractRCMode -turboReduce -quiet
getExtractRCMode -coupled -quiet
editMove y 7.57
deselectAll
selectWire 4.4300 34.7600 51.6700 36.5600 5 VDD
selectWire 7.1300 36.8400 48.9700 38.6400 5 VSS
selectWire 2.3500 36.8400 8.9300 38.6400 6 VSS
selectVia 51.9500 36.8400 53.7500 38.6400 6 VSS
selectWire 47.1700 36.8400 53.7500 38.6400 6 VSS
editMove y -6.715
deselectAll
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal6 -direction vertical -width 1.8 -spacing 0.28 -number_of_sets 2 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal6 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal6 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
undo
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal6 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal6 -direction vertical -width 1.8 -spacing 0.46 -number_of_sets 2 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal6 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal6 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
selectWire 10.8400 7.1300 12.6400 39.9100 6 VSS
selectWire 10.8400 38.1100 12.6400 44.8700 5 VSS
selectWire 10.8400 2.1700 12.6400 8.9300 5 VSS
editMove x 4.76
deselectAll
selectWire 8.5800 4.4300 10.3800 17.1500 6 VDD
deleteSelectedFromFPlan
selectWire 8.5800 20.7500 10.3800 29.2250 6 VDD
deleteSelectedFromFPlan
selectWire 8.5800 32.8250 10.3800 42.6100 6 VDD
deleteSelectedFromFPlan
selectWire 43.4600 4.4300 45.2600 42.6100 6 VDD
uiSetTool copy
editCopy -24.6625 0 -keep_net_name
zoomBox -17.84900 1.88600 71.24400 45.86850
zoomBox 0.51050 10.47900 47.01800 33.43850
deselectAll
selectWire 18.7950 4.4300 20.5950 42.6100 6 VDD
editCopy -0.4155 0.0345 -keep_net_name
deselectAll
selectWire 18.3800 4.4300 20.1800 42.6450 6 VDD
deleteSelectedFromFPlan
uiSetTool moveWire
uiSetTool moveWire
uiSetTool moveWire
uiSetTool moveWire
selectWire 18.7950 4.4300 20.5950 42.6100 6 VDD
uiSetTool moveWire
editMove x -0.765
editMove x -0.105
deselectAll
zoomBox -8.26800 6.64800 56.10250 38.42600
zoomBox -20.41900 1.34600 68.67600 45.32950
selectWire 45.7200 7.1300 47.5200 39.9100 6 VSS
selectWire 43.4600 4.4300 45.2600 42.6100 6 VDD
selectWire 45.7200 38.1100 47.5200 44.8700 5 VSS
selectWire 45.7200 2.1700 47.5200 8.9300 5 VSS
uiSetTool moveWire
editMove x -7.765
deselectAll
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
setSrouteMode -viaConnectToShape { noshape }
sroute -connect { blockPin padPin padRing corePin floatingStripe } -layerChangeRange { Metal1(1) Metal6(6) } -blockPinTarget { nearestTarget } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -floatingStripeTarget { blockring padring ring stripe ringpin blockpin followpin } -allowJogging 1 -crossoverViaLayerRange { Metal1(1) Metal6(6) } -nets { VDD VSS } -allowLayerChange 1 -blockPin useLef -targetViaLayerRange { Metal1(1) Metal6(6) }
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
zoomBox -10.02000 3.87350 65.71050 41.25950
zoomBox -1.18100 6.02200 63.19000 37.80000
zoomBox 6.33200 7.84800 61.04750 34.85950
zoomBox 12.71800 9.40000 59.22650 32.36000
zoomBox 18.14600 10.71950 57.67850 30.23550
zoomBox 22.76000 11.84100 56.36250 28.42950
zoomBox 26.68150 12.79400 55.24400 26.89450
zoomBox 30.01500 13.60400 54.29350 25.58950
zoomBox 32.84850 14.29250 53.48550 24.48050
zoomBox 35.25650 14.87800 52.79850 23.53800
zoomBox 37.30400 15.37550 52.21450 22.73650
zoomBox 35.25650 14.87800 52.79850 23.53800
zoomBox 32.84750 14.29250 53.48550 24.48100
zoomBox 30.01300 13.60350 54.29350 25.59000
zoomBox 26.67850 12.79300 55.24400 26.89500
zoomBox 22.75600 11.83950 56.36250 28.43000
zoomBox 18.14150 10.71750 57.67850 30.23600
zoomBox 12.71150 9.39800 59.22650 32.36100
zoomBox 6.32450 7.84550 61.04800 34.86100
zoomBox -1.19000 6.01900 63.19100 37.80200
zoomBox -10.03100 3.87000 65.71200 41.26200
undo
zoomBox -1.30050 6.12000 63.08100 37.90350
selectWire 37.9550 18.0500 53.7500 19.8500 6 VSS
selectWire 4.4300 15.9700 51.6700 17.7700 5 VDD
selectWire 7.1300 18.0500 48.9700 19.8500 5 VSS
selectWire 2.3500 18.0500 8.9300 19.8500 6 VSS
uiSetTool moveWire
editMove y 5.415
uiSetTool moveWire
editMove y -3.695
deselectAll
zoomBox -6.99500 4.76650 68.74900 42.15900
uiSetTool moveWire
selectWire 4.4300 17.6900 51.6700 19.4900 5 VDD
editMove y 4.625
zoomBox 10.95950 13.52800 50.49800 33.04700
editMove y -0.385
zoomBox 7.60300 11.96950 54.11900 34.93300
zoomBox 3.65450 10.13600 58.37900 37.15200
zoomBox -0.99150 7.97850 63.39150 39.76250
selectWire 7.1300 19.7700 48.9700 21.5700 5 VSS
selectWire 37.9550 19.7700 53.7500 21.5700 6 VSS
selectWire 2.3500 19.7700 8.9300 21.5700 6 VSS
uiSetTool moveWire
editMove y -4.555
deselectAll
zoomBox -24.07900 -26.96400 121.02650 44.67050
fit
addEndCap -preCap FILL1 -postCap FILL1 -prefix ENDCAP
setSrouteMode -viaConnectToShape { noshape }
sroute -connect { blockPin padPin padRing corePin floatingStripe } -layerChangeRange { Metal1(1) Metal6(6) } -blockPinTarget { nearestTarget } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -floatingStripeTarget { blockring padring ring stripe ringpin blockpin followpin } -allowJogging 1 -crossoverViaLayerRange { Metal1(1) Metal6(6) } -nets { VDD VSS } -allowLayerChange 1 -blockPin useLef -targetViaLayerRange { Metal1(1) Metal6(6) }
setRouteMode -earlyGlobalHonorMsvRouteConstraint false -earlyGlobalRoutePartitionPinGuide true
setEndCapMode -reset
setEndCapMode -boundary_tap false
setNanoRouteMode -quiet -droutePostRouteSpreadWire 1
setNanoRouteMode -quiet -timingEngine {}
setUsefulSkewMode -noBoundary false -maxAllowedDelay 1
setPlaceMode -reset
setPlaceMode -congEffort auto -timingDriven 1 -clkGateAware 1 -powerDriven 0 -ignoreScan 1 -reorderScan 1 -ignoreSpare 0 -placeIOPins 1 -moduleAwareSpare 0 -preserveRouting 1 -rmAffectedRouting 0 -checkRoute 0 -swapEEQ 0
setPlaceMode -fp false
place_design
defIn outputs/priority_encoder_dft.scandef
fit
setRouteMode -earlyGlobalHonorMsvRouteConstraint false -earlyGlobalRoutePartitionPinGuide true
setEndCapMode -reset
setEndCapMode -boundary_tap false
setUsefulSkewMode -noBoundary false -maxAllowedDelay 1
setRouteMode -earlyGlobalHonorMsvRouteConstraint false -earlyGlobalRoutePartitionPinGuide true
setEndCapMode -reset
setEndCapMode -boundary_tap false
setUsefulSkewMode -noBoundary false -maxAllowedDelay 1
setPlaceMode -fp false
place_design
setLayerPreference node_layer -isVisible 0
setLayerPreference node_layer -isVisible 1
setLayerPreference node_layer -isVisible 0
setLayerPreference node_layer -isVisible 1
getFillerMode -quiet
addFiller -cell FILL4 FILL2 FILL1 -prefix FILLER
addFiller -cell FILL4 FILL2 FILL1 -prefix FILLER
getCTSMode -engine -quiet
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix priority_encoder_preCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -hold -pathReports -slackReports -numPaths 50 -prefix priority_encoder_preCTS -outDir timingReports
getCTSMode -engine -quiet
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -preCTS
getCTSMode -engine -quiet
create_ccopt_clock_tree_spec
ctd_win -side none -id ctd_window
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix priority_encoder_postCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -hold -pathReports -slackReports -numPaths 50 -prefix priority_encoder_postCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postCTS -hold -pathReports -slackReports -numPaths 50 -prefix priority_encoder_postCTS -outDir timingReports
setNanoRouteMode -quiet -routeWithTimingDriven 1
setNanoRouteMode -quiet -routeWithSiDriven 1
setNanoRouteMode -quiet -routeTopRoutingLayer 6
setNanoRouteMode -quiet -routeBottomRoutingLayer 1
setNanoRouteMode -quiet -drouteEndIteration 1
setNanoRouteMode -quiet -routeWithTimingDriven true
setNanoRouteMode -quiet -routeWithSiDriven true
routeDesign -globalDetail
getFillerMode -quiet
addFiller -cell FILL1 FILL2 -prefix FILLER
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -pathReports -drvReports -slackReports -numPaths 50 -prefix priority_encoder_postRoute -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -postRoute -hold -pathReports -slackReports -numPaths 50 -prefix priority_encoder_postRoute -outDir timingReports
saveDesign priority_encoder.enc
saveNetlist priority_encoder_layout_netlist.v
is_common_ui_mode
restoreDesign /home/students/projects/Digital/priority_encoder/priority_encoder.enc.dat priority_encoder
zoomBox -77.33300 -13.30950 200.58400 123.89000
streamOut priority.enc -mapFile streamOut.map -libName DesignLib -units 2000 -mode ALL
fit
setLayerPreference node_layer -isVisible 0
setLayerPreference Metal6 -isVisible 1
setLayerPreference Metal5 -isVisible 1
setLayerPreference Via56 -isVisible 1
setLayerPreference Via56 -isVisible 0
setLayerPreference Metal1 -isVisible 1
setLayerPreference node_layer -isVisible 1
setLayerPreference node_overlay -isVisible 1
setLayerPreference congestH -color {#000066 #0000c9 #0053ff #00fcfa #00a953 #53a900 #f9fc00 #ff5300 #ff5858 #ffffff}
setLayerPreference congestV -color {#000066 #0000c9 #0053ff #00fcfa #00a953 #53a900 #f9fc00 #ff5300 #ff5858 #ffffff}
fit
setLayerPreference node_overlay -isVisible 0
setLayerPreference node_overlay -isVisible 1
fit
setLayerPreference node_overlay -isVisible 0
setLayerPreference node_track -isVisible 1
setLayerPreference node_track -isVisible 0
setLayerPreference block -isVisible 0
setLayerPreference block -isVisible 1
setLayerPreference instanceCell -isVisible 0
setLayerPreference instanceCell -isVisible 1
selectWire 46.3900 25.9000 46.6700 29.5400 2 {index[1]}
zoomBox 61.33600 9.82300 49.39550 16.30100
zoomBox 57.45150 13.09600 59.91400 11.84550
deselectAll
zoomBox 58.24800 12.50000 58.52300 12.42450
fit
setDrawView ameba
setDrawView ameba
setDrawView ameba
setDrawView ameba
setDrawView ameba
setDrawView ameba
setDrawView fplan
setDrawView ameba
setDrawView ameba
setDrawView fplan
setDrawView fplan
setDrawView fplan
setDrawView place
ui_view_box
ui_view_box
dbquery -area {-24.3575 -2.352 80.4575 49.392} -objType inst
dbquery -area {-24.3575 -2.352 80.4575 49.392} -objType regular
dbquery -area {-24.3575 -2.352 80.4575 49.392} -objType special
