if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "Victor"
ENT.Models = {"models/dbd/twins_victor.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true

-- Stats --
ENT.SpawnHealth = 500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

-- Sounds --
ENT.OnSpawnSounds = {}
ENT.OnIdleSounds = {}
ENT.IdleSoundDelay = 2
ENT.ClientIdleSounds = false
ENT.OnDamageSounds = {}
ENT.DamageSoundDelay = 0.25
ENT.OnDeathSounds = {}
ENT.OnDownedSounds = {}
ENT.Footsteps = {}

-- AI --
ENT.SpotDuration = 15
ENT.StunCD = 0
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
ENT.GiveUpPatrolCD = 0
ENT.IsKicking = false
ENT.HasPower = true
ENT.CanKickDoors = true
ENT.CanBloodLust = true
ENT.BloodlustTime = 15
ENT.MaxBloodlustCharges = 3
ENT.BloodlustCharges = 0
ENT.BloodlustSpeedAdd = 25
ENT.WeaponModel = nil
ENT.WeaponEnt = nil

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDTWINS"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 1000
ENT.Deceleration = 2000
ENT.JumpHeight = 50
ENT.StepHeight = 20
ENT.MaxYawRate = 300

-- Animations --
ENT.WalkAnimation = ACT_RUN
ENT.WalkAnimRate = 1
ENT.RunAnimation = ACT_RUN
ENT.RunAnimRate = 1
ENT.IdleAnimation = ACT_IDLE
ENT.IdleAnimRate = 1
ENT.JumpAnimation = ACT_GLIDE
ENT.JumpAnimRate = 1

-- Movements --
ENT.UseWalkframes = false
ENT.WalkSpeed = 600
ENT.RunSpeed = 600
ENT.DefaultRunSpeed = 600

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.EyeOffset = Vector(0, 0, 0)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 300
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1
 
-- Power --

ENT.Aiming = false
ENT.Pouncing = false
ENT.HasPounce = true
ENT.IsLatched = false
ENT.Dormant = false

ENT.DisplayCD = 0
ENT.SwapBackCD = 0
 
ENT.PounceCD = 0
ENT.PounceCDAdd = 2
ENT.PounceDamage = 25
ENT.PounceMoveMulti = 0.75
ENT.AIStartPounceDist = 500
ENT.PounceCharges = 0
ENT.PounceDamageCD = 0 
ENT.LatchCD = 0
ENT.PounceToggleCD = 0
ENT.PounceChargeDur = 0
ENT.PounceChargeTime = 1.5
ENT.MaxAILeapDist = 50

ENT.LatchVictim = nil
ENT.SwitchCD = 0
ENT.ButtonCD = 0

ENT.NPCDrainRate = 1
ENT.MoveStruggleAmnt = 0.25

ENT.VicLatchDamage = 3

-- Melee Attack --

ENT.IsMeleeAttacking = false
ENT.CanMelee = true
ENT.IsWiping = false 
ENT.MeleeDist = 315
ENT.MeleeAttackRange = 85
ENT.MeleeHitSpeedDecrease = 250
ENT.LungeTime = 0.8
ENT.LungeSpeedAdd = 300
ENT.MeleeDamage = 50
ENT.MeleeCD = 0
ENT.MeleeDamageCD = 0
ENT.EndMeleeCD = 0

-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/barefoot/concretestep1.wav","dbd/shared/barefoot/concretestep2.wav", "dbd/shared/barefoot/concretestep3.wav", "dbd/shared/barefoot/concretestep4.wav"}

ENT.StepSoundLevel = 70
ENT.StepSound = nil
ENT.StepVolume = 1

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.DormantSoundTbl = {}
ENT.ActiveSoundTbl = {}
ENT.ChargeSoundTbl = {}
ENT.JumpSoundTbl = {}

ENT.DormantSoundCD = 0
ENT.DormantSound = nil

ENT.ActiveSoundCD = 0
ENT.ActiveSound = nil

ENT.ChargeSoundCD = 0
ENT.ChargeSound = nil

ENT.JumpSoundCD = 0
ENT.JumpSound = nil

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 25),
    distance = 100
  },
  {
    offset = Vector(7.5, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.StuckCharges < 25 then
      self:Jump(50)
	  end
    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:AvoidObstacles(false)
	self.PounceCD = CurTime() + 1
	self:SetNWInt('DBDVic_JumpChargesAdd',1)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	end)
	
	self.BloodLustCD = CurTime() + 1
	self:CreateDormantSoundTbl()
	self:CreateActiveSoundTbl()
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
function ENT:CreateActiveSoundTbl()
	self.DormantSoundTbl = {}
	for count = 1, 23, 1 do
	table.insert(self.ActiveSoundTbl, "dbd/twins/victor/active"..count..".wav")
	
	end
	self:FYShuffle(self.ActiveSoundTbl)
	
end
--------------------------------------------------------------------
function ENT:CreateChargeSoundTbl()
	self.DormantSoundTbl = {}
	for count = 1, 8, 1 do
	table.insert(self.ChargeSoundTbl, "dbd/twins/victor/charge"..count..".mp3")
	
	end
	self:FYShuffle(self.ChargeSoundTbl)
	
end
--------------------------------------------------------------------
function ENT:CreateJumpSoundTbl()
	self.DormantSoundTbl = {}
	for count = 1, 7, 1 do
	table.insert(self.JumpSoundTbl, "dbd/twins/victor/jump"..count..".mp3")
	
	end
	self:FYShuffle(self.JumpSoundTbl)
	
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
--------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" and self.Dormant == false then
		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
    end
end
------------------------------------------------    
function ENT:OnIdle()
    self:AddPatrolPos(self:RandomPos(self.WanderDist))
	self.GiveUpPatrolCD = CurTime() + math.random(8,12)
end
------------------------------------------------    
function ENT:OnReachedPatrol()
    self:Wait(math.random(1, 2))
end  
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------ 
function ENT:StuckDetection()
	local stucktrace = self:DrG_TraceHull(Vector(0,0,0),{start = self:GetPos()})
	local stucktbl = {
	prop_dynamic = true,
	prop_physics = true
	}

	if stucktrace.HitWorld || stucktbl[stucktrace.HitEntity]  then 
	self.StuckCharges = math.min(100,self.StuckCharges + 1.25)
	end

	if self:IsStuckInEnemy() then 
	self.StuckCharges = math.min(100,self.StuckCharges + 5)
	end

	
	if !stucktrace.HitWorld and !stucktbl[stucktrace.HitEntity] and CurTime() > self.StuckDrainCD then 
	self.StuckDrainCD = CurTime() + 0.5
	self.StuckCharges = math.max(0,self.StuckCharges - 5)
	self.StuckMaxDist = math.max(25,self.StuckMaxDist - 1)
	end
	
	if self.StuckCharges == 100 || self:IsStuck() then
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	self:HandleStuck()
	self.StuckCharges = 0
	self:SetPos(nav:GetRandomPoint())
	
	end

end
------------------------------------------------
function ENT:IsStuckInEnemy()
	local trace = self:DrG_TraceHull(Vector(0,0,0),{start = self:GetPos()})
	if trace.Entity:IsPlayer() || trace.Entity:IsNextBot() || trace.Entity:IsNPC() then
	return true
	else
	return false
	end
end
------------------------------------------------------------------------------------------------
  function ENT:BehaveUpdate() ---- bruh weird ass gesture glitch
	self:CustomThink_AIEnabled()
	if !IsValid(self:GetOwner()) then
		self:SetOwner(self:GetNWEntity('DBDNB_VicOwner'))
	end

  	if not self.BehaveThread then return end
  	if coroutine.status(self.BehaveThread) ~= "dead" then
      local ok, args = coroutine.resume(self.BehaveThread)
    	if not ok then
    		self.BehaveThread = nil
        if not self:OnError(args) then
          ErrorNoHalt(self, " Error: ", args, "\n")
        else self:BehaveStart() end
    	end
  	else self.BehaveThread = nil end
  end
------------------------------------------------   
function ENT:CustomThink()

	self:DrainAimCharges()
	self:StuckDetection()
	self:DBDNetWorkValues()
	
	
	if self.Dormant == true then
	self:DoDormantBreath()
	else
	self:DoActiveSounds()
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
function ENT:DoActiveSounds()
	if CurTime() > self.ActiveSoundCD and self.Aiming == false then
	
	------------ handle table ------------------
	local count = table.Count(self.ActiveSoundTbl)
	if count == 0 then
	self:CreateActiveSoundTbl()
	end
	
	local picked = table.maxn(self.ActiveSoundTbl)
	local sound = self.ActiveSoundTbl[picked]
	local dur = SoundDuration(sound)

	table.remove( self.ActiveSoundTbl )
	------------- play sound --------------------
	self:Custom_StopSound(self.ActiveSound)
	self.ActiveSoundCD = CurTime() + dur
	self.ActiveSound = CreateSound( self, sound )
	self.ActiveSound:SetSoundLevel(85) 
	self.ActiveSound:PlayEx(0.33,100)

	end
end
------------------------------------------------    
function ENT:DoChargeSound()
	if CurTime() > self.ChargeSoundCD then
	
	------------ handle table ------------------
	local count = table.Count(self.ChargeSoundTbl)
	if count == 0 then
	self:CreateChargeSoundTbl()
	end
	
	local picked = table.maxn(self.ChargeSoundTbl)
	local sound = self.ChargeSoundTbl[picked]
	table.remove( self.ChargeSoundTbl )
	
	------------- play sound --------------------
	self.DormantSoundCD = CurTime() + 1
	self.DormantSound = CreateSound( self, sound )
	self.DormantSound:SetSoundLevel(85) 
	self.DormantSound:PlayEx(0.33,100)

	end
end
------------------------------------------------    
function ENT:DoJumpSound()
	if CurTime() > self.JumpSoundCD then
	
	------------ handle table ------------------
	local count = table.Count(self.JumpSoundTbl)
	if count == 0 then
	self:CreateJumpSoundTbl()
	end
	
	local picked = table.maxn(self.JumpSoundTbl)
	local sound = self.JumpSoundTbl[picked]
	table.remove( self.JumpSoundTbl )
	
	------------- play sound --------------------
	self.DormantSoundCD = CurTime() + 1
	self.DormantSound = CreateSound( self, sound )
	self.DormantSound:SetSoundLevel(85) 
	self.DormantSound:PlayEx(0.45,100)

	end
end
------------------------------------------------   
function ENT:DBDNetWorkValues()

	self:SetNWInt('DBDVic_DispCD',self.DisplayCD)

	----- switch cd value ----------
	
	local switchcd =  math.Round(self.SwitchCD-CurTime(),0)
	if CurTime() < self.SwitchCD then 
	self:SetNWInt('DBDTwinsSwitchCD',switchcd)
	else
	self:SetNWInt('DBDTwinsSwitchCD',0)
	end
	
	
	---------- pouncing time values -------------
	if self.Aiming == true then
	if CurTime() < self.PounceChargeDur then
	local pouncecd =  math.Round(self.PounceChargeDur-CurTime(),1)
	self:SetNWInt('DBDVicPounceCD',pouncecd)	
	else
	self:SetNWInt('DBDVicPounceCD',"Ready")
	end
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:OpenDoors()
	self:FootstepSurfaceCode()
	self:DoEnemyPoseParameters()

	self:PreparePounce()
	self:PounceChecks()
	self:DoPounceDamage()
	self:PossessorPower()
	self:CheckAimCharges()

	end 
	
end
------------------------------------------------   
function ENT:CheckAimCharges() 
	if self.Aiming == true and self.PounceCharges == 0 then
	self:CancelPounce() 
	end
end
------------------------------------------------   
function ENT:DrainAimCharges()
	if !self:HasEnemy() and !self:IsPossessed() and self.Aiming == true and self.Pouncing == false then self.PounceCharges = math.max(0,self.PounceCharges - 45) end
	
	if self:HasEnemy() and self.Aiming == true and self.Pouncing == false then
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*Distance,self)
	
	if trace.HitWorld then
	self.PounceCharges = math.max(0,self.PounceCharges - 1)
	end
	end
