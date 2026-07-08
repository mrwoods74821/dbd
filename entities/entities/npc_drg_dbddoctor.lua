if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Doctor"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/doctor_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 72)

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
ENT.Factions = {"FACTION_DBDDOCTOR"}
ENT.Frightening = true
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
ENT.EyeOffset = Vector(12, 0, 2)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 90
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.DisplayCD = 0

ENT.ChargingTherapy = false
ENT.ChargingBlast = false
ENT.ShockedEnemy = false
ENT.ShouldRenderIcon = true
ENT.ShockCD = 0
ENT.TherapyChargeCD = 0
ENT.TherapyChargeTime = 1.5
ENT.TherapyFraction = 0
ENT.DoTherapyDist = 330
ENT.TherapyDamage = 15
ENT.TherapyCharges = 0
ENT.TherapyMoveMulti = 1
ENT.TherapyRectLength = 400   -- How far in front of him (units)
ENT.TherapyRectWidth = 170   -- How wide (units, centered on forward)
ENT.TherapyRectHeight = 150  -- How tall (units, up/down from origin)

ENT.BlastCD = 0
ENT.DoBlastGestureCD = 0
ENT.BlastCDAdd = 45
ENT.BlastTime = 2.5
ENT.BlastFraction = 0
ENT.ShockDrainMultiplier = 0.4
ENT.BlastDamageCD = 0
ENT.BlastMoveMulti = 0.25
ENT.BlastRadius = 3000
ENT.BlastDamage = 30
ENT.RevealTime = 6

ENT.IllusionSpawnDurCD = 0
ENT.IllusionLoopCD = 0
ENT.MoveIllusionLoopCD = 0
ENT.IllusionSpawnCD = 0
ENT.IllusionMoveSpawnDurCD = 0
ENT.IllusionMoveSpawnDurTime = 60
ENT.IllusionSpawnTime = 10
ENT.IllusionMoveSpawnCD = 0
ENT.IllusionMoveSpawnTime = 20
ENT.IllusionSpawnDurTime = 60
ENT.IllusionLifeTime = 15
ENT.MoveIllusionLifeTime = 30

ENT.MaxMadCharges = 300
ENT.BlastMadIncrease = 200
ENT.TherapyMadIncrease = 100
ENT.MadnessDrainRate = 0.5
ENT.MadnessDrainAmount = 2

ENT.PlayerNoiseScareCD = 0
ENT.PlayerNoiseScareTime = 3
ENT.PlayerNoiseScareSound = nil
ENT.PlayerNoiseScareFilter = nil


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

ENT.LaughSet = 1
ENT.LaughSoundCD = 0
ENT.LaughSound = nil
ENT.DocLaughTbl = {}

ENT.ImpactSoundCD = 0
ENT.ShockSoundCD = 0

ENT.TherapyChargeSound = nil
ENT.TherapyAttackSound = nil
ENT.TherapyAttackDistSound = nil


ENT.BlastChargeSound = nil
ENT.BlastChargeDistSound = nil
ENT.BlastAttackSound = nil
ENT.BlastAttackDistSound = nil


