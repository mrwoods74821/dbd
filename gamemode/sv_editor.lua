-- sv_editor.lua
-- Generator spawn-point editor (server).
-- Admins can place additional generator spawn points in-world. These are merged
-- with the hardcoded BSP positions at round start, and a random subset is chosen
-- to spawn each round for variety.

local band = bit.band

DBD_EDITOR_POINTS = DBD_EDITOR_POINTS or {}
DBD_EDITOR_OPEN = DBD_EDITOR_OPEN or {}

local function editorFile()
    return "dbd/" .. game.GetMap() .. "_editorpoints.json"
end

function DBD_LoadEditorPoints()
    DBD_EDITOR_POINTS = {}
    local data = file.Read(editorFile(), "DATA")
    if not data then return end
    local tbl = util.JSONToTable(data)
    if not tbl then return end
    for _, p in ipairs(tbl) do
        table.insert(DBD_EDITOR_POINTS, {
            pos = Vector(p.pos[1], p.pos[2], p.pos[3]),
            ang = Angle(p.ang[1], p.ang[2], p.ang[3]),
            sides = p.sides or { front = true, back = true, left = true, right = true },
        })
    end
    MsgC(Color(120, 255, 120), "[DBD Editor] Loaded " .. #DBD_EDITOR_POINTS .. " editor points for " .. game.GetMap() .. "\n")
end

local function saveEditorPoints()
    if not file.IsDir("dbd", "DATA") then file.CreateDir("dbd") end
    local out = {}
    for _, p in ipairs(DBD_EDITOR_POINTS) do
        table.insert(out, {
            pos = { p.pos.x, p.pos.y, p.pos.z },
            ang = { p.ang.p, p.ang.y, p.ang.r },
            sides = p.sides,
        })
    end
    file.Write(editorFile(), util.TableToJSON(out, false))
end

function DBD_SendEditorPoints(ply)
    net.Start("DBD_EditorPoints")
    net.WriteUInt(#DBD_EDITOR_POINTS, 8)
    for _, p in ipairs(DBD_EDITOR_POINTS) do
        net.WriteVector(p.pos)
        net.WriteAngle(p.ang)
        local mask = 0
        if p.sides.front then mask = mask + 1 end
        if p.sides.back  then mask = mask + 2 end
        if p.sides.left  then mask = mask + 4 end
        if p.sides.right then mask = mask + 8 end
        net.WriteUInt(mask, 4)
    end
    if ply then net.Send(ply) else net.Broadcast() end
end

net.Receive("DBD_EditorAdd", function(len, ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    local pos = net.ReadVector()
    local ang = net.ReadAngle()
    local mask = net.ReadUInt(4)
    table.insert(DBD_EDITOR_POINTS, {
        pos = pos,
        ang = ang,
        sides = {
            front = band(mask, 1) ~= 0,
            back  = band(mask, 2) ~= 0,
            left  = band(mask, 4) ~= 0,
            right = band(mask, 8) ~= 0,
        },
    })
    saveEditorPoints()
    DBD_SendEditorPoints()
    MsgC(Color(120, 255, 120), "[DBD Editor] " .. ply:Nick() .. " added point #" .. #DBD_EDITOR_POINTS .. "\n")
end)

net.Receive("DBD_EditorRemove", function(len, ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    local idx = net.ReadUInt(8)
    if DBD_EDITOR_POINTS[idx] then
        table.remove(DBD_EDITOR_POINTS, idx)
        saveEditorPoints()
        DBD_SendEditorPoints()
        MsgC(Color(255, 200, 0), "[DBD Editor] " .. ply:Nick() .. " removed point #" .. idx .. "\n")
    end
end)

net.Receive("DBD_EditorClear", function(len, ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    DBD_EDITOR_POINTS = {}
    saveEditorPoints()
    DBD_SendEditorPoints()
    MsgC(Color(255, 200, 0), "[DBD Editor] " .. ply:Nick() .. " cleared all points\n")
end)

net.Receive("DBD_EditorSetAng", function(len, ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    local idx = net.ReadUInt(8)
    local ang = net.ReadAngle()
    if DBD_EDITOR_POINTS[idx] then
        DBD_EDITOR_POINTS[idx].ang = Angle(0, ang.y, 0)
        saveEditorPoints()
        DBD_SendEditorPoints()
    end
end)

local function toggleEditor(ply)
    if not IsValid(ply) or not ply:IsAdmin() then return end
    DBD_LoadEditorPoints()
    DBD_SendEditorPoints(ply)

    local hardcoded = DBD_MAP_GEN_POSITIONS[game.GetMap()] or {}
    net.Start("DBD_EditorHardcoded")
        net.WriteUInt(#hardcoded, 8)
        for _, p in ipairs(hardcoded) do
            net.WriteVector(p.pos)
            net.WriteAngle(p.ang)
        end
    net.Send(ply)

    DBD_EDITOR_OPEN[ply] = not DBD_EDITOR_OPEN[ply]
    net.Start("DBD_EditorToggle")
    net.Send(ply)
end

concommand.Add("dbd_gen_editor", toggleEditor)
concommand.Add("dbd_editor", toggleEditor)

function DBD_IsEditorActive()
    for _, ply in ipairs(player.GetAll()) do
        if DBD_EDITOR_OPEN[ply] then return true end
    end
    return false
end

hook.Add("PlayerDisconnected", "DBD_EditorReset", function(ply)
    DBD_EDITOR_OPEN[ply] = nil
end)

hook.Add("InitPostEntity", "DBD_LoadEditorPoints", function()
    DBD_LoadEditorPoints()
end)
