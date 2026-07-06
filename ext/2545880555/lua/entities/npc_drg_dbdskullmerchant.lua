if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Skull Merchant"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/skullmerchant_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 72)
ENT.BehaviourType = AI_BEHAV_BASE
ENT.HeadModel = nil
-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 0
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
ENT.SpotDuration = 10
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

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDSKULLMERCHANT"}
ENT.Frightening = true
ENT.Teamed = false
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --
ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 64
ENT.StepHeight = 25
ENT.MaxYawRate = 900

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
ENT.SightFOV = 150
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.DroneProp = nil
ENT.PlacingDrone = false
ENT.MovingToTarget = false
ENT.Viewing = false
ENT.ViewEnt = nil
ENT.ScannerModel = nil
ENT.AIDronePlaceT = Vector(0,0,0)
ENT.DroneAnimTime = 0
ENT.ProcCD = 0

---------- Customizable ----------
ENT.ExposeDamageAdd = 50
ENT.MaxDrones = 6
ENT.Drones = 6
ENT.DetectScale = 1
ENT.TrackerDuration = 45
ENT.ActiveDuration = 20
ENT.ExposeDur = 30
ENT.BuildRate = 4

ENT.DroneCD = 0
ENT.PowerCD = 0

ENT.Radar = false
ENT.RadarAnim = false
ENT.RadarAnimTime = 0
ENT.RadarCD = 0
ENT.AIRadarCD = 0
ENT.ActivateCD = 0
ENT.DetectCD = 0
ENT.ButtonCD = 0
ENT.AIRadarTime = 0
ENT.RadarSlow = true
ENT.DroneSlow = true
ENT.RadarSlowMulti = 0.70
ENT.DroneSlowMulti = 0.70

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

ENT.AttackSet = 1
ENT.AttackSoundCD = 0
ENT.AttackSound = nil

ENT.KInstinctSnd = nil
ENT.ImpactSoundCD = 0
ENT.NFPKICD = 0
-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 0, 35),
    distance = 100
  },
  {
    offset = Vector(12, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.CanJump == true then
      	self:Jump(64)
	end
    end
  }}
  } 
if SERVER then
	
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)

	self.MeleeCD = CurTime() + 1
	self.PowerCD = CurTime() + math.random(1,2)
	self.DroneCD = CurTime() + 0.8
	self.AIRadarCD = CurTime() + math.random(7,16)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	
	for k,v in pairs(player.GetAll()) do
		v:SpectateEntity(self)
	end

	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/skullmerchant_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

	self.ScannerModel = ents.Create("prop_physics")

	self.ScannerModel:SetModel("models/dbd/sm_scanner.mdl")
	self.ScannerModel:SetNoDraw(true)
	self.ScannerModel:SetParent(self)
	self.ScannerModel:AddEffects(EF_BONEMERGE)
	self.ScannerModel:SetPos(self:GetPos())

	self.HeadModel = ents.Create("prop_physics")
	
	self.HeadModel:SetModel("models/dbd/heads/skullmerchant/skullmerchant_head1.mdl")
	self.HeadModel:SetParent(self)
	self.HeadModel:AddEffects(EF_BONEMERGE)
	self.HeadModel:SetPos(self:GetPos())

	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()

	end end)

