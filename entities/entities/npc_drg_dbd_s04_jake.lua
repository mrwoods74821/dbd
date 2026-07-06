if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s04_jake"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/04jake_park/jake_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "boots"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/04jake_park/"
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

        self.SoundsDying = self.SoundsInjured
        self.SoundsCaptured = self.SoundsInjured

        self.SoundsChoked = {
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_01.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_02.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_03.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_04.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_05.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_06.ogg",
            self.SoundsFolder .. "vo_svr_m02_hooked_hurt_07.ogg"
        }

        self.SoundsScreamShort = {
            self.SoundsFolder .. "vo_svr_m02_scream_short_01.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_02.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_03.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_04.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_05.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_06.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_07.ogg"
        }

        self.SoundsScreamDown = {
            self.SoundsFolder .. "vo_svr_m02_scream_short_01.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_02.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_03.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_04.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_05.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_06.ogg",
            self.SoundsFolder .. "vo_svr_m02_scream_short_07.ogg"
        }
    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)