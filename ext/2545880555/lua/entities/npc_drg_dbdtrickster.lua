if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Trickster"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/trickster_ref.mdl"}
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
ENT.Factions = {"FACTION_DBD","FACTION_DBDTRICKSTER"}
ENT.Frightening = true
ENT.Teamed = false
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 50
ENT.StepHeight = 20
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
ENT.SightFOV = 280
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --

ENT.Aiming = false
ENT.MainEvent = false
ENT.Fatigued = false
ENT.Throwing = false

ENT.AimCD = 0
ENT.CloseRangeCD = 0
ENT.AIStartThrowDist = 3000
ENT.AimToMeleeDist = 25

ENT.AIAimCD = 0
ENT.AIAimCDAdd = 3
ENT.AimCharges = 100
ENT.AimChargeDrainMultiAdd = 0
ENT.AimSide = "RIGHT"
ENT.AimMoveMulti = 0.8

ENT.Knives = 45
ENT.MaxKnives = 45
ENT.KnifeCD = 0
ENT.KnifeGainCD = 0
ENT.KnifeGainCDAdd = 0.5
ENT.KnifeGainAmount = 3
ENT.KnifeDamage = 6
ENT.KnifeHitEventAdd = 8
ENT.KnifeRicochetNum = 3
ENT.KnifeRicochetDmgAdd = 8

ENT.ThrowCD = 0
ENT.ThrowTCD = 0
ENT.ThrowCDAdd = 0.5
ENT.ThrowCDAddEvent = 0.25
ENT.MultiThrowCD = 0
ENT.ThrowRate = 2.8
ENT.ThrowRateAdd = 0
ENT.DefaultThrowRate = 2.8
ENT.EventThrowRate = 4

ENT.EventCharges = 0
ENT.MaxEventCharges = 100
ENT.EventDuration = 0
ENT.EventDurAdd = 12
ENT.EventChargeDrainCD = 0
ENT.EventChargeDrainRate = 1
ENT.EventChargeDrainAmount = 2

ENT.ButtonCD = 0

ENT.FatigueDuration = 0
ENT.FatigueDurAdd = 10
ENT.FatigueMoveMulti = 0.5

ENT.KnifeLTModel = nil
ENT.KnifeRTModel = nil


ENT.EventTimeText = 0
ENT.EventTimeCD = 0
ENT.FatigueTimeText = 0
ENT.FatigueTimeCD = 0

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

ENT.SoundTbl_FootStep = {"dbd/shared/concretestep1.wav","dbd/shared/concretestep2.wav", "dbd/shared/concretestep3.wav", "dbd/shared/concretestep4.wav"}

ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StepSound = nil

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSound = nil


ENT.FrenzySet = 1
ENT.FrenzyCD = 0
ENT.FrenzySound = nil

ENT.ChuckleSet = 1
ENT.ChuckleCD = 0
ENT.ChuckleSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.FatigueSet = 1
ENT.FatigueSoundCD = 0
ENT.FatigueSound = nil

ENT.InitFatigueSound = nil