end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetMoveRate(num)
	self.RunAnimRate = num
	self.WalkAnimRate = num
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetMoveAnim(anim)
	self.RunAnimation = anim
	self.WalkAnimation = anim
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetMoveSpeed(speed)
	self.RunAnimRate = speed
	self.WalkAnimRate = speed
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()
	self:SetBodygroup(1,1)
	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

    for _, ply in ipairs(player.GetAll()) do
        if ply:IsListenServerHost() and ply:GetInfoNum( "dbd_killer_useserver", 1 ) == 1 then
            Creator = ply
        end
    end

	self.MeleeDamage = Creator:GetInfoNum( "dbd_skullmerchant_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_skullmerchant_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_skullmerchant_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_skullmerchant_speed", 1 )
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


	if Creator:GetInfoNum( "dbd_skullmerchant_radarslow", 1 ) == 0 then self.RadarSlow = false else self.RadarSlow = true end
	self.RadarSlowMulti = Creator:GetInfoNum( "dbd_skullmerchant_radarslowmulti", 1 )
	if Creator:GetInfoNum( "dbd_skullmerchant_droneslow", 1 ) == 0 then self.DroneSlow = false else self.DroneSlow = true end
	self.DroneSlowMulti = Creator:GetInfoNum( "dbd_skullmerchant_droneslowmulti", 1 )

	self.ExposeDamageAdd = Creator:GetInfoNum( "dbd_skullmerchant_exposedmgadd", 1 )	
	self.MaxDrones = Creator:GetInfoNum( "dbd_skullmerchant_drones", 1 )	
	self.Drones = Creator:GetInfoNum( "dbd_skullmerchant_drones", 1 )	
	self.DetectScale = Creator:GetInfoNum( "dbd_skullmerchant_detectscale", 1 )	
	self.TrackerDuration = Creator:GetInfoNum( "dbd_skullmerchant_trackerdur", 1 )	
	self.ActiveDuration = Creator:GetInfoNum( "dbd_skullmerchant_activedur", 1 )	
	self.ExposeDur = Creator:GetInfoNum( "dbd_skullmerchant_exposedur", 1 )	
	self.BuildRate = Creator:GetInfoNum( "dbd_skullmerchant_buildrate", 1 )		
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_skullmerchant_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_skullmerchant_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_skullmerchant_randomc", 1 ) == 0 then

	self.HeadModel:SetModel(Creator:GetInfo( "dbd_skullmerchant_head", 1 ))
	self:SetModel(Creator:GetInfo( "dbd_skullmerchant_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_skullmerchant_weapon", 1 ))
	else 
	local randomtbl = {"skullmerchant_ref.mdl","skullmerchant_body2.mdl","skullmerchant_body3.mdl","skullmerchant_body4.mdl"}
	self.HeadModel:SetModel("models/dbd/heads/skullmerchant/skullmerchant_head"..math.random(1,4)..".mdl")
	self:SetModel("models/dbd/"..table.Random(randomtbl))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/skullmerchant_wep"..math.random(1,4)..".mdl")
	end

	self:SetCollisionBounds(
		Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
		Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
	)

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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetWeaponModel()
end
------------------------------------------------    
function ENT:OnIdle()

	if CurTime() > self.DroneCD and CurTime() > self.PowerCD and !self.Radar and !self:IsNearDrone(900) and self.Drones != 0 then
	self.DroneCD = CurTime() + 2.5
	self.PowerCD = CurTime() + 3
	self:PlaceDrone()
	end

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
	
		self:AddPatrolPos(self:RandomPos(self.WanderDist,self.WanderDist + 250))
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
		self.RandomPlayerCD = CurTime() + math.random(10,18)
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
		self.IsKicking = true
		self.MeleeCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self.RadarCD = CurTime() + 3
		self.DroneCD = CurTime() + 3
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
    self:Wait(math.random(1, 2))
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
	
	self.BreathCD = CurTime() + 1.5
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/skullmerchant/vo/breathin_"..math.random(1,15)..".mp3" )
	self.BreathSound:PlayEx(0.75,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/skullmerchant/vo/breathout_"..math.random(1,15)..".mp3" )
	self.BreathSound:PlayEx(0.75,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	
	end
	
	
	
	end
end
------------------------------------------------    
function ENT:DoAttackSound()
	if CurTime() > self.AttackSoundCD then
	
	if self.AttackSet == 1 and CurTime() > self.AttackSoundCD then
	
	self.AttackSoundCD = CurTime() + 1.5
	self.AttackSet = 2
	self.AttackSound = CreateSound( self, "dbd/skullmerchant/vo/attack_"..math.random(1,6)..".mp3" )
	self.AttackSound:PlayEx(0.8,100)
	self.AttackSound:SetSoundLevel(75)
	end
	
	if self.AttackSet == 2 and CurTime() > self.AttackSoundCD then
	
		self.AttackSoundCD = CurTime() + 1.5
		self.AttackSet = 1
		self.AttackSound = CreateSound( self, "dbd/skullmerchant/vo/attack_"..math.random(7,11)..".mp3" )
		self.AttackSound:PlayEx(0.8,100)
		self.AttackSound:SetSoundLevel(75)
		end

	end
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------------------------------------------------------
  function ENT:BehaveUpdate() 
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
	self:DBDNetworkValues()
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PlaceDrone()
	self.DroneAnimTime = CurTime() + 1.2
	self.StunCD = CurTime() + 1.2
	self.MeleeCD = CurTime() + 1.2
	self.DoorCheckCD = CurTime() + 1.2
	self.RadarDC = CurTime() + 1.2
	self.Drones = math.max(0,self.Drones - 1)
	self.PlacingDrone = true
	self.CanMelee = false
	self:AddGesture(ACT_ARM,true)
	self:SetMoveAnim(ACT_WALK)
	if self.DroneSlow then
		self.WalkSpeed = self.WalkSpeed * self.DroneSlowMulti
		self.RunSpeed = self.RunSpeed * self.DroneSlowMulti
	end
	timer.Simple(1.2, function() if IsValid(self) then
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunSpeed = self.DefaultRunSpeed
	self:SetMoveAnim(ACT_RUN)
	end end)
	self.DroneProp = ents.Create("prop_dynamic")
	self:DeleteOnRemove(self.DroneProp)
	self.DroneProp:SetModel("models/dbd/sm_dronenb_01.mdl")
	self.DroneProp:Spawn()
	self:EmitSound("dbd/skullmerchant/power/inspect_in_0"..math.random(1,6)..".mp3",70,math.random(95,105))
	self:EmitSound("dbd/skullmerchant/power/drone_transition.mp3",70,math.random(95,105))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetDronePropPos() ---- also using this to end drone place anims

	if self.PlacingDrone and CurTime() > self.DroneAnimTime then
		self.PlacingDrone = false
		self.CanMelee = true
		self:RemoveAllGestures()

		local drone = ents.Create("dbd_smdrone")
		drone:SetPos(self.DroneProp:GetPos() + self:GetForward()*-25 + self:GetRight()*5)
		drone:SetAngles(self:GetAngles())
		drone:SetOwner(self)
		drone.DetectScale = self.DetectScale
		drone.TrackerDuration = self.TrackerDuration
		drone.ActiveDuration = self.ActiveDuration
		drone.ExposeDur = self.ExposeDur
		drone.BuildRate = self.BuildRate

		drone:Spawn()



		if !self:IsPossessed() then
			drone:DoExpireTime()
		end

		if IsValid(self.DroneProp) then self.DroneProp:Remove() end


	end

	if IsValid(self.DroneProp) then
		local prop = self.DroneProp
		local atname = self:LookupAttachment("joint_HandLT_01")
		local attach = self:GetAttachment(atname)
		prop:SetPos(attach.Pos)
	end

end
------------------------------------------------   
function ENT:GetExposedCount() --- return the amount of enemies exposed
	local etbl = {}
	
	for k,v in pairs(ents.GetAll()) do

	 if v:GetNWInt('DBDNB_ExposeMeter') >= 97 then
	table.insert(etbl,v)
	 end
	end
	
	return table.Count(etbl)
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	self:SetNWInt('DBDSM_Drones',self.Drones)
	self:SetNWInt('DBDSM_ActivateCD',math.Round(self.ActivateCD-CurTime(),0))
	self:SetNWBool('DBDSM_Radar',self.Radar)
	self:SetNWBool('DBDSM_Viewing',self.Viewing)

	if self:IsNearDrone(651)  then
		self:SetNWBool('DBDSM_CanPlaceDrone',false)
	elseif  self.Drones !=0 then
		self:SetNWBool('DBDSM_CanPlaceDrone',true)
	end

	-------------- Killer Instinct Sound --------------------
	if self:GetExposedCount() != 0 and CurTime() > self.NFPKICD and self:IsPossessed() then
		local filter = RecipientFilter()
		local ply = self:GetPossessor()
		filter:AddPlayer(ply)

		self.NFPKICD = CurTime() + 0.65

		self:Custom_StopSound(self.KInstinctSnd)
		self.KInstinctSnd = CreateSound( self, "dbd/dredge/sfx/killer_instinct.mp3",filter )
		self.KInstinctSnd:SetSoundLevel(0)
		self.KInstinctSnd:PlayEx(1,100)

	end

	-------------- Drone Select ----------------

	if self.Radar and CurTime() > self.ProcCD and self:IsPossessed() then
	self.ProcCD = CurTime() + 0.1
		local ftbl = {}
		local ply = self:GetPossessor()
		local startpos = self:GetShootPos() + self:GetUp()*10
		local endpos1 = startpos + ply:GetAimVector()*9999
		for k,ent in pairs(ents.GetAll()) do
		if ent:GetClass() != "dbd_smdrone"  then
		table.insert(ftbl,ent)
		end
		end
	
		local trace = util.TraceHull({
			start = self:GetPos() + self:GetForward()*50 + self:GetUp()*125,
			endpos = endpos1,
			ignoreworld = true,
			filter = function( ent ) return ( ent:GetClass() == "dbd_smdrone" ) end,
			mins = Vector( -15, -15, -15 ),
			maxs = Vector( 15, 15, 15 )
			})
			
			if trace.Entity != nil then
			self:SetNWEntity('DBDSM_SelDrone',trace.Entity)
			else
			self:SetNWEntity('DBDSM_SelDrone',nil)
			end 
	
	end

	-------------- Door Button Pop up ---------
	if self:IsPossessed() then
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
function ENT:JumpClimbRestrictions()
	if !self:IsOnGround() or self:IsMeleeBusy() or self.PlacingDrone then
		self.CanJump = false
	else
		self.CanJump = true
	end
	if !self:IsOnGround() or self:IsMeleeBusy() or self.PlacingDrone then
		self.ClimbLedges = false
	else
		self.ClimbLedges = true
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:JumpClimbRestrictions()
	self:Ply_NFKillerInstinct()
	self:SetDronePropPos()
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
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:MeleeFaceEnemy()
	self:SetWeaponPoseParams()
	self:RadarAnimChecks()
	self:DetectTrackedEnemies()
	self:SMPossessorControls()

	if !self:IsPossessed() then
		self:AIPlaceDroneChase()
		self:AICheckRadar()
	end

	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:SMPossessorControls() 

	if self:IsPossessed() then

	local ply = self:GetPossessor()
	local seldrone = self:GetNWBool('DBDSM_SelDrone',nil)

	if ply:KeyDown(IN_ATTACK2) then
		if CurTime() > self.DroneCD and !self.Radar and !self:IsNearDrone(650) and self.Drones != 0 then
		self.DroneCD = CurTime() + 2
		self:PlaceDrone()
		end 
	end


	if !self:IsMeleeBusy() and  !self.IsKicking and !self.Radar and !self.PlacingDrone and CurTime() > self.RadarCD and !self:HasEnemy() and ply:KeyDown(IN_RELOAD) then

		self:StartRadarCheck()
		self.AIRadarCD = CurTime() + 0.5
		end
	
	if self.Radar and CurTime() > self.AIRadarCD and !ply:KeyDown(IN_RELOAD) then
	self:EndRadarCheck()
	end


	if self.Radar and IsValid(seldrone) and CurTime() > self.ButtonCD and ply:KeyDown(IN_ATTACK) and seldrone:GetOwner() == self then
	self.ButtonCD = CurTime() + 0.44
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,true)
	self:EmitSound("dbd/skullmerchant/power/radar_click.mp3",70,math.random(90,115))
	seldrone:DoRecall()
	end

	if self.Radar and IsValid(seldrone) and seldrone.Scouting and seldrone:GetNWBool('DBDDrone_Activated',false) == false and  CurTime() > self.ActivateCD and CurTime() > self.ButtonCD and ply:KeyDown(IN_ATTACK2) then
		self.ButtonCD = CurTime() + 0.44
		self.ActivateCD = CurTime() + 10
		self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,true)
		seldrone:ActivateSelf()
	end

