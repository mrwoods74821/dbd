AddCSLuaFile("shared.lua")
include("shared.lua")

ENT.PrintName = "Locker Populator"

local LOCKER_CLASS = "prop_vehicle_prisoner_pod"
local LOCKER_MODEL = "models/dbd/dbdnb_entities/dbd_locker.mdl"
local VEHICLE_SCRIPT = "scripts/vehicles/prisoner_pod.txt"

local function SpawnLocker(owner, spawnData)
    local locker = ents.Create(LOCKER_CLASS)
    if not IsValid(locker) then return NULL end

    locker:SetModel(LOCKER_MODEL)
    locker:SetPos(spawnData.pos)
    locker:SetAngles(spawnData.ang)
    locker:SetKeyValue("vehiclescript", VEHICLE_SCRIPT)
    locker:SetKeyValue("limitview", "1")
    locker:SetOwner(owner)
    locker.IsDBDItem = true
    locker.DBDMapLocker = true
    locker:Spawn()
    locker:Activate()

    -- Reapply the exact transform after Spawn/Activate in case the vehicle
    -- initialization moves or rotates the entity.
    locker:SetPos(spawnData.pos)
    locker:SetAngles(spawnData.ang)

    local physics = locker:GetPhysicsObject()
    if IsValid(physics) then
        physics:EnableMotion(false)
        physics:Sleep()
    end

    return locker
end

function ENT:Initialize()
    self:SetNoDraw(true)
    self:SetNotSolid(true)
    self.SpawnedLockers = {}

    timer.Simple(0, function()
        if not IsValid(self) then return end

        local mapName = string.lower(game.GetMap() or "")
        local mapSpawns = DBD and DBD.MapLockerSpawns and DBD.MapLockerSpawns[mapName]

        if not istable(mapSpawns) then
            ErrorNoHalt(string.format(
                "[DBD Lockers] No exact locker manifest exists for map %s.\n",
                mapName
            ))
            return
        end

        -- Prevent duplicate exact-placement populations.
        for _, populator in ipairs(ents.FindByClass("dbd_spawnlockers")) do
            if populator ~= self then
                populator:Remove()
            end
        end

        for _, entity in ipairs(ents.FindByClass(LOCKER_CLASS)) do
            if entity.DBDMapLocker then
                entity:Remove()
            end
        end

        for index, spawnData in ipairs(mapSpawns) do
            local locker = SpawnLocker(self, spawnData)
            if IsValid(locker) then
                locker.DBDLockerManifestIndex = index
                self.SpawnedLockers[#self.SpawnedLockers + 1] = locker
            else
                ErrorNoHalt(string.format(
                    "[DBD Lockers] Failed to spawn locker %d on %s at %s.\n",
                    index,
                    mapName,
                    tostring(spawnData.pos)
                ))
            end
        end

        print(string.format(
            "[DBD Lockers] Spawned %d/%d exact-position lockers on %s.",
            #self.SpawnedLockers,
            #mapSpawns,
            mapName
        ))
    end)
end

function ENT:OnRemove()
    for _, locker in ipairs(self.SpawnedLockers or {}) do
        if IsValid(locker) and locker:GetOwner() == self then
            locker:Remove()
        end
    end
end
