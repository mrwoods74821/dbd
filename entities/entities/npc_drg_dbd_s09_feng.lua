if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s09_feng"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/09feng_min/feng_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "sneakers"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/09feng_min/"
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
            ["scream_short"] = self.SoundsScreamDown,
            ["scream_long"] = self.SoundsScreamLong,
            ["scream_scare"] = self.SoundsScreamShort,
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
            self.SoundsFolder .. "vo_svr_f05_dying_012.ogg",
            self.SoundsFolder .. "vo_svr_f05_dying_016.ogg",
            self.SoundsFolder .. "vo_svr_f05_dying_017.ogg",
            self.SoundsFolder .. "vo_svr_f05_dying_018.ogg",
            self.SoundsFolder .. "vo_svr_f05_hooked_009.ogg",
            self.SoundsFolder .. "vo_svr_f05_hooked_028.ogg",
            self.SoundsFolder .. "vo_svr_f05_hooked_035.ogg"
        }

    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)