end
end
------------------------------------------------   
function ENT:DetectTrackedEnemies() 
	if self.Radar and !self:HasEnemy() and CurTime() > self.DetectCD then

		for k,v in pairs(ents.GetAll()) do
			if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
				if self:Disposition(v) == D_HT and v:GetNWBool('DBD_BeingTracked',false) == true then
				self:SpotEntity(v)
				self.DetectCD = CurTime() + 1
				end
			end
		end
	end
end
------------------------------------------------   
function ENT:AICheckRadar() 
	if !self:IsMeleeBusy() and !self.IsKicking  and !self.Radar and !self.PlacingDrone and CurTime() > self.RadarCD and CurTime() > self.AIRadarCD and !self:HasEnemy() and !self:IsPossessed() then
		self:StartRadarCheck()
	end

	if self.Radar and CurTime() > self.AIRadarCD and !self:IsPossessed() then
		self:EndRadarCheck()
	end
end
------------------------------------------------   
function ENT:RadarAnimChecks()
	if self.RadarAnim and CurTime() > self.RadarAnimTime then
		if self.Radar then 
			self:RemoveAllGestures()
			self:AddGesture(ACT_IDLE_AIM_RELAXED,false)
			self.RadarAnim = false
		else
			self.ScannerModel:SetNoDraw(true)
			self:RemoveAllGestures()
			self.RadarAnim = false
		end
	end
