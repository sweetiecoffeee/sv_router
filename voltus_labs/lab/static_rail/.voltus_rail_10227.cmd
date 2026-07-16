# Voltus_rail Command File

#Result directory
setvar output_directory_name ./static_rail

#Distributed processing setting
setvar max_cpu 6
setvar nga_enabled true
nga_dp_hosts max_cpu=6 mode=local time_out=3600

#Layout Files
layout_file /home/idec/voltus_labs/lab/../design/super_filter.def.gz 

#Cell Library
cell_library ../pgv_gen/techonly_pgv/techonly.cl
cell_library ../pgv_gen/stdcells_pgv/stdcells.cl
cell_library ../pgv_gen/macro_pgv/macros_pll.cl
setvar tesla_accuracy_mode hd
use_cell_view type standard fast
use_cell_view type macro fast_accurate
use_cell_view type io fast_accurate
setvar power_up_fast_mode true
setvar report_msmv_format true
setvar compress_powergrid_database false
setvar hierarchy_char /
setvar use_cell_id true
nga_setvar nga_enable_new_transient_analysis true
setvar enable_smx true
setvar extract_oci_flow true
setvar ignore_shorts false
setvar enable_manufacturing_effects false
setvar cluster_via_size 4
setvar cluster_via1_ports true
setvar ignore_fillers true
setvar ignore_decaps true
setvar vsrc_search_distance 50
setvar report_via_current_direction false
setvar temperature 125
setvar gif_resolution_option low
setvar gif_zoom_topcell_diearea false
setvar keep_log false
setvar enable_report_db true
setvar eiv_report_auto true
nga_setvar nga_current_redistribution true
setvar mge_load_static_pti false
net_voltage VDD_external 0.9 0.81
power_pin_supply_tolerance 0.63 1.17 net=VDD_external
net_voltage VSS 0 0.09
power_pin_supply_tolerance 0 0.3 net=VSS
net_voltage VDD_ring 0.9 0.81
power_pin_supply_tolerance 0.63 1.17 net=VDD_ring
net_voltage VDD_AO 0.9 0.81
power_pin_supply_tolerance 0.63 1.17 net=VDD_AO
net_voltage VDD_column 0.9 0.81
power_pin_supply_tolerance 0.63 1.17 net=VDD_column
power_domain PD_external pwrnet="VDD_external" gndnet="VSS"
power_domain PD_ring pwrnet="VDD_AO" gndnet="VSS"
power_domain PD_column pwrnet="VDD_AO" gndnet="VSS"
power_domain PD_AO pwrnet="VDD_AO" gndnet="VSS"
power_domain ALL pwrnet="VDD_external VDD_AO" gndnet="VSS"
current_data_file scale=1 static_power/static_VDD_AO.ptiavg
current_data_file scale=1 static_power/static_VDD_column.ptiavg
current_data_file scale=1 static_power/static_VDD_external.ptiavg
current_data_file scale=1 static_power/static_VDD_ring.ptiavg
current_data_file scale=1 static_power/static_VSS.ptiavg
power_pin VSS file=/home/idec/voltus_labs/lab/../design/super_filter_VSS.pp
power_pin VDD_external file=/home/idec/voltus_labs/lab/../design/super_filter_VDD_external.pp
power_pin VDD_AO file=/home/idec/voltus_labs/lab/../design/super_filter_VDD_AO.pp
analyze ALL 0.9 avg 0.10 ir tc rc iv rv vc pv pi reff
