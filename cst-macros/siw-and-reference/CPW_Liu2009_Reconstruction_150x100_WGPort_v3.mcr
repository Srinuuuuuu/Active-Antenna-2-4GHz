' CST 2026 CONTROL MACRO (.mcr): paper-dimensioned CPW elliptical monopole
' Reference: J. Liu, S. Zhong, K. P. Esselle, APMC 2009, IEEE 5385289
' Published dimensions: Dmax=124, L=90, ellipse=120 x 30, d=4.2,
' r=14, wtop=1, wbot=2.6, w(CPW slot)=3, h1=5, h=50, t=2.3 mm.
' Substrate: eps_r=3.48, hs=1.524 mm. Assumed dielectric tanD=0.0037.
' BOARD=150 x 100: original 124 x 90 conductor footprint is centered in X.
' The exact circular-notch center and curved branch paths are not fully dimensioned
' in the publication text: these are marked as RECONSTRUCTION PARAMETERS.
' Important: CPW is driven by a YMIN 1-mode waveguide port including BOTH grounds.
' No ground bridge, no discrete port, and no backside copper.
' A pure control macro: it calls AddToHistory ONCE to build native replayable entries.
' S11 50-ohm postprocessing and port mode must be checked before interpreting results.
Option Explicit
Sub Main()
    Dim s As String
    StoreParameter "board_L", "150"
    StoreParameter "board_W", "100"
    StoreParameter "Dmax", "124"
    StoreParameter "paper_L", "90"
    StoreParameter "hs", "1.524"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3.48"
    StoreParameter "loss_tan", "0.0037"
    StoreParameter "cx", "board_L/2"
    StoreParameter "a", "120"
    StoreParameter "b", "30"
    StoreParameter "ellipse_rx", "a/2"
    StoreParameter "ellipse_ry", "b/2"
    StoreParameter "ellipse_cy", "paper_L-b/2"
    StoreParameter "r", "14"
    StoreParameter "notch_cy", "62"
    StoreParameter "d", "4.2"
    StoreParameter "wtop", "1"
    StoreParameter "wbot", "2.6"
    StoreParameter "w", "3"
    StoreParameter "h", "50"
    StoreParameter "h1", "5"
    StoreParameter "t", "2.3"
    StoreParameter "branch_w", "1"
    StoreParameter "feed_end_y", "78"
    StoreParameter "launch_xhalf", "11"
    StoreParameter "port_zmin", "-3.5"
    StoreParameter "port_zmax", "6.5"
    s = ""
    s = s & "With Units" & vbLf
    s = s & ".Geometry ""mm""" & vbLf
    s = s & ".Frequency ""ghz""" & vbLf
    s = s & ".Time ""ns""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "01 - units", s
    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""Copper (pure)""" & vbLf
    s = s & ".Type ""Lossy metal""" & vbLf
    s = s & ".Mu ""1""" & vbLf
    s = s & ".Sigma ""5.96e7""" & vbLf
    s = s & ".Colour ""1"", ""0.65"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "02 - copper", s
    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""Reference_eps348""" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".Epsilon ""eps_r""" & vbLf
    s = s & ".Mu ""1""" & vbLf
    s = s & ".TanD ""loss_tan""" & vbLf
    s = s & ".TanDFreq ""0.75""" & vbLf
    s = s & ".Colour ""0.22"", ""0.64"", ""0.32""" & vbLf
    s = s & ".Transparency ""65""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "03 - reference dielectric material", s
    AddToHistory "04 - new component", "Component.New ""ant"""
    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""substrate""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Reference_eps348""" & vbLf
    s = s & ".Xrange ""0"", ""board_L""" & vbLf
    s = s & ".Yrange ""0"", ""board_W""" & vbLf
    s = s & ".Zrange ""0"", ""hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "05 - 150x100 substrate", s
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""elliptical_patch""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx+ellipse_rx*(1.00000000)"", ""ellipse_cy+ellipse_ry*(0.00000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.99785892)"", ""ellipse_cy+ellipse_ry*(0.06540313)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.99144486)"", ""ellipse_cy+ellipse_ry*(0.13052619)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.98078528)"", ""ellipse_cy+ellipse_ry*(0.19509032)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.96592583)"", ""ellipse_cy+ellipse_ry*(0.25881905)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.94693013)"", ""ellipse_cy+ellipse_ry*(0.32143947)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.92387953)"", ""ellipse_cy+ellipse_ry*(0.38268343)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.89687274)"", ""ellipse_cy+ellipse_ry*(0.44228869)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.86602540)"", ""ellipse_cy+ellipse_ry*(0.50000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.83146961)"", ""ellipse_cy+ellipse_ry*(0.55557023)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.79335334)"", ""ellipse_cy+ellipse_ry*(0.60876143)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.75183981)"", ""ellipse_cy+ellipse_ry*(0.65934582)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.70710678)"", ""ellipse_cy+ellipse_ry*(0.70710678)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.65934582)"", ""ellipse_cy+ellipse_ry*(0.75183981)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.60876143)"", ""ellipse_cy+ellipse_ry*(0.79335334)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.55557023)"", ""ellipse_cy+ellipse_ry*(0.83146961)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.50000000)"", ""ellipse_cy+ellipse_ry*(0.86602540)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.44228869)"", ""ellipse_cy+ellipse_ry*(0.89687274)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.38268343)"", ""ellipse_cy+ellipse_ry*(0.92387953)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.32143947)"", ""ellipse_cy+ellipse_ry*(0.94693013)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.25881905)"", ""ellipse_cy+ellipse_ry*(0.96592583)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.19509032)"", ""ellipse_cy+ellipse_ry*(0.98078528)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.13052619)"", ""ellipse_cy+ellipse_ry*(0.99144486)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.06540313)"", ""ellipse_cy+ellipse_ry*(0.99785892)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.00000000)"", ""ellipse_cy+ellipse_ry*(1.00000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.06540313)"", ""ellipse_cy+ellipse_ry*(0.99785892)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.13052619)"", ""ellipse_cy+ellipse_ry*(0.99144486)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.19509032)"", ""ellipse_cy+ellipse_ry*(0.98078528)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.25881905)"", ""ellipse_cy+ellipse_ry*(0.96592583)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.32143947)"", ""ellipse_cy+ellipse_ry*(0.94693013)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.38268343)"", ""ellipse_cy+ellipse_ry*(0.92387953)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.44228869)"", ""ellipse_cy+ellipse_ry*(0.89687274)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.50000000)"", ""ellipse_cy+ellipse_ry*(0.86602540)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.55557023)"", ""ellipse_cy+ellipse_ry*(0.83146961)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.60876143)"", ""ellipse_cy+ellipse_ry*(0.79335334)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.65934582)"", ""ellipse_cy+ellipse_ry*(0.75183981)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.70710678)"", ""ellipse_cy+ellipse_ry*(0.70710678)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.75183981)"", ""ellipse_cy+ellipse_ry*(0.65934582)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.79335334)"", ""ellipse_cy+ellipse_ry*(0.60876143)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.83146961)"", ""ellipse_cy+ellipse_ry*(0.55557023)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.86602540)"", ""ellipse_cy+ellipse_ry*(0.50000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.89687274)"", ""ellipse_cy+ellipse_ry*(0.44228869)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.92387953)"", ""ellipse_cy+ellipse_ry*(0.38268343)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.94693013)"", ""ellipse_cy+ellipse_ry*(0.32143947)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.96592583)"", ""ellipse_cy+ellipse_ry*(0.25881905)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.98078528)"", ""ellipse_cy+ellipse_ry*(0.19509032)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.99144486)"", ""ellipse_cy+ellipse_ry*(0.13052619)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.99785892)"", ""ellipse_cy+ellipse_ry*(0.06540313)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-1.00000000)"", ""ellipse_cy+ellipse_ry*(0.00000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.99785892)"", ""ellipse_cy+ellipse_ry*(-0.06540313)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.99144486)"", ""ellipse_cy+ellipse_ry*(-0.13052619)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.98078528)"", ""ellipse_cy+ellipse_ry*(-0.19509032)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.96592583)"", ""ellipse_cy+ellipse_ry*(-0.25881905)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.94693013)"", ""ellipse_cy+ellipse_ry*(-0.32143947)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.92387953)"", ""ellipse_cy+ellipse_ry*(-0.38268343)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.89687274)"", ""ellipse_cy+ellipse_ry*(-0.44228869)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.86602540)"", ""ellipse_cy+ellipse_ry*(-0.50000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.83146961)"", ""ellipse_cy+ellipse_ry*(-0.55557023)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.79335334)"", ""ellipse_cy+ellipse_ry*(-0.60876143)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.75183981)"", ""ellipse_cy+ellipse_ry*(-0.65934582)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.70710678)"", ""ellipse_cy+ellipse_ry*(-0.70710678)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.65934582)"", ""ellipse_cy+ellipse_ry*(-0.75183981)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.60876143)"", ""ellipse_cy+ellipse_ry*(-0.79335334)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.55557023)"", ""ellipse_cy+ellipse_ry*(-0.83146961)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.50000000)"", ""ellipse_cy+ellipse_ry*(-0.86602540)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.44228869)"", ""ellipse_cy+ellipse_ry*(-0.89687274)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.38268343)"", ""ellipse_cy+ellipse_ry*(-0.92387953)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.32143947)"", ""ellipse_cy+ellipse_ry*(-0.94693013)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.25881905)"", ""ellipse_cy+ellipse_ry*(-0.96592583)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.19509032)"", ""ellipse_cy+ellipse_ry*(-0.98078528)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.13052619)"", ""ellipse_cy+ellipse_ry*(-0.99144486)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.06540313)"", ""ellipse_cy+ellipse_ry*(-0.99785892)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(-0.00000000)"", ""ellipse_cy+ellipse_ry*(-1.00000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.06540313)"", ""ellipse_cy+ellipse_ry*(-0.99785892)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.13052619)"", ""ellipse_cy+ellipse_ry*(-0.99144486)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.19509032)"", ""ellipse_cy+ellipse_ry*(-0.98078528)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.25881905)"", ""ellipse_cy+ellipse_ry*(-0.96592583)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.32143947)"", ""ellipse_cy+ellipse_ry*(-0.94693013)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.38268343)"", ""ellipse_cy+ellipse_ry*(-0.92387953)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.44228869)"", ""ellipse_cy+ellipse_ry*(-0.89687274)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.50000000)"", ""ellipse_cy+ellipse_ry*(-0.86602540)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.55557023)"", ""ellipse_cy+ellipse_ry*(-0.83146961)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.60876143)"", ""ellipse_cy+ellipse_ry*(-0.79335334)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.65934582)"", ""ellipse_cy+ellipse_ry*(-0.75183981)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.70710678)"", ""ellipse_cy+ellipse_ry*(-0.70710678)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.75183981)"", ""ellipse_cy+ellipse_ry*(-0.65934582)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.79335334)"", ""ellipse_cy+ellipse_ry*(-0.60876143)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.83146961)"", ""ellipse_cy+ellipse_ry*(-0.55557023)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.86602540)"", ""ellipse_cy+ellipse_ry*(-0.50000000)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.89687274)"", ""ellipse_cy+ellipse_ry*(-0.44228869)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.92387953)"", ""ellipse_cy+ellipse_ry*(-0.38268343)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.94693013)"", ""ellipse_cy+ellipse_ry*(-0.32143947)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.96592583)"", ""ellipse_cy+ellipse_ry*(-0.25881905)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.98078528)"", ""ellipse_cy+ellipse_ry*(-0.19509032)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.99144486)"", ""ellipse_cy+ellipse_ry*(-0.13052619)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(0.99785892)"", ""ellipse_cy+ellipse_ry*(-0.06540313)""" & vbLf
    s = s & ".LineTo ""cx+ellipse_rx*(1.00000000)"", ""ellipse_cy+ellipse_ry*(-0.00000000)""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "06 - paper 120 x 30 elliptical patch", s
    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""notch_tool""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Vacuum""" & vbLf
    s = s & ".OuterRadius ""r""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""z""" & vbLf
    s = s & ".Zrange ""hs-0.2"", ""hs+tc+0.2""" & vbLf
    s = s & ".Xcenter ""cx""" & vbLf
    s = s & ".Ycenter ""notch_cy""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "07 - circular recess tool r=14", s
    AddToHistory "08 - subtract radiator circular recess", "Solid.Subtract ""ant:elliptical_patch"", ""ant:notch_tool"""
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""cpw_taper""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-wbot/2"", ""0""" & vbLf
    s = s & ".LineTo ""cx+wbot/2"", ""0""" & vbLf
    s = s & ".LineTo ""cx+wtop/2"", ""h""" & vbLf
    s = s & ".LineTo ""cx-wtop/2"", ""h""" & vbLf
    s = s & ".LineTo ""cx-wbot/2"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "09 - 50-to-100-ohm tapered CPW signal strip", s
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""central_branch""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-wtop/2"", ""h-0.1""" & vbLf
    s = s & ".LineTo ""cx+wtop/2"", ""h-0.1""" & vbLf
    s = s & ".LineTo ""cx+wtop/2"", ""feed_end_y""" & vbLf
    s = s & ".LineTo ""cx-wtop/2"", ""feed_end_y""" & vbLf
    s = s & ".LineTo ""cx-wtop/2"", ""h-0.1""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "10 - central feed branch", s
    AddToHistory "11 - join tapered feed and central connection", "Solid.Add ""ant:cpw_taper"", ""ant:central_branch"""
    AddToHistory "12 - join central conductor to elliptical patch", "Solid.Add ""ant:elliptical_patch"", ""ant:cpw_taper"""
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""feed_arc_right""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx+(0.3500+(0.000)*(d-4.2))+branch_w/2"", ""52.000""" & vbLf
    s = s & ".LineTo ""cx+(0.8000+(0.000)*(d-4.2))+branch_w/2"", ""53.800""" & vbLf
    s = s & ".LineTo ""cx+(1.7500+(0.030)*(d-4.2))+branch_w/2"", ""55.200""" & vbLf
    s = s & ".LineTo ""cx+(3.5000+(0.070)*(d-4.2))+branch_w/2"", ""55.800""" & vbLf
    s = s & ".LineTo ""cx+(5.2000+(0.130)*(d-4.2))+branch_w/2"", ""56.500""" & vbLf
    s = s & ".LineTo ""cx+(7.0000+(0.180)*(d-4.2))+branch_w/2"", ""58.000""" & vbLf
    s = s & ".LineTo ""cx+(8.6000+(0.170)*(d-4.2))+branch_w/2"", ""60.000""" & vbLf
    s = s & ".LineTo ""cx+(10.0000+(0.120)*(d-4.2))+branch_w/2"", ""62.400""" & vbLf
    s = s & ".LineTo ""cx+(12.0000+(0.060)*(d-4.2))+branch_w/2"", ""65.300""" & vbLf
    s = s & ".LineTo ""cx+(14.5000+(0.000)*(d-4.2))+branch_w/2"", ""68.500""" & vbLf
    s = s & ".LineTo ""cx+(14.5000+(0.000)*(d-4.2))-branch_w/2"", ""68.500""" & vbLf
    s = s & ".LineTo ""cx+(12.0000+(0.060)*(d-4.2))-branch_w/2"", ""65.300""" & vbLf
    s = s & ".LineTo ""cx+(10.0000+(0.120)*(d-4.2))-branch_w/2"", ""62.400""" & vbLf
    s = s & ".LineTo ""cx+(8.6000+(0.170)*(d-4.2))-branch_w/2"", ""60.000""" & vbLf
    s = s & ".LineTo ""cx+(7.0000+(0.180)*(d-4.2))-branch_w/2"", ""58.000""" & vbLf
    s = s & ".LineTo ""cx+(5.2000+(0.130)*(d-4.2))-branch_w/2"", ""56.500""" & vbLf
    s = s & ".LineTo ""cx+(3.5000+(0.070)*(d-4.2))-branch_w/2"", ""55.800""" & vbLf
    s = s & ".LineTo ""cx+(1.7500+(0.030)*(d-4.2))-branch_w/2"", ""55.200""" & vbLf
    s = s & ".LineTo ""cx+(0.8000+(0.000)*(d-4.2))-branch_w/2"", ""53.800""" & vbLf
    s = s & ".LineTo ""cx+(0.3500+(0.000)*(d-4.2))-branch_w/2"", ""52.000""" & vbLf
    s = s & ".LineTo ""cx+(0.3500+(0.000)*(d-4.2))+branch_w/2"", ""52.000""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "13 - right curved 1mm feed branch (approximation)", s
    AddToHistory "14 - join right arc to common signal", "Solid.Add ""ant:elliptical_patch"", ""ant:feed_arc_right"""
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""feed_arc_left""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-(0.3500+(0.000)*(d-4.2))+branch_w/2"", ""52.000""" & vbLf
    s = s & ".LineTo ""cx-(0.8000+(0.000)*(d-4.2))+branch_w/2"", ""53.800""" & vbLf
    s = s & ".LineTo ""cx-(1.7500+(0.030)*(d-4.2))+branch_w/2"", ""55.200""" & vbLf
    s = s & ".LineTo ""cx-(3.5000+(0.070)*(d-4.2))+branch_w/2"", ""55.800""" & vbLf
    s = s & ".LineTo ""cx-(5.2000+(0.130)*(d-4.2))+branch_w/2"", ""56.500""" & vbLf
    s = s & ".LineTo ""cx-(7.0000+(0.180)*(d-4.2))+branch_w/2"", ""58.000""" & vbLf
    s = s & ".LineTo ""cx-(8.6000+(0.170)*(d-4.2))+branch_w/2"", ""60.000""" & vbLf
    s = s & ".LineTo ""cx-(10.0000+(0.120)*(d-4.2))+branch_w/2"", ""62.400""" & vbLf
    s = s & ".LineTo ""cx-(12.0000+(0.060)*(d-4.2))+branch_w/2"", ""65.300""" & vbLf
    s = s & ".LineTo ""cx-(14.5000+(0.000)*(d-4.2))+branch_w/2"", ""68.500""" & vbLf
    s = s & ".LineTo ""cx-(14.5000+(0.000)*(d-4.2))-branch_w/2"", ""68.500""" & vbLf
    s = s & ".LineTo ""cx-(12.0000+(0.060)*(d-4.2))-branch_w/2"", ""65.300""" & vbLf
    s = s & ".LineTo ""cx-(10.0000+(0.120)*(d-4.2))-branch_w/2"", ""62.400""" & vbLf
    s = s & ".LineTo ""cx-(8.6000+(0.170)*(d-4.2))-branch_w/2"", ""60.000""" & vbLf
    s = s & ".LineTo ""cx-(7.0000+(0.180)*(d-4.2))-branch_w/2"", ""58.000""" & vbLf
    s = s & ".LineTo ""cx-(5.2000+(0.130)*(d-4.2))-branch_w/2"", ""56.500""" & vbLf
    s = s & ".LineTo ""cx-(3.5000+(0.070)*(d-4.2))-branch_w/2"", ""55.800""" & vbLf
    s = s & ".LineTo ""cx-(1.7500+(0.030)*(d-4.2))-branch_w/2"", ""55.200""" & vbLf
    s = s & ".LineTo ""cx-(0.8000+(0.000)*(d-4.2))-branch_w/2"", ""53.800""" & vbLf
    s = s & ".LineTo ""cx-(0.3500+(0.000)*(d-4.2))-branch_w/2"", ""52.000""" & vbLf
    s = s & ".LineTo ""cx-(0.3500+(0.000)*(d-4.2))+branch_w/2"", ""52.000""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "15 - left curved 1mm feed branch (approximation)", s
    AddToHistory "16 - join left arc to common signal", "Solid.Add ""ant:elliptical_patch"", ""ant:feed_arc_left"""
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground_left""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-Dmax/2"", ""0""" & vbLf
    s = s & ".LineTo ""cx-wbot/2-w"", ""0""" & vbLf
    s = s & ".LineTo ""cx-wbot/2-w"", ""h1""" & vbLf
    s = s & ".LineTo ""cx-wtop/2-w"", ""h""" & vbLf
    s = s & ".LineTo ""cx-5.1"", ""h""" & vbLf
    s = s & ".LineTo ""cx-Dmax/2"", ""h1""" & vbLf
    s = s & ".LineTo ""cx-Dmax/2"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "17 - left ground trapezoid 124mm base", s
    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground_right""" & vbLf
    s = s & ".Component ""ant""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx+wbot/2+w"", ""0""" & vbLf
    s = s & ".LineTo ""cx+Dmax/2"", ""0""" & vbLf
    s = s & ".LineTo ""cx+Dmax/2"", ""h1""" & vbLf
    s = s & ".LineTo ""cx+5.1"", ""h""" & vbLf
    s = s & ".LineTo ""cx+wtop/2+w"", ""h""" & vbLf
    s = s & ".LineTo ""cx+wbot/2+w"", ""h1""" & vbLf
    s = s & ".LineTo ""cx+wbot/2+w"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "18 - right ground trapezoid 124mm base", s
    s = ""
    s = s & "With Background" & vbLf
    s = s & ".ResetBackground" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".XminSpace ""100""" & vbLf
    s = s & ".XmaxSpace ""100""" & vbLf
    s = s & ".YminSpace ""0""" & vbLf
    s = s & ".YmaxSpace ""100""" & vbLf
    s = s & ".ZminSpace ""100""" & vbLf
    s = s & ".ZmaxSpace ""100""" & vbLf
    s = s & ".ApplyInAllDirections ""False""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "19 - background and boundary space", s
    s = ""
    s = s & "With Boundary" & vbLf
    s = s & ".Xmin ""expanded open""" & vbLf
    s = s & ".Xmax ""expanded open""" & vbLf
    s = s & ".Ymin ""open""" & vbLf
    s = s & ".Ymax ""expanded open""" & vbLf
    s = s & ".Zmin ""expanded open""" & vbLf
    s = s & ".Zmax ""expanded open""" & vbLf
    s = s & ".Xsymmetry ""none""" & vbLf
    s = s & ".Ysymmetry ""none""" & vbLf
    s = s & ".Zsymmetry ""none""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "20 - open boundaries except CPW port face", s
    s = ""
    s = s & "With Port" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".PortNumber ""1""" & vbLf
    s = s & ".Label ""CPW excitation""" & vbLf
    s = s & ".Folder """"" & vbLf
    s = s & ".NumberOfModes ""1""" & vbLf
    s = s & ".AdjustPolarization False" & vbLf
    s = s & ".PolarizationAngle ""0""" & vbLf
    s = s & ".ReferencePlaneDistance ""0""" & vbLf
    s = s & ".TextSize ""50""" & vbLf
    s = s & ".TextMaxLimit ""1""" & vbLf
    s = s & ".Coordinates ""Free""" & vbLf
    s = s & ".Orientation ""ymin""" & vbLf
    s = s & ".PortOnBound ""True""" & vbLf
    s = s & ".ClipPickedPortToBound ""False""" & vbLf
    s = s & ".Xrange ""cx-launch_xhalf"", ""cx+launch_xhalf""" & vbLf
    s = s & ".Yrange ""0"", ""0""" & vbLf
    s = s & ".Zrange ""port_zmin"", ""port_zmax""" & vbLf
    s = s & ".XrangeAdd ""0"", ""0""" & vbLf
    s = s & ".YrangeAdd ""0"", ""0""" & vbLf
    s = s & ".ZrangeAdd ""0"", ""0""" & vbLf
    s = s & ".SingleEnded ""False""" & vbLf
    s = s & ".WaveguideMonitor ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "21 - waveguide port 1 CPW 1 mode at ymin", s
    AddToHistory "22 - solver frequency range", "Solver.FrequencyRange ""0.42"", ""1.15"""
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
    AddToHistory "23 - farfield at 0.50 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.55)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.55""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "24 - farfield at 0.55 GHz", s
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
    AddToHistory "25 - farfield at 0.60 GHz", s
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
    AddToHistory "26 - farfield at 0.65 GHz", s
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
    AddToHistory "27 - farfield at 0.70 GHz", s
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
    AddToHistory "28 - farfield at 0.80 GHz", s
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
    AddToHistory "29 - farfield at 0.90 GHz", s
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
    AddToHistory "30 - farfield at 1.00 GHz", s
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
    AddToHistory "31 - farfield at 1.05 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""surface current (f=0.60)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Surfacecurrent""" & vbLf
    s = s & ".MonitorValue ""0.60""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "32 - current at 0.60 GHz", s
    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""surface current (f=0.85)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Surfacecurrent""" & vbLf
    s = s & ".MonitorValue ""0.85""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "33 - current at 0.85 GHz", s
    MsgBox "CPW paper-dimensioned reconstruction built. CHECK CPW port mode and 50-ohm renormalization before solving."
End Sub
