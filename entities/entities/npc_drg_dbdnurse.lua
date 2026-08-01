if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.PrintName = "The Nurse"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/nurse_ref.mdl"}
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
ENT.Factions = {"FACTION_DBDNURSE"}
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
ENT.WalkSpeed = 300
ENT.RunSpeed = 300
ENT.DefaultRunSpeed = 300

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
ENT.IsCharging = false
ENT.IsBlinking = false
ENT.CanFatigue = false
ENT.IsFatigued = false
ENT.BlinkState = false
ENT.FinishedBlink = false
ENT.PatrolBlink = true

ENT.Blinks = 0
ENT.MaxBlinks = 3
ENT.PatrolBlinkCD = 0
ENT.DisplayCD = 0

ENT.PowerCD = 0
ENT.PowerCDAdd = 4
ENT.EffectCD = 0
ENT.BlinkCD = 0
ENT.ChargeTime = 0
ENT.ChargeTimeAdd = 0.5
ENT.HardBlinkCD = 0
ENT.ForceFatigueCD = 0
ENT.ForceFatigueCDAdd = 1.5
ENT.FatigueRate = 1
ENT.TargetDist = 0
ENT.TargetPos = 0
ENT.StartFatigueTime = 0

ENT.BlinkMoveMulti = 0.5
ENT.FatigueMoveMulti = 0.25

ENT.PosBlinkTime = 0
ENT.PosBlinkTimeAdd = 0.1

ENT.PosBlinkSpeed = 900
ENT.BotBlinkSpeed = 350

-- Melee Attack --

ENT.IsMeleeAttacking = false
ENT.CanMelee = true
ENT.IsWiping = false 
ENT.MeleeDist = 180
ENT.MeleeAttackRange = 70
ENT.MeleeHitSpeedDecrease = 250
ENT.LungeTime = 1
ENT.LungeSpeedAdd = 250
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

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ChargeSet = 1
ENT.ChargeSoundCD = 0
ENT.ChargeSound = nil

ENT.AppearSet = 1
ENT.AppearSoundCD = 0
ENT.AppearSound = nil

ENT.FatigueSet = 1
ENT.FatigueSoundCD = 0
ENT.FatigueSound = nil

ENT.ImpactSoundCD = 0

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
    offset = Vector(7, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self:IsOnGround() then
      	self:Jump(64)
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
	self.PatrolBlinkCD = CurTime() + math.random(6,12)
	self.StunSet = math.random(1,2)
	self.BreathSet = math.random(1,3)
	self.BloodLustCD = CurTime() + 1
	self.PowerCD = CurTime() + 1
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	end)
	self.Blinks = 3
	
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/nurse_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()
	self.Blinks = self.MaxBlinks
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_nurse_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_nurse_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_nurse_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_nurse_speed", 1 )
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
	
	
	self.MaxBlinks = Creator:GetInfoNum( "dbd_nurse_blinks", 1 )
	self.BlinkMoveMulti = Creator:GetInfoNum( "dbd_nurse_chargemovemulti", 1 )
	self.FatigueMoveMulti = Creator:GetInfoNum( "dbd_nurse_fatiguemovemulti", 1 )
	self.FatigueRate = Creator:GetInfoNum( "dbd_nurse_fatigueanimrate", 1 )
	self.PosBlinkSpeed = Creator:GetInfoNum( "dbd_nurse_posblinkspeed", 1 )
	self.BotBlinkSpeed = Creator:GetInfoNum( "dbd_nurse_botblinkspeed", 1 )
	self.PowerCDAdd = Creator:GetInfoNum( "dbd_nurse_powercd", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_nurse_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end
	
	if Creator:GetInfoNum( "dbd_nurse_allowpatrolblink", 1 ) == 0 then self.PatrolBlink = false else self.PatrolBlink = true  end

	if Creator:GetInfoNum( "dbd_nurse_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	if Creator:GetInfoNum( "dbd_nurse_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_nurse_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_nurse_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_nurse_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_nurse_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,5))
	self:SetBodygroup(1,math.random(0,5))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/nurse_wep"..math.random(1,11)..".mdl")
	end

end