ENT.WarningCD = 0
ENT.ImpactSoundCD = 0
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
    offset = Vector(7.5, 0, -5),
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
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1
	self:AvoidObstacles(false)
	self.AimCD = CurTime() + 0.5
	self.StunSet = math.random(1,2)
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.CloseRangeCD = CurTime() + math.random(4,8)
	self.FrenzySet = math.random(1,3)
	self.ChuckleCD = CurTime() + math.random(1,2)
	self.ChuckleSet = math.random(1,3)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trickster_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	
	
	
	self.KnifeLTModel = ents.Create("prop_dynamic")
	
	self.KnifeLTModel:SetModel("models/dbd/wepmodels/trickster_knifelt.mdl")
	self.KnifeLTModel:SetParent(self)
	self.KnifeLTModel:AddEffects(EF_BONEMERGE)
	self.KnifeLTModel:SetPos(self:GetPos())
	
	self.KnifeRTModel = ents.Create("prop_dynamic")
	
	
	self.KnifeRTModel:SetModel("models/dbd/wepmodels/trickster_knifert.mdl")
	self.KnifeRTModel:SetParent(self)
	self.KnifeRTModel:AddEffects(EF_BONEMERGE)
	self.KnifeRTModel:SetPos(self:GetPos())
	
	self.KnifeRTModel:SetNoDraw(true)
	self.KnifeLTModel:SetNoDraw(true)	
	
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats() end end)
	
	if game.SinglePlayer() then
	self.AimChargeDrainMultiAdd = 0
	self.ThrowRateAdd = 0
	else
	self.AimChargeDrainMultiAdd = 15
	self.ThrowRateAdd = 0.5
	end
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_trickster_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_trickster_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_trickster_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_trickster_speed", 1 )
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

	---------------------

	self.ThrowRate = Creator:GetInfoNum( "dbd_trickster_normthrowrate", 1 )
	self.MaxEventCharges = Creator:GetInfoNum( "dbd_trickster_maxeventcharges", 1 )
	self.EventDurAdd = Creator:GetInfoNum( "dbd_trickster_eventduration", 1 )
	self.EventChargeDrainRate = Creator:GetInfoNum( "dbd_trickster_eventdrainrate", 1 )
	self.EventChargeDrainAmount = Creator:GetInfoNum( "dbd_trickster_eventdrainamount", 1 )
	self.FatigueDurAdd = Creator:GetInfoNum( "dbd_trickster_fatiguetime", 1 )
	self.Knives = Creator:GetInfoNum( "dbd_trickster_knifeamount", 1 )
	self.MaxKnives = Creator:GetInfoNum( "dbd_trickster_knifeamount", 1 )
	self.KnifeDamage = Creator:GetInfoNum( "dbd_trickster_knifedamage", 1 )
	self.KnifeHitEventAdd = Creator:GetInfoNum( "dbd_trickster_knifehiteventadd", 1 )
	self.KnifeRicochetNum = Creator:GetInfoNum( "dbd_trickster_knifericochetamount", 1 )
	self.KnifeRicochetDmgAdd = Creator:GetInfoNum( "dbd_trickster_ricochetdamageadd", 1 )
	self.KnifeGainAmount = Creator:GetInfoNum( "dbd_trickster_knifegainamount", 1 )

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_trickster_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_trickster_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_trickster_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_trickster_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_trickster_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_trickster_weapon", 1 ))
	self:SetSkin(Creator:GetInfoNum( "dbd_trickster_skin", 1 ) - 1)
	else 

	self:SetBodygroup(0,math.random(0,3))
	self:SetBodygroup(1,math.random(0,3))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trickster_wep"..math.random(1,4)..".mdl")
	self:SetSkin(math.random(0,1))
	end

end

function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
    end
	
	
	if event == "DBD.ThrowLT" then
	self.AimSide = "LEFT"
	
	
		if self.MainEvent == false and CurTime() > self.KnifeCD then
			self.KnifeCD = CurTime() + 0.1
			self.Knives = math.max(0,self.Knives - 1)
		end
	
		if self:IsPossessed() then
		self:CreateKnifeEntityPossessed()
		else
		self:CreateKnifeEntity()
		end
		
	end
	
	if event == "DBD.ThrowRT" then
	self.AimSide = "RIGHT"
	
		if self.MainEvent == false and CurTime() > self.KnifeCD then
			self.KnifeCD = CurTime() + 0.1
			self.Knives = math.max(0,self.Knives - 1)
		end
	
		if self:IsPossessed() then
		self:CreateKnifeEntityPossessed()
		else
		self:CreateKnifeEntity()
		end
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
		self.IsKicking = true
		self.MeleeCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self.DisplayCD = CurTime() + 3
		self.AimCD = CurTime() + 3		
		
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and self.Aiming == false and !self:HasEnemy() then
	
	self.BreathCD = CurTime() + math.random(2,3)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/trickster/breath"..math.random(1,2)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(60)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and self.Aiming == false and !self:HasEnemy() then
	self.BreathSound = CreateSound( self, "dbd/trickster/breath"..math.random(3,4)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(60)	
	self.BreathCD = CurTime() + math.random(2,3)
	self.BreathSet = 1
	
	end
	end
end
------------------------------------------------    
function ENT:DoFrenzySound()
	if CurTime() > self.FrenzyCD and self.Aiming == false and self.Fatigued == false then
	
	if self.FrenzySet == 1 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.FrenzySet = 2
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(1,3)..".mp3" )
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzySound:PlayEx(1,100)
	end
	
	if self.FrenzySet == 2 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(4,6)..".mp3" )
	self.FrenzySound:PlayEx(1,100)
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(1,3)
	self.FrenzySet = 3
	
	end
	
	if self.FrenzySet == 3 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(7,9)..".mp3" )
	self.FrenzySound:PlayEx(1,100)
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(1,3)
	self.FrenzySet = 4
	
	end
	
	if self.FrenzySet == 4 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(10,12)..".mp3" )
	self.FrenzySound:PlayEx(1,100)
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(1,3)
	self.FrenzySet = 5
	
	end

	if self.FrenzySet == 5 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(13,16)..".mp3" )
	self.FrenzySound:PlayEx(1,100)
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(1,3)
	self.FrenzySet = 6
	
	end	
	
	if self.FrenzySet == 6 and CurTime() > self.FrenzyCD and self.Aiming == false and self:HasEnemy() then
	self.FrenzySound = CreateSound( self, "dbd/trickster/frenzy"..math.random(17,18)..".mp3" )
	self.FrenzySound:PlayEx(1,100)
	self.FrenzySound:SetSoundLevel(80)	
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(1,3)
	self.FrenzySet = math.random(1,3)
	
	end
	
	
	end
