if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s48_michonne"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/48michonne_grimes/michonne_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "boots"

-- Sounds --
local function FindRick(self)
    local rickcolor = Color(52, 64, 76)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local ricks = ents.FindByClass("npc_drg_dbd_s47_rick")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, rick in ipairs(ricks) do

        local rickeyepos = rick:GetPos() + rick:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = rickeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s47_rick" then
            debugoverlay.Line(eyepos, rickeyepos, 3, rickcolor, true)
            debugoverlay.Sphere(rickeyepos, 1, 3, rickcolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, rickeyepos, 3, color_white, true)
            debugoverlay.Sphere(rickeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function LoseRick(self)
    local rickcolor = Color(52, 64, 76)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local ricks = ents.FindByClass("npc_drg_dbd_s47_rick")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, rick in ipairs(ricks) do

        local rickeyepos = rick:GetPos() + rick:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = rickeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s47_rick" then
            debugoverlay.Line(eyepos, rickeyepos, 3, rickcolor, true)
            debugoverlay.Sphere(rickeyepos, 1, 3, rickcolor, true)
            return true -- Don't play dialogue
        else
            debugoverlay.Line(eyepos, rickeyepos, 3, color_white, true)
            debugoverlay.Sphere(rickeyepos, 1, 3, color_white, true)
        end

    end

    return false -- Play dialogue
end

ENT.DialoguesEscape = {
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_01 (639559482).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_02 (179932967).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_03 (356146711).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_04 (381619362).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_05 (154509939).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_06 (121243144).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_07 (932685083).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_08 (216901770).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_09 (361202586).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_ESCAPED_10 (509867658).ogg"] = 2,
}

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_01 (1025179103).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_02 (740425129).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_03 (572387066).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_04 (943495019).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_05 (991060687).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_06 (991256334).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_07 (164610443).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_08 (714852474).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_09 (167421105).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_10 (283302080).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_11 (232154813).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_12 (991950150).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_13 (656564813).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_14 (113821314).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_15 (769215095).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_16 (978386398).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_17 (556387058).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_18 (458831735).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_19 (174005987).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_GAMEPLAY_TRIAL_START_20 (507705095).ogg"] = 2,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_01 (508814015).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_01_ALT (949225377).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_02 (196495669).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_02_ALT (761826613).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_03 (386487350).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_03_ALT (358963203).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_05 (24150685).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_05_ALT (108188155).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_06 (83161139).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_07 (849117217).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_08 (302337666).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_09 (252881038).ogg"] = {
        ["callback"] = FindRick,
        ["duration"] = 1,
    },
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_10 (461452521).ogg"] = {
        ["callback"] = LoseRick,
        ["duration"] = 1,
    },
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_11 (31081555).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_12 (458859664).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_13 (26708353).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_14 (111420137).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_15 (793021714).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_16 (720211019).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_17 (1044614216).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_18 (146882038).ogg"] = {
        ["callback"] = LoseRick,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_19 (656464765).ogg"] = {
        ["callback"] = FindRick,
        ["duration"] = 1,
    },
    ["AudioEvent_DIALOG_SVR_F26_MENU_C1_20 (1049343964).ogg"] = {
        ["callback"] = FindRick,
        ["duration"] = 2,
    },
}

ENT.SoundsFolder = "dbd/survivornbs/48michonne_grimes/"
ENT.IdleSoundCD_InjuredCorrection = 0.8
ENT.IdleSoundCD_DyingCorrection = 6
if SERVER then
    function ENT:LoadSurvivorSounds()
        local soundFiles = file.Find("sound/" .. self.SoundsFolder .. "*.ogg", "GAME")
        local soundTables = {
            ["captured"] = self.SoundsCaptured,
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