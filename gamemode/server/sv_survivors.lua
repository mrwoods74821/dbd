-- Server-side survivor spawn and auto-possession system
-- Spawns 4 random survivor NPCs on map load and auto-possesses one for the player

local SURVIVOR_CLASSES = {
    "npc_drg_dbd_s01_dwight",
    "npc_drg_dbd_s02_meg",
    "npc_drg_dbd_s03_claudette",
    "npc_drg_dbd_s04_jake",
}

local SPAWN_COUNT = 4
local SPAWN_RADIUS = 300

DBD.Survivors = DBD.Survivors or {}
DBD.PendingPossession = DBD.PendingPossession or {}

local function FindSurvivorSpawnPos(origin, existingPositions)
    for _ = 1, 50 do
        local angle = math.random(0, 360)
        local dist = math.random(50, SPAWN_RADIUS)
        local pos = origin + Vector(math.cos(math.rad(angle)) * dist, math.sin(math.rad(angle)) * dist, 0)

        local tr = util.TraceLine({
            start = pos + Vector(0, 0, 100),
            endpos = pos - Vector(0, 0, 100),
            mask = MASK_SOLID,
        })

        if tr.Hit then
            local candidate = tr.HitPos
            local tooClose = false
            for _, otherPos in ipairs(existingPositions) do
                if candidate:Distance(otherPos) < 80 then
                    tooClose = true
                    break
                end
            end
            if not tooClose then
                return candidate
            end
        end
    end

    return origin
end

local function GetMapSpawnPoint()
    local spawnpoints = ents.FindByClass("info_player_start")
    if #spawnpoints > 0 then
        return table.Random(spawnpoints):GetPos()
    end
    spawnpoints = ents.FindByClass("gmod_player_start")
    if #spawnpoints > 0 then
        return table.Random(spawnpoints):GetPos()
    end
    return Vector(0, 0, 0)
end

