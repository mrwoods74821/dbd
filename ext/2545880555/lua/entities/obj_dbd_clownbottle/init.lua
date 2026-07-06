AddCSLuaFile( "shared.lua" )
include('shared.lua') 


ENT.Collided = false
ENT.SetCollision = false
ENT.GasSlowDown = true
ENT.HasBlurEffect = true

ENT.GasDamageRate = 1
ENT.GasDamage = 8
ENT.GasArea = 200
ENT.DamageCD = 0

ENT.GasSlowDownMulti = 0.25

ENT.BottleDirectDamage = 15

ENT.LifeTime = 6
ENT.EffectCD = 0

ENT.PenaltyTime = 3
ENT.NPCStopCD = 0


ENT.GasSound = nil

function ENT:Initialize()
			
	self:SetModel("models/dbd/wepmodels/clown_bottle1.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
    end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
  local ent = data.HitEntity
  if self.Collided == false then 
	self:EmitSound("dbd/clown/glass"..math.random(1,4)..".mp3",80,math.random(90,110))
	self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self:SetNoDraw(true)
	self.GasSound = CreateSound(self,"dbd/clown/gasloop.wav")
	self.GasSound:SetSoundLevel(75)
	self.GasSound:PlayEx(1,100)
	self.GasSound:FadeOut(self.LifeTime*1.33)
	timer.Simple(self.LifeTime,function() if IsValid(self) then 
	self:StopGasSound()
	self:Remove() end end) 
  local phys = self:GetPhysicsObject() 
  if IsValid(phys) then
   phys:Sleep()
   phys:EnableGravity(false)
  end
   
  self.Collided = true end
  
  
  
  if self:IsViable(ent) then
  
	local dmg = DamageInfo()

	dmg:SetDamage(self.BottleDirectDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_CRUSH)
	dmg:SetInflictor(self)
	ent:TakeDamageInfo(dmg)
end
  
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCollisions()
	if self.Collided == true and self.SetCollision == false then

	self.SetCollision = true
	
	self:SetSolid(SOLID_NONE)
	self:SetMoveType(MOVETYPE_NONE)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:GasEffect()
	self:SetCollisions()
	self:DoDamageCode()
	self:DoDamageCodeOwner()
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCode()
	if CurTime() > self.DamageCD and self.Collided == true and !IsValid(self:GetOwner()) then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.GasArea)) do 
	
	local enttbl = 
	{npc_drg_dbdclown = true,
	npc_drg_dbdclownteam = true}

	
	if !enttbl[v:GetClass()] and self:IsViable(v) then
	self.DamageCD = CurTime() + 1 
	
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.GasDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_NERVEGAS)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	self:GiveEffects(v)
	
	end
	
	
	end
	
	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner()
	if CurTime() > self.DamageCD and self.Collided == true and IsValid(self:GetOwner()) then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.GasArea)) do 
	
	local Owner = self:GetOwner()

	
	if Owner:Disposition(v) == D_HT then
	self.DamageCD = CurTime() + 1 
	
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.GasDamage)
	dmg:SetAttacker(self:GetOwner())
	dmg:SetDamageType(DMG_NERVEGAS)
	dmg:SetInflictor(self:GetOwner())
	v:TakeDamageInfo(dmg)
	self:GiveEffects(v)
	
	end
	
	
	end
	
	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GiveEffects(v) 
	
	if IsValid(self:GetOwner()) then
	
	self.Attacker = self:GetOwner()
	
	end
	
	if !IsValid(self:GetOwner()) then
	
	self.Attacker = self
	
	end
	
	if ( v:IsPlayer() || v.IsLambdaPlayer ) and GetConVarNumber("ai_ignoreplayers") == 0 then
	
	if self.GasSlowDown == true and v:GetNWInt( 'DBDPenalized' ) == 0 then
	
	local Ply = v
	Ply.DefaultRunSpeedDBD = Ply:GetRunSpeed()
	Ply.DefaultWalkSpeedDBD = Ply:GetWalkSpeed()
	Ply:SetNWInt( 'DBDPenalized',1) 
	Ply:SetRunSpeed(v:GetRunSpeed()*self.GasSlowDownMulti)
	Ply:SetWalkSpeed(v:GetWalkSpeed()*self.GasSlowDownMulti)
	
	if self.HasBlurEffect == true then 
		if !Ply.IsLambdaPlayer then
	Ply:ConCommand("pp_motionblur 1") end	
		end
	
	timer.Simple(2,function() if IsValid(Ply) and !Ply.IsLambdaPlayer then Ply:ConCommand("pp_motionblur 0") end end)
	
	timer.Simple(self.PenaltyTime,function() if IsValid(Ply) then
	Ply:SetRunSpeed(Ply.DefaultRunSpeedDBD)
	Ply:SetWalkSpeed(Ply.DefaultWalkSpeedDBD)
	Ply:SetNWInt( 'DBDPenalized',0) 

	end end)	
	end
	end
	
	
	if v:IsNPC() and CurTime() > self.NPCStopCD then 
	self.NPCStopCD = CurTime() + 2
	v:StopMoving()
	end
	
	
	if v:IsNextBot() and !v.IsLambdaPlayer then 
	if self.GasSlowDown == true and v:GetNWInt( 'DBDPenalized' ) == 0 and v:GetNWInt( 'Reeled' ) != 1 then
	local Bot = v
	Bot:SetNWInt( 'DBDPenalized',1) 
	Bot:SetAcceleration(v:GetAcceleration()*0.1)
	Bot:SetDesiredSpeed(v:GetDesiredSpeed()*0.1)

	timer.Simple(self.PenaltyTime,function() if IsValid(Bot) then
	Bot:SetAcceleration(v:GetAcceleration()*10)
	Bot:SetDesiredSpeed(v:GetDesiredSpeed()*10)
	Bot:SetNWInt( 'DBDPenalized',0) 
	end end)
	end
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViablePlayer(ent)
	if ent:IsPlayer() then
	return true
	else
	return false
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViableNPC(ent)
	if ent:IsPlayer() then
	return true
	else
	return false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GasEffect()
	if CurTime() > self.EffectCD and self.Collided == true then

	self.EffectCD = CurTime() + 0.75
	ParticleEffect( "dbdclown_gascloud", self:GetPos(), self:GetAngles(), self)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StopGasSound()
	if self.GasSound then self.GasSound:Stop() end
end