end
------------------------------------------------    
function ENT:DoChuckleSound()
	if CurTime() > self.ChuckleCD and self.Aiming == true and self.Fatigued == false then
	
	if self.ChuckleSet == 1 and CurTime() > self.ChuckleCD and self.Aiming == true then
	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = 2
	self.ChuckleSound = CreateSound( self, "dbd/trickster/chuckle"..math.random(1,2)..".mp3" )
	self.ChuckleSound:SetSoundLevel(85)
	self.ChuckleSound:PlayEx(1,100)
	end
	
	if self.ChuckleSet == 2 and CurTime() > self.ChuckleCD and self.Aiming == true then
	self.ChuckleSound = CreateSound( self, "dbd/trickster/chuckle"..math.random(3,4)..".mp3" )
	self.ChuckleSound:PlayEx(1,100)
	self.ChuckleSound:SetSoundLevel(85)	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = 3
	
	end
	
	if self.ChuckleSet == 3 and CurTime() > self.ChuckleCD and self.Aiming == true then
	self.ChuckleSound = CreateSound( self, "dbd/trickster/chuckle"..math.random(5,6)..".mp3" )
	self.ChuckleSound:PlayEx(1,100)
	self.ChuckleSound:SetSoundLevel(85)	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = 4
	
	end
	
	if self.ChuckleSet == 4 and CurTime() > self.ChuckleCD and self.Aiming == true then
	self.ChuckleSound = CreateSound( self, "dbd/trickster/chuckle"..math.random(7,8)..".mp3" )
	self.ChuckleSound:PlayEx(1,100)
	self.ChuckleSound:SetSoundLevel(85)	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = 5
	
	end

	if self.ChuckleSet == 5 and CurTime() > self.ChuckleCD and self.Aiming == true then
	self.ChuckleSound = CreateSound( self, "dbd/trickster/Chuckle"..math.random(9,10)..".mp3" )
	self.ChuckleSound:PlayEx(1,100)
	self.ChuckleSound:SetSoundLevel(85)	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = 6
	
	end	
	
	if self.ChuckleSet == 6 and CurTime() > self.ChuckleCD and self.Aiming == true then
	self.ChuckleSound = CreateSound( self, "dbd/trickster/chuckle"..math.random(11,12)..".mp3" )
	self.ChuckleSound:PlayEx(1,100)
	self.ChuckleSound:SetSoundLevel(85)	
	self.ChuckleCD = CurTime() + math.random(2,3)
	self.FrenzyCD = CurTime() + math.random(1,3)
	self.ChuckleSet = math.random(1,3)
	
	end
	
	
	end
