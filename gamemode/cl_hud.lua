local hideDefault = {
    ["CHudHealth"] = true,
    ["CHudBattery"] = true,
    ["CHudAmmo"] = true,
    ["CHudSecondaryAmmo"] = true,
    ["CHudCrosshair"] = true,
    ["CHudSuitPower"] = true,
    ["CHudDamageIndicator"] = true,
}

surface.CreateFont("DBD_HUDSmall", { font = "Roboto Condensed", size = 18, weight = 600, antialias = true })
surface.CreateFont("DBD_HUDMid", { font = "Roboto Condensed", size = 22, weight = 700, antialias = true })
surface.CreateFont("DBD_HUDBig", { font = "Roboto Condensed", size = 30, weight = 800, antialias = true })

function GM:HUDShouldDraw(name)
    if hideDefault[name] then return false end
    return self.BaseClass.HUDShouldDraw(self, name)
end

local function getPossessing()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    if not isfunction(ply.DrG_Possessing) then return end
    local npc = ply:DrG_Possessing()
    return IsValid(npc) and npc or nil
end

function GM:HUDPaint()
    local ply = LocalPlayer()
    if not IsValid(ply) then return end
    local possessing = getPossessing()

    if DBD_CL_STATE == ROUND_ENDED then
        local msg = (DBD_CL_WINNER == WIN_SURVIVOR) and "SURVIVORS WIN!"
            or (DBD_CL_WINNER == WIN_KILLER) and "KILLER WINS!"
            or "ROUND OVER"
        draw.SimpleText(msg, "DBD_HUDBig", ScrW() / 2, ScrH() * 0.35, Color(255, 230, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    if not possessing and DBD_CL_ROLE == 0 then
        if DBD_CL_STATE == ROUND_WAITING then
            draw.SimpleText("Waiting for players...", "DBD_HUDMid", ScrW() / 2, ScrH() * 0.55, Color(220, 220, 220), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    if DBD_CL_ROLE == 1 and DBD_CL_STATE == ROUND_ACTIVE and IsValid(possessing) then
        local nearest, ndist
        for _, g in ipairs(ents.FindByClass("sent_dbd_generator")) do
            local d = g:GetPos():DistToSqr(possessing:GetPos())
            if not ndist or d < ndist then ndist = d nearest = g end
        end
        if nearest and ndist and ndist < (110 * 110) then
            local prompt = nearest.Completed and "Generator complete" or "Hold RELOAD (R) to repair"
            draw.SimpleText(prompt, "DBD_HUDSmall", ScrW() / 2, ScrH() * 0.62,
                nearest.Completed and Color(120, 230, 120) or Color(255, 230, 150),
                TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end
end
