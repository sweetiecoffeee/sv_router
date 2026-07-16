#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Thu Jul 16 14:08:06 2026                
#                                                     
#######################################################

#@(#)CDS: Voltus IC Power Integrity Solution v22.10-p001_1 (64bit) 08/09/2022 17:51 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 22.10-p001_1 NR220728-0225/22_10-UB (database version 18.20.589) {superthreading v2.19}
#@(#)CDS: AAE 22.10-p001 (64bit) 08/09/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 22.10-p001_1 () Aug  8 2022 14:54:03 ( )
#@(#)CDS: SYNTECH 22.10-p001_1 () Aug  8 2022 11:26:34 ( )
#@(#)CDS: CPE v22.10-p001

set_multi_cpu_usage -localCpu 6
read_lib -lef {../data/lef/gsclib090_tech.lef ../data/lef/gsclib090_macro.lef ../data/lef/pll.lef ../data/lef/decap.lef ../data/lef/pso_header.lef ../data/lef/pso_ring.lef ../data/lef/buf_ao.lef}
read_view_definition ../design/viewDefinition.tcl
read_verilog ../design/postRouteOpt.design.dat/super_filter.v.gz
set_top_module super_filter -ignore_undefined_cell
read_def ../design/super_filter.def.gz
read_power_domain -cpf ../design/super_filter.cpf
read_spef -rc_corner RC_wc_125 -decoupled ../design/postRouteOpt_RC_wc_125.spef.gz
start_gui
set_power_analysis_mode -reset
set_power_analysis_mode -method static -analysis_view AV_wc_on -corner max -create_binary_db true -write_static_currents true -honor_negative_energy true -ignore_control_signals true
set_power -reset
set_power -cell pll -pin VDD 0.5
set_power -instance u0 -pin VDD 0.5
set_switching_activity -reset
set_switching_activity -input_port rst -activity 0.25 -duty 0.30
set_switching_activity -pin [get_pins -of_objects [get_cells RC_CGIC* -hierarchical] -filter "direction == out"] -activity 0.1
propagate_activity
set_power_output_dir -reset
set_power_output_dir ./static_power
set_default_switching_activity -reset
set_default_switching_activity -input_activity 0.3 -period 4.0 -seq_activity 0.2 -clock_gates_output 0.5
read_activity_file -reset
set_power -reset
set_powerup_analysis -reset
set_dynamic_power_simulation -reset
report_power -rail_analysis_format VS -outfile ./static_power/super_filter.rpt
read_power_rail_results -power_db ./static_power/power.db
set_power_rail_display -plot ip
fit
set_power_rail_display -plot freq
set_power_rail_display -plot td
set_power_rail_display -plot ip
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -plot td
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -plot freq
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -plot slack
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -plot ip
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
zoomBox 21.28400 74.77200 261.10000 401.37850
selectInst external/MULT16_reg_0_3
deselectAll
selectInst ring/SUM_reg_3_6
report_power -outfile clk.rpt -clock_network { pll_clk } -cell_type all -sort { total }
report_instance_power A01/g3743 -file inst_pwr.rpt
deselectAll
selectInst external/SUM_reg_1_14
deselectAll
selectInst external/add_94_37_I3/g703
report_instance_power add_94_37_I3/g703 -file inst_pwr.rpt
report_instance_power add_94_37_l3/g703 -file inst_pwr.rpt
report_instance_power add_94_37_13/g703 -file inst_pwr.rpt
report_instance_power external/add_94_37_I3/g703 -file inst_pwr.rpt
deselectAll
selectInst ring/SUM_reg_1_14
setLayerPreference allM1 -isVisible 0
setLayerPreference allM2Cont -isVisible 0
setLayerPreference allM3Cont -isVisible 1
setLayerPreference allM4Cont -isVisible 1
setLayerPreference allM5Cont -isVisible 1
setLayerPreference allM6Cont -isVisible 1
setLayerPreference allM7Cont -isVisible 1
setLayerPreference allM8Cont -isVisible 1
setLayerPreference allM9Cont -isVisible 1
deselectAll
selectInst ring/MULT16_reg_2_10
setLayerPreference allM1 -isVisible 1
setLayerPreference allM2Cont -isVisible 1
setLayerPreference allM3Cont -isVisible 1
setLayerPreference allM4Cont -isVisible 1
setLayerPreference allM5Cont -isVisible 1
setLayerPreference allM6Cont -isVisible 1
setLayerPreference allM7Cont -isVisible 1
setLayerPreference allM8Cont -isVisible 1
setLayerPreference allM9Cont -isVisible 1
deselectAll
selectInst ring/add_94_37_I4/g696
exit
