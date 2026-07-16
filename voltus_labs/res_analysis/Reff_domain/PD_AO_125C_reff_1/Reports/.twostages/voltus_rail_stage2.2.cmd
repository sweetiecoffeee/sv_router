setvar temp_directory_name /tmp/ssv_tmpdir_14384_EGrhzK/
setvar enable_new_what_if true
setvar dump_what_if_result true
setvar enable_scheduler true 
setvar use_cell_id true
setvar generate_tap_cap_file false
setvar enable_mg_dump_all_layers false
setvar use_high_accuracy_for_rc_reduction false
setvar disable_rc_reduction_in_solver false
setvar pgdb_unit 0
setvar enable_report_db true
setvar enable_report_db_dumptxt false
setvar enable_report_db_node_reff true
setvar enable_compress_report_db true
setvar report_layers_above_pin_for_instance_ir false
setvar analysis_output_directory Reff_domain/PD_AO_125C_reff_1//VDD_AO
setvar enable_central_report true
setvar enable_backward_compatibility_symlink true
setvar work_directory_name ./work
setvar library_name ./work/lib_merged
layout_file /home/idec/voltus_labs/res_analysis/../design/super_filter.def.gz 
setvar env_temperature 25
setvar temperature 125
setvar em_new_flow_enabled 1
setvar vsrc_search_distance 50
setvar rv_blech_length_rollup_threshold 0
power_pin_supply_tolerance 0.63 1.17
setvar ignore_duplicate_vsrc true
power_pin VDD_AO file=/home/idec/voltus_labs/res_analysis/../design/super_filter_VDD_AO.pp
use_cell_view type standard fast
use_cell_view type macro fast
use_cell_view type io fast
use_cell_view type powergate fast
setvar voltus_accuracy_mode xd
setvar voltus_analysis_mode static
current_data_file reset
setvar mge_load_static_pti false
setvar enable_multi_mode_static_analysis false
setvar enable_rc_avg_direction true
group_net VDD_AO VDD_AO VDD_column VDD_ring
group_net VDD_AO VDD_AO VDD_column VDD_ring
setvar cluster_via_size 25
setvar cluster_via1_ports true
ignore_macros file ./work/all.ignore
setvar ignore_fillers true
setvar ignore_decaps true
setvar hierarchy_char /
setvar nga_enabled true
setvar nga_max_partitions 1
setvar report_msmv_format true
setvar report_grid_weak_conn true
setvar report_cell_grid_weak_conn false
setvar rv_blech_length_rollup_threshold 0
setvar speed_ms 0
setvar enable_distributed_sparsification false
setvar enable_new_pkg_solver true
setvar check_rms_lv2v true
setvar decap_sync_switching_file 1
setvar dc_state_file_processing_mode 1
setvar enable_threadpool_iv true
setvar keep_log false
setvar use_new_eiv true
setvar eiv_report_old false
setvar eiv_print_time false
setvar eiv_print_net_name false
setvar eiv_histogram_user_specify false
setvar eiv_histogram_min 0.000000
setvar eiv_histogram_max 0.000000
setvar eiv_report_auto true
setvar eiv_report_net false
setvar report_voltage_drop false
setvar eiv_threshold -1000000000.000000
setvar enable_binary_inst_pgdb true
setvar use_cell_id true
setvar enable_procinfo_more false
setvar enable_procinfo_indent false
setvar debug_ibb false
setvar debug_minst false
setvar debug_mpin false
setvar find_unique_uti_files true
setvar enable_through_inst_partition false
setvar connectivity_aware_report true
setvar enable_smx true
setvar enable_smx_static true
setvar enable_smx_multi_die false
setvar enable_trigger_mode_based_crc false
setvar enable_distributed_watch_db false
setvar eiv_calculate_inst_peak_current false
setvar eiv_mcyc_flow false
setvar eiv_mcyc_memory_save_mode false
setvar eiv_mcyc_load_steps 10
setvar calculate_coupling_factor_inside_dc false
setvar enable_decoupled_cap_distribution -1
setvar enable_pte_voltage_derating 0
setvar pte_derating_reference_voltage -1
setvar matrix_reduction_method 0
setvar sr_threshold 0
setvar enable_unified_inst_power_flow false
setvar support_new_pgv_model false
setvar report_esr false
setvar enable_distributed_rlrp false
setvar enable_distributed_rlrp_pin_db false
setvar disable_rlrp_parallel_ron false
setvar enable_distributed_rlrp_pginst_path false
setvar rlrp_detail_report false
setvar enable_rlrp_effective_ron false
setvar reff_flow true
setvar reff_no_rail_flow true
setvar reff_nodepair_flow false
setvar reff_instpair_flow false
nga_setvar nga_reff_nodePair_max_count 0
setvar reff_dump_signal_pin false
setvar enable_smg true
setvar correlate_smg false
setvar disable_unconnected_inst_report false
setvar stitch_top_disallow_tolerance false
setvar stitch_top_disallow_via_tolerance true
setvar stitch_top_tolerance_variated_side 2
setvar stitch_top_tolerance_fixed_side 1
setvar enable_drg false
setvar enable_old_Esd_Flow false
setvar enable_through_inst_partition false
setvar read_pincap_from_uti false
setvar enable_fast_exit true
nga_setvar nga_max_nominal_vol 0.9
setvar enable_reff_node_label_port true
nga_setvar nga_auto_switch_power_gate_current_method {true}
nga_setvar nga_closest_node_tie_breaker {2}
nga_setvar nga_current_redistribution {true}
nga_setvar nga_enable_new_static_analysis {true}
nga_setvar nga_enable_new_transient_analysis {true}


