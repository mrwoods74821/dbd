AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.Cen = nil
ENT.Impacted = false
ENT.VictimEnt = nil
ENT.ChainDamage = 2
ENT.DamageCD = 0
ENT.DestroyCD = 0
ENT.DirCD = 0
ENT.Charges = 0
ENT.MaxCharges = 100
ENT.PDamageCD = 0
ENT.PDamageCDAdd = 2
ENT.PassiveDamage = 1

function ENT:Initialize()
	self.DestroyCD = CurTime() + 0.5
	self:SetModel("models/dbd/wepmodels/pinhead_chainprojectile.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:RemoveChainCollides()
	self:SetGravity(0.1)
	self:EmitSound("cenobite_arm"..math.random(1,5))
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(false)
	  phys:SetMass(1)
	  self:SetGravity(0)
    end

	timer.Simple(0.01,function() if IsValid(self) then 
	self:DoChainMovement()
	self:ChainCode()
	end end)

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
local constraint, rope = constraint.Rope( Ent1, Ent2, Bone1, Bone2, LPos1, LPos2, length, addlength, forcelimit, width, material, rigid )
end end
-------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	if !self:IsViable(ent) then self:Remove() self:CollideSound(data) end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:Touch(ent)
	self:DoDamageCodeOwner(ent)
end 
-------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:SetChainPriority()
	
	if CurTime() > self.DestroyCD and !IsValid(self.VictimEnt) then
	self:Remove()
	end
end

function ENT:IsVictimMoving(vic)
	
	-------- Player/Nextbot -------------------
	if vic:IsPlayer() || vic:IsNextBot() then
	if vic:GetVelocity() != Vector(0,0,0) then
	return true
	end end
	
	-------- NPC -------------------
	if vic:IsNPC() || vic:IsNextBot() then
	self.Charges = math.min(self.MaxCharges, self.Charges + 3)
	return vic:IsMoving()
	end
	
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoValidityChecks(vic) -------- make sure chains dont stick around after users death or removal.
	if vic:IsPlayer() and !vic:Alive() then
	self:Remove()
	end
	
	if !vic:IsPlayer() and !IsValid(vic) then
	self:Remove()
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoNPCMovements(vic) -------- make sure chains dont stick around after users death or removal.
	if vic:IsNPC() then
	self:Remove()
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DragVictim(vic) -------- drag attached victim towards portal.
	local lacher = vic:GetNWEntity('DBDPrimaryChain',nil)
	if IsValid(self:GetOwner()) and IsValid(self.Cen) and lacher == self then
	local cen = self.Cen
	local owner = self:GetOwner()
	local ownerpos = owner:GetPos()
	local vicpos = vic:GetPos()
	owner:SetAngles((ownerpos - vicpos):Angle()) 
	local vec = owner:GetForward()*cen.PullForce
	local vecair = owner:GetForward()*math.min(50,cen.PullForce*0.25)
		if vic:IsOnGround() then 
		vic:SetVelocity(Vector(vec.x,vec.y,0))
		else
		vic:SetVelocity(vecair)
		end
	
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:SetChainPriority() ------ make sure the victim has a chain to destroy
	if IsValid(self.VictimEnt) then
	local vic = self.VictimEnt
	local lacher = vic:GetNWEntity('DBDPrimaryChain',nil)

	------------- Alive/Validity Check ------
	self:DoValidityChecks(vic)
	if !IsValid(lacher) then
	self.Charges = 0
	vic:SetNWEntity('DBDPrimaryChain',self)
	vic:SetNWBool('DBDChained',true)
	end
	
	if IsValid(lacher) then
	
	------ passive damage ---------
	self:DoPassiveDamage(vic)
	self:DragVictim(vic)
		--------- chain break stuff
	self.Charges = math.min(self.MaxCharges, self.Charges + 2)
	if self:IsVictimMoving(vic) then
	
	self.Charges = math.min(self.MaxCharges, self.Charges + 12)
	vic:SetNWBool('DBDChained',true)
	end
	end
	
	----- break if too far
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	if Owner:GetPos():Distance(vic:GetPos()) >= 1250 then
	self:EmitSound("cenobite_chainbreak")
	self:Remove()
	end
	end
	
		
	----- break if full 
	
	if self.Charges == self.MaxCharges and CurTime() > self.DestroyCD then
	self:EmitSound("cenobite_chainbreak"..math.random(1,5))
	for k,v in pairs(ents.FindByClass("cenobite_chainprojectilepassive")) do ----- make sure nearby chains dont instantly break right after this one
		if v.VictimEnt == self.VictimEnt then
		v.Charges = 0
		v.DestroyCD = CurTime() + 0.25
		end
	end
		--------------- reset -------------------
		vic:SetNWEntity('DBDPrimaryChain',nil)
		vic:SetNWBool('DBDChained',false)
		self:Remove()
	end
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoPassiveDamage(vic)
	local lacher = vic:GetNWEntity('DBDPrimaryChain',nil)
	if CurTime() > self.PDamageCD and IsValid(self.Cen) and lacher == self then
	self.PDamageCD = CurTime() + self.PDamageCDAdd
	local dmg = DamageInfo()

	if IsValid(self.Cen) then
	dmg:SetDamage(self.Cen.PassiveChainDmg)
	else
	dmg:SetDamage(self.PassiveDamage)
	end
	
	
	dmg:SetAttacker(self.Cen)
	dmg:SetInflictor(self.Cen)
	dmg:SetDamageType(DMG_SLASH)
	vic:TakeDamageInfo(dmg)

	
	if vic:IsNPC() then
	vic:SetSchedule(SCHED_RUN_RANDOM)
	
	end

	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:DoChainMovement()

	------------ set angles ------
	if IsValid(self:GetOwner():GetNWEntity('ChainTarget',nil)) then
	local target = self:GetOwner():GetNWEntity('ChainTarget',nil)
	local phys = self:GetPhysicsObject()
	------ Velocity ------
    phys:DrG_AimAt(target,900)
	
	phys:AddVelocity(self:GetUp()*125)
	phys:SetAngleVelocity(Vector(0,0,0))
	phys:SetAngles(self:GetVelocity():Angle())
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
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) and IsValid(self.Cen) then
	if self.Cen:Disposition(ent) == D_HT then
	local Owner = self:GetOwner()
	local dmg = DamageInfo()
	if self:IsViable(ent) then
	self.DamageCD = CurTime() + 1
	
	if IsValid(self.Cen) then
	dmg:SetDamage(self.Cen.SmallChainDmg)
	else
	dmg:SetDamage(self.ChainDamage)
	end
	
	
	
	dmg:SetAttacker(self.Cen)
	dmg:SetInflictor(self.Cen)
	dmg:SetDamageType(DMG_SLASH)
	ent:TakeDamageInfo(dmg)
	ent:SetNWBool('DBDChained',true)
	self.VictimEnt = ent
	self:SetSolid(SOLID_NONE)
	self:EmitSound("cenobite_impact"..math.random(1,3))
	local target = self:GetOwner():GetNWEntity('ChainTarget',nil)
	local vec1 = self:GetPos()
	local vec2 = target:GetPos() + target:GetUp()*65
	local phys = self:GetPhysicsObject()
    local angle = (vec2 - self:GetPos()):Angle()
    self:SetAngles(angle)
	self:SetParent(ent)	
	
	end
	end
	end
end
function ENT:ResetRemove(ent)
	if IsValid(ent) then
	
	---------- Player
		if ent:IsPlayer() then
		ent:SetNWBool('DBDChained',false)
		ent:SetRunSpeed(400)
		end
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	self:ResetRemove(self.VictimEnt)
	self:StopSound("cenobite_chainmove")
	if IsValid(self:GetOwner()) then
	self:ResetRemove(self:GetOwner():GetNWEntity('ChainTarget',nil))
	self:GetOwner():Remove() end
end
