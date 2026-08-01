AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
include("shared.lua")

local MODEL = "models/props/mj_dbd/functional_props/mj_dbd_chest.mdl"

local function PlayFirstSequence(ent, names)
    for _, name in ipairs(names) do
        local sequence = ent:LookupSequence(name)
        if sequence and sequence >= 0 then
            ent:ResetSequence(sequence)
            ent:SetCycle(0)
            return true
        end
    end
    return false
end

function ENT:Initialize()
    self:SetModel(MODEL)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    self:SetUseType(SIMPLE_USE)
    self:SetOpen(false)

    local physics = self:GetPhysicsObject()
    if IsValid(physics) then
        physics:Wake()
    end
end

function ENT:Use(activator)
    if not IsValid(activator) or not activator:IsPlayer() then return end
    if activator:GetPos():DistToSqr(self:GetPos()) > 9216 then return end

    self.DBDNextUse = self.DBDNextUse or 0
    if self.DBDNextUse > CurTime() then return end
    self.DBDNextUse = CurTime() + 0.5

    local open = not self:GetOpen()
    self:SetOpen(open)

    if open then
        PlayFirstSequence(self, {"open", "Open", "open_idle"})
    else
        PlayFirstSequence(self, {"close", "Close", "idle"})
    end
end
