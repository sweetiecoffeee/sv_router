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
 
set_power_analysis_mode -method dynamic_vectorless -disable_static true -analysis_view AV_wc_on -corner max -create_binary_db false -write_static_currents false -honor_negative_energy true -ignore_control_signals true -power_grid_library {../pgv_gen/techonly_pgv/techonly.cl ../pgv_gen/stdcells_pgv/stdcells.cl ../pgv_gen/macro_pgv/macros_pll.cl}

set_power_output_dir -reset
set_power_output_dir ./dynamic_power
set_default_switching_activity -reset
set_default_switching_activity -input_activity 0.3 -period 4.0 -seq_activity 0.3 -clock_gates_output 0.5
set_power -reset
set_powerup_analysis -reset

report_power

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

