if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s29_jonah"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/29jonah_vasquez/jonah_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "sneakers"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/29jonah_vasquez/"
if SERVER then
    function ENT:LoadSurvivorSounds()

        local creator = self:GetCreator()
        local cvarServerSetup = GetConVar("dbd_survivor_server_setup")
        local cvarJonahVoice = GetConVar("dbd_survivor_s29_voice")
        local voicenum = cvarJonahVoice:GetInt()

        if voicenum == 0 or (
            not cvarServerSetup:GetBool() and
            creator:GetInfoNum("dbd_survivor_s29_voice", cvarJonahVoice:GetDefault()) == 0
        ) then
            self.SoundsFolder = "dbd/survivornbs/29jonah_vasquez/original/"
        end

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

    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)