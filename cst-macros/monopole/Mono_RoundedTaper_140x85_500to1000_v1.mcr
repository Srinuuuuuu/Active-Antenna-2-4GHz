' CST Studio Suite 2026 CONTROL MACRO (.mcr)
' Rounded tapered monopole 140 x 85 mm; 500 MHz - 1 GHz design study
' Run ONCE in a FRESH CST high-frequency project, not as an .mcs structure macro.
' Native AddToHistory commands; parameter sweeps must not replay Sub Main.
' Geometry is exploratory, not simulated or verified as an optimum.
' This is a genuinely different radiator/feeding transition, without slots.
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
    StoreParameter "tail_half_w", "30"
    StoreParameter "tail_end", "136"
    StoreParameter "feed_w", "1.2"
    StoreParameter "taper_start", "22"
    StoreParameter "taper_end", "35"
    StoreParameter "taper_w", "15"
    StoreParameter "ground_center_x", "18"
    StoreParameter "ground_edge_x", "25"
    StoreParameter "ground_bevel_y", "18"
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

    MsgBox "Rounded tapered antenna constructed. Check copper overlap, 50-ohm port and parameter update before running."
End Sub

' SUGGESTED SINGLE-PARAMETER EXPLORATIONS after one successful run:
'   ground_center_x: 13, 18, 23 mm (ground_edge_x fixed at 25)
'   taper_w: 10, 15, 20 mm
'   tail_half_w: 24, 30, 34 mm (rad_R=32 fixed)
' Do not sweep all parameters at once. Compare S11, total efficiency, realized gain.
' Changing rad_R significantly may affect the feed overlap; inspect geometry.
