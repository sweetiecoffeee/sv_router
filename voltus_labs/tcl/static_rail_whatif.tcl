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
    -results_directory          ./static_rail \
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

