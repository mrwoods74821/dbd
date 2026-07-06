if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Demogorgon"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/demogorgon_ref.mdl"}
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
ENT.ImpactSoundCD = 0 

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

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDDEMOGORGON"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 2500
ENT.Deceleration = 2500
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

ENT.Aiming = false
ENT.Pouncing = false
ENT.Searching = false
ENT.Teleporting = false
ENT.ShouldRevealEnemies = true
ENT.HasPounce = true
ENT.HasTeleport = true
ENT.CanPortal = true
ENT.OnPortal = false
ENT.RevealEnemiesDist = 4500
ENT.AIStartPounceDist = 1500
ENT.MaxAILeapDist = 45
ENT.PounceChargeDur = 0
ENT.PounceChargeTime = 1.5
ENT.PounceCharges = 0
ENT.PounceDamageCD = 0
ENT.PounceToggleCD = 0
ENT.PounceLandCD = 0
ENT.DisplayCD = 0
ENT.PounceCD = 0
ENT.PounceCDAdd = 5
ENT.PounceDamageAdd = 25
ENT.LeapCD = 0
ENT.ResetAnimsCD = 0
ENT.PMissRate = 1

ENT.PounceMoveMulti = 0.8

ENT.MinPortalDist = 1500
ENT.PortalPlaceCD = 0
ENT.PortalPlaceCDAdd = 5
ENT.PortalHealth = 100
ENT.PortalDecayTime = 180
ENT.PickedNavCenter = nil
ENT.SearchResetCD = 0

ENT.PortalTPCD = 0
ENT.PortalTPCDAdd = 30
ENT.SearchPortalDist = 650
ENT.GiveUpCD = 0
ENT.SearchCD = 0

ENT.PickedPortal = nil
ENT.PickedTeleportPos = nil
ENT.FinalTPPos = nil
ENT.TeleportTargetCD = 0


ENT.TeleportMessageNum = 0
ENT.TeleportMessageCD = 0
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

ENT.SoundTbl_FootStep = {"dbd/demogorgon/footstep1.mp3","dbd/demogorgon/footstep2.mp3","dbd/demogorgon/footstep3.mp3","dbd/demogorgon/footstep4.mp3"}

ENT.StepSoundLevel = 85

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.RoarSet = 1
ENT.RoarSoundCD = 0
ENT.RoarSound = nil

