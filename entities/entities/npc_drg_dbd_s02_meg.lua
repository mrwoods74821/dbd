if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s02_meg"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/02meg_thomas/meg_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "sneakers"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/02meg_thomas/"
if SERVER then
    function ENT:LoadSurvivorSounds()
        local soundFiles = file.Find("sound/" .. self.SoundsFolder .. "*.ogg", "GAME")
        local soundTables = {
            ["grunt_cough"] = self.SoundsCough,
            ["effort_hard"] = self.SoundsEffortHard,
            ["effort_light"] = self.SoundsEffortLight,
            ["falling"] = self.SoundsFalling,
            ["hurt_hard"] = self.SoundsHurtHard,
            ["hurt_light"] = self.SoundsHurtLight,
            ["land_hard"] = self.SoundsLandHard,
            ["land_light"] = self.SoundsLandLight,
            ["scream_long"] = self.SoundsScreamLong,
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

        self.SoundsCaptured = {
            self.SoundsFolder .. "vo_svr_f01_dying_breath_01.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_02.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_03.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_07.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_08.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_10.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_11.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_12.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_13.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_14.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_15.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_16.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_breath_17.ogg"
        }

        self.SoundsChoked = {
            self.SoundsFolder .. "vo_svr_f01_dying_cough_01.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_cough_02.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_cough_03.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_cough_04.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_cough_05.ogg",
            self.SoundsFolder .. "vo_svr_f01_dying_cough_06.ogg"
        }

        self.SoundsScreamShort = {
            self.SoundsFolder .. "vo_svr_f01_scream_short_01.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_02.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_03.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_04.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_05.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_06.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_09.ogg"
        }

        self.SoundsScreamDown = {
            self.SoundsFolder .. "vo_svr_f01_scream_short_03.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_04.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_05.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_06.ogg",
            self.SoundsFolder .. "vo_svr_f01_scream_short_09.ogg"
        }
    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)