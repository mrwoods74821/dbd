-- cl_dbd_terror_radius.lua
-- Client-side red stain visibility filter.
--
-- The Terror Radius addon creates env_projectedtexture entities ("Red Stains")
-- parented to killer NPCs. These are visible to ALL clients by default.
-- This file removes them on the killer player's client so only survivors see
-- the red light cone.
--
-- Role values: 0 = spectator, 1 = survivor, 2 = killer (set via DBD_Role net msg)

local function isKillerEntity(ent)
    if not IsValid(ent) then return false end
    local cls = ent:GetClass() or ""
    if not string.find(cls, "^npc_drg_dbd") then return false end
    -- Exclude survivor NPCs (class pattern: npc_drg_dbd_s##_name)
    if string.find(cls, "_s%d") then return false end
    return true
end

timer.Create("DBD_TerrorRadius_ClientFilter", 0.5, 0, function()
    if DBD_CL_ROLE ~= 2 then return end
    if DBD_CL_STATE ~= ROUND_ACTIVE then return end

    for _, stain in ipairs(ents.FindByClass("env_projectedtexture")) do
        local parent = stain:GetParent()
        if isKillerEntity(parent) then
            stain:Remove()
        end
    end
end)
