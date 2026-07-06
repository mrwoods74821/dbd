AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.InWound = false
ENT.Latched = false
ENT.ThrownOff = false
ENT.CanRespawn = true
ENT.Factions = {"FACTION_DBDTWINS"}
ENT.AttachVictim = nil
ENT.PrintName = "Victor"
ENT.IdleSoundCD = 0
ENT.IdleSet = 1
ENT.RemoveCD = 0

ENT.PlayerWeps = {}
ENT.OldRunSpeed = 400
ENT.OldWalkSpeed = 200
ENT.OldDuckSpeed = 0.1
ENT.OldJumpPower = 200

ENT.NPCRunCD = 0
ENT.NPCVJHadMelee = false
ENT.NPCVJHadRanged = false
ENT.NPCVJHadWeapons = false

ENT.AlertCD = 0
ENT.DamageCD = 0
ENT.DamageAmount = 3
ENT.MoveStruggleAmnt = 0.25

ENT.LatchCharges = 0
ENT.LatchMoveDrainCD = 0
ENT.LatchMoveDrainAmount = 1

ENT.NPCDrainRate = 1

------------ sounds -------------
ENT.DormantSoundTbl = {}
ENT.LatchedSoundTbl = {}

ENT.DormantSoundCD = 0
ENT.DormantSound = nil


ENT.LatchedSoundCD = 0
ENT.LatchedSound = nil

----------------------------------

function ENT:Initialize()
	self.DormantSoundCD = CurTime() + math.random(3,5)
	self:SetModel( "models/dbd/twins_victor.mdl" ) 
	self:SetCollisionBounds(self:GetModelBounds())
	
	
	self:CreateDormantSoundTbl()
	self:CreateLatchedSoundTbl()
end
--------------------------------------------------------------------
function ENT:CreateDormantSoundTbl()
	self.DormantSoundTbl = {}
	for count = 1, 13, 1 do
	table.insert(self.DormantSoundTbl, "dbd/twins/victor/dormant"..count..".mp3")
	end
	self:FYShuffle(self.DormantSoundTbl)
	
end
--------------------------------------------------------------------
function ENT:CreateLatchedSoundTbl()
	self.LatchedSoundTbl = {}
	for count = 1, 21, 1 do
	table.insert(self.LatchedSoundTbl, "dbd/twins/victor/attached"..count..".mp3")
	end
	self:FYShuffle(self.LatchedSoundTbl)
end
------------------------------------------------ 
math.randomseed(os.time())
function ENT:FYShuffle( tInput ) ------ taken from hjpotter92's reply on stackoverflow
    local tReturn = {}
    for i = #tInput, 1, -1 do
        local j = math.random(i)
        tInput[i], tInput[j] = tInput[j], tInput[i]
        table.insert(tReturn, tInput[i])
    end

    return tReturn

