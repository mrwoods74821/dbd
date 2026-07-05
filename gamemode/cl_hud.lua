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

local stateNames = {
    [ROUND_WAITING] = "Waiting for players",
    [ROUND_PREP] = "Preparing...",
    [ROUND_ACTIVE] = "Round Active",
    [ROUND_ENDED] = "Round Over",
}

function GM:HUDShouldDraw(name)
    if hideDefault[name] then return false end
    return self.BaseClass.HUDShouldDraw(self, name)
end

local function drawPanel(x, y, w, h, col)
    draw.RoundedBox(6, x, y, w, h, col or Color(15, 15, 20, 210))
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

    local stateName = stateNames[DBD_CL_STATE] or ""
    local roleColor, roleName
    if DBD_CL_ROLE == 1 then roleColor, roleName = Color(80, 150, 255), "SURVIVOR"
    elseif DBD_CL_ROLE == 2 then roleColor, roleName = Color(200, 40, 40), "KILLER"
    else roleColor, roleName = Color(150, 150, 150), "SPECTATOR" end

    drawPanel(16, 16, 280, 64, Color(15, 15, 20, 210))
    draw.SimpleText(stateName, "DBD_HUDMid", 28, 24, Color(240, 240, 240))
    draw.SimpleText(roleName, "DBD_HUDSmall", 28, 52, roleColor)

    drawPanel(ScrW() - 296, 16, 280, 64, Color(15, 15, 20, 210))
    local genText = DBD_CL_GENS_POWERED and "EXITS POWERED" or ("Generators " .. DBD_CL_GENS_DONE .. " / " .. DBD_CL_GENS_REQ)
    draw.SimpleText(genText, "DBD_HUDMid", ScrW() - 284, 24, DBD_CL_GENS_POWERED and Color(120, 230, 120) or Color(240, 200, 80))
    local barW, barX = 252, ScrW() - 284
    draw.RoundedBox(3, barX, 54, barW, 10, Color(40, 40, 40))
    local frac = math.Clamp(DBD_CL_GENS_DONE / math.max(DBD_CL_GENS_REQ, 1), 0, 1)
    draw.RoundedBox(3, barX, 54, barW * frac, 10, Color(240, 180, 60))

    if DBD_CL_STATE == ROUND_ENDED then
        local msg = (DBD_CL_WINNER == WIN_SURVIVOR) and "SURVIVORS WIN!"
            or (DBD_CL_WINNER == WIN_KILLER) and "KILLER WINS!"
            or "ROUND OVER"
        draw.SimpleText(msg, "DBD_HUDBig", ScrW() / 2, ScrH() * 0.35, Color(255, 230, 150), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    if not possessing and DBD_CL_ROLE == 0 then
        if DBD_CL_STATE == ROUND_WAITING then
            draw.SimpleText("Waiting for players...", "DBD_HUDMid", ScrW() / 2, ScrH() * 0.55, Color(220, 220, 220), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        elseif DBD_CL_STATE == ROUND_ACTIVE then
            draw.SimpleText("Spectating", "DBD_HUDBig", ScrW() / 2, ScrH() * 0.5, Color(200, 200, 200), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    if IsValid(possessing) then
        local hp = math.Clamp(possessing:Health(), 0, 1)
        local maxHp = possessing:GetMaxHealth()
        if maxHp > 0 then hp = hp / maxHp else hp = 0 end
        local by = ScrH() - 60
        drawPanel(16, by, 220, 44)
        draw.SimpleText((DBD_CL_ROLE == 2) and "Killer" or "Survivor", "DBD_HUDSmall", 28, by + 6, roleColor)
        draw.RoundedBox(3, 28, by + 26, 196, 10, Color(40, 40, 40))
        draw.RoundedBox(3, 28, by + 26, 196 * hp, 10, roleColor)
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