end
------------------------------------------------   
function ENT:StartRadarCheck() 
	local seq = self:LookupSequence("K31_InspectRadar_IN")
	local dur = self:SequenceDuration( seq )
	self:EmitSound("dbd/skullmerchant/power/inspect_in_0"..math.random(1,6)..".mp3",70,math.random(90,115))
	self.CanMelee = false
	self.RadarCD = CurTime() + 1.5
	self.AIRadarCD = CurTime() + 1.7
	self.RadarAnimTime = CurTime() + dur
	self.DoorCheckCD = CurTime() + 1
	self.Radar = true
	self.RadarAnim = true
	self.WalkAnimation = ACT_WALK
	self.RunAnimation = ACT_WALK
	if self.RadarSlow == true then
		self.WalkSpeed = self.WalkSpeed * self.RadarSlowMulti
		self.RunSpeed = self.RunSpeed * self.RadarSlowMulti
	end
	self.ScannerModel:SetNoDraw(false)
	self:AddGesture(ACT_SIGNAL_LEFT,false)
end
------------------------------------------------   
function ENT:EndRadarCheck()
	local seq = self:LookupSequence("K31_InspectRadar_OUT")
	local dur = self:SequenceDuration( seq )
	self:EmitSound("dbd/skullmerchant/power/inspect_out_0"..math.random(1,5)..".mp3",70,math.random(90,115))
	self.MeleeCD = CurTime() + 1.5
	self.CanMelee = true
	self.Radar = false
	self.RadarCD = CurTime() + 1.5
	self.DroneCD = CurTime() + 1.5
	self.RadarAnimTime = CurTime() + dur
	self.AIRadarCD = CurTime() + math.random(8,24)
	self.RadarAnim = true
	timer.Simple(1.5,function() if IsValid(self) then
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunSpeed = self.DefaultRunSpeed
	end end)
	self:RemoveGesture(ACT_IDLE_AIM_RELAXED)
	self:SetNWEntity('DBDSM_SelDrone',nil)
	self:AddGesture(ACT_SIGNAL_RIGHT,false)
