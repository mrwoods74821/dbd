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
	local traceStart = self:GetPos() + Vector(0, 0, self:OBBMaxs().z + 8)
	local trace = util.TraceLine({
		start = traceStart,
		endpos = traceStart + Vector(0, 0, 32768),
		filter = self,
		mask = MASK_SOLID_BRUSHONLY
	})

	local isIndoors = trace.Hit and not trace.HitSky
	local lampBodygroup = self:FindBodygroupByName("lamp")

	if lampBodygroup < 0 then
		lampBodygroup = 1
	end

	if isIndoors then
		self:SetSkin(2)
		self:SetBodygroup(lampBodygroup, 1)
	else
		self:SetSkin(1)
		self:SetBodygroup(lampBodygroup, 0)
	end
end