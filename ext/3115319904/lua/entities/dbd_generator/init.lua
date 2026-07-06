AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.IsDBDItem = true
ENT.IsRepaired = false
ENT.RepairProgress = 0
ENT.RepairingEntities = {}

function ENT:Initialize()
	self:SetModel("models/dbd/interactable_objects/generator/generator_ref.mdl")
	self:SetSolid(SOLID_VPHYSICS)
	self:AddEFlags(EFL_NO_PHYSCANNON_INTERACTION)
	self:AddFlags(FL_NOTARGET)
	self:SetSequence(self:LookupSequence("Idle"))
	timer.Simple(0.01, function() if self:IsValid() then self:SetAppearance() end end)
end

function ENT:Think()
end

function ENT:OnRemove()
end

function ENT:SetAppearance()
	local lampPos = self:GetPos() - self:GetForward() * 25
	local filter = ents.GetAll()
	table.RemoveByValue(filter, Entity(0))
	local trace = util.TraceLine({
		start = lampPos,
		endpos = lampPos + self:GetUp() * 200,
		filter = filter
	})
	if not trace.Hit then
		self:SetSkin(1)
	else
		self:SetSkin(2)
		self:SetBodygroup(1, 1)
	end
end