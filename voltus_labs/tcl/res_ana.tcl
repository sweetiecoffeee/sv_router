#-----------------------------------------------------------------------
# scripts to run resistance analysis
#-----------------------------------------------------------------------
## load design
#-----------------------------------------------------------------------
source ../tcl/load_design.tcl

#-----------------------------------------------------------------------
# Static Rail Analysis
#-----------------------------------------------------------------------
set_rail_analysis_mode \
    -method				static \
    -accuracy                  		xd \
    -analysis_view			AV_wc_on \
    -power_grid_library\
    		{ \
        	../pgv_gen/techonly_pgv/techonly.cl \
	        ../pgv_gen/stdcells_pgv/stdcells.cl \
	 	../pgv_gen/macro_pgv/macros_pll.cl  } \
    -verbosity 				true \
    -temperature 			125


#set up domain
#set_pg_nets \
	-net 				VDD_external \
	-voltage 			0.9 \
	-threshold 			0.895

set_pg_nets \
	-net 				VDD_AO \
	-voltage 		  	0.9 \
	-threshold 		  	0.895

set_pg_nets \
	-net 			  	VSS \
	-voltage   			0 \
	-threshold   			0.05

set_rail_analysis_domain \
	-name 	  			PD_AO \
	-pwrnets   			{VDD_AO} \
	-gndnets   			VSS

#set up power pad location
set_power_pads \
	-reset

set_power_pads \
	-net 	  			VSS \
	-format   			xy \
	-file 	  			../design/super_filter_VSS.pp

set_power_pads \
	-net 	  			VDD_AO \
	-format   			xy \
	-file 	  			../design/super_filter_VDD_AO.pp

analyze_resistance \
	-domain   			PD_AO \
	-output_dir     		Reff_domain

## Load effective resistance report file and plot
#read_power_rail_results \
	-effective_resistance_file	Reff_domain/ALL_25C_reff_1/VSS/REFF/effr.rpt

#report_power_rail_results \
	-plot				effr


# set up net based
set_pg_nets \
	-net 				VSS \
	-voltage 			0 \
	-threshold 			0.01

#Node based effective resistance analysis
analyze_resistance \
	-net 				VSS \
	-output_dir 			Reff_VSS_node \
	-node_list 			{{ 283.524 1.3695 Metal4 n1 } { 342.544 48.5275 Metal1 n2 }} 

#Node pair based effective resistance analysis
analyze_resistance \
	-net 				VSS \
	-output_dir 			Reff_VSS_n_to_n \
	-node_pair_list 		{{ 342.544 48.5275 Metal1 113.552 1.9165 Metal4 }}
