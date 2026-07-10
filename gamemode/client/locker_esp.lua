local LOCKER_MODEL = "models/dbd/dbdnb_entities/dbd_locker.mdl"
local SPACE_KEY_TEXTURE = surface.GetTextureID("overlays/dbdshared/keys/space")

local function isLocker(ent)
    return IsValid(ent)
        and ent:GetClass() == "prop_vehicle_prisoner_pod"
        and ent:GetModel() == LOCKER_MODEL
end

hook.Add("HUDPaint", "DBD_LockerSearchPrompt", function()
    local ply = LocalPlayer()
    if not IsValid(ply) or not isfunction(ply.DrG_IsPossessing) then return end
    if not ply:DrG_IsPossessing() then return end

    local bot = ply:DrG_Possessing()
    if not IsValid(bot) or not bot:GetNWBool("DBD_IsNextbot", false) then return end

    local isSurvivor = string.StartWith(bot:GetClass(), "npc_drg_dbd_s")
    local isKiller = not isSurvivor

    local scrw, scrh = ScrW(), ScrH()
    local boxW, boxH = scrw * .25, scrh * .1

    -- Survivor hiding prompt
    if isSurvivor then
        -- If currently hiding, show LEAVE prompt
        if bot:GetNWString("DBD_SurvivorAction", "idle") == "hiding" then
            DBD_DrawInputPrompt("+jump", "LEAVE", scrw / 2 - 1, scrh / 1.2 - boxH / 2, color_white, "HudSelectionText", color_white, SPACE_KEY_TEXTURE, 96)
            return
        end

        -- If looking at a locker, show HIDE prompt
        local locker = bot:GetNWEntity("DBDNB_DoorEntity", NULL)
        if not isLocker(locker) then return end
        DBD_DrawInputPrompt("+jump", "HIDE", scrw / 2 - 1, scrh / 1.2 - boxH / 2, color_white, "HudSelectionText", color_white, SPACE_KEY_TEXTURE, 96)
        return
    end

    -- Killer search prompt
    if isKiller then
        if bot:GetNWBool("DBD_LockerSearching", false) then return end

        local locker = bot:GetNWEntity("DBDNB_DoorEntity", NULL)
        if not isLocker(locker) then return end

        DBD_DrawInputPrompt("+jump", "SEARCH", scrw / 2 - 1, scrh / 1.2 - boxH / 2, color_white, "HudSelectionText", color_white, SPACE_KEY_TEXTURE, 96)
    end
end)
