#-----------------------------------------------------------------------
# scripts to run static rail analysis
#-----------------------------------------------------------------------

#------------------------------------------------------
# set multi CPU
# ------------------------------------------------------
set_multi_cpu_usage \
        -localCpu                       6

#-----------------------------------------------------------------------
## load design
#-----------------------------------------------------------------------
set lefs [list]
lappend lefs ../data/lef/gsclib090_tech.lef
lappend lefs ../data/lef/gsclib090_macro.lef
lappend lefs ../data/lef/decap.lef
lappend lefs ../data/lef/pll.lef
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
read_power_domain -cpf ../design/super_filter.cpf

#-----------------------------------------------------------------------
# Read spef file
#-----------------------------------------------------------------------
read_spef \
    -rc_corner                  RC_wc_125 \
    -decoupled			\
                                ../design/postRouteOpt_RC_wc_125.spef.gz

#-----------------------------------------------------------------------
# Alternatively, you can read the design like:
# source ../tcl/load_design.tcl
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# Static Rail Analysis
#-----------------------------------------------------------------------

set_rail_analysis_mode \
    -method                     static \
    -accuracy                   xd \
    -analysis_view              AV_wc_on \
    -power_grid_library         { \
         			../pgv_gen/techonly_pgv/techonly.cl \
       				../pgv_gen/stdcells_pgv/stdcells.cl \
       				../pgv_gen/macro_pgv/macros_pll.cl \
    } \
    -use_em_view_list           ../data/voltus/em_view.list \
    -enable_rlrp_analysis       true \
    -verbosity true \
    -temperature 125

#-----------------------------------------------------------------------
# How to control the views used in the analysis? -accuracy option
# xd - uses early view for all cells (fast performance)
# hd - uses IR view for macros and EM view for EM check
#
# To change the PGV selection or enable DFM effects, use the following 
# parameters of the set_rail_analysis_mode command:
#
#     -use_early_view_list filename
#     -use_ir_view_list filename
#     -use_em_view_list filename
#-----------------------------------------------------------------------


#-----------------------------------------------------------------------
# Define voltages and thresholds that are used by the rail analysis engine.
# -voltage....nominal rail voltage
# -threshold..minimum allowed voltage on the power net (or max rise on ground net)...
# it's used to set filter thresholds for IR plots.
#-----------------------------------------------------------------------
#set_pg_nets -net VDD_AO     -voltage 0.9 -threshold 0.85 -force
#set_pg_nets -net VDD_column -voltage 0.9 -threshold 0.85 -force
#set_pg_nets -net VDD_ring   -voltage 0.9 -threshold 0.85 -force
#set_pg_nets -net VSS        -voltage 0.0 -threshold 0.05 -force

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
set_power_data -reset
set_power_data \
    -format                     current \
    { \
        static_power/static_VDD_AO.ptiavg \
        static_power/static_VDD_column.ptiavg \
        static_power/static_VDD_ring.ptiavg \
        static_power/static_VDD_external.ptiavg \
        static_power/static_VSS.ptiavg \
    }

analyze_rail \
    -output          ./static_rail \
    -type                       domain \
                                ALL

#-----------------------------------------------------------------------
# options to run other power domains and nets
# analyze_rail -output ./static_rail -type domain PD_AO
# analyze_rail -output ./static_rail -type net VDD_AO
# analyze_rail -output ./static_rail -type net VSS
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# loade analysis results
#-----------------------------------------------------------------------

read_power_rail_results \
    -rail_directory		static_rail/ALL_125C_avg_1

#-----------------------------------------------------------------------
# View the results:
#-----------------------------------------------------------------------

set_power_rail_display \
    -plot 			ir

set_power_rail_display \
    -plot 			tc

set_power_rail_display \
    -plot 			pv

set_power_rail_display \
    -plot 			pi

#-----------------------------------------------------------------------
#what -if analysis
#-----------------------------------------------------------------------
scale_what_if_current \
    -global \
    -scale                      10

scale_what_if_resistance \
    -global \
    -net                        VDD_AO \
    -layer                      Metal4 \
    -scale                      4 \
    -auto_scale_adjacent_via_layers                     true

analyze_rail \
    -output          ./static_rail \
    -type                       domain \
                                ALL

#-----------------------------------------------------------------------
# load analysis results
#-----------------------------------------------------------------------

read_power_rail_results \
    -rail_directory		static_rail/ALL_125C_avg_2

#-----------------------------------------------------------------------
# View the results:
#-----------------------------------------------------------------------

set_power_rail_display \
   -plot 			ir

#---------------------END----------------------------------------------