function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
       self:EmitSound(table.Random(self.SoundTbl_FootStep),self.StepSoundLevel,100)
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
	if self.IsKicking == false and self.SearchingLocker == true and self.IsCharging == false and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and self.IsCharging == false then
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/nurse/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:SetSoundLevel(75)
	self.BreathSound:PlayEx(0.33,100)

	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and self.IsCharging == false then
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 3
	self.BreathSound = CreateSound( self, "dbd/nurse/breath"..math.random(4,6)..".mp3" )
	self.BreathSound:SetSoundLevel(75)
	self.BreathSound:PlayEx(0.33,100)

	end
	
	if self.BreathSet == 3 and CurTime() > self.BreathCD and self.IsCharging == false then
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	self.BreathSound = CreateSound( self, "dbd/nurse/breath"..math.random(7,9)..".mp3" )
	self.BreathSound:SetSoundLevel(75)
	self.BreathSound:PlayEx(0.33,100)

	end

	
	end
end
------------------------------------------------    
function ENT:DoChargeSound()
	if CurTime() > self.ChargeSoundCD then
	
	self.ChargeSoundCD = CurTime() + 1
	self.ChargeSound = CreateSound( self, "dbd/nurse/charge1.mp3" )
	self.ChargeSound:SetSoundLevel(90)
	self.ChargeSound:PlayEx(0.75,math.random(95,105))

	end
end
------------------------------------------------    
function ENT:DoFatigueSound()
	if CurTime() > self.FatigueSoundCD then
	self.FatigueSoundCD = CurTime() + 1
	self.FatigueSound = CreateSound( self, "dbd/nurse/fatigue"..math.random(1,3)..".mp3" )
	self.FatigueSound:SetSoundLevel(80)
	self.FatigueSound:PlayEx(0.8,100)
	
	self:Custom_StopSound(self.AppearSound)
	self:Custom_StopSound(self.BreathSound)
	end
end
------------------------------------------------    
function ENT:DoAppearSound()
	if self.AppearSet == 1 and CurTime() > self.AppearSoundCD then
	self.AppearSoundCD = CurTime() + 1
	self.AppearSet = 2
	self.AppearSound = CreateSound( self, "dbd/nurse/appear"..math.random(1,2)..".mp3" )
	self.AppearSound:SetSoundLevel(100)
	self.AppearSound:PlayEx(1,100)
	end
	
	if self.AppearSet == 2 and CurTime() > self.AppearSoundCD then
	self.AppearSoundCD = CurTime() + 1
	self.AppearSet = 3
	self.AppearSound = CreateSound( self, "dbd/nurse/appear"..math.random(3,4)..".mp3" )
	self.AppearSound:SetSoundLevel(100)
	self.AppearSound:PlayEx(1,100)
	end
	
	if self.AppearSet == 3 and CurTime() > self.AppearSoundCD then
	self.AppearSoundCD = CurTime() + 1
	self.AppearSet = 4
	self.AppearSound = CreateSound( self, "dbd/nurse/appear"..math.random(5,6)..".mp3" )
	self.AppearSound:SetSoundLevel(100)
	self.AppearSound:PlayEx(1,100)
	end
	
	if self.AppearSet == 4 and CurTime() > self.AppearSoundCD then
	self.AppearSoundCD = CurTime() + 1
	self.AppearSet = 5
	self.AppearSound = CreateSound( self, "dbd/nurse/appear"..math.random(7,8)..".mp3" )
	self.AppearSound:SetSoundLevel(100)
	self.AppearSound:PlayEx(1,100)
	end
	
	if self.AppearSet == 5 and CurTime() > self.AppearSoundCD then
	self.AppearSoundCD = CurTime() + 1
	self.AppearSet = math.random(1,2)
	self.AppearSound = CreateSound( self, "dbd/nurse/appear"..math.random(9,10)..".mp3" )
	self.AppearSound:SetSoundLevel(100)
	self.AppearSound:PlayEx(1,100)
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
	self:DoBlinkEffect()
	if !self:IsAIDisabled() then
	
	self:StuckDetection()
	self:DBDNetWorkValues()
	end
