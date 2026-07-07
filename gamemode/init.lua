AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_hud.lua")
AddCSLuaFile("cl_net.lua")
AddCSLuaFile("cl_editor.lua")

-- DBD NPC client/shared files
AddCSLuaFile("cl_dbd_nb_helpers.lua")
AddCSLuaFile("cl_dbd_killer_settings.lua")
AddCSLuaFile("cl_dbd_killer_convars_abc.lua")
AddCSLuaFile("cl_dbd_killer_convars_defg.lua")
AddCSLuaFile("cl_dbd_killer_convars_higkl.lua")
AddCSLuaFile("cl_dbd_killer_convars_mnop.lua")
AddCSLuaFile("cl_dbd_killer_convars_qz.lua")
AddCSLuaFile("cl_dbd_survivor_hud.lua")
AddCSLuaFile("cl_dbd_survivor_menu.lua")
AddCSLuaFile("cl_dbd_killicons.lua")
AddCSLuaFile("cl_dbd_music.lua")
AddCSLuaFile("sh_dbd_survivor_setup.lua")
AddCSLuaFile("sh_dbd_lockers.lua")
AddCSLuaFile("sh_dbd_niknaks.lua")
AddCSLuaFile("sh_terror_radius.lua")
AddCSLuaFile("cl_terror_radius_readme.lua")

DBD_CONVARS = {}

include("shared.lua")
include("sh_terror_radius.lua")
include("sv_round.lua")
include("sv_players.lua")
include("sv_generators.lua")
include("sv_hatch.lua")
include("sv_bsp_static.lua")
include("sv_editor.lua")

-- DBD NPC server-only setup (movement hooks)
include("sv_dbd_trapper_movement.lua")

util.AddNetworkString("DBD_RoundState")
util.AddNetworkString("DBD_Role")
util.AddNetworkString("DBD_GenProgress")
util.AddNetworkString("DBD_EscapeZones")
util.AddNetworkString("DBD_Message")
util.AddNetworkString("DBD_EditorToggle")
util.AddNetworkString("DBD_EditorPoints")
util.AddNetworkString("DBD_EditorHardcoded")
util.AddNetworkString("DBD_EditorAdd")
util.AddNetworkString("DBD_EditorRemove")
util.AddNetworkString("DBD_EditorClear")
util.AddNetworkString("DBD_EditorSetAng")

local cvRoundTime = CreateConVar("dbd_round_time", "1200", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Round time limit in seconds")
local cvPrepTime = CreateConVar("dbd_prep_time", "60", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Pre-round prep time")
local cvEndTime = CreateConVar("dbd_end_time", "12", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Post-round time before cleanup")

DBD_CONVARS.round_time = cvRoundTime
DBD_CONVARS.prep_time = cvPrepTime
DBD_CONVARS.end_time = cvEndTime

DBD_STATE = ROUND_WAITING
DBD_WINNER = WIN_NONE
DBD_STATE_DEADLINE = 0

DBD_NPCS = { killer = NULL, survivors = {} }
DBD_PLAYER_NPCS = {}
DBD_NPC_PLAYER = {}
DBD_NPC_ROLE = {}
DBD_ESCAPED = {}

DBD_VOLUNTEER_SURVIVOR = nil

concommand.Add("dbd_volunteer_survivor", function(ply)
    if not IsValid(ply) then return end
    DBD_VOLUNTEER_SURVIVOR = ply
    DBD_BroadcastMsg(ply:Nick() .. " volunteered as survivor next round")
end)

function GM:Initialize()
    MsgC(Color(80, 150, 255), "[DBD] Gamemode initialized\n")
end

hook.Add("InitPostEntity", "DBD_CacheGenPositions", function()
    DBD_GetGenPositions()
end)

function GM:Think()
    DBD_Think()

    -- Force first-person view (preset 2) on possessed DBD killers only.
    -- Survivors stay in third-person (preset 1). This locks the view for
    -- killers: KEY_V cycling is immediately overridden next Think.
    -- For FPV-enabled killers (trapper/hillbilly/wraith/huntress) this shows
    -- the FPV body model; for nurse/doctor it uses eyepos (camera in head).
    for _, ply in ipairs(player.GetAll()) do
        if not isfunction(ply.DrG_IsPossessing) then continue end
        if not ply:DrG_IsPossessing() then continue end
        local bot = ply:DrG_Possessing()
        if not IsValid(bot) or not bot:GetNWBool("DBD_IsNextbot", false) then continue end
        if DBD_NPC_ROLE[bot] ~= "killer" then continue end
        if bot:GetNW2Int("DrGBasePossessionView", 1) ~= 2 then
            bot:SetNW2Int("DrGBasePossessionView", 2)
        end
    end
end
