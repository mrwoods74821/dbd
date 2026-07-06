AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.VomitD = 1
ENT.CorruptD = 15
ENT.EffectCD = 0

function ENT:Initialize()
	self:EmitSound( "dbd/plague/splash"..math.random(1,4)..".mp3", 70 , math.random(75,125))
	ParticleEffectAttach( "plague_vomit_single", 4, self, 1 )
	local Owner = self:GetOwner()
	self:SetModel( "models/dbd/plague_vomitball.mdl" )
	
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetGravity(0.1)
    local phys = self:GetPhysicsObject()
	phys:Wake()
	phys:SetMass(1)
	self:SetSolid( SOLID_VPHYSICS )
	self:SetMoveType(MOVETYPE_VPHYSICS )
	self:SetCollisionGroup(COLLISION_GROUP_PROJECTILE)
	self:SetRenderMode( RENDERMODE_TRANSCOLOR )
	self:SetColor(Color(255,255,255,0))
	self:DrawShadow(false)
end

function ENT:IsViable(ent) 
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNPC() then
	return true
	else return false
	end

end


function ENT:PhysicsCollide( data, phys )
	local PlagueVomit = { "PlagueVomit1", "PlagueVomit2", "PlagueVomit3" }
	local entity = data.HitEntity
	local Owner = self:GetOwner()
	util.Decal(table.Random( PlagueVomit ), data.HitPos +data.HitNormal, data.HitPos -data.HitNormal)
	self:EmitSound( "dbd/plague/splash"..math.random(1,4)..".mp3", 80 , math.random(75,125))
	self:Remove()
	if IsValid(Owner) then
	if Owner:Disposition(entity) == D_HT then
	entity:TakeDamage(self.VomitD,Owner,Owner) 
	entity:SetMaxHealth(entity:GetMaxHealth() - self.VomitD)
end end
end

function ENT:Think()
	
	if CurTime() > self.EffectCD then ParticleEffectAttach( "plague_vomit_single", 4, self, 1 ) self.EffectCD = CurTime() + 0.35 end
end
 