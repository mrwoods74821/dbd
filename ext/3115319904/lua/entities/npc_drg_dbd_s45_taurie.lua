if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s45_taurie"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/45taurie_cain/taurie_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "sneakers"

-- Sounds --
ENT.DialoguesMenu = {
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_01 (695364533).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_02 (615619576).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_03 (269619843).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_04 (882265145).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_05 (723749251).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_06 (956031810).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_07 (352314650).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_08 (1045772039).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_09 (457379142).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_10 (646423983).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_11 (876535608).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_12 (265660320).ogg"] = 4,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_13 (527448705).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_14 (952707106).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_15 (251804653).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_16 (498602430).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_17 (826311971).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_18 (272643157).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_19 (536206177).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_20 (530116582).ogg"] = 3,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_21 (975546970).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_22 (535499537).ogg"] = 5,
    ["AudioEvent_DIALOG_SVR_F24_MENU_C1_23 (664066677).ogg"] = 4,
}

ENT.SoundsFolder = "dbd/survivornbs/45taurie_cain/"
ENT.IdleSoundCD_InjuredCorrection = 1.25
ENT.IdleSoundCD_DyingCorrection = 1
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