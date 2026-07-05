AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_hud.lua")
AddCSLuaFile("cl_net.lua")
AddCSLuaFile("cl_editor.lua")

DBD_CONVARS = {}

include("shared.lua")
include("sv_round.lua")
include("sv_players.lua")
include("sv_generators.lua")
include("sv_bsp_static.lua")
include("sv_editor.lua")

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
local cvPrepTime = CreateConVar("dbd_prep_time", "8", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Pre-round prep time")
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

concommand.Add("dbd_volunteer_killer", function(ply)
    if not IsValid(ply) then return end
    DBD_VOLUNTEER_KILLER = ply
    DBD_BroadcastMsg(ply:Nick() .. " volunteered as killer next round")
end)

function GM:Initialize()
    MsgC(Color(80, 150, 255), "[DBD] Gamemode initialized\n")
end

hook.Add("InitPostEntity", "DBD_CacheGenPositions", function()
    DBD_GetGenPositions()
end)

function GM:Think()
    DBD_Think()
end
