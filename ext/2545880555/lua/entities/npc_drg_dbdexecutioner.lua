if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Executioner"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/executioner_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 72)

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

-- Locker --
ENT.LockerEnt = nil
ENT.UseLockers = true
ENT.SearchingLocker = false
ENT.GiveUpPlayerLockerCD = 0
ENT.CancelLockerSearchCD = 0
ENT.OpenCD = 0
ENT.LockerCD = 0
ENT.RandomPlayerCD = 0 ---- Pick random player to "Patrol" near every once in a while
ENT.FindCD = 0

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

-- Stun --
ENT.StunCD = 0
ENT.StunAllowed = true
ENT.AllowBlastStun = true
ENT.AllowGeneral = true
ENT.GeneralDamageTres = 50
ENT.GeneralDamageChance = 50

-- AI --
ENT.SpotDuration = 8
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
ENT.Factions = {"FACTION_DBDEXECUTIONER"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 30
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
ENT.SightFOV = 280
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --

ENT.SwordDown = false
ENT.RangeAttacking = false
ENT.HitSuccessful = false

ENT.TrailCharges = 0
ENT.MaxTrailCharges = 50
ENT.TrailRegenCD = 0
ENT.DisplayCD = 0
ENT.TrailRegenRate = 0.5
ENT.TrailRegenAmount = 4
ENT.RandomTrailStopCD = 0
ENT.RandomTrailStopCDAdd = 0
ENT.TrailCreateCD = 0
ENT.TrailDamage = 1
ENT.TrailDamageRate = 0.5
ENT.TormentTime = 30
ENT.TormentSearchDist = 3000
ENT.TormentSearchCD = 0
ENT.PowerMoveMulti = 0.85
ENT.AIRandomWanderCD = 0
ENT.AIMinStartTrailEnemyDist = 600
ENT.TormentMeleeAdd = 15
ENT.TormentSpikeAdd = 15
ENT.TormentMeleeRegain = 150
ENT.TormentSpikeRegain = 75
ENT.Lifespan = 120

ENT.ButtonCD = 0

ENT.DoRangedAttackDist = 533
ENT.RangeAttackCD = 0
ENT.MaxRangeDistance = 750
ENT.SpikeReps = 12
ENT.SpikeDistance = 0
ENT.SpikeDistanceAdd = 75
ENT.SpikeDamage = 25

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

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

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

ENT.TrailSound = nil
ENT.RangeAttackSound = nil

ENT.ImpactSoundCD = 0

ENT.DragCD = 0
ENT.SwordLoop = nil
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
    offset = Vector(9, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.StuckCharges < 25 and self.SwordDown == false then
      self:Jump(50)
	  end
    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1
	self.StartPowerCD = CurTime() + 1
	self.TrailCharges = self.MaxTrailCharges*0.5
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	

	self.WeaponEnt:SetModel("models/dbd/wepmodels/executioner_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()
	self.TrailCharges = self.MaxTrailCharges*0.5

	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

    for _, ply in ipairs(player.GetAll()) do
        if ply:IsListenServerHost() and ply:GetInfoNum( "dbd_killer_useserver", 1 ) == 1 then
            Creator = ply
        end
    end

	self.MeleeDamage = Creator:GetInfoNum( "dbd_executioner_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_executioner_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_executioner_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_executioner_speed", 1 )
	self.MeleeHitSpeedDecrease = Creator:GetInfoNum( "dbd_killer_wipespeed_decrease", 1 )
	self.LungeSpeedAdd = Creator:GetInfoNum( "dbd_killer_lungespeedadd", 1 )
	self.LungeTime = Creator:GetInfoNum( "dbd_killer_lungetime", 1 )
	
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_killer_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_killer_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_killer_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime

	self.SpotDuration = Creator:GetInfoNum( "dbd_killer_spotduration", 1 )	
	
	self.WanderDist = Creator:GetInfoNum( "dbd_killer_wanderdistance", 1 )

	--- Stun Settings ---

	if Creator:GetInfoNum( "dbd_killer_stunenabled", 1 ) == 0 then self.StunAllowed = false end
	if Creator:GetInfoNum( "dbd_killer_allowblast", 1 ) == 0 then self.AllowBlastStun = false end
	if Creator:GetInfoNum( "dbd_killer_allowgeneral", 1 ) == 0 then self.AllowGeneral = false end

	self.GeneralDamageTres = Creator:GetInfoNum( "dbd_killer_generaldmgtres", 1 )
	self.GeneralDamageChance = Creator:GetInfoNum( "dbd_killer_generaldmgchance", 1 )

	---------------

	if Creator:GetInfoNum( "dbd_killer_cankickdoors", 1 ) == 1 then self.CanKickDoors = true else self.CanKickDoors = false end
	
	if Creator:GetInfoNum( "dbd_killer_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	if Creator:GetInfoNum( "dbd_killer_climb", 1 ) == 0 then self.ClimbLedges = false else self.ClimbLedges = true end
	
	if Creator:GetInfoNum( "dbd_killer_checklockers", 1 ) == 0 then self.UseLockers = false else self.UseLockers = true end

	if Creator:GetInfoNum( "dbd_killer_wipelimit", 1 ) == 0 then self.WipeLimit = false else self.WipeLimit = true  end
	
	self.PowerMoveMulti = Creator:GetInfoNum( "dbd_executioner_powermovemulti", 1 )
	self.TrailRegenRate = Creator:GetInfoNum( "dbd_executioner_trailregenrate", 1 )
	self.TrailRegenAmount = Creator:GetInfoNum( "dbd_executioner_trailregenamount", 1 )
	self.TrailDamage = Creator:GetInfoNum( "dbd_executioner_traildamage", 1 )
	self.TrailDamageRate = Creator:GetInfoNum( "dbd_executioner_traildamagerate", 1 )
	self.Lifespan = Creator:GetInfoNum( "dbd_executioner_traildecaytime", 1 ) 
	self.MaxTrailCharges = Creator:GetInfoNum( "dbd_executioner_maxtrailcharges", 1 ) 
	self.SpikeDamage = Creator:GetInfoNum( "dbd_executioner_spikedamage", 1 ) 
	self.SpikeReps = Creator:GetInfoNum( "dbd_executioner_spikereps", 1 )
	self.TormentTime = Creator:GetInfoNum( "dbd_executioner_tormentduration", 1 )
	self.TormentMeleeAdd = Creator:GetInfoNum( "dbd_executioner_tormentmeleedamageadd", 1 ) 
	self.TormentMeleeRegain = Creator:GetInfoNum( "dbd_executioner_tormentmeleehealthregain", 1 ) 
	self.TormentSpikeAdd = Creator:GetInfoNum( "dbd_executioner_tormentspikedamageadd", 1 ) 
	self.TormentSpikeRegain = Creator:GetInfoNum( "dbd_executioner_tormentspikehealthregain", 1 ) 
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_executioner_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_executioner_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_executioner_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_executionerr_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_executionerr_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_executioner_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,2))
	self:SetBodygroup(1,math.random(0,2))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/executioner_wep"..math.random(1,4)..".mdl")
	end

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
	
	if event == "DBDLocker.OpenFast" then
	self:EmitSound("dbd/lockerent/open"..math.random(1,2)..".mp3",90,100)
	end
	if event == "DBDLocker.CloseFast" then
	self:EmitSound("dbd/lockerent/squeak"..math.random(1,2)..".mp3",90,100)
	end
	if event == "DBDLocker.Slam" then
	self:EmitSound("dbd/lockerent/closefast.mp3",90,100)
	end
	if event == "DBDLocker.CloseSlow" then
	self:EmitSound("dbd/lockerent/closeslow.mp3",90,100)
	end
	
	if event == "DBDLocker.Stinger" then
	self:EmitSound("dbd/lockerent/stinger.mp3",90,100)
	end
	
	if event == "DBDLocker.Attack" then
	self:EmitSound("dbd/lockerent/wood"..math.random(1,4)..".mp3",90,100)
	end
end

function ENT:SetWeaponModel()
end
------------------------------------------------    
function ENT:OnIdle()
	if IsValid(self.Locker) then
	local attach = self.Locker:GetAttachment(6)
	self.SearchingLocker = true
	self:GoTo(attach.Pos,1,function() if CurTime() > self.CancelLockerSearchCD  then return false end end)
	else
	
		if CurTime() > self.LockerCD and self.UseLockers == true then
		self.LockerCD = CurTime() + math.random(4,8)
		self:FindLocker()
		
		
			if IsValid(self.Locker) then
			local attach = self.Locker:GetAttachment(6)
				self.SearchingLocker = true
				self:GoTo(attach.Pos,1,function() if CurTime() > self.CancelLockerSearchCD  then return false end end)
				debugoverlay.Sphere(attach.Pos, 25, 8, Color( 125, 255, 255 ),true )
			end
	
		elseif CurTime() > self.RandomPlayerCD then
	
		self:PickRandomPatrolPlayer()
	
		else
	
		self:AddPatrolPos(self:RandomPos(self.WanderDist))
		self.GiveUpPatrolCD = CurTime() + math.random(6,10)
	
		end
	end
end
------------------------------------------------
function ENT:PickRandomPatrolPlayer()
	if self.SearchingLocker == false then

		local tbl = {}
		for k,v in RandomPairs(player.GetAll()) do
			table.insert(tbl,v)
		end
		
		if table.Count(tbl) != 0 then
		local lockcd = math.Round(self.LockerCD-CurTime(),0)
		self.LockerCD = CurTime() + lockcd + 3
		self.RandomPlayerCD = CurTime() + math.random(12,24)
		self.GiveUpPatrolCD = CurTime() + math.random(8,14)
		local ppos = tbl[1]:DrG_RandomPos(350,650)
		self:AddPatrolPos(ppos)
		 debugoverlay.Sphere(ppos, 25, 8, Color( 255, 125, 255 ),true )
		else
		self:AddPatrolPos(self:RandomPos(self.WanderDist))
		self.GiveUpPatrolCD = CurTime() + math.random(6,10)
		end
	
	end
end
------------------------------------------------    
function ENT:FindLocker()
	if !self:HasEnemy() and self.UseLockers == true then
		if table.Count(ents.FindByClass("prop_vehicle_prisoner_pod")) != 0 then
		for k,v in RandomPairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
			if CurTime() > self.FindCD and v:GetPos():Distance(self:GetPos()) < 800 and v:GetNWBool('DBDLocker_Targeted',false) != true and v:GetNWBool('DBDLocker_RecentlySearched',false) != true then
			local randomcd = math.random(10,15)
			self.FindCD = CurTime() + 1
			self.LockerCD = CurTime() + randomcd + 2
			self.Locker = v
			
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())
			self.CancelLockerSearchCD = CurTime() + randomcd
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			end
		end
		else
		self.LockerCD = CurTime() + 6
	end
	end
end
------------------------------------------------
function ENT:LockerSearchExpired()
	if self:HasEnemy() || CurTime() > self.CancelLockerSearchCD || !IsValid(self.Locker) then
	return true
	else
	return false
	end
end
------------------------------------------------    
function ENT:CancelLockerSearchChecks()
	if self:LockerSearchExpired() and self.SearchingLocker == true  then
	self:CancelLockerSearch()
	self.Locker = nil
	end
end
------------------------------------------------ 
function ENT:CancelLockerSearch()
	self.LockerCD = CurTime() + math.random(4,6)
	self.SearchingLocker = false
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
end
------------------------------------------------------------------------------------------------
function ENT:OpenTargetedLocker()
	if self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
		if self.Locker:GetPos():Distance(self:GetPos()) < 80 and self.Locker:Visible(self) then
			self:CancelLockerSearch()
			self:OpenLocker(self.Locker)
			self.Locker = nil
		end
	
	end
end
function ENT:IsViableLockerVictim(lock)
	
	if IsValid(lock:GetDriver()) and GetConVarNumber("ai_ignoreplayers") == 0 then
	return true
	else
	return false
	end

end
------------------------------------------------------------------------------------------------
function ENT:OpenLocker(lock)
		if lock:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		self.MeleeCD = CurTime() + 3
		self:EndPower()
		self.IsKicking = true
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:Custom_PlaySequence("SearchAttack")
		lock:SearchFound(self)		
		else
		self:Custom_PlaySequence("Search")
		lock:SearchEmpty(self)
		end
		
		timer.Simple(3,function() if IsValid(self) then
		self.IsKicking = false
		end end)

		end
end
------------------------------------------------    
function ENT:OnReachedPatrol()
    if self.SwordDown == true then
	self:Wait(0.1)
	else
	self:Wait(math.random(1, 2))
	end
end  
------------------------------------------------    
function ENT:OnChaseEnemy(enemy)
end
------------------------------------------------    
function ENT:OnSpawn()
 	
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(6,7)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/executioner/breath"..math.random(1,2)..".wav" )
	self.BreathSound:SetSoundLevel(70)
	self.BreathSound:PlayEx(0.6,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/executioner/breath"..math.random(3,4)..".wav" )
	self.BreathSound:SetSoundLevel(70)	
	self.BreathSound:PlayEx(0.6,100)
	self.BreathCD = CurTime() + math.random(6,7)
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
	if navmesh.IsLoaded() then
	local stucktrace = util.TraceHull( {
	start = self:GetPos(),
	endpos = self:GetPos() + self:GetUp()*50,
	filter = self,
	mins = Vector( -2, -2, 3 ),
	maxs = Vector( 2, 2, 47 ),
	mask = MASK_SHOT_HULL
} ) 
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
	self.StuckCharges = 0
	
	local dir = math.random(-44,44)
	self:SetPos(nav:GetClosestPointOnArea(self:GetPos()) + self:GetRight()*dir )
	self:ClearStuck()
	else return
	end
	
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
	self:DBDNetwork_Values()
	if !self:IsAIDisabled() then
	self:CreateTrail()
	self:RandomWander()
	self:GainCharges()
	self:FindTormentedEnemies()
	self:ConstantlyFaceEnemyPower()
	self:DragSounds()

	
	if self:IsPossessed() and self.SwordDown == true then
	local ply = self:GetPossessor()
	if ply:KeyDown(IN_BACK)
	then
	self:PossessionMoveForward()
	self:PossessionFaceForward()
	end
	
	end

	end
end
------------------------------------------------   
function ENT:DBDNetwork_Values()

	----------- Status ------------

	self:SetNWBool('DBDExecutioner_SwordDown',self.SwordDown)
	self:SetNWInt('DBDExecutioner_Charges',self.TrailCharges)
	self:SetNWInt('DBDExecutioner_MaxCharges',self.MaxTrailCharges)
	self:SetNWInt('DBDExec_DispCD',self.DisplayCD)

	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.SwordDown then
	local ply = self:GetPossessor()
	local door = self:GetNWEntity('DBDNB_DoorEntity',nil)

	local doortbl = {
	prop_door_rotating = true,
	prop_door = true }
	
	local doortbl2 = {
	func_door = true,
	func_door_rotating = true }
	
	if IsValid(door) then
		if  door:GetClass() != "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and self.IsKicking == false then
			for k,v in pairs(ents.FindInSphere(self:GetPos(),111)) do
			if doortbl[v:GetClass()] || doortbl[v:GetClass()] then

			if self:IsDoorLocked(v) == false then
			self.DoorCheckCD = CurTime() + 1.5
			
			if !self:DoorIsOpen(v) then
				
			v:Fire("Use",self,0,self,self)
			else
			v:Fire("Close",self,0,self,self)
			end
			
			
			else
			self.OpenCD = CurTime() + 3
			self.DoorCheckCD = CurTime() + 1.5


			if !self.CanKickDoors then return end
    self:KickOpenDoor(v)
			end
		end
		
		if door:GetClass() == "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.LockerCD and !self:IsMeleeBusy() then
		self:OpenLocker(door)
		
		end
		

	end

end
		
	end

		
		local startpos = self:GetShootPos() + self:GetUp()*10
		local endpos2 = startpos + ply:GetAimVector()*75
		local doortbl = {
		prop_door_rotating = true,
		prop_door = true,
		func_door_rotating = true,
		func_door = true,
		prop_vehicle_prisoner_pod = true}
	
			local tr = util.TraceLine( {
				start = startpos,
				endpos = endpos2,
				filter = self,
				mask = MASK_PLAYERSOLID})
				
				local ent = tr.Entity
				if IsValid(ent) and self:IsViableDoor(ent,doortbl) then
				self:SetNWBool('DBDNB_DoorEntity',ent)
				else
				self:SetNWBool('DBDNB_DoorEntity',"NONE")
				end
		end
		
	end
------------------------------------------------
function ENT:IsViableDoor(door,doortbl)
		if doortbl[door:GetClass()] then return true else return false end
end
------------------------------------------------   
function ENT:DragSounds()
	if self:IsMoving() and self:IsOnGround() then

	if self.SwordDown == false and CurTime() > self.DragCD then
	
	self.DragCD = CurTime() + 0.12
	
	self:EmitSound("dbd/executioner/drag"..math.random(1,4)..".wav",70,100)
	
	end
	end
	
	if self.SwordLoop then
	if self:IsMoving() then
	self.SwordLoop:ChangeVolume(1,0.25)
	else
	self.SwordLoop:ChangeVolume(0,0.25)
	end
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:PossessorMeleeCode()
	self:PrepareMeleeAttack()
	self:DoMeleeDamage()
	self:CancelMeleePossessor()
	self:OpenDoors()
	self:SearchForLockedDoor()
	self:MissMeleeAttack()
	self:BloodLust()
	self:FootstepSurfaceCode()
	self:DoEnemyPoseParameters()
	self:PrepareTrailPatrol()
	self:PrepareTrailEnemy()
	self:DoRangeAttackAI()
	self:ForceEndTrailEmpty()
	self:PossessorPowerCode()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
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
function ENT:PossessorPowerCode()
	if self:IsPossessed() and self.HasPower == true then
	local ply = self:GetPossessor()
	
	
	if self.SwordDown == false and !self:IsMeleeBusy() and ply:KeyDown(IN_ATTACK2) and self.TrailCharges != 0 and CurTime() > self.ButtonCD and CurTime() > self.StartPowerCD then
	self.ButtonCD = CurTime() + 0.65
	self.PossessionMovement = POSSESSION_MOVE_FORWARD
	self:StartPower()
	end
	
	if self.SwordDown == true and !self:IsMeleeBusy() and !ply:KeyDown(IN_ATTACK2) and self.TrailCharges != 0 and CurTime() > self.ButtonCD then
	self.ButtonCD = CurTime() + 0.65
	self:AddGesture(ACT_RANGE_ATTACK2_LOW,false)
	self:EndPower()
	end
	
	if self.SwordDown == true and !self:IsMeleeBusy() and ply:KeyDown(IN_ATTACK) and self.TrailCharges != 0 and CurTime() > self.ButtonCD and CurTime() > self.TrailCreateCD then
	self.ButtonCD = CurTime() + 0.65
	self:DoRangeAttack()
	
	end

	

	
	end
end
------------------------------------------------   
function ENT:DoRangeAttackAI()
	if self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self.SwordDown == true and self.TrailCharges != 0 and CurTime() > self.RangeAttackCD and self:IsOnGround() then
	local Enemy = self:GetEnemy()
	if Enemy:GetPos():Distance(self:GetPos()) < self.DoRangedAttackDist + self.SpikeReps*8 then
	self.RangeAttackCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self.RangeAttacking = true
	timer.Simple(0.5,function() if IsValid(self) and self.RangeAttacking == true then
	self:DoRangeAttack()
	end end)
	end end
end
------------------------------------------------   
function ENT:DoRangeAttack()
	self.OpenCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self:ReactInCoroutine(function(self)
	if !self:IsPossessed() then
		if IsValid(self:GetEnemy()) then
		self:FaceInstant(self:GetEnemy())
		end
	else
	self:GetPossessor():SetEyeAngles(self:EyeAngles())
	end
	end)
	self.RangeAttacking = true
	self:Custom_PlaySequence("RangeAttack",1.8)
	self:EndPower()
	self.MeleeCD = CurTime() + 1.5
	self.StartPowerCD = CurTime() + 1.5
	self.RangeAttackCD = CurTime() + 3
	self:CreateSpikeEntities()
	self:Custom_StopSound(self.RangeAttackSound)
	self.RangeAttackSound = CreateSound(self,"dbd/executioner/rangeswing1.wav")
	self.RangeAttackSound:SetSoundLevel(80)
	self.RangeAttackSound:PlayEx(0.45,math.random(95,105))
	timer.Simple(0.75,function() if IsValid(self) then self.RangeAttacking = false 
	if self.HitSuccessful == true then
	self:EmitSound("dbd/executioner/hitconfirm.wav",100,math.random(90,110))
	end
	
	self.HitSuccessful = false
	
	end end)
end
------------------------------------------------   
function ENT:CreateSpikeEntities()
	
	self.SpikeDistance = 45
	local enttimer = "Entity_DBDSpike"..self:EntIndex().."Timer"
				timer.Create(enttimer, 0.020, self.SpikeReps, function()
					if IsValid(self) and self.RangeAttacking == true then
					local spike = ents.Create("executioner_spikedbd")
					local spike2 = ents.Create("executioner_spikedbd")
					local spike3 = ents.Create("executioner_spikedbd")
					local trail = ents.Create("executioner_trailspikesdbd")
					local distadd = self.SpikeDistance + 125
					trail:SetPos(self:GetPos() + self:GetUp()*100 + self:GetForward()*distadd)
					trail:SetAngles(self:GetAngles())
					spike:SetPos(self:GetPos() + self:GetUp()*100 + self:GetForward()*distadd)
					spike:SetOwner(self)
					spike2:SetPos(self:GetPos() + self:GetUp()*100 + self:GetForward()*self.SpikeDistance + self:GetRight()*30)
					spike2:SetOwner(self)
					spike3:SetPos(self:GetPos() + self:GetUp()*100 + self:GetForward()*self.SpikeDistance + self:GetRight()*-30)
					spike3:SetOwner(self)
		
					spike:Spawn()
					spike2:Spawn()
					spike3:Spawn()
					trail:Spawn()
					
					self.SpikeDistance = self.SpikeDistance + self.SpikeDistanceAdd
					else 
						timer.Remove(enttimer)
					end					
				 end)
				 
	timer.Simple(1,function() if IsValid(self) and self.RangeAttacking == true then
	self.RangeAttacking = false
	end end)

end
------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	end
end
------------------------------------------------   
function ENT:FindTormentedEnemies()
	if !self:HasEnemy() and !self:IsPossessed() and CurTime() > self.TormentSearchCD then
	for k,v in pairs(self:EnemiesInCone(260, self.TormentSearchDist)) do
	
	if self:IsViable(v) and v:GetNWBool('DBDTrail_Tormented',false) != true then
	
	self:SpotEntity(v)
	
	end
	
	
	
	
	end
	end
end
------------------------------------------------   
function ENT:GainCharges()
	if self.SwordDown == false and CurTime() > self.TrailRegenCD and !self:IsMeleeBusy() then
	self.TrailRegenCD = CurTime() + self.TrailRegenRate
	self.TrailCharges = math.min(self.MaxTrailCharges, self.TrailCharges + self.TrailRegenAmount)
	
	end
end
------------------------------------------------   
function ENT:RandomWander()
	if self.SwordDown == true and CurTime() > self.AIRandomWanderCD and !self:HasEnemy() then
	local pos = self:DrG_RandomPos(self.WanderDist)
	if pos:Distance(self:GetPos()) < 1000 then
	self.AIRandomWanderCD = CurTime() + math.random(3,6)
	self:GetPath():Invalidate()
	self:AddPatrolPos(pos)
	end


	
	end


end
------------------------------------------------  
function ENT:PrepareTrailPatrol()
	if self.HasPower == true and !self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self.SwordDown == false and self.TrailCharges > self.MaxTrailCharges*0.65 and CurTime() > self.StartPowerCD then
	
	self:StartPower()
	end
end
------------------------------------------------  
function ENT:PrepareTrailEnemy()
	if self.HasPower == true and self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self.SwordDown == false and self.TrailCharges > self.MaxTrailCharges*0.12 and CurTime() > self.StartPowerCD and CurTime() > self.RangeAttackCD and self:IsOnGround() then
	local Enemy = self:GetEnemy()
	if Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist*1.1 and Enemy:GetPos():Distance(self:GetPos()) < self.AIMinStartTrailEnemyDist then
	self:StartPower()
	end end
end
------------------------------------------------   
function ENT:ConstantlyFaceEnemyPower()
	if self:HasEnemy() and !self:IsPossessed() and self.SwordDown == true and CurTime() > self.RangeAttackCD then
local Enemy = self:GetEnemy()
	if Enemy:GetPos():Distance(self:GetPos()) < self.DoRangedAttackDist then
	self:ReactInCoroutine(function(self)
	if IsValid(self:GetEnemy()) then
	self:FaceInstant(self:GetEnemy())
	end
	end)
	end
	end
end
------------------------------------------------
function ENT:StartPower()
	self.RangeAttackCD = CurTime() + 1
	self.StartPowerCD = CurTime() + 1
	self.SwordDown = true
	self.CanMelee = false
	self.AIRandomWanderCD = CurTime() + math.random(3,6)
	self:AddGesture(ACT_RANGE_ATTACK1_LOW,false)
	self.WalkAnimation = ACT_RUN_AIM
	self.RunAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.TrailCreateCD = CurTime() + 0.5
	self.TrailSound = CreateSound(self,"dbd/executioner/trailstart.wav")
	self.TrailSound:SetSoundLevel(80)
	self.TrailSound:PlayEx(0.15,100)
	self.RunSpeed = self.DefaultRunSpeed*self.PowerMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.PowerMoveMulti

	timer.Simple(0.5,function() if IsValid(self) then 	
	self:RemoveGesture(ACT_RANGE_ATTACK1_LOW) 
	if self.SwordDown == true then
	self.SwordLoop = CreateSound(self,"dbd/executioner/swordloop.wav")
	self.SwordLoop:SetSoundLevel(80)
	self.SwordLoop:PlayEx(0.25,100)
	end
	
	end end)
end
------------------------------------------------  
function ENT:ForceEndTrailEmpty()
	if self.SwordDown == true and self.TrailCharges == 0 then
	self:AddGesture(ACT_RANGE_ATTACK2_LOW,false)
	self:EndPower()
	timer.Simple(0.5,function() if IsValid(self) then self:RemoveGesture(ACT_RANGE_ATTACK2_LOW) end end)
	end
end
------------------------------------------------
function ENT:EndPower()
	self.TrailRegenCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1
	self.CanMelee = true
	self.SwordDown = false
	self:Custom_StopSound(self.SwordLoop)
	self:RemoveGesture(ACT_RANGE_ATTACK1_LOW)
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.TrailCreateCD = CurTime() + 0.5
	self.PossessionMovement = POSSESSION_MOVE_8DIR
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	timer.Simple(0.5,function() if IsValid(self) then self:RemoveGesture(ACT_RANGE_ATTACK2_LOW) end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateTrail()
	if self.SwordDown == true and !self:IsClimbing() and self:IsOnGround() and CurTime() > self.TrailCreateCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),33)) do if v:GetClass() == "executioner_traildbd" then return end end
	
	local trail = ents.Create("executioner_traildbd")
	trail:SetPos(self:GetPos() + self:GetUp()*2 + self:GetRight()*5)
	trail:SetOwner(self)
	trail:SetAngles(self:GetAngles())
	trail.TrailDamage = self.TrailDamage
	trail:Spawn()
	trail:DecayCode(self.Lifespan)
	self.TrailCharges = math.max(0,self.TrailCharges - 1)
	self:EmitSound("dbd/executioner/friction"..math.random(1,4)..".wav",60,100)