ENT.AimSet = 1
ENT.AimSoundCD = 0
ENT.AimSound = nil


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
    offset = Vector(13, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) then 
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
	
	self:AvoidObstacles(false)
	self.PortalPlaceCD = CurTime() + self.PortalPlaceCDAdd
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.TeleportMessageNum = self.PortalTPCDAdd
	self.TeleportMessageCD = CurTime() + 1
	self.PounceCD = CurTime() + self.PounceCDAdd*0.5
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()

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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_demogorgon_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_demogorgon_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_demogorgon_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_demogorgon_speed", 1 )
	self.MeleeHitSpeedDecrease = Creator:GetInfoNum( "dbd_killer_wipespeed_decrease", 1 )
	self.LungeSpeedAdd = Creator:GetInfoNum( "dbd_killer_lungespeedadd", 1 )
	self.LungeTime = Creator:GetInfoNum( "dbd_killer_lungetime", 1 )
	
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_killer_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_killer_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_killer_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime

	self.SpotDuration = Creator:GetInfoNum( "dbd_killer_spotduration", 1 )	
	
	self.WanderDist = Creator:GetInfoNum( "dbd_killer_wanderdistance", 1 )

	if Creator:GetInfoNum( "dbd_killer_cankickdoors", 1 ) == 1 then self.CanKickDoors = true else self.CanKickDoors = false end
	
	if Creator:GetInfoNum( "dbd_killer_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	if Creator:GetInfoNum( "dbd_killer_climb", 1 ) == 0 then self.ClimbLedges = false else self.ClimbLedges = true end
	
	if Creator:GetInfoNum( "dbd_killer_checklockers", 1 ) == 0 then self.UseLockers = false else self.UseLockers = true end

	if Creator:GetInfoNum( "dbd_killer_wipelimit", 1 ) == 0 then self.WipeLimit = false else self.WipeLimit = true  end

	--- Stun Settings ---

	if Creator:GetInfoNum( "dbd_killer_stunenabled", 1 ) == 0 then self.StunAllowed = false end
	if Creator:GetInfoNum( "dbd_killer_allowblast", 1 ) == 0 then self.AllowBlastStun = false end
	if Creator:GetInfoNum( "dbd_killer_allowgeneral", 1 ) == 0 then self.AllowGeneral = false end

	self.GeneralDamageTres = Creator:GetInfoNum( "dbd_killer_generaldmgtres", 1 )
	self.GeneralDamageChance = Creator:GetInfoNum( "dbd_killer_generaldmgchance", 1 )

	---------------
	
	
	self.PounceDamageAdd = Creator:GetInfoNum( "dbd_demogorgon_pouncedamageadd", 1 )
	self.PounceChargeTime = Creator:GetInfoNum( "dbd_demogorgon_pouncechargetime", 1 )
	self.PounceCDAdd = Creator:GetInfoNum( "dbd_demogorgon_pouncecooldown", 1 )
	self.PounceMoveMulti = Creator:GetInfoNum( "dbd_demogorgon_pouncemovemulti", 1 )
	self.MinPortalDist = Creator:GetInfoNum( "dbd_demogorgon_portalmindist", 1 )
	self.PortalHealth = Creator:GetInfoNum( "dbd_demogorgon_portalhp", 1 )
	self.PortalDecayTime = Creator:GetInfoNum( "dbd_demogorgon_portaldecay", 1 )
	self.PortalTPCDAdd = Creator:GetInfoNum( "dbd_demogorgon_teleportcd", 1 )
	self.RevealEnemiesDist = Creator:GetInfoNum( "dbd_demogorgon_teleportrevealdist", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_demogorgon_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_demogorgon_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	if Creator:GetInfoNum( "dbd_demogorgon_pounce", 1 ) == 0 then self.HasPounce = false else self.HasPounce = true end
	
	if Creator:GetInfoNum( "dbd_demogorgon_portals", 1 ) == 0 then self.HasTeleport = false else self.HasTeleport = true end

	self.PounceCD = CurTime() + self.PounceCDAdd*0.5
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.TeleportMessageNum = self.PortalTPCDAdd
	self.TeleportMessageCD = CurTime() + 1
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_demogorgon_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_demogorgonn_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_demogorgonn_body", 1 ))
	self:SetBodygroup(2,Creator:GetInfoNum( "dbd_demogorgonn_arms", 1 ))
	self:SetBodygroup(3,Creator:GetInfoNum( "dbd_demogorgon_chain", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,2))
	self:SetBodygroup(1,math.random(0,2))
	self:SetBodygroup(2,math.random(0,2))
	self:SetBodygroup(3,math.random(0,1))
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
       self:EmitSound(table.Random(self.SoundTbl_FootStep),self.StepSoundLevel,100)
    end
	
    if event == "DBD.Roar" then
		self:DoTheRoar()
    end
	
	if event == "DBDLocker.OpenFast" then
	self:EmitSound("dbd/lockerent/open"..math.random(1,2)..".mp3",90,100)
	self:EmitSound("dbd/demogorgon/swing"..math.random(1,2)..".mp3",100,100) 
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
function ENT:DoTheRoar()
	if self.RoarSet == 1 and CurTime() > self.RoarSoundCD then
	
	self.RoarSoundCD = CurTime() + 1
	self.RoarSet = 2
	self.RoarSound = nil
	self.RoarSound = CreateSound( self, "dbd/demogorgon/roar"..math.random(1,3)..".mp3" )
	self.RoarSound:SetSoundLevel(100)
	self.RoarSound:PlayEx(1,100)
	end
	
	if self.RoarSet == 2 and CurTime() > self.RoarSoundCD then
	
	self.RoarSoundCD = CurTime() + 1
	self.RoarSet = 1
	self.RoarSound = nil
	self.RoarSound = CreateSound( self, "dbd/demogorgon/roar"..math.random(4,5)..".mp3" )
	self.RoarSound:SetSoundLevel(100)
	self.RoarSound:PlayEx(1,100)
	end
end

function ENT:DoAimSound()
	if self.AimSet == 1 and CurTime() > self.AimSoundCD then
	
	self.AimSoundCD = CurTime() + 1
	self.AimSet = 2
	self.AimSound = nil
	self.AimSound = CreateSound( self, "dbd/demogorgon/mouth_open"..math.random(1,2)..".mp3" )
	self.AimSound:SetSoundLevel(80)
	self.AimSound:PlayEx(1,100)
	end
	
	if self.AimSet == 2 and CurTime() > self.AimSoundCD then
	
	self.AimSoundCD = CurTime() + 1
	self.AimSet = 1
	self.AimSound = nil
	self.AimSound = CreateSound( self, "dbd/demogorgon/mouth_open"..math.random(3,4)..".mp3" )
	self.AimSound:SetSoundLevel(80)
	self.AimSound:PlayEx(1,100)
	end

end------------------------------------------------    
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
		self.IsKicking = true
		self.MeleeCD = CurTime() + 3
		self.PounceCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self.DisplayCD = CurTime() + 3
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
	if self.Teleporting == false then
	
    if IsValid(self.PickedPortal) then
	self:Wait(0)
	else
	self:Wait(math.random(1,2))
	end
	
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and self.Aiming == false and self.Pouncing == false then
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/demogorgon/growl"..math.random(1,3)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and self.Aiming == false and self.Pouncing == false then
	self.BreathSound = CreateSound( self, "dbd/demogorgon/growl"..math.random(4,5)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(3,4)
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
function ENT:Custom_CallSequence(anim,playback)
	self:CallInCoroutine(function(self)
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
	
	if !self:IsAIDisabled() then

	self:DrainAimCharges()
	self:SearchForTPPortal()
	self:GiveUpPortal()	
	self:DBDNetwork_Values()
	if IsValid(self.PickedTeleportPos) and self:HasEnemy() then
	self.PickedTeleportPos = nil
	end
	end
end
------------------------------------------------   
function ENT:DBDNetwork_Values() 

	-------- status -------------
	self:SetNWBool('DBDDemo_Charging',self.Aiming)
	self:SetNWBool('DBDDemo_Pouncing',self.Pouncing)
	self:SetNWBool('DBDDemo_CanPlacePortal',self.CanPortal)
	self:SetNWBool('DBDDemo_OnPortal',self.OnPortal)
	self:SetNWInt('DBDDemo_MinPlaceDist',self.MinPortalDist)
	self:SetNWInt('DBDDemo_DispCD',self.DisplayCD)
	self:SetNWInt('DBDDemo_PortalPlaceCD',self.PortalPlaceCD)
	----------- Pounce Cooldown --------------
	if CurTime() < self.PounceCD then
	local cd = math.Round(self.PounceCD-CurTime(),0)
	self:SetNWInt('DBDDemo_PounceCD',cd)
	else 
	self:SetNWInt('DBDDemo_PounceCD',0)
	end
	
	----------- Teleport Cooldown --------------
	if CurTime() < self.PortalTPCD then 
	local pcd = math.Round(self.PortalTPCD-CurTime(),0)
	self:SetNWInt('DBDDemo_TeleportCD',pcd)
	else  
	self:SetNWInt('DBDDemo_TeleportCD',0)
	end
 

	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Aiming then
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
	self:DoEnemyPoseParameters()
	self:PreparePounce()
	self:PounceChecks()
	self:DoPounceDamage()
	self:CancelPounceAI()
	self:SearchNearbyPortals()
	self:DoTeleport()
	self:PossessorPower()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:DecidePortal()
	
	if self.PickedNavCenter and self:HasEnemy() then self.PickedNavCenter = nil end
	
	if self:HasEnemy() and self.Aiming == true then
	self:FaceInstant(self:GetEnemy())
	end
	
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end	
	
	end 
end
------------------------------------------------
function ENT:DecidePortal()
	local tbl = {}
	for k,v in RandomPairs(ents.FindByClass("demogorgon_portaldbd")) do
	if self:GetPos():Distance(v:GetPos()) < self.MinPortalDist then
	table.insert(tbl,v)
	end
	end 
	self.CanPortal = true
	if table.Count(tbl) != 0 then
	self.CanPortal = false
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
function ENT:PossessorPower() 
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	if CurTime() > self.TeleportMessageCD and self.HasTeleport == true then
	self.TeleportMessageCD = CurTime() + 1
	self.TeleportMessageNum = math.max(0,self.TeleportMessageNum - 1)
	 
	end

	if self.Pouncing == false and self.HasPounce == true and !self:IsMeleeBusy() and self.Aiming == false and CurTime() > self.PounceCD and ply:KeyDown(IN_ATTACK2)
	then self:StartPounce()
	self.PounceToggleCD = CurTime() + 1
	end
	
	if self.Aiming == true and !self:IsMeleeBusy() and CurTime() > self.PounceToggleCD and !ply:KeyDown(IN_ATTACK2)
	then self:ForceEndPounce()
	end
	
	if self.Aiming == true and ply:KeyDown(IN_ATTACK) then
	self.PounceLandCD = CurTime() + 0.22
	self.Aiming = false
	self.Pouncing = true
	self.PounceCD = CurTime() + 1
	self:AddGesture(ACT_LEAP,true)
	self:ResetBloodLust()

	self:Jump(45)
	timer.Simple(0.22,function() if IsValid(self) and self.Pouncing == true then
    self:SetVelocity(self:GetAimVector()*900 + self:GetForward()*1250) 
	self:EmitSound("dbd/demogorgon/leapwhoosh.mp3",80,100)
	self:FaceTowards(self:GetPos()+self:GetVelocity())
	end end)
	timer.Simple(1,function() if IsValid(self) and self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	self:DoPounceMiss()

	end end)
	end
	
	
	
	
	if self.Aiming == false and self.Pouncing == false and self.HasTeleport == true and CurTime() > self.PortalPlaceCD and self:IsOnGround() and 
	self:IsOnGround() and ply:KeyDown(IN_DUCK) and self.CanPortal == true then
	
	self:CreatePortal()
	end
	
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),10)) do 
		if v:GetClass() == "demogorgon_portaldbd" then
		self.OnPortal = true
		else
		self.OnPortal = false
		end
	end
	
	
	------------- Portal select --------------------

	if self.Aiming == false and self.HasTeleport == true and self.Pouncing == false and CurTime() > self.PortalTPCD  then
	local port = self:GetNWEntity('DBDDemo_SelectedPortal',nil)
	if ply:KeyDown(IN_RELOAD) and IsValid(port) and self.OnPortal == true and self.IsKicking == false then
	self:DoPosTeleport(port)
	end
 

		local tbl = {} 
		for k,v in pairs(ents.GetAll()) do
		if v:GetClass() != "demogorgon_portaldbd"  then 
		table.insert(tbl,v)
		end
		end
		
		for k,v in pairs(ents.FindByClass("demogorgon_portaldbd")) do
		if  self:GetPos():Distance(v:GetPos()) <= 100 then
		table.insert(tbl,v)
		end
		end  

	local startpos = self:GetShootPos() + self:GetUp()*10
	local endpos1 = startpos + ply:GetAimVector()*9999

		local tr = util.TraceLine( {
			start = startpos,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = true,
			mask = MASK_OPAQUE_AND_NPCS })
		
				if tr.Entity != nil then
				self:SetNWEntity('DBDDemo_SelectedPortal',tr.Entity)
				else
				self:SetNWEntity('DBDDemo_SelectedPortal',nil)
				end
		end	
	end
end
------------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoPosTeleport(port)
	self:SetNWBool('DBD_Undetectable',true)
	self:SetNWBool('DBD_NoChase',true)
	self.SearchCD = CurTime() + 5
	self.StunCD = CurTime() + 5
	self.MeleeCD = CurTime() + 5
	self.PounceCD = CurTime() + 5
	self.PortalPlaceCD = CurTime() + 5
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.TeleportMessageNum = self.PortalTPCDAdd
	self.TeleportMessageCD = CurTime() + 1
	self:Custom_PlaySequence("PortalEnter")
	self:DisableAI()
	self.PickedPortal = nil
	self:EmitSound("dbd/demogorgon/portal_rip"..math.random(1,4)..".mp3",75,math.random(95,105))
	timer.Simple(3,function() if IsValid(self) then
	self:SetPos(port:GetPos())
	end end)
	
	timer.Simple(2.2,function() if IsValid(self) then
	self:SetNoDraw(true) 
	self:EmitSound("dbd/demogorgon/teleport_alert.mp3",0,100)   
	self:DoTheRoar()
	end end)
	
	timer.Simple(5,function() if IsValid(self) then
	self.SearchCD = CurTime() + 5
	self.StunCD = CurTime() + 6
	self.MeleeCD = CurTime() + 3
	self.PortalPlaceCD = CurTime() + 6
	self.PounceCD = CurTime() + 3
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.PickedPortal = nil
	self:EnableAI()
	self:SetNoDraw(false)
	self.FinalTPPos = nil
	self.Teleporting = false
	self:Custom_PlaySequence("PortalExit")
	self:RemovePatrol(self:GetPatrol())
	self:TPRevealEnemies()
	if IsValid(port) then
	self:SetPos(port:GetPos())
	self:EmitSound("dbd/demogorgon/portal_rip"..math.random(1,4)..".mp3",75,math.random(95,105))
	self.PickedTeleportPos = nil
	end
	end end)
	
	local tblport = {}
	for k,v in ipairs(ents.FindByClass("demogorgon_portaldbd")) do
	if self:GetPos():Distance(v:GetPos()) > 200 then

	table.insert(tblport,v)
	self.Teleporting = true
	end
	end
	
	local ent = tblport[ math.random( #tblport ) ]
	
	self.PickedTeleportPos = ent
	self.FinalTPPos = self.PickedTeleportPos:GetPos()
	
end 
------------------------------------------------   
function ENT:IsViable(ent)
	if !IsValid(ent) then return false end

	if ent:IsPlayer() || ent:IsNextBot() || ent:IsNPC() then
	return true
	end
end
------------------------------------------------   
function ENT:DoTeleport()
	if IsValid(self.PickedPortal) then
	local port = self.PickedPortal
	if self:GetPos():Distance(port:GetPos()) < 100 then
	self:SetNWBool('DBD_Undetectable',false)
	self:SetNWBool('DBD_NoChase',false)
	self.SearchCD = CurTime() + 5
	self.StunCD = CurTime() + 5
	self.MeleeCD = CurTime() + 5
	self.PounceCD = CurTime() + 5
	self.PortalPlaceCD = CurTime() + 5
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.TeleportMessageNum = self.PortalTPCDAdd
	self.TeleportMessageCD = CurTime() + 1
	self:Custom_PlaySequence("PortalEnter")
	self:DisableAI()
	self.PickedPortal = nil
	self:EmitSound("dbd/demogorgon/portal_rip"..math.random(1,4)..".mp3",75,math.random(95,105))
	timer.Simple(0.2,function() if IsValid(self) then
	self:SetPos(port:GetPos())
	end end)
	
	timer.Simple(2.2,function() if IsValid(self) then
	self:SetNoDraw(true) 
	self:EmitSound("dbd/demogorgon/teleport_alert.mp3",0,100)   
	self:DoTheRoar()
	end end)
	
	timer.Simple(5,function() if IsValid(self) then
	self.SearchCD = CurTime() + 5
	self.StunCD = CurTime() + 4
	self.MeleeCD = CurTime() + 3
	self.PortalPlaceCD = CurTime() + 5
	self.PounceCD = CurTime() + 3
	self.PortalTPCD = CurTime() + self.PortalTPCDAdd
	self.PickedPortal = nil
	self:EnableAI()
	self:SetNoDraw(false)
	self.FinalTPPos = nil
	self.Teleporting = false
	self:Custom_PlaySequence("PortalExit")
	self:RemovePatrol(self:GetPatrol())
	self:TPRevealEnemies()
	if IsValid(self.PickedTeleportPos) then
	self:SetPos(self.PickedTeleportPos:GetPos()) 
	self:EmitSound("dbd/demogorgon/portal_rip"..math.random(1,4)..".mp3",75,math.random(95,105))
	self.PickedTeleportPos = nil
	end
	end end)
	
	local tblport = {}
	for k,v in ipairs(ents.FindByClass("demogorgon_portaldbd")) do
	if self:GetPos():Distance(v:GetPos()) > 200 then

	table.insert(tblport,v)
	self.Teleporting = true
	end
	end
	
	local ent = tblport[ math.random( #tblport ) ]
	
	self.PickedTeleportPos = ent
	self.FinalTPPos = self.PickedTeleportPos:GetPos()
	
	end
	
	end
end
------------------------------------------------   
function ENT:TPRevealEnemies()
	if self.ShouldRevealEnemies == true then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.RevealEnemiesDist)) do
	
	if self:IsViable(v) and self:Disposition(v) == D_HT then
	
	self:SpotEntity(v)
	self:RemovePatrol(self:GetPatrol())
	self:AddPatrolPos(v:DrG_RandomPos(50,100))
	end
	
	end
	
	
	end
end
------------------------------------------------   
function ENT:SearchForTPPortal() 
	if !self:HasEnemy() and !self:IsMeleeBusy() and !self:IsPossessed() and !IsValid(self.PickedPortal) and self.HasTeleport == true and CurTime() > self.SearchCD and CurTime() > self.PortalTPCD then

	local tbl = {}
	for k,v in pairs(ents.GetAll()) do
	
	if v:GetClass() == "demogorgon_portaldbd" then
	
	table.insert(tbl,v)
	
	end
	end
	
	for k,v in pairs(tbl) do
	
	if table.Count(tbl) <= 1 and !IsValid(self.PickedPortal) and CurTime() > self.SearchCD and CurTime() > self.PortalTPCD then
	
	return
	end
	end
	
	self:PickPortal()

	end
end
------------------------------------------------ 
function ENT:PickPortal()
	if !IsValid(self.PickedPortal) and self.HasTeleport == true and CurTime() > self.PortalTPCD then
	self.SearchCD = CurTime() + 0.05
	local Pos = self:GetPos()
	for k,v in pairs(ents.FindInBox( Pos + Vector( -self.SearchPortalDist, -self.SearchPortalDist, 0 ), Pos + Vector( self.SearchPortalDist, self.SearchPortalDist, 75 ))) do
	
	if v:GetClass() == "demogorgon_portaldbd" and CurTime() > self.PortalTPCD then
	self.GiveUpCD = CurTime() + 5
	self.PickedPortal = v
	self:RemovePatrol(self:GetPatrol())
	self:AddPatrolPos(self.PickedPortal:GetPos())
	end
	end
	end
end
------------------------------------------------
function ENT:GiveUpPortal()
	if IsValid(self.PickedPortal) and CurTime() > self.GiveUpCD then
	self.SearchCD = CurTime() + 2
	self.PickedPortal = nil
	self:RemovePatrol(self:GetPatrol())
	end
end
------------------------------------------------  
function ENT:SearchNearbyPortals()
	if !self:HasEnemy() and self.HasTeleport == true and !self:IsPossessed() and !self:IsMeleeBusy() and CurTime() > self.PortalPlaceCD and self.Searching == false and self:IsOnGround() and self.CanPortal == true then
	
	
	self:CreatePortal()
	end


end


function ENT:CreatePortal()

	self.SearchCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 1
	self.PounceCD = CurTime() + 3
	self.PortalPlaceCD = CurTime() + 5
	self:Custom_PlaySequence("PortalSet")
	
	timer.Simple(0.4,function() if IsValid(self) then
	local portal = ents.Create("demogorgon_portaldbd")
	portal:SetOwner(self)
	portal.PortalHealth = self.PortalHealth
	portal.DecayTime = self.PortalDecayTime
	portal:Spawn()
	portal:SetPos(self:GetPos())
	portal:DropToFloor()
	end end)
end

function ENT:CancelPounceAI()
	if self.Aiming == true and self.PounceCharges == 0 and CurTime() > self.PounceCD then
	
	self:ForceEndPounce()
	
	end
end
------------------------------------------------   
function ENT:DrainAimCharges()

	if !self:HasEnemy() and !self:IsPossessed() and self.Aiming == true and self.Pouncing == false then self.PounceCharges = math.max(0,self.PounceCharges - 45) end
	
	if self:HasEnemy() and self.Aiming == true and self.Pouncing == false then
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Distance,self)
	
	if trace.HitWorld then
	self.PounceCharges = math.max(0,self.PounceCharges - 1)
	end
	end
end
------------------------------------------------   
function ENT:IsMeleeBusy() 
	if self.IsMeleeAttacking == true || self.IsWiping == true then
	return true else
	return false
	end
end
------------------------------------------------   
function ENT:PreparePounce() 
	if !self:IsPossessed() and self.HasPounce == true and self:HasEnemy() and self.HasPower == true and !self:IsMeleeBusy() and self.Aiming == false and CurTime() > self.PounceCD then
	
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.AIStartPounceDist and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist*1.25 and self:Visible(Enemy) then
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
	self.MeleeCD = CurTime() + 1
	self.PounceCharges = 100
	self.PounceChargeDur = CurTime() + self.PounceChargeTime
	self.CanMelee = false
	self.Aiming = true
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.RunSpeed = self.DefaultRunSpeed*self.PounceMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.PounceMoveMulti
	self.RunAnimRate = 1*self.PounceMoveMulti
	self.WalkAnimRate = 1*self.PounceMoveMulti
	self:DoAimSound()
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
local function LocoJump(self)
    local seq = self:GetSequence()
    local cycle = self:GetCycle()
	local jumpHeight = self.loco:GetJumpHeight()
	self.loco:SetJumpHeight(33)
    self.loco:Jump()
	self.loco:SetJumpHeight(jumpHeight)
    self:ResetSequence(seq)
    self:SetCycle(cycle)
  end
------------------------------------------------   
function ENT:DoPounce() 
	self.PounceLandCD = CurTime() + 0.22
	self.Aiming = false
	self.Pouncing = true
	self.PounceCD = CurTime() + 5
	self:AddGesture(ACT_LEAP,true)
	local Enemy = self:GetEnemy()
	local Distance = self:GetPos():Distance(Enemy:GetPos())
	local DistanceAdd = math.min(self.MaxAILeapDist + self.AIStartPounceDist*0.05,Distance)
	local aimvectorvector = DistanceAdd*12
	local forwardvector = DistanceAdd*0.01
	local upvector = DistanceAdd*0.033
	self:Jump(60)
	timer.Simple(0.15,function() if IsValid(self) and self.Pouncing == true then
	self:EmitSound("dbd/demogorgon/leapwhoosh.mp3",80,100)
    self:SetVelocity(self.loco:GetVelocity()+self:GetAimVector()*aimvectorvector + self:GetForward()*forwardvector + self:GetUp()*upvector)
	self:FaceTowards(self:GetPos()+self:GetVelocity())
	end end)
	timer.Simple(1,function() if IsValid(self) and self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	self:DoPounceMiss()
	
	end end)
end
------------------------------------------------   
function ENT:DoPounceMiss() 
	
	local seq = self:LookupSequence("PounceMiss")
	local duration = self:SequenceDuration(seq)/self.PMissRate
	local duradd = duration + 0.25
	local durasub = duration - 0.5
	self.MeleeCD = CurTime() + duradd
	self.PounceCD = CurTime() + duradd
	self.StunCD = CurTime() + duradd
	self.RunSpeed = self.DefaultRunSpeed*0.15
	self.WalkSpeed = self.DefaultRunSpeed*0.15
	self.DisplayCD = CurTime() + duradd
	self.OpenCD = CurTime() + duradd
	self.RunAnimRate = 0.15
	self.WalkAnimRate = 0.15
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveGesture(ACT_LEAP)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:DoPropDamage()
	self:EmitSound("dbd/demogorgon/swingmiss"..math.random(1,3)..".mp3",100,100)
	self.loco:SetVelocity(Vector(0,0,-1000))
	self:PlaySequence("PounceMissGesture",self.PMissRate)
	timer.Simple(duration,function() if IsValid(self) then
	
	
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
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
function ENT:EndPounce()
	self.loco:SetVelocity(Vector(0,0,-1000))
	self.PounceCD = CurTime() + self.PounceCDAdd
	self.PortalPlaceCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1
	self.ResetAnimsCD = CurTime() + 0.5
	self.Aiming = false
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveGesture(ACT_LEAP)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	timer.Simple(1,function() if IsValid(self) then
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	end end)
end
------------------------------------------------   
function ENT:ForceEndPounce()
	local bloodlustadd = self.BloodlustSpeedAdd*self.BloodLustLevel
	self.PounceCD = CurTime() + 1
	self.PortalPlaceCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1
	self.ResetAnimsCD = CurTime() + 0.5
	self.Aiming = false
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveGesture(ACT_LEAP)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed + bloodlustadd
	self.WalkSpeed = self.DefaultRunSpeed + bloodlustadd
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
end

------------------------------------------------   
function ENT:DoPounceDamage()
	if self.Pouncing == true and CurTime() > self.PounceDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange*0.5)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	self:EndPounce()
	self.IsWiping = true
	self.PounceDamageCD = CurTime() + 1
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self:EndMeleeAttack()
	self:EmitSound("dbd/demogorgon/swing"..math.random(1,2)..".mp3",100,100)
	self.MeleeCD = CurTime() + 2.5
	self:DoPropDamage()
	local dmg = DamageInfo()
	self:DoImpactSound()
	dmg:SetDamage(self.MeleeDamage + self.PounceDamageAdd)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping == true then
	self:EmitSound("dbd/demogorgon/clean"..math.random(1,2)..".mp3",70,100)
	end end)
	
	timer.Simple(2.5,function() if IsValid(self) then
    local seq = self:GetSequence()
    local cycle = self:GetCycle()
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.IsWiping = false
    self:ResetSequence(seq)
    self:SetCycle(cycle)
	end end) 
	end
	end	
	end
	end
end
------------------------------------------------ 
  function ENT:OnLandOnGround()
    if self.Pouncing == true and CurTime() > self.PounceLandCD then
	self:DoPounceMiss()
	end
	

  end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() and self.CanMelee == true and self.Aiming == false then
	
	local ply = self:GetPossessor()

      if self.IsMeleeAttacking == false and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	if !self.Pouncing and !self.Aiming and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self.PortalPlaceCD = CurTime() + 3
	self.PounceCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	self:EmitSound("dbd/demogorgon/swing"..math.random(1,2)..".mp3",100,100)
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
------------------------------------------------
function ENT:CancelMeleePossessor()
	if IsValid(self:GetPossessor()) then
	
	local ply = self:GetPossessor()
	
	if self.IsMeleeAttacking == true and !ply:KeyDown(IN_ATTACK) and CurTime() > self.MeleeDamageCD then
	self.PounceCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:EndMeleeAttack()
	self:ForceEndPounce()
	self.PounceCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/demogorgon/swingmiss"..math.random(1,3)..".mp3",100,100)
	self.MeleeCD = CurTime() + 1.5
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
------------------------------------------------
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/demogorgon/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.OpenCD = CurTime() + self.LungeTime + 0.5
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
	self:ForceEndPounce()
	self.IsWiping = true 
	self.MeleeCD = CurTime() + 1.5
	self.PounceCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self.PortalPlaceCD = CurTime() + self.PortalPlaceCDAdd
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoPropDamage()
	self:EmitSound("dbd/demogorgon/swingmiss"..math.random(1,3)..".mp3",100,100)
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
	self.PounceCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/demogorgon/swing"..math.random(1,2)..".mp3",100,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping == true then
		self:EmitSound("dbd/demogorgon/clean"..math.random(1,2)..".mp3",70,100)
	end end)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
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
	self:EmitSound("dbd/trapper/impact"..math.random(1,3)..".mp3",80,100)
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
	self:ForceEndPounce()
	self.StunCD = CurTime() + 6
	self.PortalPlaceCD = CurTime() + 4
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self.PounceCD = CurTime() + 3.5
	self:StopCustomSounds()
	self:StunSoundCode()
	self:Custom_StopSound(self.RoarSound)
	self:SetNWBool('DBD_Undetectable',false)
	self:SetNWBool('DBD_NoChase',false)

	
	end
end
function ENT:StunSoundCode()
	if self.StunSet == 1 then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/demogorgon/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/demogorgon/stun"..math.random(3,4)..".mp3" )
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
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.RoarSound)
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

end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)