#-----------------------------------------------------------------------
# Scripts to generate techonly library
#-----------------------------------------------------------------------
read_lib \
    -lef \
        ../data/lef/gsclib090_tech.lef \
        ../data/lef/gsclib090_macro.lef \
        ../data/lef/pso_header.lef  \
        ../data/lef/pso_ring.lef \
        ../data/lef/pll.lef \
        ../data/lef/buf_ao.lef \
        ../data/lef/decap.lef


set_pg_library_mode \
    -celltype                   techonly \
    -ground_pins                VSS \
    -power_pins                 {VDD 0.9 VDDG 0.9 TVDD 0.9} \
    -decap_cells                {DECAP8 DECAP64 DECAP4 DECAP32 DECAP2 DECAP16 DECAP1} \
    -filler_cells               { FILL8  FILL64  FILL4  FILL32  FILL2  FILL16  FILL1} \
    -default_area_cap           0.01 \
    -cell_decap_file            ../data/voltus/decap.cmd \
    -extraction_tech_file       ../data/qrc/gpdk090_9l.tch \
    -lef_layermap               ../data/voltus/lefdef.layermap \
    -powergate_parameters { \
        {RING_SWITCH   TVDD VDD 750 0.5 4.0e-8} \
        {HEADER_SWITCH TVDD VDD 750 0.5 4.0e-8} \
    }

generate_pg_library \
    -output                     techonly_pgv