function DBD.SpawnSurvivors(ply)
    DBD.ClearSurvivors()

    local origin = IsValid(ply) and ply:GetPos() or GetMapSpawnPoint()
    local pool = table.Copy(SURVIVOR_CLASSES)
    local spawnPositions = {}
    local spawnedSurvivors = {}

    for i = 1, SPAWN_COUNT do
        local class
        if #pool > 0 then
            local idx = math.random(1, #pool)
            class = table.remove(pool, idx)
        else
            class = SURVIVOR_CLASSES[math.random(1, #SURVIVOR_CLASSES)]
        end

        local pos = FindSurvivorSpawnPos(origin, spawnPositions)
        table.insert(spawnPositions, pos)

        local ent = ents.Create(class)
        if not IsValid(ent) then continue end

        ent:SetPos(pos)
        ent:SetAngles(Angle(0, math.random(0, 360), 0))
        ent:Spawn()

        table.insert(spawnedSurvivors, ent)
    end

    DBD.Survivors = spawnedSurvivors
    print("[DBD] Spawned " .. #spawnedSurvivors .. " survivors")
    return spawnedSurvivors
end

-- Possess a survivor for the player. Called AFTER full spawn cycle.
local function DoAutoPossess(ply)
    if not IsValid(ply) then return end

    -- Spawn survivors if none exist yet
    if #DBD.Survivors == 0 then
        DBD.SpawnSurvivors(ply)
    end

    -- Find an unpossessed survivor
    for _, ent in ipairs(DBD.Survivors) do
        if IsValid(ent) and not ent:IsPossessed() and ent:IsPossessionEnabled() then
            local result = ent:Possess(ply)
            if result == "ok" then
                print("[DBD] Auto-possessed " .. ent.PrintName .. " for " .. ply:Nick())
                -- Force the player invisible and non-colliding again in case
                -- the gamemode's PlayerSpawn reset these after Possess() set them
                ply:SetNoDraw(true)
                ply:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
                ply:DrawShadow(false)
                ply:Flashlight(false)
                return
            else
                print("[DBD] Possess failed: " .. result)
            end
        end
    end

    print("[DBD] No available survivor to possess for " .. ply:Nick())
end

function DBD.ClearSurvivors()
    for _, ent in ipairs(DBD.Survivors) do
        if IsValid(ent) then
            if ent:IsPossessed() then
                ent:Dispossess(true)
            end
            ent:Remove()
        end
    end
    DBD.Survivors = {}
end

function DBD.GetLivingSurvivors()
    local living = {}
    for _, ent in ipairs(DBD.Survivors) do
        if IsValid(ent) and ent:Health() > 0 then
            table.insert(living, ent)
        end
    end
    return living
end

-- Spawn survivors on map load
hook.Add("InitPostEntity", "DBD_SpawnSurvivorsOnMapLoad", function()
    DBD.SpawnSurvivors(nil)
end)

-- Mark player for possession on initial spawn
hook.Add("PlayerInitialSpawn", "DBD_MarkForPossession", function(ply)
    DBD.PendingPossession[ply] = true
end)

-- Perform possession AFTER the full spawn cycle completes
-- PlayerSpawn runs after PlayerInitialSpawn and after Sandbox sets up the player model/weapons
function GM:PlayerSpawn(ply)
    -- Call the base gamemode's PlayerSpawn first (Sandbox)
    self.BaseClass.PlayerSpawn(self, ply)

    -- Now that Sandbox has fully set up the player, do possession
    if DBD.PendingPossession[ply] then
        DBD.PendingPossession[ply] = nil
        timer.Simple(0, function()
            if IsValid(ply) then
                DoAutoPossess(ply)
            end
        end)
    end
end

-- Keep the possessing player invisible and non-colliding every frame
hook.Add("Think", "DBD_EnforcePossessionState", function()
    for _, ply in ipairs(player.GetAll()) do
        if IsValid(ply) and isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
            ply:SetNoDraw(true)
            ply:DrawShadow(false)
        end
    end
end)

concommand.Add("dbd_spawn_survivors", function(ply, cmd, args)
    if IsValid(ply) and not ply:IsAdmin() then return end
    local target = IsValid(ply) and ply or player.GetByID(1)
    if not IsValid(target) then return end
    local spawned = DBD.SpawnSurvivors(target)
    print("[DBD] Spawned " .. #spawned .. " survivors")
end, nil, "Spawn 4 survivors")

concommand.Add("dbd_clear_survivors", function(ply, cmd, args)
    if IsValid(ply) and not ply:IsAdmin() then return end
    DBD.ClearSurvivors()
    print("[DBD] Cleared all survivors")
end, nil, "Remove all spawned survivors")

concommand.Add("dbd_possess_survivor", function(ply, cmd, args)
    if not IsValid(ply) then return end
    if not args[1] or not tonumber(args[1]) then
        ply:ChatPrint("Usage: dbd_possess_survivor <1-" .. #DBD.Survivors .. ">")
        return
    end

    local idx = tonumber(args[1])
    if idx < 1 or idx > #DBD.Survivors then
        ply:ChatPrint("Invalid index. Available: 1-" .. #DBD.Survivors)
        return
    end

    local ent = DBD.Survivors[idx]
    if not IsValid(ent) then return end

    if ply:DrG_IsPossessing() then
        ply:DrG_Possessing():Dispossess(true)
    end

    local result = ent:Possess(ply)
    if result == "ok" then
        ply:SetNoDraw(true)
        ply:DrawShadow(false)
        ply:ChatPrint("Possessed " .. ent.PrintName)
    else
        ply:ChatPrint("Could not possess: " .. result)
    end
end, nil, "Possess a specific survivor by index")

concommand.Add("dbd_list_survivors", function(ply, cmd, args)
    local survivors = DBD.Survivors
    if #survivors == 0 then
        local msg = "No survivors spawned."
        if IsValid(ply) then ply:ChatPrint(msg) else print(msg) end
        return
    end
    for i, ent in ipairs(survivors) do
        if IsValid(ent) then
            local status = "alive"
            if ent:Health() <= 0 then status = "dead"
            elseif ent:IsPossessed() then
                local possessor = ent:GetPossessor()
                status = "possessed by " .. (IsValid(possessor) and possessor:Nick() or "unknown")
            end
            local msg = string.format("[%d] %s (%d HP) - %s", i, ent.PrintName, ent:Health(), status)
            if IsValid(ply) then ply:ChatPrint(msg) else print(msg) end
        end
    end
end, nil, "List all survivors")

hook.Add("PostCleanupMap", "DBD_ClearSurvivorsOnCleanup", function()
    DBD.Survivors = {}
end)