ENT.PossessorShockSound = nil
ENT.PossessorFilter = nil

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 0, 40),
    distance = 100
  },
  {
    offset = Vector(0, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
		if self.CanClimb == true then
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
	
	self.ShockCD = CurTime() + 0.8
	self.BlastCD = CurTime() + self.BlastCDAdd
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/doctor_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()

	end end)
	
	self.DocLaughTbl = { "dbd/doctor/laugh1.mp3","dbd/doctor/laugh2.mp3","dbd/doctor/laugh3.mp3","dbd/doctor/laugh4.mp3","dbd/doctor/laugh5.mp3","dbd/doctor/laugh6.mp3","dbd/doctor/laugh7.mp3" }	
	self:FYShuffle(self.DocLaughTbl)
	
	self.PossessorFilter = RecipientFilter(false)
	self.PlayerNoiseScareFilter = RecipientFilter(false)
	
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

 	self.MeleeDamage = Creator:GetInfoNum( "dbd_doctor_damage", 1 )
 	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
 	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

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
	
	self.TherapyDamage = Creator:GetInfoNum( "dbd_doctor_therapydamage", 1 )
	self.TherapyRectWidth = Creator:GetInfoNum( "dbd_doctor_therapywidth", 1 )
	self.TherapyRectLength = Creator:GetInfoNum( "dbd_doctor_therapylength", 1 )
	self.TherapyRectHeight = Creator:GetInfoNum( "dbd_doctor_therapyheight", 1)
	self.TherapyChargeTime =  Creator:GetInfoNum( "dbd_doctor_therapychargetime", 1 )
	self.TherapyMoveMulti = Creator:GetInfoNum( "dbd_doctor_therapymovemulti", 1 )
	self.TherapyMadIncrease = Creator:GetInfoNum( "dbd_doctor_therapymadnessadd", 1 )
	
	self.BlastCDAdd = Creator:GetInfoNum( "dbd_doctor_blastcd", 1 )
	self.BlastDamage = Creator:GetInfoNum( "dbd_doctor_blastdamage", 1 )
	self.BlastRadius = Creator:GetInfoNum( "dbd_doctor_blastradius", 1 )
	self.BlastTime = Creator:GetInfoNum( "dbd_doctor_blastchargetime", 1 )
	self.RevealTime = Creator:GetInfoNum( "dbd_doctor_blastrevealtime", 1 )
	self.BlastMadIncrease = Creator:GetInfoNum( "dbd_doctor_blastmadnessadd", 1 )
	self.BlastMoveMulti = Creator:GetInfoNum( "dbd_doctor_blastmovemulti", 1 ) 
	
	self.MadnessDrainRate = Creator:GetInfoNum( "dbd_doctor_madnessdecayrate", 1 ) 
	self.MadnessDrainAmount = Creator:GetInfoNum( "dbd_doctor_madnessdrainamount", 1 ) 
	self.IllusionSpawnDurTime = Creator:GetInfoNum( "dbd_doctor_illusionenableduration", 1 ) 
	self.IllusionSpawnTime = Creator:GetInfoNum( "dbd_doctor_statillusionspawncd", 1 ) 
	self.IllusionLifeTime = Creator:GetInfoNum( "dbd_doctor_statillusionlifetime", 1 ) 
	self.IllusionMoveSpawnTime = Creator:GetInfoNum( "dbd_doctor_moveillusionspawncd", 1 ) 
	self.MoveIllusionLifeTime = Creator:GetInfoNum( "dbd_doctor_moveillusionlifetime", 1 ) 
	
	self.BlastCD = CurTime() + self.BlastCDAdd
	

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_doctor_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_doctor_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_doctor_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_doctorr_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_doctorr_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_doctor_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,6))
	self:SetBodygroup(1,math.random(0,6))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/doctor_wep"..math.random(1,13)..".mdl")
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
	
    if event == "DBD.Pat" then
       self:EmitSound("dbd/doctor/pat"..math.random(1,3)..".mp3",75,100)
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
	if self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD and CurTime() > self.DisplayCD  then
		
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
		self.MeleeCD = CurTime() + 4
		self.DisplayCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:Custom_PlaySequence("SearchAttack")
		lock:SearchFound(self)		
		self.DisplayCD = CurTime() + 4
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
	
	self.BreathCD = CurTime() + 0.74
	self.BreathSet = 2
	self:Custom_StopSound(self.BreathSound)
	self.BreathSound = CreateSound( self, "dbd/doctor/breatha"..math.random(1,8)..".mp3" )
	self.BreathSound:SetSoundLevel(80) 
	self.BreathSound:PlayEx(0.1,90)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/doctor/breathb"..math.random(1,8)..".mp3" )
	self:Custom_StopSound(self.BreathSound)
	self.BreathSound:SetSoundLevel(80)	
	self.BreathSound:PlayEx(0.1,125)
	self.BreathCD = CurTime() + 0.95
	self.BreathSet = 1
	
	end
	
	
	
	end
end
------------------------------------------------    
function ENT:DoLaughSound()
	if CurTime() > self.LaughSoundCD then
	
	local count = table.Count(self.DocLaughTbl)
	if count == 0 then
	self.DocLaughTbl = { "dbd/doctor/laugh1.mp3","dbd/doctor/laugh2.mp3","dbd/doctor/laugh3.mp3","dbd/doctor/laugh4.mp3","dbd/doctor/laugh5.mp3","dbd/doctor/laugh6.mp3","dbd/doctor/laugh7.mp3" }
	self:FYShuffle(self.DocLaughTbl)
	end
	local picked = table.maxn(self.DocLaughTbl)
	local sound = self.DocLaughTbl[picked]
	table.remove( self.DocLaughTbl )

	if self.LaughSet == 1 and CurTime() > self.LaughSoundCD then
	self:Custom_StopSound(self.LaughSound)
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 1
	self.LaughSound = nil
	self.LaughSound = CreateSound( self, sound )
	self.LaughSound:SetSoundLevel(90) 
	self.LaughSound:PlayEx(1,100)
	end
	
	end
end
------------------------------------------------ 
math.randomseed(os.time())
function ENT:FYShuffle( tInput ) ------ theres prob another way to shuffle tables but i kept getting errors so screw it, big thanks to hjpotter92 on stackoverflow
    local tReturn = {}
    for i = #tInput, 1, -1 do
        local j = math.random(i)
        tInput[i], tInput[j] = tInput[j], tInput[i]
        table.insert(tReturn, tInput[i])
    end

    return tReturn

end 
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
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
	self:DrainTherapyCharges()
	self:DBDNetwork_Values()
