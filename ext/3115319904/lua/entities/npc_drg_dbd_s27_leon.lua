if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s27_leon"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/27leon_kennedy/leon_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "boots"

-- Sounds --
local function FindClaire(self)
    local clairecolor = Color(187, 27, 75)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local claires = ents.FindByClass("npc_drg_dbd_s26_claire")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, claire in ipairs(claires) do

        local claireeyepos = claire:GetPos() + claire:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = claireeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s26_claire" then
            debugoverlay.Line(eyepos, claireeyepos, 3, clairecolor, true)
            debugoverlay.Sphere(claireeyepos, 1, 3, clairecolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, claireeyepos, 3, color_white, true)
            debugoverlay.Sphere(claireeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesMenu = {
    ["vo_svr_m13_menu_c1_a_01.ogg"] = 1,
    ["vo_svr_m13_menu_c1_a_02.ogg"] = 1,
    ["vo_svr_m13_menu_c1_a_05.ogg"] = 2,
    ["vo_svr_m13_menu_c1_b_03.ogg"] = 1,
    ["vo_svr_m13_menu_c1_b_04.ogg"] = 1,
    ["vo_svr_m13_menu_c1_b_05.ogg"] = 1,
    ["vo_svr_m13_menu_c1_c_01.ogg"] = 2,
    ["vo_svr_m13_menu_c1_c_02.ogg"] = 2,
    ["vo_svr_m13_menu_c1_c_05.ogg"] = 2,
    ["vo_svr_m13_menu_c4_a_01.ogg"] = {
        ["callback"] = FindClaire,
        ["duration"] = 4,
    },
    ["vo_svr_m13_menu_c4_a_02.ogg"] = {
        ["callback"] = FindClaire,
        ["duration"] = 4,
    },
    ["vo_svr_m13_menu_c4_a_04.ogg"] = {
        ["callback"] = FindClaire,
        ["duration"] = 4,
    },
    ["vo_svr_m13_menu_c4_b_01.ogg"] = 2,
    ["vo_svr_m13_menu_c4_b_02.ogg"] = 2,
    ["vo_svr_m13_menu_c4_b_04.ogg"] = 2,
    ["vo_svr_m13_menu_c7_a_01.ogg"] = 4,
    ["vo_svr_m13_menu_c7_a_02.ogg"] = 4,
}

ENT.SoundsFolder = "dbd/survivornbs/27leon_kennedy/"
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