-- cl_dbd_terror_radius.lua
-- Client-side red stain visibility filter.
-- Receives stain entities from the server and hides them for the killer player.

net.Receive("DBD_HideStain", function()
    local stain = net.ReadEntity()
    if IsValid(stain) then
        stain:SetNoDraw(true)
    end
end)