end
------------------------------------------------    
function ENT:DoFatigueSound()
	if CurTime() > self.FatigueSoundCD and self.Fatigued == true then
	
	if self.FatigueSet == 1 and CurTime() > self.FatigueSoundCD and self.Fatigued == true then
	
	self.FatigueSoundCD = CurTime() + math.random(2,2.5)
	self.FrenzyCD = CurTime() + 1
	self.FatigueSet = 2
	self.FatigueSound = CreateSound( self, "dbd/trickster/fatiguebreath"..math.random(1,2)..".mp3" )
	self.FatigueSound:SetSoundLevel(80)
	self.FatigueSound:PlayEx(1,100)
	end
	
	if self.FatigueSet == 2 and CurTime() > self.FatigueSoundCD and self.Fatigued == true then
	self.FatigueSound = CreateSound( self, "dbd/trickster/fatiguebreath"..math.random(3,4)..".mp3" )
	self.FatigueSound:PlayEx(1,100)
	self.FatigueSound:SetSoundLevel(80)	
	self.FatigueSoundCD = CurTime() + math.random(2,2.5)
	self.FrenzyCD = CurTime() + 1
	self.FatigueSet = 3
	
	end
	
	if self.FatigueSet == 3 and CurTime() > self.FatigueSoundCD and self.Fatigued == true then
	self.FatigueSound = CreateSound( self, "dbd/trickster/fatiguebreath5.mp3" )
	self.FatigueSound:PlayEx(1,100)
	self.FatigueSound:SetSoundLevel(80)	
	self.FatigueSoundCD = CurTime() + math.random(2,2.5)
	self.FrenzyCD = CurTime() + 1
	self.FatigueSet = 1
	
	end

	
	
	end
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------   
function ENT:Custom_PlaySequenceMove(anim,playback)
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
	self:DBDNetworkValues()
	
	self:DrainAimCharges()
	self:DrainAimChargesNoEnemy()
end
------------------------------------------------   
function ENT:DBDNetworkValues()

	------ status -------
	
	self:SetNWBool('DBDTrickster_Aiming',self.Aiming)
	self:SetNWBool('DBDTrickster_Fatigued',self.Fatigued)
	self:SetNWBool('DBDTrickster_MainEvent',self.MainEvent)
	self:SetNWBool('DBDTrick_Throwing',self.Throwing)
	
	self:SetNWInt('DBDTrickster_Charges',self.EventCharges)
	self:SetNWInt('DBDTrickster_MaxCharges',self.MaxEventCharges)
	self:SetNWInt('DBDTrickster_Knives',self.Knives)
	self:SetNWInt('DBDTrick_DispCD',self.DisplayCD)
	----------- Event Cooldown --------------
	if CurTime() < self.EventDuration then
	local cd = math.Round(self.EventDuration-CurTime(),0)
	self:SetNWInt('DBDTrickster_EventDuration',cd)
	end
	
	----------- Fatigue Cooldown --------------
	if CurTime() < self.FatigueDuration then
	local cd = math.Round(self.FatigueDuration-CurTime(),0)
	self:SetNWInt('DBDTrickster_FatigueTime',cd)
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
	self:FootstepSurfaceCode()
	self:DoEnemyPoseParameters()
	self:PrepareAimCode()

	self:ExitNoKnives()
	self:RegainKnives()
	self:AIDoMainEvent()
	self:CheckFatigue()
	self:EndFatigue()
	self:PossessorKnifeCode()
	self:CountDownPossessorText()
	self:DrainEventCharges()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:DoFrenzySound()
	self:DoChuckleSound()
	self:DoFatigueSound()
	self:StuckDetection()
	self:AIToggleThrow()
	if self:HasEnemy() then
	local v = self:GetEnemy()
	
	
	
	
	end
	
	if CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self:RemovePatrol(self:GetPatrol())
	
	end
	end 
end
------------------------------------------------   
function ENT:AIToggleThrow() 
	if self.Aiming == true and CurTime() > self.ThrowCD and self:HasEnemy() then
	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
		if !trace.HitWorld then
		
			if self.Throwing == false then
			
			self:EnableThrow()
			
			end
			
		elseif self.Throwing == true then
		
		self:DisableThrow()
	
		end
	
	end
end
------------------------------------------------   
function ENT:DrainEventCharges() 
	if CurTime() > self.EventChargeDrainCD and self.EventCharges != 0 and self.MainEvent == false and self.Aiming == false then
	
	self.EventChargeDrainCD = CurTime() + self.EventChargeDrainRate
	self.EventCharges = math.max(0,self.EventCharges - self.EventChargeDrainAmount)
	
	end


end
------------------------------------------------   
function ENT:CountDownPossessorText()
	if self.MainEvent == true and self:IsPossessed() and CurTime() > self.EventTimeCD then
	self.EventTimeCD = CurTime() + 1
	self.EventTimeText = math.max(0,self.EventTimeText - 1)
	end

	if self.Fatigued == true and self:IsPossessed() and CurTime() > self.FatigueTimeCD then
	self.FatigueTimeCD = CurTime() + 1
	self.FatigueTimeText = math.max(0,self.FatigueTimeText - 1)
	end

