if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "Zombie"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/malezombie_ref.mdl","models/dbd/femalezombie_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true

-- Stats --
ENT.SpawnHealth = 100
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
ENT.SpotDuration = 8
ENT.StunCD = 0
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
ENT.GiveUpPatrolCD = 0
ENT.IsKicking = false
ENT.CanKickDoors = true

ENT.MeleeCD = 0
ENT.AttackDamage = 15

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDNEMESIS"}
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


-- Climbing --
ENT.ClimbLedges = true
ENT.ClimbLedgesMaxHeight = 600
ENT.ClimbLedgesMinHeight = 25
ENT.LedgeDetectionDistance = 1

ENT.ClimbOffset = Vector(0, 0, 0)
ENT.ClimbUpAnimation = ACT_IDLE
ENT.ClimbDownAnimation = ACT_IDLE


-- Animations --
ENT.WalkAnimation = ACT_WALK 
ENT.WalkAnimRate = 1
ENT.RunAnimation = ACT_RUN
ENT.RunAnimRate = 1
ENT.IdleAnimation = ACT_IDLE
ENT.IdleAnimRate = 1
ENT.JumpAnimation = ACT_GLIDE
ENT.JumpAnimRate = 1

-- Movements --
ENT.UseWalkframes = false
ENT.WalkSpeed = 75
ENT.RunSpeed = 120

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.EyeOffset = Vector(0, 0, 0)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 300
ENT.SightRange = 2500
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1
ENT.ContFindCD = 0


-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}
ENT.PatrolSoundTbl = {}
ENT.ChaseSoundTbl = {}
ENT.AttackSoundTbl = {}


ENT.PatrolSound = nil
ENT.ChaseSound = nil
ENT.AttackSound = nil
ENT.PatrolSoundCD = 0
ENT.ChaseSoundCD = 0
ENT.AttackSoundCD = 0


ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ImpactSoundCD = 0
ENT.ContSoundCD = 0
ENT.DecayCD = 0
ENT.DecayTime = 60

ENT.OutlineModel = nil


if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.DecayCD = CurTime() + self.DecayTime + 1
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 2.25
	self:Custom_PlaySequence("Spawn")
	self:CreatePatrolSoundTbl()
	self:JoinDBDFaction()

	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats() end end)
	
end
------------------------------------------------  
function ENT:JoinDBDFaction()
	local owner = self:GetOwner()
	
	if IsValid(owner) and owner:GetClass() == "npc_drg_dbdnemesisteam" then
	self:JoinFactions(owner.Factions)
	end
end
------------------------------------------------  
function ENT:SetCustomStats()
	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()
	
	self:SetHealth(Creator:GetInfoNum( "dbd_nemesis_zombiehealth", 1 ))
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_nemesis_zombiehealth", 1 ))
	self.AttackDamage = Creator:GetInfoNum( "dbd_nemesis_zombiedamage", 1 )
	self.DecayTime = Creator:GetInfoNum( "dbd_nemesis_zombiedecaytime", 1 )
	self.DecayCD = CurTime() + self.DecayTime
	
	end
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
function ENT:CreatePatrolSoundTbl()
	self.PatrolSoundTbl = {}
	for count = 1, 10, 1 do
	if self:GetModel() == "models/dbd/femalezombie_ref.mdl" then
	table.insert(self.PatrolSoundTbl, "dbd/nemesis/zombies/female/patrol"..count..".wav")
	else
	table.insert(self.PatrolSoundTbl, "dbd/nemesis/zombies/male/patrol"..count..".wav")
	end
	
	end
	self:FYShuffle(self.PatrolSoundTbl)
end
--------------------------------------------------------------------
function ENT:CreateAttackSoundTbl()
	self.AttackSoundTbl = {}
	for count = 1, 12, 1 do
	if self:GetModel() == "models/dbd/femalezombie_ref.mdl" then
	table.insert(self.AttackSoundTbl, "dbd/nemesis/zombies/female/attack"..count..".mp3")
	else
	table.insert(self.AttackSoundTbl, "dbd/nemesis/zombies/male/attack"..count..".mp3")
	end
	
	end
	self:FYShuffle(self.AttackSoundTbl)
