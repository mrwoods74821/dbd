local hideDefault = {
    ["CHudHealth"] = true,
    ["CHudBattery"] = true,
    ["CHudAmmo"] = true,
    ["CHudSecondaryAmmo"] = true,
    ["CHudCrosshair"] = true,
    ["CHudSuitPower"] = true,
    ["CHudDamageIndicator"] = true,
}

local killerAuraMat = Material("models/dbd/shared/MI_AuraSurvivor")
local killerAuraColors = {
    scream = Color(255, 0, 0),
    fastvault = Color(255, 150, 0),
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

end

hook.Add("PreDrawTranslucentRenderables", "DBD_Killer_DrawSurvivorAuras", function(bDrawingDepth, bDrawingSkybox)
    if bDrawingDepth or bDrawingSkybox then return end

    local ply = LocalPlayer()
    if not IsValid(ply) or not DrGBase then return end
    if not ply:DrG_IsPossessing() then return end

    local bot = ply:DrG_Possessing()
    if not IsValid(bot) or not bot:GetNWBool("DBD_IsNextbot", false) then return end
    if bot:GetNWBool("DBD_IsSurvivor", false) then return end

    local now = CurTime()

    render.SuppressEngineLighting(true)
    render.ModelMaterialOverride(killerAuraMat)
    render.SetLightingMode(2)
    render.SetBlend(0.9)

    for _, survivor in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do
        if not IsValid(survivor) or survivor:GetNWBool("DBD_Escaped", false) then continue end
        if survivor:GetNWString("DBD_SurvivorState", "healthy") == "dead" then continue end

        local auraEnd = survivor:GetNWFloat("DBD_KillerAuraEnd", 0)
        if auraEnd <= now then continue end

        local auraType = survivor:GetNWString("DBD_KillerAuraType", "")
        local color = killerAuraColors[auraType]
        if not color then continue end

        render.SetColorModulation(color.r / 255, color.g / 255, color.b / 255)
        survivor:DrawModel()
    end

    render.SetLightingMode(0)
    render.SetBlend(1)
    render.SetColorModulation(1, 1, 1)
    render.ModelMaterialOverride(nil)
    render.SuppressEngineLighting(false)
end)
