if not DrGBase then return end -- return if DrGBase isn't installed

ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s44_trevor"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {"models/dbd/survivornbs/44trevor_belmont/trevor_ref.mdl"}
ENT.Woman = false
ENT.Footwear = "boots"

-- Sounds --
ENT.DialoguesStart = {
    ["vo_svr_m22_dialog_gameplay_trial_start_01.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_02.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_03.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_04.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_05.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_06.ogg"] = 4,
    ["vo_svr_m22_dialog_gameplay_trial_start_07.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_08.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_09.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_10.ogg"] = 4,
    ["vo_svr_m22_dialog_gameplay_trial_start_11.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_12.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_13.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_14.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_15.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_16.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_17.ogg"] = 3,
    ["vo_svr_m22_dialog_gameplay_trial_start_18.ogg"] = 2,
    ["vo_svr_m22_dialog_gameplay_trial_start_19.ogg"] = 3,
}
ENT.DialoguesMenu = {
    ["vo_svr_m22_dialog_menu_c1_01.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_02.ogg"] = 5,
    ["vo_svr_m22_dialog_menu_c1_03.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_04.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_05.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_06.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_07.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_08.ogg"] = 4,
    ["vo_svr_m22_dialog_menu_c1_09.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_10.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_11.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_12.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_13.ogg"] = 4,
    ["vo_svr_m22_dialog_menu_c1_14.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_15.ogg"] = 3,
    ["vo_svr_m22_dialog_menu_c1_16.ogg"] = 2,
    ["vo_svr_m22_dialog_menu_c1_17.ogg"] = 5,
}
ENT.SoundsFolder = "dbd/survivornbs/44trevor_belmont/"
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
            ["scream_scared"] = self.SoundsScreamShort,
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