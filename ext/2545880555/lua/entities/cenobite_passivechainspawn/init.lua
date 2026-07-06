AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.AutomaticFrameAdvance = true 
ENT.ChainSpawned = false
ENT.EffectCD = 0
ENT.AttackCD = 0
ENT.Cen = nil

ENT.PDamageCDAdd = 2
ENT.PassiveDamage = 1
ENT.ChainDamage = 2
ENT.MaxCharges = 100
ENT.SummonAmnt = 3
ENT.PullForce = 250
ENT.Target = nil

function ENT:Initialize()
	self.AttackCD = CurTime() + 0.5
	self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self:SetNoDraw(true)
	if IsValid(self:GetNWEntity('ChainTarget',nil)) then
	self.Target = self:GetNWEntity('ChainTarget',nil)
	end
	self:SetSolid( SOLID_NONE )
	self:SetCollisionGroup(1)
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType(MOVETYPE_NONE)
	self:EmitSound("cenobite_gatewayopen")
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
function ENT:Think()
	self:DoEffects()
	self:ShootChain()
end

function ENT:ShootChain()
	if self.ChainSpawned == false and CurTime() > self.AttackCD then
	self.ChainSpawned = true
	local chain = ents.Create("cenobite_chainprojectilepassive")
	chain:SetOwner(self)
	chain:SetPos(self:GetPos())
	chain.Cen = self.Cen
	chain.Charges = 0
	chain.PDamageCDAdd = self.PDamageCDAdd
	chain.PassiveDamage = self.PassiveDamage
	chain.ChainDamage = self.ChainDamage
	chain.MaxCharges = self.MaxCharges
	chain:Spawn()
	chain:Activate()
	constraint.NoCollide(self,chain,0,0)
	constraint.NoCollide(chain,self,0,0)
	local phys = chain:GetPhysicsObject()
	
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoEffects()
	if CurTime() > self.EffectCD then
	self.EffectCD = CurTime() + 0.15
	ParticleEffectAttach("cenobite_chainportal",4,self,0)
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 