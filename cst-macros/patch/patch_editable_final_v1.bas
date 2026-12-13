' Patch Editable v2: parametric rebuild of the stub-coupled patch with SMA edge feed
' Run this in a NEW, EMPTY CST time-domain project (units mm / GHz / ns).
' Every modelling step is added to the History List through AddToHistory,
' so the Parameter List, Parameter Sweep and Optimizer all work on it.
' Starting values = optimizer result of run 20 (S11 about -10 dB over 2.2-3.7 GHz).

Sub Main ()
    Dim sCmd As String

    ChangeSolverType "HF Time Domain"

    StoreParameter "board_x", "65"
    StoreParameter "board_y", "65"
    StoreParameter "h", "15"
    StoreParameter "hs", "2.4"
    StoreParameter "tc", "0.035"
    StoreParameter "l0", "23.8496"
    StoreParameter "l3", "5"
    StoreParameter "w1", "1.2"
    StoreParameter "w3", "3"
    StoreParameter "g1", "1.2"
    StoreParameter "g2", "2"
    StoreParameter "patch_y0", "9.39932"
    StoreParameter "via_r", "0.6"
    StoreParameter "via_y", "g1+via_r"
    StoreParameter "d_inner", "1.27"
    StoreParameter "d_outer", "4.1"
    StoreParameter "ph", "10"
    StoreParameter "L_pin", "5"
    StoreParameter "zc", "h+tc/2+d_inner/2"

    sCmd = ""
    sCmd = sCmd & "With Units" & vbLf
    sCmd = sCmd & "    .Geometry ""mm""" & vbLf
    sCmd = sCmd & "    .Frequency ""ghz""" & vbLf
    sCmd = sCmd & "    .Time ""ns""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define units", sCmd

    sCmd = ""
    sCmd = sCmd & "Solver.FrequencyRange ""1.5"", ""5.0""" & vbLf
    AddToHistory "define frequency range", sCmd

    sCmd = ""
    sCmd = sCmd & "With Material" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Type ""Lossy metal""" & vbLf
    sCmd = sCmd & "    .Mu ""1.0""" & vbLf
    sCmd = sCmd & "    .Sigma ""5.96e7""" & vbLf
    sCmd = sCmd & "    .Colour ""1.0"", ""0.6"", ""0.0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define material: Copper (pure)", sCmd

    sCmd = ""
    sCmd = sCmd & "With Material" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""FR4""" & vbLf
    sCmd = sCmd & "    .Folder """"" & vbLf
    sCmd = sCmd & "    .FrqType ""all""" & vbLf
    sCmd = sCmd & "    .Type ""Normal""" & vbLf
    sCmd = sCmd & "    .SetMaterialUnit ""GHz"", ""mm""" & vbLf
    sCmd = sCmd & "    .Epsilon ""4.4""" & vbLf
    sCmd = sCmd & "    .Mu ""1.0""" & vbLf
    sCmd = sCmd & "    .Kappa ""0.0""" & vbLf
    sCmd = sCmd & "    .TanD ""0.02""" & vbLf
    sCmd = sCmd & "    .TanDFreq ""3.0""" & vbLf
    sCmd = sCmd & "    .TanDGiven ""True""" & vbLf
    sCmd = sCmd & "    .TanDModel ""ConstTanD""" & vbLf
    sCmd = sCmd & "    .DispModelEps ""None""" & vbLf
    sCmd = sCmd & "    .DispModelMu ""None""" & vbLf
    sCmd = sCmd & "    .UseGeneralDispersionEps ""False""" & vbLf
    sCmd = sCmd & "    .UseGeneralDispersionMu ""False""" & vbLf
    sCmd = sCmd & "    .Colour ""0.2"", ""0.6"", ""0.2""" & vbLf
    sCmd = sCmd & "    .Wireframe ""False""" & vbLf
    sCmd = sCmd & "    .Transparency ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define material: FR4", sCmd

    sCmd = ""
    sCmd = sCmd & "With Material" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""PTFE (loss free)""" & vbLf
    sCmd = sCmd & "    .Folder """"" & vbLf
    sCmd = sCmd & "    .FrqType ""all""" & vbLf
    sCmd = sCmd & "    .Type ""Normal""" & vbLf
    sCmd = sCmd & "    .SetMaterialUnit ""GHz"", ""mm""" & vbLf
    sCmd = sCmd & "    .Epsilon ""2.1""" & vbLf
    sCmd = sCmd & "    .Mu ""1.0""" & vbLf
    sCmd = sCmd & "    .Kappa ""0.0""" & vbLf
    sCmd = sCmd & "    .TanD ""0.0""" & vbLf
    sCmd = sCmd & "    .TanDFreq ""0.0""" & vbLf
    sCmd = sCmd & "    .TanDGiven ""False""" & vbLf
    sCmd = sCmd & "    .TanDModel ""ConstTanD""" & vbLf
    sCmd = sCmd & "    .DispModelEps ""None""" & vbLf
    sCmd = sCmd & "    .DispModelMu ""None""" & vbLf
    sCmd = sCmd & "    .UseGeneralDispersionEps ""False""" & vbLf
    sCmd = sCmd & "    .UseGeneralDispersionMu ""False""" & vbLf
    sCmd = sCmd & "    .Colour ""0.75"", ""0.95"", ""0.85""" & vbLf
    sCmd = sCmd & "    .Wireframe ""False""" & vbLf
    sCmd = sCmd & "    .Transparency ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define material: PTFE (loss free)", sCmd

    sCmd = ""
    sCmd = sCmd & "Component.New ""component1""" & vbLf
    AddToHistory "new component: component1", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""ground""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6"", ""board_y""" & vbLf
    sCmd = sCmd & "    .Zrange ""-1"", ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:ground", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""substrate""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""FR4""" & vbLf
    sCmd = sCmd & "    .Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""-5"", ""board_y""" & vbLf
    sCmd = sCmd & "    .Zrange ""h-hs"", ""h""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:substrate", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""sidewall""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-board_x/2"", ""board_x/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6"", ""-5.5""" & vbLf
    sCmd = sCmd & "    .Zrange ""0"", ""h-0.3""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:sidewall", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""patch""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-l0/2"", ""l0/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""patch_y0"", ""patch_y0+l0""" & vbLf
    sCmd = sCmd & "    .Zrange ""h"", ""h+tc""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:patch", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""stub_stem""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-w1/2"", ""w1/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""g1"", ""patch_y0-g2-w3""" & vbLf
    sCmd = sCmd & "    .Zrange ""h-hs-tc"", ""h-hs""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:stub_stem", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""stub_crossbar""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-l3/2"", ""l3/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""patch_y0-g2-w3"", ""patch_y0-g2""" & vbLf
    sCmd = sCmd & "    .Zrange ""h-hs-tc"", ""h-hs""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:stub_crossbar", sCmd

    sCmd = ""
    sCmd = sCmd & "With Brick" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""strip""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .Xrange ""-via_r"", ""via_r""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6"", ""via_y+via_r""" & vbLf
    sCmd = sCmd & "    .Zrange ""h"", ""h+tc""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define brick: component1:strip", sCmd

    sCmd = ""
    sCmd = sCmd & "With Cylinder" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""via""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .OuterRadius ""via_r""" & vbLf
    sCmd = sCmd & "    .InnerRadius ""0""" & vbLf
    sCmd = sCmd & "    .Axis ""z""" & vbLf
    sCmd = sCmd & "    .Zrange ""h-hs-tc"", ""h+tc""" & vbLf
    sCmd = sCmd & "    .Xcenter ""0""" & vbLf
    sCmd = sCmd & "    .Ycenter ""via_y""" & vbLf
    sCmd = sCmd & "    .Segments ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define cylinder: component1:via", sCmd

    sCmd = ""
    sCmd = sCmd & "Solid.Insert ""component1:substrate"", ""component1:via""" & vbLf
    AddToHistory "boolean insert shapes: component1:substrate, component1:via", sCmd

    sCmd = ""
    sCmd = sCmd & "With Cylinder" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""coax_pin""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""Copper (pure)""" & vbLf
    sCmd = sCmd & "    .OuterRadius ""d_inner/2""" & vbLf
    sCmd = sCmd & "    .InnerRadius ""0""" & vbLf
    sCmd = sCmd & "    .Axis ""y""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6-ph"", ""-6+L_pin""" & vbLf
    sCmd = sCmd & "    .Xcenter ""0""" & vbLf
    sCmd = sCmd & "    .Zcenter ""zc""" & vbLf
    sCmd = sCmd & "    .Segments ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define cylinder: component1:coax_pin", sCmd

    sCmd = ""
    sCmd = sCmd & "With Cylinder" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""coax_ptfe""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""PTFE (loss free)""" & vbLf
    sCmd = sCmd & "    .OuterRadius ""d_outer/2""" & vbLf
    sCmd = sCmd & "    .InnerRadius ""d_inner/2""" & vbLf
    sCmd = sCmd & "    .Axis ""y""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6-ph"", ""-6""" & vbLf
    sCmd = sCmd & "    .Xcenter ""0""" & vbLf
    sCmd = sCmd & "    .Zcenter ""zc""" & vbLf
    sCmd = sCmd & "    .Segments ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define cylinder: component1:coax_ptfe", sCmd

    sCmd = ""
    sCmd = sCmd & "With Cylinder" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .Name ""coax_shell""" & vbLf
    sCmd = sCmd & "    .Component ""component1""" & vbLf
    sCmd = sCmd & "    .Material ""PEC""" & vbLf
    sCmd = sCmd & "    .OuterRadius ""d_outer/2+1""" & vbLf
    sCmd = sCmd & "    .InnerRadius ""d_outer/2""" & vbLf
    sCmd = sCmd & "    .Axis ""y""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6-ph"", ""-6""" & vbLf
    sCmd = sCmd & "    .Xcenter ""0""" & vbLf
    sCmd = sCmd & "    .Zcenter ""zc""" & vbLf
    sCmd = sCmd & "    .Segments ""0""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define cylinder: component1:coax_shell", sCmd

    sCmd = ""
    sCmd = sCmd & "With Boundary" & vbLf
    sCmd = sCmd & "    .Xmin ""expanded open""" & vbLf
    sCmd = sCmd & "    .Xmax ""expanded open""" & vbLf
    sCmd = sCmd & "    .Ymin ""expanded open""" & vbLf
    sCmd = sCmd & "    .Ymax ""expanded open""" & vbLf
    sCmd = sCmd & "    .Zmin ""expanded open""" & vbLf
    sCmd = sCmd & "    .Zmax ""expanded open""" & vbLf
    sCmd = sCmd & "    .Xsymmetry ""none""" & vbLf
    sCmd = sCmd & "    .Ysymmetry ""none""" & vbLf
    sCmd = sCmd & "    .Zsymmetry ""none""" & vbLf
    sCmd = sCmd & "    .ApplyInAllDirections ""False""" & vbLf
    sCmd = sCmd & "    .OpenAddSpaceFactor ""0.5""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define boundaries", sCmd

    sCmd = ""
    sCmd = sCmd & "With Port" & vbLf
    sCmd = sCmd & "    .Reset" & vbLf
    sCmd = sCmd & "    .PortNumber ""1""" & vbLf
    sCmd = sCmd & "    .Label """"" & vbLf
    sCmd = sCmd & "    .Folder """"" & vbLf
    sCmd = sCmd & "    .NumberOfModes ""1""" & vbLf
    sCmd = sCmd & "    .AdjustPolarization ""False""" & vbLf
    sCmd = sCmd & "    .PolarizationAngle ""0.0""" & vbLf
    sCmd = sCmd & "    .ReferencePlaneDistance ""0""" & vbLf
    sCmd = sCmd & "    .TextSize ""50""" & vbLf
    sCmd = sCmd & "    .TextMaxLimit ""0""" & vbLf
    sCmd = sCmd & "    .Coordinates ""Free""" & vbLf
    sCmd = sCmd & "    .Orientation ""positive""" & vbLf
    sCmd = sCmd & "    .PortOnBound ""False""" & vbLf
    sCmd = sCmd & "    .ClipPickedPortToBound ""False""" & vbLf
    sCmd = sCmd & "    .Xrange ""-d_outer/2"", ""d_outer/2""" & vbLf
    sCmd = sCmd & "    .Yrange ""-6-ph"", ""-6-ph""" & vbLf
    sCmd = sCmd & "    .Zrange ""zc-d_outer/2"", ""zc+d_outer/2""" & vbLf
    sCmd = sCmd & "    .XrangeAdd ""0.0"", ""0.0""" & vbLf
    sCmd = sCmd & "    .YrangeAdd ""0.0"", ""0.0""" & vbLf
    sCmd = sCmd & "    .ZrangeAdd ""0.0"", ""0.0""" & vbLf
    sCmd = sCmd & "    .SingleEnded ""False""" & vbLf
    sCmd = sCmd & "    .WaveguideMonitor ""False""" & vbLf
    sCmd = sCmd & "    .Create" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define port: 1", sCmd

    sCmd = ""
    sCmd = sCmd & "With Background" & vbLf
    sCmd = sCmd & "    .Type ""Normal""" & vbLf
    sCmd = sCmd & "    .Epsilon ""1.0""" & vbLf
    sCmd = sCmd & "    .Mu ""1.0""" & vbLf
    sCmd = sCmd & "    .XminSpace ""0.0""" & vbLf
    sCmd = sCmd & "    .XmaxSpace ""0.0""" & vbLf
    sCmd = sCmd & "    .YminSpace ""0.0""" & vbLf
    sCmd = sCmd & "    .YmaxSpace ""0.0""" & vbLf
    sCmd = sCmd & "    .ZminSpace ""0.0""" & vbLf
    sCmd = sCmd & "    .ZmaxSpace ""0.0""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define background", sCmd

    sCmd = ""
    sCmd = sCmd & "With Mesh" & vbLf
    sCmd = sCmd & "    .MeshType ""PBA""" & vbLf
    sCmd = sCmd & "    .MergeThinPECLayerFixpoints ""True""" & vbLf
    sCmd = sCmd & "    .RatioLimit ""20""" & vbLf
    sCmd = sCmd & "    .AutomeshRefineAtPecLines ""True"", ""6""" & vbLf
    sCmd = sCmd & "    .FPBAAvoidNonRegUnite ""True""" & vbLf
    sCmd = sCmd & "    .ConsiderSpaceForLowerMeshLimit ""False""" & vbLf
    sCmd = sCmd & "    .MinimumStepNumber ""5""" & vbLf
    sCmd = sCmd & "    .AnisotropicCurvatureRefinement ""True""" & vbLf
    sCmd = sCmd & "    .AnisotropicCurvatureRefinementFSM ""True""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    sCmd = sCmd & "With MeshSettings" & vbLf
    sCmd = sCmd & "    .SetMeshType ""Hex""" & vbLf
    sCmd = sCmd & "    .Set ""RatioLimitGeometry"", ""20""" & vbLf
    sCmd = sCmd & "    .Set ""EdgeRefinementOn"", ""1""" & vbLf
    sCmd = sCmd & "    .Set ""EdgeRefinementRatio"", ""6""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define mesh settings", sCmd

    sCmd = ""
    sCmd = sCmd & "Mesh.SetCreator ""High Frequency""" & vbLf
    sCmd = sCmd & "With Solver" & vbLf
    sCmd = sCmd & "    .Method ""Hexahedral""" & vbLf
    sCmd = sCmd & "    .StimulationPort ""All""" & vbLf
    sCmd = sCmd & "    .StimulationMode ""All""" & vbLf
    sCmd = sCmd & "    .SteadyStateLimit ""-40""" & vbLf
    sCmd = sCmd & "    .MeshAdaption ""False""" & vbLf
    sCmd = sCmd & "    .AutoNormImpedance ""False""" & vbLf
    sCmd = sCmd & "    .NormingImpedance ""50""" & vbLf
    sCmd = sCmd & "    .CalculateModesOnly ""False""" & vbLf
    sCmd = sCmd & "    .SParaSymmetry ""False""" & vbLf
    sCmd = sCmd & "    .StoreTDResultsInCache ""False""" & vbLf
    sCmd = sCmd & "    .RunDiscretizerOnly ""False""" & vbLf
    sCmd = sCmd & "    .FullDeembedding ""False""" & vbLf
    sCmd = sCmd & "    .SuperimposePLWExcitation ""False""" & vbLf
    sCmd = sCmd & "    .UseSensitivityAnalysis ""False""" & vbLf
    sCmd = sCmd & "End With" & vbLf
    AddToHistory "define time domain solver parameters", sCmd

    Dim fr As Variant, i As Integer
    fr = Array("2.5", "3", "3.5", "4")
    For i = LBound(fr) To UBound(fr)
        sCmd = ""
        sCmd = sCmd & "With Monitor" & vbLf
        sCmd = sCmd & "    .Reset" & vbLf
        sCmd = sCmd & "    .Name ""farfield (f=" & fr(i) & ")""" & vbLf
        sCmd = sCmd & "    .Domain ""Frequency""" & vbLf
        sCmd = sCmd & "    .FieldType ""Farfield""" & vbLf
        sCmd = sCmd & "    .MonitorValue """ & fr(i) & """" & vbLf
        sCmd = sCmd & "    .ExportFarfieldSource ""False""" & vbLf
        sCmd = sCmd & "    .Create" & vbLf
        sCmd = sCmd & "End With" & vbLf
        AddToHistory "define monitor: farfield (f=" & fr(i) & ")", sCmd
    Next i

    Plot.ZoomToStructure
End Sub
