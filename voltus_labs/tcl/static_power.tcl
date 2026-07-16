#-----------------------------------------------------------------------
# scripts to run static power analysis
#------------------------------------------------------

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
# Alternatively, you can read the design like :
# source ../tcl/load_design.tcl
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# Static Power Analysis
#-----------------------------------------------------------------------
set_power_analysis_mode \
    -reset

set_power_analysis_mode \
    -analysis_view              AV_wc_on \
    -write_static_currents      true \
    -binary_db_name             staticPower.db \
    -create_binary_db           true \
    -method                     static 

#-----------------------------------------------------------------------
# to define power for instances that are missing .lib
#-----------------------------------------------------------------------
set_power \
    -reset

set_power \
    -cell                       pll \
    -pin                        VDD \
                                0.5
set_power \
    -instance                   u0 \
    -pin                        VDD \
                                0.5
#-----------------------------------------------------------------------
# define switching activity for primary inputs/nets/clocks if they are not
# defined thru user attribute, TCF, VCD or clock constraints. Remember, Voltus
# will use the SDCs but that only controls clocks and registers. SDCs do not
# say how often clock gates toggle.
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# set toggle rate on the rst pin and propagate activities:
#-----------------------------------------------------------------------
set_switching_activity \
    -reset

set_switching_activity \
    -input_port                 rst \
    -activity                   0.25 \
    -duty                       0.30

propagate_activity

#-----------------------------------------------------------------------
# validate the activity was properly applied
#-----------------------------------------------------------------------
get_activity \
    -port                       rst

set_switching_activity \
    -pin [ get_pins -of_objects [ get_cells RC_CGIC* -hierarchical] -filter "@direction == out" ] -activity 0.1

propagate_activity

#-----------------------------------------------------------------------
# validate the activities was properly applied
#-----------------------------------------------------------------------
get_activity \
    -pin [ \
        get_pins -of_objects [ \
            get_cells RC_CGIC* -hierarchical \
        ] \
        -filter "@direction == out" \
    ]

#-----------------------------------------------------------------------
# set default activities for all nets/pins/etc for unclocked nets
#-----------------------------------------------------------------------
set_default_switching_activity \
    -input_activity             0.3 \
    -period                     4.0 \
    -clock_gates_output_ratio   0.5 \
    -seq_activity 	0.3	
	

#-----------------------------------------------------------------------
# define output directory
#-----------------------------------------------------------------------
set_power_output_dir            static_power

#-----------------------------------------------------------------------
# run power analysis
#-----------------------------------------------------------------------
report_power \
    -outfile                    static.rpt
 
#-----------------------------------------------------------------------
# generate different report formats:
#-----------------------------------------------------------------------
report_power -instances {u0}    -outfile u0.rpt
report_power -instances {*}     -outfile all.rpt
report_power -instances {ring}  -outfile ring.rpt

start_gui
#---------------------END----------------------------------------------
