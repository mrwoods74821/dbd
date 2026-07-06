AddCSLuaFile("shared.lua")
include('shared.lua')


ENT.Armed = false
ENT.Triggered = false
ENT.Owner = nil
ENT.IsDBDItem = true
ENT.DetectCD = 0
ENT.CheckCD = 0
ENT.EffectCD = 0
ENT.TriggerDamage = 15
ENT.DreamDamage = 10
ENT.Lifespan = 120
ENT.VictimDefaultSpeed = 0
ENT.DreamDuration = 60
ENT.SlowTime = 2.5
ENT.SlowTimeDream = 3.5

ENT.ScreamSound = nil

function ENT:Initialize()
	local armtime = 0.8

	self:EmitSound("dbd/nightmare/snareorganic.mp3",75,math.random(80,120))
	self:SetModel("models/dbd/dream_snares.mdl")
	self:SetModelScale(0)
	self:SetModelScale(1.5,armtime)
	

	
	timer.Simple(armtime,function() if IsValid(self) then 
	self:SetMaterial("") self.Owner = self:GetOwner() self.Armed = true 
	end end)
	
	timer.Simple(self.Lifespan,function() if IsValid(self) then self:DecayCode() end end)
	
end


function ENT:DecayCode()
	if self.Triggered == false then
	self:SetModelScale(0,1)
	self.Triggered = true
	self:EmitSound("dbd/nightmare/snareorganic.mp3",65,math.random(50,200))
	timer.Simple(1,function() if IsValid(self) then self:Remove() end end)
	end
end

function ENT:Think()
	self:SetVelocity(self:GetUp()*-100)
	self:DetectEnemyCode()
	self:RemoveIfNoOwner()
	
	if CurTime() > self.EffectCD then if self.Armed == false || self.Triggered == true 
	then ParticleEffectAttach("nightmare_bloodsplatter_b",4,self,0) 
	self.EffectCD = CurTime() + 0.1
	end
	end
end

function ENT:RemoveIfNoOwner()
	if !IsValid(self:GetOwner()) and self.Armed == true then
	
	self:Remove()
	
	end
end
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end
function ENT:DetectEnemyCode()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	if CurTime() > self.DetectCD and self.Armed == true then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetUp()*-15,60)) do 
	
	if  Owner:Disposition(v) == D_HT and self:IsViable(v) then 

	self:DetectPlayer(v)
	self:DetectNPC(v)
	
	
	end
	
	
	
	end
	end
	end
end

function ENT:DetectPlayer(v)
	if v:IsPlayer() and GetConVarNumber("ai_ignoreplayers") == 0 then
	self.DetectCD = CurTime() + 0.5
	self:TriggerCode(v)

	end 
end

function ENT:DetectNPC(v)
	if v:IsNPC() || v:IsNextBot() then
	self.DetectCD = CurTime() + 0.5
	self:TriggerCode(v)

	end
end

function ENT:TriggerCode(v)
	if self.Triggered == false then
	v:EmitSound("dbd/nightmare/snarestinger.mp3",100,100)
	v:EmitSound("dbdsnare_scream"..math.random(1,5))
	self.Triggered = true
	self:SetBodygroup(1,1)
	self:ResetSequence( 1 )
	self:SetSequence(1)
	self:SetModelScale(0.5,10)
	self:PlayerPenalty(v)
	self:NPCPenalty(v)
	self:NextBotPenaly(v)
	self:AlertOwnerCode()
	


	timer.Simple(self.SlowTime,function() if IsValid(self) then self:Remove() end end)
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.TriggerDamage)
	dmg:SetAttacker(self:GetOwner())
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	local dmg2 = DamageInfo()

	dmg2:SetDamage(self.DreamDamage)
	dmg2:SetAttacker(self:GetOwner())
	dmg2:SetDamageType(DMG_SLASH)
	dmg2:SetInflictor(self)

	if v:GetNWBool('DBDDreamWorld') == true then
	v:TakeDamageInfo(dmg2)
	end
	
	if self.Owner.UseDreamWorld == true then
	v:EnterDreamWorld(self.DreamDuration)
	
	end
	end
end

function ENT:AlertOwnerCode()

	if IsValid(self.Owner) and !self.Owner:GetEnemy() then
		
	self.Owner:SpotEntity(v)
	end

end

function ENT:PlayerPenalty(v) ---------- Slow Player Down for a short period, only one penalty at a time.
	
	if v:IsPlayer() then
	if v:GetNWInt( 'DBDPenalized' ) != 1 then 
	v:SetRunSpeed(v:GetRunSpeed()*0.25)
	v:SetWalkSpeed(v:GetWalkSpeed()*0.25)
	v:SetNWInt( 'DBDPenalized',1) 
------------
	function v:RemoveDreamSnarePenalty(dur) 
	timer.Simple(dur,function() if IsValid(self) then 
	v:SetRunSpeed(400)	
	v:SetWalkSpeed(200)
	v:SetNWInt( 'DBDPenalized',0)  end end)
	end
------------
	
	elseif v:GetNWInt( 'DBDPenalized' ) == 1 then 
	v:SetRunSpeed(400)	
	v:SetWalkSpeed(200)
	v:SetNWInt( 'DBDPenalized',0)
	
	v:SetRunSpeed(v:GetRunSpeed()*0.25)
	v:SetWalkSpeed(v:GetWalkSpeed()*0.25)
	v:SetNWInt( 'DBDPenalized',1) 
	end
	
	local duration = self.SlowTime
	if v:GetNWBool('DBDDreamWorld') != true then
	v:RemoveDreamSnarePenalty(self.SlowTime)
	else
	v:RemoveDreamSnarePenalty(self.SlowTimeDream)
	end
	

	end
end

function ENT:NPCPenalty(v)
	if v:IsNPC() then 
	v:StopMoving()
	end
end

function ENT:NextBotPenaly(v) -------------- similar to players penalty
	if v:IsNextBot() then 
	if v:GetNWInt( 'DBDPenalized' ) != 1 then 
	v:SetNWInt( 'DBDPenalized',1)
	v:SetNWInt( "DefaultSpeed", v:GetDesiredSpeed())
	v:SetAcceleration(v:GetAcceleration()*0.1)
	v:SetDesiredSpeed(v:GetDesiredSpeed()*0.1)
	function v:RemoveDreamSnarePenaltyNextBot(duration)
	timer.Simple(duration,function() if IsValid(self) then 
	v:SetAcceleration(v:GetAcceleration()*10)
	v:SetDesiredSpeed(v:GetDesiredSpeed()*10)
	v:SetNWInt( 'DBDPenalized',0)  end end)
	end

	if v:GetNWBool('DBDDreamWorld') != true then
	v:RemoveDreamSnarePenaltyNextBot(self.SlowTime)
	else
	v:RemoveDreamSnarePenaltyNextBot(self.SlowTimeDream)
	end

	end end
end