net_voltage VDD_column 0.9 0.81 
net_voltage VDD_AO 0.9 0.895 
net_voltage VDD_ring 0.9 0.81 
net_voltage VSS 0 0.05 
net_voltage VDD_external 0.9 0.81 
setvar analysis_power_domain PD_AO
power_domain PD_AO pwrnet="VDD_AO" gndnet="VSS"
setvar enable_new_what_if true
setvar dump_what_if_result true
setvar generate_tap_cap_file false
setvar enable_drg false
setvar enable_old_Esd_Flow false
setvar enable_new_report_generation_compatibility_mode false
setvar enable_report_db true
setvar enable_report_db_dumptxt false
setvar enable_report_db_node_reff true
setvar enable_compress_report_db true
setvar report_layers_above_pin_for_instance_ir false
setvar powerpin_location_file /home/idec/voltus_labs/res_analysis/../design/super_filter_VDD_AO.pp
setvar enable_eiv_decap_opt 0
setvar enable_threadpool_iv true
setvar dc_state_file_processing_mode 1
setvar enable_distributed_rlrp false
setvar enable_distributed_rlrp_pin_db false
setvar disable_rlrp_parallel_ron false
setvar rlrp_enable_physically_connected_pins true
setvar enable_distributed_rlrp_pginst_path false
setvar enable_rlrp_effective_ron false
setvar enable_reff_nga_flow true
setvar feol_scale_factor 1
setvar em_rule_select_with_area true
setvar em_optimistic_rule_selection true
setvar em_part_segment_check_donut true
setvar rlrp_detail_report false
setvar reff_threshold -1.797693e+308
setvar reff_flow true
setvar reff_no_rail_flow true
setvar eiv_generate_domain_gif false
setvar use_cell_id true
setvar use_new_eiv true
setvar eiv_report_old false
setvar eiv_print_time false
setvar eiv_print_net_name false
setvar eiv_histogram_user_specify false
setvar eiv_histogram_min 0.000000
setvar eiv_histogram_max 0.000000
setvar eiv_report_auto true
setvar eiv_report_net false
setvar report_voltage_drop false
setvar eiv_threshold -1000000000.000000
setvar ignore_incomplete_net false
setvar ignore_zero_vsrc_net false
power_pin VDD_AO file=/home/idec/voltus_labs/res_analysis/../design/super_filter_VDD_AO.pp
power_pin VSS file=/home/idec/voltus_labs/res_analysis/../design/super_filter_VSS.pp
setvar gif_resolution_option low
setvar gif_zoom_topcell_diearea false
setvar gif_voltage_drop false
setvar enable_procinfo_more false
setvar enable_procinfo_indent false
setvar debug_ibb false
setvar debug_minst false
setvar debug_mpin false
setvar max_cpu 3


setvar analysis_output_directory Reff_domain/PD_AO_125C_reff_1//VDD_AO

setvar temperature 125
setvar env_temperature 25
nga_process_net_results VDD_AO 0.9 avg 0.895 dreff  
