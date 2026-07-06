if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s17_ash"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/17ash_williams/ash_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "boots"

-- Sounds --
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

local function Doll(self)
    return true -- No possible conditions for now
end

local function Btn(self)
    return true -- No possible conditions for now
end

ENT.DialoguesMenu = {
    ["DIALOG_SVR_M10b_MENU_C1_01.ogg"] = 4,
    ["DIALOG_SVR_M10b_MENU_C1_02.ogg"] = 5,
    ["DIALOG_SVR_M10b_MENU_C1_03.ogg"] = 6,
    ["DIALOG_SVR_M10b_MENU_C1_04.ogg"] = 2,
    ["DIALOG_SVR_M10b_MENU_C1_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C1_06.ogg"] = 3,
    ["DIALOG_SVR_M10b_MENU_C1_07.ogg"] = 4,
    ["DIALOG_SVR_M10b_MENU_C1_10.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C1_11.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 5,
    },
    ["DIALOG_SVR_M10b_MENU_C1_12.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 7,
    },
    ["DIALOG_SVR_M10b_MENU_C1_13.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 5,
    },
    ["DIALOG_SVR_M10b_MENU_C1_14.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 3,
    },
    ["DIALOG_SVR_M10b_MENU_C1_15.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 4,
    },
    ["DIALOG_SVR_M10b_MENU_C1_16.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C1_17.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C1_18.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 3,
    },
    ["DIALOG_SVR_M10b_MENU_C8_01.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 3,
    },
    ["DIALOG_SVR_M10b_MENU_C8_02.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C8_03.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 2,
    },
    ["DIALOG_SVR_M10b_MENU_C8_04.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 3,
    },
    ["DIALOG_SVR_M10b_MENU_C8_05.ogg"] = {
        ["callback"] = Doll,
        ["duration"] = 3,
    },
    ["vo_svr_m10_menu_button_01.ogg"] = {
        ["callback"] = Btn,
        ["duration"] = 2,
    },
    ["vo_svr_m10_menu_button_add_01.ogg"] = 3,
    ["vo_svr_m10_menu_button_add_02.ogg"] = 3,
    ["vo_svr_m10_menu_button_add_03.ogg"] = 3,
    ["vo_svr_m10_menu_select_01.ogg"] = 2,
    ["vo_svr_m10_menu_select_02.ogg"] = 2,
    ["vo_svr_m10_menu_select_add_01.ogg"] = 4,
    ["vo_svr_m10_menu_select_add_02.ogg"] = 3,
    ["vo_svr_m10_menu_select_add_03.ogg"] = 2,
    ["vo_svr_m10_menu_select_add_04.ogg"] = 1,
    ["vo_svr_m10_menu_select_add_05.ogg"] = 2,
    ["vo_svr_m10_menu_select_add_06.ogg"] = 1,
    ["vo_svr_m10_menu_select_add_07.ogg"] = 1,
    ["vo_svr_m10_menu_select_add_notsure_01.ogg"] = 3,
    ["vo_svr_m10_menu_select_add_notsure_04.ogg"] = 2,
}
ENT.SoundsFolder = "dbd/survivornbs/17ash_williams/"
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
            ["scream_short_hit"] = self.SoundsScreamDown,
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