end
------------------------------------------------   
function ENT:DBDNetWorkValues()
	self:SetNWInt('DBDNurseBlinks',self.Blinks)
	

	if CurTime() < self.PowerCD and self.IsBlinking == false and self.IsCharging == false then
	local value = math.Round(self.PowerCD-CurTime(),0)
	self:SetNWInt('DBDNursePowerCD',value)
	else
	self:SetNWInt('DBDNursePowerCD',0)
	end
	
	
	
	self:SetNWBool('DBDNurseBlinking',self.IsBlinking)
	self:SetNWBool('DBDNurseCharging',self.IsCharging)
	self:SetNWBool('DBDNurse_BlinkDisp',self.FinishedBlink)
	self:SetNWInt('DBDNurse_DispCD',self.DisplayCD)
	self:SetNWInt('DBDNurseChargeTime',self.PosBlinkTimeAdd)
	self:SetNWInt('DBDNurseBlinkTime',self.HardBlinkCD-CurTime())
 

	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.IsCharging and !self.IsBlinking then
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
	self:MeleeFaceEnemy()
	self:PrepareBlink()
	self:DoBlink()
	self:BlinkMovements()
	self:ForceEndBlink()
	self:DoFatigue()
	self:PossessorBlink()
	self:DoPatrolBlink()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	
	end 
end
------------------------------------------------  
function ENT:DoBlinkEffect()

	if self.IsBlinking == true then
	ParticleEffectAttach("nurse_handparticle",4,self,0)
	end

	if CurTime() > self.EffectCD and self.IsCharging == true then
	self.EffectCD = CurTime() + 0.5
	ParticleEffectAttach("nurse_handparticle",4,self,3)
	end
end
------------------------------------------------  
function ENT:DoPatrolBlink()
	if !self:IsPossessed() and !self:HasEnemy() and CurTime() > self.PatrolBlinkCD and self.PatrolBlink == true then
	
	if self.IsCharging == false and self.IsBlinking == false and !self:IsMeleeBusy() and CurTime() > self.PowerCD and CurTime() > self.BlinkCD and self.Blinks != 0 then
	self.TargetPos = self:RandomPos(self.WanderDist*2,self.WanderDist*3)
	if isvector(self.TargetPos) then
	self.TargetDist = self:GetPos():Distance(self.TargetPos)
	self:ChargeBlink()
	end
	end
	
	
	end
end	
------------------------------------------------
function ENT:PossessorBlink()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	if self.IsCharging == false and self.IsBlinking == false and !self:IsMeleeBusy() and CurTime() > self.PowerCD and CurTime() > self.BlinkCD and self.Blinks != 0 and ply:KeyDown(IN_ATTACK2) then
	self:ChargeBlink()
	end
	
	if self.IsCharging == true and !ply:KeyDown(IN_ATTACK2) then
	self.HardBlinkCD = CurTime() + self.PosBlinkTimeAdd
	self.OpenCD = CurTime() + self.PosBlinkTimeAdd
	self.DisplayCD = CurTime() + self.PosBlinkTimeAdd
	self.BlinkState = true
	self.IsBlinking = true
	self.IsCharging = false
	self:EmitSound("dbd/nurse/disappear.mp3",100,100)
	self:SetMaterial("models/dbd/nurse/cloak")
	self.WeaponEnt:SetMaterial("models/dbd/nurse/cloak")
	self:SetCollisionGroup(1)
	self:SetSolidMask(MASK_ALL)
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:AddGesture(ACT_LEAP,false)
	self.Blinks = math.max(0,self.Blinks - 1)
	ply:SetFOV( 125, 0.5,self )
	end
	
	if self.IsCharging == true and CurTime() > self.PosBlinkTime then
	self.PosBlinkTime = CurTime() + 0.15
	self.PosBlinkTimeAdd = math.min(2,self.PosBlinkTimeAdd + 0.1)
	end


	end
end
------------------------------------------------   
function ENT:PrepareBlink() 
	if self.IsCharging == false and self.IsBlinking == false and !self:IsPossessed() and !self:IsMeleeBusy() and self:HasEnemy() and CurTime() > self.PowerCD and CurTime() > self.BlinkCD and self.Blinks != 0 then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) > 600 and self.BlinkState == false then
	self.TargetDist = self:GetPos():Distance(Enemy:GetPos())
	self:ChargeBlink()
	end
	
	if Enemy:GetPos():Distance(self:GetPos()) > 250 and self.BlinkState == true then
	self.TargetDist = self:GetPos():Distance(Enemy:GetPos())
	self:ChargeBlink()
	end
	
	end
