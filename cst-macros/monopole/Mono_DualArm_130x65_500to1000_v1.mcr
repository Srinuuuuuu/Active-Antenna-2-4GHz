' CST 2026 CONTROL MACRO -- DUAL CURRENT PATH 130 x 65 mm (0.5 - 1 GHz)
' IMPORTANT: DO NOT rename this to .mcs.
' Structure macros (.mcs) are replayed as a single history step;
' this builder must run only once, outside the rebuilt model history.
' It writes only native CST operations via AddToHistory.
' Build in a completely fresh project and save the resulting .cst.
' Sweep split_len via Home > Par. Sweep AFTER running builder once.
' Never re-run builder on an existing project.
' Two unequal radiator arms share one feed and one continuous metal patch.

Option Explicit

Sub Main ()
    Dim s As String


    '------------------------------------------------------------------
    ' PARAMETERS  (start values)
    '------------------------------------------------------------------
    ' Initial search is a geometric hypothesis, not a validated optimum.
    ' Board is fixed at 130 x 65 mm, safely below the 150 x 100 mm cap.
    ' Baseline dimensions are the scaled 130 x 65 mm candidate from the earlier sweep.
    ' They intentionally remain fixed while studying split_len.
    StoreParameter "board_L", "130"
    StoreParameter "board_W", "65"
    StoreParameter "hs", "0.8"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3"
    StoreParameter "loss_tan", "0.002"
    StoreParameter "w1", "1.222"
    StoreParameter "g", "1.261"
    StoreParameter "l1", "68.9"
    StoreParameter "l2", "28.6"
    StoreParameter "l5", "7.8"
    StoreParameter "l6", "24.7"
    StoreParameter "l7", "57.2"
    StoreParameter "nA_kx", "0.7345"
    StoreParameter "nA_y0", "0.5982"
    StoreParameter "nB_kx", "0.5248"
    StoreParameter "nB_y0", "0.7171"
    StoreParameter "fl_x0", "3.9"
    StoreParameter "fl_len", "3.9"
    StoreParameter "fl_w", "0.91"

    ' TWO CONNECTED RADIATING ARMS from one full-width tail.
    ' A thin slit opens from the right-hand end and divides the tail into
    ' unequal branches: lower width ~20 mm and upper width ~43 mm.
    ' It is a copper CUT, not a second port and not an isolated parasitic.
    StoreParameter "split_len", "45"
    StoreParameter "split_y", "20"
    StoreParameter "split_w", "1.6"

    '------------------------------------------------------------------
    ' UNITS + MATERIALS + COMPONENT
    '------------------------------------------------------------------
    s = ""
    s = s + "With Units" + vbLf
    s = s + ".Geometry ""mm""" + vbLf
    s = s + ".Frequency ""ghz""" + vbLf
    s = s + ".Time ""ns""" + vbLf
    s = s + "End With"
    AddToHistory "define units", s

    s = ""
    s = s + "With Material" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".Name ""Copper (pure)""" + vbLf
    s = s + ".Type ""Lossy metal""" + vbLf
    s = s + ".Mu ""1.0""" + vbLf
    s = s + ".Sigma ""5.96e7""" + vbLf
    s = s + ".Colour ""1.0"", ""0.6"", ""0.0""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define material: Copper (pure)", s

    s = ""
    s = s + "With Material" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".Name ""FR4""" + vbLf
    s = s + ".Type ""Normal""" + vbLf
    s = s + ".Epsilon ""eps_r""" + vbLf
    s = s + ".TanD ""loss_tan""" + vbLf
    s = s + ".TanDFreq ""1.0""" + vbLf
    s = s + ".Colour ""0.2"", ""0.6"", ""0.2""" + vbLf
    s = s + ".Transparency ""50""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define material: FR4", s

    AddToHistory "new component: component1", "Component.New ""component1"""

    '------------------------------------------------------------------
    ' SUBSTRATE
    '------------------------------------------------------------------

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""substrate""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""FR4""" & vbLf
    s = s & ".Xrange ""0"", ""board_L""" & vbLf
    s = s & ".Yrange ""0"", ""board_W""" & vbLf
    s = s & ".Zrange ""0"", ""hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:substrate", s
    '------------------------------------------------------------------
    ' RADIATOR: disc + tail + feed line
    '------------------------------------------------------------------
    s = ""
    s = s + "With Cylinder" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".Name ""disc""" + vbLf
    s = s + ".Component ""component1""" + vbLf
    s = s + ".Material ""Copper (pure)""" + vbLf
    s = s + ".OuterRadius ""board_W/2""" + vbLf
    s = s + ".InnerRadius ""0""" + vbLf
    s = s + ".Axis ""z""" + vbLf
    s = s + ".Zrange ""hs"", ""hs+tc""" + vbLf
    s = s + ".Xcenter ""l2+board_W/2""" + vbLf
    s = s + ".Ycenter ""board_W/2""" + vbLf
    s = s + ".Segments ""0""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define cylinder: component1:disc", s

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""tail""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""l2+board_W/2"", ""l2+board_W/2+l1""" & vbLf
    s = s & ".Yrange ""0"", ""board_W""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:tail", s
    s = ""
    s = s + "With Extrude" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".Name ""feed""" + vbLf
    s = s + ".Component ""component1""" + vbLf
    s = s + ".Material ""Copper (pure)""" + vbLf
    s = s + ".Mode ""Pointlist""" + vbLf
    s = s + ".Height ""tc""" + vbLf
    s = s + ".Twist ""0.0""" + vbLf
    s = s + ".Taper ""0.0""" + vbLf
    s = s + ".Origin ""0"", ""0"", ""hs""" + vbLf
    s = s + ".Uvector ""1"", ""0"", ""0""" + vbLf
    s = s + ".Vvector ""0"", ""1"", ""0""" + vbLf
    s = s + ".Point ""0"", ""board_W/2-w1/2""" + vbLf
    s = s + ".LineTo ""fl_x0"", ""board_W/2-w1/2""" + vbLf
    s = s + ".LineTo ""fl_x0"", ""board_W/2-fl_w/2""" + vbLf
    s = s + ".LineTo ""fl_x0+fl_len"", ""board_W/2-fl_w/2""" + vbLf
    s = s + ".LineTo ""fl_x0+fl_len"", ""board_W/2-w1/2""" + vbLf
    s = s + ".LineTo ""l2+w1"", ""board_W/2-w1/2""" + vbLf
    s = s + ".LineTo ""l2+w1"", ""board_W/2+w1/2""" + vbLf
    s = s + ".LineTo ""fl_x0+fl_len"", ""board_W/2+w1/2""" + vbLf
    s = s + ".LineTo ""fl_x0+fl_len"", ""board_W/2+fl_w/2""" + vbLf
    s = s + ".LineTo ""fl_x0"", ""board_W/2+fl_w/2""" + vbLf
    s = s + ".LineTo ""fl_x0"", ""board_W/2+w1/2""" + vbLf
    s = s + ".LineTo ""0"", ""board_W/2+w1/2""" + vbLf
    s = s + ".LineTo ""0"", ""board_W/2-w1/2""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define extrude: component1:feed", s

    AddToHistory "boolean join: disc / tail", "Solid.Add ""component1:disc"", ""component1:tail"""

    AddToHistory "boolean join: disc / feed", "Solid.Add ""component1:disc"", ""component1:feed"""
    '------------------------------------------------------------------
    ' STAIRCASE NOTCHES (left side of the disc)
    '------------------------------------------------------------------

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""nA_up""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""0"", ""l2+board_W/2*(1-nA_kx)""" & vbLf
    s = s & ".Yrange ""board_W/2*(1+nA_y0)"", ""board_W/2*(1+nB_y0)""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:nA_up", s

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""nB_up""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""0"", ""l2+board_W/2*(1-nB_kx)""" & vbLf
    s = s & ".Yrange ""board_W/2*(1+nB_y0)"", ""board_W+1""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:nB_up", s

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""nA_dn""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""0"", ""l2+board_W/2*(1-nA_kx)""" & vbLf
    s = s & ".Yrange ""board_W/2*(1-nB_y0)"", ""board_W/2*(1-nA_y0)""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:nA_dn", s

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""nB_dn""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""0"", ""l2+board_W/2*(1-nB_kx)""" & vbLf
    s = s & ".Yrange ""-1"", ""board_W/2*(1-nB_y0)""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:nB_dn", s

    AddToHistory "boolean cut: disc / nA_up", "Solid.Subtract ""component1:disc"", ""component1:nA_up"""

    AddToHistory "boolean cut: disc / nB_up", "Solid.Subtract ""component1:disc"", ""component1:nB_up"""

    AddToHistory "boolean cut: disc / nA_dn", "Solid.Subtract ""component1:disc"", ""component1:nA_dn"""

    AddToHistory "boolean cut: disc / nB_dn", "Solid.Subtract ""component1:disc"", ""component1:nB_dn"""
    '------------------------------------------------------------------
    ' ASYMMETRIC DUAL-CURRENT-PATH RADIATOR -- ONE OPEN-ENDED LONG SLIT
    ' Upper and lower branches remain physically joined at slit left tip.
    ' The existing round radiator / tail / feed and stepped transition remain.
    ' No previous L-notch or interleaved transverse slots in this variant;
    ' they could break connectivity of one of the two arms.
    ' Slit starts at board_L-split_len and exits the right board edge.
    ' Initial values: X = 85 .. 131, Y = 19.2 .. 20.8, Z = hs .. hs+tc.
    ' Sweep split_len only first: 30, 40, 50, 60 mm.
    '------------------------------------------------------------------
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""dual_arm_slit""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""board_L-split_len"", ""board_L+1""" & vbLf
    s = s & ".Yrange ""split_y-split_w/2"", ""split_y+split_w/2""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define brick: component1:dual_arm_slit", s

    AddToHistory "boolean cut: disc / dual_arm_slit", "Solid.Subtract ""component1:disc"", ""component1:dual_arm_slit"""

    '------------------------------------------------------------------
    ' BACK-SIDE GROUND (chamfered, with slit g)  z = -tc .. 0
    '------------------------------------------------------------------
    s = ""
    s = s + "With Extrude" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".Name ""ground""" + vbLf
    s = s + ".Component ""component1""" + vbLf
    s = s + ".Material ""Copper (pure)""" + vbLf
    s = s + ".Mode ""Pointlist""" + vbLf
    s = s + ".Height ""tc""" + vbLf
    s = s + ".Twist ""0.0""" + vbLf
    s = s + ".Taper ""0.0""" + vbLf
    s = s + ".Origin ""0"", ""0"", ""-tc""" + vbLf
    s = s + ".Uvector ""1"", ""0"", ""0""" + vbLf
    s = s + ".Vvector ""0"", ""1"", ""0""" + vbLf
    s = s + ".Point ""0"", ""0""" + vbLf
    s = s + ".LineTo ""l5"", ""0""" + vbLf
    s = s + ".LineTo ""l6"", ""(board_W-l7)/2""" + vbLf
    s = s + ".LineTo ""l6"", ""board_W/2-g/2""" + vbLf
    s = s + ".LineTo ""l5"", ""board_W/2-g/2""" + vbLf
    s = s + ".LineTo ""l5"", ""board_W/2+g/2""" + vbLf
    s = s + ".LineTo ""l6"", ""board_W/2+g/2""" + vbLf
    s = s + ".LineTo ""l6"", ""(board_W+l7)/2""" + vbLf
    s = s + ".LineTo ""l5"", ""board_W""" + vbLf
    s = s + ".LineTo ""0"", ""board_W""" + vbLf
    s = s + ".LineTo ""0"", ""0""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define extrude: component1:ground", s

    '------------------------------------------------------------------
    ' BACKGROUND + BOUNDARIES
    '------------------------------------------------------------------
    s = ""
    s = s + "With Background" + vbLf
    s = s + ".ResetBackground" + vbLf
    s = s + ".Type ""Normal""" + vbLf
    s = s + ".XminSpace ""80.0""" + vbLf
    s = s + ".XmaxSpace ""80.0""" + vbLf
    s = s + ".YminSpace ""80.0""" + vbLf
    s = s + ".YmaxSpace ""80.0""" + vbLf
    s = s + ".ZminSpace ""80.0""" + vbLf
    s = s + ".ZmaxSpace ""80.0""" + vbLf
    s = s + ".ApplyInAllDirections ""False""" + vbLf
    s = s + "End With"
    AddToHistory "define background", s

    s = ""
    s = s + "With Boundary" + vbLf
    s = s + ".Xmin ""expanded open""" + vbLf
    s = s + ".Xmax ""expanded open""" + vbLf
    s = s + ".Ymin ""expanded open""" + vbLf
    s = s + ".Ymax ""expanded open""" + vbLf
    s = s + ".Zmin ""expanded open""" + vbLf
    s = s + ".Zmax ""expanded open""" + vbLf
    s = s + ".Xsymmetry ""none""" + vbLf
    s = s + ".Ysymmetry ""none""" + vbLf
    s = s + ".Zsymmetry ""none""" + vbLf
    s = s + ".ApplyInAllDirections ""False""" + vbLf
    s = s + "End With"
    AddToHistory "define boundaries", s

    '------------------------------------------------------------------
    ' DISCRETE PORT, fixed 50 ohms; feed strip to back-side ground.
    ' Identical to the successful discrete-port setup in the conversation.
    '------------------------------------------------------------------
    s = ""
    s = s + "With DiscretePort" + vbLf
    s = s + ".Reset" + vbLf
    s = s + ".PortNumber ""1""" + vbLf
    s = s + ".Type ""SParameter""" + vbLf
    s = s + ".Impedance ""50.0""" + vbLf
    s = s + ".Voltage ""1.0""" + vbLf
    s = s + ".Current ""1.0""" + vbLf
    s = s + ".Radius ""0.0""" + vbLf
    s = s + ".Monitor ""True""" + vbLf
    s = s + ".SetP1 ""False"", ""1.3"", ""board_W/2"", ""hs""" + vbLf
    s = s + ".SetP2 ""False"", ""1.3"", ""board_W/2"", ""0""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define discrete port: 1", s

    '------------------------------------------------------------------
    ' FREQUENCY RANGE + MONITORS + SOLVER
    '------------------------------------------------------------------
    AddToHistory "define frequency range", "Solver.FrequencyRange ""0.45"", ""1.10"""

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.50)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.50""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.50)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.55)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.55""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.55)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.60)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.60""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.60)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.70)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.70""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.70)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.80)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.80""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.80)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.90)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.90""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=0.90)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.00)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.00""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=1.00)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.05)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.05""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With"
    AddToHistory "define monitor: farfield (f=1.05)", s

    s = ""
    s = s + "Mesh.SetCreator ""High Frequency""" + vbLf
    s = s + "With Solver" + vbLf
    s = s + ".Method ""Hexahedral""" + vbLf
    s = s + ".StimulationPort ""All""" + vbLf
    s = s + ".StimulationMode ""All""" + vbLf
    s = s + ".SteadyStateLimit ""-50""" + vbLf
    s = s + ".MeshAdaption ""False""" + vbLf
    s = s + ".AutoNormImpedance ""False""" + vbLf
    s = s + ".NormingImpedance ""50""" + vbLf
    s = s + ".CalculateModesOnly ""False""" + vbLf
    s = s + ".SParaSymmetry ""False""" + vbLf
    s = s + ".StoreTDResultsInCache ""True""" + vbLf
    s = s + ".RunDiscretizerOnly ""False""" + vbLf
    s = s + ".FullDeembedding ""False""" + vbLf
    s = s + ".SuperimposePLWExcitation ""False""" + vbLf
    s = s + ".UseSensitivityAnalysis ""False""" + vbLf
    s = s + "End With"
    AddToHistory "define time domain solver parameters", s
End Sub

' CONTROL macro is NOT intended as a structure macro.
' After first regular solver run, use Par. Sweep over split_len:
' 30, 40, 50, 60 mm. Use explicit discrete values.
' Enable result watch for 1D Results\S-Parameters\S1,1.
' Set farfield result templates to On (Parametric) for realized gain.
' Compare S11 plus gain AND efficiencies at 0.5-1.0 GHz.
' Do not change geometry topology in the same sweep. Keep split_y=20 mm
' and split_w=1.6 mm first. If two resonances appear, tune split_y next.