end
------------------------------------------------   
function ENT:PossessorKnifeCode() 
	if self:IsPossessed() and self.HasPower == true then
	local ply = self:GetPossessor()
	
	
	if !self.IsKicking and CurTime() > self.AimCD and !self:IsMeleeBusy() and self.Aiming == false and self.Fatigued == false and ply:KeyDown(IN_ATTACK2) then
	self:AimKnives()
	end
	
	if !self.IsKicking and  CurTime() > self.AimCD and !self:IsMeleeBusy() and self.Aiming == true and self.MainEvent == false and !ply:KeyDown(IN_ATTACK2) then
	self:CancelAim()
	end
	
	---------- Toggle Throwing -----------------
	
	if !self.IsKicking and  CurTime() > self.ThrowCD and !self:IsMeleeBusy() and self.Aiming == true and ply:KeyDown(IN_ATTACK) then

	if self.Throwing == false then
	self:EnableThrow()
	
	end

	end
	
	if CurTime() > self.ThrowCD and !self:IsMeleeBusy() and self.Aiming == true and self.Throwing == true and !ply:KeyDown(IN_ATTACK)  and CurTime() > self.ThrowTCD then
	self:DisableThrow()
	end
	
	---------------------------------------------------
	
	if !self.IsKicking and CurTime() > self.ThrowCD and !self:IsMeleeBusy() and CurTime() > self.ButtonCD and self.EventCharges == self.MaxEventCharges and self.MainEvent == false and ply:KeyDown(IN_RELOAD) then
	self:AimKnives()
	self:StartMainEvent()
	end
	
	if !self.IsKicking and  CurTime() > self.ButtonCD and !self:IsMeleeBusy() and self.MainEvent == true and ply:KeyPressed(IN_RELOAD) then
	self.ButtonCD = CurTime() + 1
	self:DoFatigue()
	end
	
	end
end
------------------------------------------------   
function ENT:CheckFatigue() 
	if self.Aiming == true and self.MainEvent == true and CurTime() > self.EventDuration then
	self:DoFatigue()
	end
end
------------------------------------------------   
function ENT:DoFatigue() 
	self:DisableThrow()
	self:StopCustomSounds()
	self.FatigueTimeText = self.FatigueDurAdd
	self.MeleeCD = CurTime() + 3.25
	self.AimCD = CurTime() + 3.25
	self.OpenCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.EventCharges = 0
	self.ThrowRate = self.DefaultThrowRate
	self.ThrowCD = CurTime() + self.FatigueDurAdd
	self.FatigueDuration = CurTime() + self.FatigueDurAdd
	self.MainEvent = false
	self.Aiming = false	
	self.Fatigued = true
	self.CanMelee = true
	self.KnifeRTModel:SetNoDraw(true)
	self.KnifeLTModel:SetNoDraw(true)
	self:AddGesture(ACT_RANGE_ATTACK2,false)
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
	self.RunAnimRate = 1*self.FatigueMoveMulti
	self.WalkAnimRate = 1*self.FatigueMoveMulti
	self.RunSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.InitFatigueSound = CreateSound(self,"dbd/trickster/fatigue.mp3")
	self.InitFatigueSound:SetSoundLevel(80)
	self.InitFatigueSound:PlayEx(0.8,100)
	timer.Simple(3,function() if IsValid(self) then 
	self.EventCharges = 0
	self:RemoveGesture(ACT_RANGE_ATTACK2)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.WeaponEnt:SetNoDraw(false) 
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2) end end)

end
------------------------------------------------   
function ENT:StunFatigue() 
	if self.MainEvent == true then
	self.MeleeCD = CurTime() + 2.5
	self.AimCD = CurTime() + 3.25
	self.FatigueTimeText = self.FatigueDurAdd
	self.EventCharges = 0
	self.ThrowRate = self.DefaultThrowRate
	self.ThrowCD = CurTime() + self.FatigueDurAdd
	self.FatigueDuration = CurTime() + self.FatigueDurAdd
	self.MainEvent = false
	self.Aiming = false	
	self.Fatigued = true
	self.CanMelee = true
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.WeaponEnt:SetNoDraw(false) 
	self.KnifeRTModel:SetNoDraw(true)
	self.KnifeLTModel:SetNoDraw(true)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2)
	end
end
------------------------------------------------   
function ENT:EndFatigue() 
	if self.Fatigued == true and CurTime() > self.FatigueDuration then
	self.Fatigued = false
	self:StopCustomSounds()
	end
