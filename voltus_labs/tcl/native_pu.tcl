#-----------------------------------------------------
# Native power up analysis
#----------------------------------------------------------------------

#-----------------------------------------------------------------------
# set multi CPU
# -----------------------------------------------------------------------
set_multi_cpu_usage \
	-localCpu 			6

# -----------------------------------------------------------------------
# load design
# -----------------------------------------------------------------------
set lefs [list]
lappend lefs ../data/lef/gsclib090_tech.lef
lappend lefs ../data/lef/gsclib090_macro.lef
lappend lefs ../data/lef/pll.lef
lappend lefs ../data/lef/decap.lef
lappend lefs ../data/lef/pso_header.lef
lappend lefs ../data/lef/pso_ring.lef
lappend lefs ../data/lef/buf_ao.lef
read_lib -lef $lefs

read_view_definition ../design/viewDefinition.tcl

read_verilog ../design/postRouteOpt.design.dat/super_filter.v.gz
set_top_module super_filter -ignore_undefined_cell

read_def ../design/super_filter.def.gz

#-----------------------------------------------------------------------
# Read cpf file for power domain information
#-----------------------------------------------------------------------
read_power_domain \
	-cpf 				../design/super_filter.cpf

#-----------------------------------------------------------------------
# Read spef file
#-----------------------------------------------------------------------
read_spef \
	-decoupled \
	-rc_corner 			RC_wc_125 \
					../design/postRouteOpt_RC_wc_125.spef.gz

# -----------------------------------------------------------------------
# run native power up power analysis
# -----------------------------------------------------------------------
set_power_analysis_mode \
	-reset

set_power_analysis_mode \
	-method 			dynamic_vectorless \
	-disable_static 		true \
	-analysis_view 			AV_wc_on \
	-create_binary_db 		false \
	-write_static_currents 		false \
	-honor_negative_energy 		true \
	-ignore_control_signals 	true \
	-power_grid_library { \
				../pgv_gen/techonly_pgv/techonly.cl \
       			 	../pgv_gen/stdcells_pgv/stdcells.cl \
        			../pgv_gen/macro_pgv/macros_pll.cl \
			}
	
set_power_output_dir \
	-reset

set_power_output_dir \
	./dynamic_power_up

set_default_switching_activity \
	-reset

set_default_switching_activity \
	-input_activity 		0.2 \
	-period 			10.0 \
	-clock_gates_output		0.5 \
	-seq_activity 		        0.3	

#set_powerup_analysis \
	-reset

#set_powerup_analysis \
	-native_powerup 		true

report_power

# -----------------------------------------------------------------------
# run power up rail analysis for net VDD_ring
# -----------------------------------------------------------------------
set_rail_analysis_mode -method dynamic -power_switch_eco false -generate_movies false -save_voltage_waveforms false -generate_decap_eco true -accuracy hd -power_grid_library {../pgv_gen/techonly_pgv/techonly.cl ../pgv_gen/stdcells_pgv/stdcells.cl ../pgv_gen/macro_pgv/macros_pll.cl} -analysis_view AV_wc_on -powering_up_rails VDD_ring -powerup_fast_mode true -process_techgen_em_rules false -enable_rlrp_analysis false -vsrc_search_distance 50 -ignore_shorts false -enable_manufacturing_effects false -report_via_current_direction false -temperature 125

set_pg_nets -net VDD_AO -voltage 0.9 -threshold 0.81
set_pg_nets -net VSS -voltage 0 -threshold 0.09
set_rail_analysis_domain -name PD_ring -pwrnets { VDD_AO} -gndnets { VSS}
set_power_data -reset
set_power_data -format current -scale 1 {dynamic_power_up/dynamic_VDD_AO.ptiavg dynamic_power_up/dynamic_VDD_ring.ptiavg dynamic_power_up/dynamic_VSS.ptiavg}
set_power_pads -reset
set_power_pads -net VDD_AO -format xy -file ../design/super_filter_VDD_AO.pp
set_power_pads -net VSS -format xy -file ../design/super_filter_VSS.pp

analyze_rail -type domain -output ./dynamic_rail_VDD_ring PD_ring


