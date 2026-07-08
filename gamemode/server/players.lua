DBD_SPAWN_POINTS = nil

function DBD_GetSpawnPoints()
    if DBD_SPAWN_POINTS then return DBD_SPAWN_POINTS end
    local pts = {}
    local classes = {
        "info_player_start", "info_player_deathmatch", "info_player_combine",
        "info_player_rebel", "info_player_axis", "info_player_allies",
        "info_player_terrorist", "info_player_counterterrorist",
        "info_npc_spawn", "gmod_player_start",
    }
    for _, cls in ipairs(classes) do
        for _, e in ipairs(ents.FindByClass(cls)) do
            table.insert(pts, e:GetPos())
        end
    end
    -- Fallback: read spawn points from BSP entity data via NikNaks.
    -- Works even if map entities haven't spawned yet or were stripped.
    if #pts == 0 and DBD.HasNikNaks then
        for _, v in ipairs(DBD.GetMapSpawnPoints()) do
            table.insert(pts, v)
        end
    end
    if #pts == 0 and navmesh.IsLoaded() then
        for _, area in ipairs(navmesh.GetAllNavAreas()) do
            if area:GetSizeX() > 80 and area:GetSizeY() > 80 then
                table.insert(pts, area:GetCenter())
            end
        end
    end
    if #pts == 0 then
        table.insert(pts, Vector(0, 0, 100))
    end
    DBD_SPAWN_POINTS = pts
    return pts
end

