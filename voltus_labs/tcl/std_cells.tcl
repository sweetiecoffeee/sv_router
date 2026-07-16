#-----------------------------------------------------------------------
# scripts to generating power-grid library 
#-----------------------------------------------------------------------

#-----------------------------------------------------------------------
# Load LEF files
#-----------------------------------------------------------------------
read_lib \
    -lef \
        ../data/lef/gsclib090_tech.lef \
	../data/lef/buf_ao.lef \
	../data/lef/decap.lef \
        ../data/lef/gsclib090_macro.lef \
        ../data/lef/pso_header.lef  \
        ../data/lef/pso_ring.lef \
        ../data/lef/pll.lef

#-----------------------------------------------------------------------
# Standard cells pgv generation
#-----------------------------------------------------------------------
set_pg_library_mode \
    -ground_pins                VSS \
    -power_pins                 {VDD 0.9 TVDD 0.9} \
    -decap_cells                {DECAP8 DECAP64 DECAP4 DECAP32 DECAP2 DECAP16 DECAP1} \
    -filler_cells               { FILL8  FILL64  FILL4  FILL32  FILL2  FILL16  FILL1} \
    -celltype                   stdcells \
    -cell_decap_file            ../data/voltus/decap.cmd \
    -cell_list_file 		../data/voltus/cell.list \
    -spice_subckts { \
        ../data/netlists/gsclib090.sp \
        ../data/netlists/pso_header.spi \
        ../data/netlists/pso_ring.spi \
    } \
    -lef_layermap               ../data/voltus/lefdef.layermap \
    -current_distribution       propagation \
    -spice_models               ../data/netlists/spectre_load.sp \
    -extraction_tech_file       ../data/qrc/gpdk090_9l.tch \
    -powergate_parameters { \
        {RING_SWITCH   TVDD VDD} \
        {HEADER_SWITCH TVDD VDD} \
    }

generate_pg_library \
    -output                     stdcells_pgv
