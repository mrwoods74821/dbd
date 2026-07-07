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

local function volunteerStillValid()
    if not IsValid(DBD_VOLUNTEER_SURVIVOR) then return false end
    for _, p in ipairs(getActivePlayers()) do
        if p == DBD_VOLUNTEER_SURVIVOR then return true end
    end
    return false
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
            minKiller = 1500,
            minSurvivor = 400,
            avoidKillerPVS = true,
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
    -- Killer is always AI-controlled; players can only volunteer for survivor.
    local killerPly = nil

    local survivorPlayers = {}
    for _, p in ipairs(players) do
        table.insert(survivorPlayers, p)
    end
    if volunteerStillValid() then
        local volunteer = DBD_VOLUNTEER_SURVIVOR
        for i, p in ipairs(survivorPlayers) do
            if p == volunteer then
                table.remove(survivorPlayers, i)
                break
            end
        end
        table.insert(survivorPlayers, 1, volunteer)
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

    -- Test: spawn the hatch immediately so it can be found/debugged without waiting for one survivor.
    DBD_SpawnHatch()

    -- Test: spawn the volunteer/first survivor NPC on the hatch.
    -- DBD_AssignPlayerToNPC sets up possession asynchronously, so teleport the
    -- NPC directly rather than waiting for DBD_PLAYER_NPCS to be populated.
    if IsValid(DBD_HATCH_ENT) and IsValid(DBD_NPCS.survivors[1]) then
        DBD_NPCS.survivors[1]:SetPos(DBD_HATCH_ENT:GetPos() + Vector(0, 0, 16))
    end

    DBD_SetState(ROUND_ACTIVE)
    DBD_STATE_DEADLINE = CurTime() + DBD_CONVARS.round_time:GetInt()

    DBD_VOLUNTEER_SURVIVOR = nil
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
