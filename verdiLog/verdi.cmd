simSetSimulator "-vcssv" -exec "/home/st103/HW4/simv" -args
debImport "-dbdir" "/home/st103/HW4/simv.daidir"
debLoadSimResult /home/st103/HW4/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "top.mif" -win $_nTrace1
srcHBSelect "top.mif" -win $_nTrace1
srcSetScope "top.mif" -delim "." -win $_nTrace1
srcHBSelect "top.mif" -win $_nTrace1
srcHBSelect "top.mif.DUT" -win $_nTrace1
srcSetScope "top.mif.DUT" -delim "." -win $_nTrace1
srcHBSelect "top.mif.DUT" -win $_nTrace1
srcSignalViewSelect "top.mif.DUT.clk"
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "top.mif.DUT.data_out\[8:0\]"
srcSignalViewSelect "top.mif.DUT.address\[15:0\]" "top.mif.DUT.data_out\[8:0\]"
srcSignalViewSelect "top.mif.DUT.data_in\[7:0\]" "top.mif.DUT.address\[15:0\]" \
           "top.mif.DUT.data_out\[8:0\]"
srcSignalViewSelect "top.mif.DUT.read" "top.mif.DUT.data_in\[7:0\]" \
           "top.mif.DUT.address\[15:0\]" "top.mif.DUT.data_out\[8:0\]"
srcSignalViewSelect "top.mif.DUT.write" "top.mif.DUT.read" \
           "top.mif.DUT.data_in\[7:0\]" "top.mif.DUT.address\[15:0\]" \
           "top.mif.DUT.data_out\[8:0\]"
srcSignalViewSelect "top.mif.DUT.clk" "top.mif.DUT.write" "top.mif.DUT.read" \
           "top.mif.DUT.data_in\[7:0\]" "top.mif.DUT.address\[15:0\]" \
           "top.mif.DUT.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1 -clipboard
wvDrop -win $_nWave2
wvZoomAll -win $_nWave2
verdiSetActWin -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomAll -win $_nWave2
wvSetCursor -win $_nWave2 491.564488 -snap {("G2" 0)}
debExit
