' ==========================================================================
'  Standalone ultrabroadband VHF/UHF monopole  --  Fig. 2 of:
'  M. A. Shukoor et al., "Design of Miniaturized Active Matching Network
'  Integrated Ultrabroadband VHF/UHF Monopole Antenna for Direction Finding
'  Array Applications", IEEE AWPL, vol. 23, no. 8, pp. 2436-2440, Aug. 2024.
'
'  Builds:  FR-4 substrate + front (semicircle+rectangle, stepped) radiator
'           with 50 ohm microstrip feed + back partial ground with slot,
'           waveguide port, open boundaries, 0.02-1.5 GHz setup.
'
'  Everything is driven from the Parameter List, so you can re-tune any
'  paper dimension and press "Update Parameters" to rebuild.
'
'  Run:  Home > Macros > Edit/Run Macro, or paste into the VBA editor.
' ==========================================================================

Option Explicit

Sub Main ()

    Dim metal As String
    metal = "Copper (annealed)"     ' <- change to "PEC" for a faster first run

    ' ---------------------------------------------------------------
    ' 1. Units
    ' ---------------------------------------------------------------
    With Units
        .SetUnit "Length", "mm"
        .SetUnit "Frequency", "GHz"
        .SetUnit "Time", "ns"
    End With

    ' ---------------------------------------------------------------
    ' 2. Parameters  (values exactly as printed in the Fig. 2 caption)
    ' ---------------------------------------------------------------
    MakeSureParameterExists "L",     220.0
    MakeSureParameterExists "W",     160.0
    MakeSureParameterExists "l1",     70.0
    MakeSureParameterExists "l2",     70.0
    MakeSureParameterExists "l3",     16.1
    MakeSureParameterExists "l4",      9.28
    MakeSureParameterExists "l5",     30.0
    MakeSureParameterExists "l6",     60.0
    MakeSureParameterExists "l7",    100.0
    MakeSureParameterExists "w1",      3.0
    MakeSureParameterExists "w2",     12.9
    MakeSureParameterExists "w3",     13.1
    MakeSureParameterExists "g",       3.1
    MakeSureParameterExists "h_sub",   1.6
    MakeSureParameterExists "t_cu",    0.035
    MakeSureParameterExists "eps_r",   4.4
    MakeSureParameterExists "tand_sub", 0.02
    MakeSureParameterExists "space",  60.0
    MakeSureParameterExists "f_min",   0.02
    MakeSureParameterExists "f_max",   1.5

    SetParameterDescription "L",     "Substrate length (x)"
    SetParameterDescription "W",     "Substrate width (y)"
    SetParameterDescription "l1",    "Rectangular part of radiator (x = xc..L)"
    SetParameterDescription "l2",    "Feed line length = x of leftmost point of the disc"
    SetParameterDescription "l3",    "Depth of OUTER step, from the arc"
    SetParameterDescription "l4",    "Depth of INNER step, from the arc"
    SetParameterDescription "l5",    "Ground top/bottom edge length"
    SetParameterDescription "l6",    "Ground maximum width"
    SetParameterDescription "l7",    "Ground straight right edge, centred on W/2"
    SetParameterDescription "w1",    "50 ohm microstrip width"
    SetParameterDescription "w2",    "Height of INNER step"
    SetParameterDescription "w3",    "Height of OUTER step"
    SetParameterDescription "g",     "Ground slot width"
    SetParameterDescription "h_sub", "FR-4 thickness"
    SetParameterDescription "t_cu",  "Metal thickness (1 oz)"
    SetParameterDescription "space", "Background space to the PML"
    SetParameterDescription "f_min", "Solver start frequency (GHz)"
    SetParameterDescription "f_max", "Solver stop frequency (GHz)"

    ' ---- derived: the radiator is a semicircle of radius W/2 -------------
    ' Identity from the paper:  l2 + W/2 + l1 = 70 + 80 + 70 = 220 = L
    StoreParameterExpression "Rd", "W/2"
    StoreParameterExpression "xc", "l2 + Rd"

    ' ---- derived: staircase notches -------------------------------------
    ' The outer step is placed so that its top corner lands exactly on the
    ' arc, i.e.  arc(yb+w3) - arc(yb) = l3 .  Solving that for vb = yb - W/2:
    StoreParameterExpression "Kf", "l3*l3 + w3*w3"
    StoreParameterExpression "vb", "( Sqr(Kf)*Sqr(Kf*w3*w3 - Kf*Kf + 4*l3*l3*Rd*Rd) - Kf*w3 ) / (2*Kf)"
    StoreParameterExpression "yb", "W/2 + vb"                                    ' 134.979
    StoreParameterExpression "ya", "yb - w2"                                     ' 122.079
    StoreParameterExpression "xB", "xc - Sqr(Rd*Rd - vb*vb) + l3"                ' 107.986
    StoreParameterExpression "xA", "xc - Sqr(Rd*Rd - (ya-W/2)*(ya-W/2)) + l4"    '  91.241

    SetParameterDescription "Rd", "Radiator arc radius = W/2 (derived)"
    SetParameterDescription "xc", "Arc centre x = l2 + Rd (derived)"
    SetParameterDescription "yb", "y of inner/outer step junction (derived)"
    SetParameterDescription "ya", "y where the staircase starts (derived)"

    ' ---------------------------------------------------------------
    ' 3. Materials
    ' ---------------------------------------------------------------
    With Material
        .Reset
        .Name "FR4_paper"
        .Folder ""
        .FrqType "all"
        .Type "Normal"
        .SetMaterialUnit "GHz", "mm"
        .Epsilon "eps_r"
        .Mu "1.0"
        .Kappa "0.0"
        .TanD "tand_sub"
        .TanDFreq "1.0"
        .TanDGiven "True"
        .TanDModel "ConstTanD"
        .DispModelEps "None"
        .DispModelMu "None"
        .Colour "0.85", "0.80", "0.45"
        .Transparency "60"
        .Create
    End With

    If metal = "Copper (annealed)" Then
        With Material
            .Reset
            .Name "Copper (annealed)"
            .Folder ""
            .FrqType "all"
            .Type "Lossy metal"
            .SetMaterialUnit "GHz", "mm"
            .Mu "1.0"
            .Kappa "5.8e7"
            .Rho "8930.0"
            .ThermalType "Normal"
            .ThermalConductivity "401.0"
            .Colour "1.0", "0.68", "0.0"
            .Transparency "0"
            .Create
        End With
    End If

    ' ---------------------------------------------------------------
    ' 4. Component
    ' ---------------------------------------------------------------
    Component.New "antenna"

    ' ---------------------------------------------------------------
    ' 5. Substrate   (z = 0 .. h_sub ; origin at the front-view corner)
    ' ---------------------------------------------------------------
    With Brick
        .Reset
        .Name "Substrate"
        .Component "antenna"
        .Material "FR4_paper"
        .Xrange "0", "L"
        .Yrange "0", "W"
        .Zrange "0", "h_sub"
        .Create
    End With

    ' ---------------------------------------------------------------
    ' 6. Front side: radiator = disc U rectangle, clipped, then notched
    ' ---------------------------------------------------------------
    With Cylinder
        .Reset
        .Name "Patch"
        .Component "antenna"
        .Material metal
        .OuterRadius "Rd"
        .InnerRadius "0"
        .Axis "z"
        .Zrange "h_sub", "h_sub+t_cu"
        .Xcenter "xc"
        .Ycenter "W/2"
        .Segments "0"
        .Create
    End With

    With Brick
        .Reset
        .Name "PatchRect"
        .Component "antenna"
        .Material metal
        .Xrange "xc", "L"
        .Yrange "0", "W"
        .Zrange "h_sub", "h_sub+t_cu"
        .Create
    End With

    Solid.Add "antenna:Patch", "antenna:PatchRect"

    ' the disc overhangs the substrate edge by Rd-l1 -> clip it
    With Brick
        .Reset
        .Name "Clip"
        .Component "antenna"
        .Material metal
        .Xrange "L", "L+Rd"
        .Yrange "-10", "W+10"
        .Zrange "h_sub-1", "h_sub+t_cu+1"
        .Create
    End With
    Solid.Subtract "antenna:Patch", "antenna:Clip"

    ' --- four staircase notches (two per side, mirrored about y = W/2) ---
    With Brick
        .Reset
        .Name "NotchA_up"
        .Component "antenna"
        .Material metal
        .Xrange "-10", "xA"
        .Yrange "ya", "yb"
        .Zrange "h_sub-1", "h_sub+t_cu+1"
        .Create
    End With
    Solid.Subtract "antenna:Patch", "antenna:NotchA_up"

    With Brick
        .Reset
        .Name "NotchB_up"
        .Component "antenna"
        .Material metal
        .Xrange "-10", "xB"
        .Yrange "yb", "yb+w3"
        .Zrange "h_sub-1", "h_sub+t_cu+1"
        .Create
    End With
    Solid.Subtract "antenna:Patch", "antenna:NotchB_up"

    With Brick
        .Reset
        .Name "NotchA_dn"
        .Component "antenna"
        .Material metal
        .Xrange "-10", "xA"
        .Yrange "W-yb", "W-ya"
        .Zrange "h_sub-1", "h_sub+t_cu+1"
        .Create
    End With
    Solid.Subtract "antenna:Patch", "antenna:NotchA_dn"

    With Brick
        .Reset
        .Name "NotchB_dn"
        .Component "antenna"
        .Material metal
        .Xrange "-10", "xB"
        .Yrange "W-yb-w3", "W-yb"
        .Zrange "h_sub-1", "h_sub+t_cu+1"
        .Create
    End With
    Solid.Subtract "antenna:Patch", "antenna:NotchB_dn"

    ' --- 50 ohm microstrip feed (runs 1 mm into the disc for a clean union)
    With Brick
        .Reset
        .Name "Feed"
        .Component "antenna"
        .Material metal
        .Xrange "0", "l2+1"
        .Yrange "W/2-w1/2", "W/2+w1/2"
        .Zrange "h_sub", "h_sub+t_cu"
        .Create
    End With
    Solid.Add "antenna:Patch", "antenna:Feed"

    ' ---------------------------------------------------------------
    ' 7. Back side: partial ground (hexagon) with centre slot
    ' ---------------------------------------------------------------
    With Extrude
        .Reset
        .Name "Ground"
        .Component "antenna"
        .Material metal
        .Mode "Pointlist"
        .Height "t_cu"
        .Twist "0.0"
        .Taper "0.0"
        .Origin "0", "0", "-t_cu"
        .Uvector "1", "0", "0"
        .Vvector "0", "1", "0"
        .Point  "0",  "0"
        .LineTo "l5", "0"
        .LineTo "l6", "(W-l7)/2"
        .LineTo "l6", "(W+l7)/2"
        .LineTo "l5", "W"
        .LineTo "0",  "W"
        .Create
    End With

    With Brick
        .Reset
        .Name "Slot"
        .Component "antenna"
        .Material metal
        .Xrange "l5", "l6+1"
        .Yrange "W/2-g/2", "W/2+g/2"
        .Zrange "-t_cu-1", "1"
        .Create
    End With
    Solid.Subtract "antenna:Ground", "antenna:Slot"

    ' ---------------------------------------------------------------
    ' 8. Background + boundaries
    '    Xmin space = 0 so the feed edge sits on the boundary and the
    '    waveguide port is a proper on-boundary port.
    ' ---------------------------------------------------------------
    With Background
        .ResetBackground
        .Type "Normal"
        .Epsilon "1.0"
        .Mu "1.0"
        .XminSpace "0.0"
        .XmaxSpace "space"
        .YminSpace "space"
        .YmaxSpace "space"
        .ZminSpace "space"
        .ZmaxSpace "space"
        .ApplyInAllUnits
    End With

    With Boundary
        .Xmin "open"
        .Xmax "open"
        .Ymin "open"
        .Ymax "open"
        .Zmin "open"
        .Zmax "open"
        .Xsymmetry "none"
        .Ysymmetry "none"
        .Zsymmetry "none"
    End With

    ' ---------------------------------------------------------------
    ' 9. Waveguide port on the microstrip edge (x = 0)
    ' ---------------------------------------------------------------
    StoreParameterExpression "port_w", "w1 + 12*h_sub"    ' lateral size
    StoreParameterExpression "port_h", "8*h_sub"          ' height above substrate

    With Port
        .Reset
        .PortNumber "1"
        .Label "P1"
        .NumberOfModes "1"
        .AdjustPolarization "False"
        .PolarizationAngle "0.0"
        .ReferencePlaneDistance "0"
        .TextSize "50"
        .Coordinates "Free"
        .Orientation "xmin"
        .PortOnBound "True"
        .ClipPickedPortToBound "False"
        .Xrange "0", "0"
        .Yrange "W/2-port_w/2", "W/2+port_w/2"
        .Zrange "-t_cu", "h_sub+port_h"
        .SingularityRemoval "False"
        .Create
    End With

    ' ---------------------------------------------------------------
    ' 10. Frequency range, monitors, solver
    ' ---------------------------------------------------------------
    Solver.FrequencyRange "f_min", "f_max"

    AddFarfield "0.2"
    AddFarfield "0.4"
    AddFarfield "0.6"
    AddFarfield "0.8"
    AddFarfield "1.0"

    With Solver
        .Method "Hexahedral"
        .SteadyStateLimit "-40"
        .StimulationPort "All"
        .StimulationMode "All"
        .NormalizeToReferenceSignal "True"
    End With

    Plot.ZoomToStructure

    MsgBox "Monopole built." + vbCrLf + vbCrLf + _
           "Radiator: semicircle Rd = W/2 = 80 mm centred at x = 150 mm," + vbCrLf + _
           "plus l1 = 70 mm rectangle, minus the 4 staircase notches." + vbCrLf + _
           "Run the T-solver, then read 1D Results > Z Matrix > Z1,1" + vbCrLf + _
           "for the R(f) and X(f) curves you need for the NIC."

End Sub


' --------------------------------------------------------------------------
Sub AddFarfield (f As String)
    With Monitor
        .Reset
        .Name "farfield (f=" + f + ")"
        .Domain "Frequency"
        .FieldType "Farfield"
        .Frequency f
        .ExportFarfieldSource "False"
        .Create
    End With
End Sub
