-- cl_dbd_terror_radius.lua
-- Client-side red stain visibility filter.
-- Receives stain entities from the server and hides them for the killer player.

local hiddenStains = {}

net.Receive("DBD_HideStain", function()
    local stain = net.ReadEntity()
    if not IsValid(stain) then return end
    if hiddenStains[stain] then return end

    stain:Fire("TurnOff")
    stain:Remove()
    hiddenStains[stain] = true
end)