end end
------------------------------------------------   
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true then
	return true
	else
	return false
	end
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() and self.CanMelee == true then
	
	local ply = self:GetPossessor()

      if self.IsKicking == false and self.IsMeleeAttacking == false and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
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

		return door:GetInternalVariable( "m_toggle_state" ) == 0

	elseif ( doorClass == "prop_door_rotating" ) then

		return door:GetInternalVariable( "m_eDoorState" ) ~= 0

	else

		return false

	end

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
    
    if CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then
        for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,65)) do
    
            ---- func doors ----
            if doortbl2[v:GetClass()] then
                self.DoorCheckCD = CurTime() + 0.1
                
                v:SetCollisionGroup(1)
                timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
                
                if self:IsDoorLocked(v) then
                    if !self.CanKickDoors then return end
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CanUseLockedDoor()
	if !self:IsPossessed() then
	return true
	end

	if self:IsPossessed() then
	if self:GetPossessor():KeyDown(IN_JUMP) then
	return true
	end end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SearchForLockedDoor()
	local doortbl = {prop_door_rotating = true,prop_door = true,func_door = true, func_door_rotating = true}
	if CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,30))
	
	do 
	if CurTime() > self.DoorCheckCD and  doortbl[v:GetClass()] and self:IsDoorLocked(v) == true and !self:DoorIsOpen(v) and self:CanUseLockedDoor() then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),111)) do
	if doortbl[v:GetClass()] || doortbl[v:GetClass()] then
	if !self.CanKickDoors then return end
    self:KickOpenDoor(v)
	end end
	end
	
	end
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:KickOpenDoor(v)  
	local drprp = ents.Create("prop_physics")
	local cb = v:GetCollisionBounds()*0.5
	local skin = v:GetSkin()
	self.MeleeCD = CurTime() + 3
	self.StartPowerCD = CurTime() + 3
	self:EndPower()
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	self.IsKicking = false 
				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()
				drprp:SetSkin(skin)
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				timer.Simple(1,function() if IsValid(drprp) then drprp:Remove() end end)
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				v:Remove()
	end end)
