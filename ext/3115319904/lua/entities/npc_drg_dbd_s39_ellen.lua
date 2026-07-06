if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s39_ellen"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/39ellen_ripley/ellen_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "boots"

-- Sounds --
local function FindAlien(self)

    local aliens = ents.FindByClass("npc_drg_dbdxenomorph")
    local eyepos = self:GetPos() + self:GetUp() * 60
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, alien in ipairs(aliens) do

        local alieneyepos = alien:GetPos() + alien:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = alieneyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        debugoverlay.Line(eyepos, alieneyepos, 3, color_black, true)
        debugoverlay.Sphere(alieneyepos, 1, 3, color_black, true)
        if trace.Entity == alien or self:GetEnemy() == alien then
            return false -- Play dialogue
        end

    end

    return true -- Don't play dialogue

end

ENT.DialoguesMenu = {
    ["vo_svr_f20_dialog_menu_c1_01.ogg"] = 3,
    ["vo_svr_f20_dialog_menu_c1_02.ogg"] = 2,
    ["vo_svr_f20_dialog_menu_c1_03.ogg"] = 4,
    ["vo_svr_f20_dialog_menu_c1_04.ogg"] = 5,
    ["vo_svr_f20_dialog_menu_c1_05.ogg"] = 2,
    ["vo_svr_f20_dialog_menu_c1_06.ogg"] = 6,
    ["vo_svr_f20_dialog_menu_c1_07.ogg"] = 3,
    ["vo_svr_f20_dialog_menu_c1_08.ogg"] = {
        ["callback"] = FindAlien,
        ["duration"] = 5,
    },
    ["vo_svr_f20_dialog_menu_c1_09.ogg"] = 2,
    ["vo_svr_f20_dialog_menu_c1_10.ogg"] = 3,
    ["vo_svr_f20_dialog_menu_c1_11.ogg"] = 4,
    ["vo_svr_f20_dialog_menu_c1_12.ogg"] = {
        ["callback"] = FindAlien,
        ["duration"] = 4,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/39ellen_ripley/"
ENT.IdleSoundCD_InjuredCorrection = 0.5
if SERVER then
    function ENT:LoadSurvivorSounds()
        local soundFiles = file.Find("sound/" .. self.SoundsFolder .. "*.ogg", "GAME")
        local soundTables = {
            ["cough"] = self.SoundsCough,
            ["effort_hard"] = self.SoundsEffortHard,
            ["effort_light"] = self.SoundsEffortLight,
            ["falling"] = self.SoundsFalling,
            ["hurt_hard"] = self.SoundsHurtHard,
            ["hurt_light"] = self.SoundsHurtLight,
            ["land_hard"] = self.SoundsLandHard,
            ["land_light"] = self.SoundsLandLight,
            ["scream_hit"] = self.SoundsScreamDown,
            ["scream_long"] = self.SoundsScreamLong,
            ["scream_scare"] = self.SoundsScreamShort,
            ["captured"] = self.SoundsCaptured,
            ["choked"] = self.SoundsChoked,
            ["dying"] = self.SoundsDying,
            ["hooked"] = self.SoundsHooked,
            ["injured"] = self.SoundsInjured,
            ["normal"] = self.SoundsIdle,
            ["running"] = self.SoundsRunning
        }

        for k, filename in ipairs(soundFiles) do
            filename = string.lower(filename)
            for soundType, soundTable in pairs(soundTables) do
                if table.HasValue(soundTable, "common/NULL.wav") then table.RemoveByValue(soundTable, "common/NULL.wav") end
                if string.find(filename, soundType) then
                    table.insert(soundTable, self.SoundsFolder .. filename)
                    break
                end
            end
        end
    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)