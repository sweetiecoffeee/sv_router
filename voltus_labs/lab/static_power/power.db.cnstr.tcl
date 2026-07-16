set_default_switching_activity -input_activity 0.300000 -clock_gates_output 0.500000 -seq_activity 0.200000 -period 4.000000ns
set_switching_activity  -duty 0.3 -activity 0.25 -net {rst}
set_switching_activity  -activity 0.1 -pin {column/RC_CG_HIER_INST4/RC_CGIC_INST/ECK}
set_switching_activity  -activity 0.1 -pin {column/RC_CG_HIER_INST5/RC_CGIC_INST/ECK}
set_switching_activity  -activity 0.1 -pin {RC_CG_DECLONE_HIER_INST80/RC_CGIC_INST/ECK}
set_switching_activity  -activity 0.1 -pin {ring/RC_CG_HIER_INST8/RC_CGIC_INST/ECK}
set_switching_activity  -activity 0.1 -pin {ring/RC_CG_HIER_INST9/RC_CGIC_INST/ECK}
set_switching_activity  -activity 0.1 -pin {RC_CG_DECLONE_HIER_INST/RC_CGIC_INST/ECK}
set_power_analysis_mode -view AV_wc_on -compatible_internal_power true -corner max -create_binary_db true -handle_glitch false -disable_static false -handle_tri_state false -honor_negative_energy true -ignore_control_signals true -ignore_inout_pin_cap false -state_dependent_leakage true -worst_case_vector_activity false -worst_case_vector_activity_for_clk true -honor_net_activity true -honor_net_activity_with_pin true -honor_net_activity_for_tcf false -honor_sublevel_activity true -method static -report_black_boxes false -enable_input_net_power false -enable_state_propagation false -split_bus_power false -transition_time_method max -write_static_currents true -x_transition_factor 0.500000 -z_transition_factor 0.250000 -report_missing_nets false