end
------------------------------------------------  
function ENT:DBDNetwork_Values()
	
	--------------- Status -----------------------
	
	self:SetNWBool('DBDDoctor_ChargingTherapy',self.ChargingTherapy)
	self:SetNWBool('DBDDoctor_ChargingBlast',self.ChargingBlast)
	self:SetNWInt('DBDDoc_DisplayCD',self.DisplayCD)
	
	--------------- Therapy Charge Time ----------
	if self.ChargingTherapy == true then
	local therRemaining = math.max(0, self.TherapyChargeCD - CurTime())
	local therFraction = (self.TherapyChargeTime > 0) and math.Clamp(1 - therRemaining / self.TherapyChargeTime, 0, 1) or 0
	self.TherapyFraction = therFraction
	self:SetNWFloat('DBDDoctor_TherapyFraction',therFraction)
	else
	self.TherapyFraction = math.Approach(self.TherapyFraction or 0, 0, FrameTime() * self.ShockDrainMultiplier / math.max(self.TherapyChargeTime, 0.001))
	self:SetNWFloat('DBDDoctor_TherapyFraction',self.TherapyFraction)
	end

	--------------- Blast Charge Time ----------
	if self.ChargingBlast == true then
	local blastRemaining = math.max(0, self.BlastDamageCD - CurTime())
	local blastFraction = (self.BlastTime > 0) and math.Clamp(1 - blastRemaining / self.BlastTime, 0, 1) or 0
	self.BlastFraction = blastFraction
	self:SetNWFloat('DBDDoctor_BlastFraction',blastFraction)
	else
	self.BlastFraction = math.Approach(self.BlastFraction or 0, 0, FrameTime() * self.ShockDrainMultiplier / math.max(self.BlastTime, 0.001))
	self:SetNWFloat('DBDDoctor_BlastFraction',self.BlastFraction)
	end
	
	
	----------- Therapy Cooldown --------------
	if CurTime() < self.ShockCD then
	local tcd = math.Round(self.ShockCD-CurTime(),0)
	self:SetNWInt('DBDDoctor_TherapyCD',tcd)
	else
	self:SetNWInt('DBDDoctor_TherapyCD',0)
	end	
	
	----------- Blast Cooldown --------------
	if CurTime() < self.BlastCD then
	local bcd = math.Round(self.BlastCD-CurTime(),0)
	self:SetNWInt('DBDDoctor_BlastCD',bcd)
	else
	self:SetNWInt('DBDDoctor_BlastCD',0)
	end	
	

		-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.ChargingBlast and !self.ChargingTherapy then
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
	if !self:IsOnGround() or self:IsMeleeBusy() or self.ChargingTherapy or self.ChargingBlast then self.CanJump = false else self.CanJump = true end
	if !self:IsOnGround() or self:IsMeleeBusy() or self.ChargingTherapy or self.ChargingBlast then self.ClimbLedges = false else self.ClimbLedges = true end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:JumpClimbRestrictions()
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
	self:MeleeFaceEnemy()
	self:PrepareShockTherapy()
	self:AIDoTherapyAttack()
	self:PrepareStaticBlast()
	self:DoStaticBlastAttack()
	self:AIDontUseTherapy()
	self:AISpawnIllusion()
	self:AISpawnMovingIllusion()
	self:DisableShockEnemyStatus()
	self:PossessorPower()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:PossessorPower()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	---------------- charge shock therapy -----------------------------
	if CurTime() > self.ShockCD and !self:IsMeleeBusy() and !self:IsShockAttacking() and ply:KeyDown(IN_ATTACK2) then
	self:ChargeTherapy()
	end
	
	---------------- do shock therapy attack ---------------------------
	if self:IsShockAttacking() and self.ChargingTherapy == true and CurTime() > self.TherapyChargeCD then

	self:EndShockAttack()
	ParticleEffectAttach("therapy_spark",4, self,2)
	self:AddGesture(ACT_SPECIAL_ATTACK2,false)
	self:Custom_StopSound(self.TherapyAttackSound)
	self:Custom_StopSound(self.TherapyAttackDistSound)
	self.TherapyAttackSound = CreateSound(self,"dbd/doctor/shocktherapy"..math.random(1,5)..".mp3") 
	self.TherapyAttackSound:SetSoundLevel(85)
	self.TherapyAttackSound:PlayEx(0.8,100)
	
	self.TherapyAttackDistSound = CreateSound(self,"dbd/doctor/therapydistance.mp3") 
	self.TherapyAttackDistSound:SetSoundLevel(0)
	self.TherapyAttackDistSound:PlayEx(0.15,100)
	local therapyOrigin = self:GetPos()
	local therapyAngles = self:GetAngles()
	timer.Simple(0.8, function()
  		if IsValid(self) then
    		self:DoTherapyShockDamage(therapyOrigin, therapyAngles)
  		end
	end)
	
	timer.Simple(0.5,function() if IsValid(self) then 
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	end end)
	end
	
	------------------ Cancel shock therapy -------------
	if self.ChargingTherapy == true and !ply:KeyDown(IN_ATTACK2) then
	self:EndShockAttack()
	self.ShockCD = CurTime() + 0.5
	ply:PrintMessage(4,"")
	end	
	------------------ Cancel Static Blast -------------
	if self.ChargingBlast == true and !ply:KeyDown(IN_RELOAD) then
	self:EndShockAttack()
	self.ShockCD = CurTime() + 0.5
	ply:PrintMessage(4,"")
	end		
	
	---------------- charge static blast -----------------------------
	if CurTime() > self.ShockCD and CurTime() > self.BlastCD and !self:IsMeleeBusy() and !self:IsShockAttacking() and ply:KeyDown(IN_RELOAD) then
	self:StartBlastCharge()
	end


	


	end
	
	

end
------------------------------------------------   
function ENT:PrepareStaticBlast() 
	if !self:IsMeleeBusy() and !self:IsShockAttacking() and !self:HasEnemy() and !self:IsPossessed() and CurTime() > self.BlastCD and CurTime() > self.ShockCD then
	
	self:StartBlastCharge()
	
	
	end
	
	if self.ChargingBlast == true and CurTime() > self.DoBlastGestureCD then
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:AddGesture(ACT_SIGNAL1,false)
	end
	
