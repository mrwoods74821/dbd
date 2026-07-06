AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.Cen = nil
ENT.Impacted = false
ENT.Possessed = false
ENT.Possessor = nil
ENT.HarpoonDamage = 10
ENT.DamageCD = 0
ENT.VelCD = 0
ENT.ReelCD = 0
ENT.DirCD = 0
ENT.VictimDefaultSpeed = 0
ENT.MaxCharges = 100
ENT.SummonAmnt = 3


function ENT:Initialize()
	self:SetModel("models/dbd/wepmodels/pinhead_chainprojectile.mdl")
	self:PhysicsInit(SOLID_OBB)
    self:SetSolid(SOLID_OBB)
	self:RemoveChainCollides()
	self:EmitSound("cenobite_main_chainstrike")
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(false)
	  phys:SetMass(1)
    end

	timer.Simple(0.01,function() if IsValid(self) then 
	self:ChainCode()
	end end)

end
------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpPossession(ply)
	self.Possessor = ply
	self.Possessed = true

	
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then	
	local eyeangles = ply:LocalEyeAngles()
	phys:SetAngles(eyeangles)
	self:SetAngles(eyeangles)
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:RemoveChainCollides() --- make sure chains dont collide with eachother
	for k,v in pairs(ents.FindByClass("cenobite_chainprojectile")) do
	 constraint.NoCollide( self, v, 0, 0 )
	 constraint.NoCollide( v, self, 0, 0 )
	end

	for k,v in pairs(ents.FindByClass("cenobite_chainprojectilepassive")) do
	 constraint.NoCollide( self, v, 0, 0 )
	 constraint.NoCollide( v, self, 0, 0 )
	end
	
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:ChainCode()
local Owner = self:GetOwner()
if IsValid(Owner) then
// Get client's CVars
local addlength	 = 280
local constant		= 0
local damping		= 0
local rdamping		= 0
local material 		= "dbdrope/shared_chain"
local width 		= 1
local stretchonly	= 0

// Get information we're about to use
local Ent1,  Ent2  = self, Owner
local Bone1, Bone2 = Ent1:LookupBone("root"), Ent2:LookupBone("static_prop")
local LPos1, LPos2 = Ent1:GetForward(),	Ent2:GetForward()
 local length = ( LPos1 - LPos2):Length()*10
local constraint, rope = constraint.Elastic( Ent1, Ent2, Bone1, Bone2, LPos1, LPos2, constant, damping, rdamping, material, width, stretchonly )
end end
-------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	if !self:IsViable(ent) then self:CollideSound(data) end
	self:Remove()
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:Touch(ent)
	self:DoDamageCodeOwner(ent)
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	if !IsValid(self:GetOwner()) then self:Remove() end
	self:DoChainMovement()
	self:DetectChainCollision()
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoChainMovement()
	if self.Possessed == false then 
	------------ set angles ------
	if IsValid(self:GetOwner():GetNWEntity('ChainTarget',nil)) then
	local target = self:GetOwner():GetNWEntity('ChainTarget',nil)
	local vec2 = target:GetPos() + target:GetUp()*15
    local angle = (vec2 - self:GetPos()):Angle()
	local phys = self:GetPhysicsObject()
	------ Velocity ------
    phys:DrG_AimAt(target,800)
	phys:AddVelocity(self:GetUp()*120)
	phys:SetAngleVelocity(Vector(0,0,0))
	phys:SetAngles(self:GetVelocity():Angle())
	end
	
	else
	local ply = self.Possessor
	local phys = self:GetPhysicsObject()
	local eyeangles = ply:LocalEyeAngles()
	phys:SetAngleVelocity(Vector(0,0,0))
	phys:SetAngles(eyeangles)
	self:SetAngles(eyeangles)
	phys:SetVelocity(self:GetForward()*750)
	
end
end
------------------------------------------------------------------------------------------------------------------------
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
-------------------------------------------------------------------------------------------------------------------------
function ENT:CollideSound(data)
	local surf = data.TheirSurfaceProps
	if surf == 0 || surf == 74 || surf == 14 || surf == 13 || surf == 30 || surf == 47 || surf == 47 || surf == 35 then self:EmitSound("dbd/shared/projrock"..math.random(1,3)..".mp3",80,100) self:Remove() end
	
	if surf == 28 || surf == 65 then self:EmitSound("dbd/shared/projglass"..math.random(1,3)..".mp3",80,100) self:Remove() end
	
	if surf == 12 || surf == 46 then self:EmitSound("dbd/shared/projdirt"..math.random(1,3)..".mp3",80,100) self:Remove() end
	
	if surf == 19 || surf == 20 then self:EmitSound("dbd/shared/projwood"..math.random(1,3)..".mp3",80,100) self:Remove() end
	if surf == 3 || surf == 2
	
 then self:EmitSound("dbd/shared/projmetal"..math.random(1,3)..".mp3",80,100) self:Remove() end
end
------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) and IsValid(self.Cen) and self.Impacted == false then
	
	local Owner = self:GetOwner()
	local Cen = self.Cen
	if self:IsViable(ent) and Cen:Disposition(ent) == D_HT then
	self.DamageCD = CurTime() + 1
	
	local dmg = DamageInfo()
	
	dmg:SetDamage(self.HarpoonDamage)
	dmg:SetAttacker(Owner:GetOwner())
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner:GetOwner())
	ent:TakeDamageInfo(dmg)
	self.ReelCD = CurTime() + 0.33
	self:SpawnChains(ent)
	self:EmitSound("cenobite_impact"..math.random(1,3))
	
	if Cen.SummonAmnt != 0 then ent:SetNWBool('DBDChained',true) end
	end
	end
end
------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnChains(ent)
	if IsValid(self.Cen) then
	local Cen = self.Cen

	if self.Possessed == true then
	
	local Target = ent
		for count = 1, Cen.SummonAmnt + Cen:GetHuntAdd(), 1 do
		local pos = Target:DrG_RandomPos(25,33)
		local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
		local gate = ents.Create("cenobite_passivechainspawn") 
		gate:SetPos(nav:GetClosestPointOnArea(pos))
		gate:SetNWEntity('ChainTarget',Target)
		gate:SetOwner(self)
		gate.Cen = self.Cen
		gate:Spawn()
	end
	
	else

		for count = 1, Cen.SummonAmnt + Cen:GetHuntAdd(), 1 do
		local Enemy = self:GetOwner():GetNWEntity('ChainTarget',nil) 
		local pos = Enemy:DrG_RandomPos(25,33)
		local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
		local gate = ents.Create("cenobite_passivechainspawn") 
		gate:SetPos(nav:GetClosestPointOnArea(pos))
		gate:SetNWEntity('ChainTarget',Enemy)
		gate:SetOwner(self)
		gate.Cen = self.Cen
		gate.MaxCharges = self.MaxCharges
		gate:Spawn()
		end
	end
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	self:StopSound("cenobite_main_chainstrike")
	if IsValid(self:GetOwner()) then self:GetOwner():Remove() end
end