end
------------------------------------------------   
function ENT:CancelMeleePossessor()
	if IsValid(self:GetPossessor()) then
	
	local ply = self:GetPossessor()
	
	if self.IsMeleeAttacking == true and !ply:KeyDown(IN_ATTACK) and CurTime() > self.MeleeDamageCD then
	
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/executioner/swing"..math.random(1,3)..".wav",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:DoPropDamage()
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.IsMeleeAttacking == false and self.IsKicking == false and self.CanMelee == true and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end

function ENT:StartMeleeAttack()
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.OpenCD = CurTime() + self.LungeTime + 0.5
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/executioner/swordarm1.wav",80,100)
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
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.StartPowerCD = CurTime() + 2.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoPropDamage()
	self:EmitSound("dbd/executioner/swing"..math.random(1,3)..".wav",80,100)
	end
end
------------------------------------------------   
function ENT:DoMeleeDamage()
	if self.IsMeleeAttacking == true and CurTime() > self.MeleeDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	if self:Disposition(v) == D_HT then
	
	self:DoMeleeDamageCode(v)

	end	
	end
	end
	end
end
------------------------------------------------
function ENT:NoWipeLimit(v) 
	if self.WipeLimit and  v:Health() > self.MeleeDamage then return true
	else return false
	end
end
------------------------------------------------
function ENT:WeaponSwingEffect()
	local trail = util.SpriteTrail( self, 3, Color( 255, 255, 255 ), false, 1, 0.5, 0.5, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	timer.Simple(0.5,function() if IsValid(trail) and IsValid(self) then trail:Remove() end end)

end
------------------------------------------------
function ENT:DoMeleeDamageCode(v)
	if self:NoWipeLimit(v) then
	self.WipeTime = 2.55
	self.WipeGest = ACT_RELOAD_LOW

	else
	self.WipeTime = 2.55
	self.WipeGest = ACT_MELEE_ATTACK2
	end
	
	local cds = self.WipeTime + 0.15

	self:DoPropDamage()
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.StartPowerCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/executioner/swing"..math.random(1,3)..".wav",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	local dmg2 = DamageInfo()

	dmg2:SetDamage(self.TormentMeleeAdd)
	dmg2:SetAttacker(self)
	dmg2:SetDamageType(DMG_SLASH)
	dmg2:SetInflictor(self)
	
	if v:GetNWBool('DBDTrail_Tormented',false) == true then
	v:TakeDamageInfo(dmg2)
	self:SetHealth(math.min(self:GetMaxHealth(),self:Health() + self.TormentMeleeRegain))
	end
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self.ImpactSoundCD = CurTime() + 0.25
	self:EmitSound("dbd/executioner/swordimpact"..math.random(1,3)..".wav",80,100)	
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
function ENT:AllowGenericDmgStun(dmg, hitgroup)
	if self.AllowGeneral == false then return false else
	local chance = math.random(self.GeneralDamageChance,100)
		if chance >= 90 and dmg:GetDamage() >= self.GeneralDamageTres and dmg:GetDamageType() != DMG_BLAST then return true end
	end
end
------------------------------------------------
function ENT:ShouldStun(dmg, hitgroup)
	if self.StunAllowed == false then return false else
	if dmg:GetDamageType() == DMG_CRUSH || (dmg:GetDamageType() == DMG_BLAST and self.AllowBlastStun) || self:AllowGenericDmgStun(dmg) == true then return true end
	end
end
------------------------------------------------  
function ENT:OnTookDamage(dmg, hitgroup) 

	if self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false then
	self.RangeAttacking = false
	self.StunCD = CurTime() + 6
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()

	self:StopCustomSounds()
	self:StunSoundCode()
	self:EndPower()
	self.MeleeCD = CurTime() + 2.3
	self.StartPowerCD = CurTime() + 2.3
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3


	
	end
end
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/executioner/stun"..math.random(1,2)..".wav" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/executioner/stun"..math.random(3,5)..".wav" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.SwordLoop)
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
end------------------------------------------------
 function ENT:OnLastEnemy(ent)
	self.GiveUpPatrolCD = CurTime() + 5
	self.RandomPlayerCD = CurTime() + math.random(15,25)
	self.RunSpeed = self.RunSpeed - self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed - self.BloodlustSpeedAdd*self.BloodLustLevel
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	
	-------- Locker Actions ----------------
		if ent:IsPlayer() and ent:InVehicle() then
		local veh = ent:GetVehicle()
		if ent:Visible(self) then
		
			self:HuntPlayerLockerVisible(ent,veh)
		
		else
		self:HuntPlayerLockerGuess(ent,veh)
		end
		
	end
	
