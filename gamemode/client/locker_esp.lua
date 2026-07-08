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
    if string.StartWith(bot:GetClass(), "npc_drg_dbd_s") then return end

    if bot:GetNWBool("DBD_LockerSearching", false) then return end

    local locker = bot:GetNWEntity("DBDNB_DoorEntity", NULL)
    if not isLocker(locker) then return end

    local scrw, scrh = ScrW(), ScrH()
    local boxW, boxH = scrw * .25, scrh * .1
    DBD_DrawInputPrompt("+jump", "SEARCH", scrw / 2 - 1, scrh / 1.2 - boxH / 2, color_white, "HudSelectionText", color_white, SPACE_KEY_TEXTURE, 96)
end)