end 
------------------------------------------------   
function ENT:PossessorPower()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	
	----------------------------- swap --------------------------
	if self.Aiming == false and IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if ownerclass[Owner:GetClass()] and CurTime() > self.SwitchCD and CurTime() > Owner.SwitchCD and ply:KeyDown(IN_RELOAD) then

	if Owner.Dormant == true then
	self:BecomeDormant()
	Owner:RecoverDormant()
	end

	Owner.SwitchCD = CurTime() + 3
	self:Dispossess()
	self:BecomeDormant()
	timer.Simple(0.1,function() if IsValid(ply) and IsValid(Owner) then  Owner:Possess(ply) ply:DrG_Possessing(Owner)  end end)
	end
	end
	
	

	-------------------- start pounce ---------------------------------	
	if self.Aiming == false and CurTime() > self.PounceCD and ply:KeyDown(IN_ATTACK2) then
	self:StartPounce()
	end
	-------------------- cancel pounce ---------------------------------		
	if self.Aiming == true and CurTime() > self.ButtonCD and !ply:KeyDown(IN_ATTACK2) then
	self:CancelPounce()
	end

	-------------------- do pounce ---------------------------------	
	if self.Aiming == true and CurTime() > self.PounceChargeDur and ply:KeyDown(IN_ATTACK) then
	self:SetNWBool('DBDVicAiming',false)
	self.ActiveSoundCD = CurTime() + 1
	self.PounceLandCD = CurTime() + 0.22
	self.Aiming = false
	self.Pouncing = true
	self.PounceCD = CurTime() + 1
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:AddGesture(ACT_LEAP,true)
	self:DoJumpSound()
	self:Jump(45)
	timer.Simple(0.22,function() if IsValid(self) and self.Pouncing == true then
    self:SetVelocity(self:GetAimVector()*750 + self:GetForward()*750) 
	self:FaceTowards(self:GetPos()+self:GetVelocity())
	end end)
	timer.Simple(1,function() if IsValid(self) and self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	self:DoPounceMiss()

	end end)
	end
	
	end
