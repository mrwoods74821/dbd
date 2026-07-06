-- cl_dbd_terror_radius.lua
-- Client-side red stain visibility filter.
-- Receives stain entities from the server and makes them invisible for the killer player.
-- Sets farz to 0 which kills the projected texture's range. The addon only updates
-- lightcolor every tick, not farz, so this persists without fighting the addon.

local hiddenStains = {}

net.Receive("DBD_HideStain", function()
    local stain = net.ReadEntity()
    if not IsValid(stain) then return end
    if hiddenStains[stain] then return end

    stain:SetKeyValue("farz", "0")
    stain:SetKeyValue("lightfov", "0")
    hiddenStains[stain] = true
end)
