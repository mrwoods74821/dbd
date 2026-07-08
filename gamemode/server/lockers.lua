local CLOSET_MODEL = "models/props_dbdmap/structures/dbd_closet.mdl"
local LOCKER_MODEL = "models/dbd/dbdnb_entities/dbd_locker.mdl"
local LOCKER_VEHICLE_MODEL = "models/vehicles/prisoner_pod_inner.mdl"

local DBD_LOCKER_MAP_DATA = {
    dbd_macmillanestate = "dbd/dbd_macmillanestates_dynamic_props.json",
    dbd_macmillanestates = "dbd/dbd_macmillanestates_dynamic_props.json",
}

local function toVector(pos)
    return Vector(pos.x or 0, pos.y or 0, pos.z or 0)
end

local function toAngle(ang)
    return Angle(ang.p or 0, ang.y or 0, ang.r or 0)
end

function DBD_RemoveMapClosets()
    for _, ent in ipairs(ents.GetAll()) do
        if string.StartWith(ent:GetClass(), "prop_dynamic") and ent:GetModel() == CLOSET_MODEL then
            ent:Remove()
        end
    end
end

function DBD_RemoveMapLockers()
    for _, ent in ipairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
        if ent.DBD_MapLocker then
            ent:Remove()
        end
    end
end

function DBD_CreateLocker(pos, ang)
    local locker = ents.Create("prop_vehicle_prisoner_pod")
    if not IsValid(locker) then return NULL end

    locker:SetModel(LOCKER_VEHICLE_MODEL)
    locker:SetPos(pos)
    locker:SetAngles(ang)
    locker:SetKeyValue("vehiclescript", "scripts/vehicles/prisoner_pod.txt")
    locker:SetKeyValue("limitview", "1")
    locker.IsDBDItem = true
    locker.DBD_MapLocker = true
    locker:Spawn()
    locker:Activate()
    locker:SetModel(LOCKER_MODEL)
    locker:SetNWBool("DBDLocker_Targeted", false)
    locker:SetNWBool("DBDLocker_RecentlySearched", false)

    local phys = locker:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableMotion(false)
    end

    return locker
end

function DBD_SpawnMapLockers()
    local mapName = string.lower(game.GetMap())
    local path = DBD_LOCKER_MAP_DATA[mapName]
    if not path then return end

    if not file.Exists(path, "DATA") then
        print("[DBD] No dynamic prop data found for lockers: data/" .. path)
        return
    end

    local data = util.JSONToTable(file.Read(path, "DATA") or "")
    if not istable(data) then
        print("[DBD] Failed to read dynamic prop data for lockers: data/" .. path)
        return
    end

    DBD_RemoveMapClosets()
    DBD_RemoveMapLockers()

    local count = 0
    for _, prop in ipairs(data) do
        if prop.model == CLOSET_MODEL and istable(prop.pos) and istable(prop.ang) then
            if IsValid(DBD_CreateLocker(toVector(prop.pos), toAngle(prop.ang))) then
                count = count + 1
            end
        end
    end

    print(string.format("[DBD] Replaced map closets with %d individual lockers", count))
end

hook.Add("InitPostEntity", "DBD_SpawnMapLockers", function()
    timer.Simple(0, function()
        DBD_SpawnMapLockers()
    end)
end)
