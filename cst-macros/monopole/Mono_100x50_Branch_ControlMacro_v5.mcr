' CST 2026 CONTROL MACRO (.mcr) -- parameter-sweep safe
' IMPORTANT: DO NOT rename this to .mcs.
' Structure macros (.mcs) are replayed as a single history step;
' this builder must run only once, outside the rebuilt model history.
' It writes only native CST operations via AddToHistory.
' Build in a completely fresh project and save the resulting .cst.
' Sweep branch_l via Home > Par. Sweep AFTER running builder once.
' Never re-run builder on an existing project.
' The original branch is an L-shaped CUT/NOTCH, not a copper strip.

Option Explicit

Sub Main ()
    Dim s As String


    '------------------------------------------------------------------
    ' PARAMETERS  (start values)
    '------------------------------------------------------------------
    StoreParameter "board_L", "100"
    StoreParameter "board_W", "50"
    StoreParameter "hs", "0.8"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3"
    StoreParameter "loss_tan", "0.002"
    StoreParameter "w1", "0.94"
    StoreParameter "g", "0.97"
    StoreParameter "l1", "53"
    StoreParameter "l2", "22"
    StoreParameter "l5", "6"
    StoreParameter "l6", "19"
    StoreParameter "l7", "44"
    StoreParameter "nA_kx", "0.7345"
    StoreParameter "nA_y0", "0.5982"
    StoreParameter "nB_kx", "0.5248"
    StoreParameter "nB_y0", "0.7171"
    StoreParameter "slot_x0", "40"
    StoreParameter "slot_pitch", "11"
    StoreParameter "slot_w", "1.5"
    StoreParameter "slot_l", "19"
    StoreParameter "slot_dl", "0.7"
    StoreParameter "fl_x0", "3"
    StoreParameter "fl_len", "3"
    StoreParameter "fl_w", "0.7"
    ' Additional L-shaped notch, initially away from four original slots.
    ' Cut starts at upper board edge and folds toward center of radiator.
    StoreParameter "branch_x", "80"
    StoreParameter "branch_y", "26"
    StoreParameter "branch_l", "15"
    StoreParameter "branch_w", "1.5"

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
    ' INTERLEAVED EDGE SLOTS
    '   top slot i    : x = slot_x0 + i*pitch              , depth from top
    '   bottom slot i : x = slot_x0 + pitch/2 + i*pitch    , depth from bottom
    '   depth_i = slot_l + i*slot_dl
    '------------------------------------------------------------------
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""slotT1""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""slot_x0+0*slot_pitch"", ""slot_x0+0*slot_pitch+slot_w""" & vbLf
    s = s & ".Yrange ""board_W-(slot_l+0*slot_dl)"", ""board_W+1""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:slotT1", s
    AddToHistory "boolean cut: disc / slotT1", "Solid.Subtract ""component1:disc"", ""component1:slotT1"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""slotB1""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""slot_x0+slot_pitch/2+0*slot_pitch"", ""slot_x0+slot_pitch/2+0*slot_pitch+slot_w""" & vbLf
    s = s & ".Yrange ""-1"", ""(slot_l+0*slot_dl)""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:slotB1", s
    AddToHistory "boolean cut: disc / slotB1", "Solid.Subtract ""component1:disc"", ""component1:slotB1"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""slotT2""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""slot_x0+1*slot_pitch"", ""slot_x0+1*slot_pitch+slot_w""" & vbLf
    s = s & ".Yrange ""board_W-(slot_l+1*slot_dl)"", ""board_W+1""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:slotT2", s
    AddToHistory "boolean cut: disc / slotT2", "Solid.Subtract ""component1:disc"", ""component1:slotT2"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""slotB2""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""slot_x0+slot_pitch/2+1*slot_pitch"", ""slot_x0+slot_pitch/2+1*slot_pitch+slot_w""" & vbLf
    s = s & ".Yrange ""-1"", ""(slot_l+1*slot_dl)""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:slotB2", s
    AddToHistory "boolean cut: disc / slotB2", "Solid.Subtract ""component1:disc"", ""component1:slotB2"""


    '------------------------------------------------------------------
    ' PERMANENT PARAMETRIC L-SHAPED NOTCH -- SWEEP branch_l
    ' Always present in History. Rebuild responds to branch_l changes.
    ' Vertical: x=80..81.5, y=26..50; horizontal: x=65..81.5, y=26..27.5.
    ' This changes the surface current route; it is NOT a guaranteed
    ' 600 MHz resonance. Inspect actual current distribution after solving.
    '------------------------------------------------------------------

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""branchCutV""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""branch_x"", ""branch_x+branch_w""" & vbLf
    s = s & ".Yrange ""branch_y"", ""board_W+1""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:branchCutV", s

    AddToHistory "boolean cut: disc / branchCutV", "Solid.Subtract ""component1:disc"", ""component1:branchCutV"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""branchCutH""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""branch_x-branch_l"", ""branch_x+branch_w""" & vbLf
    s = s & ".Yrange ""branch_y"", ""branch_y+branch_w""" & vbLf
    s = s & ".Zrange ""hs"", ""hs+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define brick: component1:branchCutH", s

    AddToHistory "boolean cut: disc / branchCutH", "Solid.Subtract ""component1:disc"", ""component1:branchCutH"""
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
    s = s + ".XminSpace ""40.0""" + vbLf
    s = s + ".XmaxSpace ""40.0""" + vbLf
    s = s + ".YminSpace ""40.0""" + vbLf
    s = s + ".YmaxSpace ""40.0""" + vbLf
    s = s + ".ZminSpace ""40.0""" + vbLf
    s = s + ".ZmaxSpace ""40.0""" + vbLf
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
    s = s + ".SetP1 ""False"", ""1"", ""board_W/2"", ""hs""" + vbLf
    s = s + ".SetP2 ""False"", ""1"", ""board_W/2"", ""0""" + vbLf
    s = s + ".Create" + vbLf
    s = s + "End With"
    AddToHistory "define discrete port: 1", s

    '------------------------------------------------------------------
    '------------------------------------------------------------------
    ' FREQUENCY RANGE + MONITORS + SOLVER
    '------------------------------------------------------------------
    AddToHistory "define frequency range", "Solver.FrequencyRange ""0.55"", ""1.3"""

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.6)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.6""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=0.6)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.7)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.7""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=0.7)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.8)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.8""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=0.8)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.9)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.9""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=0.9)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.0)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.0""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=1.0)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.1)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.1""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=1.1)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.2)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.2""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=1.2)", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=1.25)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""1.25""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "define monitor: farfield (f=1.25)", s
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
' After first regular solver run, in Home > Par. Sweep:
' New Seq > New Par branch_l (12,13.5,15,16.5,18).
' Enable result watch for 1D Results\S-Parameters\S1,1.
' Set farfield result templates to On (Parametric) for gain comparison.
