if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s41_sable"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/41sable_ward/sable_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "boots"

-- Sounds --
local function FindFriends(self)

    local friends = ents.FindByClass("npc_drg_dbd_s*")
    local eyepos = self:GetPos() + self:GetUp() * 60
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, friend in ipairs(friends) do

        if friend == self then continue end

        local friendeyepos = friend:GetPos() + friend:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = friendeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        debugoverlay.Line(eyepos, friendeyepos, 3, color_white, true)
        debugoverlay.Sphere(friendeyepos, 1, 3, color_white, true)
        if IsValid(trace.Entity) and trace.Entity:GetNWBool("DBD_IsSurvivor", false) then
            return false -- Play dialogue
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
    ["vo_svr_f21_dialog_menu_c1_01.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_02.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_03.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c1_04.ogg"] = 4,
    ["vo_svr_f21_dialog_menu_c1_05.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c1_06.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_07.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_08.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_09.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c1_10.ogg"] = 3,
    ["vo_svr_f21_dialog_menu_c8_01.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 6,
    },
    ["vo_svr_f21_dialog_menu_c8_02.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 6,
    },
    ["vo_svr_f21_dialog_menu_c8_03.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 3,
    },
    ["vo_svr_f21_dialog_menu_c8_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 4,
    },
    ["vo_svr_f21_dialog_menu_c8_05.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 4,
    },
    ["vo_svr_f21_dialog_menu_c8_06.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 5,
    },
    ["vo_svr_f21_dialog_menu_c8_07.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_08.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 4,
    },
    ["vo_svr_f21_dialog_menu_c8_09.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f21_dialog_menu_c8_10.ogg"] = 2,
    ["vo_svr_f21_dialog_menu_c8_11.ogg"] = 6,
    ["vo_svr_f21_dialog_menu_c8_12.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_13.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_14.ogg"] = 6,
    ["vo_svr_f21_dialog_menu_c8_15.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_16.ogg"] = 6,
    ["vo_svr_f21_dialog_menu_c8_17.ogg"] = 3,
    ["vo_svr_f21_dialog_menu_c8_18.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_19.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f21_dialog_menu_c8_20.ogg"] = 3,
    ["vo_svr_f21_dialog_menu_c8_21.ogg"] = 4,
    ["vo_svr_f21_dialog_menu_c8_22.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_23.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_24.ogg"] = {
        ["callback"] = Campfire,
        ["duration"] = 4,
    },
    ["vo_svr_f21_dialog_menu_c8_25.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 5,
    },
    ["vo_svr_f21_dialog_menu_c8_26.ogg"] = 7,
    ["vo_svr_f21_dialog_menu_c8_27.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_28.ogg"] = 5,
    ["vo_svr_f21_dialog_menu_c8_29.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f21_dialog_menu_c8_30.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 6,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/41sable_ward/"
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