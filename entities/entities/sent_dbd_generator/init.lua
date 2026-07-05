AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

local GEN_MODEL = "models/dbd/interactable_objects/generator/generator_ref.mdl"

function ENT:Initialize()
    self:SetModel(GEN_MODEL)
    self:SetSequence(self:LookupSequence("Idle") or 0)

    -- Detect indoor vs outdoor: trace up for sky visibility.
    local tr = util.TraceLine({
        start = self:GetPos() + Vector(0, 0, 32),
        endpos = self:GetPos() + Vector(0, 0, 4096),
        mask = MASK_OPAQUE,
    })
    self.Outdoor = not tr.Hit or tr.HitSky

    if self.Outdoor then
        self:SetSkin(1)
        local lampBg = self:FindBodygroupByName("lamp")
        if lampBg and lampBg >= 0 then
            self:SetBodygroup(lampBg, 1)
        end
    else
        self:SetSkin(2)
    end

    if self:GetHasCollision() then
        self:PhysicsInit(SOLID_VPHYSICS)
        self:SetMoveType(MOVETYPE_VPHYSICS)
        self:SetSolid(SOLID_VPHYSICS)
        self:SetCollisionGroup(COLLISION_GROUP_NONE)
        self:PhysWake()
        local phys = self:GetPhysicsObject()
        if IsValid(phys) then
            phys:EnableMotion(false)
        end
    else
        self:SetSolid(SOLID_NONE)
        self:SetMoveType(MOVETYPE_NONE)
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
        self:AddSolidFlags(FSOLID_NOT_SOLID)
        self:DrawShadow(false)
    end

    self:SetProgress(0)
    self:SetRepairing(false)
    self.Completed = false
    self:SetHealth(99999)
end

function ENT:GetSideForPos(pos)
    local dir = pos - self:GetPos()
    dir.z = 0
    if dir:IsZero() then return "front" end
    dir:Normalize()
    local fwd = self:GetForward()
    fwd.z = 0
    fwd:Normalize()
    local right = self:GetRight()
    right.z = 0
    right:Normalize()
    local dotF = dir:Dot(fwd)
    local dotR = dir:Dot(right)
    if math.abs(dotF) >= math.abs(dotR) then
        return dotF >= 0 and "front" or "back"
    else
        return dotR >= 0 and "right" or "left"
    end
end

function ENT:IsSideInteractable(side)
    if side == "front" then return self:GetSideFront() end
    if side == "back" then return self:GetSideBack() end
    if side == "left" then return self:GetSideLeft() end
    if side == "right" then return self:GetSideRight() end
    return false
end

function ENT:Repair(amount)
    if self.Completed then return end
    local p = self:GetProgress() + amount
    self:SetProgress(math.Clamp(p, 0, 100))
    if not self.NextRepairSound or CurTime() >= self.NextRepairSound then
        self:EmitSound("vehicles/crane/crane_idle_loop3.wav", 65, 120, 0.35)
        self.NextRepairSound = CurTime() + 1.2
    end
end

function ENT:SetCompleted(b)
    self.Completed = b
    if b then self:SetProgress(100) end
end

function ENT:OnTakeDamage() return true end
function ENT:PhysicsCollide() end
