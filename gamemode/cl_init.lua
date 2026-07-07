include("shared.lua")
include("cl_hud.lua")
include("cl_net.lua")
include("cl_editor.lua")

-- DBD NPC client UI / HUD / convars / killicons
-- sh_dbd_survivor_setup and sh_dbd_lockers are pulled in via shared.lua above.
include("cl_dbd_nb_helpers.lua")
include("cl_dbd_killer_settings.lua")
include("cl_dbd_killer_convars_abc.lua")
include("cl_dbd_killer_convars_defg.lua")
include("cl_dbd_killer_convars_higkl.lua")
include("cl_dbd_killer_convars_mnop.lua")
include("cl_dbd_killer_convars_qz.lua")
include("cl_dbd_survivor_hud.lua")
include("cl_dbd_survivor_menu.lua")
include("cl_dbd_killicons.lua")
include("cl_dbd_music.lua")
include("sh_terror_radius.lua")
include("cl_terror_radius_readme.lua")

hook.Add("InitPostEntity", "DBD_DisableAddonHUD", function()
    RunConsoleCommand("dbd_nb_enablehealth", "0")
    RunConsoleCommand("dbd_nb_enablenvhelper", "0")
    RunConsoleCommand("dbd_nb_enablenvtoggle", "0")
end)

function GM:SpawnMenuOpen()
    return false
end

function GM:ContextMenuOpen()
    return false
end

function GM:ScoreboardShow()
    return false
end

-- Completely disable the chatbox: no opening, no messages displayed.
function GM:StartChat(isTeamChat)
    chat.Close()
    return true
end

function GM:ChatText(index, name, text, type)
    return true
end

function GM:OnPlayerChat(ply, text, teamChat, isDead)
    return true
end

function GM:PlayerBindPress(ply, bind, pressed)
    if bind == "say" or bind == "say_team" then
        return true
    end
end
