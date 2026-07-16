#-----------------------------------------------------------------------
# set multi CPU
#-----------------------------------------------------------------------
set_multi_cpu_usage \
        -localCpu                       6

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
## scripts to run dynamic rail analysis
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
set_rail_analysis_domain -name ALL -pwrnets { VDD_AO VDD_external } -gndnets VSS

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
    -output          ./dynamic_rail \
    -type                       domain \
				ALL
#-----------------------------------------------------------------------
# Watch the movie
#-----------------------------------------------------------------------
view_dynamic_movie \
   -type                        ir \
   -movies_directory            dynamic_rail/ALL_125C_dynamic_1/VDD_AO/movie_analysis


