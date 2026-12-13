' DIAGNOSTIC v2 — transverse CPW feed port, same radiator/ground as v1
' INSPIRATION: J. Liu, S. Zhong, K. P. Esselle, APMC 2009, 520 MHz simulated VSWR<=2
' This is a research-inspired ADAPTATION, NOT a validated reproduction or a claim of passband.
' Paper: ellipse major axis 120 mm; coplanar trapezoidal ground, tapered CPW, trident feed.
' Our adaptation: larger 150x100 board, continuous backside-free CPW, optimized via CST.
' Run ONCE in a FRESH High Frequency project as .mcr control macro, never .mcs.
' Parameters are stored before native CST history; parameter updates replay native commands only.
' All coordinates in mm; planar copper on top of substrate; impedance reference 50 ohm.
' Geometry: X=150, Y=100, substrate Z=0..hs. All copper at Z=hs..hs+tc.
' IMPORTANT: Diagnostic-only, testing a transverse CPW-gap discrete port versus v1's longitudinal port.
' This is an equivalent lumped SOURCE PORT across the CPW gap, not a passive matching component.
Option Explicit
Sub Main()
    Dim s As String
    StoreParameter "board_L", "150"
    StoreParameter "board_W", "100"
    StoreParameter "hs", "1.524"
    StoreParameter "tc", "0.035"
    StoreParameter "eps_r", "3.48"
    StoreParameter "loss_tan", "0.0037"
    StoreParameter "cx", "board_L/2"
    StoreParameter "ellipse_cy", "75"
    StoreParameter "ellipse_rx", "60"
    StoreParameter "ellipse_ry", "20"
    StoreParameter "notch_r", "13"
    StoreParameter "notch_cy", "58"
    StoreParameter "feed_bot_w", "2.6"
    StoreParameter "feed_top_w", "1.0"
    StoreParameter "feed_start_y", "5.2"
    StoreParameter "feed_end_y", "76"
    StoreParameter "cpw_gap", "0.45"
    StoreParameter "port_y", "10.0"
    StoreParameter "ground_top_y", "48"
    StoreParameter "ground_bevel", "7"
    StoreParameter "tri_spread", "17"
    StoreParameter "tri_arm_w", "2.5"

    s = ""
    s = s & "With Units" & vbLf
    s = s & ".Geometry ""mm""" & vbLf
    s = s & ".Frequency ""ghz""" & vbLf
    s = s & ".Time ""ns""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "01: units", s

    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""Copper (pure)""" & vbLf
    s = s & ".Type ""Lossy metal""" & vbLf
    s = s & ".Mu ""1""" & vbLf
    s = s & ".Sigma ""5.96e7""" & vbLf
    s = s & ".Colour ""1"", ""0.6"", ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "02: define copper", s

    s = ""
    s = s & "With Material" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""RefSubstrate_eps348""" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".Epsilon ""eps_r""" & vbLf
    s = s & ".Mu ""1""" & vbLf
    s = s & ".TanD ""loss_tan""" & vbLf
    s = s & ".TanDFreq ""0.75""" & vbLf
    s = s & ".Colour ""0.25"", ""0.6"", ""0.35""" & vbLf
    s = s & ".Transparency ""60""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "03: substrate material eps 3.48", s

    AddToHistory "04: create antenna component", "Component.New ""antenna"""

    s = ""
    s = s & "With Brick" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""substrate""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""RefSubstrate_eps348""" & vbLf
    s = s & ".Xrange ""0"", ""board_L""" & vbLf
    s = s & ".Yrange ""0"", ""board_W""" & vbLf
    s = s & ".Zrange ""0"", ""hs""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "05: substrate", s

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""elliptic_radiator""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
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
    s = s & ".LineTo ""cx+ellipse_rx*(1.00000000)"", ""ellipse_cy+ellipse_ry*(0.00000000)""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "06: wide elliptical radiator, fully parametric", s

    s = ""
    s = s & "With Cylinder" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""recess_tool""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Vacuum""" & vbLf
    s = s & ".OuterRadius ""notch_r""" & vbLf
    s = s & ".InnerRadius ""0""" & vbLf
    s = s & ".Axis ""z""" & vbLf
    s = s & ".Zrange ""hs-0.1"", ""hs+tc+0.1""" & vbLf
    s = s & ".Xcenter ""cx""" & vbLf
    s = s & ".Ycenter ""notch_cy""" & vbLf
    s = s & ".Segments ""0""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "07: circular recess shaping the triple feed", s

    AddToHistory "08: remove lower circular recess", "Solid.Subtract ""antenna:elliptic_radiator"", ""antenna:recess_tool"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""feed_taper""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-feed_bot_w/2"", ""feed_start_y""" & vbLf
    s = s & ".LineTo ""cx+feed_bot_w/2"", ""feed_start_y""" & vbLf
    s = s & ".LineTo ""cx+feed_top_w/2"", ""feed_end_y""" & vbLf
    s = s & ".LineTo ""cx-feed_top_w/2"", ""feed_end_y""" & vbLf
    s = s & ".LineTo ""cx-feed_bot_w/2"", ""feed_start_y""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "09: tapered center CPW feed", s

    AddToHistory "10: join feed to radiator", "Solid.Add ""antenna:elliptic_radiator"", ""antenna:feed_taper"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""arm_left""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx-0.45"", ""60""" & vbLf
    s = s & ".LineTo ""cx-tri_arm_w"", ""60""" & vbLf
    s = s & ".LineTo ""cx-tri_spread-3"", ""69""" & vbLf
    s = s & ".LineTo ""cx-tri_spread"", ""71""" & vbLf
    s = s & ".LineTo ""cx-0.45"", ""60""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "11: left feed branch, conductive", s

    AddToHistory "12: union left arm", "Solid.Add ""antenna:elliptic_radiator"", ""antenna:arm_left"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""arm_right""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx+0.45"", ""60""" & vbLf
    s = s & ".LineTo ""cx+tri_arm_w"", ""60""" & vbLf
    s = s & ".LineTo ""cx+tri_spread+3"", ""69""" & vbLf
    s = s & ".LineTo ""cx+tri_spread"", ""71""" & vbLf
    s = s & ".LineTo ""cx+0.45"", ""60""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "13: right feed branch, conductive", s

    AddToHistory "14: union right arm", "Solid.Add ""antenna:elliptic_radiator"", ""antenna:arm_right"""

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground_left""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""2"", ""2""" & vbLf
    s = s & ".LineTo ""cx-feed_bot_w/2-cpw_gap"", ""2""" & vbLf
    s = s & ".LineTo ""cx-feed_bot_w/2-cpw_gap"", ""17""" & vbLf
    s = s & ".LineTo ""cx-feed_top_w/2-cpw_gap-ground_bevel"", ""ground_top_y""" & vbLf
    s = s & ".LineTo ""2"", ""ground_top_y""" & vbLf
    s = s & ".LineTo ""2"", ""2""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "15: CPW left trapezoidal ground", s

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground_right""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""cx+feed_bot_w/2+cpw_gap"", ""2""" & vbLf
    s = s & ".LineTo ""board_L-2"", ""2""" & vbLf
    s = s & ".LineTo ""board_L-2"", ""ground_top_y""" & vbLf
    s = s & ".LineTo ""cx+feed_top_w/2+cpw_gap+ground_bevel"", ""ground_top_y""" & vbLf
    s = s & ".LineTo ""cx+feed_bot_w/2+cpw_gap"", ""17""" & vbLf
    s = s & ".LineTo ""cx+feed_bot_w/2+cpw_gap"", ""2""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "16: CPW right trapezoidal ground", s

    s = ""
    s = s & "With Extrude" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""ground_bridge""" & vbLf
    s = s & ".Component ""antenna""" & vbLf
    s = s & ".Material ""Copper (pure)""" & vbLf
    s = s & ".Mode ""Pointlist""" & vbLf
    s = s & ".Height ""tc""" & vbLf
    s = s & ".Twist ""0""" & vbLf
    s = s & ".Taper ""0""" & vbLf
    s = s & ".Origin ""0"", ""0"", ""hs""" & vbLf
    s = s & ".Uvector ""1"", ""0"", ""0""" & vbLf
    s = s & ".Vvector ""0"", ""1"", ""0""" & vbLf
    s = s & ".Point ""2"", ""0.6""" & vbLf
    s = s & ".LineTo ""board_L-2"", ""0.6""" & vbLf
    s = s & ".LineTo ""board_L-2"", ""3.1""" & vbLf
    s = s & ".LineTo ""2"", ""3.1""" & vbLf
    s = s & ".LineTo ""2"", ""0.6""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "17: connected ground launch bridge", s

    AddToHistory "18: join left ground to bridge", "Solid.Add ""antenna:ground_left"", ""antenna:ground_bridge"""
    AddToHistory "19: join right ground to bridge", "Solid.Add ""antenna:ground_left"", ""antenna:ground_right"""

    s = ""
    s = s & "With Background" & vbLf
    s = s & ".ResetBackground" & vbLf
    s = s & ".Type ""Normal""" & vbLf
    s = s & ".XminSpace ""110""" & vbLf
    s = s & ".XmaxSpace ""110""" & vbLf
    s = s & ".YminSpace ""110""" & vbLf
    s = s & ".YmaxSpace ""110""" & vbLf
    s = s & ".ZminSpace ""110""" & vbLf
    s = s & ".ZmaxSpace ""110""" & vbLf
    s = s & ".ApplyInAllDirections ""False""" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "20: radiation background", s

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
    AddToHistory "21: open expanded boundaries", s

    s = ""
    s = s & "With DiscretePort" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".PortNumber ""1""" & vbLf
    s = s & ".Type ""SParameter""" & vbLf
    s = s & ".Impedance ""50""" & vbLf
    s = s & ".Voltage ""1""" & vbLf
    s = s & ".Current ""1""" & vbLf
    s = s & ".Radius ""0""" & vbLf
    s = s & ".Monitor ""True""" & vbLf
    ' Port 1: transverse excitation across feed-to-left-ground CPW slot at port_y.
    ' Start inside the center-feed copper, end inside the left ground copper.
    ' Valid for port_y between feed_start_y and 17 mm where the ground inner edge is vertical.
    s = s & ".SetP1 ""False"", ""cx-(feed_bot_w+(feed_top_w-feed_bot_w)*(port_y-feed_start_y)/(feed_end_y-feed_start_y))/2+0.12"", ""port_y"", ""hs+tc/2""" & vbLf
    s = s & ".SetP2 ""False"", ""cx-feed_bot_w/2-cpw_gap-0.12"", ""port_y"", ""hs+tc/2""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "22: 50-ohm transverse CPW-gap diagnostic port", s

    AddToHistory "23: solver frequency range", "Solver.FrequencyRange ""0.42"", ""1.12"""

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
    AddToHistory "Farfield monitor 0.50 GHz", s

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
    AddToHistory "Farfield monitor 0.60 GHz", s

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
    AddToHistory "Farfield monitor 0.70 GHz", s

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
    AddToHistory "Farfield monitor 0.75 GHz", s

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
    AddToHistory "Farfield monitor 0.80 GHz", s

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
    AddToHistory "Farfield monitor 0.90 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""farfield (f=0.95)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Farfield""" & vbLf
    s = s & ".MonitorValue ""0.95""" & vbLf
    s = s & ".ExportFarfieldSource ""False""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "Farfield monitor 0.95 GHz", s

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
    AddToHistory "Farfield monitor 1.00 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""surface current (f=0.60)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Surfacecurrent""" & vbLf
    s = s & ".MonitorValue ""0.60""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "Current monitor 0.60 GHz", s

    s = ""
    s = s & "With Monitor" & vbLf
    s = s & ".Reset" & vbLf
    s = s & ".Name ""surface current (f=0.85)""" & vbLf
    s = s & ".Domain ""Frequency""" & vbLf
    s = s & ".FieldType ""Surfacecurrent""" & vbLf
    s = s & ".MonitorValue ""0.85""" & vbLf
    s = s & ".Create" & vbLf
    s = s & "End With" & vbLf
    AddToHistory "Current monitor 0.85 GHz", s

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
    AddToHistory "24: time domain solver, fixed 50-ohm reference", s

    MsgBox "CPW DIAGNOSTIC v2 built. Transverse CPW-gap 50-ohm port at y=10 mm. Simulate and compare S11 against v1 before changing geometry. UNVERIFIED."
End Sub

' PARAMETRIC GUIDANCE (after the first baseline S11 + realized gain):
'   1) ellipse_rx: 60, 63, 66  (dominates the lower-edge response; safe within 150 mm)
'   2) cpw_gap: 0.35, 0.45, 0.60 (changes coplanar launch impedance; check short clearance)
'   3) ground_bevel: 4, 7, 10 (affects multi-resonant impedance and radiation pattern)
' DO NOT change all three at once and do not optimize only deepest S11.
' Port in v2 crosses the CPW slot in X at y=port_y, between feed and left ground.
' Diagnostic only: a physically calibrated CPW waveguide port is preferred for final verification.
