-- sv_dbd_terror_radius.lua
-- Server-side Terror Radius addon detection.
-- The actual stain visibility filter runs client-side (cl_dbd_terror_radius.lua)
-- because GMod has no SetPreventTransmitToPlayer API.

DBD.HasTerrorRadius = ConVarExists("dbd_terror_stain")

if DBD.HasTerrorRadius then
    MsgC(Color(0, 255, 100), "[DBD] Terror Radius addon detected — red stain filter active.\n")
else
    MsgC(Color(255, 200, 0), "[DBD] Terror Radius addon not found — terror radius features disabled.\n")
end
