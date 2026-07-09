include("shared.lua")
include("client/hud.lua")
include("client/net.lua")
include("client/editor.lua")
include("client/locker_esp.lua")

-- DBD NPC client UI / HUD / convars / killicons
-- shared/survivor_setup.lua and shared/lockers.lua are pulled in via shared.lua above.
include("client/nb_helpers.lua")
include("client/aura_helper.lua")
include("client/killer/settings.lua")
include("client/killer/convars/abc.lua")
include("client/killer/convars/defg.lua")
include("client/killer/convars/higkl.lua")
include("client/killer/convars/mnop.lua")
include("client/killer/convars/qz.lua")
include("client/survivor/hud.lua")
include("client/survivor/menu.lua")
include("client/killicons.lua")
include("client/music.lua")
include("shared/terror_radius.lua")
include("client/terror_radius_readme.lua")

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
