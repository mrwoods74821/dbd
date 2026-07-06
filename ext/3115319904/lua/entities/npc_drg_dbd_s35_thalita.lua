if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s35_thalita"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/35thalita_lyra/thalita_ref.mdl"
}
ENT.Woman = true
ENT.Footwear = "flipflops"

-- Sounds --
local function FindRenato(self)
    local renatocolor = Color(54, 118, 143)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local renatos = ents.FindByClass("npc_drg_dbd_s36_renato")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, renato in ipairs(renatos) do

        local renatoeyepos = renato:GetPos() + renato:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = renatoeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s36_renato" then
            debugoverlay.Line(eyepos, renatoeyepos, 3, renatocolor, true)
            debugoverlay.Sphere(renatoeyepos, 1, 3, renatocolor, true)
            timer.Simple(math.random(2, 4), function()
                if IsValid(renato) and not renato:IsPossessed() then
                    renato:PlayDialogue(renato.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, renatoeyepos, 3, color_white, true)
            debugoverlay.Sphere(renatoeyepos, 1, 3, color_white, true)
        end

    end

    return true -- Don't play dialogue
end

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
            timer.Simple(math.random(2, 4), function()
                if IsValid(friend) and not friend:IsPossessed() and friend:GetClass() == "npc_drg_dbd_s36_renato" and math.random(0, 1) == 1 then
                    friend:PlayDialogue(friend.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesMenu = {
    ["vo_svr_f19_menu_c2_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c2_c_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_c_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_c_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_c_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_c_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_d_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c2_d_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_d_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_d_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c2_d_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c2_f_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c2_f_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c2_f_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c2_f_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c2_f_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c4_a_01.ogg"] = 2,
    ["vo_svr_f19_menu_c4_a_02.ogg"] = 1,
    ["vo_svr_f19_menu_c4_a_03.ogg"] = 1,
    ["vo_svr_f19_menu_c4_a_04.ogg"] = 1,
    ["vo_svr_f19_menu_c4_a_05.ogg"] = 1,
    ["vo_svr_f19_menu_c4_b_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c4_b_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_b_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_b_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_b_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_c_01.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_c_02.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_c_03.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_c_04.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_c_05.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_d_01.ogg"] = 2,
    ["vo_svr_f19_menu_c4_d_02.ogg"] = 2,
    ["vo_svr_f19_menu_c4_d_03.ogg"] = 2,
    ["vo_svr_f19_menu_c4_d_04.ogg"] = 2,
    ["vo_svr_f19_menu_c4_d_05.ogg"] = 2,
    ["vo_svr_f19_menu_c4_e_01.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_e_02.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_e_03.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_e_04.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_e_05.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_f_01.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_f_02.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_f_03.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c4_f_04.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c4_f_05.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_b_01.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_b_02.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_b_03.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c9_b_04.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_b_05.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_c_01.ogg"] = 2,
    ["vo_svr_f19_menu_c9_c_02.ogg"] = 2,
    ["vo_svr_f19_menu_c9_c_03.ogg"] = 2,
    ["vo_svr_f19_menu_c9_c_04.ogg"] = 2,
    ["vo_svr_f19_menu_c9_c_05.ogg"] = 2,
    ["vo_svr_f19_menu_c9_d_01.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_d_02.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_d_03.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_d_04.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c9_d_05.ogg"] = {
        ["callback"] = FindRenato,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_b_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c10_b_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 3,
    },
    ["vo_svr_f19_menu_c10_b_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_b_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_b_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_c_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_c_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_c_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_c_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_c_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_d_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_d_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_d_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_d_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_d_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_e_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_e_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_e_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_e_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_e_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_f_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_f_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_f_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_f19_menu_c10_f_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_f19_menu_c10_f_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/35thalita_lyra/"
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