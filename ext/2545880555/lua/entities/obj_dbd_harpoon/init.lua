AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.Impacted = false
ENT.CurrentPullTarget = nil


ENT.HarpoonDamage = 15
ENT.DamageCD = 0
ENT.ChainBlock = nil
ENT.ReelCD = 0

ENT.VictimDefaultSpeed = 0

ENT.ReelSound = nil


function ENT:Initialize()
	self:SetModel("models/dbd/slinger_harpoon.mdl")
	self:PhysicsInitSphere(5)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetGravity(0.1)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(false)
	  phys:SetMass(1)
	  self:SetGravity(0)
    end
	
	self.ReelSound = CreateSound(self, "dbd/deathslinger/loopreel.wav")
	self.ReelSound:SetSoundLevel(80)
	timer.Simple(1.25,function() if IsValid(self) and self.Impacted == false then self:Remove() end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity

	
	if !IsViable(ent) then self:CollideSound(data) end
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Touch(ent)
	self:DoDamageCodeOwner(ent)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	if !IsValid(self:GetOwner()) then self:Remove() end
	
	self:ReelVictim()
	self:ReelVictimPossessor()
	if IsValid(self:GetOwner()) and self.Impacted == false then self:GetOwner().MeleeCD = CurTime() + 0.5 end
	
	
	if IsValid(self.CurrentPullTarget) and IsValid(self:GetOwner()) then
	self:PenalizePlayer(self.CurrentPullTarget,self:GetOwner())
	self:PenalizeNextbot(self.CurrentPullTarget,self:GetOwner())
	self:PenalizeNPC(self.CurrentPullTarget,self:GetOwner())
	end
	
	self:DetectChainCollision()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectChainCollision() 
	local Owner = self:GetOwner()
		if Owner.Reeling == true then
		local Target = self.CurrentPullTarget
		local pos = Owner:GetPos() + Owner:GetUp()*15
		local posend = Target:GetPos() + Target:GetUp()*15
		local tracedata = {}
		tracedata.start = pos
		tracedata.endpos = posend
		tracedata.filter = self.Owner
		local trace = util.TraceLine(tracedata)
		if trace.HitWorld then
		Owner.ChainCharges = math.min( Owner.MaxChainCharges, Owner.ChainCharges + Owner.ChainDrainRate)
		end
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CollideSound(data)

	if data.TheirSurfaceProps == 30 || data.TheirSurfaceProps == 47 || data.TheirSurfaceProps == 47 || data.TheirSurfaceProps == 35 then self:EmitSound("dbd/deathslinger/projrock"..math.random(1,3)..".mp3",70,100) self:Remove() end
	if data.TheirSurfaceProps == 28 then self:EmitSound("dbd/deathslinger/projglass"..math.random(1,3)..".mp3",70,100) self:Remove() end
	if data.TheirSurfaceProps == 12 then self:EmitSound("dbd/deathslinger/projdirt"..math.random(1,3)..".mp3",70,100) self:Remove() end
	if data.TheirSurfaceProps == 19 then self:EmitSound("dbd/deathslinger/projwood"..math.random(1,3)..".mp3",70,100) self:Remove() end
	if data.TheirSurfaceProps == 3 then self:EmitSound("dbd/deathslinger/projmetal"..math.random(1,3)..".mp3",70,100) self:Remove() end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) and self.Impacted == false then
	
	local Owner = self:GetOwner()

	
	if Owner:Disposition(ent) == D_HT and IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	
	

	
	local dmg = DamageInfo()

	dmg:SetDamage(self.HarpoonDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	self.ReelCD = CurTime() + 0.33
	self:DoReelCode(ent,Owner)
	
	self:EmitSound("dbd/deathslinger/impact"..math.random(1,3)..".wav",80,math.random(90,110))	
	end
	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoReelCode(ent,owner)
	
	self.Impacted = true
	self:SetParent(ent)
	self:SetCollisionGroup(1)
	self:SetAngles(ent:GetForward():Angle())
	self:SetPos(ent:OBBCenter() + ent:GetForward()*-15)
	self.CurrentPullTarget = ent
	owner:StartReel()
	self.ReelSound:PlayEx(0.5,100)
	

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ReelVictim()
	if IsValid(self.CurrentPullTarget) and IsValid(self:GetOwner()) and CurTime() > self.ReelCD and GetConVarNumber("ai_disabled") == 0 and !self:GetOwner():IsPossessed() then
	local Owner = self:GetOwner()
	local ent = self.CurrentPullTarget
	
	self.ReelSound:ChangePitch(95 + Owner.ChainCharges*0.4)
	Owner.ChainCharges = math.min( Owner.MaxChainCharges, Owner.ChainCharges + Owner.ChainDrainRate)
	ent:SetVelocity(Owner:GetForward()*-Owner.PullForce)
	ent:DropToFloor()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ReelVictimPossessor()
	if IsValid(self.CurrentPullTarget) and IsValid(self:GetOwner()) and CurTime() > self.ReelCD and GetConVarNumber("ai_disabled") == 0 and self:GetOwner():IsPossessed() then
	local Owner = self:GetOwner()
	local ent = self.CurrentPullTarget
	local ply = Owner:GetPossessor()
	local dist = Owner:GetPos():Distance(ent:GetPos())
	local disttotal = dist*0.5
	local pullforce = Owner.PullForce + disttotal
	if ply:KeyDown(IN_ATTACK2) then
	
	ply:PrintMessage(4,Owner.ChainCharges.." / "..Owner.MaxChainCharges)
	self.ReelSound:ChangePitch(95 + Owner.ChainCharges*0.4)
	Owner.ChainCharges = math.min( Owner.MaxChainCharges, Owner.ChainCharges + Owner.ChainDrainRate)
	ent:SetVelocity(Owner:GetForward()*-pullforce)
	ent:DropToFloor()
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PenalizePlayer(ent,owner)
	if IsValid(ent) and ( ent:IsPlayer() || ent.IsLambdaPlayer ) and ent:GetNWInt( 'DBDPenalized' ) != 1 then
	ent:SetNWInt( 'DBDPenalized',1)	
	ent:SetRunSpeed(ent:GetRunSpeed()*owner.PlayerPenalty)
	ent:SetWalkSpeed(ent:GetWalkSpeed()*owner.PlayerPenalty)
	if !ent.IsLambdaPlayer then
	ent:SetJumpPower(50)
	else
		ent:ForceMoveSpeed(0)
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PenalizeNextbot(ent,owner)
	if IsValid(ent) and ent:IsNextBot() and ent:GetNWInt( 'DBDPenalized' ) != 1 and !ent.IsLambdaPlayer then
	self.VictimDefaultSpeed = ent:GetDesiredSpeed()
	ent:SetNWInt( 'DBDPenalized',1)	
	ent:SetDesiredSpeed(ent:GetDesiredSpeed()*owner.NextBotPenalty)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PenalizeNPC(ent,owner)
	if ent:IsNPC() then
	
	ent:SetMoveVelocity(ent:GetMoveVelocity()*0.1)
	
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetPlayer(ent,owner)
	if IsValid(ent) and ( ent:IsPlayer() || ent.IsLambdaPlayer ) then
	timer.Simple(0.4,function() if IsValid(ent) then
	ent:SetNWInt( 'DBDPenalized',0)	
	ent:SetRunSpeed(400)
	ent:SetWalkSpeed(200)

	if !ent.IsLambdaPlayer then
	ent:SetJumpPower(200)
	end
	
	end end)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetNextBot(ent,owner)
	if IsValid(ent) and ent:IsNextBot() and !ent.IsLambdaPlayer  then
	local defaultspeed = self.VictimDefaultSpeed
	timer.Simple(0.25,function() if IsValid(ent) then
	ent:SetDesiredSpeed(defaultspeed)
	end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	if IsValid(self:GetOwner()) and !IsValid(self.CurrentPullTarget) then
	self:GetOwner():CancelAim()
	
	end
	
	if IsValid(self:GetOwner()) and self:GetOwner().Reeling == true then
	self:GetOwner():EndReel()
	
	end

	self:ResetNextBot(self.CurrentPullTarget)
	self:ResetPlayer(self.CurrentPullTarget)
	
	
	if self.ReelSound then self.ReelSound:Stop() end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end