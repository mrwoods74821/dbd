if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s46_orela"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/46orela_rose/orela_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "dressshoes"

-- Sounds --
ENT.DialoguesHealing = {
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_01 (137147385).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_02 (406827274).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_03 (162224782).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_04 (4666812).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_05 (562829565).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_06 (687544588).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_07 (598979481).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_08 (91575985).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_09 (719118057).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_10 (299485128).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_11 (756413320).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_12 (925313410).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_13 (46680353).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_14 (635122646).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HEALING_15 (687747181).ogg"] = 3,
}

ENT.DialoguesHelped = {
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_01 (773148174).ogg"] = 1,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_02 (825858524).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_03 (668638471).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_04 (797624961).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_05 (323182756).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_06 (439246649).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_07 (311141329).ogg"] = 3,
    -- Unhook
    -- ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_08 (987369084).ogg"] = 2,
    -- ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_09 (809227541).ogg"] = 2,
    -- ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_HELPED_10 (9655347).ogg"] = 2,
}

ENT.DialoguesStart = {
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_01 (598162436).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_02 (132778976).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_03 (111561850).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_04 (912176443).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_05 (840540114).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_06 (423602109).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_07 (118716998).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_08 (371038056).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_09 (139743906).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_GAMEPLAY_TRIAL_START_10 (359134600).ogg"] = 3,
}

ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_01 (481025430).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_02 (1040444727).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_03 (811634600).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_04 (70974765).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_05 (319515480).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_06 (499829770).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_07 (1066410663).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_08 (115686225).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_09 (40477233).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_10 (1060782028).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_11 (892188972).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_12 (185508825).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_13 (1042797616).ogg"] = 7,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_14 (397731889).ogg"] = 7,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_15 (651511830).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_16 (36999879).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_17 (546178763).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_18 (846678734).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_19 (363878408).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_20 (215801051).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_21 (650791008).ogg"] = 2,
    ["AudioEvent_DIALOG_SVR_F25_MENU_C1_22 (827273516).ogg"] = 5,
}

ENT.SoundsFolder = "dbd/survivornbs/46orela_rose/"
ENT.IdleSoundCD_InjuredCorrection = 0.8
ENT.IdleSoundCD_DyingCorrection = 1.25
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