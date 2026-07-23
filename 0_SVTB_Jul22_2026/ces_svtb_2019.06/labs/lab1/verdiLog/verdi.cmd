simSetSimulator "-vcssv" -exec \
           "/home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab1/simv" \
           -args
debImport "-dbdir" \
          "/home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab1/simv.daidir"
debLoadSimResult \
           /home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab1/novas.fsdb
wvCreateWindow
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "0" "27" "1920" "1016"
verdiWindowResize -win $_Verdi_1 "0" "27" "1920" "1016"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvSelectGroup -win $_nWave2 {G1}
verdiSetActWin -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io/cb"
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G1" 8)}
wvGetSignalClose -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io/cb"
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/dut"
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io/cb"
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G2" 1 )} 
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G2" 1 )} 
wvSetPosition -win $_nWave2 {("G2" 1)}
wvGetSignalClose -win $_nWave2
wvSetWindowTimeUnit -win $_nWave2 1.000000 ns
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 149.975550 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 149.990062 -snap {("G2" 1)}
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvSetMarker -win $_nWave2 150.000000
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 150.002645
wvSetCursor -win $_nWave2 150.002645
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 150.002531
wvSetCursor -win $_nWave2 150.004017
wvSetCursor -win $_nWave2 150.002779
wvSetCursor -win $_nWave2 150.002779
wvSetCursor -win $_nWave2 150.000116 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 150.007299 -snap {("G1" 4)}
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 374.606811 -snap {("G1" 6)}
wvSetCursor -win $_nWave2 374.606811 -snap {("G1" 6)}
srcActiveTrace "router_test_top.top_io.cb.reset_n" -TraceByDConWave -TraceTime \
           1500 -TraceValue 1 -win $_nTrace1
wvSetMarker -win $_nWave2 149.467492
wvSetMarker -win $_nWave2 152.594427
wvSetMarker -win $_nWave2 235.145511
wvSetCursor -win $_nWave2 308.941176 -snap {("G1" 2)}
wvSetCursor -win $_nWave2 294.557276 -snap {("G1" 3)}
wvSetCursor -win $_nWave2 177.609907 -snap {("G1" 2)}
wvZoomIn -win $_nWave2
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvScrollDown -win $_nWave2 0
wvSetCursor -win $_nWave2 345.665635 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 354.334365 -snap {("G3" 0)}
wvSetCursor -win $_nWave2 350.000000 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 353.095975 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 356.501548 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 394.272446 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 351.547988 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 349.071207 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 397.368421 -snap {("G2" 1)}
wvSetWindowTimeUnit -win $_nWave2 100.000000 ps
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvZoom -win $_nWave2 1495.452104 1510.157987
wvZoom -win $_nWave2 1499.831999 1500.077856
wvSetCursor -win $_nWave2 1499.999181 -snap {("G2" 1)}
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 1863.653251 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 3602.229102 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 3733.560372 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 4102.538700 -snap {("G1" 5)}
wvSelectGroup -win $_nWave2 {G3}
wvSetPosition -win $_nWave2 {("G3" 0)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io/cb"
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/dut"
wvSetPosition -win $_nWave2 {("G3" 8)}
wvSetPosition -win $_nWave2 {("G3" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/router_test_top/dut/busy_n\[15:0\]} \
{/router_test_top/dut/din\[15:0\]} \
{/router_test_top/dut/dout\[15:0\]} \
{/router_test_top/dut/frame_n\[15:0\]} \
{/router_test_top/dut/frameo_n\[15:0\]} \
{/router_test_top/dut/reset_n} \
{/router_test_top/dut/valid_n\[15:0\]} \
{/router_test_top/dut/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G3" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G3" 8)}
wvSetPosition -win $_nWave2 {("G3" 8)}
wvSetPosition -win $_nWave2 {("G3" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
{/router_test_top/dut/busy_n\[15:0\]} \
{/router_test_top/dut/din\[15:0\]} \
{/router_test_top/dut/dout\[15:0\]} \
{/router_test_top/dut/frame_n\[15:0\]} \
{/router_test_top/dut/frameo_n\[15:0\]} \
{/router_test_top/dut/reset_n} \
{/router_test_top/dut/valid_n\[15:0\]} \
{/router_test_top/dut/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G4" \
}
wvSelectSignal -win $_nWave2 {( "G3" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G3" 8)}
wvGetSignalClose -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 1509.287926 -snap {("G3" 6)}
wvSetCursor -win $_nWave2 1503.095975 -snap {("G2" 1)}
wvSetWindowTimeUnit -win $_nWave2 1.000000 ns
wvSetCursor -win $_nWave2 150.619195 -snap {("G3" 6)}
wvSetCursor -win $_nWave2 149.845201 -snap {("G2" 1)}
wvZoomAll -win $_nWave2
wvSelectGroup -win $_nWave2 {G1}
wvRenameGroup -win $_nWave2 {G1} {cb}
wvSelectGroup -win $_nWave2 {G3}
wvRenameGroup -win $_nWave2 {G3} {dut}
debExit
