if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s32_ada"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/32ada_wong/ada_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "highheels"

-- Sounds --
local function FindLeon(self)
    local leoncolor = Color(41, 71, 117)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local leons = ents.FindByClass("npc_drg_dbd_s27_leon")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, leon in ipairs(leons) do

        local leoneyepos = leon:GetPos() + leon:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = leoneyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s27_leon" then
            debugoverlay.Line(eyepos, leoneyepos, 3, leoncolor, true)
            debugoverlay.Sphere(leoneyepos, 1, 3, leoncolor, true)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, leoneyepos, 3, color_white, true)
            debugoverlay.Sphere(leoneyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

local function FindResidents(self)

    local found = {}
    local residents = {
        "npc_drg_dbd_s26_jill",
        "npc_drg_dbd_s26_claire",
        "npc_drg_dbd_s26_sheva",
        "npc_drg_dbd_s27_leon",
        "npc_drg_dbd_s27_carlos",
        "npc_drg_dbd_s27_chris",
        "npc_drg_dbd_s32_ada",
        "npc_drg_dbd_s33_rebecca",
    }
    for i, resident in ipairs(residents) do
        table.Add(found, ents.FindByClass(resident))
    end
    
    local eyepos = self:GetPos() + self:GetUp() * 60
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, friend in ipairs(found) do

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

ENT.DialoguesMenu = {
    ["vo_svr_f17_menu_c1_a_01.ogg"] = 2,
    ["vo_svr_f17_menu_c1_a_04.ogg"] = 2,
    ["vo_svr_f17_menu_c1_a_05.ogg"] = 2,
    ["vo_svr_f17_menu_c1_b_02.ogg"] = 3,
    ["vo_svr_f17_menu_c1_b_03.ogg"] = 3,
    ["vo_svr_f17_menu_c1_c_02.ogg"] = 3,
    ["vo_svr_f17_menu_c1_c_04.ogg"] = 3,
    ["vo_svr_f17_menu_c1_c_05.ogg"] = 3,
    ["vo_svr_f17_menu_c1_d_02.ogg"] = 3,
    ["vo_svr_f17_menu_c1_d_04.ogg"] = 3,
    ["vo_svr_f17_menu_c1_d_05.ogg"] = 3,
    ["vo_svr_f17_menu_c1_e_01.ogg"] = 6,
    ["vo_svr_f17_menu_c1_e_02.ogg"] = 6,
    ["vo_svr_f17_menu_c1_e_05.ogg"] = 6,
    ["vo_svr_f17_menu_c1_f_01.ogg"] = 3,
    ["vo_svr_f17_menu_c1_f_02.ogg"] = 3,
    ["vo_svr_f17_menu_c1_f_04.ogg"] = 3,
    ["vo_svr_f17_menu_c1_g_03.ogg"] = 3,
    ["vo_svr_f17_menu_c1_g_04.ogg"] = 3,
    ["vo_svr_f17_menu_c4_a_01.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c4_a_02.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c4_a_04.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c4_a_05.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c4_b_01.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c4_b_03.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c4_b_04.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c4_c_01.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 6,
    },
    ["vo_svr_f17_menu_c4_c_02.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 6,
    },
    ["vo_svr_f17_menu_c4_c_03.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 6,
    },
    ["vo_svr_f17_menu_c4_d_02.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c4_d_05.ogg"] = {
        ["callback"] = FindLeon,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c5_a_03.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c5_a_04.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c5_a_05.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c5_b_01.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c5_b_03.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c5_b_04.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 2,
    },
    ["vo_svr_f17_menu_c7_a_01.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c7_a_02.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 3,
    },
    ["vo_svr_f17_menu_c7_a_05.ogg"] = {
        ["callback"] = FindResidents,
        ["duration"] = 3,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/32ada_wong/"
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