end
------------------------------------------------   
function ENT:AIDoMainEvent() 
	if !self:IsPossessed() and self:HasEnemy() and self.Aiming == true and self.MainEvent == false and self.Knives != 0 and self.EventCharges == self.MaxEventCharges then
	self:StartMainEvent()
	end
end
------------------------------------------------   
function ENT:StartMainEvent() 
	self:DisableThrow()
	self.EventTimeText = self.EventDurAdd
	self.EventDuration = CurTime() + self.EventDurAdd
	self.ThrowCD = CurTime() + 1
	self.ButtonCD = CurTime() + 1
	self.MainEvent = true
	self:AddGesture(ACT_RANGE_ATTACK1,true)
	self.ThrowRate = self.EventThrowRate
	self.KnifeRTModel:SetNoDraw(false)
	self.KnifeLTModel:SetNoDraw(false)
	self:EmitSound("dbd/trickster/entermainevent.mp3",125,100)
end
------------------------------------------------   
function ENT:RegainKnives() 
	if self.Aiming == false and CurTime() > self.ThrowCD and CurTime() > self.KnifeGainCD then
	
	self.KnifeGainCD = CurTime() + self.KnifeGainCDAdd
	self.Knives = math.min(self.MaxKnives,self.Knives + self.KnifeGainAmount)
	
	end
end
------------------------------------------------   
function ENT:ExitNoKnives()
	if self.Aiming == true and self.Knives == 0 and self.MainEvent == false then
	
	self:CancelAim()
	
	end
end
------------------------------------------------ 
function ENT:IsInRangeTrick(Enemy)
	if Enemy:GetPos():Distance(self:GetPos()) < self.AIStartThrowDist and self:Visible(Enemy) then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) > self.AIStartThrowDist and self:Visible(Enemy) then return true end
end
------------------------------------------------   
function ENT:PrepareAimCode() 
	if self.HasPower and self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self.Fatigued == false and self.HasPower == true and self.Knives > self.MaxKnives*0.5 and self.Aiming == false and CurTime() > self.AimCD and CurTime() > self.AIAimCD then
	
	local Enemy = self:GetEnemy()
	if self:IsInRangeTrick(Enemy) then
	
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	self:AimKnives()
	
	end end	
	
	end
end
------------------------------------------------   
function ENT:AimKnives() 
	self.CanMelee = false
	self.Aiming = true
	self.AimCD = CurTime() + 1
	self.ThrowCD = CurTime() + 1
	self.AimCharges = 100
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_ANGRY
	self:EmitSound("dbd/trickster/aim"..math.random(1,4)..".mp3",80,100)
	self.RunAnimRate = 1.25
	self.WalkAnimRate = 1.25
	self.RunSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	self.WeaponEnt:SetNoDraw(true)
	self.KnifeRTModel:SetNoDraw(false)
	self.KnifeLTModel:SetNoDraw(false)
	self.ChuckleCD = CurTime() + math.random(2,4)
	self.FrenzyCD = CurTime() + math.random(2,4)
	timer.Simple(1,function() if IsValid(self) and self.Aiming == true then self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1) end end)
end
------------------------------------------------   
function ENT:CancelAim() 
	self:DisableThrow()
	self.MeleeCD = CurTime() + 1
	self.AimCD = CurTime() + 1
	self.AIAimCD = CurTime() + 1 + self.AIAimCDAdd
	self.ThrowCD = CurTime() + 1
	self.OpenCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1
	self.CloseRangeCD = CurTime() + math.random(3,6)
	self.EventChargeDrainCD = CurTime() + 1
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK2,false)
	self.CanMelee = true
	self.Aiming = false
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	timer.Simple(0.5,function() if IsValid(self) then 
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/trickster/putaway"..math.random(1,2)..".mp3",80,100)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.WeaponEnt:SetNoDraw(false) 
	self.KnifeRTModel:SetNoDraw(true)
	self.KnifeLTModel:SetNoDraw(true)
	self.ChuckleCD = CurTime() + math.random(2,4)
	self.FrenzyCD = CurTime() + math.random(2,4)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2) end end)
end
------------------------------------------------   
function ENT:StunCancelAim() 
	self:DisableThrow()
	self.MeleeCD = CurTime() + 0.5
	self.AimCD = CurTime() + 0.5
	self.AIAimCD = CurTime() + 0.5 + self.AIAimCDAdd
	self.ThrowCD = CurTime() + 0.5
	self.CanMelee = true
	self.Aiming = false
	self.RunAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkAnimation = ACT_RUN
	self.WalkSpeed = self.DefaultRunSpeed
	self.IdleAnimation = ACT_IDLE
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.WeaponEnt:SetNoDraw(false)
	self.KnifeRTModel:SetNoDraw(true)
	self.KnifeLTModel:SetNoDraw(true)
