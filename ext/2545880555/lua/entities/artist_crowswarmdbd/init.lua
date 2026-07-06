AddCSLuaFile("shared.lua")
include('shared.lua')

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT
ENT.Armed = false
ENT.Triggered = false
ENT.Owner = nil
ENT.IsDBDItem = true
ENT.DetectCD = 0
ENT.CheckCD = 0
ENT.EffectCD = 0
ENT.NPCRunCD = 0
ENT.NPCAttackCD = 0
ENT.LatchCharges = 0
ENT.LatchMoveDrainCD = 0
ENT.MoveDrainCD = 0
ENT.CrowSoundCD = 0


ENT.LatchMoveDrainAmount = 1
ENT.MoveStruggleAmnt = 0.8
ENT.NPCDrainRate = 1

------------------------------------
function ENT:Initialize()
	self:SetModel( "models/dbd/artist_crowswarm.mdl" )
	self:SetModelScale(0)
	self:SetModelScale(1.25,0.25)
	
	
	
	self:SetSolid( SOLID_NONE )
	self:SetRenderMode(RENDERMODE_TRANSCOLOR)
	self:SetColor(Color(218,218,218,2))
	self:SetMoveType(8)
	self:SetSolidFlags(4)
	self:AddGesture(ACT_IDLE,false)
	
end
------------------------------------
function ENT:Victim()
	return self:GetNWEntity('DBDCrow_Target',nil)
end
------------------------------------
function ENT:Think()
	if IsValid(self:Victim()) then
		local vic = self:Victim()
	
		if vic:GetNWBool('DBDArtist_Swarmed',false) == false then
		self:Remove()
		end
	
		self:DoPenalties(vic)
		self:DoCrowCharges(vic)
	
	else
	
	self:Remove()
	
	end
	
	if CurTime() > self.CrowSoundCD then
	self.CrowSoundCD = CurTime() + 0.33
	self:EmitSound("dbd/artist/swarm"..math.random(1,6)..".mp3",100,100)
	end
	
end
------------------------------------
function ENT:IsViable(ent)
	if ent:IsNextBot() || ent:IsPlayer() then
	return true
	end
end
------------------------------------
function ENT:DoCrowCharges(vic) ------ build up meter while victim is moving.

	------------ NPC --------------
	if vic:IsNPC() and vic:IsMoving() then
	self.MoveDrainCD = CurTime() + 0.1
	self.LatchCharges = math.min(100,self.LatchCharges + self.NPCDrainRate)
	
	end
	
	------------ Player --------------
	if self:IsViable(vic) and vic:GetVelocity() != Vector(0,0,0) then
	self.MoveDrainCD = CurTime() + 0.1
	self.LatchCharges = math.min(100,self.LatchCharges + self.MoveStruggleAmnt)
	vic:SetNWInt('DBDCrowLatchCharges',self.LatchCharges)
	end

	if self.LatchCharges == 100 then
	vic:DBDResetSwarmStatus()
	self:Remove()
	end
	
end
------------------------------------
function ENT:DoPenalties(vic)
	if vic:IsNPC() then
		if CurTime() > self.NPCRunCD then
		self.NPCRunCD = CurTime() + 3
		vic:SetSchedule(SCHED_RUN_RANDOM)
		end
	
		if CurTime() > self.NPCAttackCD then
		self.NPCAttackCD = CurTime() + 6
		self.NPCRunCD = CurTime() + 3
		vic:SetSchedule(SCHED_RANGE_ATTACK1)
		end

	end
end
------------------------------------
function ENT:OnRemove()
	if IsValid(self:Victim()) then
	self:Victim():DBDResetSwarmStatus()
	end
end