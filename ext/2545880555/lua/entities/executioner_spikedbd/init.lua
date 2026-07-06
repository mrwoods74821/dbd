AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.SpikeDamage = 25
ENT.IsDBDItem = true

function ENT:Initialize()

	local friction = { "dbd/executioner/friction1.wav", "dbd/executioner/friction2.wav", "dbd/executioner/friction3.wav", "dbd/executioner/friction4.wav" }
	
	local effectdata = EffectData()
	effectdata:SetOrigin(self:GetPos() + self:GetUp()*-30)
	util.Effect( "vj_executioner_spikedust", effectdata )
	
	self:SetModel("models/dbd/pyramid_treads.mdl")
	
	self:SetModelScale(0)
	self:SetModelScale(2.25,0.2)
	self:DropToFloor()
	
	self:SetCollisionGroup(1)
	
	self:EmitSound( "dbd/executioner/friction"..math.random(1,4)..".wav",50,math.random(90,100))
	
	self:SetBodygroup(0,math.random(0,1))
	
	self:AddGestureSequence(1, false )
	
	timer.Simple(0.15,function() if IsValid(self) then self:DamageCode() self:DoPropDamage() end end)
	timer.Simple(0.5,function() if IsValid(self) then self:Remove() end end)
end

function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	end
end

function ENT:DamageCode()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	local Pos = self:GetPos()
	
	for k,v in pairs(ents.FindInBox( Pos + Vector( -32, -32, 0 ), Pos + Vector( 32, 32, 60 )))
	
	do if self:IsViable(v) and Owner:Disposition(v) == D_HT and v:GetNWBool('DBDSpike_Damaged',false) == false then
	
	local dmg = DamageInfo()

	dmg:SetDamage(Owner.SpikeDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	v:TakeDamageInfo(dmg)
	v:EmitSound("dbd/executioner/rangeimpact1.wav",50,100)
	local dmg2 = DamageInfo()

	dmg2:SetDamage(Owner.TormentSpikeAdd)
	dmg2:SetAttacker(self)
	dmg2:SetDamageType(DMG_SLASH)
	dmg2:SetInflictor(self)
	
	if v:GetNWBool('DBDTrail_Tormented',false) == true then
	v:TakeDamageInfo(dmg2)
	Owner:SetHealth(math.min(Owner:GetMaxHealth(),Owner:Health() + Owner.TormentMeleeRegain))
	end
	
	Owner.HitSuccessful = true
	
	-------------- Trail Damage (Triggers regardless of torment) --------------
	function v:ResetSpikeStatus(timervalue)
		self:SetNWBool('DBDSpike_Damaged',true)
		timer.Simple(timervalue,function() if IsValid(self) and self:GetNWBool('DBDSpike_Damaged',false) == true then
		self:SetNWBool('DBDSpike_Damaged',false)
		end end)

	end
	v:ResetSpikeStatus(0.05)
	
	
	end
	
	
	
	end
	end
end
------------------------------------------------   
function ENT:DoPropDamage()
	local Pos = self:GetPos()
	for k,v in pairs(ents.FindInBox( Pos + Vector( -32, -32, 0 ), Pos + Vector( 32, 32, 60 ))) do
	local proptbl = {
	func_glass = true,
	prop_physics = true,
	prop_dynamic = true,
	func_breakable = true,
	func_breakable_surf = true
	}
	
	if proptbl[v:GetClass()] and v:Health() > 0 then
	local dmgprop = DamageInfo()

	dmgprop:SetDamage(self.SpikeDamage)
	dmgprop:SetAttacker(self)
	dmgprop:SetDamageType(DMG_SLASH)
	dmgprop:SetInflictor(self)
	v:TakeDamageInfo(dmgprop)
	
	end


	end
end

function ENT:Think()
end
 