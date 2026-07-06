AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.DamageCD = 0
ENT.CollideCD = 0
ENT.KnifeDamage = 6
ENT.KnifeHitEventAdd = 5
ENT.KnifeRicochetNum = 2
ENT.KnifeRicochetDmgAdd = 2
ENT.WarningCD = 0

ENT.Rico = false

ENT.ImpactSound = nil


function ENT:Initialize()
			
	self:SetModel("models/dbd/wepmodels/trickster_knifeproj.mdl")
	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:PhysicsInitSphere(7)

	util.SpriteTrail( self, 0, Color( 255, 255, 255 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
    end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	
	self:DoDamageCode(ent)
	self:DoDamageCodeOwner(ent)
	self:DoRicochet(data,ent)
	self:CollideSound(data)
	
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoRicochet(data,ent)
	
	if !self:IsViable(ent) and self.KnifeRicochetNum != 0 and CurTime() > self.CollideCD then

	self.CollideCD = CurTime() + 0.05
	self.KnifeRicochetNum = math.max(0,self.KnifeRicochetNum - 1)
	self.KnifeDamage = self.KnifeDamage + self.KnifeRicochetDmgAdd
	local phys = self:GetPhysicsObject()
	if IsValid(phys) and IsValid(self:GetOwner()) then
	local trace = util.QuickTrace(phys:GetPos(),phys:GetVelocity())
	 local vel = phys:GetVelocity():GetNormalized()
	self:SetLocalAngularVelocity(Angle(0,0,0))
	phys:SetAngleVelocity(-1 * phys:GetAngleVelocity( ))
	phys:EnableMotion(true)
	phys:SetVelocityInstantaneous(vel*25000)

	end
	end
	
	if !self:IsViable(ent) and self.KnifeRicochetNum == 0 and CurTime() > self.CollideCD then
	
	self:Remove()
	
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CollideSound(data)
	if data.TheirSurfaceProps == 30 || data.TheirSurfaceProps == 47 || data.TheirSurfaceProps == 47 || data.TheirSurfaceProps == 35 then self:EmitSound("dbd/trickster/projrock"..math.random(1,3)..".mp3",65,100) end
	if data.TheirSurfaceProps == 28 then self:EmitSound("dbd/trickster/projglass"..math.random(1,3)..".mp3",65,100) end
	if data.TheirSurfaceProps == 12 then self:EmitSound("dbd/trickster/projdirt"..math.random(1,3)..".mp3",65,100) end
	if data.TheirSurfaceProps == 19 then self:EmitSound("dbd/trickster/projwood"..math.random(1,3)..".mp3",65,100) end
	if data.TheirSurfaceProps == 3 then self:EmitSound("dbd/trickster/projmetal"..math.random(1,3)..".mp3",65,100) end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCode(ent)
	if CurTime() > self.DamageCD and !IsValid(self:GetOwner()) then
	
	local enttbl =
	{npc_drg_dbdtrickster = true,
	npc_drg_dbdtricksterteam = true}

	
	if !enttbl[ent:GetClass()] and self:IsViable(ent) then
	self:EmitSound("trickster_knifehit"..math.random(1,4))
	self.DamageCD = CurTime() + 1 
	ent:EmitSound("dbd/trickster/knifeimpact"..math.random(1,3),0,100)
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.KnifeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	ent:TakeDamageInfo(dmg)
	
	
	self:Remove()
	end
	
	
	
	end
	
	

end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()

	
	if Owner:Disposition(ent) == D_HT and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/trickster/knifehit"..math.random(1,4)..".mp3",70,math.random(95,105))
	self:EmitSound("dbd/trickster/knifeimpact"..math.random(1,3)..".mp3",80,math.random(95,105))

	
	local dmg = DamageInfo()
	
	dmg:SetDamage(self.KnifeDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	
	if CurTime() > Owner.WarningCD and ent:Health() <= self.KnifeDamage*2 then 
	self:EmitSound("dbd/trickster/warning.mp3",82,100)
	Owner.WarningCD = CurTime() + 2.5
	end


	if Owner.MainEvent == false and Owner.EventCharges != Owner.MaxEventCharges and Owner.Fatigued == false then
	
	Owner.EventChargeDrainCD = CurTime() + Owner.EventChargeDrainRate
	Owner.EventCharges = math.min(Owner.MaxEventCharges,Owner.EventCharges + self.KnifeHitEventAdd)

	end
	
	self:Remove()
	end
	
	
	end


end

function ENT:Think()

end

function ENT:OnRemove()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end