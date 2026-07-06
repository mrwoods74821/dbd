AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.Damage = 50
ENT.DamageCD = 0
ENT.RadiusMulti = 1
ENT.FallOffC = 0
ENT.VelFallOff = 20
ENT.MoveSound = nil
ENT.Owner = nil

ENT.MaxCharges = 1000
ENT.DrainRate = 3

ENT.DownTraceAdd = 0

ENT.UVXSCD = 0
ENT.InfectSound = nil
ENT.DamageSound = nil

function ENT:Initialize()
	self.DamageCD = CurTime() + 0.025
	self:SetModel("models/hunter/misc/sphere025x025.mdl")
	self:PhysicsInitSphere(5)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetGravity(25)
	self:SetCollisionGroup(1)
	self:SetNoDraw(true)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
    end
	
	util.SpriteTrail( self, 0, Color( 255,192,203 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	ParticleEffectAttach("unknown_goop",4, self,0 )
	local ang = self:GetAngles()

	debugoverlay.Line( self:GetPos() + Vector(0,0,0),self:GetPos() + Vector(0,0,-15),5,Color( 255, 255, 255 ),true)

	self:DetectCollision()

	 local phys = self:GetPhysicsObject()
	 local falloff = self.VelFallOff
	 local multi = self.VelFallOff

	if !game.SinglePlayer() then
		multi = self.VelFallOff*7
	end

	self.VelFallOff = math.min(800,self.VelFallOff + multi)
    if IsValid(phys) and CurTime() > self.FallOffC then
		self.FallOffC = CurTime() + 0.05
		local vel = phys:GetVelocity()
		phys:SetVelocity(vel + Vector(0,0,-falloff))
	end
	
	self:NextThink(CurTime())
	return true
	
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectCollision()
	if CurTime() > self.DamageCD then
	local tr = util.TraceLine( {
		start = self:GetPos() + Vector(0,0,0),
		endpos = self:GetPos() + Vector(0,0,-25), 
		filter = self
	} )

	if tr.Hit then
	self:DoImpact()
	end

end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoImpact()
	ParticleEffect( "unknown_impact",self:GetPos(),Angle(0,0,0) )
	self:EmitSound("dbd/unknown/power/charge_expand_"..math.random(1,5)..".mp3",90,math.random(98,102))
	self:DetectEnemies()
	self:Remove()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectEnemies()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()

	for k,v in pairs(ents.FindInSphere(self:GetPos(),170*self.RadiusMulti)) do
		if Owner:Disposition(v) == D_HT then
			self:AfflictUVX(v)
		end
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AfflictUVX(ent)
	local enttbl = {}

	if IsValid(self:GetOwner()) then 
	local Owner = self:GetOwner()
	if Owner:GetClass() == "npc_drg_dbdunknown" and Owner:IsPossessed() then
	table.insert(enttbl,Owner:GetPossessor())
	
	end
	end


	if ent:GetNW2Bool('DBDPlayer_Weakened',false) == true then
	local dmg = DamageInfo() 
	dmg:SetDamage( self.Damage )
	dmg:SetAttacker( self:GetOwner() )
	dmg:SetInflictor( self:GetOwner() )
	dmg:SetDamageType( DMG_DISSOLVE )
	ent:TakeDamageInfo( dmg )
	table.insert(enttbl,ent)
	self:PlayDamageSound(enttbl)
	end

	if ent:IsPlayer() then
	ent:ApplyUVX(self:GetOwner(),self.MaxCharges,self.DrainRate)
	self:CreateEffectModel(ent)
	table.insert(enttbl,ent)
	self:PlayInfectSound(enttbl)
	end

	if (ent:IsNPC() || ent:IsNextBot()) and ent:GetClass() != "dbd_pallet" then
   		ent:SetNW2Int('DBDPlayer_UVXCharges',0)
    	ent:SetNW2Bool('DBDPlayer_Weakened',true)
    	ent:SetNW2Int('DBDPlayer_MaxUVXCharges',self.MaxCharges)
    	ent:SetNW2Int('DBDPlayer_UVXDrainRate',self.DrainRate)
		
		self:CreateEffectModel(ent)

		if ent.IsDrGNextbot == true and ent:IsPossessed() then
		table.insert(enttbl,ent:GetPossessor())
		end
		self:PlayInfectSound(enttbl)

	end
end
function ENT:CreateEffectModel(ent)
		if !IsValid(ent:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
		local mdl = ents.Create("prop_dynamic") 
		mdl:SetModel("models/dbd/wepmodels/unknown_weakeffect.mdl")
		mdl:SetPos(ent:GetPos())
		mdl:SetParent(ent)
		mdl:Spawn()

		ent:SetNW2Entity('DBDEnt_WeakenedMdl',mdl)
		end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PlayInfectSound(enttbl)
	if CurTime() > self.UVXSCD then

	if IsValid(self:GetOwner()) then
	self:GetOwner():PlayHuskTimerStinger()
	end

	local filter = RecipientFilter()

	for k,v in pairs(enttbl) do
	filter:AddPlayer(v)
	end

	self.UVXSCD = CurTime() + 1
	self.InfectSound = CreateSound( self, "dbd/unknown/power/projectile_infect.mp3",filter )
	self.InfectSound:SetSoundLevel(0)
	self.InfectSound:PlayEx(1,100)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PlayDamageSound(enttbl)
	if CurTime() > self.UVXSCD then
		
	if IsValid(self:GetOwner()) then
	self:GetOwner():PlayHuskTimerStinger()
	end

	local filter = RecipientFilter()

	for k,v in pairs(enttbl) do
	filter:AddPlayer(v)
	end

	self.UVXSCD = CurTime() + 1
	self.DamageSound = CreateSound( self, "dbd/unknown/power/projectile_damage.mp3",filter )
	self.DamageSound:SetSoundLevel(0)
	self.DamageSound:PlayEx(1,100)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity

	 local phys = self:GetPhysicsObject()

	 if phys:IsValid() then
		phys:SetVelocity(phys:GetVelocity()*1.25)
	end

	self:EmitSound("dbd/unknown/power/projectile_bounce_"..math.random(1,5)..".mp3",80,math.random(98,102))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end