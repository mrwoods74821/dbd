if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s07_ace"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/07ace_visconti/ace_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "dressshoes"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/07ace_visconti/"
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
            ["scream_long"] = self.SoundsScreamLong,
            ["scream_short"] = self.SoundsScreamShort,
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

        self.SoundsChoked = {
            self.SoundsFolder .. "vo_svr_m03_dying 28.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 40.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 46.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 50.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 51.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 57.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 76.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 93.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 98.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 107.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 109.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 116.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 121.ogg",
            self.SoundsFolder .. "vo_svr_m03_dying 123.ogg"
        }

        self.SoundsScreamDown = self.SoundsScreamShort
    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)