end
--------------------------------------------------------------------
function ENT:CreateChaseSoundTbl()
	self.ChaseSoundTbl = {}
	for count = 1, 15, 1 do
	if self:GetModel() == "models/dbd/femalezombie_ref.mdl" then
	table.insert(self.ChaseSoundTbl, "dbd/nemesis/zombies/female/chase"..count..".wav")
	else
	table.insert(self.ChaseSoundTbl, "dbd/nemesis/zombies/male/chase"..count..".wav")
	end
	
	end
	self:FYShuffle(self.ChaseSoundTbl)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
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
function ENT:OnChaseEnemy(enemy)
end
------------------------------------------------    
function ENT:OnSpawn()
 	
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:ResumeCoroutine()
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
	self.StuckCharges = math.min(100,self.StuckCharges + 3)
	end

	if self:IsStuckInEnemy() then 
	self.StuckCharges = math.min(100,self.StuckCharges + 3)
	end

	
	if !stucktrace.HitWorld and !stucktbl[stucktrace.HitEntity] and CurTime() > self.StuckDrainCD then 
	self.StuckDrainCD = CurTime() + 0.5
	self.StuckCharges = math.max(0,self.StuckCharges - 10)
	end
	
	if self.StuckCharges == 100 || self:IsStuck() then
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then
	self:HandleStuck()
	self.StuckCharges = 0
	self:SetPos(nav:GetRandomPoint())

	else return
	end
	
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
	self:DBDNetworkValues()
	self:Decay()
end
------------------------------------------------    
function ENT:DoPatrolSound()
	if CurTime() > self.PatrolSoundCD and !self:HasEnemy() then
	
	------------ handle table ------------------
	local count = table.Count(self.PatrolSoundTbl)
	if count == 0 then
	self:CreatePatrolSoundTbl()
	end
	
	local picked = table.maxn(self.PatrolSoundTbl)
	local sound = self.PatrolSoundTbl[picked]
	local dur = SoundDuration(sound)
	
	table.remove( self.PatrolSoundTbl )
	
	------------- play sound --------------------
	self.PatrolSoundCD = CurTime() + dur + 0.1
	self.PatrolSound = CreateSound( self, sound )
	self.PatrolSound:SetSoundLevel(80) 
	self.PatrolSound:PlayEx(0.1,100)

	end
end
------------------------------------------------    
function ENT:DoChaseSound()
	if CurTime() > self.PatrolSoundCD and self:HasEnemy() then
	
	------------ handle table ------------------
	local count = table.Count(self.ChaseSoundTbl)
	if count == 0 then
	self:CreateChaseSoundTbl()
	end
	
	local picked = table.maxn(self.ChaseSoundTbl)
	local sound = self.ChaseSoundTbl[picked]
	local dur = SoundDuration(sound)
	
	table.remove( self.ChaseSoundTbl )
	
	------------- play sound --------------------
	self.PatrolSoundCD = CurTime() + dur + 0.06
	self.ChaseSound = CreateSound( self, sound )
	self.ChaseSound:SetSoundLevel(80) 
	self.ChaseSound:PlayEx(0.1,100)

	end
end
------------------------------------------------    
function ENT:DoAttackSound()
	if CurTime() > self.AttackSoundCD then
	
	------------ handle table ------------------
	local count = table.Count(self.AttackSoundTbl)
	if count == 0 then
	self:CreateAttackSoundTbl() 
	end
	
	local picked = table.maxn(self.AttackSoundTbl)
	local sound = self.AttackSoundTbl[picked]
	local dur = SoundDuration(sound)
	table.remove( self.AttackSoundTbl )
	
	------------- play sound --------------------
	self.AttackSoundCD = CurTime() + 1
	self.AttackSound = CreateSound( self, sound )
	self.AttackSound:SetSoundLevel(80) 
	self.AttackSound:PlayEx(0.25,100)
	
	self:StopBreathSound(dur*2)

	end