end
------------------------------------------------   
function ENT:DrainAimChargesNoEnemy() 
	if self.Aiming == true and !self:HasEnemy() and !self:IsPossessed() then
	local amount = 3 + self.AimChargeDrainMultiAdd
	
	self.AimCharges = math.max(0,self.AimCharges - amount*0.45)

	if self.AimCharges == 0 and self.Aiming == true then
	
	
	if self.MainEvent == false then
	self:CancelAim()
	else
	self:DoFatigue()
	end
	
	end
	
	end
end
------------------------------------------------   
function ENT:DrainAimCharges() 

	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() and self.MainEvent == false then

	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	local amount = 1.5 + self.AimChargeDrainMultiAdd
	if trace.HitWorld then	
	
	self.AimCharges = math.max(0,self.AimCharges - amount*0.5)
	end
	
	if !trace.HitWorld then
	
	self.AimCharges = math.min(100,self.AimCharges + amount*0.25)

	
	end
	
	if self.AimCharges == 0 and self.Aiming == true then
	
	self:CancelAim()
	
	end
	end
end
------------------------------------------------  
function ENT:GetThrowDir()
if self.AimSide == "RIGHT" then return self:GetPos() + self:GetForward()*-10 + self:GetUp()*52  + self:GetRight()*math.random(7,9)
else 
return self:GetPos() + self:GetForward()*-10 + self:GetUp()*56  + self:GetRight()*math.random(-7,-9)
end
end
------------------------------------------------   
function ENT:CreateKnifeEntity() 

	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	
	
	local knife = ents.Create("obj_dbd_tricksterknife")
	knife:SetPos(self:GetThrowDir())
	knife:SetOwner(self)
	knife:SetAngles((self:GetAimVector():GetNormal()):Angle()) 	
	knife:SetPhysicsAttacker(self)
	knife.KnifeDamage = self.KnifeDamage
	knife.KnifeHitEventAdd = self.KnifeHitEventAdd
	knife.KnifeRicochetNum = self.KnifeRicochetNum
	knife.KnifeRicochetDmgAdd = self.KnifeRicochetDmgAdd
	knife:Spawn()
	knife:Activate()
	self:EmitSound("dbd/trickster/throw"..math.random(1,4)..".mp3",80,math.random(95,120))
	knife:DrG_AimAt(Enemy:GetPos(),1000)
	constraint.NoCollide(self,knife,0,0)
	constraint.NoCollide(knife,self,0,0)
	local phys = knife:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()
	
	local DistanceAdd =  150 + self:GetPos():Distance(Enemy:GetPos())*999999999999
	local DistAddUp = self:GetPos():Distance(Enemy:GetPos())*0.08
	local Dir =  self:GetAimVector()
	local DirPlayerLeft  = self:GetAimVector() + self:GetRight()*0.045
	local DirPlayerRight  = self:GetAimVector() + self:GetRight()*-0.045
	local DirPlayerLeftSprint = self:GetAimVector() + self:GetRight()*math.random(0.088,0.092)
	local DirPlayerRightSprint  = self:GetAimVector() + self:GetRight()*math.random(-0.088,-0.092)
	
	
	if Enemy:IsNextBot() || Enemy:IsNPC() then
	phys:SetVelocity( Dir*DistanceAdd )
	phys:AddVelocity( self:GetUp()*DistAddUp)	
	end
	
	
	
	
	if Enemy:IsPlayer() then
	local ply = Enemy
	local dist = math.min(math.random(7,12),self:GetPos():Distance(ply:GetPos())*0.025)
	local multi = math.random(10,12)*0.01
	local vel = ply:GetVelocity()*multi
	local displacement = vel*dist
	phys:SetVelocity(Dir*DistanceAdd )
	phys:AddVelocity( self:GetUp()*DistAddUp + displacement)
	


	end
	end
	end