end
------------------------------------------------   
function ENT:BecomeDormant()
	self.DormantSoundCD = CurTime() + math.random(3,5)
	self.Dormant = true
	self.IdleAnimation = ACT_IDLE_RELAXED
	self:AddGesture(ACT_IDLE_RELAXED,false)
	self:DisableAI()
end
------------------------------------------------   
function ENT:RecoverDormant()
	self.ActiveSoundCD = CurTime() + math.random(1,2)
	self.Dormant = false
	self.SwitchCD = CurTime() + 3
	self.IdleAnimation = ACT_IDLE
	self:EnableAI()
	self:RemoveGesture(ACT_IDLE_RELAXED)
end
------------------------------------------------   
function ENT:PreparePounce() 
	if !self:IsPossessed() and self.IsLatched == false and self.HasPounce == true and self:HasEnemy() and self.HasPower == true and self.Aiming == false and CurTime() > self.PounceCD then
	
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.AIStartPounceDist and self:Visible(Enemy) then
	local bonename = self:LookupBone("joint_head_01")
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*Distance,self)
	if !trace.HitWorld then
	
	self:StartPounce()
	
	end end end 

end
------------------------------------------------   
function ENT:StartPounce()
	self.PounceCD = CurTime() + 1
	self.ButtonCD = CurTime() + 0.8
	self.MeleeCD = CurTime() + 1
	self.PounceCharges = 100
	self.PounceChargeDur = CurTime() + self.PounceChargeTime
	self.Aiming = true
	self:AddGesture(ACT_IDLE_ANGRY,false)
	self.RunSpeed = self.DefaultRunSpeed*self.PounceMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.PounceMoveMulti
	self.RunAnimRate = 1*self.PounceMoveMulti
	self.WalkAnimRate = 1*self.PounceMoveMulti
	self:SetNWBool('DBDVicAiming',true)
	self:DoChargeSound()
	
	if self.ActiveSound then
	self.ActiveSound:FadeOut(0,0.5)
	end
