function DBD_SetState(s, winner)
    DBD_STATE = s
    DBD_WINNER = winner or WIN_NONE
    net.Start("DBD_RoundState")
        net.WriteUInt(s, 3)
        net.WriteUInt(DBD_WINNER, 3)
    net.Broadcast()
end

function DBD_BroadcastMsg(text)
    net.Start("DBD_Message")
        net.WriteString(text)
    net.Broadcast()
    MsgC(Color(255, 220, 120), "[DBD] " .. text .. "\n")
end

local function getActivePlayers()
    local t = {}
    for _, p in ipairs(player.GetAll()) do
        if IsValid(p) and p:IsConnected() then table.insert(t, p) end
    end
    return t
end

function DBD_Think()
    if DBD_STATE == ROUND_WAITING then
        if DBD_IsEditorActive() then return end
        local gens = DBD_GetGenPositions()
        if not gens or #gens == 0 then return end
        local players = getActivePlayers()
        if #players >= 1 then
            DBD_SetState(ROUND_PREP)
            DBD_STATE_DEADLINE = CurTime() + DBD_CONVARS.prep_time:GetInt()
        end

    elseif DBD_STATE == ROUND_PREP then
        if CurTime() >= DBD_STATE_DEADLINE then
            DBD_StartRound()
        end

    elseif DBD_STATE == ROUND_ACTIVE then
        DBD_MonitorPlayers()
        DBD_MonitorGenerators()
        DBD_MonitorEscape()
        DBD_MonitorHatch()
        if DBD_CheckWin() then
            DBD_EndRound(DBD_WINNER)
        elseif CurTime() >= DBD_STATE_DEADLINE then
            DBD_EndRound(WIN_KILLER)
        end

    elseif DBD_STATE == ROUND_ENDED then
        if CurTime() >= DBD_STATE_DEADLINE then
            DBD_Cleanup()
            DBD_SetState(ROUND_WAITING)
            DBD_STATE_DEADLINE = 0
        end
    end
end


DBD_TRAPPER_WORLD_TRAPS = DBD_TRAPPER_WORLD_TRAPS or {}

local function isUsableTrapperTrapArea(area)
    return area and area:IsValid() and not area:IsBlocked() and not area:IsUnderwater() and not area:IsDamaging()
end

local function buildTrapperPlayableAreas(killer)
    local playable = {}
    local queue = {}

    local function addSeed(pos)
        local area = navmesh.GetNearestNavArea(pos, false, 768, false, true)
        if not isUsableTrapperTrapArea(area) then return end
        local id = area:GetID()
        if playable[id] then return end
        playable[id] = area
        table.insert(queue, area)
    end

    if IsValid(killer) then addSeed(killer:GetPos()) end
    for _, survivor in ipairs(DBD_NPCS.survivors or {}) do
        if IsValid(survivor) then addSeed(survivor:GetPos()) end
    end
    for _, spawnPos in ipairs(DBD_GetSpawnPoints()) do
        addSeed(spawnPos)
    end

    local head = 1
    while head <= #queue do
        local area = queue[head]
        head = head + 1

        for _, nextArea in ipairs(area:GetAdjacentAreas()) do
            if isUsableTrapperTrapArea(nextArea) then
                local id = nextArea:GetID()
                if not playable[id] then
                    playable[id] = nextArea
                    table.insert(queue, nextArea)
                end
            end
        end
    end

    return playable
end

