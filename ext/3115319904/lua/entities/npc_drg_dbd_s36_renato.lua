if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s36_renato"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/36renato_lyra/renato_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "flipflops"

-- Sounds --
local function FindThalita(self)
    local thalitacolor = Color(178, 57, 189)
    local eyepos = self:GetPos() + self:GetUp() * 60
    local thalitas = ents.FindByClass("npc_drg_dbd_s35_thalita")
    local maxs = Vector(1, 1, 1)
    local mins = Vector(-1, -1, -1)

    for i, thalita in ipairs(thalitas) do

        local thalitaeyepos = thalita:GetPos() + thalita:GetUp() * 60
        local trace = util.TraceHull({
            start = eyepos,
            endpos = thalitaeyepos,
            maxs = maxs,
            mins = mins,
            filter = self,
        })

        if IsValid(trace.Entity) and trace.Entity:GetClass() == "npc_drg_dbd_s35_thalita" then
            debugoverlay.Line(eyepos, thalitaeyepos, 3, thalitacolor, true)
            debugoverlay.Sphere(thalitaeyepos, 1, 3, thalitacolor, true)
            timer.Simple(math.random(2, 4), function()
                if IsValid(thalita) then
                    if IsValid(thalita) and not thalita:IsPossessed() then
                    thalita:PlayDialogue(thalita.DialoguesMenu)
                end
                end
            end)
            return false -- Play dialogue
        else
            debugoverlay.Line(eyepos, thalitaeyepos, 3, color_white, true)
            debugoverlay.Sphere(thalitaeyepos, 1, 3, color_white, true)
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
                if IsValid(friend) and not friend:IsPossessed() and friend:GetClass() == "npc_drg_dbd_s35_thalita" and math.random(0, 1) == 1 then
                    friend:PlayDialogue(friend.DialoguesMenu)
                end
            end)
            return false -- Play dialogue
        end

    end

    return true -- Don't play dialogue
end

ENT.DialoguesMenu = {
    ["vo_svr_m17_menu_c2_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_b_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_b_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c2_b_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c2_b_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c2_b_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c2_c_01.ogg"] = 1,
    ["vo_svr_m17_menu_c2_c_02.ogg"] = 1,
    ["vo_svr_m17_menu_c2_c_03.ogg"] = 1,
    ["vo_svr_m17_menu_c2_c_04.ogg"] = 1,
    ["vo_svr_m17_menu_c2_d_01.ogg"] = 1,
    ["vo_svr_m17_menu_c2_d_02.ogg"] = 2,
    ["vo_svr_m17_menu_c2_d_03.ogg"] = 2,
    ["vo_svr_m17_menu_c2_d_04.ogg"] = 2,
    ["vo_svr_m17_menu_c2_d_05.ogg"] = 1,
    ["vo_svr_m17_menu_c4_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_b_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_b_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_b_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_b_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_b_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_c_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_c_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_c_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_c_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_d_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_d_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_d_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_d_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_d_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_e_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_e_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_e_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_e_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_f_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_f_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_f_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c4_f_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c4_f_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_a_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_a_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_a_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_a_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_a_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_c_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_c_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_c_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_c_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_c_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c9_d_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_d_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_d_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_d_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_d_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_f_01.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_f_02.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_f_03.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_f_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c9_f_05.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_a_01.ogg"] = 1,
    ["vo_svr_m17_menu_c10_a_02.ogg"] = 2,
    ["vo_svr_m17_menu_c10_a_03.ogg"] = 1,
    ["vo_svr_m17_menu_c10_a_04.ogg"] = 1,
    ["vo_svr_m17_menu_c10_a_05.ogg"] = 1,
    ["vo_svr_m17_menu_c10_b_01.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_b_02.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_b_03.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_b_04.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_b_05.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_c_01.ogg"] = 1,
    ["vo_svr_m17_menu_c10_c_02.ogg"] = 1,
    ["vo_svr_m17_menu_c10_c_03.ogg"] = 1,
    ["vo_svr_m17_menu_c10_c_04.ogg"] = 1,
    ["vo_svr_m17_menu_c10_c_05.ogg"] = 1,
    ["vo_svr_m17_menu_c10_d_01.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_d_02.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_d_03.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_d_04.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_d_05.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_e_01.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_e_02.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_e_03.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_e_04.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_e_05.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_f_01.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_f_02.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 2,
    },
    ["vo_svr_m17_menu_c10_f_03.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
    ["vo_svr_m17_menu_c10_f_04.ogg"] = {
        ["callback"] = FindThalita,
        ["duration"] = 1,
    },
}
ENT.SoundsFolder = "dbd/survivornbs/36renato_lyra/"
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