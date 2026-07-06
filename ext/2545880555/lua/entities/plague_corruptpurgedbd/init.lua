AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.VomitD = 1
ENT.CorruptD = 15
ENT.EffectCD = 0

function ENT:Initialize()
	self:EmitSound( "dbd/plague/splash"..math.random(1,4)..".mp3", 70 , math.random(75,125))
	ParticleEffectAttach( "plague_corrupt_single",1, self, 0 )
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

function ENT:PhysicsCollide( data, phys )
	local entity = data.HitEntity
	local Owner = self:GetOwner()
	util.Decal("Blood", data.HitPos +data.HitNormal, data.HitPos -data.HitNormal)
	self:EmitSound( "dbd/plague/vomitsplash1.wav", 80 , math.random(75,125))
	self:Remove()

	if IsValid(Owner) then 
	if Owner:Disposition(entity) == D_HT 
	then self:EmitSound( "dbd/plague/impact"..math.random(1,3)..".mp3", 70 , math.random(75,125)) entity:TakeDamage(self.CorruptD,Owner,Owner) 
end end
end

function ENT:Think()
	if CurTime() > self.EffectCD then ParticleEffectAttach( "plague_corrupt_single",1, self, 0 ) self.EffectCD = CurTime() + 0.01 end
end
 