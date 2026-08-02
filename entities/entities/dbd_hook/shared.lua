ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.PrintName = "DBD Hook"
ENT.Author = "Elijah"
ENT.Category = "Dead By Daylight"
ENT.Spawnable = false
ENT.AdminOnly = false
ENT.IsDBDItem = true

ENT.HookModels = {
    "models/props/mj_dbd/hooks/mj_dbd_deerhanger.mdl",
    "models/props/mj_dbd/hooks/mj_dbd_hookbanshee.mdl",
    "models/props/mj_dbd/hooks/mj_dbd_hookhillbilly.mdl",
    "models/props/mj_dbd/hooks/mj_dbd_hookhuntress.mdl",
    "models/props/mj_dbd/hooks/mj_dbd_hooknurse.mdl",
    "models/props/mj_dbd/hooks/mj_dbd_meathook_spider.mdl",
}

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