end
------------------------------------------------ 
function ENT:ChargeBlink()
	self.PosBlinkTimeAdd = 0.1
	self.CanMelee = false
	self.FinishedBlink = false
	self.IsCharging = true
	self.IsFatigued = false
	self.CanFatigue = false
	self.ChargeTime = CurTime() + self.ChargeTimeAdd + self.TargetDist*0.0006
	self:RemoveGesture(ACT_LEAP)
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	
	self.RunSpeed = self.DefaultRunSpeed*self.BlinkMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.BlinkMoveMulti
	
	self:DoChargeSound()
end
------------------------------------------------ 
function ENT:DoBlink()
	if !self:IsPossessed() and self.IsCharging == true and self.IsBlinking == false and CurTime() > self.ChargeTime then
	self.ChargeTime = CurTime() + 1
	
	self.HardBlinkCD = CurTime() + 0.5 + self.TargetDist*0.00025
	self.OpenCD = CurTime() + 0.5 + self.TargetDist*0.00025
	self:SetCollisionGroup(1)
	self.BlinkState = true
	self.IsBlinking = true
	self.FinishedBlink = true
	self.IsCharging = false
	self:SetSolidMask(MASK_ALL)
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:AddGesture(ACT_LEAP,false)
	self:SetMaterial("models/dbd/nurse/cloak")
	self.WeaponEnt:SetMaterial("models/dbd/nurse/cloak")
	self.Blinks = math.max(0,self.Blinks - 1)
	self:EmitSound("dbd/nurse/disappear.mp3",100,100)
	

	end
end
------------------------------------------------ 
function ENT:BlinkMovements()
	if self.IsBlinking == true then

	if self:HasEnemy() then
	local dist = math.Round(self:GetPos():Distance(self:GetEnemy():GetPos()),0)
	local num = self.BotBlinkSpeed + dist*2

	self:SetVelocity(self:GetAimVector()*num)
	else
	self:SetVelocity(self:GetAimVector()*self.PosBlinkSpeed)
	end

	
	
	end
end
------------------------------------------------ 
function ENT:ForceEndBlink()
	if self.IsBlinking == true then
	
	if CurTime() > self.HardBlinkCD then
	self:EndBlink()
	end
	
	
	if !self:IsPossessed() and self:HasEnemy() and self:GetPos():Distance(self:GetEnemy():GetPos()) < 45 then
	self:EndBlink()
	end
 
	if !self:IsPossessed() and !self:HasEnemy() and self:GetPos():Distance(self.TargetPos) < 45 then
	self:EndBlink()
	end
	
	end
	
	if !self:IsMeleeBusy() and self.BlinkState == true and self.IsBlinking == false and self.IsCharging == false and self.CanFatigue == false and CurTime() > self.ForceFatigueCD then
	self:StartFatigue(0.1)
	end
end
------------------------------------------------ 
function ENT:EndBlink()
	self.DoorCheckCD = CurTime() + 4
	self.FinishedBlink = true
	self:BackupNavTP()
	self.OpenCD = CurTime() + 2 + self.ForceFatigueCDAdd
	self.BlinkCD = CurTime() + 0.5
	self.PowerCD = CurTime() + 0.5
	self:SetSolidMask(MASK_NPCSOLID)
	self.ForceFatigueCD = CurTime() + self.ForceFatigueCDAdd
	self.IsBlinking = false
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.MeleeCD = CurTime() + 0.25
	self.CanMelee = true
	self:SetMaterial("")
	self.WeaponEnt:SetMaterial("")
	if self:IsStuckInEnemy() and navmesh.IsLoaded() then
		
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	self:SetPos(nav:GetRandomPoint())
	end
	
	if self:IsPossessed() then
	local ply = self:GetPossessor() 
	ply:SetFOV(0,0.25,self)
	end
	
	self:DoAppearSound()
	
end
------------------------------------------------
function ENT:BackupNavTP()
	if navmesh.IsLoaded() then
	local navnear = navmesh.GetNearestNavArea(self:GetPos(), true,25,false,false,TEAM_ANY)
	local navtploc = navmesh.GetNearestNavArea(self:GetPos(), true,900000,false,false,TEAM_ANY)
	
	if !self:IsPossessed() then

	
	if IsValid(navnear) then
	return elseif IsValid(navtploc) then
	self:SetPos(navtploc:GetCenter())
	end
	end
	
	if self:IsPossessed() then
	self:SetPos(navtploc:GetClosestPointOnArea(self:GetPos()) + self:GetUp()*25)
	end

