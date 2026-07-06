AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.InstaKill = false

ENT.HatchetDamage = 50
ENT.DamageCD = 0


ENT.MoveSound = nil 
ENT.HitStinger = nil



function ENT:Initialize()
			
	self:SetModel("models/dbd/wepmodels/huntress_hatchet1.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetGravity(0.1)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
	
    end
	
	util.SpriteTrail( self, 0, Color( 255, 255, 255 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	
	self.MoveSound = CreateSound(self,"dbd/huntress/throwloop.wav")
	self.MoveSound:SetSoundLevel(90)
	self.MoveSound:PlayEx(0.9,math.random(90,110))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectEnemyHit()
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*5,22)) do
	if v:IsNPC() || v:IsNextBot() || v:IsPlayer() then
	self:DoDamageCode(v)
	self:DoDamageCodeOwner(v)
	self:Remove()
	end
end 
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:DetectEnemyHit()

	self:NextThink(CurTime())
	return true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	if self:IsViable(ent) then
	self:DoDamageCode(ent)
	self:DoDamageCodeOwner(ent)
	end
	if !self:IsViable(ent) then self:CollideSound(data) end
	self:Remove()
end
---------------------------------------------------------------------------------------------------------------------------------------------
-- Surface prop -> sound group
local SurfaceImpactSounds = {
    [30] = "projrock",
    [47] = "projrock",
    [35] = "projrock",
    [28] = "projglass",
    [12] = "projdirt",
    [19] = "projwood",
    [3]  = "projmetal"
}

local DEFAULT_IMPACT_SOUND = "projrock"

function ENT:CollideSound(data)
    local surfaceProp = data and data.TheirSurfaceProps
    local soundGroup = SurfaceImpactSounds[surfaceProp] or DEFAULT_IMPACT_SOUND

    self:EmitSound(
        ("dbd/huntress/%s%d.mp3"):format(soundGroup, math.random(1, 3)),
        80,
        100
    )
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCode(ent)
	if CurTime() > self.DamageCD and !IsValid(self:GetOwner()) then
	
	local enttbl =
	{npc_drg_dbdhuntress = true,
	npc_drg_dbdhuntressteam = true}

	
	if !enttbl[ent:GetClass()] and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/huntress/impact"..math.random(1,3)..".mp3",80,100)
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.HatchetDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	ent:TakeDamageInfo(dmg)
	
	
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) then
	
	local Owner = self:GetOwner()

	
	if Owner:Disposition(ent) == D_HT and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/huntress/impact"..math.random(1,3)..".mp3",80,math.random(90,110))	
	
	if Owner:IsPossessed() then
		Owner:PlayHitStinger(Owner:GetPossessor())
	end

	if self.InstaKill == true then
	local dmg = DamageInfo()

	dmg:SetDamage(ent:GetMaxHealth())
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	else
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.HatchetDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	end
	end
	
	
	end
end

function ENT:OnRemove()
	if self.MoveSound then
	self.MoveSound:Stop()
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