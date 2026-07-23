simSetSimulator "-vcssv" -exec \
           "/home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab2/simv" \
           -args
debImport "-dbdir" \
          "/home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab2/simv.daidir"
debLoadSimResult \
           /home/idec/0_SVTB_Jul22_2026/ces_svtb_2019.06/labs/lab2/novas.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "510" "153" "900" "700"
verdiSetActWin -win $_nWave2
verdiWindowResize -win $_Verdi_1 "510" "153" "900" "700"
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvSelectGroup -win $_nWave2 {G1}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
verdiSetActWin -win $_nWave2
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 1)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvGetSignalClose -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvGetSignalOpen -win $_nWave2
wvGetSignalSetScope -win $_nWave2 "/router_test_top"
wvGetSignalSetScope -win $_nWave2 "/router_test_topf"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io"
wvGetSignalSetScope -win $_nWave2 "/router_test_top/top_io/cb"
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G2" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvAddSignal -win $_nWave2 -clear
wvAddSignal -win $_nWave2 -group {"G1" \
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
}
wvAddSignal -win $_nWave2 -group {"G3" \
}
wvSelectSignal -win $_nWave2 {( "G2" 1 2 3 4 5 6 7 8 )} 
wvSetPosition -win $_nWave2 {("G2" 8)}
wvGetSignalClose -win $_nWave2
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
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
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
{/router_test_top/SystemClock} \
}
wvAddSignal -win $_nWave2 -group {"G2" \
{/router_test_top/top_io/cb/busy_n\[15:0\]} \
{/router_test_top/top_io/cb/din\[15:0\]} \
{/router_test_top/top_io/cb/dout\[15:0\]} \
{/router_test_top/top_io/cb/frame_n\[15:0\]} \
{/router_test_top/top_io/cb/frameo_n\[15:0\]} \
{/router_test_top/top_io/cb/reset_n} \
{/router_test_top/top_io/cb/valid_n\[15:0\]} \
{/router_test_top/top_io/cb/valido_n\[15:0\]} \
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
wvSelectSignal -win $_nWave2 {( "G2" 1 )} 
wvSetPosition -win $_nWave2 {("G2" 1)}
wvExpandBus -win $_nWave2
wvSetPosition -win $_nWave2 {("G3" 8)}
wvSelectSignal -win $_nWave2 {( "G2" 14 )} 
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSelectSignal -win $_nWave2 {( "G2" 2 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 )} \
           
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSelectSignal -win $_nWave2 {( "G2" 2 )} 
wvSetPosition -win $_nWave2 {("G2" 2)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 15 )} 
wvSetPosition -win $_nWave2 {("G2" 14)}
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSelectSignal -win $_nWave2 {( "G2" 3 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSelectSignal -win $_nWave2 {( "G2" 3 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 )} 
wvSelectSignal -win $_nWave2 {( "G2" 3 )} 
wvSetPosition -win $_nWave2 {("G2" 3)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 12 )} 
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSelectSignal -win $_nWave2 {( "G2" 4 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSelectSignal -win $_nWave2 {( "G2" 4 )} 
wvSetPosition -win $_nWave2 {("G2" 4)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 17 )} 
wvSetPosition -win $_nWave2 {("G2" 16)}
wvSetPosition -win $_nWave2 {("G2" 15)}
wvSetPosition -win $_nWave2 {("G2" 14)}
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSelectSignal -win $_nWave2 {( "G2" 4 5 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSelectSignal -win $_nWave2 {( "G2" 5 )} 
wvSetPosition -win $_nWave2 {("G2" 5)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 14 )} 
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSelectSignal -win $_nWave2 {( "G2" 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 20 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           )} 
wvSelectSignal -win $_nWave2 {( "G2" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           21 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 5)}
wvSelectSignal -win $_nWave2 {( "G2" 6 )} 
wvSelectSignal -win $_nWave2 {( "G2" 7 )} 
wvSetPosition -win $_nWave2 {("G2" 7)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 20 )} 
wvSetPosition -win $_nWave2 {("G2" 19)}
wvSetPosition -win $_nWave2 {("G2" 18)}
wvSetPosition -win $_nWave2 {("G2" 15)}
wvSetPosition -win $_nWave2 {("G2" 14)}
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 6)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 6)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSelectSignal -win $_nWave2 {( "G2" 8 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 19 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 20 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 19 20 )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           )} 
wvSelectSignal -win $_nWave2 {( "G2" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           23 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSelectSignal -win $_nWave2 {( "G2" 8 )} 
wvSetPosition -win $_nWave2 {("G2" 8)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "G2" 18 )} 
wvSetPosition -win $_nWave2 {("G2" 16)}
wvSetPosition -win $_nWave2 {("G2" 15)}
wvSetPosition -win $_nWave2 {("G2" 14)}
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSelectSignal -win $_nWave2 {( "G2" 17 )} 
wvSetPosition -win $_nWave2 {("G2" 16)}
wvSetPosition -win $_nWave2 {("G2" 14)}
wvSetPosition -win $_nWave2 {("G2" 13)}
wvSetPosition -win $_nWave2 {("G2" 12)}
wvSetPosition -win $_nWave2 {("G2" 11)}
wvSetPosition -win $_nWave2 {("G2" 10)}
wvSetPosition -win $_nWave2 {("G2" 9)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSetPosition -win $_nWave2 {("G2" 7)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 7)}
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSelectSignal -win $_nWave2 {( "G2" 9 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 19 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 19 20 )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 19 20 21 )} \
           
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           )} 
wvSelectSignal -win $_nWave2 {( "G2" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           23 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 8)}
wvSelectSignal -win $_nWave2 {( "G3" 1 )} 
wvSetPosition -win $_nWave2 {("G3" 1)}
wvExpandBus -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
wvRenameGroup -win $_nWave2 {G2} {Clocking block}
wvSelectGroup -win $_nWave2 {G3}
wvSetPosition -win $_nWave2 {("G3" 0)}
wvSelectGroup -win $_nWave2 {G3}
wvRenameGroup -win $_nWave2 {G3} {DUT}
wvSelectSignal -win $_nWave2 {( "DUT" 2 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 1 )} 
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvCollapseBus -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSelectSignal -win $_nWave2 {( "DUT" 1 )} 
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 14 )} 
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 12)}
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSelectSignal -win $_nWave2 {( "DUT" 2 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSelectSignal -win $_nWave2 {( "DUT" 2 )} 
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 15 )} 
wvSetPosition -win $_nWave2 {("DUT" 14)}
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvSetPosition -win $_nWave2 {("Clocking block" 8)}
wvSetPosition -win $_nWave2 {("DUT" 0)}
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 1)}
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvSelectSignal -win $_nWave2 {( "DUT" 3 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvSelectSignal -win $_nWave2 {( "DUT" 3 )} 
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 12 )} 
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 2)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSelectSignal -win $_nWave2 {( "DUT" 4 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 \
           )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSelectSignal -win $_nWave2 {( "DUT" 4 )} 
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 17 )} 
wvSetPosition -win $_nWave2 {("DUT" 16)}
wvSetPosition -win $_nWave2 {("DUT" 15)}
wvSetPosition -win $_nWave2 {("DUT" 14)}
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 12)}
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 9)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 3)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSelectSignal -win $_nWave2 {( "DUT" 5 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 16 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 \
           )} 
