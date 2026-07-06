if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s42_baermar"
ENT.Category = "Dead by Daylight - Survivors"
ENT.IconOverride = "entities/npc_drg_dbd_s42_troupe.png"
ENT.Models = {
    "models/dbd/survivornbs/42troupe/troupe_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "dressshoes"

-- Sounds --
local function FindAestri(self)
    local aestricolor = Color(102, 24, 15)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local aestris = ents.FindByClass("npc_drg_dbd_s42_aestri")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, aestri in ipairs(aestris) do

        local aestrieyepos = aestri:GetPos() + aestri:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = aestrieyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s42_aestri" then
            debugoverlay.Line(eyepos, aestrieyepos, 3, aestricolor, true)
            debugoverlay.Sphere(aestrieyepos, 1, 3, aestricolor, true)
            timer.Simple(math.random(2, 4), function()
                if IsValid(aestri) and not aestri:IsPossessed() then
                    aestri:PlayDialogue(aestri.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, aestrieyepos, 3, color_white, true)
            debugoverlay.Sphere(aestrieyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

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

ENT.DialoguesMenu = {
    ["vo_svr_m21_dialog_menu_c1_01.ogg"] = 2,
    ["vo_svr_m21_dialog_menu_c1_02.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_03.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_04.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_05.ogg"] = 2,
    ["vo_svr_m21_dialog_menu_c1_06.ogg"] = 6,
    ["vo_svr_m21_dialog_menu_c1_07.ogg"] = 4,
    ["vo_svr_m21_dialog_menu_c1_08.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 5,
    },
    ["vo_svr_m21_dialog_menu_c1_09.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_10.ogg"] = 5,
    ["vo_svr_m21_dialog_menu_c1_11.ogg"] = 4,
    ["vo_svr_m21_dialog_menu_c1_12.ogg"] = 4,
    ["vo_svr_m21_dialog_menu_c1_13.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_14.ogg"] = 4,
    ["vo_svr_m21_dialog_menu_c1_15.ogg"] = 3,
    ["vo_svr_m21_dialog_menu_c1_16.ogg"] = 2,
    ["vo_svr_m21_dialog_menu_c1_17.ogg"] = 4,
    ["vo_svr_m21_dialog_menu_c1_18.ogg"] = 2,
    ["vo_svr_m21_dialog_menu_c1_19.ogg"] = 8,
    ["vo_svr_m21_dialog_menu_c1_20.ogg"] = 5,
    ["vo_svr_m21_dialog_menu_c1_21.ogg"] = 6,
    ["vo_svr_m21_dialog_menu_c4_01.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 3,
    },
    ["vo_svr_m21_dialog_menu_c4_02.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 4,
    },
    ["vo_svr_m21_dialog_menu_c4_03.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 1,
    },
    ["vo_svr_m21_dialog_menu_c4_04.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 3,
    },
    ["vo_svr_m21_dialog_menu_c4_05.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 3,
    },
    ["vo_svr_m21_dialog_menu_c4_06.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 2,
    },
    ["vo_svr_m21_dialog_menu_c4_07.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 3,
    },
    ["vo_svr_m21_dialog_menu_c4_08.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 2,
    },
    ["vo_svr_m21_dialog_menu_c4_09.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 2,
    },
    ["vo_svr_m21_dialog_menu_c4_10.ogg"] = {
        ["callback"] = FindAestri,
        ["duration"] = 5,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/42baermar_uraz/"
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
        self:SetBodygroup(1, 1)
    end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)