end
------------------------------------------------   
function ENT:CancelPounce()
	self.PounceCD = CurTime() + 1
	self.MeleeCD = CurTime() + 1
	self.ActiveSoundCD = CurTime() + 0.8
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self.Aiming = false
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:SetNWBool('DBDVicAiming',false)
end
------------------------------------------------   
function ENT:PounceChecks() 
	if not self:IsOnGround() then return end
	if self.Aiming == true and CurTime() > self.PounceChargeDur and self:IsOnGround() and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())*0.9
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*Distance,self)
	
	if !trace.HitWorld then
	
	self:DoPounce()
	
	end
	end
end
------------------------------------------------   
function ENT:DoPounce() 

	self.PounceLandCD = CurTime() + 0.22
	self.ActiveSoundCD = CurTime() + 1
	self.DisplayCD = CurTime() + 3
	self.Aiming = false
	self.Pouncing = true
	self.PounceCD = CurTime() + 2
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:AddGesture(ACT_LEAP,false)
	self:DoJumpSound()
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())
	local DistanceAdd = math.min(self.MaxAILeapDist + self.AIStartPounceDist*0.05,Distance)
	local aimvectorvector = DistanceAdd*20
	local forwardvector = DistanceAdd*0.05
	local upvector = DistanceAdd*0.023
	self:Jump(60)
	timer.Simple(0.1,function() if IsValid(self) and self.Pouncing == true then
	self:EmitSound("dbd/twins/leapwhoosh.mp3",80,100)
    self:SetVelocity(self.loco:GetVelocity()+self:GetAimVector()*aimvectorvector + self:GetForward()*forwardvector + self:GetUp()*upvector)
	self:FaceTowards(self:GetPos()+self:GetVelocity())
	end end)
	timer.Simple(1,function() if IsValid(self) and self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	self:DoPounceMiss()
	
	end end)