wvSelectSignal -win $_nWave2 {( "DUT" 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 \
           20 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSelectSignal -win $_nWave2 {( "DUT" 5 )} 
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvExpandBus -win $_nWave2
wvScrollDown -win $_nWave2 3
wvSelectSignal -win $_nWave2 {( "DUT" 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 14 )} 
wvSetPosition -win $_nWave2 {("DUT" 15)}
wvSetPosition -win $_nWave2 {("DUT" 14)}
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 12)}
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 9)}
wvScrollDown -win $_nWave2 1
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 4)}
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSelectSignal -win $_nWave2 {( "DUT" 6 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 18 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 19 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 18 19 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           )} 
wvSelectSignal -win $_nWave2 {( "DUT" 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 \
           21 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 5)}
wvSelectSignal -win $_nWave2 {( "DUT" 7 )} 
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvExpandBus -win $_nWave2
wvScrollDown -win $_nWave2 2
wvSelectSignal -win $_nWave2 {( "DUT" 20 )} 
wvSetPosition -win $_nWave2 {("DUT" 19)}
wvSetPosition -win $_nWave2 {("DUT" 17)}
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 9)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 6)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSelectSignal -win $_nWave2 {( "DUT" 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 19 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 19 20 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 \
           )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 \
           22 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 9 10 11 12 13 14 15 16 17 18 19 20 21 \
           22 23 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSelectSignal -win $_nWave2 {( "DUT" 8 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 8 )} 
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvExpandBus -win $_nWave2
wvSelectSignal -win $_nWave2 {( "DUT" 17 )} 
wvSetPosition -win $_nWave2 {("DUT" 16)}
wvSetPosition -win $_nWave2 {("DUT" 14)}
wvSetPosition -win $_nWave2 {("DUT" 13)}
wvSetPosition -win $_nWave2 {("DUT" 12)}
wvSetPosition -win $_nWave2 {("DUT" 11)}
wvSetPosition -win $_nWave2 {("DUT" 10)}
wvSetPosition -win $_nWave2 {("DUT" 9)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSelectSignal -win $_nWave2 {( "DUT" 9 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 19 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 21 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 20 21 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 19 20 21 )} \
           
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           23 )} 
wvSelectSignal -win $_nWave2 {( "DUT" 9 10 11 12 13 14 15 16 17 18 19 20 21 22 \
           23 24 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvScrollDown -win $_nWave2 0
wvSelectSignal -win $_nWave2 {( "Clocking block" 7 )} 
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSelectSignal -win $_nWave2 {( "Clocking block" 6 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G4" 0)}
wvSetPosition -win $_nWave2 {("DUT" 8)}
wvSelectSignal -win $_nWave2 {( "DUT" 6 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G4" 0)}
wvSetPosition -win $_nWave2 {("DUT" 7)}
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetCursor -win $_nWave2 16622.290198 -snap {("G1" 1)}
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSetCursor -win $_nWave2 25253.094724 -snap {("DUT" 3)}
wvSetCursor -win $_nWave2 25253.094724 -snap {("G1" 1)}
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
verdiSetActWin -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchPrev -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvSearchNext -win $_nWave2
wvGoToGroup -win $_nWave2 "Clocking block"
wvGoToGroup -win $_nWave2 "DUT"
wvGoToGroup -win $_nWave2 "G4"
wvGoToGroup -win $_nWave2 "DUT"
wvGoToGroup -win $_nWave2 "Clocking block"
wvGoToGroup -win $_nWave2 "G1"
wvGoToGroup -win $_nWave2 "Clocking block"
wvGoToGroup -win $_nWave2 "DUT"
wvGoToGroup -win $_nWave2 "G4"
wvGoToGroup -win $_nWave2 "DUT"
wvGoToGroup -win $_nWave2 "Clocking block"
verdiWindowResize -win $_Verdi_1 "617" "162" "900" "700"
