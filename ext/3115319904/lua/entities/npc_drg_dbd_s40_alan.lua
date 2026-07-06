if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s40_alan"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/40alan_wake/alan_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "dressshoes"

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

local function Flashlight(self)
    return true -- No possible conditions for now
end

ENT.DialoguesChase = {
    ["vo_svr_m20_dialog_gameplay_chase_01.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_03.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_04.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_05.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_06.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_07.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_08.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_09.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_chase_10.ogg"] = 1,
}
ENT.DialoguesDown = {
    ["vo_svr_m20_dialog_gameplay_down_01.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_04.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_05.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_07.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_08.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_down_10.ogg"] = 3,
}
ENT.DialoguesExitGates = {
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_01.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_02.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_03.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_04.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_05.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_06.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_07.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_08.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_09.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_exit_gate_opened_10.ogg"] = 2,
}
ENT.DialoguesGrabbed = {
    ["vo_svr_m20_dialog_gameplay_grabbed_01.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_grabbed_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_grabbed_03.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_grabbed_04.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_grabbed_05.ogg"] = 5,
    ["vo_svr_m20_dialog_gameplay_grabbed_06.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_grabbed_07.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_grabbed_08.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_grabbed_09.ogg"] = 5,
    ["vo_svr_m20_dialog_gameplay_grabbed_10.ogg"] = 5,
}
ENT.DialoguesHelped = {
    ["vo_svr_m20_dialog_gameplay_helped_01.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_helped_04.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_helped_05.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_06.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_helped_07.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_08.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_09.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_helped_10.ogg"] = 3,
}
ENT.DialoguesHookedA = {
    ["vo_svr_m20_dialog_gameplay_hooked_a_01.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_a_02.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_a_03.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_a_04.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_a_05.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_a_06.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_a_07.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_a_08.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_a_09.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_hooked_a_10.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_hooked_a_11.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_a_12.ogg"] = 7,
    ["vo_svr_m20_dialog_gameplay_hooked_a_13.ogg"] = 9,
}
ENT.DialoguesHookedB = {
    ["vo_svr_m20_dialog_gameplay_hooked_b_01.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_b_02.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_b_03.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_b_04.ogg"] = 5,
    ["vo_svr_m20_dialog_gameplay_hooked_b_05.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_hooked_b_06.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_hooked_b_07.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_hooked_b_08.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_b_09.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_hooked_b_10.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_hooked_b_11.ogg"] = 5,
    ["vo_svr_m20_dialog_gameplay_hooked_b_12.ogg"] = 6,
    ["vo_svr_m20_dialog_gameplay_hooked_b_13.ogg"] = 5,
    ["vo_svr_m20_dialog_gameplay_hooked_b_14.ogg"] = 4,
}
ENT.DialoguesIdle = {
    ["vo_svr_m20_dialog_gameplay_idle_01.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_02.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_03.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_idle_04.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_05.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_06.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_07.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_idle_08.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_idle_09.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_idle_10.ogg"] = 3,
}
ENT.DialoguesLockerFound = {
    ["vo_svr_m20_dialog_gameplay_locker_found_01.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_locker_found_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_locker_found_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_locker_found_04.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_locker_found_05.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_locker_found_06.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_locker_found_07.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_locker_found_08.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_locker_found_09.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_locker_found_10.ogg"] = 2,
}
ENT.DialoguesSkillcheckFail = {
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_01.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_04.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_05.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_06.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_07.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_08.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_09.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_skill_check_fail_10.ogg"] = 2,
}
ENT.DialoguesEscape = {
    ["vo_svr_m20_dialog_gameplay_trial_escaped_01.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_04.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_05.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_06.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_07.ogg"] = 3,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_08.ogg"] = 4,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_09.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_escaped_10.ogg"] = 4,
}
ENT.DialoguesStart = {
    ["vo_svr_m20_dialog_gameplay_trial_start_01.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_02.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_trial_start_03.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_04.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_05.ogg"] = 1,
    ["vo_svr_m20_dialog_gameplay_trial_start_06.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_07.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_08.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_09.ogg"] = 2,
    ["vo_svr_m20_dialog_gameplay_trial_start_10.ogg"] = 3,
}
ENT.DialoguesMenu = {
    ["vo_svr_m20_dialog_menu_c1_01.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c1_02.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c1_03.ogg"] = 3,
    ["vo_svr_m20_dialog_menu_c1_04.ogg"] = {
        ["callback"] = FindFriends,
        ["duration"] = 2,
    },
    ["vo_svr_m20_dialog_menu_c1_05.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c1_06.ogg"] = 4,
    ["vo_svr_m20_dialog_menu_c1_07.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c1_08.ogg"] = 1,
    ["vo_svr_m20_dialog_menu_c1_09.ogg"] = 1,
    ["vo_svr_m20_dialog_menu_c1_10.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_01.ogg"] = 3,
    ["vo_svr_m20_dialog_menu_c8_02.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_03.ogg"] = 1,
    ["vo_svr_m20_dialog_menu_c8_04.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_05.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_06.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_07.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_08.ogg"] = {
        ["callback"] = Flashlight,
        ["duration"] = 4,
    },
    ["vo_svr_m20_dialog_menu_c8_09.ogg"] = 2,
    ["vo_svr_m20_dialog_menu_c8_10.ogg"] = 4,
}
ENT.SoundsFolder = "dbd/survivornbs/40alan_wake/"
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
            ["running"] = self.SoundsRunning,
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