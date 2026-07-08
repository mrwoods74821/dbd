if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.PrintName = "The Doctor"
ENT.Models = {"models/dbd/doctor_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

-- Sounds --
 

-- AI --
ENT.SpotDuration = 8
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
ENT.Factions = {"FACTION_DBDDOCTOR"}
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
ENT.WalkSpeed = 308
ENT.RunSpeed = 308
ENT.DefaultRunSpeed = 308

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
ENT.LifeTime = 20
ENT.AttackMadnessAdd = 25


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

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}
ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StepSound = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil 
ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.LaughFilter = nil
ENT.LaughSound = nil
-- Possession --


ENT.PossessionEnabled = false


if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	
	self.LaughFilter = RecipientFilter(false)
	self.WeaponEnt = ents.Create("prop_physics")
	self:JoinDBDFaction()   
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/doctor_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

	self.RunSpeed = self.RunSpeed or 300
    self.WalkSpeed = self.WalkSpeed or 300
    self.DefaultRunSpeed = self.DefaultRunSpeed or 300
	
	timer.Simple(self.LifeTime,function() if IsValid(self) then self:Remove() end end)

end
------------------------------------------------  
function ENT:JoinDBDFaction()
	local owner = self:GetOwner()
	
	if IsValid(owner) then
	self:JoinFactions(owner.Factions)
	end
end
------------------------------------------------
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
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 0.74
	self.BreathSet = 2
	self:Custom_StopSound(self.BreathSound)
	self.BreathSound = CreateSound( self, "dbd/doctor/breatha"..math.random(1,8)..".mp3" )
	self.BreathSound:SetSoundLevel(70) 
	self.BreathSound:PlayEx(0.75,90)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/doctor/breathb"..math.random(1,8)..".mp3" )
	self:Custom_StopSound(self.BreathSound)
	self.BreathSound:SetSoundLevel(70)	
	self.BreathSound:PlayEx(0.75,125)
	self.BreathCD = CurTime() + 0.95
	self.BreathSet = 1
	
	end
	
	
	
	end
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
	self:DBDBreathSound()
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then

	self:PrepareMeleeAttack()
	self:DoMeleeDamage()
	self:DoMeleeEnvironmentHit()
	self:OpenDoors()
	self:MissMeleeAttack()
	self:FootstepSurfaceCode()
	self:DoEnemyPoseParameters()
	self:MeleeFaceEnemy()
	if !self:HasNemesis() then self:Remove() 
	end
	
	if self:HasNemesis() then 
	local nem = self:GetNemesis() 
	if nem:IsPlayer() and nem:DrG_IsPossessing() then
	self:Remove() 
	end
	end
	
	end 
end

------------------------------------------------   
function ENT:MeleeFaceEnemy() 
	self:ReactInCoroutine(function(self)
	if self.IsMeleeAttacking == true and self:HasEnemy() then
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	self:FaceInstant(self:GetEnemy())
	end end
	end)
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local bone = self:DrG_SearchBone("joint_Head_01")
	local pos = self:GetBonePosition(bone)
	if pos == self:GetPos() then
	pos = self:GetBoneMatrix(bone):GetTranslation()
	end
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
    [85] = { sounds = "dirt",     volume = 0.25 },
    [68] = { sounds = "dirt",     volume = 0.25 },
    [67] = { sounds = "Concrete", volume = 0.15 },
    [84] = { sounds = "Concrete", volume = 0.15 },
    [77] = { sounds = "Metal",    volume = 0.45 },
    [87] = { sounds = "Wood",     volume = 0.25 },
    [89] = { sounds = "Glass",    volume = 0.25 },
    [75] = { sounds = "Snow",     volume = 0.25 }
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
        self.SoundTbl_FootStep = {"dbd/shared/boots/"..footstep.sounds.."_run_"..math.random(1,10)..".mp3"}
        self.StepVolume = footstep.volume
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnNewEnemy()
	self.BloodLustCD = CurTime() + self.BloodlustTime
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BloodLust()
	if  self.BloodLustLevel >= self.MaxBloodlustCharges and !self:IsPossessed() then return elseif 

	self:HasEnemy() and CurTime() > self.BloodLustCD then
	self.BloodLustCD = CurTime() + self.BloodlustTime
	self.RunSpeed = self.RunSpeed + self.BloodlustSpeedAdd
	self.WalkSpeed = self.WalkSpeed + self.BloodlustSpeedAdd
	self.BloodLustLevel = math.min(self.MaxBloodlustCharges, self.BloodLustLevel + 1)
	
	end
	
	

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetBloodLust()
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.BloodLustLevel = 0



end
------------------------------------------------
function ENT:IsDoorLocked( entity )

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
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true then
	return true
	else
	return false
	end
end
------------------------------------------------   
function ENT:OpenDoors() 
	if CurTime() > self.DoorCheckCD and self.IsKicking == false and self.IsMeleeAttacking == false and CurTime() > self.MeleeCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,65))
	
	do 
	
	local doortbl = {
	prop_door_rotating = true,
	prop_door = true,
	func_door = true,
	func_door_rotating = true }
	
	if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and self:DoorIsOpen(v) == false then

	for k,v in pairs(ents.FindInSphere(v:GetPos(),65))
	
	do if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and self:DoorIsOpen(v) == false then
	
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

------------------------------------------------   
function ENT:PrepareMeleeAttack()  
	if self.IsMeleeAttacking == false and self.CanMelee == true and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/doctor/arm"..math.random(1,3)..".mp3",85,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self.IsWiping = true
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/doctor/swing"..math.random(1,3)..".mp3",80,100)
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
end
------------------------------------------------   
function ENT:DoMeleeDamage()
	if self.IsMeleeAttacking == true and CurTime() > self.MeleeDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange*1.25)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	v:SetNWInt( 'docmadness', math.min(300,v:GetNWInt('docmadness') + self.AttackMadnessAdd) )

	function v:DoIllusionHit(filter)
	
	if self:IsPlayer() then
	self:ScreenFade( SCREENFADE.IN, Color( 75,75,75, 200 ), 0.5, 0 )
	self:ConCommand("pp_mat_overlay overlays/doctor/staticscreen"..math.random(1,3))
	filter:AddPlayer(v)

	
	
	timer.Simple(0.25,function() if IsValid(self) then self:ConCommand("pp_mat_overlay .") end end) 
	end
	
	end 
	
	v:DoIllusionHit(self.LaughFilter)
	self:DisappearTriggered()
	end
	end
	end
	end
end

------------------------------------------------  
function ENT:OnTookDamage(dmg, hitgroup) 

	if dmg:GetDamageType() == DMG_CRUSH then

	self:DisappearTriggered()

	
	
	end
end
------------------------------------------------  
function ENT:DisappearTriggered()
	self:Remove()
	self.LaughSound = CreateSound(self,"dbd/doctor/laugh"..math.random(1,7)..".mp3",self.LaughFilter)
	self.LaughSound:SetSoundLevel(0)
	self.LaughSound:PlayEx(0.5,100)
	
	ParticleEffectAttach("victim_shock",1, self,0)
	self:EmitSound("dbd/doctor/shock"..math.random(1,2)..".mp3",80,100)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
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