end
------------------------------------------------   
function ENT:DoPounceDamage()
	if self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*12,self.MeleeAttackRange*0.75)) do 
	
	if v:IsPlayer() and v:GetNWBool('VictorLatchedDBD',false) == false and v:Health() >= self.PounceDamage and CurTime() > self.LatchCD and self:Disposition(v) == D_HT then 
	self.PounceDamageCD = CurTime() + 0.5
	self.LatchCD = CurTime() + 0.5
	v:TakeDamage(self.PounceDamage,self,self)
	self:LatchPlayer(v)
	end
	
	if v:IsNPC() and v:Health() >= self.PounceDamage and CurTime() > self.LatchCD and v:GetNWBool('VictorLatchedDBD',false) == false and self:Disposition(v) == D_HT then
	self.PounceDamageCD = CurTime() + 0.5
	self.LatchCD = CurTime() + 0.5
	v:TakeDamage(self.PounceDamage,self,self)
	self:LatchNPC(v)
	end
	
	if v:IsNextBot() and self:Disposition(v) == D_HT and CurTime() > self.PounceDamageCD then
	self.PounceDamageCD = CurTime() + 0.5
	v:TakeDamage(self.PounceDamage,self,self)
	self:DoPounceHit()
	end
	
	if self:IsViable(v) and self:Disposition(v) == D_HT and CurTime() > self.PounceDamageCD then
	if v:GetNWBool('VictorLatchedDBD',false) == true || v:Health() <= self.PounceDamage then
	self.PounceDamageCD = CurTime() + 0.5
	v:TakeDamage(self.PounceDamage,self,self)
	
	self:DoPounceHit()
	end
	end
	
	end
	end
end
------------------------------------------------   
function ENT:IsViable(ent)
	if ent:IsNPC() || ent:IsNextBot() || ent:IsPlayer() then
	return true
	end