end
------------------------------------------------
function ENT:Ply_NFKillerInstinct()
end
------------------------------------------------   
function ENT:IsNearDrone(num)
	local add = self.DetectScale - (self.DetectScale*0.1)
	for k,v in pairs(ents.FindByClass("dbd_smdrone")) do 
		if self:GetPos():Distance(v:GetPos()) <= (num*add) then
		return true
		end
	end
end
------------------------------------------------   
function ENT:AIPlaceDroneChase()
		if self:HasEnemy() and !self.Radar and !self:IsPossessed() and CurTime() > self.DroneCD and CurTime() > self.PowerCD and !self:IsNearDrone(1250) and self.Drones != 0 then
		self.PowerCD = CurTime() + math.random(7,20)
		self.DroneCD = CurTime() + 2
		self:PlaceDrone()

		end
end
------------------------------------------------
function ENT:SetWeaponPoseParams()
	if IsValid(self.WeaponEnt) then
		local wep = self.WeaponEnt

		if wep:GetModel() == "models/dbd/wepmodels/skullmerchant_wep2.mdl" then
		self:SetPoseParameter("weapon_mode",100)
		end

		if wep:GetModel() == "models/dbd/wepmodels/skullmerchant_wep3.mdl" then
			self:SetPoseParameter("weapon_mode",200)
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
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) and self.CanMelee then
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
------------------------------------------------
function ENT:ResetBloodLust()
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.BloodLustLevel = 0
end
------------------------------------------------   
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true || self:IsClimbing() then
	return true
	else
	return false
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
	if !self.PlacingDrone and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.DroneCD = CurTime() + 3
	self.IsKicking = true
	timer.Simple(1.8,function() if IsValid(v) and IsValid(self) then 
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
	self:DoAttackSound()
	self:EndMeleeAttack()
	self:DoSwingSound()
	self:Wpn_02_MissSound()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.CanMelee and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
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
	self:EmitSound("dbd/skullmerchant/wep/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DroneCD = CurTime() + self.LungeTime + 0.5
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
	self.DroneCD = CurTime() + 3
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:DoSwingSound()
	self:DoAttackSound()
	self:Wpn_02_MissSound()
	self:WeaponSwingEffect()
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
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
	local trail = util.SpriteTrail( self, 1, Color( 255, 255, 255 ), false, 1, 0.1, 0.25, 1 / ( 5 + 1 ) * 0.5, "trails/laser" )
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
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	
	self:WeaponSwingEffect()
	self:ResetBloodLust()
	self:DoSwingSound()
	self:DoAttackSound()
	self:Wpn_02_HitSound()
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.6,function() if IsValid(self) and self.IsWiping then
	self:DoWipeSound()
	end end)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	if v:GetNWBool('DBDGhostface_Exposed',false) == true then

		local dmg2 = DamageInfo()

		dmg2:SetDamage(self.ExposeDamageAdd)
		dmg2:SetAttacker(self)
		dmg2:SetDamageType(DMG_SLASH)
		dmg2:SetInflictor(self)
		v:TakeDamageInfo(dmg)
	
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
function ENT:Wpn_02_MissSound()

	if self.WeaponEnt:GetModel() == "models/dbd/wepmodels/skullmerchant_wep2.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/wpn_02/wpn02_attack_0"..math.random(1,6)..".mp3",80,math.random(90,110))
		timer.Simple(0.8,function() if IsValid(self) and self.IsWiping then self:EmitSound("dbd/skullmerchant/wep/wpn_02/wpn02_miss_0"..math.random(1,6)..".mp3",80,math.random(90,110)) end end)
	end

