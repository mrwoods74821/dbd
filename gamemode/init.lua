AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("client/hud.lua")
AddCSLuaFile("client/net.lua")
AddCSLuaFile("client/editor.lua")
AddCSLuaFile("client/locker_esp.lua")

-- DBD NPC client/shared files
AddCSLuaFile("client/nb_helpers.lua")
AddCSLuaFile("client/killer/settings.lua")
AddCSLuaFile("client/killer/convars/abc.lua")
AddCSLuaFile("client/killer/convars/defg.lua")
AddCSLuaFile("client/killer/convars/higkl.lua")
AddCSLuaFile("client/killer/convars/mnop.lua")
AddCSLuaFile("client/killer/convars/qz.lua")
AddCSLuaFile("client/survivor/hud.lua")
AddCSLuaFile("client/survivor/menu.lua")
AddCSLuaFile("client/killicons.lua")
AddCSLuaFile("client/music.lua")
AddCSLuaFile("shared/survivor_setup.lua")
AddCSLuaFile("shared/lockers.lua")
AddCSLuaFile("shared/niknaks.lua")
AddCSLuaFile("shared/terror_radius.lua")
AddCSLuaFile("client/terror_radius_readme.lua")

DBD_CONVARS = {}

include("shared.lua")
include("shared/terror_radius.lua")
include("server/round.lua")
include("server/players.lua")
include("server/generators.lua")
include("server/hatch.lua")
include("server/lockers.lua")
include("server/bsp_static.lua")
include("server/editor.lua")

-- DBD NPC server-only setup (movement hooks)
include("server/killers/trapper_movement.lua")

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

DBD_CV_VOLUNTEER_KILLER = CreateConVar("dbd_volunteer_killer", "", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "SteamID64, SteamID, or name of the player to force as killer every round. Empty = first available player.")
DBD_CV_VOLUNTEER_SURVIVOR = CreateConVar("dbd_volunteer_survivor", "", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "SteamID64, SteamID, or name of the player to force as survivor every round. Empty = no preference.")

-- Convenience commands: sets the convar to the caller's SteamID64.
concommand.Add("dbd_volunteer_killer_me", function(ply)
    if not IsValid(ply) then return end
    DBD_CV_VOLUNTEER_KILLER:SetString(ply:SteamID64())
    DBD_BroadcastMsg(ply:Nick() .. " set themselves as killer volunteer")
end)

concommand.Add("dbd_volunteer_survivor_me", function(ply)
    if not IsValid(ply) then return end
    DBD_CV_VOLUNTEER_SURVIVOR:SetString(ply:SteamID64())
    DBD_BroadcastMsg(ply:Nick() .. " set themselves as survivor volunteer")
end)

concommand.Add("dbd_volunteer_clear", function(ply)
    if IsValid(ply) and not ply:IsAdmin() then return end
    DBD_CV_VOLUNTEER_KILLER:SetString("")
    DBD_CV_VOLUNTEER_SURVIVOR:SetString("")
    DBD_BroadcastMsg("Volunteer assignments cleared")
end)

concommand.Add("dbd_print_dynamic_props", function(ply)
    if IsValid(ply) and not ply:IsAdmin() then return end

    local props = {}
    for _, ent in ipairs(ents.GetAll()) do
        local class = ent:GetClass()
        if class == "prop_dynamic" or class == "prop_dynamic_override" then
            local pos = ent:GetPos()
            local ang = ent:GetAngles()
            table.insert(props, {
                class = class,
                model = ent:GetModel() or "",
                name = ent:GetName() or "",
                pos = { x = pos.x, y = pos.y, z = pos.z },
                ang = { p = ang.p, y = ang.y, r = ang.r },
            })
        end
    end

    if not file.IsDir("dbd", "DATA") then file.CreateDir("dbd") end

    local path = "dbd/" .. game.GetMap() .. "_dynamic_props.json"
    file.Write(path, util.TableToJSON(props, true))

    print(string.format("[DBD] Dynamic props on %s: %d", game.GetMap(), #props))
    print("[DBD] Wrote data/" .. path)
    for i, prop in ipairs(props) do
        print(string.format(
            "[DBD] #%03d class=%s model=%s name=%s pos=Vector(%.2f, %.2f, %.2f) ang=Angle(%.2f, %.2f, %.2f)",
            i,
            prop.class,
            prop.model,
            prop.name,
            prop.pos.x,
            prop.pos.y,
            prop.pos.z,
            prop.ang.p,
            prop.ang.y,
            prop.ang.r
        ))
    end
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