end
end
------------------------------------------------
function ENT:ResetBlink()
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:RemoveGesture(ACT_LEAP)
	self:SetCollisionGroup(9)
	self.IsBlinking = false
	self.IsCharging = false
end
------------------------------------------------
function ENT:DoFatigue()
	if self.IsFatigued == false and self.CanFatigue == true and CurTime(BlinkCD) > self.StartFatigueTime then
	self.FinishedBlink = false
	self:DoFatigueSound()
	local duration = self:SequenceDuration(14)/self.FatigueRate
	self:PlaySequence("BlinkFatigueGest",self.FatigueRate)	
	self.Blinks = self.MaxBlinks
	self.MeleeCD = CurTime() + duration + 0.5
	self.DisplayCD = CurTime() + duration + 0.5
	self.OpenCD = CurTime() + duration + 0.5
	self.PowerCD = CurTime() + duration + 0.15 + self.PowerCDAdd
	self.BlinkCD = CurTime() + duration + 0.15
	self.IsFatigued = true
	self.CanFatigue = false
	self.BlinkState = false
	self:ResetBlink()
	self:BackupNavTP()
	self.RunSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.PatrolBlinkCD = CurTime() + math.random(8,16)
	timer.Simple(duration + 0.15,function() if IsValid(self) then
	self.IsFatigued = false
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	end end)
	end
end
------------------------------------------------
function ENT:StartFatigue(num)
	self.CanFatigue = true
	self.StartFatigueTime = CurTime() + num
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
	local skin = v:GetSkin(v)
	local cb = v:GetCollisionBounds()*0.5
	self.MeleeCD = CurTime() + 3
	self.BlinkCD = CurTime() + 3

	v:Fire("Use") 
	self:Custom_PlaySequence("DestroyWall",1)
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
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/nurse/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 2.25
	self:DoPropDamage()
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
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
	self:EmitSound("dbd/nurse/knifearm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self:ResetBlink()

end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	
	
	if self.BlinkState == true then
	self:ResetBlink()
	self:StartFatigue(0.5)
	end
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	
	self.IsWiping = true
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/nurse/swing"..math.random(1,3)..".mp3",80,100)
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
	local trail = util.SpriteTrail( self, 2, Color( 255, 255, 255 ), false, 1, 0.1, 0.25, 1 / ( 5 + 1 ) * 0.5, "trails/laser" )
	timer.Simple(0.5,function() if IsValid(trail) and IsValid(self) then trail:Remove() end end)

end
------------------------------------------------
function ENT:DoMeleeDamageCode(v)
	if self:NoWipeLimit(v) then
	self.WipeTime = 1.25
	self.WipeGest = ACT_RELOAD_LOW

	else
	self.WipeTime = 3
	self.WipeGest = ACT_MELEE_ATTACK2
	end
	
	local cds = self.WipeTime + 0.15

	self:DoPropDamage()
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.BlinkCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/nurse/swing"..math.random(1,3)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:AddGesture(self.WipeGest,false)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then

		if self.IsFatigued == false then
			self.RunSpeed = self.DefaultRunSpeed
			self.WalkSpeed = self.DefaultRunSpeed
			self.RunAnimRate = 1
			self.WalkAnimRate = 1
		end


	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self.ImpactSoundCD = CurTime() + 1
	self:EmitSound("dbd/nurse/impact"..math.random(1,3)..".mp3",80,100)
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
	self.DisplayCD = CurTime() + 3
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:SetMaterial("")
	self.WeaponEnt:SetMaterial("")
	self.BlinkCD = CurTime() + 3
	

	if self.IsCharging == true || self.IsBlinking == true then
	self:ResetBlink()
	end
	
	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/nurse/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(85)
	self.StunSound:PlayEx(0.9,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/nurse/stun"..math.random(3,4)..".mp3" )
	self.StunSound:SetSoundLevel(85)
	self.StunSound:PlayEx(0.9,100)
	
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
	old:SetFOV(0,0.25,self)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.ChargeSound)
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