function DBD_PickSpawn(spawns, opts)
    opts = opts or {}
    local minKiller = opts.minKiller or 0
    local maxKiller = opts.maxKiller or 0
    local minSurvivor = opts.minSurvivor or 0
    local avoidKillerPVS = opts.avoidKillerPVS or false
    local strict = opts.strict or false
    local bestPos, bestDist = nil, -1
    for _ = 1, 40 do
        local p = spawns[math.random(#spawns)] + Vector(math.random(-128, 128), math.random(-128, 128), 8)
        local tr = util.TraceHull({
            start = p, endpos = p,
            mins = Vector(-16, -16, 0), maxs = Vector(16, 16, 72),
            mask = MASK_NPCSOLID,
        })
        if not tr.StartSolid and not tr.AllSolid then
            local pos = tr.HitPos
            local valid = true
            local minDist = math.huge
            if IsValid(DBD_NPCS.killer) then
                local dSqr = DBD_NPCS.killer:GetPos():DistToSqr(pos)
                minDist = math.min(minDist, math.sqrt(dSqr))
                if minKiller > 0 and dSqr < minKiller * minKiller then valid = false end
                if maxKiller > 0 and dSqr > maxKiller * maxKiller then valid = false end
                if valid and avoidKillerPVS and DBD.BSP then
                    if DBD.BSP:PVSCheck(DBD_NPCS.killer:EyePos(), pos) then
                        valid = false
                    end
                end
            end
            if minSurvivor > 0 then
                for _, npc in ipairs(DBD_NPCS.survivors) do
                    if IsValid(npc) then
                        local d = math.sqrt(npc:GetPos():DistToSqr(pos))
                        minDist = math.min(minDist, d)
                        if d < minSurvivor then valid = false end
                    end
                end
            end
            if valid then return pos end
            if not strict and minDist > bestDist then
                bestPos = pos
                bestDist = minDist
            end
        end
    end
    if bestPos then return bestPos end

    -- Strict spawns are used for survivor round starts. Do not relax the killer
    -- distance rule there, otherwise survivors can start inside terror radius.
    if strict and IsValid(DBD_NPCS.killer) and minKiller > 0 then
        local farthest, farthestDist = nil, -1
        for _, sp in ipairs(spawns) do
            local pos = sp + Vector(0, 0, 8)
            local dSqr = DBD_NPCS.killer:GetPos():DistToSqr(pos)
            if dSqr >= minKiller * minKiller then
                local valid = true
                if minSurvivor > 0 then
                    for _, npc in ipairs(DBD_NPCS.survivors) do
                        if IsValid(npc) and npc:GetPos():DistToSqr(pos) < minSurvivor * minSurvivor then
                            valid = false
                            break
                        end
                    end
                end
                if valid then return pos end
            end
            if dSqr > farthestDist then
                farthest = pos
                farthestDist = dSqr
            end
        end
        if farthest then return farthest end
    end

    return spawns[math.random(#spawns)]
end

function DBD_GetCentroid(spawns)
    local sum = Vector(0, 0, 0)
    for _, sp in ipairs(spawns) do sum = sum + sp end
    return sum / #spawns
end

function DBD_GetOppositeSpawns(spawns, killerPos, centroid)
    local killerDir = (killerPos - centroid):GetNormalized()
    local function filter(threshold)
        local out = {}
        for _, sp in ipairs(spawns) do
            local spDir = (sp - centroid):GetNormalized()
            if spDir:Dot(killerDir) < threshold then
                table.insert(out, sp)
            end
        end
        return out
    end
    local opp = filter(-0.25)
    if #opp < 4 then opp = filter(-0.1) end
    if #opp < 4 then opp = filter(0) end
    if #opp < 4 then
        local sorted = table.Copy(spawns)
        table.sort(sorted, function(a, b)
            return a:DistToSqr(killerPos) > b:DistToSqr(killerPos)
        end)
        opp = {}
        for i = 1, math.min(4, #sorted) do
            table.insert(opp, sorted[i])
        end
    end
    return opp
end

function DBD_Spectate(ply, pos)
    if not IsValid(ply) then return end
    if not ply:Alive() then ply:Spawn() end
    ply:SetTeam(TEAM_SPECTATOR)
    ply:StripWeapons()
    ply:UnSpectate()
    if pos then ply:SetPos(pos) end
    ply:Spectate(OBS_MODE_ROAMING)
    ply:SetMoveType(MOVETYPE_OBSERVER)
    ply:GodEnable()
    ply:SetNoDraw(true)
    net.Start("DBD_Role")
        net.WriteUInt(0, 2)
    net.Send(ply)
end

function GM:PlayerSay(ply, text, teamChat)
    return ""
end

function DBD_LockPossession(npc)
    if not IsValid(npc) then return end
    npc.CanDispossess = function(self, ply)
        -- Allow game-managed exits (escape, death cleanup) to force dispossess.
        return DBD_STATE ~= ROUND_ACTIVE or self.DBD_ForceDispossess
    end
end

function DBD_AssignPlayerToNPC(ply, npc)
    if not IsValid(ply) or not IsValid(npc) then return false end
    ply:UnSpectate()
    ply:SetMoveType(MOVETYPE_WALK)
    ply:GodDisable()
    if not ply:Alive() then
        ply:Spawn()
    end
    ply:StripWeapons()
    local stash = DBD_GetSpawnPoints()[1] + Vector(0, 0, 8)
    ply:SetPos(stash)
    ply:SetNoDraw(true)
    timer.Simple(0.2, function()
        if not IsValid(ply) or not IsValid(npc) then return end
        if not npc.IsDrGNextbot then return end
        local res = npc:Possess(ply)
        if res == "ok" then
            DBD_PLAYER_NPCS[ply] = npc
            DBD_NPC_PLAYER[npc] = ply
            npc:SetNW2Int("DrGBasePossessionView", 1)
            local role = (DBD_NPC_ROLE[npc] == "killer") and 2 or 1
            net.Start("DBD_Role")
                net.WriteUInt(role, 2)
            net.Send(ply)
        else
            MsgC(Color(255, 80, 80), "[DBD] Possess failed (" .. tostring(res) .. ") for " .. ply:Nick() .. "\n")
            DBD_Spectate(ply)
        end
    end)
    return true
end

function DBD_MonitorPlayers()
    local dead = {}
    for ply, npc in pairs(DBD_PLAYER_NPCS) do
        local npcGone = not IsValid(npc) or npc:Health() <= 0 or npc.DBD_Escaped
        local lost = npcGone or (npc.IsDrGNextbot and (not npc:IsPossessed() or npc:GetPossessor() ~= ply))
        if lost then
            dead[ply] = true
            local wasSurvivor = (DBD_NPC_ROLE[npc] == "survivor")
            if npcGone and IsValid(npc) and wasSurvivor and not npc.DBD_Escaped then
                DBD_BroadcastMsg("A survivor was eliminated.")
            end
        end
    end
    for ply in pairs(dead) do
        local npc = DBD_PLAYER_NPCS[ply]
        if IsValid(npc) and npc.IsDrGNextbot and npc:IsPossessed() then
            npc.DBD_ForceDispossess = true
            npc:Dispossess()
            npc.DBD_ForceDispossess = nil
        end
        DBD_PLAYER_NPCS[ply] = nil
        if npc then DBD_NPC_PLAYER[npc] = nil end
        DBD_Spectate(ply)
    end
end

function DBD_SetupRelationships()
    local killer = DBD_NPCS.killer
    if not IsValid(killer) then return end
    for _, survivor in ipairs(DBD_NPCS.survivors) do
        if IsValid(survivor) then
            if killer.AddEntityRelationship then
                killer:AddEntityRelationship(survivor, D_HT, 99)
            end
            if survivor.AddEntityRelationship then
                survivor:AddEntityRelationship(killer, D_FR, 99)
            end
            for _, other in ipairs(DBD_NPCS.survivors) do
                if other ~= survivor and IsValid(other) and survivor.AddEntityRelationship then
                    survivor:AddEntityRelationship(other, D_LI, 50)
                end
            end
        end
    end
end

local function isDbdNpc(ent)
    return DBD_NPC_ROLE[ent] ~= nil
end

local DBD_SPAM_KEYS = { IN_FORWARD, IN_BACK, IN_MOVELEFT, IN_MOVERIGHT }
local DBD_SPAM_COOLDOWN = 0.3

DBD_PREV_BUTTONS = DBD_PREV_BUTTONS or {}
DBD_LAST_PRESS = DBD_LAST_PRESS or {}

hook.Add("StartCommand", "DBD_InputFilter", function(ply, cmd)
    if not DBD_PLAYER_NPCS[ply] then return end

    local possessedNpc = DBD_PLAYER_NPCS[ply]
    if IsValid(possessedNpc) then
        possessedNpc.DBD_PossessorJumpDown = cmd:KeyDown(IN_JUMP)
    end

    -- Killers can't jump (keeps them grounded); survivors need IN_JUMP to vault.
    if DBD_NPC_ROLE[possessedNpc] == "killer" then
        cmd:RemoveKey(IN_JUMP)
    end
    cmd:RemoveKey(KEY_V)

    local prev = DBD_PREV_BUTTONS[ply] or {}
    local press = DBD_LAST_PRESS[ply] or {}
    local now = CurTime()
    local cur = {}

    for _, key in ipairs(DBD_SPAM_KEYS) do
        local isDown = cmd:KeyDown(key)
        cur[key] = isDown
        local wasDown = prev[key]
        if isDown and not wasDown then
            local last = press[key]
            if last and (now - last) < DBD_SPAM_COOLDOWN then
                cmd:RemoveKey(key)
                cur[key] = false
            end
            press[key] = now
        end
    end

    DBD_PREV_BUTTONS[ply] = cur
    DBD_LAST_PRESS[ply] = press

    -- Freeze movement and camera during locker interaction.
    if IsValid(possessedNpc) and possessedNpc.DBD_LockerFreezeAng then
        cmd:SetForwardMove(0)
        cmd:SetSideMove(0)
        cmd:SetUpMove(0)
        ply:SetEyeAngles(possessedNpc.DBD_LockerFreezeAng)
    end

    -- Freeze camera during melee attacks and the follow-through wipe so the
    -- FPV body/head animation stays aligned. FPV-enabled killers get an
    -- additional animation-driven lock via DBDFPV_ForcePlayerLook; this is a
    -- fallback for non-FPV killers and for when FPV is disabled.
    if IsValid(possessedNpc) and possessedNpc:IsPossessed() and (possessedNpc.IsMeleeAttacking or possessedNpc.IsWiping) then
        if not possessedNpc.DBD_MeleeFreezeAng then
            possessedNpc.DBD_MeleeFreezeAng = ply:EyeAngles()
        end
        ply:SetEyeAngles(possessedNpc.DBD_MeleeFreezeAng)
    elseif IsValid(possessedNpc) and possessedNpc.DBD_MeleeFreezeAng then
        possessedNpc.DBD_MeleeFreezeAng = nil
    end
end)

hook.Add("PlayerDisconnected", "DBD_ClearSpamState", function(ply)
    DBD_PREV_BUTTONS[ply] = nil
    DBD_LAST_PRESS[ply] = nil
end)

hook.Add("EntityRemoved", "DBD_EntityRemoved", function(ent)
    if not isDbdNpc(ent) then return end
    local ply = DBD_NPC_PLAYER[ent]
    if IsValid(ply) and DBD_PLAYER_NPCS[ply] == ent then
        DBD_PLAYER_NPCS[ply] = nil
    end
    DBD_NPC_PLAYER[ent] = nil
end)

function GM:PlayerInitialSpawn(ply)
    ply:SetTeam(TEAM_SPECTATOR)
    timer.Simple(0.5, function()
        if IsValid(ply) then DBD_Spectate(ply) end
    end)
    net.Start("DBD_RoundState")
        net.WriteUInt(DBD_STATE, 3)
        net.WriteUInt(DBD_WINNER, 3)
    net.Send(ply)
end

function GM:PlayerSpawn(ply)
    ply:SetModel("models/player/kleiner.mdl")
    ply:StripWeapons()
    ply:StripAmmo()
    if ply:Team() == TEAM_SPECTATOR then
        ply:SetMoveType(MOVETYPE_NOCLIP)
        ply:GodEnable()
        return
    end
    ply:SetNoDraw(true)
    ply:SetNotSolid(true)
    ply:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
    ply:GodEnable()
end

function GM:PlayerLoadout(ply)
    return true
end

function GM:CanPlayerSuicide(ply)
    return false
end

function GM:PlayerNoClip(ply)
    return ply:IsListenServerHost() or ply:IsAdmin() or ply:Team() == TEAM_SPECTATOR
end

function GM:PlayerDisconnected(ply)
    local npc = DBD_PLAYER_NPCS[ply]
    if IsValid(npc) and npc.IsDrGNextbot and npc:IsPossessed() then
        npc.DBD_ForceDispossess = true
        npc:Dispossess()
        npc.DBD_ForceDispossess = nil
    end
    DBD_PLAYER_NPCS[ply] = nil
    if npc then DBD_NPC_PLAYER[npc] = nil end
end

function GM:PlayerDeath(ply, inflictor, attacker)
    timer.Simple(0.2, function()
        if IsValid(ply) then DBD_Spectate(ply) end
    end)
end

function GM:PlayerDeathSound()
    return true
end

function GM:AllowPlayerPickup(ply, ent)
    return false
end