end
------------------------------------------------
function ENT:StartBlastCharge()
	local remaining = self.BlastTime * (1 - math.Clamp(self.BlastFraction or 0, 0, 1))
	self.BlastDamageCD = CurTime() + remaining
	self.OpenCD = CurTime() + remaining + 0.5
	self.CanMelee = false
	self.ChargingBlast = true
	self.DoBlastGestureCD = CurTime() + 0.75
	self.RunSpeed = self.DefaultRunSpeed*self.BlastMoveMulti
	self.RunAnimRate = 1*self.BlastMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.BlastMoveMulti
	self.WalkAnimRate = 1*self.BlastMoveMulti
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	
	self:Custom_StopSound(self.BlastChargeSound)
	self:Custom_StopSound(self.BlastChargeDistSound)
	
	self.BlastChargeSound = nil
	self.BlastChargeSound = CreateSound(self,"dbd/doctor/blastcharge.mp3")
	self.BlastChargeSound:SetSoundLevel(90)
	self.BlastChargeSound:PlayEx(0.8,100)
	
	self.BlastChargeDistSound = nil
	self.BlastChargeDistSound = CreateSound(self,"dbd/doctor/blastchargedist.wav")
	self.BlastChargeDistSound:SetSoundLevel(0)
	self.BlastChargeDistSound:PlayEx(1,100)
end
------------------------------------------------
function ENT:DoStaticBlastAttack()
	if self.ChargingBlast == true and CurTime() > self.BlastDamageCD then
	
	self:Custom_StopSound(self.BlastAttackSound)
	self:Custom_StopSound(self.BlastAttackDistSound)
	self:Custom_StopSound(self.BlastChargeSound)
	self:Custom_StopSound(self.BlastChargeDistSound)
	
	self:EndShockAttack()

	self.BlastCD = CurTime() + self.BlastCDAdd
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK2,false)
	ParticleEffectAttach("doctor_staticblast",4, self,0)
	
	self.BlastAttackSound = nil
	self.BlastAttackSound = CreateSound(self,"dbd/doctor/staticblast.mp3")
	self.BlastAttackSound:SetSoundLevel(150)
	self.BlastAttackSound:PlayEx(0.9,100)	
	
	self.BlastAttackDistSound = nil
	self.BlastAttackDistSound = CreateSound(self,"dbd/doctor/blastdistance.wav")
	self.BlastAttackDistSound:SetSoundLevel(160)
	self.BlastAttackDistSound:Play()
	
	timer.Simple(0.25,function() if IsValid(self) then 
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2)
	self:DoStaticBlastDamage() end end)
	end
end
------------------------------------------------
function ENT:AIDontUseTherapy()
	if self:HasEnemy() then
        local enemy = self:GetEnemy()
        local madness = enemy:GetNWInt('docmadness', 0)
        local insane = enemy:GetNWBool('docinsane', false)
        -- Madness 2 is when 'docinsane' is true and madness >= 200 (adjust if needed)
        if insane and madness > 200 then
            -- Don't use Shock Therapy
            if self.ChargingTherapy then
                self:EndShockAttack()
            end
            return
        end
    end
end
------------------------------------------------
function ENT:DisableShockEnemyStatus()
	if self.ShockedEnemy == true and CurTime() > self.IllusionSpawnDurCD then
	self.ShockedEnemy = false
	end
end
------------------------------------------------   
function ENT:AISpawnMovingIllusion()
    if self.ShockedEnemy == false then return end ---- adding this to prevent loop lag (i hope)

    if self.ShockedEnemy == true and CurTime() > self.IllusionMoveSpawnCD and CurTime() > self.MoveIllusionLoopCD then
        self.MoveIllusionLoopCD = CurTime() + 0.25
        for k,v in RandomPairs(ents.GetAll()) do
            if self:Disposition(v) == D_HT and v:GetNWBool('docinsane',false) == true and CurTime() > self.IllusionMoveSpawnCD then

                self.IllusionMoveSpawnCD = CurTime() + self.IllusionMoveSpawnTime
                local illusion = ents.Create("npc_drg_dbdillusionmove")
                illusion:SetPos(v:DrG_RandomPos(3000,4500))
                illusion.LifeTime = self.MoveIllusionLifeTime
                illusion:Spawn()
                illusion:SetOwner(self)
                illusion:SetBodygroup(0,self:GetBodygroup(0))
                illusion:SetBodygroup(1,self:GetBodygroup(1))
                illusion.WeaponEnt:SetModel(self.WeaponEnt:GetModel())
                illusion:FaceInstant(v)
                illusion:SetNemesis(v)
                illusion:JoinFactions(self.Factions)

                -- Ensure illusion speed matches Doctor's current speed
                illusion.RunSpeed = self.DefaultRunSpeed
                illusion.WalkSpeed = self.DefaultRunSpeed
                illusion.DefaultRunSpeed = self.DefaultRunSpeed
				illusion.LungeTime = self.LungeTime
				illusion.LungeSpeedAdd = self.LungeSpeedAdd

            end
        end
    end
