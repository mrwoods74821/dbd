if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s52_kwon"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/52kwon_tae-young/kwon_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "sneakers"

-- Sounds --
local function FindYunJin(self)
    local yunjincolor = Color(201, 61, 209)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local yunjins = ents.FindByClass("npc_drg_dbd_s25_yun-jin")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, yunjin in ipairs(yunjins) do

        local yunjineyepos = yunjin:GetPos() + yunjin:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = yunjineyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s25_yun-jin" then
            debugoverlay.Line(eyepos, yunjineyepos, 3, yunjincolor, true)
            debugoverlay.Sphere(yunjineyepos, 1, 3, yunjincolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, yunjineyepos, 3, color_white, true)
            debugoverlay.Sphere(yunjineyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_01 (346333036).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_02 (513328620).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_03 (216885340).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_04 (431816053).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_05 (736386176).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_06 (188615574).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_07 (23130850).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_08 (511253418).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_09 (38455348).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_10 (195252992).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_11 (53157004).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_GAMEPLAY_TRIAL_START_12 (5536768).ogg"] = 2,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_01 (268481386).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_02 (809376589).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_03 (788636797).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_04 (438642961).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_05 (591272039).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_06 (217256981).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_07 (10912556).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_08 (220796717).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_09 (527474565).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_10 (118034465).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_11 (366583734).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_12 (609150300).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_13 (1010988670).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_14 (61070430).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_15 (999596123).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_16 (763204789).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C1_17 (933344915).ogg"] = 6,
    ["AudioEvent_DIALOG_SVR_M25_MENU_C2_C4_F13_01 (254993845).ogg"] = {
        ["callback"] = FindYunJin,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_M25_MENU_C2_C4_F13_02 (902966161).ogg"] = {
        ["callback"] = FindYunJin,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_M25_MENU_C2_C4_F13_03 (433347856).ogg"] = {
        ["callback"] = FindYunJin,
        ["duration"] = 5,
    },
}

ENT.SoundsFolder = "dbd/survivornbs/52kwon_tae-young/"
ENT.IdleSoundCD_DyingCorrection = 0.5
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
            ["running"] = self.SoundsRunning,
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