AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.AutomaticFrameAdvance = true 
ENT.ChainSpawned = false
ENT.Possessed = false
ENT.Possessor = nil
ENT.EffectCD = 0
ENT.AttackCD = 0
ENT.DecayCD = 0
ENT.MaxTime = 1.5
ENT.MaxTimePos = 2.25
ENT.ChainDmg = 10
ENT.Target = nil

function ENT:Initialize()
	self.AttackCD = CurTime() + 0.5
	self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self:SetCollisionGroup(1)
	self:SetNoDraw(true)
	self:EmitSound("cenobite_gatewayopen")
	if IsValid(self:GetNWEntity('ChainTarget',nil)) then
	self.Target = self:GetNWEntity('ChainTarget',nil)
	end
	self:SetSolid( SOLID_NONE )
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType(MOVETYPE_NONE)
	
	timer.Simple(0.01,function() 
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
    end
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*15,self:GetUp()*math.random(70,100),self)
	self:SetPos(trace.HitPos + self:GetUp()*-15)
	end)
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpPossession(ply)
	self.Possessor = ply
	self.Possessed = true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:DoEffects()
	self:ShootChain()
	
	if self.ChainSpawned == true and CurTime() > self.DecayCD then
	self:Remove()
	end
	
	---- possession ---------
	if self.Possessed == true and IsValid(self.Possessor) then
	local ply = self.Possessor
		if ply:KeyDown(IN_ATTACK) and CurTime() > self.AttackCD then
		self:ShootChainPos(ply)
		
			if IsValid(self:GetOwner()) then
			self:GetOwner().DisplayCD = CurTime() + 5
			end
	
		end
	end	
end

function ENT:ShootChain()
	if self.Possessed == false and self.ChainSpawned == false and CurTime() > self.AttackCD and IsValid(self:GetOwner()) then
	self.DecayCD = CurTime() + self.MaxTime
	self.ChainSpawned = true
	local chain = ents.Create("cenobite_chainprojectile")
	chain:SetOwner(self)
	chain:SetPos(self:GetPos())
	chain.Cen = self:GetOwner()
	chain.HarpoonDamage = self.ChainDmg
	chain:Spawn()
	chain:Activate()
	constraint.NoCollide(self,chain,0,0)
	constraint.NoCollide(chain,self,0,0)
	local phys = chain:GetPhysicsObject()
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ShootChainPos(ply)
	if self.ChainSpawned == false and CurTime() > self.AttackCD and IsValid(self:GetOwner()) then
	self.DecayCD = CurTime() + self.MaxTimePos
	self.ChainSpawned = true
	local chain = ents.Create("cenobite_chainprojectile")
	chain:SetOwner(self)
	chain:SetPos(self:GetPos())
	chain.Cen = self:GetOwner()
	chain:SetUpPossession(ply)
	chain:Spawn()
	chain.Cen:SetNWEntity('DBDCen_GatePos',chain)
	chain:Activate()
	constraint.NoCollide(self,chain,0,0)
	constraint.NoCollide(chain,self,0,0)
	local phys = chain:GetPhysicsObject()
	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoEffects()
	if CurTime() > self.EffectCD then
	self.EffectCD = CurTime() + 0.1
	ParticleEffectAttach("cenobite_chainportal",4,self,0)
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()

	if IsValid(self:GetOwner()) then
	self:GetOwner():RecoverGateway()
	
	end

end
 