end
------------------------------------------------   
function ENT:AISpawnIllusion()
	if self.ShockedEnemy == false then return end ---- adding this to prevent loop lag (i hope)


	if self.ShockedEnemy == true and CurTime() > self.IllusionSpawnCD and CurTime() > self.IllusionLoopCD then
	self.IllusionLoopCD = CurTime() + 0.33
	for k,v in RandomPairs(ents.GetAll()) do
	if self:Disposition(v) == D_HT and CurTime() > self.IllusionSpawnCD  then
	
	self.IllusionSpawnCD = CurTime() + self.IllusionSpawnTime
	
	local illusion = ents.Create("npc_drg_dbdillusionstat")
	illusion:SetPos(v:DrG_RandomPos(90,180))
	illusion.LifeTime = self.IllusionLifeTime
	illusion:Spawn()
	illusion:SetOwner(self)
	illusion:SetBodygroup(0,self:GetBodygroup(0))
	illusion:SetBodygroup(1,self:GetBodygroup(1))
	illusion.WeaponEnt:SetModel(self.WeaponEnt:GetModel())
	illusion:FaceInstant(v)
	illusion:JoinFactions(self.Factions)

	illusion.RunSpeed = self.DefaultRunSpeed
	illusion.WalkSpeed = self.DefaultRunSpeed
	illusion.DefaultRunSpeed = self.DefaultRunSpeed
	
	end
	end

	end
end
------------------------------------------------
function ENT:DoStaticBlastDamage()

	for k,v in pairs(ents.GetAll()) do
	
	if self:IsViable(v) and self:Disposition(v) == D_HT then
	if self:GetPos():Distance(v:GetPos()) < self.BlastRadius then

	self:DealBlastDamage(v)
	
	end
	end end