end
------------------------------------------------
 function ENT:HuntPlayerLockerVisible(ent,veh)
	if veh:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		local cancelcd = math.random(7,10)
			self.CancelLockerSearchCD = CurTime() + cancelcd
			self.GiveUpPlayerLockerCD = CurTime() + cancelcd
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			
			self.OpenCD = CurTime() + 2
			self.FindCD = CurTime() + 1
			self.LockerCD = CurTime() + 6
			
			self.Locker = veh
			self.SearchingLocker = true
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())

			
			local attach = veh:GetAttachment(6)
			self:RemovePatrol(self:GetPatrol())
			self:CallInCoroutine(function() self:GoTo(attach.Pos,1,function() if CurTime() > self.CancelLockerSearchCD  then return false end end) end)
			debugoverlay.Sphere(attach.Pos, 25, 8, Color( 125, 255, 255 ),true )
	end
end
 ------------------------------------------------
 function ENT:HuntPlayerLockerGuess(ent,veh)
	if veh:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		if table.Count(ents.FindByClass("prop_vehicle_prisoner_pod")) != 0 then
		for k,v in RandomPairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
			if v:GetPos():Distance(ent:GetPos()) < 600 and v:GetNWBool('DBDLocker_Targeted',false) != true then
			self.FindCD = CurTime() + 1
			self.Locker = v
			
			self.OpenCD = CurTime() + 2
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())
			self.CancelLockerSearchCD = CurTime() + 10
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			end
		end
	
		else
		self.LockerCD = CurTime() + 6
	end
	end
end

end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)