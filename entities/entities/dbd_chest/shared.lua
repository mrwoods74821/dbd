ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "DBD Chest"
ENT.Author = "Elijah"
ENT.Category = "Dead By Daylight"
ENT.Spawnable = false
ENT.AdminOnly = false
ENT.IsDBDItem = true

function ENT:SetupDataTables()
    self:NetworkVar("Bool", 0, "Open")
end

function ENT:SpawnFunction(_, trace, className)
    if not trace.Hit then return end

    local ent = ents.Create(className)
    if not IsValid(ent) then return end

    ent:SetPos(trace.HitPos + trace.HitNormal * 8)
    ent:Spawn()
    ent:Activate()
    return ent
end