end 
------------------------------------------------
function ENT:OnTakeDamage(dmg)
	self:TakePhysicsDamage(dmg)
	local attacker = dmg:GetAttacker()
	if(self:Health() <= 0) then return end
 
	self:SetHealth(math.max(0,self:Health() - dmg:GetDamage()))
 
	if(self:Health() <= 0) then
		self:DoDeath(attacker)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MakeInactive()
	self:SetSequence("IdleWound")
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MakeInactiveResp()
	self:SetSequence("Respawn")
	timer.Simple(1,function() if IsValid(self) then self:SetSequence("IdleWound") end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()

	if IsValid(self:GetOwner()) then 
	local Owner = self:GetOwner()
	Owner.DisplayCD = CurTime() + 0.5
	end


	if self.InWound == true then
	self:DoDormantBreath()
	
	end

	if self.InWound == false then
	self:DoRelationships()
	self:ConstantPlayerEffects()
	self:ConstantNPCEffects()
	self:DamageVictims()
	self:CheckVictim()
	self:DrainCharges()
	self:AlertOwner()
	end
	
	if self.Latched == true then
	self:DoLatchedSound()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AlertOwner()
	if IsValid(self:GetOwner()) and IsValid(self.AttachVictim) and CurTime() > self.AlertCD then
	self.AlertCD = CurTime() + math.random(3,6)
	self:GetOwner():SpotEntity(self.AttachVictim)
	end
end
------------------------------------------------    
function ENT:DoDormantBreath()
	if CurTime() > self.DormantSoundCD then
	
	------------ handle table ------------------
	local count = table.Count(self.DormantSoundTbl)
	if count == 0 then
	self:CreateDormantSoundTbl()
	end
	
	local picked = table.maxn(self.DormantSoundTbl)
	local sound = self.DormantSoundTbl[picked]
	table.remove( self.DormantSoundTbl )
	
	------------- play sound --------------------
	self.DormantSoundCD = CurTime() + math.random(3,5)
	self.DormantSound = CreateSound( self, sound )
	self.DormantSound:SetSoundLevel(80) 
	self.DormantSound:PlayEx(0.25,100)

	end
end
------------------------------------------------    
function ENT:DoLatchedSound()
	if CurTime() > self.LatchedSoundCD then
	
	------------ handle table ------------------
	local count = table.Count(self.LatchedSoundTbl)
	if count == 0 then
	self:CreateLatchedSoundTbl()
	end
	
	local picked = table.maxn(self.LatchedSoundTbl)
	local sound = self.LatchedSoundTbl[picked]
	table.remove( self.LatchedSoundTbl )
	
	------------- play sound --------------------
	self.LatchedSoundCD = CurTime() + 1.33
	self.LatchedSound = CreateSound( self, sound )
	self.LatchedSound:SetSoundLevel(85) 
	self.LatchedSound:PlayEx(0.33,100)
 
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DrainCharges()
	local vic = self.AttachVictim
	if IsValid(self.AttachVictim) and CurTime() > self.LatchMoveDrainCD then 
   
	
	if self.LatchCharges == 100 then 
	self:ThrowOff()
	end

	
	------------ NPC --------------
	if vic:IsNPC() and vic:IsMoving() then
	self.LatchMoveDrainCD = CurTime() + 0.1
	self.LatchCharges = math.min(100,self.LatchCharges + self.NPCDrainRate)
	
	end
	
	------------ Player --------------
	if vic:IsPlayer() and vic:GetVelocity() != Vector(0,0,0) then
	self.LatchMoveDrainCD = CurTime() + 0.1
	vic:SetNWInt('VictorLatchCharges',vic:GetNWInt('VictorLatchCharges',0) + self.MoveStruggleAmnt)
	self.LatchCharges = math.min(100,vic:GetNWInt('VictorLatchCharges',0))
	end
	
	end
	

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ThrowOff()
	local sound = CreateSound(self,"dbd/twins/victor/death"..math.random(1,5)..".mp3")
	sound:SetSoundLevel(100)
	sound:PlayEx(0.33,100)

	self.ThrownOff = true
	self.CanRespawn = true
	local dmg = DamageInfo()
	dmg:SetDamageForce(self:GetUp()*-25)
	local ragdoll = self:DrG_CreateRagdoll(dmg)
	ragdoll:SetCollisionGroup(1)
	timer.Simple(math.random(5,8),function() if IsValid(ragdoll) then ragdoll:Remove() end end)
	self:Remove()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckVictim()
	local ent = self.AttachVictim
	if !IsValid(ent) then
	self.CanRespawn = false
	self:RecreateVictor()
	self:Remove()
	end
	
	if IsValid(ent) and ent:IsPlayer() and !ent:Alive() then
	self.CanRespawn = false
	self:RecreateVictor()
	self:Remove()
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DamageVictims()
	if IsValid(self.AttachVictim) and CurTime() > self.DamageCD then
	local ent = self.AttachVictim
	local dmg = DamageInfo()
	self.DamageCD = CurTime() + 1.5
	dmg:SetDamage(self.DamageAmount)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetAttacker(self)
	dmg:SetInflictor(self)
	
	ent:TakeDamageInfo(dmg)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AttachToVictim(ent)
	if IsValid(ent) then
	self.AttachVictim = ent
	self.LatchedSoundCD = CurTime() + 1
	self.Latched = true
	local bonename = ent:GetBoneName(0)
	local bone = ent:LookupBone(bonename)
	local BonePos , BoneAng = ent:GetBonePosition( bone )
	
	
	if bonename == "ValveBiped.Bip01_Pelvis" then
	
	self:SetParent(ent,3)
	self:SetAngles(ent:GetAngles())	
	self:SetPos(BonePos + ent:GetUp()*15 + ent:GetForward()*-2)
	
	else

	self:SetParent(ent)
	self:SetAngles(ent:GetAngles())	
	self:SetPos(ent:GetPos() + ent:GetUp()*40 + ent:GetForward()*-2)

	end	
	
	----------------- penalties ---------------
	if ent:IsPlayer() then
	self:LatchPenaltiesPlayer(ent)
	end
	if ent:IsNPC() then
	self:LatchPenaltiesNPC(ent)
	end
	if ent:IsNextBot() then
	self:LatchPenaltiesNextbot(ent)
	end 
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ConstantPlayerEffects()
	if IsValid(self.AttachVictim) and self.AttachVictim:IsPlayer() then
	local ply = self.AttachVictim
	ply:SetJumpPower(25)
	ply:SetRunSpeed(ply:GetWalkSpeed())
	ply:StripWeapons()

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ConstantNPCEffects(npc)
	if IsValid(self.AttachVictim) and self.AttachVictim:IsNPC() then
	local npc = self.AttachVictim
	
	
	if CurTime() > self.NPCRunCD then
	self.NPCRunCD = CurTime() + 2
	npc:SetSaveValue("m_vecLastPosition", self:DrG_RandomPos(1000,2000))
	npc:SetSchedule(SCHED_FORCED_GO_RUN)
	npc:CapabilitiesRemove(CAP_MOVE_SHOOT)
	npc:CapabilitiesRemove(CAP_MOVE_JUMP)
	npc:CapabilitiesRemove(CAP_MOVE_CLIMB)
	npc:CapabilitiesRemove(CAP_OPEN_DOORS)
	npc:CapabilitiesRemove(CAP_USE_WEAPONS)
	npc:CapabilitiesRemove(CAP_WEAPON_RANGE_ATTACK1)
	
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LatchPenaltiesPlayer(ply)


	--------------- network values ----------------------------------
	ply:SetNWBool('VictorLatchedDBD',true)
	ply:SetNWInt('VictorLatchCharges',0)
	------------------- take and store weapons ----------------------
	
	for k,v in pairs(ply:GetWeapons()) do
	
	table.insert(self.PlayerWeps,v:GetClass())
	end
	
	ply:StripWeapons()

	------------------ change mobility -----------------
	ply:SetRunSpeed(self.OldRunSpeed)
	ply:SetWalkSpeed(self.OldWalkSpeed)
	ply:SetDuckSpeed(0.9)
	ply:SetJumpPower(-10)
	
	------------- change bone angles -----------------

	ply:ManipulateBoneAngles(6,Angle(0,33,0))
	ply:ManipulateBoneAngles(5,Angle(0,15,0))
	ply:ManipulateBoneAngles(4,Angle(0,0,0))
	ply:ManipulateBoneAngles(3,Angle(0,-5,0))
	ply:ManipulateBoneAngles(2,Angle(0,-5,0))
	
	ply:ManipulateBoneAngles(9,Angle(0,-45,58))
	ply:ManipulateBoneAngles(10,Angle(-50,-33,10))
	ply:ManipulateBoneAngles(11,Angle(25,-34,0))

	ply:ManipulateBoneAngles(14,Angle(-0,-0,-0))
	ply:ManipulateBoneAngles(15,Angle(-0,-0,0))
	ply:ManipulateBoneAngles(16,Angle(0,-0,0))
	
	ply:ManipulateBoneAngles(41,Angle(-25,25,0))
	ply:ManipulateBoneAngles(42,Angle(-0,25,0))
	ply:ManipulateBoneAngles(43,Angle(-0,25,0))

	ply:ManipulateBoneAngles(44,Angle(-25,25,0))
	ply:ManipulateBoneAngles(45,Angle(-0,25,0))
	ply:ManipulateBoneAngles(46,Angle(-0,25,0))	
	
	ply:ManipulateBoneAngles(47,Angle(-25,25,0))
	ply:ManipulateBoneAngles(48,Angle(-0,25,0))
	ply:ManipulateBoneAngles(49,Angle(-0,25,0))	
	
	ply:ManipulateBoneAngles(50,Angle(-25,25,0))
	ply:ManipulateBoneAngles(51,Angle(-0,25,0))
	ply:ManipulateBoneAngles(52,Angle(-0,25,0))	
	
	
	
	------------ misc ------------------------
	ply:Flashlight(false)
	ply:AllowFlashlight(false)
	ply:SetCanZoom(false)
	ply:SetMoveType(2)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LatchPenaltiesNPC(npc)
	npc:SetNWBool('VictorLatchedDBD',true)	
	
	if npc.IsVJBaseSNPC == true then
	self.NPCVJHadMelee = npc.HasMeleeAttack
	self.NPCVJHadRanged = npc.HasRangeAttack
	self.NPCVJHadWeapons = npc.DisableWeapons
	npc.HasMeleeAttack = false
	npc.HasRangeAttack = false
	npc.DisableWeapons = true
	end
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:LatchPenaltiesNextbot(bot)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoRelationships()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	
	if Owner:GetClass() == "npc_drg_dbdtwins" then
	
		for k,v in pairs(ents.FindByClass("npc_drg_dbdtwins*")) do
		v:SetEntityRelationship(self,D_LI,99)
		end

	end
	
	if Owner:GetClass() == "npc_drg_dbdtwinsteam" then
	
		for k,v in pairs(ents.FindByClass("npc_drg_dbd*")) do
		v:SetEntityRelationship(self,D_LI,99)
		end


	end
	end
	
	if !IsValid(self:GetOwner()) then
	for k,v in pairs(ents.GetAll()) do
	
		for k,v in pairs(ents.FindByClass("npc_drg_dbdtwins*")) do
		v:SetEntityRelationship(self,D_LI,99)
		end
		
		
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PushAway()
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove() 

	if IsValid(self.AttachVictim) then
	
	if self.AttachVictim:IsPlayer() then
	self:ResetPlayer(self.AttachVictim)
	end
	
	if self.AttachVictim:IsNPC() then
	self:ResetNPC(self.AttachVictim)
	self:RecreateVictor()
	end

	if self.CanRespawn == true then
	self:SetRespawnOwner()
	end
	
	end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetRespawnOwner()
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local Owner = self:GetOwner()
	Owner.Detached = true
	Owner.RespawnCD = CurTime() + Owner.RespawnCDAdd
	end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RecreateVictor() 
	if self.ThrownOff == false then
	self.CanRespawn = false
	local vic = ents.Create("npc_drg_dbdvictor")
	if IsValid(self:GetCreator()) then
	vic:SetCreator(self:GetCreator())
	end

	vic:SetPos(self:GetPos())
	vic:Spawn()
	vic:SetHealth(self:Health())
	vic:SetMaxHealth(self:GetMaxHealth())

	if IsValid(self:GetCreator()) then
    undo.Create("Victor")
        undo.AddEntity(vic)
        undo.SetPlayer(self:GetCreator())
    undo.Finish()
end

	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	vic:SetOwner(Owner)
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if ownerclass[Owner:GetClass()] then
	Owner.VictorATK = vic
	Owner.Detached = false
	vic:JoinFactions(Owner.Factions)
	if Owner:IsPossessed() then
	vic:BecomeDormant()
	end
	end
	end
	


end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetNPC(npc) 
	npc:SetNWBool('VictorLatchedDBD',false)	

	npc:CapabilitiesAdd(CAP_MOVE_SHOOT)
	npc:CapabilitiesAdd(CAP_MOVE_JUMP)
	npc:CapabilitiesAdd(CAP_MOVE_CLIMB)
	npc:CapabilitiesAdd(CAP_OPEN_DOORS)
	npc:CapabilitiesAdd(CAP_USE_WEAPONS)
	npc:CapabilitiesAdd(CAP_WEAPON_RANGE_ATTACK1)

	if npc.IsVJBaseSNPC == true then
	npc.HasMeleeAttack = self.NPCVJHadMelee
	npc.HasRangeAttack = self.NPCVJHadRanged
	npc.DisableWeapons = self.NPCVJHadWeapons
	end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetPlayer(ply)

	-------------- NW Values --------------
	ply:SetNWBool('VictorLatchedDBD',false)
	ply:SetNWInt('VictorLatchCharges',0)
	-------------- reset weps ----------------
	for k,v in pairs(self.PlayerWeps) do
	ply:Give(v)
	end	
	
	------------- reset speeds ---------------
	ply:SetRunSpeed(self.OldRunSpeed)
	ply:SetWalkSpeed(self.OldWalkSpeed)
	ply:SetDuckSpeed(self.OldDuckSpeed)
	ply:SetJumpPower(self.OldJumpPower)
	
	---------- reset bones ----------------------
	ply:ManipulateBoneAngles(6,Angle(0,0,0))

	ply:ManipulateBoneAngles(4,Angle(0,0,0))
	ply:ManipulateBoneAngles(3,Angle(0,0,0))
	ply:ManipulateBoneAngles(2,Angle(0,0,0))
	
	ply:ManipulateBoneAngles(9,Angle(0,0,0))
	ply:ManipulateBoneAngles(10,Angle(0,0,0))
	ply:ManipulateBoneAngles(11,Angle(0,0,0))

	ply:ManipulateBoneAngles(14,Angle(0,0,0))
	ply:ManipulateBoneAngles(15,Angle(0,0,0))
	ply:ManipulateBoneAngles(16,Angle(0,0,0))
	
	ply:ManipulateBoneAngles(41,Angle(0,0,0))
	ply:ManipulateBoneAngles(42,Angle(0,0,0))
	ply:ManipulateBoneAngles(43,Angle(0,0,0))

	ply:ManipulateBoneAngles(44,Angle(0,0,0))
	ply:ManipulateBoneAngles(45,Angle(0,0,0))
	ply:ManipulateBoneAngles(46,Angle(0,0,0))	
	
	ply:ManipulateBoneAngles(47,Angle(0,0,0))
	ply:ManipulateBoneAngles(48,Angle(0,0,0))
	ply:ManipulateBoneAngles(49,Angle(0,0,0))	
	
	ply:ManipulateBoneAngles(50,Angle(0,0,0))
	ply:ManipulateBoneAngles(51,Angle(0,0,0))
	ply:ManipulateBoneAngles(52,Angle(0,0,0))	
	
	
	------------ misc ------------------------
	ply:AllowFlashlight(true)
	ply:SetCanZoom(true)
end
 