setvar log_file ./work/voltus_extractor.log
setvar output_cache_directory_name /tmp/ssv_tmpdir_20128_NPCW0n/zx_tmp_train15_20844
setvar library_name ./work/lib_merged
setvar output_directory_name ./work
setvar output_file_name TopLevelPGDB
setvar output_multi_pgdb true
setvar max_error_messages 100
setvar max_resistor_length 800
setvar hierarchy_char /
layout_file /home/idec/voltus_labs/lab/../design/super_filter.def.gz
setvar exec_token "/home/idec/voltus_labs/lab/../design/super_filter.def.gz"
cell ignore file ./work/all.ignore
setvar enable_signal_via_overhang false
setvar zx_multinet_extraction true
setvar extraction_mode early
setvar enable_zx_report_shorts true
extraction_type all none
setvar output_wlt drawn
setvar use_hpt_leqnets_info true
label port VSSvsrc1 3.3900 375.3500 Metal5
setvar output_wlt drawn
setvar use_hpt_leqnets_info true
label port vsrc3 8.3900 370.3500 Metal5
setvar output_wlt drawn
setvar use_hpt_leqnets_info true
label port VDD_externalvsrc1 5.8900 372.8500 Metal5
hierarchical_path_tracer pgnet_table ./work/all.pgnets
setvar output_def false
setvar cluster_via_size 25
setvar cluster_via1_maximum true
setvar def_merge_supply_shorts false
setvar promote_ports true
setvar max_cpu 6
setvar density_check_method database
setvar sfedb_path ./work/SFEDB
setvar enable_binary_inst_pgdb true
setvar keep_log_file false
extraction_type pattern {VDD_AO} decoupled_rc 
hierarchical_path_tracer netinst_table ./work/VDD_AO.netinst
hierarchical_path_tracer cell_table ./work/VDD_AO.cellinst
extraction_type pattern {VDD_column} decoupled_rc 
hierarchical_path_tracer netinst_table ./work/VDD_column.netinst
hierarchical_path_tracer cell_table ./work/VDD_column.cellinst
extraction_type pattern {VDD_ring} decoupled_rc 
hierarchical_path_tracer netinst_table ./work/VDD_ring.netinst
hierarchical_path_tracer cell_table ./work/VDD_ring.cellinst
extraction_type pattern {VSS} decoupled_rc 
hierarchical_path_tracer netinst_table ./work/VSS.netinst
hierarchical_path_tracer cell_table ./work/VSS.cellinst
extraction_type pattern {VDD_external} decoupled_rc 
hierarchical_path_tracer netinst_table ./work/VDD_external.netinst
hierarchical_path_tracer cell_table ./work/VDD_external.cellinst
