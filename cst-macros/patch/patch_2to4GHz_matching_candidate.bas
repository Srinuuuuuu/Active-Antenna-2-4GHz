' finalstagepatch

Sub Main ()
StoreParameter "board_x", "65"
StoreParameter "board_y", "65"
StoreParameter "d_inner", "1.27"
StoreParameter "d_outer", "4.1"
StoreParameter "g1", "1.2"
StoreParameter "g2", "2"
StoreParameter "h", "15"
StoreParameter "hs", "2.4"
StoreParameter "l0", "20.013479047514"
StoreParameter "l3", "2.5873015873016"
StoreParameter "L_pin", "5"
StoreParameter "patch_y0", "9.5354725317046"
StoreParameter "ph", "10"
StoreParameter "tc", "0.035"
StoreParameter "via_r", "0.6"
StoreParameter "via_y", "g1+via_r"
StoreParameter "w1", "1.2"
StoreParameter "w3", "3.7922222222222"
StoreParameter "zc", "h+tc/2+d_inner/2"


'## Merged Block - use template: patch_final_stages.cfg
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
'set the units
With Units
    .SetUnit "Length", "mm"
    .SetUnit "Frequency", "GHz"
    .SetUnit "Voltage", "V"
    .SetUnit "Resistance", "Ohm"
    .SetUnit "Inductance", "nH"
    .SetUnit "Temperature",  "degC"
    .SetUnit "Time", "ns"
    .SetUnit "Current", "A"
    .SetUnit "Conductance", "S"
    .SetUnit "Capacitance", "pF"
End With

ThermalSolver.AmbientTemperature "0"

'----------------------------------------------------------------------------

'set the frequency range
Solver.FrequencyRange "1.5", "5.0"

'----------------------------------------------------------------------------

Plot.DrawBox True

With Background
     .Type "Normal"
     .Epsilon "1.0"
     .Mu "1.0"
     .XminSpace "0.0"
     .XmaxSpace "0.0"
     .YminSpace "0.0"
     .YmaxSpace "0.0"
     .ZminSpace "0.0"
     .ZmaxSpace "0.0"
End With

With Boundary
     .Xmin "expanded open"
     .Xmax "expanded open"
     .Ymin "expanded open"
     .Ymax "expanded open"
     .Zmin "expanded open"
     .Zmax "expanded open"
     .Xsymmetry "none"
     .Ysymmetry "none"
     .Zsymmetry "none"
End With

' optimize mesh settings for planar structures

With Mesh
     .MergeThinPECLayerFixpoints "True"
     .RatioLimit "20"
     .AutomeshRefineAtPecLines "True", "6"
     .FPBAAvoidNonRegUnite "True"
     .ConsiderSpaceForLowerMeshLimit "False"
     .MinimumStepNumber "5"
     .AnisotropicCurvatureRefinement "True"
     .AnisotropicCurvatureRefinementFSM "True"
End With

With MeshSettings
     .SetMeshType "Hex"
     .Set "RatioLimitGeometry", "20"
     .Set "EdgeRefinementOn", "1"
     .Set "EdgeRefinementRatio", "6"
End With

With MeshSettings
     .SetMeshType "HexTLM"
     .Set "RatioLimitGeometry", "20"
End With

With MeshSettings
     .SetMeshType "Tet"
     .Set "VolMeshGradation", "1.5"
     .Set "SrfMeshGradation", "1.5"
End With

' change mesh adaption scheme to energy
' 		(planar structures tend to store high energy
'     	 locally at edges rather than globally in volume)

MeshAdaption3D.SetAdaptionStrategy "Energy"

' switch on FD-TET setting for accurate farfields

FDSolver.ExtrudeOpenBC "True"

PostProcess1D.ActivateOperation "vswr", "true"
PostProcess1D.ActivateOperation "yz-matrices", "true"

With FarfieldPlot
	.ClearCuts ' lateral=phi, polar=theta
	.AddCut "lateral", "0", "1"
	.AddCut "lateral", "90", "1"
	.AddCut "polar", "90", "1"
End With

'----------------------------------------------------------------------------

'----------------------------------------------------------------------------

With MeshSettings
     .SetMeshType "Hex"
     .Set "Version", 1%
End With

With Mesh
     .MeshType "PBA"
End With

'set the solver type
ChangeSolverType("HF Time Domain")

'----------------------------------------------------------------------------

'## Merged Block - define units
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Units
    .Geometry "mm"
    .Frequency "ghz"
    .Time "ns"
End With

'## Merged Block - define frequency range
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
Solver.FrequencyRange "1.5", "5.0"

'## Merged Block - define material: Copper (pure)
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Material
    .Reset
    .Name "Copper (pure)"
    .Type "Lossy metal"
    .Mu "1.0"
    .Sigma "5.96e7"
    .Colour "1.0", "0.6", "0.0"
    .Create
End With

