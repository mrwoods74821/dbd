-- sv_dbd_terror_radius.lua
-- Server-side integration with the Terror Radius addon
-- (https://steamcommunity.com/sharedfiles/filedetails/?id=3114407246)
--
-- The Terror Radius addon creates env_projectedtexture entities ("Red Stains")
-- parented to each DBD killer NPC. By default these are visible to ALL players.
-- This file hides them from the killer player so only survivors see the red light.
--
-- The addon stores the stain as a field on the killer entity: ent.RedStain
-- It also creates stains on fake killers (illusions, husks).

-- Detect if the Terror Radius addon is loaded.
DBD.HasTerrorRadius = ConVarExists("dbd_terror_stain")

if DBD.HasTerrorRadius then
    MsgC(Color(0, 255, 100), "[DBD] Terror Radius addon detected — red stain visibility filter active.\n")
else
    MsgC(Color(255, 200, 0), "[DBD] Terror Radius addon not found — terror radius features disabled.\n")
end

-- Fake killer classes that also receive Red Stains from the Terror Radius addon.
local FAKE_KILLER_CLASSES = {
    npc_drg_dbdillusionstat = true,
    npc_drg_dbdillusionmove = true,
    npc_drg_dbdhaghusk      = true,
    npc_drg_dbdspirithusk   = true,
    npc_drg_dbdknighthusk   = true,
}

-- Cache of stains we've already filtered so we don't call SetPreventTransmitToPlayer
-- every tick. Cleared on round cleanup.
local filteredStains = {}

-- Apply transmit filtering: hide the given stain entity from the killer player.
local function hideStainFromPlayer(stain, killerPlayer)
    if not IsValid(stain) or not IsValid(killerPlayer) then return end
    if filteredStains[stain] then return end
    stain:SetPreventTransmitToPlayer(killerPlayer, true)
    filteredStains[stain] = true
end

-- Find the player controlling the killer NPC this round.
local function findKillerPlayer()
    for ply, npc in pairs(DBD_PLAYER_NPCS) do
        if DBD_NPC_ROLE[npc] == "killer" and IsValid(ply) then
            return ply
        end
    end
    return nil
end

-- Timer: process Red Stain visibility for all killer entities.
-- Runs every second during active rounds. The Terror Radius addon creates stains
-- in OnEntityCreated, so they exist shortly after the killer NPC spawns.
-- Fake killers (illusions/husks) can appear mid-round, so we poll continuously.
timer.Create("DBD_TerrorRadius_StainFilter", 1, 0, function()
    if not DBD.HasTerrorRadius then return end
    if DBD_STATE ~= ROUND_ACTIVE then return end

    local killerPlayer = findKillerPlayer()
    if not killerPlayer then return end

    -- Main killer's Red Stain.
    if IsValid(DBD_NPCS.killer) and IsValid(DBD_NPCS.killer.RedStain) then
        hideStainFromPlayer(DBD_NPCS.killer.RedStain, killerPlayer)
    end

    -- Fake killers (Doctor illusions, Hag/Spirit/Knight husks).
    for cls in pairs(FAKE_KILLER_CLASSES) do
        for _, ent in ipairs(ents.FindByClass(cls)) do
            if IsValid(ent.RedStain) then
                hideStainFromPlayer(ent.RedStain, killerPlayer)
            end
        end
    end
end)

-- Clear the filter cache on round cleanup so new stains are processed next round.
hook.Add("DBD_Cleanup", "DBD_TerrorRadius_ClearCache", function()
    table.Empty(filteredStains)
end)
