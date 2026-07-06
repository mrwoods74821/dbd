AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.VJ_NPC_Class = {"CLASS_EXECUTIONER","CLASS_DBDTRAP"}
ENT.DamageCD = 0
ENT.RelationshipCD = 0
ENT.TargetCD = 0
ENT.Lifespan = 120
ENT.TrailDamageCD = 0
ENT.IsDBDItem = true

function ENT:Initialize()
	local num = self.Lifespan
	self:SetModelScale(0)
	self:SetModelScale(1.33,1)
	self:DrawShadow(false)

	self:SetModel( "models/dbd/pyramid_trail.mdl" )
	self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	self:SetBodygroup(0,math.random(0,2))
	self:DropToFloor()
end


function ENT:DecayCode(decaytime)
	timer.Simple(decaytime,function() if IsValid(self) then
	self:SetModelScale(0,1)
	timer.Simple(1,function() if IsValid(self) then
	self:Remove()
	end end)
	end end)

end

function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	end
end

function ENT:TormentCode(Owner)
	if IsValid(Owner) then
	local Owner = self:GetOwner()
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),60)) do 
	
	if self:IsViable(v) and Owner:Disposition(v) == D_HT and v:GetNWBool('DBDTrail_Damaged',false) == false then
	
	self.TrailDamageCD = CurTime() + Owner.TrailDamageRate
	local dmg = DamageInfo()

	dmg:SetDamage(Owner.TrailDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	v:TakeDamageInfo(dmg)

	v:DoTrailDamage(Owner.TrailDamageRate)
	v:TrailTorment(Owner.TormentTime)
	
	end
	
	end
	end
end

function ENT:Think()
	local Owner = self:GetOwner()
	self:TormentCode(Owner)
	if !IsValid(Owner) then self:Remove() end
end
 