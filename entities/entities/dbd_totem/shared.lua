ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "DBD Totem"
ENT.Author = "Elijah"
ENT.Category = "Dead By Daylight"
ENT.Spawnable = false
ENT.AdminOnly = false
ENT.IsDBDItem = true

ENT.Model = "models/props/mj_dbd/functional_props/mj_dbd_hextotem.mdl"

function ENT:SpawnFunction(_, trace, className)
    if not trace.Hit then return end

    local entity = ents.Create(className)
    if not IsValid(entity) then return end

    entity:SetPos(trace.HitPos)
    entity:SetAngles(Angle(0, trace.Normal:Angle().y, 0))
    entity:Spawn()
    entity:Activate()

    return entity
end
