if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s51_eleven"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/51eleven/eleven_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "sneakers"

-- Sounds --
local function Campfire(self)

    local firecolor = {["r"] = 255, ["g"] = 128, ["b"] = 0}
    local fires = ents.FindByClass("env_fire")
    local eyepos = self:GetPos() + self:GetUp() * 60
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, fire in ipairs(fires) do

        local firepos = fire:GetPos()
        local trace = util.TraceHull({
            start = eyepos,
            endpos = firepos,
            maxs = maxs,
            mins = mins,
            mask = MASK_SOLID_BRUSHONLY,
            filter = self,
        })

        debugoverlay.Line(eyepos, firepos, 3, firecolor, true)
        debugoverlay.Sphere(firepos, DBD_RANGE_METER, 3, firecolor, true)
        if trace.HitPos:DistToSqr(firepos) < DBD_RANGE_METER * DBD_RANGE_METER then
            return false -- Play dialogue
        end

    end

    return true -- Don't play dialogue

end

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

local function FindDustin(self)
    local dustincolor = Color(219, 189, 80)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local dustins = ents.FindByClass("npc_drg_dbd_s50_dustin")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, dustin in ipairs(dustins) do

        local dustineyepos = dustin:GetPos() + dustin:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = dustineyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s50_dustin" then
            debugoverlay.Line(eyepos, dustineyepos, 3, dustincolor, true)
            debugoverlay.Sphere(dustineyepos, 1, 3, dustincolor, true)
            timer.Simple(math.random(2, 4), function()
                if IsValid(dustin) and not dustin:IsPossessed() then
                    dustin:PlayDialogue(dustin.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, dustineyepos, 3, color_white, true)
            debugoverlay.Sphere(dustineyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_01 (703935263).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_02 (374527473).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_03 (157941338).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_04 (340322642).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_05 (839258633).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_06 (1028725532).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_07 (636233374).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_08 (618363485).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_09 (149132606).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_10 (1006050750).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_11 (544680504).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_GAMEPLAY_TRIAL_START_12 (999685656).ogg"] = 2,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_01 (472969515).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_02 (221756705).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_03 (398982662).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_04 (343327304).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_05 (63036550).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_06 (839584397).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_07 (43720894).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_08 (200066600).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_09 (242096374).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_10 (111191705).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_11 (412360150).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_12 (336346984).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_13 (386057993).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_14 (247428245).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_15 (231982292).ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 4,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_16 (933837222).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_17 (64967114).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_18 (502531471).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_19 (842545490).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F28_MENU_C1_20 (457395049).ogg"] = 2,
    -- Nancy Wheeler
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08_01 (961668418).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 4,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08_02 (198218453).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08_03 (190556786).ogg"] = {
        ["callback"] = FindNancy,
        ["duration"] = 3,
    },
    -- Robin Buckley
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08b_01 (473721481).ogg"] = 2,
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08b_02 (411245468).ogg"] = 2,
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_F08b_03 (478873811).ogg"] = 3,
    -- Steve Harrington
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11_01 (451757239).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11_02 (863112781).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11_03 (954573316).ogg"] = {
        ["callback"] = FindSteve,
        ["duration"] = 3,
    },
    -- Jonathan Byers
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11b_01 (359780622).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11b_02 (371596455).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 4,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M11b_03 (143465706).ogg"] = {
        ["callback"] = FindJonathan,
        ["duration"] = 5,
    },
    -- Dustin Henderson
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24_01 (773566139).ogg"] = {
        ["callback"] = FindDustin,
        ["duration"] = 3,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24_02 (403188032).ogg"] = {
        ["callback"] = FindDustin,
        ["duration"] = 2,
    },
    ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24_03 (762280560).ogg"] = {
        ["callback"] = FindDustin,
        ["duration"] = 2,
    },
    -- Eddie Munson
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24b_01 (628972268).ogg"] = 3,
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24b_02 (856994937).ogg"] = 3,
    -- ["AudioEvent_DIALOG_SVR_F28_MENU_C2_C4_M24b_03 (884668430).ogg"] = 3,
}

ENT.SoundsFolder = "dbd/survivornbs/51eleven/"
ENT.IdleSoundCD_InjuredCorrection = 0.75
ENT.IdleSoundCD_DyingCorrection = 0.75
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