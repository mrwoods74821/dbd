local cvGenRequired = CreateConVar("dbd_generators_required", "5", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Generators required to power exit")
local cvGenMax = CreateConVar("dbd_generators_max", "7", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Max generators to spawn each round (randomly selected from all spawn points)")
local cvRepairRate = CreateConVar("dbd_repair_rate", "1.25", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Repair progress per second (solo)")
local cvAiRepairRate = CreateConVar("dbd_ai_repair_rate", "0.4", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Repair progress per second for unpossessed AI survivors near a gen")
local cvRepairRange = CreateConVar("dbd_repair_range", "90", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "Distance to generator to repair")
CreateConVar("dbd_repair_key", "8192", {FCVAR_ARCHIVE, FCVAR_NOTIFY}, "IN_ button code to hold while repairing (8192 = IN_RELOAD)")

DBD_CONVARS.generators_required = cvGenRequired
DBD_CONVARS.generators_max = cvGenMax
DBD_CONVARS.repair_rate = cvRepairRate
DBD_CONVARS.ai_repair_rate = cvAiRepairRate
DBD_CONVARS.repair_range = cvRepairRange

DBD_GENERATORS = {}
DBD_ESCAPE_ZONES = {}
DBD_GEN_SYNC = 0

local repairSeqCache = {}

local function findRepairSequence(npc)
    local mdl = npc:GetModel()
    if not mdl then return false end
    if repairSeqCache[mdl] ~= nil then return repairSeqCache[mdl] end
    local seqs = npc:GetSequenceList()
    for _, name in ipairs(seqs) do
        local lower = string.lower(name)
        if string.find(lower, "repair") and not string.find(lower, "fail") and not string.find(lower, "skill") then
            repairSeqCache[mdl] = name
            return name
        end
    end
    repairSeqCache[mdl] = false
    return false
end

local function startRepairAnim(npc)
    if npc.DBD_Repairing then return end
    local seq = findRepairSequence(npc)
    if seq then
        npc.DBD_SavedIdleAnim = npc.DBD_SavedIdleAnim or npc.IdleAnimation
        npc.IdleAnimation = seq
    end
    npc.DBD_Repairing = true
end

local function stopRepairAnim(npc)
    if not npc.DBD_Repairing then return end
    if npc.DBD_SavedIdleAnim then
        npc.IdleAnimation = npc.DBD_SavedIdleAnim
        npc.DBD_SavedIdleAnim = nil
    end
    npc.DBD_Repairing = false
end

local function repairKey()
    return GetConVar("dbd_repair_key"):GetInt()
end

-- Merges hardcoded positions with editor-added positions into one pool.
-- Returns array of {pos, ang, sides} entries.
local function DBD_GetGenPool()
    local pool = {}

    for _, p in ipairs(DBD_GetGenPositions()) do
        table.insert(pool, {
            pos = p.pos,
            ang = p.ang,
            sides = p.sides or { front = true, back = true, left = true, right = true },
        })
    end

    for _, p in ipairs(DBD_EDITOR_POINTS or {}) do
        table.insert(pool, {
            pos = p.pos,
            ang = p.ang,
            sides = p.sides or { front = true, back = true, left = true, right = true },
        })
    end

    return pool
end

function DBD_SpawnGenerators()
    DBD_GENERATORS = {}
    local pool = DBD_GetGenPool()

    if not pool or #pool == 0 then
        MsgC(Color(255, 100, 100), "[DBD] No generator positions available for this map.\n")
        return
    end

    -- Randomly select up to cvGenMax from the pool.
    local maxSpawn = math.min(cvGenMax:GetInt(), #pool)
    local remaining = table.Copy(pool)
    local selected = {}

    for _ = 1, maxSpawn do
        if #remaining == 0 then break end
        local idx = math.random(#remaining)
        table.insert(selected, remaining[idx])
        table.remove(remaining, idx)
    end

    MsgC(Color(120, 255, 120), string.format(
        "[DBD] Selected %d generators from pool of %d (%d hardcoded + %d editor)\n",
        #selected, #pool, #DBD_GetGenPositions(), #(DBD_EDITOR_POINTS or {})))

    for _, p in ipairs(selected) do
        local snapTr = util.TraceLine({
            start = p.pos + Vector(0, 0, 64),
            endpos = p.pos - Vector(0, 0, 256),
            mask = MASK_NPCSOLID,
        })
        local spawnPos = snapTr.Hit and snapTr.HitPos or p.pos

        local gen = ents.Create("sent_dbd_generator")
        gen:SetPos(spawnPos)
        gen:SetAngles(p.ang)
        gen:SetVisible(true)
        gen:SetHasCollision(true)
        gen:SetSideFront(p.sides.front)
        gen:SetSideBack(p.sides.back)
        gen:SetSideLeft(p.sides.left)
        gen:SetSideRight(p.sides.right)
        gen:Spawn()
        table.insert(DBD_GENERATORS, gen)
    end

end

local GEN_FOOTPRINT = 90
local GEN_WALL_CLEARANCE = 80
local GEN_DOOR_CLEARANCE = 150
local GEN_WINDOW_CLEARANCE = 120
local GEN_MIN_SEPARATION = 1200
local GEN_SPAWN_CLEARANCE = 400
local GEN_MIN_NAV_SIZE = 130

local DOOR_CLASSES = {
    ["prop_door_rotating"] = true,
    ["func_door"] = true,
    ["func_door_rotating"] = true,
}

local function isNearDoor(pos)
    for _, ent in ipairs(ents.FindInSphere(pos, GEN_DOOR_CLEARANCE)) do
        if DOOR_CLASSES[ent:GetClass()] then return true end
        local mdl = ent:GetModel()
        if mdl and string.find(string.lower(mdl), "door") then return true end
    end
    return false
end

local function isNearWindow(pos)
    for _, ent in ipairs(ents.FindInSphere(pos, GEN_WINDOW_CLEARANCE)) do
        local cls = ent:GetClass()
        if cls == "func_breakable_surf" or cls == "func_breakable" then return true end
    end
    return false
end

local function hasWallClearance(pos)
    local mins = Vector(-GEN_FOOTPRINT * 0.5, -GEN_FOOTPRINT * 0.5, 0)
    local maxs = Vector(GEN_FOOTPRINT * 0.5, GEN_FOOTPRINT * 0.5, 72)
    local dirs = {
        Vector(1, 0, 0), Vector(-1, 0, 0),
        Vector(0, 1, 0), Vector(0, -1, 0),
        Vector(1, 1, 0), Vector(-1, -1, 0),
        Vector(1, -1, 0), Vector(-1, 1, 0),
    }
    for _, dir in ipairs(dirs) do
        local tr = util.TraceHull({
            start = pos, endpos = pos + dir * GEN_WALL_CLEARANCE,
            mins = mins, maxs = maxs, mask = MASK_NPCSOLID,
        })
        if tr.Hit then return false end
    end
    return true
end

local function isOnFlatGround(pos)
    local tr = util.TraceLine({
        start = pos + Vector(0, 0, 8),
        endpos = pos - Vector(0, 0, 64),
        mask = MASK_NPCSOLID,
    })
    if not tr.Hit then return false end
    local ang = tr.HitNormal:Angle()
    return math.abs(ang.p) < 10 and math.abs(ang.r) < 10
end

local function isNearPlayerSpawn(pos)
    local spawns = DBD_GetSpawnPoints()
    for _, sp in ipairs(spawns) do
        if pos:DistToSqr(sp) < GEN_SPAWN_CLEARANCE * GEN_SPAWN_CLEARANCE then return true end
    end
    return false
end

function DBD_FindGenCandidates()
    local candidates = {}

    if navmesh.IsLoaded() then
        for _, area in ipairs(navmesh.GetAllNavAreas()) do
            if area:GetSizeX() >= GEN_MIN_NAV_SIZE and area:GetSizeY() >= GEN_MIN_NAV_SIZE then
                local center = area:GetCenter()
                local tr = util.TraceLine({
                    start = center + Vector(0, 0, 32),
                    endpos = center - Vector(0, 0, 32),
                    mask = MASK_NPCSOLID,
                })
                local pos = tr.Hit and tr.HitPos or center
                if DBD_ValidateGenPos(pos) then
                    table.insert(candidates, pos)
                end
            end
        end
    end

    if #candidates < cvGenMax:GetInt() then
        local spawns = DBD_GetSpawnPoints()
        for _, sp in ipairs(spawns) do
            local tr = util.TraceLine({
                start = sp + Vector(0, 0, 64),
                endpos = sp - Vector(0, 0, 64),
                mask = MASK_NPCSOLID,
            })
            local pos = tr.Hit and tr.HitPos or sp
            if DBD_ValidateGenPos(pos) then
                local alreadyIn = false
                for _, c in ipairs(candidates) do
                    if c:DistToSqr(pos) < 200 * 200 then alreadyIn = true break end
                end
                if not alreadyIn then table.insert(candidates, pos) end
            end
        end
    end

    return candidates
end

function DBD_ValidateGenPos(pos)
    if isNearDoor(pos) then return false end
    if isNearWindow(pos) then return false end
    if not hasWallClearance(pos) then return false end
    if not isOnFlatGround(pos) then return false end
    if isNearPlayerSpawn(pos) then return false end
    return true
end

function DBD_SelectGenPositions(candidates, count)
    if #candidates == 0 then
        MsgC(Color(255, 100, 100), "[DBD] No valid generator positions found, using fallback\n")
        local spawns = DBD_GetSpawnPoints()
        local out = {}
        for i = 1, math.min(count, #spawns) do
            table.insert(out, spawns[math.random(#spawns)] + Vector(0, 0, 8))
        end
        return out
    end

    local selected = {}
    local remaining = table.Copy(candidates)

    local first = remaining[math.random(#remaining)]
    table.insert(selected, first)
    table.remove(remaining, table.KeyFromValue(remaining, first))

    while #selected < count and #remaining > 0 do
        local bestIdx = 1
        local bestScore = -1
        for i, candidate in ipairs(remaining) do
            local minDist = math.huge
            for _, placed in ipairs(selected) do
                local d = candidate:DistToSqr(placed)
                if d < minDist then minDist = d end
            end
            if minDist < GEN_MIN_SEPARATION * GEN_MIN_SEPARATION then
                -- Too close, skip but keep in pool for potential fallback
                if minDist > bestScore then bestScore = minDist bestIdx = i end
            else
                if minDist > bestScore then bestScore = minDist bestIdx = i end
            end
        end

        table.insert(selected, remaining[bestIdx])
        table.remove(remaining, bestIdx)
    end

    local validCount = 0
    for i = #selected, 1, -1 do
        local ok = true
        for j = i - 1, 1, -1 do
            if selected[i]:DistToSqr(selected[j]) < GEN_MIN_SEPARATION * GEN_MIN_SEPARATION then
                if #selected > count then
                    table.remove(selected, i)
                    ok = false
                    break
                end
            end
        end
        if ok then validCount = validCount + 1 end
    end

    MsgC(Color(100, 255, 100), "[DBD] Placed " .. #selected .. " generators from " .. #candidates .. " candidates\n")
    return selected
end

function DBD_RemoveGenerators()
    for _, g in ipairs(DBD_GENERATORS) do
        if IsValid(g) then g:Remove() end
    end
    DBD_GENERATORS = {}
end

function DBD_AllGensComplete()
    local done = 0
    for _, g in ipairs(DBD_GENERATORS) do
        if IsValid(g) and g.Completed then done = done + 1 end
    end
    return done >= cvGenRequired:GetInt()
end

function DBD_CompletedGenCount()
    local done = 0
    for _, g in ipairs(DBD_GENERATORS) do
        if IsValid(g) and g.Completed then done = done + 1 end
    end
    return done
end

local function syncGenState()
    DBD_GEN_SYNC = DBD_GEN_SYNC + 1
    net.Start("DBD_GenProgress")
        net.WriteUInt(DBD_CompletedGenCount(), 4)
        net.WriteUInt(cvGenRequired:GetInt(), 4)
        net.WriteBool(DBD_AllGensComplete())
    net.Broadcast()
end

local function markComplete(gen)
    gen.Completed = true
    gen:SetProgress(100)
    gen:EmitSound("buttons/lever7.wav", 90, 90)
    syncGenState()
    if DBD_AllGensComplete() then
        DBD_BroadcastMsg("All generators complete! Exit gates powered - escape!")
    else
        DBD_BroadcastMsg("Generator complete (" .. DBD_CompletedGenCount() .. "/" .. cvGenRequired:GetInt() .. ").")
    end
end

function DBD_MonitorGenerators()
    if DBD_STATE ~= ROUND_ACTIVE then return end
    local range = cvRepairRange:GetInt()
    local rangeSqr = range * range
    local rate = cvRepairRate:GetFloat() * FrameTime()
    local aiRate = cvAiRepairRate:GetFloat() * FrameTime()
    local key = repairKey()

    local survivors = {}
    for _, npc in ipairs(DBD_NPCS.survivors) do
        if IsValid(npc) and npc:Health() > 0 and not npc.DBD_Escaped then
            table.insert(survivors, npc)
        end
    end

    for _, surv in ipairs(survivors) do
        surv.DBD_RepairingThisFrame = false
    end

    for _, gen in ipairs(DBD_GENERATORS) do
        if IsValid(gen) and not gen.Completed then
            local repairers = 0
            local repairing = false
            for _, surv in ipairs(survivors) do
                if surv:GetPos():DistToSqr(gen:GetPos()) <= rangeSqr then
                    local side = gen.GetSideForPos and gen:GetSideForPos(surv:GetPos()) or "front"
                    local sideOk = gen.IsSideInteractable and gen:IsSideInteractable(side) or true
                    if sideOk then
                        local ply = DBD_NPC_PLAYER[surv]
                        local isPlayerControlled = IsValid(ply)
                        if isPlayerControlled and ply:KeyDown(key) then
                            gen:Repair(rate)
                            repairers = repairers + 1
                            repairing = true
                            surv.DBD_RepairingThisFrame = true
                            surv.DBD_RepairTargetGen = gen
                        elseif not isPlayerControlled then
                            local vel = surv:GetVelocity()
                            if vel:Length2D() < 20 then
                                gen:Repair(aiRate)
                                repairing = true
                                surv.DBD_RepairingThisFrame = true
                                surv.DBD_RepairTargetGen = gen
                            end
                        end
                    end
                end
            end
            gen:SetRepairing(repairing)
            if gen:GetProgress() >= 100 then
                markComplete(gen)
            end
        else
            if IsValid(gen) then gen:SetRepairing(false) end
        end
    end

    for _, surv in ipairs(survivors) do
        if surv.DBD_RepairingThisFrame then
            startRepairAnim(surv)
            if not IsValid(DBD_NPC_PLAYER[surv]) and IsValid(surv.DBD_RepairTargetGen) then
                local targetAng = (surv.DBD_RepairTargetGen:GetPos() - surv:GetPos())
                targetAng.z = 0
                surv:SetAngles(Angle(0, targetAng:Angle().y, 0))
            end
        else
            stopRepairAnim(surv)
        end
        surv.DBD_RepairTargetGen = nil
    end
end

function DBD_SpawnEscapeZones()
    DBD_ESCAPE_ZONES = {}
    local spawns = DBD_GetSpawnPoints()
    if #spawns < 2 then return end
    local a = spawns[1]
    local b = spawns[#spawns]
    local maxDist = a:DistToSqr(b)
    for _, p in ipairs(spawns) do
        local d = a:DistToSqr(p)
        if d > maxDist then maxDist = d b = p end
    end
    table.insert(DBD_ESCAPE_ZONES, a + Vector(0, 0, 8))
    table.insert(DBD_ESCAPE_ZONES, b + Vector(0, 0, 8))
    net.Start("DBD_EscapeZones")
        net.WriteUInt(#DBD_ESCAPE_ZONES, 3)
        for _, pos in ipairs(DBD_ESCAPE_ZONES) do
            net.WriteVector(pos)
        end
    net.Broadcast()
end

function DBD_RemoveEscapeZones()
    DBD_ESCAPE_ZONES = {}
    net.Start("DBD_EscapeZones")
        net.WriteUInt(0, 3)
    net.Broadcast()
end

function DBD_EscapeSurvivor(surv, msg)
    if not IsValid(surv) or surv.DBD_Escaped then return end
    surv.DBD_Escaped = true
    surv:SetNWBool("DBD_Escaped", true)
    surv:SetNWString("DBD_SurvivorState", "escaped")
    DBD_ESCAPED_COUNT = (DBD_ESCAPED_COUNT or 0) + 1
    if msg then
        DBD_BroadcastMsg(msg)
    end

    -- Capture the player before dispossession clears any mapping.
    local ply = DBD_NPC_PLAYER[surv]
    if not IsValid(ply) and surv.IsDrGNextbot then
        ply = surv:GetPossessor()
    end

    if surv.IsDrGNextbot and surv:IsPossessed() then
        surv.DBD_ForceDispossess = true
        surv:Dispossess()
        surv.DBD_ForceDispossess = nil
    end
    surv:SetNoDraw(true)
    surv:SetNotSolid(true)
    surv:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
    surv:SetMoveType(MOVETYPE_NONE)
    if surv.SetAIDisabled then surv:SetAIDisabled(true) end

    -- Clear possession mapping so input filters stop running for this player.
    if IsValid(ply) then
        DBD_PLAYER_NPCS[ply] = nil
    end
    DBD_NPC_PLAYER[surv] = nil

    if IsValid(ply) then
        -- Spectate from the escape location instead of the round-start stash point.
        local specPos = surv.DBD_EscapeSpectatePos or (surv:GetPos() + Vector(0, 0, 64))
        surv.DBD_EscapeSpectatePos = nil
        DBD_Spectate(ply, specPos)
    end
end

function DBD_MonitorEscape()
    if DBD_STATE ~= ROUND_ACTIVE then return end
    if not DBD_AllGensComplete() then return end
    if #DBD_ESCAPE_ZONES == 0 then return end
    local rangeSqr = 120 * 120
    for _, surv in ipairs(DBD_NPCS.survivors) do
        if IsValid(surv) and surv:Health() > 0 and not surv.DBD_Escaped then
            for _, zone in ipairs(DBD_ESCAPE_ZONES) do
                if surv:GetPos():DistToSqr(zone) <= rangeSqr then
                    local ply = DBD_NPC_PLAYER[surv]
                    local msg = IsValid(ply) and (ply:Nick() .. " escaped!") or "A survivor escaped."
                    DBD_EscapeSurvivor(surv, msg)
                    break
                end
            end
        end
    end
end
