if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s49_vee"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/49vee_boonyasak/vee_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "boots"

-- Sounds --
local function FindMusicians(self)
    local musiciancolor = Color(254, 121, 167)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local musicians = ents.FindByClass("npc_drg_dbd_s13_kate")
    table.Merge(musicians, ents.FindByClass("npc_drg_dbd_s15_jeff"))
    table.Merge(musicians, ents.FindByClass("npc_drg_dbd_s42_aestri"))
    table.Merge(musicians, ents.FindByClass("npc_drg_dbd_s42_baermar"))
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    local isMusician = {
        ["npc_drg_dbd_s13_kate"] = true,
        ["npc_drg_dbd_s15_jeff"] = true,
        ["npc_drg_dbd_s42_aestri"] = true,
        ["npc_drg_dbd_s42_baermar"] = true,
    }

    for i, musician in ipairs(musicians) do

        local musicianeyepos = musician:GetPos() + musician:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = musicianeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and isMusician[trace.Entity:GetClass()] then
            debugoverlay.Line(eyepos, musicianeyepos, 3, musiciancolor, true)
            debugoverlay.Sphere(musicianeyepos, 1, 3, musiciancolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, musicianeyepos, 3, color_white, true)
            debugoverlay.Sphere(musicianeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesHelped = {
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_01 (318716289).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_02 (933778599).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_03 (761455049).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_04 (1027844987).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_05 (999762533).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_06 (370106124).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_07 (562786997).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_08 (7202605).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_09 (783662568).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_10 (618890403).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_11 (230521651).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_SAVED_12 (241137248).ogg"] = 3,
}

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_01 (679089472).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_02 (236544950).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_03 (669483496).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_04 (415583107).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_05 (111694325).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_06 (177130845).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_07 (103393330).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_08 (548997442).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_09 (750228639).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_10 (475930858).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_11 (168085762).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_GAMEPLAY_TRIAL_START_12 (95152866).ogg"] = 4,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_01 (495366618).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_02 (890242704).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_03 (771910651).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_04 (202368992).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_05 (866308312).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_06 (521748692).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_07 (973112701).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_08 (221972918).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_09 (651940578).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_10 (111212457).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_11 (905221714).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_12 (547176491).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_13 (664726833).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C1_14 (349109526).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F27_MENU_C3_C5_01 (742135898).ogg"] = {
        ["callback"] = FindMusicians,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F27_MENU_C3_C5_02 (343917768).ogg"] = {
        ["callback"] = FindMusicians,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F27_MENU_C3_C5_03 (120341057).ogg"] = {
        ["callback"] = FindMusicians,
        ["duration"] = 3,
    },
}

ENT.SoundsFolder = "dbd/survivornbs/49vee_boonyasak/"
ENT.IdleSoundCD_HealthyCorrection = 0.5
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