end
------------------------------------------------   
function ENT:LatchPlayer(ply)
	self.IsLatched = true
	self:SetPossessorOwner()
	local latch = ents.Create("victor_latchentdbd")
	ply:SetNWInt('DBDVic_JumpCharges',self:GetNWInt('DBDVic_JumpChargesAdd',0))
	latch:AttachToVictim(ply)
	latch.RemoveCD = CurTime() + 0.1
	latch.LatchCharges = 0
	latch:Spawn()
	latch.NPCDrainRate = self.NPCDrainRate
	latch.DamageAmount = self.VicLatchDamage
	latch.MoveStruggleAmnt = self.MoveStruggleAmnt
	latch:SetMaxHealth(self:GetMaxHealth())
	latch:SetHealth(self:Health())
	self:Remove()
	latch:SetSequence("Latched")
	
	if IsValid(self:GetOwner()) then
	latch:SetOwner(self:GetOwner())
	self:GetOwner():SetNWEntity('DBDTwins_ActiveVic',latch)
	self:GetOwner().VictorLatch = latch
	end


	if IsValid(self:GetCreator()) then
	latch:SetCreator(self:GetCreator())
    undo.Create("Victor")
        undo.AddEntity(latch)
        undo.SetPlayer(self:GetCreator())
    undo.Finish()
end

	self:RecoverOwnerDormant()
	
end
------------------------------------------------
function ENT:LatchNPC(npc)
	self.IsLatched = true
	self:SetPossessorOwner()
	local latch = ents.Create("victor_latchentdbd")
	latch:AttachToVictim(npc)
	latch.RemoveCD = CurTime() + 0.1
	latch:Spawn()
	latch.NPCDrainRate = self.NPCDrainRate
	latch.DamageAmount = self.VicLatchDamage
	latch.MoveStruggleAmnt = self.MoveStruggleAmnt
	latch:SetMaxHealth(self:GetMaxHealth())
	latch:SetHealth(self:Health())
	latch:SetSequence("Latched")
	
	if IsValid(self:GetOwner()) then
	latch:SetOwner(self:GetOwner())
	self:GetOwner().VictorLatch = latch
	self:GetOwner():SetNWEntity('DBDTwins_ActiveVic',latch)
	end
	
	self:Remove()

	if IsValid(self:GetCreator()) then
	latch:SetCreator(self:GetCreator())
	end
	self:RecoverOwnerDormant()
	

end
------------------------------------------------
function ENT:RecoverOwnerDormant()
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local Owner = self:GetOwner()
	if !Owner:IsPossessed() and Owner.Dormant == true then
	Owner:RecoverDormant()
	end
	end
end
------------------------------------------------   
function ENT:DoPounceMiss() 
	
	local seq = self:LookupSequence("PounceMissGest")
	local duration = self:SequenceDuration(seq)/1
	local duradd = duration + 0.25
	local durasub = duration - 0.5
	self.DisplayCD = CurTime() + duradd
	self.MeleeCD = CurTime() + duradd
	self.PounceCD = CurTime() + duradd
	self.StunCD = CurTime() + duradd
	self.RunSpeed = self.DefaultRunSpeed*0.15
	self.WalkSpeed = self.DefaultRunSpeed*0.15
	self.RunAnimRate = 0.15
	self.WalkAnimRate = 0.15
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:RemoveGesture(ACT_LEAP)
	self:DoPropDamage()

	self.loco:SetVelocity(Vector(0,0,-1000))
	self:PlaySequence("PounceMissGest",self.PMissRate)
	timer.Simple(duration,function() if IsValid(self) then
	
	
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	
	if self:IsPossessed() then
	self.PounceCD = CurTime() + 0.5
	else
	self.PounceCD = CurTime() + self.PounceCDAdd
	end

	
	end end)
