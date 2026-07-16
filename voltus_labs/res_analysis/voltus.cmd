#######################################################
#                                                     
#  Voltus IC Power Integrity Solution Command Logging File                     
#  Created on Thu Jul 16 15:38:45 2026                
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
set_rail_analysis_mode -method static -power_switch_eco false -accuracy xd -power_grid_library {../pgv_gen/macro_pgv/macros_pll.cl ../pgv_gen/stdcells_pgv/stdcells.cl ../pgv_gen/techonly_pgv/techonly.cl} -analysis_view AV_wc_on -process_techgen_em_rules false -enable_rlrp_analysis false -vsrc_search_distance 50 -ignore_shorts false -enable_manufacturing_effects false -report_via_current_direction false -temperature 125
set_pg_nets -net VDD_AO -voltage 0.9 -threshold 0.895
set_pg_nets -net VSS -voltage 0 -threshold 0.05
set_rail_analysis_domain -name PD_AO -pwrnets VDD_AO -gndnets VSS
set_power_pads -reset
set_power_pads -net VSS -format xy -file ../design/super_filter_VSS.pp
set_power_pads -net VDD_AO -format xy -file ../design/super_filter_VDD_AO.pp
analyze_resistance -domain PD_AO -output_dir Reff_domain
setLayerPreference powerNet -color {#0000FF #0010DE #0020BD #00319C #00417B #00525A #006239 #007318 #088300 #299400 #4AA400 #6AB400 #8BC500 #ACD500 #CDE600 #EEF600 #FFF900 #FFED00 #FFE200 #FFD600 #FFCB00 #FFBF00 #FFB400 #FFA800 #FF9500 #FF8000 #FF6A00 #FF5500 #FF4000 #FF2A00 #FF1500 #FF0000}
set_power_rail_display -plot none
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -enable_voltage_sources 0
set_power_rail_display -enable_percentage_range 0
fit
::read_power_rail_results -rail_directory ../lab/static_rail/ALL_125C_avg_1 -effective_resistance_file Reff_domain/PD_AO_125C_reff_1/domain_effr.rpt -instance_voltage_window { timing  whole  } -instance_voltage_method {  worst  best  avg  worstavg worstslidingavg bestslidingavg }
set_power_rail_display -plot none
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -plot effr
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
set_power_rail_display -enable_result_browser 1
set_power_rail_display -enable_result_browser 0
set_power_rail_display -enable_rlrp 0 -plot effr
selectInst external/FILLER_PD_external_impl0_217
deselectAll
selectInst ring/FILLER_PD_ring_impl0_348
set_power_rail_display -enable_rlrp 0 -plot effr
set_power_rail_display -enable_result_browser 1
zoomBox 161.14 92.41 169.75 101.02
zoomBox 159.84900 89.49150 169.97850 103.28700
set_power_rail_display -enable_rlrp 0 -plot effr
set_power_rail_display -enable_result_browser 0
zoomBox 154.20450 84.51350 170.69950 106.97800
zoomBox 141.83100 73.03850 173.43050 116.07400
zoomBox 128.29800 57.52850 179.75300 127.60550
zoomBox 100.77550 19.47600 199.34750 153.72200
zoomBox 65.02900 -30.54550 225.53800 188.05250
zoomBox 6.82200 -111.99700 268.18450 243.95400
pan -20.41150 -50.61550
set_power_rail_display -plot res
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
zoomBox -27.38250 -88.68650 280.10300 330.07950
set_power_rail_display -plot effr
setLayerPreference powerNet -color {#0000ff #0010de #0020bd #00319c #00417b #00525a #006239 #007318 #088300 #299400 #4aa400 #6ab400 #8bc500 #acd500 #cde600 #eef600 #fff900 #ffed00 #ffe200 #ffd600 #ffcb00 #ffbf00 #ffb400 #ffa800 #ff9500 #ff8000 #ff6a00 #ff5500 #ff4000 #ff2a00 #ff1500 #ff0000}
exit
