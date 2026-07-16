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

## load design
# source ../tcl/load_design.tcl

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

#view_dynamic_waveform \
   -type                        current \
   -composite_waveform_type     total_current \
   -waveform_files              {./dynamic_vectorbased_power/dynamic_VDD_AO.ptiavg}