local function getTrapperGroundLevelZ(killer)
    local zs = {}

    if IsValid(killer) then table.insert(zs, killer:GetPos().z) end
    for _, survivor in ipairs(DBD_NPCS.survivors or {}) do
        if IsValid(survivor) then table.insert(zs, survivor:GetPos().z) end
    end
    for _, spawnPos in ipairs(DBD_GetSpawnPoints()) do
        table.insert(zs, spawnPos.z)
    end

    if #zs == 0 then return nil end
    table.sort(zs)
    return zs[math.ceil(#zs * 0.5)]
end

local function isValidTrapperTrapSpawn(pos, placed, playableAreas, groundLevelZ)
    local sky = util.TraceLine({
        start = pos + Vector(0, 0, 32),
        endpos = pos + Vector(0, 0, 32768),
        mask = MASK_SOLID_BRUSHONLY,
    })
    if sky.Hit and not sky.HitSky then return false end

    local ground = util.TraceLine({
        start = pos + Vector(0, 0, 96),
        endpos = pos - Vector(0, 0, 256),
        mask = MASK_SOLID_BRUSHONLY,
    })
    if not ground.HitWorld or ground.HitSky or ground.HitNormal.z < 0.95 then return false end

    local trapPos = ground.HitPos + Vector(0, 0, 2)
    if groundLevelZ and trapPos.z > groundLevelZ + 160 then return false end

    if playableAreas then
        local area = navmesh.GetNearestNavArea(trapPos, false, 128, false, true)
        if not isUsableTrapperTrapArea(area) or not playableAreas[area:GetID()] then return false end
    end

    local clear = util.TraceHull({
        start = trapPos + Vector(0, 0, 4),
        endpos = trapPos + Vector(0, 0, 4),
        mins = Vector(-22, -22, 0),
        maxs = Vector(22, 22, 12),
        mask = MASK_SOLID,
    })
    if clear.StartSolid or clear.AllSolid or clear.Hit then return false end

    for _, other in ipairs(placed) do
        if other:DistToSqr(trapPos) < 600 * 600 then return false end
    end

    if IsValid(DBD_NPCS.killer) and DBD_NPCS.killer:GetPos():DistToSqr(trapPos) < 600 * 600 then return false end
    for _, survivor in ipairs(DBD_NPCS.survivors or {}) do
        if IsValid(survivor) and survivor:GetPos():DistToSqr(trapPos) < 300 * 300 then return false end
    end

    return trapPos
end

function DBD_RemoveTrapperWorldTraps()
    for _, trap in ipairs(DBD_TRAPPER_WORLD_TRAPS or {}) do
        if IsValid(trap) then trap:Remove() end
    end
    DBD_TRAPPER_WORLD_TRAPS = {}
end

function DBD_SpawnTrapperWorldTraps(killer)
    DBD_RemoveTrapperWorldTraps()
    if not IsValid(killer) or killer:GetClass() ~= "npc_drg_dbdtrapper" then return end

    local candidates = {}
    local playableAreas = nil
    local groundLevelZ = getTrapperGroundLevelZ(killer)
    if navmesh.IsLoaded() then
        playableAreas = buildTrapperPlayableAreas(killer)
        for _, area in pairs(playableAreas) do
            if area:GetSizeX() >= 80 and area:GetSizeY() >= 80 then
                table.insert(candidates, area:GetCenter())
            end
        end
    end
    if #candidates == 0 then
        for _, pos in ipairs(DBD_GetSpawnPoints()) do table.insert(candidates, pos) end
    end

    local placed = {}
    for _ = 1, 1200 do
        if #placed >= 30 or #candidates == 0 then break end
        local base = candidates[math.random(#candidates)]
        local pos = base + Vector(math.random(-192, 192), math.random(-192, 192), 0)
        local trapPos = isValidTrapperTrapSpawn(pos, placed, playableAreas, groundLevelZ)
        if trapPos then
            local trap = ents.Create("dbd_trappertrap")
            if IsValid(trap) then
                trap.InactivePickup = true
                trap:SetPos(trapPos)
                trap:SetAngles(Angle(0, math.random(0, 359), 0))
                trap:SetOwner(killer)
                trap:Spawn()
                trap:SetSequence(0)
                trap.IsArmed = false
                trap:SetNWBool('DBDTrapper_InactivePickup', true)
                killer:AddEntityRelationship(trap, D_LI, 99)
                trap:AddEntityRelationship(killer, D_LI, 99)
                table.insert(DBD_TRAPPER_WORLD_TRAPS, trap)
                table.insert(placed, trapPos)
            end
        end
    end
end

local MAP_SPEED_MULTIPLIERS = {
    ["dbd_autoavenwreckers"] = 1.1,
    ["dbd_macmillanestates"] = 1.1,
}

function DBD_GetMapSpeedMultiplier()
    return MAP_SPEED_MULTIPLIERS[game.GetMap()] or 1
end

function DBD_StartRound()
    if DBD_IsEditorActive() then
        DBD_SetState(ROUND_WAITING)
        return
    end

    local players = getActivePlayers()
    if #players == 0 then
        DBD_SetState(ROUND_WAITING)
        return
    end

    local mapSpeedMult = DBD_GetMapSpeedMultiplier()

    DBD_NPCS = { killer = NULL, survivors = {} }
    DBD_PLAYER_NPCS = {}
    DBD_NPC_PLAYER = {}
    DBD_NPC_ROLE = {}
    DBD_ESCAPED = {}
    DBD_ESCAPED_COUNT = 0

    local spawns = DBD_GetSpawnPoints()
    local centroid = DBD_GetCentroid(spawns)

    local killerClass = table.Random(GAMEMODE.DBD_Killers)
    local killerPos = DBD_PickSpawn(spawns)
    local killerNPC = ents.Create(killerClass)
    if IsValid(killerNPC) then
        killerNPC:SetPos(killerPos)
        killerNPC:Spawn()
        DBD_NPCS.killer = killerNPC
        DBD_NPC_ROLE[killerNPC] = "killer"
        DBD_LockPossession(killerNPC)
    end

    local survivorSpawns = DBD_GetOppositeSpawns(spawns, killerPos, centroid)

    local survivorOrder = table.Copy(GAMEMODE.DBD_Survivors)
    for i = 1, 4 do
        local class = survivorOrder[((i - 1) % #survivorOrder) + 1]
        local pos = DBD_PickSpawn(survivorSpawns, {
            minKiller = DBD_RANGE_METER * 40,
            minSurvivor = 400,
            avoidKillerPVS = true,
            strict = true,
        })
        local npc = ents.Create(class)
        if IsValid(npc) then
            npc:SetPos(pos)
            npc:Spawn()
            table.insert(DBD_NPCS.survivors, npc)
            DBD_NPC_ROLE[npc] = "survivor"
            DBD_LockPossession(npc)
        end
    end

    DBD_SetupRelationships()

    local assignedPlayers = {}
    local role = DBD_CONFIG.FirstPlayerRole or "auto"
    local killerPly, survivorVolunteer

    if role == "survivor" then
        -- First player is a survivor; second player (if any) becomes killer.
        killerPly = players[2]
        survivorVolunteer = players[1]
    else
        -- "killer" or "auto": first player is killer.
        killerPly = players[1]
    end

    if IsValid(killerNPC) and IsValid(killerPly) then
        killerPly:SetTeam(TEAM_KILLER)
        DBD_AssignPlayerToNPC(killerPly, killerNPC)
        assignedPlayers[killerPly] = true
    end

    local survivorPlayers = {}
    if survivorVolunteer and not assignedPlayers[survivorVolunteer] then
        table.insert(survivorPlayers, survivorVolunteer)
    end
    for _, p in ipairs(players) do
        if p ~= killerPly and p ~= survivorVolunteer then table.insert(survivorPlayers, p) end
    end

    for i, npc in ipairs(DBD_NPCS.survivors) do
        if survivorPlayers[i] then
            survivorPlayers[i]:SetTeam(TEAM_SURVIVOR)
            DBD_AssignPlayerToNPC(survivorPlayers[i], npc)
            assignedPlayers[survivorPlayers[i]] = true
        end
    end
    for _, p in ipairs(players) do
        if not assignedPlayers[p] and not DBD_ESCAPED[p] then
            p:SetTeam(TEAM_SPECTATOR)
            DBD_Spectate(p)
        end
    end

    DBD_SpawnGenerators()
    DBD_SpawnEscapeZones()

    -- Apply map-specific speed multiplier after SetCustomStats has run.
    if mapSpeedMult ~= 1 then
        timer.Simple(0.1, function()
            if IsValid(DBD_NPCS.killer) then
                local k = DBD_NPCS.killer
                k.DefaultRunSpeed = (k.DefaultRunSpeed or 322) * mapSpeedMult
                k.RunSpeed = k.DefaultRunSpeed
                k.WalkSpeed = k.DefaultRunSpeed
            end
            for _, surv in ipairs(DBD_NPCS.survivors) do
                if IsValid(surv) then
                    surv.DefaultRunSpeed = (surv.DefaultRunSpeed or 280) * mapSpeedMult
                    surv.DefaultWalkSpeed = surv.DefaultRunSpeed * 0.565
                    surv.DefaultCrouchSpeed = surv.DefaultRunSpeed * 0.2825
                    surv.DefaultCrawlSpeed = surv.DefaultRunSpeed * 0.175
                    surv.RunSpeed = surv.DefaultRunSpeed
                    surv.WalkSpeed = surv.DefaultWalkSpeed
                end
            end
        end)
    end

    -- Hatch spawns at round start, closed. It only opens when one survivor remains.
    DBD_SpawnHatch()
    DBD_SpawnTrapperWorldTraps(killerNPC)

    DBD_SetState(ROUND_ACTIVE)
    DBD_STATE_DEADLINE = CurTime() + DBD_CONVARS.round_time:GetInt()
end

function DBD_EndRound(winner)
    DBD_SetState(ROUND_ENDED, winner)
    DBD_STATE_DEADLINE = CurTime() + DBD_CONVARS.end_time:GetInt()
    local msg = (winner == WIN_SURVIVOR) and "SURVIVORS ESCAPED!"
        or (winner == WIN_KILLER) and "KILLER WINS!"
        or "ROUND OVER"
    DBD_BroadcastMsg(msg)
    for ply, npc in pairs(DBD_PLAYER_NPCS) do
        if IsValid(ply) then
            if IsValid(npc) and npc.IsDrGNextbot and npc:IsPossessed() then npc:Dispossess() end
            DBD_Spectate(ply)
        end
    end
end

function DBD_Cleanup()
    for ply, npc in pairs(DBD_PLAYER_NPCS) do
        if IsValid(ply) then
            if IsValid(npc) and npc.IsDrGNextbot and npc:IsPossessed() then
                npc:Dispossess()
            end
            ply:SetTeam(TEAM_SPECTATOR)
            DBD_Spectate(ply)
        end
    end
    if IsValid(DBD_NPCS.killer) then DBD_NPCS.killer:Remove() end
    for _, npc in ipairs(DBD_NPCS.survivors) do
        if IsValid(npc) then npc:Remove() end
    end
    DBD_RemoveGenerators()
    DBD_RemoveEscapeZones()
    DBD_RemoveHatch()
    DBD_RemoveTrapperWorldTraps()
    DBD_NPCS = { killer = NULL, survivors = {} }
    DBD_PLAYER_NPCS = {}
    DBD_NPC_PLAYER = {}
    DBD_NPC_ROLE = {}
    DBD_ESCAPED = {}
    hook.Run("DBD_Cleanup")
end

function DBD_CheckWin()
    local aliveSurvivors = 0
    for _, npc in ipairs(DBD_NPCS.survivors) do
        if IsValid(npc) and npc:Health() > 0 and not npc.DBD_Escaped then
            aliveSurvivors = aliveSurvivors + 1
        end
    end
    local escaped = DBD_ESCAPED_COUNT or 0

    if not IsValid(DBD_NPCS.killer) or DBD_NPCS.killer:Health() <= 0 then
        DBD_WINNER = WIN_SURVIVOR
        return true
    end

    if aliveSurvivors == 0 and escaped == 0 then
        DBD_WINNER = WIN_KILLER
        return true
    end

    if aliveSurvivors == 0 and escaped > 0 then
        DBD_WINNER = WIN_SURVIVOR
        return true
    end

    return false
end
