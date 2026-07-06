if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s33_rebecca"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/33rebecca_chambers/rebecca_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "boots"

-- Sounds --
local function FindChris(self)
    local chriscolor = Color(115, 136, 87)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local chriss = ents.FindByClass("npc_drg_dbd_s27_chris")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, chris in ipairs(chriss) do

        local chriseyepos = chris:GetPos() + chris:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = chriseyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s27_chris" then
            debugoverlay.Line(eyepos, chriseyepos, 3, chriscolor, true)
            debugoverlay.Sphere(chriseyepos, 1, 3, chriscolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, chriseyepos, 3, color_white, true)
            debugoverlay.Sphere(chriseyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function FindFriends(self)

    local friends = ents.FindByClass("npc_drg_dbd_s*")
    local eyepos = self:GetPos() + self:GetUp() * 60
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, friend in ipairs(friends) do

        if friend == self then continue end

        local friendeyepos = friend:GetPos() + friend:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = friendeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        debugoverlay.Line(eyepos, friendeyepos, 3, color_white, true)
        debugoverlay.Sphere(friendeyepos, 1, 3, color_white, true)
        if IsValid(trace.Entity) and trace.Entity:GetNWBool("DBD_IsSurvivor", false) then
            return false -- Play dialogue
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesMenu = {
    ["vo_svr_f18_menu_c1_a_01.ogg"] = 3,
    ["vo_svr_f18_menu_c1_a_02.ogg"] = 3,
    ["vo_svr_f18_menu_c1_a_05.ogg"] = 3,
    ["vo_svr_f18_menu_c1_b_01.ogg"] = 3,
    ["vo_svr_f18_menu_c1_b_02.ogg"] = 2,
    ["vo_svr_f18_menu_c1_b_05.ogg"] = 1,
    ["vo_svr_f18_menu_c1_c_01.ogg"] = 2,
    ["vo_svr_f18_menu_c1_c_02.ogg"] = 2,
    ["vo_svr_f18_menu_c1_c_04.ogg"] = 2,
    ["vo_svr_f18_menu_c1_d_01.ogg"] = 1,
    ["vo_svr_f18_menu_c1_d_02.ogg"] = 1,
    ["vo_svr_f18_menu_c1_d_04.ogg"] = 1,
    ["vo_svr_f18_menu_c1_e_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c1_e_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c1_e_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_a_01.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_a_03.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_a_05.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_b_02.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_b_05.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_c_01.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
    ["vo_svr_f18_menu_c4_c_03.ogg"] = {
        ["callback"] = FindChris,
        ["duration"] = 2,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/33rebecca_chambers/"
ENT.IdleSoundCD_InjuredCorrection = 1.15
ENT.IdleSoundCD_DyingCorrection = 2.25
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