end
------------------------------------------------
function ENT:DealBlastDamage(ent)
	self:SpotEntity(ent)

	if ent:IsNPC()then

	function ent:DoNPCStaticBlastDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	self:TakeDamageInfo(shockdmg)
	self:StopMoving()
	
	ParticleEffectAttach("victim_shock",4, self,0)
	
	-------------- timer setups ---------------
	
	if self:GetNWInt('docmadness',0) == 0 then
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
					else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					
					timer.Remove(enttimermadnessdecay)
					end
				 end)
				 
		local enttimermadnessalivechecksnpc = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
	
				timer.Create(enttimermadnessalivechecksnpc, 0.25, 600, function()
					if !IsValid(self)then
						timer.Remove(enttimermadnessdecay)
						timer.Remove(enttimermadnessalivechecksnpc)
					end					
				 end)
	end
	
	self:SetNWBool('docdbdrevealed',true)
	local enttimerrevealtemp = "Entity_DBDRevealTempo"..self:EntIndex().."_Timer"
	timer.Create(enttimerrevealtemp, doc.RevealTime, 1, function()
	if IsValid(self) then
	self:SetNWBool('docdbdrevealed',false)
	end
	end)
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.BlastMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)
	end
	end
	
	ent:DoNPCStaticBlastDamage(self.BlastDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	
	end
	
	
	--------------------------------------------
	-------------- Nextbot ---------------------
	--------------------------------------------
	
	if ent:IsNextBot()then

	function ent:DoNextBotStaticBlastDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	self:TakeDamageInfo(shockdmg)
	
	ParticleEffectAttach("victim_shock",4, self,0)
	
	
	-------------- timer setups ---------------
	
	if self:GetNWInt('docmadness',0) == 0 then
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
						else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					timer.Remove(enttimermadnessdecay)
					end
				 end)
				 
		local enttimermadnessalivechecksnpc = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
	
				timer.Create(enttimermadnessalivechecksnpc, 0.25, 600, function()
					if !IsValid(self)then
						timer.Remove(enttimermadnessdecay)
						timer.Remove(enttimermadnessalivechecksnpc)
					end					
				 end)
	end
	
	self:SetNWBool('docdbdrevealed',true)
	local enttimerrevealtemp = "Entity_DBDRevealTempo"..self:EntIndex().."_Timer"
	timer.Create(enttimerrevealtemp, doc.RevealTime, 1, function()
	if IsValid(self) then
	self:SetNWBool('docdbdrevealed',false)
	end
	end)
	
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.BlastMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)
	end
	end
	
	ent:DoNextBotStaticBlastDamage(self.BlastDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	
	end

	if ent:IsPlayer() then
	
	function ent:DoPlayerStaticBlastDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	
	self:TakeDamageInfo(shockdmg)
	
	self:ScreenFade( SCREENFADE.IN, Color( 75,75,75, 200 ), 0.5, 0 )
	self:ConCommand("pp_mat_overlay overlays/doctor/staticscreen"..math.random(1,3))
	timer.Simple(0.25,function() if IsValid(self) then self:ConCommand("pp_mat_overlay .") end end)
	ParticleEffectAttach("victim_shock",1, self,0)
	
	-------------- timer setups ---------------
	
	if self:GetNWInt('docmadness',0) == 0 then
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) and self:Alive() then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
					else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					self:SetNWBool('hasmadnessicon',false)
					timer.Remove(enttimermadnessdecay)
					end
				 end)
				 
		local enttimermadnessalivechecks = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
	
				timer.Create(enttimermadnessalivechecks, 0.25, 600, function()
					if !self:Alive() || !IsValid(self)then
						self:SetNWInt( 'docmadness',0)
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						timer.Remove(enttimermadnessdecay)
						timer.Remove(enttimermadnessalivechecks)
					end					
				 end)
	end
	
	self:SetNWBool('docdbdrevealed',true)
	local enttimerrevealtemp = "Entity_DBDRevealTempo"..self:EntIndex().."_Timer"
	timer.Create(enttimerrevealtemp, doc.RevealTime, 1, function()
	if IsValid(self) then
	self:SetNWBool('docdbdrevealed',false)
	end
	end)	
	
	
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.BlastMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	if doc.ShouldRenderIcon == true then
	self:SetNWBool('hasmadnessicon',true)
	end
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)
	end 
	

	end
	
	ent:DoPlayerStaticBlastDamage(self.BlastDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	end
	
	self.IllusionSpawnDurCD = CurTime() + self.IllusionSpawnDurTime
	self.IllusionMoveSpawnDurCD = CurTime() + self.IllusionMoveSpawnDurTime
	if self.ShockedEnemy == false then
	self.IllusionSpawnCD = CurTime() + self.IllusionSpawnTime
	self.IllusionMoveSpawnCD = CurTime() + self.IllusionMoveSpawnTime
	self.ShockedEnemy = true
	end
	
	self:DoVictimShockSound(ent)
	
	timer.Simple(0.33,function() if IsValid(self) then
	self:DoLaughSound()
	end end)
	

	
end
------------------------------------------------
function ENT:EntitiesInTherapyRect(origin, angles)
    origin = origin or (self:GetPos() + self:GetUp()*60)
    angles = angles or self:GetAngles()
    local forward = angles:Forward()
    local right = angles:Right()
    local up = angles:Up()
    local length = self.TherapyRectLength
    local width = self.TherapyRectWidth
    local height = self.TherapyRectHeight

    local found = {}
    for _, v in ipairs(ents.GetAll()) do
        if v ~= self and self:Disposition(v) == D_HT and self:IsViable(v) then
            local rel = v:WorldSpaceCenter() - origin
            local f = rel:Dot(forward)
            local r = rel:Dot(right)
            local u = rel:Dot(up)
            if f > 0 and f < length and math.abs(r) < width/2 and math.abs(u) < height/2 then
                table.insert(found, v)
            end
        end
    end
    return found
end
------------------------------------------------
function ENT:IsViable(ent) 
	if ent:IsPlayer() || ent:IsNextBot() || ent:IsNPC() then
	return true
	else
	return false
	end
end
------------------------------------------------   
function ENT:IsShockAttacking() 
	if self.ChargingBlast == true || self.ChargingTherapy == true then
	return true
	else
	return false
	end
end
------------------------------------------------   
function ENT:PrepareShockTherapy() 
	if !self:IsPossessed() and self:HasEnemy() and !self:IsMeleeBusy() and !self:IsShockAttacking() and CurTime() > self.ShockCD then
	local Enemy = self:GetEnemy()
	if Enemy:GetPos():Distance(self:GetPos()) < self.DoTherapyDist then

	self:ChargeTherapy()

	end
	end

	

	self:ReactInCoroutine(function(self)
	if self.ChargingTherapy == true and self:HasEnemy() and !self:IsPossessed() then
	self:FaceInstant(self:GetEnemy())
	end
	end)

end
------------------------------------------------   
function ENT:ChargeTherapy() 
	local remaining = self.TherapyChargeTime * (1 - math.Clamp(self.TherapyFraction or 0, 0, 1))
	self.TherapyChargeCD = CurTime() + remaining
	self.DisplayCD = CurTime() + remaining + 0.5
	self.TherapyCharges = 100
	self.CanMelee = false
	self.ChargingTherapy = true
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.RunSpeed = self.DefaultRunSpeed*self.TherapyMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.TherapyMoveMulti
	self:SetPoseParameter("treat_status",1)
	
	self:Custom_StopSound(self.TherapyChargeSound)
	self.TherapyChargeSound = CreateSound(self,"dbd/doctor/therapycharge"..math.random(1,3)..".mp3") 
	self.TherapyChargeSound:SetSoundLevel(85)
	self.TherapyChargeSound:PlayEx(0.8,100)
end
------------------------------------------------   
function ENT:AIDoTherapyAttack() 
	if self:HasEnemy() and self.ChargingTherapy == true and CurTime() > self.TherapyChargeCD then
	self:EndShockAttack()
	ParticleEffectAttach("therapy_spark",4, self,2)
	self:AddGesture(ACT_SPECIAL_ATTACK2,false)
	self:FaceInstant(self:GetEnemy())
	
	self:Custom_StopSound(self.TherapyAttackSound)
	self:Custom_StopSound(self.TherapyAttackDistSound)
	
	self.TherapyAttackSound = CreateSound(self,"dbd/doctor/shocktherapy"..math.random(1,5)..".mp3") 
	self.TherapyAttackSound:SetSoundLevel(85)
	self.TherapyAttackSound:PlayEx(0.30,100)
	
	self.TherapyAttackDistSound = CreateSound(self,"dbd/doctor/therapydistance.mp3") 
	self.TherapyAttackDistSound:SetSoundLevel(0)
	self.TherapyAttackDistSound:PlayEx(0.30,100)
	local therapyOrigin = self:GetPos()
	local therapyAngles = self:GetAngles()
	timer.Simple(0.8, function()
  		if IsValid(self) then
    		self:DoTherapyShockDamage(therapyOrigin, therapyAngles)
  		end
	end)
	
	timer.Simple(0.5,function() if IsValid(self) then 
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	end end)
	end
end
------------------------------------------------   
function ENT:EndShockAttack()
	local therapyCommitted = self.ChargingTherapy and CurTime() >= self.TherapyChargeCD
	local blastCommitted = self.ChargingBlast and CurTime() >= self.BlastDamageCD
	self.DisplayCD = CurTime() + 0.6
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self.MeleeCD = CurTime() + 1
	self.ShockCD = CurTime() + 2.5
	self.CanMelee = true
	self.ChargingTherapy = false
	self.ChargingBlast = false
	if therapyCommitted then self.TherapyFraction = 0 end
	if blastCommitted then self.BlastFraction = 0 end
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:RemoveGesture(ACT_SIGNAL1)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:SetPoseParameter("treat_status",0) 

	if self.TherapyChargeSound then
	self.TherapyChargeSound:ChangeVolume(0,0.15)
	end
	
	if self.BlastChargeSound then
	self.BlastChargeSound:ChangeVolume(0,0.15)
	end
end
------------------------------------------------   
function ENT:DoTherapyShockDamage(origin, angles)
    
	for _, v in ipairs(self:EntitiesInTherapyRect(origin, angles)) do

	--------------------------------------------
	--------------- NPC ------------------------
	--------------------------------------------

	if v:IsNPC()then

	function v:DoNPCShockTherapyDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	self:TakeDamageInfo(shockdmg)
	self:StopMoving()
	
	ParticleEffectAttach("victim_shock",4, self,0)
	
	-------------- timer setups ---------------
	
		local enttimermadnessalivechecks = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
				timer.Create(enttimermadnessalivechecks, 0.25, 600, function()
					if  !IsValid(self) then
						if timer.Exists(enttimermadnessdecay) then
						timer.Remove(enttimermadnessdecay)
						end
						if timer.Exists(enttimermadnessalivechecks) then
						timer.Remove(enttimermadnessalivechecks)
						end
					end					
				 end)
	
		
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
					else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					self:SetNWBool('hasmadnessicon',false)
					timer.Remove(enttimermadnessdecay)
					end
				 end)
	
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.TherapyMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)
	end
	end
	
	v:DoNPCShockTherapyDamage(self.TherapyDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	
	end
	
	
	--------------------------------------------
	-------------- Nextbot ---------------------
	--------------------------------------------
	
	if v:IsNextBot()then

	function v:DoNextBotShockTherapyDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	self:TakeDamageInfo(shockdmg)
	
	ParticleEffectAttach("victim_shock",4, self,0)
	
	
	-------------- timer setups ---------------
	
		local enttimermadnessalivechecks = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
				timer.Create(enttimermadnessalivechecks, 0.25, 600, function()
					if  !IsValid(self)then
						if timer.Exists(enttimermadnessdecay) then
						timer.Remove(enttimermadnessdecay)
						end
						if timer.Exists(enttimermadnessalivechecks) then
						timer.Remove(enttimermadnessalivechecks)
						end
					end					
				 end)
	
		
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
					else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					self:SetNWBool('hasmadnessicon',false)
					timer.Remove(enttimermadnessdecay)
					end
				 end)
	
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.TherapyMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)
	end
	end
	
	v:DoNextBotShockTherapyDamage(self.TherapyDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	
	end
	
	
	--------------------------------------------
	--------------- Player ---------------------
	--------------------------------------------
	if v:IsPlayer() then
	
	function v:DoPlayerShockTherapyDamage(dmg,doc,drainrate,drainamount,maxcharges)
	shockdmg = DamageInfo()
	shockdmg:SetDamage( dmg )
	shockdmg:SetAttacker(doc)
	shockdmg:SetInflictor(doc)
	shockdmg:SetDamageType(DMG_DISSOLVE) 
	
	self:TakeDamageInfo(shockdmg)
	
	self:ScreenFade( SCREENFADE.IN, Color( 75,75,75, 200 ), 0.5, 0 )
	self:ConCommand("pp_mat_overlay overlays/doctor/staticscreen"..math.random(1,3))
	timer.Simple(0.25,function() if IsValid(self) then self:ConCommand("pp_mat_overlay .") end end)
	ParticleEffectAttach("victim_shock",1, self,0)
	
	-------------- timer setups ---------------
	
	
		local enttimermadnessalivechecks = "Entity_DBDMadnessAliveChecks"..self:EntIndex().."_Timer"
		local enttimermadnessdecay = "Entity_DBDMadnessDecay"..self:EntIndex().."_Timer"
				timer.Create(enttimermadnessalivechecks, 0.25, 600, function()
					if !self:Alive() || !IsValid(self)then
						self:SetNWInt( 'docmadness',0)
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						if timer.Exists(enttimermadnessdecay) then
						timer.Remove(enttimermadnessdecay)
						end
						if timer.Exists(enttimermadnessalivechecks) then
						timer.Remove(enttimermadnessalivechecks)
						end
					end					
				 end)
	
		
		
				timer.Create(enttimermadnessdecay, drainrate, 600, function()
					if IsValid(self) and self:Alive() then
						self:SetNWInt( 'docmadness', math.max(0,self:GetNWInt('docmadness') - drainamount) ) 
					else
						self:SetNWBool('hasdocmadness',false)
						self:SetNWBool('docinsane',false)
						self:SetNWBool('hasmadnessicon',false)
						self:SetNWBool('docdbdrevealed',false)
						timer.Remove(enttimermadnessdecay)
					end
					
					if IsValid(self) and self:GetNWInt('docmadness',0) == 0 and self:GetNWBool('hasdocmadness',false) == true then
					self:SetNWBool('hasdocmadness',false)
					self:SetNWBool('docinsane',false)
					self:SetNWBool('hasmadnessicon',false)
					timer.Remove(enttimermadnessdecay)
					end
				 end)
	

	
	--------------- stat setups --------------

	if self:GetNWInt('docmadness',0) != maxcharges then
	self:SetNWInt( 'docmadness', math.min(300,self:GetNWInt('docmadness') + doc.TherapyMadIncrease) )
	self:SetNWBool('hasdocmadness',true)
	
	if doc.ShouldRenderIcon == true then
	self:SetNWBool('hasmadnessicon',true)
	end
	
	end
	if self:GetNWInt('docmadness',0) == 300  and self:GetNWBool('docinsane',false) == false then
	self:SetNWBool('docinsane',true)

	end 
	

	end
	
	v:DoPlayerShockTherapyDamage(self.TherapyDamage,self,self.MadnessDrainRate,self.MadnessDrainAmount,self.MaxMadCharges)
	end

	self.IllusionSpawnDurCD = CurTime() + self.IllusionSpawnDurTime
	self.IllusionMoveSpawnDurCD = CurTime() + self.IllusionMoveSpawnDurTime
	if self.ShockedEnemy == false then
	self.IllusionSpawnCD = CurTime() + self.IllusionSpawnTime
	self.IllusionMoveSpawnCD = CurTime() + self.IllusionMoveSpawnTime
	self.ShockedEnemy = true
	end 
	
	self:DoVictimShockSound(v)

	
	timer.Simple(0.33,function() if IsValid(self) then
	self:DoLaughSound()
	end end)
	end


end

function ENT:DoVictimShockSound(ent)
	if CurTime() > self.ShockSoundCD then
	
	ent:EmitSound("dbd/doctor/shock"..math.random(1,2)..".mp3",30,100)

	self.PossessorShockSound = CreateSound(self,"dbd/doctor/shock"..math.random(1,2)..".mp3")
	self.PossessorShockSound:SetSoundLevel(0)
	self.PossessorShockSound:PlayEx(15,100)
	
	end
end
------------------------------------------------   
function ENT:DrainTherapyCharges()
	if self.ChargingTherapy == true and !self:IsPossessed() then
 
 
	if !self:HasEnemy() then
	self.TherapyCharges = math.max(0,self.TherapyCharges - 2)
	end
	
	if self.TherapyCharges == 0 and self.ChargingTherapy == true then
	self:EndShockAttack()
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
	if self:IsPossessed() and self.CanMelee == true then
	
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
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true then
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
	self:EndShockAttack()
	self.MeleeCD = CurTime() + 3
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
	self.IsWiping = true
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/doctor/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.OpenCD = CurTime() + 3
	self:DoPropDamage()
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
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
	self.DisplayCD = CurTime() + self.LungeTime + 0.25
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
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/doctor/swing"..math.random(1,3)..".mp3",80,100)
	self:DoPropDamage()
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
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.TrapPlaceCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/doctor/swing"..math.random(1,3)..".mp3",80,100)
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
	self:EmitSound("dbd/doctor/impact"..math.random(1,3)..".mp3",70,100)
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
	self.DisplayCD = CurTime() + 3
	self.StunCD = CurTime() + 6
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.ChargingBlast = false
	self.ChargingTherapy = false
	self:ResetBloodLust()
	self:EndShockAttack()
	self.ShockCD = CurTime() +  4
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:Custom_StopSound(self.LaughSound)
	self.LaughSoundCD = CurTime() + 2
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()

	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/doctor/stun"..math.random(1,4)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(0.75,112)
	end

	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 3
	self.StunSound = CreateSound( self, "dbd/doctor/stun"..math.random(5,8)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(0.75,112)
	end	
	
	if self.StunSet == 3 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/doctor/stun"..math.random(9,11)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(0.75,112)
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
	ply:SetNWInt( 'docmadness',0)
	ply:SetNWBool('hasdocmadness',false)
	ply:SetNWBool('docinsane',false)
	ply:SetNWBool('hasmadnessicon',false)	
	self.PossessorFilter:AddPlayer(ply)


	if !self:IsShockAttacking() and !self:IsMeleeBusy() then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	end
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
	self.PossessorFilter:RemovePlayer(old)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.BlastChargeSound)
	self:Custom_StopSound(self.BlastChargeDistSound)
	self:Custom_StopSound(self.TherapyChargeSound)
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