end
------------------------------------------------ got a little lazy here by just copying and pasting the miss code
function ENT:DoPounceHit() 
	
	local seq = self:LookupSequence("PounceHit")
	local duration = self:SequenceDuration(seq)/1
	local duradd = duration + 0.25
	local durasub = duration - 0.5
	self.DisplayCD = CurTime() + duradd
	self.MeleeCD = CurTime() + duradd
	self.PounceCD = CurTime() + duradd
	self.StunCD = CurTime() + duradd
	self.RunSpeed = self.DefaultRunSpeed*0.15
	self.WalkSpeed = self.DefaultRunSpeed*0.15
	self.RunAnimRate = 0.15
	self.WalkAnimRate = 0.15
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:RemoveGesture(ACT_LEAP)
	self:DoPropDamage()

	self.loco:SetVelocity(Vector(0,0,-1000))
	self:Custom_PlaySequence("PounceHit")
	timer.Simple(duration,function() if IsValid(self) then
	
	
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	
	if self:IsPossessed() then
	self.PounceCD = CurTime() + 0.5
	else
	self.PounceCD = CurTime() + self.PounceCDAdd
	end

	
	end end)
end
------------------------------------------------ 
  function ENT:OnLandOnGround()
    if self.Pouncing == true and CurTime() > self.PounceLandCD then
	self:DoPounceMiss()
	end
	

  end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*75
	local trace = self:DrG_TraceLine(self:GetAimVector()*75,{start = pos})
	local trace2 = self:PossessorTrace()
	
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()
	self:AimAt(trace2.HitPos + self:GetAimVector()*33)
	
	end
	
	if !self:IsPossessed() then
	 
	self:AimAt(trace.HitPos)
	
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:AimAt(pos)
    self:DirectPoseParametersAt(pos, "aim", self:EyePos())
  end
local FootstepMaterials = {
    [85] = { sounds = "dirt",     volume = 0.4 },
    [68] = { sounds = "dirt",     volume = 0.4 },
    [67] = { sounds = "Concrete", volume = 0.25 },
    [84] = { sounds = "Concrete", volume = 0.25 },
    [77] = { sounds = "Metal",    volume = 0.4 },
    [87] = { sounds = "Wood",     volume = 0.4 },
    [89] = { sounds = "Glass",    volume = 0.4 },
    [75] = { sounds = "Snow",     volume = 0.4 }
}

function ENT:FootstepSurfaceCode()
    local up = self:GetUp()
    local pos = self:GetPos() + up * 4

    local trace = util.TraceLine({
        start = pos,
        endpos = pos - up * 50,
        filter = self
    })

    if not trace.HitWorld then return end

    local footstep = FootstepMaterials[trace.MatType]
    if footstep then
        self.SoundTbl_FootStep = {"dbd/shared/barefoot/"..footstep.sounds.."_run_"..math.random(1,10)..".mp3"}
        self.StepVolume = footstep.volume
    end
end
------------------------------------------------
function ENT:IsDoorLocked( entity ) 

	return ( entity:GetInternalVariable( "m_bLocked" ) )

end
------------------------------------------------
function ENT:DoorIsOpen( door )
	
	local doorClass = door:GetClass()

	if ( doorClass == "func_door" or doorClass == "func_door_rotating" ) then

		return door:GetInternalVariable( "m_toggle_state" ) == 0

	elseif ( doorClass == "prop_door_rotating" ) then

		return door:GetInternalVariable( "m_eDoorState" ) ~= 0

	else

		return false

	end 

end
------------------------------------------------
function ENT:DoorIsOpen( door )
	
	local doorClass = door:GetClass()

	if ( doorClass == "func_door" or doorClass == "func_door_rotating" ) then

		return self:GetInternalVariable( "m_toggle_state" ) == 0

	elseif ( doorClass == "prop_door_rotating" ) then

		return self:GetInternalVariable( "m_eDoorState" ) == 0
	
	else

		return false

	end