end
------------------------------------------------    
function ENT:StopBreathSound(dur)
	self.PatrolSoundCD = CurTime() + dur
	self:Custom_StopSound(self.PatrolSound)
	self:Custom_StopSound(self.ChaseSound)
end
------------------------------------------------   
function ENT:Decay()
	if self:HasEnemy() then
	self.DecayCD = CurTime() + self.DecayTime
	end
	
	
	if CurTime() > self.DecayCD and !self:HasEnemy() then
	self:TakeDamage(self:Health())
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	if self:HasEnemy() then
	self:SetNWBool('DBDZombie_Alerted',true)
	else
	self:SetNWBool('DBDZombie_Alerted',false)
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:OpenDoors()
	self:FootstepSurfaceCode()
	self:StuckDetection()
	self:PrepareMeleeAttack()
	self:SetCreatorPossess()
	self:DoPatrolSound()
	self:DoChaseSound()
	self:FindContaminatedEnemies()
	if CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self:RemovePatrol(self:GetPatrol())
	end
	
	if IsValid(self.OutlineModel) then
	self.OutlineModel:SetNWEntity('DBDZomb_Owner',self:GetNWEntity('DBDZomb_Owner',nil))
	end
	
	
	end 
end
------------------------------------------------ 
function ENT:IsViableEntity(ent)
	if ent:IsPlayer() || ent:IsNextBot() || ent:IsNPC() then
	return true
	end
end
------------------------------------------------   
function ENT:FindContaminatedEnemies() 
	if CurTime() > self.ContFindCD then
		for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetUp()*30,900)) do
		if self:IsViableEntity(v) and v:GetNWBool('DBDNem_Contaminated',false) == true then
		self.ContFindCD = CurTime() + 5
		self:SpotEntity(v)
		end
		end
	end
end
------------------------------------------------   
function ENT:SetCreatorPossess() 
	if IsValid(self:GetCreator()) and !IsValid(self:GetOwner()) then
	local ply = self:GetCreator()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdnemesis = true, npc_drg_dbdnemesisteam = true}
	if bottbl[bot:GetClass()] then
	self:SetOwner(bot)
	end
	end
	end
end
------------------------------------------------ 
function ENT:OnNewEnemy(new)
	new:DBDReveal_ZombieAlert()
end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	self:DoAttackSound()
	if Enemy:GetPos():Distance(self:GetPos()) < 70 and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	local seq = self:LookupSequence("Attack"..math.random(1,3))
	local dur = self:SequenceDuration(seq) 
	self.MeleeCD = CurTime() + 2.25
	self.StunCD = CurTime() + 2.25
	self:ResetSequenceInfo()
	self:Custom_PlaySequence(seq)
	
	timer.Simple(0.33,function() if IsValid(self) then self:DoDamage() end end)
	
	end end end
end 
------------------------------------------------   
function ENT:DoContSound()
	if CurTime() > self.ContSoundCD then
	self.ContSoundCD = CurTime() + 1
	self:EmitSound("dbdnem_contaminate")
	end 
end
------------------------------------------------   
function ENT:DoDamage()

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,70)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	if self:Disposition(v) == D_HT then
	self:DoImpactSound()
	if v:GetNWBool('DBDNem_Contaminated',false) == true then
	local dmg = DamageInfo()
	
	dmg:SetDamage(self.AttackDamage)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	dmg:SetAttacker(self)
	
	v:TakeDamageInfo(dmg)
	else
	self:DoContSound()
	end	
	
	v:DBDContaminate()

	end
	end
	end

end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local bone = self:DrG_SearchBone("joint_Head_01")
	local pos = self:GetBonePosition(bone)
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FootstepSurfaceCode() 
	local pos = self:GetPos() + self:GetUp()*4
	local ang = self:GetUp()*-30
	local tracedata = {}
	tracedata.start = pos 
	tracedata.endpos = pos + (ang*50)
	tracedata.filter = self
	local trace = util.TraceLine(tracedata)
	if trace.MatType == 85 || 68 and trace.HitWorld then