end
------------------------------------------------
function ENT:Wpn_02_HitSound()

	if self.WeaponEnt:GetModel() == "models/dbd/wepmodels/skullmerchant_wep2.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/wpn_02/wpn02_attack_0"..math.random(1,6)..".mp3",80,math.random(90,110))
		timer.Simple(1.5,function() if IsValid(self) and self.IsWiping then self:EmitSound("dbd/skullmerchant/wep/wpn_02/wpn02_wipe_0"..math.random(1,6)..".mp3",80,math.random(90,110)) end end)
	end

end
------------------------------------------------
function ENT:DoSwingSound()

	if self.WeaponEnt:GetModel() != "models/dbd/wepmodels/skullmerchant_wep2.mdl" and self.WeaponEnt:GetModel() != "models/dbd/wepmodels/skullmerchant_wep3.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/attack_0"..math.random(1,6)..".mp3",80,math.random(90,110))
	end

	if self.WeaponEnt:GetModel() == "models/dbd/wepmodels/skullmerchant_wep3.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/wpn_06/attack_0"..math.random(1,6)..".mp3",80,math.random(90,110))
	end

end
------------------------------------------------
function ENT:DoWipeSound()

	if self.WeaponEnt:GetModel() != "models/dbd/wepmodels/skullmerchant_wep2.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/clean_0"..math.random(1,6)..".mp3",50,math.random(90,110))
	end

	if self.WeaponEnt:GetModel() == "models/dbd/wepmodels/skullmerchant_wep3.mdl" then
		self:EmitSound("dbd/skullmerchant/wep/wpn_06/attack_out_0"..math.random(1,6)..".mp3",50,math.random(90,110))
	end

end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/skullmerchant/wep/impact_0"..math.random(1,6)..".mp3",80,math.random(90,110))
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
	self.StunCD = CurTime() + 6
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveAllGestures()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self.RadarAnim = false
	self.ScannerModel:SetNoDraw(true)

		if self.Radar then
			self.Radar = false
			self.RadarCD = CurTime() + 3
			
		end
	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/skullmerchant/vo/stun_"..math.random(1,5)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/skullmerchant/vo/stun_"..math.random(6,9)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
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
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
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
------------------------------------------------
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
------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)