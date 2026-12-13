' CST 2026 CONTROL MACRO (.mcr) - patch antenna 2-4 GHz matching
' Run once in a fresh Microwave Studio project.
' V5: internal coax port, thicker PEC shield, finer edge mesh; full-wave unverified.
' Native history blocks allow parameter rebuilds and optimizer use.
Option Explicit
Sub Main()
    Dim s As String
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
    StoreParameter "match_Ca_pF", "2.19713251"
    StoreParameter "match_Cs_pF", "4.55169843"
    StoreParameter "match_Lb_nH", "1.63161443"
    StoreParameter "match_Ls_nH", "3.36351042"
    StoreParameter "match_Ci_pF", "0.89130359"
    s = ""
    s = s & "With Units" & vbLf
    s = s & ".SetUnit ""Length"", ""mm""" & vbLf
    s = s & ".SetUnit ""Frequency"", ""GHz""" & vbLf
    s = s & ".SetUnit ""Voltage"", ""V""" & vbLf
    s = s & ".SetUnit ""Resistance"", ""Ohm""" & vbLf
    s = s & ".SetUnit ""Inductance"", ""nH""" & vbLf
    s = s & ".SetUnit ""Temperature"",  ""degC""" & vbLf
    s = s & ".SetUnit ""Time"", ""ns""" & vbLf
    s = s & ".SetUnit ""Current"", ""A""" & vbLf
    s = s & ".SetUnit ""Conductance"", ""S""" & vbLf
    s = s & ".SetUnit ""Capacitance"", ""pF""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "01 - Units", s
    s = ""
    s = s & "ThermalSolver.AmbientTemperature ""0""" & vbLf
    AddToHistory "02 - ThermalSolver.AmbientTemperature", s
    s = ""
    s = s & "Solver.FrequencyRange ""1.5"", ""5.0""" & vbLf
    AddToHistory "03 - Solver.FrequencyRange", s
    s = ""
    s = s & "Plot.DrawBox True" & vbLf
    AddToHistory "04 - Plot.DrawBox", s
    s = ""
    s = s & "With Background" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".Epsilon ""1.0""" & vbLf
    s = s & ".Mu ""1.0""" & vbLf
    s = s & ".XminSpace ""0.0""" & vbLf
    s = s & ".XmaxSpace ""0.0""" & vbLf
    s = s & ".YminSpace ""0.0""" & vbLf
    s = s & ".YmaxSpace ""0.0""" & vbLf
    s = s & ".ZminSpace ""0.0""" & vbLf
    s = s & ".ZmaxSpace ""0.0""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "05 - Background", s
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
    s = s & "End With" & vbLf
    AddToHistory "06 - Boundary", s
    s = ""
    s = s & "With Mesh" & vbLf
    s = s & ".MergeThinPECLayerFixpoints ""False""" & vbLf
    s = s & ".RatioLimit ""20""" & vbLf
    s = s & ".AutomeshRefineAtPecLines ""True"", ""10""" & vbLf
    s = s & ".FPBAAvoidNonRegUnite ""True""" & vbLf
    s = s & ".ConsiderSpaceForLowerMeshLimit ""False""" & vbLf
    s = s & ".MinimumStepNumber ""10""" & vbLf
    s = s & ".AnisotropicCurvatureRefinement ""True""" & vbLf
    s = s & ".AnisotropicCurvatureRefinementFSM ""True""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "07 - Mesh", s
    s = ""
    s = s & "With MeshSettings" & vbLf
    s = s & ".SetMeshType ""Hex""" & vbLf
    s = s & ".Set ""RatioLimitGeometry"", ""20""" & vbLf
    s = s & ".Set ""EdgeRefinementOn"", ""1""" & vbLf
    s = s & ".Set ""EdgeRefinementRatio"", ""10""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "08 - MeshSettings", s
    s = ""
    s = s & "With MeshSettings" & vbLf
    s = s & ".SetMeshType ""HexTLM""" & vbLf
    s = s & ".Set ""RatioLimitGeometry"", ""20""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "09 - MeshSettings", s
    s = ""
    s = s & "With MeshSettings" & vbLf
    s = s & ".SetMeshType ""Tet""" & vbLf
    s = s & ".Set ""VolMeshGradation"", ""1.5""" & vbLf
    s = s & ".Set ""SrfMeshGradation"", ""1.5""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "10 - MeshSettings", s
    s = ""
    s = s & "MeshAdaption3D.SetAdaptionStrategy ""Energy""" & vbLf
    AddToHistory "11 - MeshAdaption3D.SetAdaptionStrategy", s
    s = ""
    s = s & "FDSolver.ExtrudeOpenBC ""True""" & vbLf
    AddToHistory "12 - FDSolver.ExtrudeOpenBC", s
    s = ""
    s = s & "PostProcess1D.ActivateOperation ""vswr"", ""true""" & vbLf
    AddToHistory "13 - PostProcess1D.ActivateOperation", s
    s = ""
    s = s & "PostProcess1D.ActivateOperation ""yz-matrices"", ""true""" & vbLf
    AddToHistory "14 - PostProcess1D.ActivateOperation", s
    s = ""
    s = s & "With FarfieldPlot" & vbLf
    s = s & ".ClearCuts ' lateral=phi, polar=theta" & vbLf
    s = s & ".AddCut ""lateral"", ""0"", ""1""" & vbLf
    s = s & ".AddCut ""lateral"", ""90"", ""1""" & vbLf
    s = s & ".AddCut ""polar"", ""90"", ""1""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "15 - FarfieldPlot", s
    s = ""
    s = s & "With MeshSettings" & vbLf
    s = s & ".SetMeshType ""Hex""" & vbLf
    s = s & ".Set ""Version"", 1%" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "16 - MeshSettings", s
    s = ""
    s = s & "With Mesh" & vbLf
    s = s & ".MeshType ""PBA""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "17 - Mesh", s
    s = ""
    s = s & "ChangeSolverType(""HF Time Domain"")" & vbLf
    AddToHistory "18 - Set Time Domain Solver", s
    s = ""
    s = s & "With Units" & vbLf
    s = s & ".Geometry ""mm""" & vbLf
    s = s & ".Frequency ""ghz""" & vbLf
    s = s & ".Time ""ns""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "19 - Units", s
    s = ""
    s = s & "Solver.FrequencyRange ""1.5"", ""5.0""" & vbLf
    AddToHistory "20 - Solver.FrequencyRange", s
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
    AddToHistory "21 - Material - Copper (pure)", s
    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""FR4""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".FrqType ""all""" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".SetMaterialUnit ""GHz"", ""mm""" & vbLf
    s = s & ".Epsilon ""4.4""" & vbLf
    s = s & ".Mu ""1.0""" & vbLf
    s = s & ".Kappa ""0.0""" & vbLf
    s = s & ".TanD ""0.02""" & vbLf
    s = s & ".TanDFreq ""3.0""" & vbLf
    s = s & ".TanDGiven ""True""" & vbLf
    s = s & ".TanDModel ""ConstTanD""" & vbLf
    s = s & ".DispModelEps ""None""" & vbLf
    s = s & ".DispModelMu ""None""" & vbLf
    s = s & ".UseGeneralDispersionEps ""False""" & vbLf
    s = s & ".UseGeneralDispersionMu ""False""" & vbLf
    s = s & ".Colour ""0.2"", ""0.6"", ""0.2""" & vbLf
    s = s & ".Wireframe ""False""" & vbLf
    s = s & ".Transparency ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "22 - Material - FR4", s
    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""PTFE (loss free)""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".FrqType ""all""" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".SetMaterialUnit ""GHz"", ""mm""" & vbLf
    s = s & ".Epsilon ""2.1""" & vbLf
    s = s & ".Mu ""1.0""" & vbLf
    s = s & ".Kappa ""0.0""" & vbLf
    s = s & ".TanD ""0.0""" & vbLf
    s = s & ".TanDFreq ""0.0""" & vbLf
    s = s & ".TanDGiven ""False""" & vbLf
    s = s & ".TanDModel ""ConstTanD""" & vbLf
    s = s & ".DispModelEps ""None""" & vbLf
    s = s & ".DispModelMu ""None""" & vbLf
    s = s & ".UseGeneralDispersionEps ""False""" & vbLf
    s = s & ".UseGeneralDispersionMu ""False""" & vbLf
    s = s & ".Colour ""0.75"", ""0.95"", ""0.85""" & vbLf
    s = s & ".Wireframe ""False""" & vbLf
    s = s & ".Transparency ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "23 - Material - PTFE (loss free)", s
    s = ""
    s = s & "Component.New ""component1""" & vbLf
    AddToHistory "24 - Component.New", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    s = s & ".Yrange ""-6"", ""board_y""" & vbLf
    s = s & ".Zrange ""-1"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "25 - Brick - ground", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""substrate""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""FR4""" & vbLf
    s = s & ".Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    s = s & ".Yrange ""-5.5"", ""board_y""" & vbLf
    s = s & ".Zrange ""h-hs"", ""h""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "26 - Brick - substrate", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""sidewall""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    s = s & ".Yrange ""-6"", ""-5.5""" & vbLf
    s = s & ".Zrange ""0"", ""h-0.3""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "27 - Brick - sidewall", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""patch""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-l0/2"", ""l0/2""" & vbLf
    s = s & ".Yrange ""patch_y0"", ""patch_y0+l0""" & vbLf
    s = s & ".Zrange ""h"", ""h+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "28 - Brick - patch", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""stub_stem""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-w1/2"", ""w1/2""" & vbLf
    s = s & ".Yrange ""g1"", ""patch_y0-g2-w3""" & vbLf
    s = s & ".Zrange ""h-hs-tc"", ""h-hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "29 - Brick - stub_stem", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""stub_crossbar""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-l3/2"", ""l3/2""" & vbLf
    s = s & ".Yrange ""patch_y0-g2-w3"", ""patch_y0-g2""" & vbLf
    s = s & ".Zrange ""h-hs-tc"", ""h-hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "30 - Brick - stub_crossbar", s
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""strip""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Xrange ""-via_r"", ""via_r""" & vbLf
    s = s & ".Yrange ""-6"", ""via_y+via_r""" & vbLf
    s = s & ".Zrange ""h"", ""h+tc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "31 - Brick - strip", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""via""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""via_r""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""z""" & vbLf
    s = s & ".Zrange ""h-hs-tc"", ""h+tc""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Ycenter ""via_y""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "32 - Cylinder - via", s
    s = ""
    s = s & "Solid.Insert ""component1:substrate"", ""component1:via""" & vbLf
    AddToHistory "33 - Solid.Insert", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""coax_pin""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""d_inner/2""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph"", ""-6+L_pin""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "34 - Cylinder - coax_pin", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""coax_ptfe""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""PTFE (loss free)""" & vbLf
    s = s & ".OuterRadius ""d_outer/2""" & vbLf
    s = s & ".InnerRadius ""d_inner/2""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph"", ""-6""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "35 - Cylinder - coax_ptfe", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""coax_shell""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""PEC""" & vbLf
    s = s & ".OuterRadius ""d_outer/2+0.5""" & vbLf
    s = s & ".InnerRadius ""d_outer/2""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph"", ""-6""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "36 - Cylinder - coax_shell", s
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
    s = s & ".OpenAddSpaceFactor ""0.5""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "37 - Boundary", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""match_shell""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""PEC""" & vbLf
    s = s & ".OuterRadius ""d_outer/2+0.5""" & vbLf
    s = s & ".InnerRadius ""d_outer/2""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph-4.2"", ""-6-ph""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "38 - Cylinder - match_shell", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""match_input_pin""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""d_inner/2""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph-4.2"", ""-6-ph-0.9""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "39 - Cylinder - match_input_pin", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""match_launch_ptfe""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""PTFE (loss free)""" & vbLf
    s = s & ".OuterRadius ""d_outer/2""" & vbLf
    s = s & ".InnerRadius ""d_inner/2""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph-4.2"", ""-6-ph-0.9""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "38b - Cylinder - match_launch_ptfe", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""match_mid_pin""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""d_inner/2""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph-0.7"", ""-6-ph-0.3""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "40 - Cylinder - match_mid_pin", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""match_load_pin""" & vbLf
    s = s & ".Component ""component1""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".OuterRadius ""d_inner/2""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""y""" & vbLf
    s = s & ".Yrange ""-6-ph-0.1"", ""-6-ph""" & vbLf
    s = s & ".Xcenter ""0""" & vbLf
    s = s & ".Zcenter ""zc""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "41 - Cylinder - match_load_pin", s
    s = ""
    s = s & "With LumpedElement" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".SetName ""match_Ca""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".SetType ""RLCSerial""" & vbLf
    s = s & ".SetR ""0""" & vbLf
    s = s & ".SetL ""0""" & vbLf
    s = s & ".SetC ""match_Ca_pF*1e-12""" & vbLf
    s = s & ".SetMonitor ""True""" & vbLf
    s = s & ".SetRadius ""0.05""" & vbLf
    s = s & ".SetP1 ""False"", ""d_inner/2"", ""-6-ph-0.05"", ""zc""" & vbLf
    s = s & ".SetP2 ""False"", ""d_outer/2"", ""-6-ph-0.05"", ""zc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "42 - LumpedElement - match_Ca", s
    s = ""
    s = s & "With LumpedElement" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".SetName ""match_Cs""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".SetType ""RLCSerial""" & vbLf
    s = s & ".SetR ""0""" & vbLf
    s = s & ".SetL ""0""" & vbLf
    s = s & ".SetC ""match_Cs_pF*1e-12""" & vbLf
    s = s & ".SetMonitor ""True""" & vbLf
    s = s & ".SetRadius ""0.05""" & vbLf
    s = s & ".SetP1 ""False"", ""0"", ""-6-ph-0.1"", ""zc""" & vbLf
    s = s & ".SetP2 ""False"", ""0"", ""-6-ph-0.3"", ""zc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "43 - LumpedElement - match_Cs", s
    s = ""
    s = s & "With LumpedElement" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".SetName ""match_Lb""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".SetType ""RLCSerial""" & vbLf
    s = s & ".SetR ""0""" & vbLf
    s = s & ".SetL ""match_Lb_nH*1e-9""" & vbLf
    s = s & ".SetC ""0""" & vbLf
    s = s & ".SetMonitor ""True""" & vbLf
    s = s & ".SetRadius ""0.05""" & vbLf
    s = s & ".SetP1 ""False"", ""d_inner/2"", ""-6-ph-0.5"", ""zc""" & vbLf
    s = s & ".SetP2 ""False"", ""d_outer/2"", ""-6-ph-0.5"", ""zc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "44 - LumpedElement - match_Lb", s
    s = ""
    s = s & "With LumpedElement" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".SetName ""match_series_LC""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".SetType ""RLCSerial""" & vbLf
    s = s & ".SetR ""0""" & vbLf
    s = s & ".SetL ""match_Ls_nH*1e-9""" & vbLf
    s = s & ".SetC ""match_Ci_pF*1e-12""" & vbLf
    s = s & ".SetMonitor ""True""" & vbLf
    s = s & ".SetRadius ""0.05""" & vbLf
    s = s & ".SetP1 ""False"", ""0"", ""-6-ph-0.7"", ""zc""" & vbLf
    s = s & ".SetP2 ""False"", ""0"", ""-6-ph-0.9"", ""zc""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "45 - LumpedElement - match_series_LC", s
    s = ""
    s = s & "Pick.ClearAllPicks" & vbLf
    s = s & "Pick.PickFaceFromId ""component1:match_shell"", ""1""" & vbLf
    s = s & "With Port" & vbLf
    s = s & "    .Reset" & vbLf
    s = s & "    .PortNumber ""1""" & vbLf
    s = s & "    .Label """"" & vbLf
    s = s & "    .Folder """"" & vbLf
    s = s & "    .NumberOfModes ""1""" & vbLf
    s = s & "    .AdjustPolarization ""False""" & vbLf
    s = s & "    .PolarizationAngle ""0""" & vbLf
    s = s & "    .ReferencePlaneDistance ""0""" & vbLf
    s = s & "    .TextSize ""50""" & vbLf
    s = s & "    .TextMaxLimit ""0""" & vbLf
    s = s & "    .Coordinates ""Picks""" & vbLf
    s = s & "    .Orientation ""positive""" & vbLf
    s = s & "    .PortOnBound ""False""" & vbLf
    s = s & "    .ClipPickedPortToBound ""False""" & vbLf
    s = s & "    .Xrange ""-d_outer/2-0.5"", ""d_outer/2+0.5""" & vbLf
    s = s & "    .Yrange ""-6-ph-4.2"", ""-6-ph-4.2""" & vbLf
    s = s & "    .Zrange ""zc-d_outer/2-0.5"", ""zc+d_outer/2+0.5""" & vbLf
    s = s & "    .XrangeAdd ""0"", ""0""" & vbLf
    s = s & "    .YrangeAdd ""0"", ""0""" & vbLf
    s = s & "    .ZrangeAdd ""0"", ""0""" & vbLf
    s = s & "    .SingleEnded ""False""" & vbLf
    s = s & "    .WaveguideMonitor ""False""" & vbLf
    s = s & "    .Create" & vbLf
    s = s & "End With" & vbLf
    s = s & "Pick.ClearAllPicks" & vbLf
    AddToHistory "46 - Port", s
    s = ""
    s = s & "With Solver" & vbLf
    s = s & ".Method ""Hexahedral""" & vbLf
    s = s & ".StimulationPort ""All""" & vbLf
    s = s & ".StimulationMode ""All""" & vbLf
    s = s & ".SteadyStateLimit ""-60""" & vbLf
    s = s & ".AutoNormImpedance ""False""" & vbLf
    s = s & ".NormingImpedance ""50""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "47 - Solver", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=2)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""2""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "48 - farfield 2 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=2.25)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""2.25""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "49 - farfield 2.25 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=2.5)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""2.5""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "50 - farfield 2.5 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=2.75)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""2.75""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "51 - farfield 2.75 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=3)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""3""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "52 - farfield 3 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=3.25)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""3.25""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "53 - farfield 3.25 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=3.5)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""3.5""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "54 - farfield 3.5 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=3.75)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""3.75""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "55 - farfield 3.75 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=4)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""4""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "56 - farfield 4 GHz", s
    MsgBox "Patch matching candidate created. Verify port mode, lumped elements and S11 from 2 to 4 GHz."
End Sub
