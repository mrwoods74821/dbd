if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s19_nancy"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/19nancy_wheeler/nancy_9_4_2_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "sneakers"

-- Sounds --
ENT.SoundsFolder = "dbd/survivornbs/19nancy_wheeler/"
ENT.SoundPitchCorrection = 10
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
            ["scream_short_hit"] = self.SoundsScreamDown,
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

    function ENT:SetCustomBodygroups()

        local model = "models/dbd/survivornbs/19nancy_wheeler/nancy_9_4_0_ref.mdl"
        local creator = self:GetCreator()
        local cvarServerSetup = GetConVar("dbd_survivor_server_setup")
        local cvarNancyModel = GetConVar("dbd_survivor_s19_model")
        local modelnum = cvarNancyModel:GetInt()

        if modelnum == 0 or (
            not cvarServerSetup:GetBool() and
            creator:GetInfoNum("dbd_survivor_s19_model", cvarNancyModel:GetDefault()) == 0
        ) then
            -- Original Model
            model = "models/dbd/survivornbs/19nancy_wheeler/nancy_ref.mdl"
            self.Models = {model}
            self:SetModel(model)
        elseif modelnum == 1 or (
            not cvarServerSetup:GetBool() and
            creator:GetInfoNum("dbd_survivor_s19_model", cvarNancyModel:GetDefault()) == 1
        ) then
            -- 9.4.0 Model
            model = "models/dbd/survivornbs/19nancy_wheeler/nancy_9_4_0_ref.mdl"
            self.Models = {model}
            self:SetModel(model)
            self:SetSkin(1)
        elseif modelnum == 2 then
            -- 9.4.1 Model
            model = "models/dbd/survivornbs/19nancy_wheeler/nancy_9_4_0_ref.mdl"
            self.Models = {model}
            self:SetModel(model)
            self:SetSkin(0)
        end

    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)