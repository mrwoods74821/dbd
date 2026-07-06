if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s47_rick"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/47rick_grimes/rick_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "dressshoes"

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

ENT.DialoguesEscape = {
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_01 (879562490).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_02 (989919785).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_03 (859027200).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_04 (885917403).ogg"] = 6,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_05 (314441200).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_06 (297132374).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_07 (238080830).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_08 (711569434).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_09 (903024774).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_ESCAPED_10 (388344897).ogg"] = 4,
}

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_01 (595264472).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_02 (827971700).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_03 (714587828).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_04 (879649034).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_05 (392187728).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_06 (333474253).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_07 (528069090).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_08 (918838281).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_09 (669672023).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_10 (318642358).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_11 (948425819).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_12 (332978510).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_13 (445112596).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_14 (322712523).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_15 (547070240).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_16 (846794637).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_17 (328068360).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_18 (36355829).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_19 (954651682).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_GAMEPLAY_TRIAL_START_20 (542287292).ogg"] = 7,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_01 (721628401).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_02 (1071602052).ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 4,
    },
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_03 (112928651).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_04 (811091995).ogg"] = 6,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_05 (1066045467).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_06 (225777199).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_07 (195846362).ogg"] = 6,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_08 (77074921).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_09 (1036730659).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_10 (723647063).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_11 (746572485).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_12 (804542073).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_13 (268633633).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_14 (382659333).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_15 (987340748).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_16 (236057747).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_17 (41446033).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_18 (889846003).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_19 (130806415).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_M23_MENU_C1_20 (28088243).ogg"] = 3,
}

ENT.SoundsFolder = "dbd/survivornbs/47rick_grimes/"
ENT.SoundPitchCorrection = -5
ENT.IdleSoundCD_InjuredCorrection = 0.85
ENT.IdleSoundCD_DyingCorrection = 0.8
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
            -- ["captured"] = self.SoundsCaptured,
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

        self.SoundsCaptured = self.SoundsDying
    end
    
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)