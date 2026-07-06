if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot_dbdsurvivor"
ENT.PrintName = "#npc_drg_dbd_s43_lara"
ENT.Category = "Dead by Daylight - Survivors"
ENT.Models = {
    "models/dbd/survivornbs/43lara_croft/lara_ref.mdl"
}
ENT.Woman = false
ENT.Footwear = "boots"

-- Sounds --
ENT.DialoguesChase = {
    ["vo_svr_f23_dialog_gameplay_chase_start_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_chase_start_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_chase_start_03.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_chase_start_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_chase_start_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_chase_start_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_chase_start_07.ogg"] = 1,
}
ENT.DialoguesDown = {
    ["vo_svr_f23_dialog_gameplay_down_0vv6.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_down_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_down_02.ogg"] = 4,
    ["vo_svr_f23_dialog_gameplay_down_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_down_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_down_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_down_07.ogg"] = 3,
}
ENT.DialoguesExitGates = {
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_02.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_06.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_opening_exit_gate_07.ogg"] = 2,
}
ENT.DialoguesGrabbed = {
    ["vo_svr_f23_dialog_gameplay_captured_01.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_captured_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_captured_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_captured_04.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_captured_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_captured_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_captured_07.ogg"] = 2,
}
ENT.DialoguesHelped = {
    ["vo_svr_f23_dialog_gameplay_being_healed_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_being_healed_02.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_being_healed_03.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_being_healed_04.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_being_healed_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_being_healed_06.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_being_healed_07.ogg"] = 1,
}
ENT.DialoguesHookedA = {
    ["vo_svr_f23_dialog_gameplay_hook_a_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_hook_a_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_05.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_hook_a_06.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_07.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_08.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_09.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_a_10.ogg"] = 2,
}
ENT.DialoguesHookedB = {
    ["vo_svr_f23_dialog_gameplay_hook_b_01.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_hook_b_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_hook_b_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_b_04.ogg"] = 3,
    ["vo_svr_f23_dialog_gameplay_hook_b_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_hook_b_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_hook_b_07.ogg"] = 1,
}
ENT.DialoguesIdle = {
    ["vo_svr_f23_dialog_gameplay_idle_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_idle_02.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_idle_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_idle_04.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_idle_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_idle_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_idle_07.ogg"] = 2,
}
ENT.DialoguesLockerFound = {
    ["vo_svr_f23_dialog_gameplay_locker_found_01.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_locker_found_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_locker_found_03.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_locker_found_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_locker_found_05.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_locker_found_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_locker_found_07.ogg"] = 1,
}
ENT.DialoguesSkillcheckFail = {
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_01.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_02.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_04.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_05.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_06.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_fail_skillcheck_07.ogg"] = 2,
}
ENT.DialoguesEscape = {
    ["vo_svr_f23_dialog_gameplay_trial_escape_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_escape_02.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_trial_escape_03.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_escape_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_escape_05.ogg"] = 1,
    ["vo_svr_f23_dialog_gameplay_trial_escape_06.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_escape_07.ogg"] = 2,
}
ENT.DialoguesStart = {
    ["vo_svr_f23_dialog_gameplay_trial_start_01.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_start_02.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_start_03.ogg"] = 3,
    ["vo_svr_f23_dialog_gameplay_trial_start_04.ogg"] = 2,
    ["vo_svr_f23_dialog_gameplay_trial_start_05.ogg"] = 3,
    ["vo_svr_f23_dialog_gameplay_trial_start_06.ogg"] = 4,
    ["vo_svr_f23_dialog_gameplay_trial_start_07.ogg"] = 3,
    ["vo_svr_f23_dialog_gameplay_trial_start_08.ogg"] = 3,
}
ENT.DialoguesMenu = {
    ["vo_svr_f23_dialog_menu_c1_01.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c1_02.ogg"] = 1,
    ["vo_svr_f23_dialog_menu_c1_03.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c1_04.ogg"] = 1,
    ["vo_svr_f23_dialog_menu_c1_05.ogg"] = 3,
    ["vo_svr_f23_dialog_menu_c1_06.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c1_07.ogg"] = 4,
    ["vo_svr_f23_dialog_menu_c8_01.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c8_02.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c8_03.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c8_04.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c8_05.ogg"] = 2,
    ["vo_svr_f23_dialog_menu_c8_06.ogg"] = 3,
    ["vo_svr_f23_dialog_menu_c8_07.ogg"] = 2,
}
ENT.SoundsFolder = "dbd/survivornbs/43lara_croft/"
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
            ["scream_scared"] = self.SoundsScreamShort,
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