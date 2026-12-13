' CST 2026 CONTROL MACRO (.mcr) - exploratory dual-branch monopole, 150 x 100 mm
' Run once in a fresh high-frequency project. Target lower resonance near 650 MHz.
' No matching elements: export new complex S11 before circuit synthesis.
Option Explicit
Sub Main()
    Dim s As String
    ' Dimensions in mm; all physical radiator parts stay within 150 x 100.
    StoreParameter "board_L", "150"
    StoreParameter "board_W", "100"
    StoreParameter "hs", "0.8"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3"
    StoreParameter "loss_tan", "0.002"
    StoreParameter "disc_x", "62"
    StoreParameter "rad_R", "32"
    StoreParameter "tail_half_w", "33"
    StoreParameter "tail_end", "145"
    StoreParameter "feed_w", "1.2"
    StoreParameter "taper_start", "22"
    StoreParameter "taper_end", "35"
    StoreParameter "taper_w", "20"
    StoreParameter "ground_center_x", "22"
    StoreParameter "ground_edge_x", "25"
    StoreParameter "ground_bevel_y", "18"
    ' Folded current-path experiment: keep within 150 x 100 mm.
    ' Keep original upper fold fixed for initial low-band sweep.
    StoreParameter "fold_tip_x", "20"
    StoreParameter "fold_drop_y", "board_W/2+2.5"
    StoreParameter "fold_rail_y", "board_W/2+36.5"
    StoreParameter "fold_trace_w", "2.5"
    StoreParameter "fold_anchor_x", "135"
    StoreParameter "low_attach_x", "26"
    StoreParameter "low_tip_x", "82"
    StoreParameter "low_w", "4"
    StoreParameter "low_edge_y", "5"
    ' Store editable dimension parameters ONCE, outside any History step.

    s = ""
    s = s & "With Units" & vbLf
    s = s & ".Geometry ""mm""" & vbLf
    s = s & ".Frequency ""ghz""" & vbLf
    s = s & ".Time ""ns""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define units", s

    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""Copper (pure)""" & vbLf
    s = s & ".Type ""Lossy metal""" & vbLf
    s = s & ".Mu ""1.0""" & vbLf
    s = s & ".Sigma ""5.96e7""" & vbLf
    s = s & ".Colour ""1.0"", ""0.6"", ""0.0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define material: Copper (pure)", s

    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""FR4_custom_eps3""" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".Epsilon ""eps_r""" & vbLf
    s = s & ".TanD ""loss_tan""" & vbLf
    s = s & ".TanDFreq ""1.0""" & vbLf
    s = s & ".Colour ""0.2"", ""0.6"", ""0.2""" & vbLf
    s = s & ".Transparency ""50""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define material: FR4 (custom eps=3)", s

    AddToHistory "new component antenna", "Component.New ""antenna"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""substrate""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""FR4_custom_eps3""" & vbLf
    s = s & ".Xrange ""0"", ""board_L""" & vbLf
    s = s & ".Yrange ""0"", ""board_W""" & vbLf
    s = s & ".Zrange ""0"", ""hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:substrate", s

    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""rounded_head""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""rad_R""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""z""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Xcenter ""disc_x""" & vbLf
    s = s & ".Ycenter ""board_W/2""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define cylinder: antenna:rounded_head", s

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""wide_tail""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""disc_x"", ""tail_end""" & vbLf
    s = s & ".Yrange ""board_W/2-tail_half_w"", ""board_W/2+tail_half_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:wide_tail", s

    AddToHistory "union rounded head + tail", "Solid.Add ""antenna:rounded_head"", ""antenna:wide_tail"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""taper_feed""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0.0""" & vbLf
    s = s & ".Taper ""0.0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""0"", ""board_W/2-feed_w/2""" & vbLf
    s = s & ".LineTo ""taper_start"", ""board_W/2-feed_w/2""" & vbLf
    s = s & ".LineTo ""taper_end"", ""board_W/2-taper_w/2""" & vbLf
    s = s & ".LineTo ""taper_end"", ""board_W/2+taper_w/2""" & vbLf
    s = s & ".LineTo ""taper_start"", ""board_W/2+feed_w/2""" & vbLf
    s = s & ".LineTo ""0"", ""board_W/2+feed_w/2""" & vbLf
    s = s & ".LineTo ""0"", ""board_W/2-feed_w/2""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define extrude: antenna:taper_feed", s

    AddToHistory "union radiator + tapered feed", "Solid.Add ""antenna:rounded_head"", ""antenna:taper_feed"""

    ' FOLDED LOW-BAND BRANCH: three overlapping copper bricks, electrically
    ' connected to the existing radiator at the right-hand tail.
    ' Horizontal rail runs just above the top of the wide_tail.
    ' The descending open-end leg ends near the left of the rounded head.
    ' All parameter references remain in native history commands.
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""fold_anchor""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""fold_anchor_x-1.5"", ""fold_anchor_x+1.5""" & vbLf
    s = s & ".Yrange ""board_W/2+31.5"", ""fold_rail_y+fold_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define brick: antenna:fold_anchor", s
    AddToHistory "connect folded branch at tail", "Solid.Add ""antenna:rounded_head"", ""antenna:fold_anchor"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""fold_rail""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""fold_tip_x"", ""fold_anchor_x""" & vbLf
    s = s & ".Yrange ""fold_rail_y"", ""fold_rail_y+fold_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define brick: antenna:fold_rail", s
    AddToHistory "join folded branch rail", "Solid.Add ""antenna:rounded_head"", ""antenna:fold_rail"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""fold_end_leg""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""fold_tip_x"", ""fold_tip_x+fold_trace_w""" & vbLf
    s = s & ".Yrange ""fold_drop_y"", ""fold_rail_y+fold_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define brick: antenna:fold_end_leg", s
    AddToHistory "join folded open-end leg", "Solid.Add ""antenna:rounded_head"", ""antenna:fold_end_leg"""

    ' Additional feed-connected open-ended branch, on opposite side of original fold.
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_branch_arm""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""low_attach_x-low_w/2"", ""low_attach_x+low_w/2""" & vbLf
    s = s & ".Yrange ""low_edge_y"", ""board_W/2""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_branch_arm", s
    AddToHistory "join low_branch_arm", "Solid.Add ""antenna:rounded_head"", ""antenna:low_branch_arm"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_branch_rail""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""low_attach_x-low_w/2"", ""low_tip_x""" & vbLf
    s = s & ".Yrange ""low_edge_y"", ""low_edge_y+low_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_branch_rail", s
    AddToHistory "join low_branch_rail", "Solid.Add ""antenna:rounded_head"", ""antenna:low_branch_rail"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""partial_ground""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0.0""" & vbLf
    s = s & ".Taper ""0.0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""-tc""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""0"", ""0""" & vbLf
    s = s & ".LineTo ""ground_edge_x"", ""0""" & vbLf
    s = s & ".LineTo ""ground_center_x"", ""ground_bevel_y""" & vbLf
    s = s & ".LineTo ""ground_center_x"", ""board_W-ground_bevel_y""" & vbLf
    s = s & ".LineTo ""ground_edge_x"", ""board_W""" & vbLf
    s = s & ".LineTo ""0"", ""board_W""" & vbLf
    s = s & ".LineTo ""0"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define extrude: antenna:partial_ground", s

    s = ""
    s = s & "With Background" & vbLf
    s = s & ".ResetBackground" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".XminSpace ""90.0""" & vbLf
    s = s & ".XmaxSpace ""90.0""" & vbLf
    s = s & ".YminSpace ""90.0""" & vbLf
    s = s & ".YmaxSpace ""90.0""" & vbLf
    s = s & ".ZminSpace ""90.0""" & vbLf
    s = s & ".ZmaxSpace ""90.0""" & vbLf
    s = s & ".ApplyInAllDirections ""False""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define background", s

    s = ""
    s = s & "With Boundary" & vbLf
    s = s & ".Xmin ""expanded open""" & vbLf
    s = s & ".Xmax ""expanded open""" & vbLf
    s = s & ".Ymin ""expanded open""" & vbLf
    s = s & ".Ymax ""expanded open""" & vbLf
    s = s & ".Zmin ""expanded open""" & vbLf
    s = s & ".Zmax ""expanded open""" & vbLf
    s = s & ".Xsymmetry ""none""" & vbLf
    s = s & ".Ysymmetry ""none""" & vbLf
    s = s & ".Zsymmetry ""none""" & vbLf
    s = s & ".ApplyInAllDirections ""False""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define boundaries", s

    s = ""
    s = s & "With DiscretePort" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".PortNumber ""1""" & vbLf
    s = s & ".Type ""SParameter""" & vbLf
    s = s & ".Impedance ""50.0""" & vbLf
    s = s & ".Voltage ""1.0""" & vbLf
    s = s & ".Current ""1.0""" & vbLf
    s = s & ".Radius ""0.0""" & vbLf
    s = s & ".Monitor ""True""" & vbLf
    s = s & ".SetP1 ""False"", ""2.0"", ""board_W/2"", ""hs""" & vbLf
    s = s & ".SetP2 ""False"", ""2.0"", ""board_W/2"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define discrete port: 1", s

    AddToHistory "define simulation frequency range", "Solver.FrequencyRange ""0.40"", ""1.20"""

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.50)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.50""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.50 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.60)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.60""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.60 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.70)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.70""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.70 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.80)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.80""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.80 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.90)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.90""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.90 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.00)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.00""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 1.00 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.05)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.05""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 1.05 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.65)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.65""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.65 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.75)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.75""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "monitor: farfield at 0.75 GHz", s

    s = ""
    s = s & "Mesh.SetCreator ""High Frequency""" & vbLf
    s = s & "With Solver" & vbLf
    s = s & ".Method ""Hexahedral""" & vbLf
    s = s & ".StimulationPort ""All""" & vbLf
    s = s & ".StimulationMode ""All""" & vbLf
    s = s & ".SteadyStateLimit ""-60""" & vbLf
    s = s & ".MeshAdaption ""False""" & vbLf
    s = s & ".AutoNormImpedance ""False""" & vbLf
    s = s & ".NormingImpedance ""50""" & vbLf
    s = s & ".CalculateModesOnly ""False""" & vbLf
    s = s & ".SParaSymmetry ""False""" & vbLf
    s = s & ".StoreTDResultsInCache ""True""" & vbLf
    s = s & ".RunDiscretizerOnly ""False""" & vbLf
    s = s & ".FullDeembedding ""False""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "time domain solver, 50 ohm reference", s

    MsgBox "Dual-branch monopole built. Run baseline, then sweep low_tip_x = 70, 82, 94, 106 mm. Export complex S11 before matching."
End Sub
