' CST Studio Suite 2026 CONTROL MACRO (.mcr)
' Rounded tapered monopole + feed-connected serpentine low-band branch
' Run ONCE in a FRESH CST high-frequency project, not as an .mcs structure macro.
' Native AddToHistory commands; parameter sweeps must not replay Sub Main.
' Geometry is exploratory, not simulated or verified as an optimum.
' Keeps the tested rounded monopole and adds a feed-side-connected U-folded trace.
Option Explicit
Sub Main()
    Dim s As String
    ' Dimensions in mm; all physical radiator parts stay within 140 x 85.
    StoreParameter "board_L", "140"
    StoreParameter "board_W", "85"
    StoreParameter "hs", "0.8"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3"
    StoreParameter "loss_tan", "0.002"
    StoreParameter "disc_x", "62"
    StoreParameter "rad_R", "32"
    StoreParameter "tail_half_w", "33"
    StoreParameter "tail_end", "136"
    StoreParameter "feed_w", "1.2"
    StoreParameter "taper_start", "22"
    StoreParameter "taper_end", "35"
    StoreParameter "taper_w", "20"
    StoreParameter "ground_center_x", "22"
    StoreParameter "ground_edge_x", "25"
    StoreParameter "ground_bevel_y", "18"
    ' Feed-side-connected low-band branch, all inside 140 x 85 mm.
    ' The short return rail is OPEN at return_tip_x.
    ' Sweep return_tip_x: 60, 75, 90, 105 mm (smaller = longer current path).
    StoreParameter "return_tip_x", "85"
    StoreParameter "low_anchor_x", "42"
    StoreParameter "low_turn_x", "131"
    StoreParameter "low_upper_y", "81"
    StoreParameter "low_lower_y", "77.8"
    StoreParameter "low_trace_w", "1.5"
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

    ' LOW-BAND CURRENT PATH: attached near the feed-to-radiator transition,
    ' rather than at the far right of the main wide_tail.
    ' Main patch upper edge is 75.5 mm, lower return starts at 77.8 mm,
    ' so it stays separated from the patch. Top rail ends at 82.5 < 85.
    ' Each solid joins antenna:rounded_head using native History List commands.
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_feed_anchor""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""low_anchor_x-low_trace_w/2"", ""low_anchor_x+low_trace_w/2""" & vbLf
    s = s & ".Yrange ""57"", ""low_upper_y+low_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_feed_anchor", s
    AddToHistory "join low_feed_anchor to radiator", "Solid.Add ""antenna:rounded_head"", ""antenna:low_feed_anchor"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_upper_rail""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""low_anchor_x"", ""low_turn_x+low_trace_w/2""" & vbLf
    s = s & ".Yrange ""low_upper_y"", ""low_upper_y+low_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_upper_rail", s
    AddToHistory "join low_upper_rail to radiator", "Solid.Add ""antenna:rounded_head"", ""antenna:low_upper_rail"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_far_turn""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""low_turn_x-low_trace_w/2"", ""low_turn_x+low_trace_w/2""" & vbLf
    s = s & ".Yrange ""low_lower_y"", ""low_upper_y+low_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_far_turn", s
    AddToHistory "join low_far_turn to radiator", "Solid.Add ""antenna:rounded_head"", ""antenna:low_far_turn"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""low_return_rail""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""return_tip_x"", ""low_turn_x""" & vbLf
    s = s & ".Yrange ""low_lower_y"", ""low_lower_y+low_trace_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: antenna:low_return_rail", s
    AddToHistory "join low_return_rail to radiator", "Solid.Add ""antenna:rounded_head"", ""antenna:low_return_rail"""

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

    AddToHistory "define simulation frequency range", "Solver.FrequencyRange ""0.45"", ""1.10"""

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
    s = s & "Mesh.SetCreator ""High Frequency""" & vbLf
    s = s & "With Solver" & vbLf
    s = s & ".Method ""Hexahedral""" & vbLf
    s = s & ".StimulationPort ""All""" & vbLf
    s = s & ".StimulationMode ""All""" & vbLf
    s = s & ".SteadyStateLimit ""-45""" & vbLf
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

    MsgBox "Feed-connected low-band branch built. Check copper clearance and Parametric Update (return_tip_x 60..105). Run baseline and compare S11, efficiency and realized gain."
End Sub

' Native-control macro: never run this Main as a structure rebuild (.mcs).
' Geometry target: 140 x 85 mm, eps_r 3, 50-ohm discrete port.
' Start with return_tip_x = 85 mm, then sweep 60, 75, 90, 105.
' CAUTION: This is a geometry hypothesis, NOT a simulated 500 MHz match.
