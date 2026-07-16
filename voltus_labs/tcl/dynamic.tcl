#-----------------------------------------------------------------------
# set multi CPU
#-----------------------------------------------------------------------
set_multi_cpu_usage \
        -localCpu                       4

#-----------------------------------------------------------------------
# scripts to load design
#-----------------------------------------------------------------------
read_lib -lef {../data/lef/gsclib090_tech.lef ../data/lef/gsclib090_macro.lef ../data/lef/pll.lef ../data/lef/decap.lef ../data/lef/pso_header.lef ../data/lef/pso_ring.lef ../data/lef/buf_ao.lef}

read_view_definition ../design/viewDefinition.tcl

read_verilog ../design/postRouteOpt.design.dat/super_filter.v.gz
set_top_module super_filter -ignore_undefined_cell

read_def ../design/super_filter.def.gz

#-----------------------------------------------------------------------
# load cpf file
#-----------------------------------------------------------------------
read_power_domain -cpf ../design/super_filter.cpf

#-----------------------------------------------------------------------
# load  spef file
#-----------------------------------------------------------------------
read_spef \
    -decoupled \
    -rc_corner                  RC_wc_125 \
                                ../design/postRouteOpt_RC_wc_125.spef.gz

#-----------------------------------------------------------------------
# Alternatively, you can read the design like :
# source ../tcl/load_design.tcl
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# Prepare for vectorless dynamic power analysis
#-----------------------------------------------------------------------
set_power_analysis_mode \
    -reset

set_power_analysis_mode \
    -analysis_view              AV_wc_on \
    -disable_static             true \
    -write_static_currents      false \
    -binary_db_name             dynPower.db \
    -create_binary_db           false \
    -corner 			max \ 
    -power_grid_library    {../pgv_gen/techonly_pgv/techonly.cl \    
                         ../pgv_gen/stdcells_pgv/stdcells.cl \
                         ../pgv_gen/macro_pgv/macros_pll.cl} \
    -method                     dynamic_vectorless  

set_power_output_dir            dynamic_power

set_power \
    -reset

set_dynamic_power_simulation \
    -reset

set_dynamic_power_simulation \
    -resolution                 50ps

report_power \
    -outfile                    dyn.rpt

#-----------------------------------------------------------------------
# At this point, review the current waveforms:
# #-----------------------------------------------------------------------
#view_dynamic_waveform \
   -type                        current \
   -instance_name               column/PSO_COLUMN_psoI_PD_column_1_HEADER_SWITCH_64_37_9 \
   -waveform_files              {dynamic_power/dynamic_VDD_AO.ptiavg}


#-----------------------------------------------------------------------
# View the total current waveform
#-----------------------------------------------------------------------
#view_dynamic_waveform \
   -type current \
   -composite_waveform_type total_current \
   -waveform_files { dynamic_power/dynamic_VDD_AO.ptiavg }

#-----------------------------------------------------------------------
# Prepare for vector based dynamic power analysis
#-----------------------------------------------------------------------

set_power_output_dir            dynamic_vectorbased_power
set_power_analysis_mode \
    -reset

set_power_analysis_mode \
    -analysis_view              AV_wc_on \
    -disable_static             true \
    -write_static_currents      false \
    -create_binary_db           false \
    -method                     dynamic_vectorbased

set_dynamic_power_simulation \
    -reset

set_dynamic_power_simulation \
    -resolution                50ps

set_power_analysis_mode \
    -report_missing_nets        true

read_activity_file \
    -reset

read_activity_file \
    -format                     VCD \
    -scope                      FIR_TB.Unit \
    -start                      672 \
    -end                        680 \
    -block                      {} \
                                ../design/ncsim.vcd

report_power \
    -outfile                    super_filter.rpt


#-----------------------------------------------------------------------
## section3: scripts to run dynamic rail analysis
#-----------------------------------------------------------------------

set_rail_analysis_mode \
    -method                     dynamic \
    -analysis_view              AV_wc_on \
    -power_switch_eco           true \
    -generate_decap_eco         true \
    -decap_opt_method           feasibility \
    -generate_movies            true \
    -save_voltage_waveforms     true \
    -accuracy                   hd \
    -temperature			125 \
    -gif_resolution             0 \
    -power_grid_library { \
	../pgv_gen/techonly_pgv/techonly.cl \
        ../pgv_gen/stdcells_pgv/stdcells.cl \
        ../pgv_gen/macro_pgv/macros_pll.cl \
    }

#-----------------------------------------------------------------------
# power nets, voltage, power domain are defined by cpf file, you have the following option to redefine them
#-----------------------------------------------------------------------
#set_pg_nets -net VDD_AO     	-voltage 0.9 -threshold 0.85  -force
#set_pg_nets -net VDD_column 	-voltage 0.9 -threshold 0.85  -force
#set_pg_nets -net VDD_ring   	-voltage 0.9 -threshold 0.85  -force
#set_pg_nets -net VDD_external  -voltage 0.9 -threshold 0.85  -force
#set_pg_nets -net VSS        	-voltage 0.0 -threshold 0.05  -force
#set_rail_analysis_domain -name PD1 -pwrnets VDD_AO -gndnets VSS
#set_rail_analysis_domain -name ALL -pwrnets { VDD_AO VDD_external } -gndnets VSS

#-----------------------------------------------------------------------
# define voltage source location
#-----------------------------------------------------------------------
set_power_pads \
    -reset

set_power_pads \
    -net                        VDD_AO \
    -format                     xy \
    -file                       ../design/super_filter_VDD_AO.pp

set_power_pads \
    -net                        VDD_external \
    -format                     xy \
    -file                       ../design/super_filter_VDD_external.pp

set_power_pads \
    -net                        VSS \
    -format                     xy \
    -file                       ../design/super_filter_VSS.pp

#-----------------------------------------------------------------------
#define power consumption
#-----------------------------------------------------------------------
set_power_data \
    -reset

set_dynamic_rail_simulation -reset
set_dynamic_rail_simulation -resolution 50ps

set_power_data \
    -format                     current \
    { \
        dynamic_power/dynamic_VDD_AO.ptiavg \
        dynamic_power/dynamic_VDD_column.ptiavg \
        dynamic_power/dynamic_VDD_ring.ptiavg \
        dynamic_power/dynamic_VDD_external.ptiavg \
        dynamic_power/dynamic_VSS.ptiavg \
    }

analyze_rail \
    -output          ./dynVecLessRailResults \
    -type                       domain \
				ALL
#-----------------------------------------------------------------------
# Watch the movie
#-----------------------------------------------------------------------
view_dynamic_movie \
   -type                        ir \
   -movies_directory            dynVecLessRailResults/ALL_125C_dynamic_1/VDD_AO/movie_analysis