end
------------------------------------------------   
function ENT:CreateKnifeEntityPossessed() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local knife = ents.Create("obj_dbd_tricksterknife")
	knife:SetPos(self:GetThrowDir())
	knife:SetOwner(self)
	knife:SetAngles((self:GetAimVector():GetNormal()):Angle()) 	
	knife:SetPhysicsAttacker(self)
	knife.KnifeDamage = self.KnifeDamage
	knife.KnifeHitEventAdd = self.KnifeHitEventAdd
	knife.KnifeRicochetNum = self.KnifeRicochetNum
	knife.KnifeRicochetDmgAdd = self.KnifeRicochetDmgAdd
	knife:Spawn()
	knife:Activate()
	//constraint.NoCollide(self,knife,0,0)
	//constraint.NoCollide(knife,self,0,0)
	self:EmitSound("dbd/trickster/throw"..math.random(1,4)..".mp3",80,math.random(95,120))
	local phys = knife:GetPhysicsObject() 
	if IsValid(phys) then
	phys:SetMass(1)
	phys:Wake()
	local dist = self:PossessorTrace().HitPos
	phys:SetVelocity((dist - self:LocalToWorld(Vector(0,0,10)))*100) 

	end
	end
end
------------------------------------------------   
function ENT:EnableThrow()
	self.ThrowTCD = CurTime() + 0.5
	self.Throwing = true
	self:AddGesture(ACT_SIGNAL1,false)
	timer.Simple(0.2222,function() if IsValid(self) and self.Throwing == true then
	self:RemoveGesture(ACT_SIGNAL1)
	
	if self.MainEvent == true then
	self:AddGesture(ACT_IDLE_AIM_AGITATED,false)
	else
	self:AddGesture(ACT_IDLE_STIMULATED,false)
	end
	
	end end) 
end
------------------------------------------------
function ENT:DisableThrow()
	self.Throwing = false
	self:RemoveGesture(ACT_SIGNAL1)
	self:RemoveGesture(ACT_IDLE_STIMULATED)
	self:RemoveGesture(ACT_IDLE_AIM_AGITATED)
end
------------------------------------------------   
function ENT:IsMeleeBusy()
    if self.IsMeleeAttacking == true || self.IsWiping == true then
	return true
	else
	return false
	end
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and self.IsMeleeAttacking == false and self.CanMelee == true and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	if  self.BloodLustLevel >= self.MaxBloodlustCharges and !self:IsPossessed() and self.Aiming == true then return elseif 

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
	if !self.Aiming and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self.AimCD = CurTime() + 3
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
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:WeaponSwingEffect()
	self:EmitSound("dbd/trickster/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.AimCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:DoPropDamage()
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

function ENT:StartMeleeAttack()
	
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/trickster/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.OpenCD = CurTime() + self.LungeTime + 0.5
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.RunAnimRate = 1.25
	self.WalkAnimRate = 1.25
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
	self.AimCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:WeaponSwingEffect()
	self:ResetBloodLust()
	self:EmitSound("dbd/trickster/swing"..math.random(1,3)..".mp3",80,100)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	self:DoPropDamage()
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

	self:EmitSound("dbd/trickster/wipe"..math.random(1,2)..".mp3",75,100)
	
	local cds = self.WipeTime + 0.15
	self:WeaponSwingEffect()
	self:DoPropDamage()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.AimCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/trickster/swing"..math.random(1,3)..".mp3",70,100)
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
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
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
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	
	self:EmitSound("dbd/trickster/impact"..math.random(1,2)..".mp3",70,100)
	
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
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:StunFatigue()
	self:StunCancelAim()
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2_LOW)
	self:RemoveGesture(ACT_RANGE_ATTACK2)
	self:RemoveAllGestures()
	self.MeleeCD = CurTime() + 2.8
	end
end
------------------------------------------------------------------------------------------------
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/trickster/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/trickster/recover"..math.random(1,4)..".mp3",70,100) end end)
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/trickster/stun"..math.random(3,4)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/trickster/recover"..math.random(1,4)..".mp3",70,100) end end)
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
	
	
	if self.Aiming == true then 
	if self.MainEvent == false then
	self:CancelAim()
	else
	self:DoFatigue()
	end
	end
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.FrenzySound)
	self:Custom_StopSound(self.ChuckleSound)
	self:Custom_StopSound(self.InitFatigueSound)
	self:Custom_StopSound(self.Fatiguesound)
	self.BreathCD = CurTime() + math.random(3,4)
	self.ChuckleCD = CurTime() + math.random(3,4)
	self.FrenzyCD = CurTime() + math.random(3,4)
	self.FatigueSoundCD = CurTime() + 2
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
		
		if self.Aiming == true then
		self:CancelAim()
		self:DisableThrow()
		self:RemoveAllGestures()
		end
		
		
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