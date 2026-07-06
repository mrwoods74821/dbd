-- sv_dbd_terror_radius.lua
-- Server-side Terror Radius addon integration.
-- Sends stain entities to the killer player's client so they can be hidden.

DBD.HasTerrorRadius = ConVarExists("dbd_terror_stain")

if DBD.HasTerrorRadius then
    MsgC(Color(0, 255, 100), "[DBD] Terror Radius addon detected — red stain filter active.\n")
else
    MsgC(Color(255, 200, 0), "[DBD] Terror Radius addon not found — terror radius features disabled.\n")
end

util.AddNetworkString("DBD_HideStain")

local function findKillerPlayer()
    for ply, npc in pairs(DBD_PLAYER_NPCS) do
        if DBD_NPC_ROLE[npc] == "killer" and IsValid(ply) then
            return ply
        end
    end
end

timer.Create("DBD_TerrorRadius_SendStains", 1, 0, function()
    if not DBD.HasTerrorRadius then return end
    if DBD_STATE ~= ROUND_ACTIVE then return end

    local killerPlayer = findKillerPlayer()
    if not killerPlayer then return end

    if IsValid(DBD_NPCS.killer) and IsValid(DBD_NPCS.killer.RedStain) then
        net.Start("DBD_HideStain")
            net.WriteEntity(DBD_NPCS.killer.RedStain)
        net.Send(killerPlayer)
    end
end)