'## Merged Block - define material: FR4
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Material
    .Reset
    .Name "FR4"
    .Folder ""
    .FrqType "all"
    .Type "Normal"
    .SetMaterialUnit "GHz", "mm"
    .Epsilon "4.4"
    .Mu "1.0"
    .Kappa "0.0"
    .TanD "0.02"
    .TanDFreq "3.0"
    .TanDGiven "True"
    .TanDModel "ConstTanD"
    .DispModelEps "None"
    .DispModelMu "None"
    .UseGeneralDispersionEps "False"
    .UseGeneralDispersionMu "False"
    .Colour "0.2", "0.6", "0.2"
    .Wireframe "False"
    .Transparency "0"
    .Create
End With

'## Merged Block - define material: PTFE (loss free)
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Material
    .Reset
    .Name "PTFE (loss free)"
    .Folder ""
    .FrqType "all"
    .Type "Normal"
    .SetMaterialUnit "GHz", "mm"
    .Epsilon "2.1"
    .Mu "1.0"
    .Kappa "0.0"
    .TanD "0.0"
    .TanDFreq "0.0"
    .TanDGiven "False"
    .TanDModel "ConstTanD"
    .DispModelEps "None"
    .DispModelMu "None"
    .UseGeneralDispersionEps "False"
    .UseGeneralDispersionMu "False"
    .Colour "0.75", "0.95", "0.85"
    .Wireframe "False"
    .Transparency "0"
    .Create
End With

'## Merged Block - new component: component1
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
Component.New "component1"

'## Merged Block - define brick: component1:ground
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "ground"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-board_x/2", "board_x/2"
    .Yrange "-6", "board_y"
    .Zrange "-1", "0"
    .Create
End With

'## Merged Block - define brick: component1:substrate
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
     .Reset 
     .Name "substrate" 
     .Component "component1" 
     .Material "FR4" 
     .Xrange "-board_x/2", "board_x/2" 
     .Yrange "-5.5", "board_y" 
     .Zrange "h-hs", "h" 
     .Create
End With

'## Merged Block - define brick: component1:sidewall
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "sidewall"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-board_x/2", "board_x/2"
    .Yrange "-6", "-5.5"
    .Zrange "0", "h-0.3"
    .Create
End With

'## Merged Block - define brick: component1:patch
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "patch"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-l0/2", "l0/2"
    .Yrange "patch_y0", "patch_y0+l0"
    .Zrange "h", "h+tc"
    .Create
End With

'## Merged Block - define brick: component1:stub_stem
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "stub_stem"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-w1/2", "w1/2"
    .Yrange "g1", "patch_y0-g2-w3"
    .Zrange "h-hs-tc", "h-hs"
    .Create
End With

'## Merged Block - define brick: component1:stub_crossbar
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "stub_crossbar"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-l3/2", "l3/2"
    .Yrange "patch_y0-g2-w3", "patch_y0-g2"
    .Zrange "h-hs-tc", "h-hs"
    .Create
End With

'## Merged Block - define brick: component1:strip
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Brick
    .Reset
    .Name "strip"
    .Component "component1"
    .Material "Copper (pure)"
    .Xrange "-via_r", "via_r"
    .Yrange "-6", "via_y+via_r"
    .Zrange "h", "h+tc"
    .Create
End With

'## Merged Block - define cylinder: component1:via
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Cylinder
    .Reset
    .Name "via"
    .Component "component1"
    .Material "Copper (pure)"
    .OuterRadius "via_r"
    .InnerRadius "0"
    .Axis "z"
    .Zrange "h-hs-tc", "h+tc"
    .Xcenter "0"
    .Ycenter "via_y"
    .Segments "0"
    .Create
End With

'## Merged Block - boolean insert shapes: component1:substrate, component1:via
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
Solid.Insert "component1:substrate", "component1:via"

'## Merged Block - define cylinder: component1:coax_pin
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Cylinder
    .Reset
    .Name "coax_pin"
    .Component "component1"
    .Material "Copper (pure)"
    .OuterRadius "d_inner/2"
    .InnerRadius "0"
    .Axis "y"
    .Yrange "-6-ph", "-6+L_pin"
    .Xcenter "0"
    .Zcenter "zc"
    .Segments "0"
    .Create
End With

'## Merged Block - define cylinder: component1:coax_ptfe
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Cylinder
    .Reset
    .Name "coax_ptfe"
    .Component "component1"
    .Material "PTFE (loss free)"
    .OuterRadius "d_outer/2"
    .InnerRadius "d_inner/2"
    .Axis "y"
    .Yrange "-6-ph", "-6"
    .Xcenter "0"
    .Zcenter "zc"
    .Segments "0"
    .Create
End With

'## Merged Block - define cylinder: component1:coax_shell
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Cylinder 
     .Reset 
     .Name "coax_shell" 
     .Component "component1" 
     .Material "PEC" 
     .OuterRadius "d_outer/2+0.02" 
     .InnerRadius "d_outer/2" 
     .Axis "y" 
     .Yrange "-6-ph", "-6" 
     .Xcenter "0" 
     .Zcenter "zc" 
     .Segments "0" 
     .Create 
End With

