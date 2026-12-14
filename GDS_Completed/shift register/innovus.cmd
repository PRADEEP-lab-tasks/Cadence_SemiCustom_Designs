#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Mon Sep 15 12:48:04 2025                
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
set init_gnd_net VSS
set init_lef_file ../../../../install/FOUNDRY/digital/90nm/dig/lef/gsclib090_translated_ref.lef
set init_verilog shift_register_netlist.v
set init_mmmc_file Default.view
set init_pwr_net VDD
init_design
fit
getIoFlowFlag
setIoFlowFlag 0
floorPlan -coreMarginsBy die -site gsclib090site -r 1 0.700003 8 8 8 8
uiSetTool select
getIoFlowFlag
fit
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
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
setAddRingMode -ring_target default -extend_over_row 0 -ignore_rows 0 -avoid_short 0 -skip_crossing_trunks none -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape }
addRing -nets {VDD VSS} -type core_rings -follow core -layer {top Metal9 bottom Metal9 left Metal8 right Metal8} -width {top 1.8 bottom 1.8 left 1.8 right 1.8} -spacing {top 0.5 bottom 0.5 left 0.5 right 0.5} -offset {top 1.8 bottom 1.8 left 1.8 right 1.8} -center 0 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid None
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
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -number_of_sets 2 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal8 -direction vertical -width 1.8 -spacing 0.5 -number_of_sets 2 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setSrouteMode -viaConnectToShape { noshape }
sroute -connect { blockPin padPin padRing corePin floatingStripe } -layerChangeRange { Metal1(1) Metal9(9) } -blockPinTarget { nearestTarget } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -floatingStripeTarget { blockring padring ring stripe ringpin blockpin followpin } -allowJogging 1 -crossoverViaLayerRange { Metal1(1) Metal9(9) } -nets { VDD VSS } -allowLayerChange 1 -blockPin useLef -targetViaLayerRange { Metal1(1) Metal9(9) }
selectWire 10.4200 2.2200 12.2200 32.2900 8 VSS
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal8 -direction vertical -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
deselectAll
selectWire 27.6500 12.7200 35.5000 14.5200 9 VDD
deselectAll
selectWire 27.6500 8.1200 29.4500 14.5200 8 VDD
deselectAll
selectWire 13.0650 8.1200 14.8650 14.5200 8 VDD
deleteSelectedFromFPlan
selectVia 13.0650 12.7200 14.8650 14.5200 9 VDD
deleteSelectedFromFPlan
selectWire 4.5200 12.7200 14.8650 14.5200 9 VDD
deleteSelectedFromFPlan
selectVia 13.0650 8.1200 14.8650 9.9200 9 VDD
deleteSelectedFromFPlan
selectVia 13.0650 7.9400 14.8650 8.3000 7 VDD
deselectAll
selectWire 4.5200 8.1200 35.5000 9.9200 9 VDD
deselectAll
selectWire 13.0650 8.1200 29.4500 9.9200 9 VDD
deleteSelectedFromFPlan
selectWire 2.2200 10.4200 37.8000 12.2200 9 VSS
deleteSelectedFromFPlan
undo
selectWire 4.5200 8.1200 35.5000 9.9200 9 VDD
deleteSelectedFromFPlan
undo
selectWire 25.1500 19.8050 26.9500 26.3900 8 VSS
deleteSelectedFromFPlan
selectWire 10.5650 24.5900 26.9500 26.3900 9 VSS
deleteSelectedFromFPlan
selectVia 25.1500 24.5900 26.9500 26.3900 9 VSS
deleteSelectedFromFPlan
selectVia 25.1500 19.8050 26.9500 21.6050 9 VSS
deleteSelectedFromFPlan
selectWire 25.1500 19.8050 37.8000 21.6050 9 VSS
deleteSelectedFromFPlan
selectWire 2.2200 19.8050 12.3650 21.6050 9 VSS
deleteSelectedFromFPlan
selectVia 10.4200 24.5900 12.3650 26.3900 9 VSS
deleteSelectedFromFPlan
selectWire 10.5650 19.8050 12.3650 26.3900 8 VSS
deleteSelectedFromFPlan
selectWire 2.2200 24.5900 37.8000 26.3900 9 VSS
deselectAll
selectWire 4.5200 22.2900 35.5000 24.0900 9 VDD
deselectAll
selectWire 27.6500 8.1200 29.4500 14.5200 8 VDD
deleteSelectedFromFPlan
selectVia 27.6500 13.1600 29.4500 13.5200 2 VDD
deleteSelectedFromFPlan
selectWire 27.6500 12.7200 35.5000 14.5200 9 VDD
deleteSelectedFromFPlan
selectVia 27.6500 8.1200 29.6000 9.9200 9 VDD
deleteSelectedFromFPlan
selectWire 4.5200 8.1200 35.5000 9.9200 9 VDD
deleteSelectedFromFPlan
undo
saveDesign universal_shift_register
saveDesign universal_shift_register
saveDesign universal_shift_register
saveDesign universal_shift_register
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deselectAll
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deselectAll
selectVia 17.9600 4.5200 19.7600 6.3200 9 VDD
deselectAll
selectWire 4.5200 4.5200 35.5000 6.3200 9 VDD
deselectAll
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deselectAll
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deselectAll
selectWire 8.1200 13.1600 31.9000 13.5200 1 VDD
deselectAll
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
gui_select -rect {21.06900 10.64200 21.01150 9.78300}
deselectAll
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deleteSelectedFromFPlan
selectVia 20.2600 10.4200 22.0600 12.2200 9 VSS
undo
deselectAll
fit
selectVia 25.1500 20.9900 26.9500 21.3500 7 VSS
deleteSelectedFromFPlan
deleteSelectedFromFPlan
selectVia 25.1500 20.9900 26.9500 21.3500 6 VSS
deleteSelectedFromFPlan
selectVia 25.1500 20.9900 26.9500 21.3500 5 VSS
deleteSelectedFromFPlan
selectVia 25.1500 20.9900 26.9500 21.3500 4 VSS
deleteSelectedFromFPlan
selectVia 25.1500 20.9900 26.9500 21.3500 3 VSS
deleteSelectedFromFPlan
selectVia 25.1500 20.9900 26.9500 21.3500 2 VSS
zoomBox 6.40500 11.07850 40.52500 27.92250
zoomBox 14.05150 15.01950 35.00600 25.36400
deleteSelectedFromFPlan
selectVia 25.1500 20.9400 26.9500 21.4000 8 VSS
deleteSelectedFromFPlan
zoomBox 12.38550 13.94550 37.03800 26.11550
zoomBox 10.67850 13.60850 39.68150 27.92650
selectWire 2.2200 24.5900 37.8000 26.3900 9 VSS
deselectAll
selectVia 25.1500 26.2100 26.9500 26.5700 2 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.2100 26.9500 26.5700 3 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.2100 26.9500 26.5700 7 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.2100 26.9500 26.5700 6 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.2100 26.9500 26.5700 5 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.2100 26.9500 26.5700 4 VSS
deleteSelectedFromFPlan
selectVia 25.1500 26.1600 26.9500 26.6200 8 VSS
deleteSelectedFromFPlan
zoomBox 4.33300 9.15450 44.47550 28.97150
zoomBox 2.29100 6.51700 49.51800 29.83150
zoomBox 0.15000 3.52550 55.71100 30.95450
zoomBox -3.07000 0.13050 62.29650 32.40000
zoomBox -1.37600 2.95600 54.18550 30.38500
zoomBox 0.17550 5.43200 47.40250 28.74650
zoomBox 1.74200 8.08500 41.88500 27.90250
zoomBox 3.07300 10.34000 37.19500 27.18500
selectWire 10.4200 2.2200 12.2200 32.2900 8 VSS
uiSetTool moveWire
editMove x 0.15
uiSetTool moveWire
editMove x 0.15
undo
undo
deselectAll
selectVia 10.5650 26.2100 12.3650 26.5700 2 VSS
zoomBox 1.50350 9.13350 41.64750 28.95150
zoomBox -0.34250 7.72000 46.88550 31.03500
zoomBox -5.08350 4.10050 60.28400 36.37050
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
undo
zoomBox -15.28500 -5.23150 75.19000 39.43350
zoomBox -35.82200 -28.08850 111.50400 44.64200
deselectAll
zoomBox -22.32900 43.76450 51.60800 -8.23300
zoomBox 36.16750 0.55100 -0.45800 27.84350
selectVia 10.4200 17.5050 12.2200 19.3050 9 VSS
deselectAll
selectWire 17.9600 4.5200 19.7600 29.9900 8 VDD
deleteSelectedFromFPlan
selectVia 20.2600 10.4200 22.0600 12.2200 9 VSS
deleteSelectedFromFPlan
deleteSelectedFromFPlan
selectVia 20.2600 10.5500 22.0600 10.9100 7 VSS
deleteSelectedFromFPlan
deleteSelectedFromFPlan
selectWire 20.2600 2.2200 22.0600 32.2900 8 VSS
deleteSelectedFromFPlan
selectWire 2.2200 10.4200 37.8000 12.2200 9 VSS
deleteSelectedFromFPlan
deleteSelectedFromFPlan
deleteSelectedFromFPlan
deleteSelectedFromFPlan
deleteSelectedFromFPlan
selectWire 8.1200 10.5500 31.9000 10.9100 1 VSS
deleteSelectedFromFPlan
deleteSelectedFromFPlan
deleteSelectedFromFPlan
selectWire 13.0650 8.1200 29.4500 9.9200 9 VDD
deleteSelectedFromFPlan
selectWire 4.5200 8.1200 35.5000 9.9200 9 VDD
selectWire 8.1200 7.9400 31.9000 8.3000 1 VDD
deselectWire 8.1200 7.9400 31.9000 8.3000 1 VDD
selectWire 2.2200 2.2200 4.0200 32.2900 8 VSS
selectWire 2.2200 10.5500 8.1200 10.9100 1 VSS
gui_select -toggle -rect {-2.74900 23.10950 35.57600 3.18550}
deleteSelectedFromFPlan
deleteSelectedFromFPlan
gui_select -toggle -rect {1.90300 21.33950 41.75100 2.15650}
deleteSelectedFromFPlan
zoomBox -21.14650 -0.40850 55.37300 37.36700
zoomBox -27.30050 -1.58500 62.72300 42.85700
zoomBox -34.39800 -3.02800 71.51200 49.25650
gui_select -toggle -rect {-4.27300 39.16250 56.60750 -6.34050}
deleteSelectedFromFPlan
deselectAll
fit
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
clearGlobalNets
globalNetConnect VDD -type pgpin -pin VDD -instanceBasename * -hierarchicalInstance {}
globalNetConnect VSS -type pgpin -pin VSS -instanceBasename * -hierarchicalInstance {}
setAddRingMode -ring_target default -extend_over_row 0 -ignore_rows 0 -avoid_short 0 -skip_crossing_trunks none -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape }
addRing -nets {VDD VSS} -type core_rings -follow core -layer {top Metal9 bottom Metal9 left Metal8 right Metal8} -width {top 1.8 bottom 1.8 left 1.8 right 1.8} -spacing {top 0.5 bottom 0.5 left 0.5 right 0.5} -offset {top 1.8 bottom 1.8 left 1.8 right 1.8} -center 1 -threshold 0 -jog_distance 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal8 -direction vertical -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from left -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setAddStripeMode -ignore_block_check false -break_at none -route_over_rows_only false -rows_without_stripes_only false -extend_to_closest_target none -stop_at_last_wire_for_area false -partial_set_thru_domain false -ignore_nondefault_domains false -trim_antenna_back_to_shape none -spacing_type edge_to_edge -spacing_from_block 0 -stripe_min_length stripe_width -stacked_via_top_layer Metal9 -stacked_via_bottom_layer Metal1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_pin {  standardcell } -skip_via_on_wire_shape {  noshape   }
addStripe -nets {VDD VSS} -layer Metal9 -direction horizontal -width 1.8 -spacing 0.5 -number_of_sets 3 -start_from bottom -switch_layer_over_obs false -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit Metal9 -padcore_ring_bottom_layer_limit Metal1 -block_ring_top_layer_limit Metal9 -block_ring_bottom_layer_limit Metal1 -use_wire_group 0 -snap_wire_center_to_grid None
setSrouteMode -viaConnectToShape { noshape }
sroute -connect { blockPin padPin padRing corePin floatingStripe } -layerChangeRange { Metal1(1) Metal9(9) } -blockPinTarget { nearestTarget } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -floatingStripeTarget { blockring padring ring stripe ringpin blockpin followpin } -allowJogging 1 -crossoverViaLayerRange { Metal1(1) Metal9(9) } -nets { VDD VSS } -allowLayerChange 1 -blockPin useLef -targetViaLayerRange { Metal1(1) Metal9(9) }
zoomBox 15.40050 10.41300 15.51500 10.58450
zoomBox 15.25600 10.40250 15.66500 10.60450
zoomBox 15.22350 10.39050 15.70450 10.62800
zoomBox 15.02400 10.31650 15.94600 10.77150
zoomBox 14.33350 10.06050 16.77950 11.26800
zoomBox 12.94400 9.54550 18.45750 12.26750
zoomBox 11.37400 8.96500 20.35350 13.39800
zoomBox 8.81850 8.01950 23.44150 15.23850
zoomBox 2.75550 5.77550 30.77050 19.60550
zoomBox -2.11650 3.97250 36.65950 23.11500
fit
addEndCap -preCap FILL2 -postCap FILL2 -prefix ENDCAP
addWellTap -cell FILL2 -cellInterval 40 -prefix WELLTAP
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
setLayerPreference node_layer -isVisible 0
getFillerMode -quiet
addFiller -cell FILL4 FILL2 FILL1 -prefix FILLER
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -pathReports -drvReports -slackReports -numPaths 50 -prefix universal_shift_register_preCTS -outDir timingReports
redirect -quiet {set honorDomain [getAnalysisMode -honorClockDomains]} > /dev/null
timeDesign -preCTS -hold -pathReports -slackReports -numPaths 50 -prefix universal_shift_register_preCTS -outDir timingReports
setLayerPreference node_layer -isVisible 1
getCTSMode -engine -quiet
getCTSMode -engine -quiet
create_ccopt_clock_tree_spec
ctd_win -side none -id ctd_window
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -preCTS
setOptMode -fixCap true -fixTran true -fixFanoutLoad false
optDesign -preCTS
setLayerPreference node_layer -isVisible 0
getFillerMode -quiet
addFiller -cell FILL4 -prefix FILLER
addFiller -cell FILL4 FILL2 -prefix FILLER
addFiller -cell FILL4 FILL2 FILL1 -prefix FILLER
setLayerPreference node_layer -isVisible 1
getCTSMode -engine -quiet
create_ccopt_clock_tree_spec
ctd_win -side none -id ctd_window
setNanoRouteMode -quiet -routeWithTimingDriven 1
setNanoRouteMode -quiet -routeWithSiDriven 1
setNanoRouteMode -quiet -routeTopRoutingLayer 9
setNanoRouteMode -quiet -routeBottomRoutingLayer 1
setNanoRouteMode -quiet -drouteEndIteration 1
setNanoRouteMode -quiet -routeWithTimingDriven true
setNanoRouteMode -quiet -routeWithSiDriven true
routeDesign -globalDetail
setLayerPreference node_layer -isVisible 0
zoomBox -13.17350 -0.05950 52.18800 32.20750
zoomBox -8.72050 1.34950 46.83700 28.77650
zoomBox -0.23950 4.28600 33.88000 21.13000
zoomBox 4.94600 6.08950 25.90050 16.43400
zoomBox 6.18400 6.52000 23.99550 15.31300
zoomBox 7.23650 6.88600 22.37600 14.36000
zoomBox 8.13050 7.19700 20.99950 13.55000
zoomBox 9.80550 7.72900 19.10350 12.31900
zoomBox 10.45950 7.93650 18.36300 11.83800
selectMarker 14.2100 8.7725 14.7900 10.0775 -1 12 91
deselectAll
selectMarker 13.9200 8.1200 15.0800 10.7300 -1 12 88
deselectAll
selectMarker 12.1075 8.7725 16.0225 10.0775 -1 12 91
zoomBox 7.72550 7.24050 20.59750 13.59500
zoomBox 6.48250 6.92250 21.62600 14.39850
zoomBox 3.29950 6.10800 24.25950 16.45550
deselectAll