self.SoundTbl_FootStep = { "dbd/shared/boots/dirtstep1.wav","dbd/shared/boots/dirtstep2.wav", "dbd/shared/boots/dirtstep3.wav", "dbd/shared/boots/dirtstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 67 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.15
	if trace.MatType == 84 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.15
	if trace.MatType == 77 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/metalstep1.wav","dbd/shared/boots/metalstep2.wav", "dbd/shared/boots/metalstep3.wav", "dbd/shared/boots/metalstep4.wav" } end
self.StepVolume = 0.45
	if trace.MatType == 87 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/woodstep1.wav","dbd/shared/boots/woodstep2.wav", "dbd/shared/boots/woodstep3.wav", "dbd/shared/boots/woodstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 89 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/glasstep1.wav","dbd/shared/boots/glasstep2.wav", "dbd/shared/boots/glasstep3.wav", "dbd/shared/boots/glasstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 75 then 
self.SoundTbl_FootStep = { "dbd/shared/boots/snowstep1.wav","dbd/shared/boots/snowstep2.wav", "dbd/shared/boots/snowstep3.wav", "dbd/shared/boots/snowstep4.wav" } end
self.StepVolume = 0.25
end
------------------------------------------------
function IsDoorLocked( entity )

	return ( entity:GetInternalVariable( "m_bLocked" ) )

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
function ENT:OpenDoors() 
	if CurTime() > self.DoorCheckCD and self.IsKicking == false then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,65))
	
	do 
	
	local doortbl = {
	prop_door_rotating = true,
	prop_door = true,
	func_door = true,
	func_door_rotating = true }
	
	if doortbl[v:GetClass()] and IsDoorLocked(v) == false and self:DoorIsOpen(v) == false then

	for k,v in pairs(ents.FindInSphere(v:GetPos(),65))
	
	do if doortbl[v:GetClass()] and IsDoorLocked(v) == false and self:DoorIsOpen(v) == false then
	
	local doortbl = {
	prop_door_rotating = true,
	prop_door = true,
	func_door = true,
	func_door_rotating = true }


	self.DoorCheckCD = CurTime() + 0.65
	
	if !self:IsPossessed() then
	v:Fire("Open") 
	elseif self:GetPossessor():KeyDown(IN_ZOOM) then
	v:Fire("Toggle") 
	end
	end end end
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CanUseLockedDoor()
	if !self:IsPossessed() then
	return true
	end

	if self:IsPossessed() then
	if self:GetPossessor():KeyDown(IN_ZOOM) then
	return true
	end end

end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/nemesis/zombies/impact"..math.random(1,3)..".mp3",80,100)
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
function ENT:OnTookDamage(dmg, hitgroup) 

	if dmg:GetDamageType() == DMG_CRUSH and CurTime() > self.StunCD and self.IsKicking == false then
	self.StunCD = CurTime() + 5
	self:Custom_PlaySequence("Stunned",1)

	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	self:StopBreathSound(3)
	if self:GetModel() == "dbd/femalezombie_ref.mdl" then
	self.StunSound = CreateSound( self, "dbd/nemesis/zombies/female/stun"..math.random(1,3)..".mp3" )
	else
	self.StunSound = CreateSound( self, "dbd/nemesis/zombies/male/stun"..math.random(1,3)..".mp3" )
	end
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	end
end
------------------------------------------------ 
function ENT:OnDeath(dmg, delay, hitgroup)
	local filter = RecipientFilter()
	filter:AddAllPlayers()	
	local soundf = CreateSound( self, "dbd/nemesis/zombies/female/death"..math.random(1,6)..".mp3",filter )
	local soundm = CreateSound( self, "dbd/nemesis/zombies/male/death"..math.random(1,6)..".mp3",filter )
	
	if self:GetModel() == "dbd/femalezombie_ref.mdl" then
	soundf:SetSoundLevel(90)
	soundf:PlayEx(0.45,math.random(95,105))
	else
	soundm:SetSoundLevel(90)
	soundm:PlayEx(0.45,math.random(95,105))
	end
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.PatrolSound)
	self:Custom_StopSound(self.ChaseSound)
	self:Custom_StopSound(self.AttackSound)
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

end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)