'## Merged Block - define boundaries
StartVersionStringOverrideMode "2026.5|35.0.0|20260618" 
With Boundary
    .Xmin "expanded open"
    .Xmax "expanded open"
    .Ymin "expanded open"
    .Ymax "expanded open"
    .Zmin "expanded open"
    .Zmax "expanded open"
    .Xsymmetry "none"
    .Ysymmetry "none"
    .Zsymmetry "none"
    .ApplyInAllDirections "False"
    .OpenAddSpaceFactor "0.5"
End With


StopVersionStringOverrideMode
StoreParameter "match_Ca_pF", "2.19713251"
StoreParameter "match_Cs_pF", "4.55169843"
StoreParameter "match_Lb_nH", "1.63161443"
StoreParameter "match_Ls_nH", "3.36351042"
StoreParameter "match_Ci_pF", "0.89130359"

' Matching extension: original reference plane at -6-ph.
With Cylinder
 .Reset
 .Name "match_shell"
 .Component "component1"
 .Material "PEC"
 .OuterRadius "d_outer/2+0.02"
 .InnerRadius "d_outer/2"
 .Axis "y"
 .Yrange "-6-ph-1.2", "-6-ph"
 .Xcenter "0"
 .Zcenter "zc"
 .Segments "0"
 .Create
End With
With Cylinder
 .Reset
 .Name "match_input_pin"
 .Component "component1"
 .Material "Copper (pure)"
 .OuterRadius "d_inner/2"
 .InnerRadius "0"
 .Axis "y"
 .Yrange "-6-ph-1.2", "-6-ph-0.9"
 .Xcenter "0"
 .Zcenter "zc"
 .Segments "0"
 .Create
End With
With Cylinder
 .Reset
 .Name "match_mid_pin"
 .Component "component1"
 .Material "Copper (pure)"
 .OuterRadius "d_inner/2"
 .InnerRadius "0"
 .Axis "y"
 .Yrange "-6-ph-0.7", "-6-ph-0.3"
 .Xcenter "0"
 .Zcenter "zc"
 .Segments "0"
 .Create
End With
With Cylinder
 .Reset
 .Name "match_load_pin"
 .Component "component1"
 .Material "Copper (pure)"
 .OuterRadius "d_inner/2"
 .InnerRadius "0"
 .Axis "y"
 .Yrange "-6-ph-0.1", "-6-ph"
 .Xcenter "0"
 .Zcenter "zc"
 .Segments "0"
 .Create
End With
With LumpedElement
 .Reset
 .SetName "match_Ca"
 .Folder ""
 .SetType "RLC Serial"
 .SetR "0"
 .SetL "0"
 .SetC "match_Ca_pF*1e-12"
 .SetMonitor "True"
 .SetRadius "0.05"
 .SetP1 "False", "d_inner/2", "-6-ph-0.05", "zc"
 .SetP2 "False", "d_outer/2", "-6-ph-0.05", "zc"
 .Create
End With
With LumpedElement
 .Reset
 .SetName "match_Cs"
 .Folder ""
 .SetType "RLC Serial"
 .SetR "0"
 .SetL "0"
 .SetC "match_Cs_pF*1e-12"
 .SetMonitor "True"
 .SetRadius "0.05"
 .SetP1 "False", "0", "-6-ph-0.1", "zc"
 .SetP2 "False", "0", "-6-ph-0.3", "zc"
 .Create
End With
With LumpedElement
 .Reset
 .SetName "match_Lb"
 .Folder ""
 .SetType "RLC Serial"
 .SetR "0"
 .SetL "match_Lb_nH*1e-9"
 .SetC "0"
 .SetMonitor "True"
 .SetRadius "0.05"
 .SetP1 "False", "d_inner/2", "-6-ph-0.5", "zc"
 .SetP2 "False", "d_outer/2", "-6-ph-0.5", "zc"
 .Create
End With
With LumpedElement
 .Reset
 .SetName "match_series_LC"
 .Folder ""
 .SetType "RLC Serial"
 .SetR "0"
 .SetL "match_Ls_nH*1e-9"
 .SetC "match_Ci_pF*1e-12"
 .SetMonitor "True"
 .SetRadius "0.05"
 .SetP1 "False", "0", "-6-ph-0.7", "zc"
 .SetP2 "False", "0", "-6-ph-0.9", "zc"
 .Create
End With
With Port
 .Reset
 .PortNumber "1"
 .NumberOfModes "1"
 .Coordinates "Free"
 .Orientation "positive"
 .PortOnBound "False"
 .Xrange "-d_outer/2", "d_outer/2"
 .Yrange "-6-ph-1.2", "-6-ph-1.2"
 .Zrange "zc-d_outer/2", "zc+d_outer/2"
 .Create
End With
With Solver
 .Method "Hexahedral"
 .StimulationPort "All"
 .StimulationMode "All"
 .SteadyStateLimit "-60"
 .AutoNormImpedance "False"
 .NormingImpedance "50"
End With
Dim mf As Variant
For Each mf In Split("2;2.25;2.5;2.75;3;3.25;3.5;3.75;4", ";")
 With Monitor
  .Reset
  .Name "farfield (f=" & CStr(mf) & ")"
  .Domain "Frequency"
  .FieldType "Farfield"
  .MonitorValue CStr(mf)
  .Create
 End With
Next
End Sub
