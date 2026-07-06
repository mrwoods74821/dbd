if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s50_dustin"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/50dustin_henderson/dustin_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "sneakers"

-- Sounds --
local function FindNancy(self)
    local nancycolor = Color(110, 70, 75)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local nancys = ents.FindByClass("npc_drg_dbd_s19_nancy")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, nancy in ipairs(nancys) do

        local nancyeyepos = nancy:GetPos() + nancy:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = nancyeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s19_nancy" then
            debugoverlay.Line(eyepos, nancyeyepos, 3, nancycolor, true)
            debugoverlay.Sphere(nancyeyepos, 1, 3, nancycolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, nancyeyepos, 3, color_white, true)
            debugoverlay.Sphere(nancyeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function FindSteve(self)
    local stevecolor = Color(38, 68, 81)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local steves = ents.FindByClass("npc_drg_dbd_s18_steve")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, steve in ipairs(steves) do

        local steveeyepos = steve:GetPos() + steve:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = steveeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s18_steve" then
            debugoverlay.Line(eyepos, steveeyepos, 3, stevecolor, true)
            debugoverlay.Sphere(steveeyepos, 1, 3, stevecolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, steveeyepos, 3, color_white, true)
            debugoverlay.Sphere(steveeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function FindJonathan(self)
    local jonathancolor = Color(11, 29, 55)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local jonathans = ents.FindByClass("npc_drg_dbd_s18_jonathan")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, jonathan in ipairs(jonathans) do

        local jonathaneyepos = jonathan:GetPos() + jonathan:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = jonathaneyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s18_jonathan" then
            debugoverlay.Line(eyepos, jonathaneyepos, 3, jonathancolor, true)
            debugoverlay.Sphere(jonathaneyepos, 1, 3, jonathancolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, jonathaneyepos, 3, color_white, true)
            debugoverlay.Sphere(jonathaneyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function FindEleven(self)
    local elevencolor = Color(162, 165, 189)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local elevens = ents.FindByClass("npc_drg_dbd_s51_eleven")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, eleven in ipairs(elevens) do

        local eleveneyepos = eleven:GetPos() + eleven:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = eleveneyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s51_eleven" then
            debugoverlay.Line(eyepos, eleveneyepos, 3, elevencolor, true)
            debugoverlay.Sphere(eleveneyepos, 1, 3, elevencolor, true)
            timer.Simple(math.random(2, 4), function()
                if IsValid(eleven) and not eleven:IsPossessed() then
                    eleven:PlayDialogue(eleven.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, eleveneyepos, 3, color_white, true)
            debugoverlay.Sphere(eleveneyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_01 (689597643).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_02 (1002590767).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_03 (759453433).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_04 (541281820).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_05 (497655281).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_06 (164791830).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_07 (299629358).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_08 (989807302).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_09 (924900821).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_10 (264150722).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_11 (1065876590).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_GAMEPLAY_TRIAL_START_12 (51252698).ogg"] = 2,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_01 (471318874).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_02 (490820539).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_03 (460459662).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_04 (208566630).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_05 (534978615).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_06 (46456085).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_07 (342993253).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_08 (357638658).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_09 (762994904).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_10 (64073289).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_11 (609607254).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_12 (851274421).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_13 (340119573).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_14 (168470537).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_15 (225705706).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_16 (676066039).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_17 (885389516).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_18 (939447352).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_19 (24446008).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M24_MENU_C1_20 (549527450).ogg"] = 2,
    -- Nancy Wheeler
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08_01 (77108395).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08_02 (461261237).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08_03 (305510002).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 2,
    },
    -- Robin Buckley
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08b_01 (937170119).ogg"] = 3,
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08b_02 (1012972985).ogg"] = 3,
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F08b_03 (800948136).ogg"] = 3,
    -- Eleven
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F28_01 (481818346).ogg"] = {
        ["callback"] = FindEleven,
        ["duration"] = 4,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F28_02 (577843623).ogg"] = {
        ["callback"] = FindEleven,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_F28_03 (260177556).ogg"] = {
        ["callback"] = FindEleven,
        ["duration"] = 2,
    },
    -- Steve Harrington
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11_01 (786528411).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11_02 (82250608).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11_03 (801559741).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 2,
    },
    -- Jonathan Byers
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11b_01 (73398766).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11b_02 (586257067).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M11b_03 (37627549).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 2,
    },
    -- Eddie Munson
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M24b_01 (471647775).ogg"] = 3,
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M24b_02 (132903816).ogg"] = 4,
    -- ["AudioEvent_DIALOG_SVR_M24_MENU_C2_C4_M24b_03 (921591389).ogg"] = 2,
}

ENT.SoundsFolder = "dbd/survivornbs/50dustin_henderson/"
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