end
------------------------------------------------
function ENT:KickOpenDoor(v)
end
------------------------------------------------   
function ENT:OpenDoors() 
    local doortbl = {
        prop_door_rotating = true,
        prop_door = true
    }
    local doortbl2 = {
        func_door = true,
        func_door_rotating = true 
    }
    
    if CurTime() > self.DoorCheckCD and self.IsKicking == false and CurTime() > self.MeleeCD then
        for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,65)) do
    
            ---- func doors ----
            if doortbl2[v:GetClass()] then
                self.DoorCheckCD = CurTime() + 0.1
                
                v:SetCollisionGroup(1)
                timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
                
                if self:IsDoorLocked(v) then
                    self:KickOpenDoor(v)
                elseif !self:DoorIsOpen(v) then
                    v:Fire("Use")
                end
            end
    
            ---- prop doors ----
            if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v) then
                for k,v in pairs(ents.FindInSphere(v:GetPos(),65)) do 
                    if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v) then
                        v:SetCollisionGroup(1)
                        timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
                            
                        self.DoorCheckCD = CurTime() + 1
                        v:Fire("Use",self,0,self,self)
                    end 
                end 
            end
        end
    end
end
------------------------------------------------   
function ENT:DoPropDamage()
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange*1.5)) do
	local proptbl = {
	func_glass = true,
	prop_physics = true,
	prop_dynamic = true,
	func_breakable = true,
	func_breakable_surf = true
	}
	
	if proptbl[v:GetClass()] and v:Health() > 0 then
	local dmgprop = DamageInfo()

	dmgprop:SetDamage(self.MeleeDamage)
	dmgprop:SetAttacker(self)
	dmgprop:SetDamageType(DMG_SLASH)
	dmgprop:SetInflictor(self)
	v:TakeDamageInfo(dmgprop)
	
	end


	end
end

------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:RecoverOwnerDormant()
	self:SetRespawnOwner()
	self:SetPossessorOwner()
	
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local Owner = self:GetOwner()
	Owner.Detached = true
	Owner.RespawnCD = CurTime() + Owner.RespawnCDAdd
	end
end
------------------------------------------------  
function ENT:SetPossessorOwner()
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local ply = self:GetPossessor()
	local Owner = self:GetOwner()
	if Owner.Dormant == true then
	Owner:RecoverDormant()
	end

	Owner.SwitchCD = CurTime() + 3
	self:Dispossess()
	self:BecomeDormant()
	timer.Simple(0.1,function() if IsValid(ply) and IsValid(Owner) then Owner:Possess(ply) end end)
	
	end 
end
------------------------------------------------
function ENT:OnDeath()
	local ownerclass = {npc_drg_dbdtwins = true}
	if IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local Owner = self:GetOwner()
	Owner.Detached = true
	Owner.RespawnCD = CurTime() + Owner.RespawnCDAdd


	if Owner.Dormant == true then
	Owner:RecoverDormant()
	end
	
	local sound = CreateSound(self,"dbd/twins/victor/death"..math.random(1,5)..".mp3")
	sound:SetSoundLevel(100)
	sound:PlayEx(0.33,100)
	end

end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetRespawnOwner()
	local ownerclass = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if self.Latched == false and IsValid(self:GetOwner()) and ownerclass[self:GetOwner():GetClass()] then
	local Owner = self:GetOwner()
	Owner.Detached = true
	Owner.RespawnCD = CurTime() + Owner.RespawnCDAdd
	end
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
end
------------------------------------------------  
function ENT:Custom_StopSound(sound) 
	if sound then sound:Stop()
	end
end
------------------------------------------------
 function ENT:OnLastEnemy(ent)
	if IsValid(self:GetOwner()) then
	local own = self:GetOwner()
		self.BloodLustLevel = 0
		self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	
		-------- Locker Actions ----------------
			if ent:IsPlayer() and ent:InVehicle() then
			local veh = ent:GetVehicle()
			
			self.SwapBackCD = CurTime() + math.random(12,16)
			self:BecomeDormant()
			own:RecoverDormant()
			
			if ent:Visible(self) then
		
				own:HuntPlayerLockerVisible(ent,veh)
		
			else
				own:HuntPlayerLockerGuess(ent,veh)
			end
		
		end
	
	end
	
end

end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)