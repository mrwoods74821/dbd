if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Mastermind"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/mastermind_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 72)
ENT.BehaviourType = AI_BEHAV_BASE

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
ENT.Factions = {"FACTION_DBDMASTERMIND"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 3000
ENT.Deceleration = 3000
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
ENT.SightFOV = 300
ENT.SightRange = 15000
ENT.MinLuminosity = 0

ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.SevMins = false
ENT.Dashing = false
ENT.Dashed = false
ENT.Grabbed = false
ENT.Aiming = false
ENT.Charging = false
ENT.PowerDoor = true
ENT.GrabEnt = nil
ENT.TentEnt = nil
ENT.FinishChargeTime = 0
ENT.SmashDamage = 50
ENT.ThrowDamage = 50
ENT.SlapDamage = 50
ENT.ColDamage = 25

ENT.MaxDashes = 2
ENT.Dashes = 2
ENT.DashSpeed = 2000
ENT.DashDur = 0.75
ENT.DashEndCD = 0
ENT.GrabCD = 0
ENT.DoCooldownCD = 0

ENT.ThrowSpeed = 1650

ENT.RegainCD = 0
ENT.RegainRate = 3

ENT.AIPowerCD = 0
ENT.PowerCD = 0
ENT.DisplayCD = 0
ENT.CloseRangeCD = 0
ENT.AimCharges = 0


ENT.ChargeAnimRate = 1
ENT.CDAnimRate = 1

ENT.SevDur = 0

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

ENT.ImpactSoundCD = 0



-- Normal Breathing --
ENT.SNormalS = nil
ENT.SNormalSCD = 0
ENT.SNormalSTbl = {}
-- Breaths while running --
ENT.SRunS = nil
ENT.SRunSCD = 0
ENT.SRunSTbl = {}
-- Search --
ENT.SearchS = nil
ENT.SearchSCD = 0
ENT.SearchSTbl = {}
-- Stun --
ENT.StunS = nil
ENT.StunSCD = 0
ENT.StunSL = "A"
ENT.StunSTbl = {}
-- Stun Dialogue --
ENT.StunDS = nil
ENT.StunDSCD = 0
ENT.StunDSL = "A"
ENT.StunDSLTbl = {}
ENT.StunDSTbl = {}
-- Locker Grab --
ENT.LockGS = nil
ENT.LockGSCD = 0
ENT.LockGSL = "A"
ENT.LockGSTbl = {}
-- Killed --
ENT.KillS = nil
ENT.KillSCD = 0
ENT.KillSL = "A"
ENT.KillSTbl = {}
-- Dash Taunt --
ENT.DashTS = nil
ENT.DashTSCD = 0
ENT.DashTSL = "A"
ENT.DashTSTbl = {}
-- Dash --
ENT.DashS = nil
ENT.DashSCD = 0
ENT.DashSTbl = {}
-- VO Attack --
ENT.AttackS = nil
ENT.AttackSCD = 0
ENT.AttackSTbl = {}
-- VO Cooldown --
ENT.VCDS = nil
ENT.VCDSCD = 0
ENT.VCDSTbl = {}
-- Hook Dialogue --
ENT.HookS = nil
ENT.HookSCD = 0
ENT.HookSL = "A"
ENT.HookSTbl = {}
-- Laugh --
ENT.LaughS = nil
ENT.LaughSCD = 0
ENT.LaughSTbl = {}

-- Soundtrack --
ENT.ST = nil
ENT.STCD = 0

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
    offset = Vector(7.5, 0, 2),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.StuckCharges < 25 and CurTime() > self.DisplayCD and !self.Aiming then
      self:Jump(50)
	  end
    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.MeleeCD = CurTime() + 1
	self.PowerCD = CurTime() + 1
	self.KillSCD = CurTime() + math.random(6,12)
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_dynamic_ornament")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/mastermind_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:AddEffects(EF_PARENT_ANIMATES)
	self.WeaponEnt:SetPos(self:GetPos())
	
	timer.Simple(0.001,function() if IsValid(self) then self:SetCustomStats()

	end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()
	local Creator = self:GetCreator()

	if Creator:GetInfoNum( "dbd_mastermind_sevmins", 1 ) == 1 then self:ActivateSevMins(Creator) end

	if IsValid(self:GetCreator()) and Creator:GetInfoNum( "dbd_mastermind_sevmins", 1 ) != 1 then
    for _, ply in ipairs(player.GetAll()) do
        if ply:IsListenServerHost() and ply:GetInfoNum( "dbd_killer_useserver", 1 ) == 1 then
            Creator = ply
        end
    end

	self.MeleeDamage = Creator:GetInfoNum( "dbd_mastermind_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_mastermind_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_mastermind_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_mastermind_speed", 1 )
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
		
	self.MaxDashes = Creator:GetInfoNum( "dbd_mastermind_maxdashes", 1 )	
	self.Dashes = Creator:GetInfoNum( "dbd_mastermind_maxdashes", 1 )
		
	self.DashDur = Creator:GetInfoNum( "dbd_mastermind_dashdur", 1 )
		
	self.DashSpeed = Creator:GetInfoNum( "dbd_mastermind_dashspeed", 1 )
		
	self.RegainRate = Creator:GetInfoNum( "dbd_mastermind_regainrate", 1 )
		
	self.ThrowSpeed = Creator:GetInfoNum( "dbd_mastermind_throwspeed", 1 )
		
	self.SmashDamage = Creator:GetInfoNum( "dbd_mastermind_smashdamage", 1 )
		
	self.ThrowDamage = Creator:GetInfoNum( "dbd_mastermind_throwdmg", 1 )
		
	self.SlapDamage = Creator:GetInfoNum( "dbd_mastermind_slapdamage", 1 )
		
	self.ColDamage = Creator:GetInfoNum( "dbd_mastermind_coldamage", 1 )
	
	self.ChargeAnimRate = Creator:GetInfoNum( "dbd_mastermind_chargerate", 1 )
	
	self.CDAnimRate = Creator:GetInfoNum( "dbd_mastermind_cdrate", 1 )
	
	self:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_mastermind_destroydoors", 1 ) == 1 then self.PowerDoor = false else self.PowerDoor = true  end

	if Creator:GetInfoNum( "dbd_mastermind_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	if Creator:GetInfoNum( "dbd_mastermind_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ActivateSevMins(Creator)
	self.DisplayCD = CurTime() + 7
	self.OpenCD = CurTime() + 7
	self.MeleeCD = CurTime() + 7
	self.PowerCD = CurTime() + 7
	self.SevDur = CurTime() + 420
	self.SevMins = true
	self:SetOmniscient(true)
	self:SetHealthRegen(50)
	self.SightFOV = 200
	self:Custom_PlaySequence("Spawn")
	self.DefaultRunSpeed = 400
	self:SetMoveSpeed(400)
	self.ChargeAnimRate = 3.5
	self.CDAnimRate = 3.5
	self.MaxDashes = 3
	self.Dashes = 3
	self.DashDur = 1.1
	self.DashSpeed = 2500
	self.RegainRate = 1
	self.ThrowSpeed = 2000
	self.SmashDamage = 125
	self.ThrowDamage = 125
	self.SlapDamage = 250
	self.ColDamage = 100
	
	self.MeleeDamage = Creator:GetInfoNum( "dbd_killer_damage", 1 )*3
	
	self.MeleeHitSpeedDecrease = Creator:GetInfoNum( "dbd_killer_wipespeed_decrease", 1 )
	self.LungeSpeedAdd = Creator:GetInfoNum( "dbd_killer_lungespeedadd", 1 )
	self.LungeTime = Creator:GetInfoNum( "dbd_killer_lungetime", 1 )
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_killer_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_killer_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_killer_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime
	
	self.StepSoundLevel = Creator:GetInfoNum( "dbd_killer_stepsndlvl", 1 )
	self.BreathSoundLevel = Creator:GetInfoNum( "dbd_killer_breathsndlvl", 1 )
	self.SpotDuration = Creator:GetInfoNum( "dbd_killer_spotdur", 1 )
	
	self:SetMaxHealth(math.max(2500,Creator:GetInfoNum( "dbd_killer_health", 1 )*5))
	self:SetHealth(math.max(2500,Creator:GetInfoNum( "dbd_killer_health", 1 )*5))
	
	timer.Simple(0.5,function() if IsValid(self) then self:EmitSound("dbd/mastermind/vo/sevenmins_"..math.random(1,2)..".mp3",100,100) end end)
	

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_mastermind_randomc", 1 ) == 0 then

	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_mastermind_head", 1 ) - 1)
	self:SetBodygroup(2,Creator:GetInfoNum( "dbd_mastermind_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_mastermind_weapon" ))
	else 

	self:SetBodygroup(1,math.random(0,1))
	self:SetBodygroup(2,math.random(0,1))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/mastermind_wep"..math.random(1,2)..".mdl")
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		local soundfs = Sound(table.Random(self.SoundTbl_FootStep))
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,soundfs,filter)
		self.StepSound:SetSoundLevel(80)
		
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
------------------------------------------------ 
math.randomseed(os.time())
function ENT:FYShuffle( tInput )
    local tReturn = {}
    for i = #tInput, 1, -1 do
        local j = math.random(i)
        tInput[i], tInput[j] = tInput[j], tInput[i]
        table.insert(tReturn, tInput[i])
    end

    return tReturn

end 
------------------------------------------------    
function ENT:OnIdle()
	if !self.Dashing and !self.Aiming and !self.Grappled then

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
	if !self.Aiming and !self.Dashing and self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
		self.PowerCD = CurTime() + 3.5
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:Custom_PlaySequence("SearchAttack")
		lock:SearchFound(self)	
		timer.Simple(0.44,function() if IsValid(self) then self:DBD_LockerFoundSound() end end)
		else
		self:Custom_PlaySequence("Search")
		lock:SearchEmpty(self)
		timer.Simple(0.25,function() if IsValid(self) then self:DBD_LockerSearchSound() end end)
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
	if self:IsMoving() then
	self:DBD_RunStatusSound()
	else
	self:DBD_NormalStatusSound()
	end
end
------------------------------------------------
function ENT:DBD_RunStatusSound()
	if CurTime() > self.SRunSCD then
	
	local count = table.Count(self.SRunSTbl)
	if count == 0 then

	for count = 1, 23, 1 do
	table.insert(self.SRunSTbl,"dbd/mastermind/vo/status_run_"..count..".mp3")
	end

	self:FYShuffle(self.SRunSTbl)
	end
	local picked = table.maxn(self.SRunSTbl)
	local sound = self.SRunSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.SRunSTbl )
	
	self:Custom_StopSound(self.SNormalS)
	self:Custom_StopSound(self.SRunS)
	
	self.SRunSCD = CurTime() + 1
	self.SNormalSCD = CurTime() + 2
	self.SRunS = nil
	self.SRunS = CreateSound( self, whspsnd )
	self.SRunS:SetSoundLevel(80) 
	self.SRunS:PlayEx(0.75,100)
		
	end
end
------------------------------------------------
function ENT:DBD_NormalStatusSound()
	if CurTime() > self.SNormalSCD then
	
	local count = table.Count(self.SNormalSTbl)
	if count == 0 then

	for count = 1, 21, 1 do
	table.insert(self.SNormalSTbl,"dbd/mastermind/vo/status_normal_"..count..".mp3")
	end

	self:FYShuffle(self.SNormalSTbl)
	end
	local picked = table.maxn(self.SNormalSTbl)
	local sound = self.SNormalSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.SNormalSTbl )
	
	self:Custom_StopSound(self.SNormalS)
	self:Custom_StopSound(self.SRunS)
	self.SNormalSCD = CurTime() + math.random(3,6)
	self.SRunSCD = CurTime() + 2
	self.SNormalS = nil
	self.SNormalS = CreateSound( self, whspsnd )
	self.SNormalS:SetSoundLevel(80) 
	self.SNormalS:PlayEx(0.75,100)
		
	end
end
------------------------------------------------
function ENT:DBD_DashSound()
	if CurTime() > self.DashSCD then
	
	local count = table.Count(self.DashSTbl)
	if count == 0 then

	for count = 1, 5, 1 do
	table.insert(self.DashSTbl,"dbd/mastermind/vo/dash_"..count..".mp3")
	end

	self:FYShuffle(self.DashSTbl)
	end
	local picked = table.maxn(self.DashSTbl)
	local sound = self.DashSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.DashSTbl )
	
	self:StopCustomSounds()

	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.DashSCD = CurTime() + 0.5
	self.DashS = nil
	self.DashS = CreateSound( self, whspsnd )
	self.DashS:SetSoundLevel(95) 
	self.DashS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_AttackSound()
	if CurTime() > self.AttackSCD then
	
	local count = table.Count(self.AttackSTbl)
	if count == 0 then

	for count = 1, 11, 1 do
	table.insert(self.AttackSTbl,"dbd/mastermind/vo/grunt_attack_"..count..".mp3")
	end

	self:FYShuffle(self.AttackSTbl)
	end
	local picked = table.maxn(self.AttackSTbl)
	local sound = self.AttackSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.AttackSTbl )
	
	self:StopCustomSounds()
	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.AttackSCD = CurTime() + 1
	self.AttackS = nil
	self.AttackS = CreateSound( self, whspsnd )
	self.AttackS:SetSoundLevel(95) 
	self.AttackS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_DashTauntSound()
	if CurTime() > self.DashTSCD then
	 
	local count = table.Count(self.DashTSTbl)
	if count == 0 then

	for count = 1, 4, 1 do
	table.insert(self.DashTSTbl,"dbd/mastermind/vo/dash_taunt_"..count..".mp3")
	end

	self:FYShuffle(self.DashTSTbl)
	end
	
	local picked = table.maxn(self.DashTSTbl)
	local sound = self.DashTSTbl[picked]
	local whspsnd = Sound(sound)
	
	local killscd = self.KillSCD - CurTime()
	table.remove( self.DashTSTbl )
	
	self:StopCustomSounds()
	
	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.KillSCD = CurTime() + killscd + 3
	self.DashTSCD = CurTime() + math.random(12,24)
	self.DashTS = nil
	self.DashTS = CreateSound( self, whspsnd )
	self.DashTS:SetSoundLevel(95) 
	self.DashTS:PlayEx(1,100)
		
	end  
end
------------------------------------------------
function ENT:DBD_KillSound()
	if CurTime() > self.KillSCD then
	
	local count = table.Count(self.KillSTbl)
	if count == 0 then

	for count = 1, 9, 1 do
	table.insert(self.KillSTbl,"dbd/mastermind/vo/down_"..count..".mp3")
	end

	self:FYShuffle(self.KillSTbl)
	end
	local picked = table.maxn(self.KillSTbl)
	local sound = self.KillSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.KillSTbl )
	
	self:StopCustomSounds()

	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.KillSCD = CurTime() + math.random(8,24)
	self.KillS = nil
	self.KillS = CreateSound( self, whspsnd )
	self.KillS:SetSoundLevel(95) 
	self.KillS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_LockerSearchSound()
	if CurTime() > self.SearchSCD then
	
	local count = table.Count(self.SearchSTbl)
	if count == 0 then

	for count = 1, 11, 1 do
	table.insert(self.SearchSTbl,"dbd/mastermind/vo/search_"..count..".mp3")
	end

	self:FYShuffle(self.SearchSTbl)
	end
	local picked = table.maxn(self.SearchSTbl)
	local sound = self.SearchSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.SearchSTbl )
	
	self:StopCustomSounds()

	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4 
	self.SearchSCD = CurTime() + 0.5
	self.SearchS = nil
	self.SearchS = CreateSound( self, whspsnd )
	self.SearchS:SetSoundLevel(95) 
	self.SearchS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_LockerFoundSound()
	if CurTime() > self.LockGSCD then
	
	local count = table.Count(self.LockGSTbl)
	if count == 0 then

	for count = 1, 2, 1 do
	table.insert(self.LockGSTbl,"dbd/mastermind/vo/locker_"..count..".mp3")
	end

	self:FYShuffle(self.LockGSTbl)
	end
	local picked = table.maxn(self.LockGSTbl)
	local sound = self.LockGSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.LockGSTbl )
	
	self:StopCustomSounds()

	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.LockGSCD = CurTime() + 0.5
	self.LockGS = nil
	self.LockGS = CreateSound( self, whspsnd )
	self.LockGS:SetSoundLevel(95) 
	self.LockGS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_StunSound()
	if CurTime() > self.StunSCD then
	
	local count = table.Count(self.StunSTbl)
	if count == 0 then

	for count = 1, 5, 1 do
	table.insert(self.StunSTbl,"dbd/mastermind/vo/grunt_"..count..".mp3")
	end

	self:FYShuffle(self.StunSTbl)
	end
	local picked = table.maxn(self.StunSTbl)
	local sound = self.StunSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.StunSTbl )
	
	self:Custom_StopSound(self.SNormalS)
	self:Custom_StopSound(self.SRunS)
	self:Custom_StopSound(self.StunS)
	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.StunSCD = CurTime() + 2
	self.StunS = nil
	self.StunS = CreateSound( self, whspsnd )
	self.StunS:SetSoundLevel(95) 
	self.StunS:PlayEx(1,100)
		
	end
end
------------------------------------------------
function ENT:DBD_StunDialogueSound()
	if CurTime() > self.StunDSCD then
	
	local count = table.Count(self.StunDSTbl)
	if count == 0 then

	for count = 1, 4, 1 do
	table.insert(self.StunDSTbl,"dbd/mastermind/vo/stun_"..count..".mp3") 
	end
	self:FYShuffle(self.StunDSTbl)
	end	
	
	
	
	local picked = table.maxn(self.StunDSTbl)
	local sound = self.StunDSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove(self.StunDSTbl)
	
	self:Custom_StopSound(self.SNormalS)
	self:Custom_StopSound(self.SRunS)
	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.StunDSCD = CurTime() + math.random(8,12)
	self.StunDS = nil
	self.StunDS = CreateSound( self, whspsnd )
	self.StunDS:SetSoundLevel(95) 
	self.StunDS:PlayEx(1,100)
			
	end
end
------------------------------------------------
function ENT:DBD_LaughSound()
	if CurTime() > self.LaughSCD then
	
	local count = table.Count(self.LaughSTbl)
	if count == 0 then

	for count = 1, 6, 1 do
	table.insert(self.LaughSTbl,"dbd/mastermind/vo/laugh_"..count..".mp3")
	end

	self:FYShuffle(self.LaughSTbl)
	end
	local picked = table.maxn(self.LaughSTbl)
	local sound = self.LaughSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.LaughSTbl )
	
	self:StopCustomSounds()
	
	self.SRunSCD = CurTime() + 4
	self.SNormalSCD = CurTime() + 4
	self.LaughSCD = CurTime() + 2
	self.LaughS = nil
	self.LaughS = CreateSound( self, whspsnd )
	self.LaughS:SetSoundLevel(85) 
	self.LaughS:PlayEx(1,100)
		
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
	self:DBDNetworkValues()
	self:AIDashChecks()
	self:DashGrabDetection()
	if !self.Dashing then
	self:StuckDetection()
	end
	
	if self.SevMins and CurTime() > self.SevDur then
	self:EmitSound("dbd/mastermind/vo/down_6.mp3",100,100)
	self:Remove()
	PrintMessage(3,"Mastermind 'Albert Wesker' has left the game (disconnect by user)")

	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	self:SetNWInt('DBDMM_Dashes',self.Dashes)
	self:SetNWInt('DBDMM_DispCD',self.DisplayCD)
	self:SetNWBool('DBDMM_Aiming',self.Aiming)
	self:SetNWBool('DBDMM_Dashing',self.Dashing)
	self:SetNWBool('DBDMM_SevMins',self.SevMins)
	self:SetNWInt('DBDMM_ReloadTime',self.RegainRate)
	self:SetNWInt('DBDMM_ReloadDur',self.RegainCD-CurTime())
	self:SetNWInt('DBDMM_SevDur',self.SevDur-CurTime())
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
		

	end end end
		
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
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:MeleeFaceEnemy()
	self:PrepareAimCode()
	self:AIDoCharge()
	self:RegainDashCharges()
	self:DashCDAnimChecks()
	self:DashTimeEnd()
	self:AICancelChecks()
	self:PossessorControls()
	self:FinishCharge()
	
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end

function ENT:AICancelChecks()
	if !self:IsPossessed() and self.Aiming and !self.Dashing and !self:HasEnemy() then
		
		self:DoDashCooldown()
		
	end
end
------------------------------------------------   
function ENT:PossessorControls() 
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local m1down = ply:KeyDown(IN_ATTACK)
	local m2down = ply:KeyDown(IN_ATTACK2)
	local aiming = self.Aiming
	local dashing = self.Dashing
	local aimcd = CurTime() > self.PowerCD
	local dispcd = CurTime() > self.DisplayCD
	local dashes = self.Dashes
	if dashes != 0 and !aiming and m2down and aimcd then
	self:ChargePower()
	end
	
	if aiming and !m2down and aimcd and !dashing and  CurTime() > self.DisplayCD then
	self:DoDashCooldown()
	end
	
	if !dashing and aiming and m1down and aimcd and self.HasPower and  CurTime() > self.DisplayCD then
	self:DoCharge()
	end
	
	end
end
------------------------------------------------
function ENT:RemoveTent()
if IsValid(self.TentEnt) then self.TentEnt:Remove() end
end
------------------------------------------------
function ENT:CreateTentacle(seq,rate)
	
	self:RemoveTent()

	self.TentEnt = ents.Create("prop_dynamic_ornament")
	local tent = self.TentEnt
	
	tent:SetModel("models/dbd/wepmodels/mm_tent.mdl")
	tent:SetPos(self:GetPos())
	tent:SetParent(self)
	tent:AddEffects(EF_BONEMERGE)

	
	tent:ResetSequenceInfo()
	
	tent:ResetSequence(seq)
	tent:SetPlaybackRate(rate)
end
------------------------------------------------
function ENT:RegainDashCharges()
	if !self.Aiming and !self.Dashing and CurTime() > self.RegainCD and self.Dashes != self.MaxDashes then
	self.RegainCD = CurTime() + self.RegainRate
	self.Dashes = math.min(self.MaxDashes,self.Dashes + 1)
	end
end
------------------------------------------------   
function ENT:SetMoveAnims(anim)
	self.RunAnimation = anim
	self.WalkAnimation = anim
end
function ENT:SetMoveSpeed(speed)
	self.RunSpeed = speed
	self.WalkSpeed = speed
end
------------------------------------------------   
function ENT:PrepareAimCode() 
	if !self:IsPossessed() and !self:IsMeleeBusy() and self.Dashes >= self.MaxDashes*0.55 and self.HasPower and !self.Aiming and !self.Dashing and self:HasEnemy() and CurTime() > self.AIPowerCD and CurTime() > self.PowerCD then
	
	local Enemy = self:GetEnemy()
	
		if self:IsInRangeMM(Enemy) then
	
			local Dist = self:GetPos():Distance(Enemy:GetPos())
			local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
			if !trace.HitWorld then
			self:ChargePower()
			end 
		
		end 
	
	end
end
------------------------------------------------
function ENT:IsInRangeMM(Enemy)
	if  Enemy:GetPos():Distance(self:GetPos()) < 1000 and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist and self:Visible(Enemy) then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then return true end
end
------------------------------------------------
function ENT:DashGrabDetection()

	if !self:IsAIDisabled() and self.Dashing and !IsValid(self.GrabEnt) and !self.Grabbed  then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*42 + self:GetAimVector()*5,self.MeleeAttackRange*0.6)) do 
		
		if v:IsNPC() || v:IsPlayer() then
				
				if self:Disposition(v) == D_HT and CurTime() > self.GrabCD then
				self:ReactInCoroutine(function(self) self:PauseCoroutine(0.05) end)
				self.GrabCD = CurTime() + 0.5
				
				self:CreateGrabEnt(v)
				self:DisableGrabVictim(v)
				
		end
		
		end
		
		if v:IsNextBot() and CurTime() > self.GrabCD then
			if self:Disposition(v) == D_HT then
			self.GrabCD = CurTime() + 0.5
			v:TakeDamage(self.SlapDamage,self)
			self:DoSmack()
			self.Grabbed = true
			end
		end
		

		local doortbl = {
			prop_door_rotating = true,
			prop_door = true,
			func_door = true,
			func_door_rotating = true }
		
		if doortbl[v:GetClass()] and CurTime() > self.GrabCD then
			
		self.GrabCD = CurTime() + 0.5
		self.DashTSCD = CurTime() + 1
		self:DoSmack()
		self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
			if self.PowerDoor then
				local drprp = ents.Create("prop_physics")
				local cb = v:GetCollisionBounds()
				drprp:SetModel(v:GetModel())
				
					if v:GetClass() == "prop_door_rotating" then
						drprp:SetSkin(v:GetSkin())
					end

				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetPos())
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()	
				
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				
				v:Remove()
			else
			
			  v:Fire("SetSpeed","500",0) v:Fire("Unlock") v:Fire("Use",self,0,self,self)
			timer.Simple(0.5,function() if IsValid(v) then v:Fire("SetSpeed","100",0) end end)	
			
			end
		
		end
		
		
	end
	
	
	end
end
------------------------------------------------
function ENT:DisableGrabVictim(ent)
	self.Grabbed = true
	local grb = self.GrabEnt
	local attach = self:GetAttachment(3)
	local dashcd = self.DashEndCD-CurTime()
	self.DashEndCD = CurTime() + dashcd + 0.1
	self:EmitSound("dbd/mastermind/power/grab_"..math.random(1,5)..".mp3",90,math.random(90,110))
		local wep = ent:GetActiveWeapon()
		
		if IsValid(wep) then
		wep:SetNoDraw(true)
		end


	ent:SetNoDraw(true)
		
		if ent:IsPlayer() then
		ent:Flashlight(false)
		ent:AllowFlashlight(false)
		ent:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
		ent:SetNWEntity('DBDCen_GatePos',grb)
		ent:SetNWEntity('DBDMM_GrabTGT',grb)
		
		else

		ent:SetCollisionGroup(COLLISION_GROUP_PASSABLE_DOOR)
		ent:SetSchedule(SCHED_SLEEP)
		ent:SetNotSolid(true)
		ent:AddSolidFlags(FSOLID_NOT_SOLID)
		ent:SetCondition(67)	
		
		end
		
end
------------------------------------------------
function ENT:ResetGrabVictim(ent)
	if ent:IsPlayer() then
		ent:SetCollisionGroup(COLLISION_GROUP_PLAYER)
		ent:SetNoTarget(false)
		ent:SetNoDraw(false)
		ent:AllowFlashlight(true)	
	end
end
------------------------------------------------   
function ENT:ChargePower()
	local num = (self:SequenceDuration(14)/self.ChargeAnimRate)
	local duration = math.Round(num,2)
	self.FinishChargeTime = CurTime() + duration - 0.1
	self.Aiming = true
	self.Charging = true
	self.CanMelee = false
	self.Dashed = false
	self.Grabbed = false
	self.DisplayCD = CurTime() + duration + 0.05
	self.PowerCD = CurTime() + duration + 0.05
	self:SetMoveAnims(ACT_WALK)
	self:SetMoveSpeed(self.DefaultRunSpeed*0.5)
	self:PlaySequence("PCharge_IN",self.ChargeAnimRate)
	self:CreateTentacle("PCharge_IN",self.ChargeAnimRate + 0.015)
	self:EmitSound("dbd/mastermind/power/start_"..math.random(1,4)..".mp3",90,math.random(90,110))
end
------------------------------------------------   
function ENT:FinishCharge()
	if self.Charging and CurTime() > self.FinishChargeTime and self.Aiming then
	self.FinishChargeTime = CurTime() + 0.1
	self.Charging = false
	self:DBD_LaughSound()
	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_IDLE_ANGRY,false)
	self:CreateTentacle("PCharge_Loop",1)
	end
end
------------------------------------------------   
function ENT:AIDoCharge()
	if self.HasPower and !self:IsPossessed() and self.Aiming and self.Dashes != 0 and !self.Dashing and CurTime() > self.PowerCD and self:HasEnemy() then
	self:RemoveGesture(ACT_IDLE_ANGRY)
		self:DoCharge()
	end
end
------------------------------------------------   
function ENT:AIDashChecks()
	if self.Dashing then
	
	if self:IsPossessed() then
	self:PossessionMoveForward()
	end
	
	self:CallInCoroutine(function(self)
	self:MoveForward(250)
	end)
	
	
	end
end
------------------------------------------------   
function ENT:DoCharge()
	self:DBD_DashSound()
	self:CreateTentacle("PRushFT",1)
	self.GiveUpPatrolCD = CurTime() + 6
	self:EmitSound("dbd/mastermind/power/rush_"..math.random(1,3)..".mp3",100,math.random(90,110))
	self.DashEndCD = CurTime() + self.DashDur
	self.Dashing = true
	self.Dashed = true
	self.Dashes = math.max(0,self.Dashes - 1)
	self:AddGesture(ACT_LEAP,false)
	
	self:SetMoveSpeed(self.DashSpeed)
	self.DisplayCD = CurTime() + self.DashDur + 0.1
	
	timer.Simple(self.DashDur - 0.1,function() if IsValid(self) and self.Dashing then self:SetMoveSpeed(1) end end)
end
------------------------------------------------
function ENT:DashTimeEnd()

	if self.Dashing and CurTime() > self.DashEndCD then

		if !self.Grabbed || !IsValid(self.GrabEnt) then 
		self:EndDash()
		
			if self.Dashes == 0 and !self.Grabbed then
			self.Grappled = true
			self.DoCooldownCD = 0
			end
			 
		self:SetMoveSpeed(self.DefaultRunSpeed*0.5)
		
		else

		self:SetMoveSpeed(self.DefaultRunSpeed*0.5)
		
		local trace = util.QuickTrace(self:GetPos() + self:GetUp()*33 + self:GetRight()*33,self:GetForward()*69,self)
		local trace2 = util.QuickTrace(self:GetPos() + self:GetUp()*33,self:GetForward()*69,self)
		local trace3 = util.QuickTrace(self:GetPos() + self:GetUp()*33 + self:GetRight()*-33,self:GetForward()*69,self)
		
		if trace.Hit || trace2.Hit || trace3.Hit then
		
		self:DoSlam()
		
		else
		
		self:DoThrow()
		
		end
		
		
		
		end
	end
end
------------------------------------------------
function ENT:CreateGrabEnt(ent,ang)
	
	self.GrabEnt = ents.Create("mastermind_grabtarget")
	
	local gb = self.GrabEnt
	local attach = self:GetAttachment(self:LookupAttachment("GrabAttach"))
	gb:SetNWString('GB_GrabModel',ent:GetModel())
	gb:SetColor(ent:GetColor())
	gb:SetModelScale(ent:GetModelScale())
	gb:SetAngles(self:GetAngles())
	gb:SetPos(attach.Pos)
	gb:SetOwner(self)
	gb:SetSkin(ent:GetSkin())
	gb:SetNWEntity('DBD_GrabVictim',ent)
	gb:SetMoveType(MOVETYPE_NONE)
	gb:SetParent(self,self:LookupAttachment("GrabAttach")) 

	self:DeleteOnRemove(gb)
	self:ClearPatrols()

	gb:Spawn()
	gb.SmashDamage = self.SmashDamage
	gb.ThrowDamage = self.ThrowDamage
	gb.ColDamage = self.ColDamage
	gb.ThrowSpeed = self.ThrowSpeed
	
end
------------------------------------------------   
function ENT:EndDash()
	self.RecoverCD = CurTime() + 1.5
	self.PowerCD = CurTime() + 0.5
	self.DashEndCD = CurTime() + 5
	self.Dashing = false
	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_IDLE_ANGRY,false)
	self:SetMoveSpeed(self.DefaultRunSpeed*0.5)
end
------------------------------------------------   
function ENT:ResetDash()
	self.CanMelee = true
	self.Aiming = false
	self.Dashing = false
	self.Dashed = false
	self.Grabbed = false
end
------------------------------------------------   
function ENT:DashCDAnimChecks() --- cant use timer since the gesture needs to be added when the nextbot updates
	if self.Grappled and CurTime() > self.DoCooldownCD then
	self.DoCooldownCD = CurTime() + 1
	self.Grappled = false
	self:DoDashCooldown()
	end
end
------------------------------------------------   
function ENT:DoDashCooldown()
	local num = (self:SequenceDuration(16)/self.CDAnimRate)
	local duration = math.Round(num + 0.15,2)
	self.MeleeCD = CurTime() + duration + 0.2
	self.DisplayCD = CurTime() + duration + 1
	self.PowerCD = CurTime() + duration + 0.25
	self.RegainCD = CurTime() + duration + 0.25
	self.OpenCD = CurTime() + duration + 0.25
	self.StuckCharges = 0
	self.AIPowerCD = CurTime() + (self.RegainRate) + 1
	self:ResetDash()
	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_SIGNAL2,false)
	self:CreateTentacle("PCooldown",self.CDAnimRate + 0.5)
	self:SetMoveSpeed(self.DefaultRunSpeed*0.5)
	self:EmitSound("dbd/mastermind/power/stop_"..math.random(1,5)..".mp3",90,math.random(90,110))
		if IsValid(self.TentEnt) then
		self.TentEnt:SetModelScale(0,3)
		end
	timer.Simple(duration + 0.1,function() if IsValid(self) then
	self.RegainCD = CurTime() +  self.RegainRate
	self:RemoveTent()
	self:CancelWipe()
	self:RemoveAllGestures()
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:SetMoveAnims(ACT_RUN)
	end end)
end
------------------------------------------------
function ENT:DoSmack()
	self:ReactInCoroutine(function(self) self:ResumeCoroutine() end)
	
	self.DoCooldownCD = CurTime() + 1.5
	self.Grappled = true
	self:EndDash()
	self.MeleeCD = CurTime() + 5
	self.DisplayCD = CurTime() + 5
	self.PowerCD = CurTime() + 5
	self.AIPowerCD = CurTime() + (self.RegainRate*self.MaxDashes)

	self:CancelWipe()
	self:RemoveAllGestures()
	self:CreateTentacle("PRushSmack",1)
	self:Custom_PlaySequence("PRushSmack")
	
	self:DBD_DashTauntSound()
end
------------------------------------------------   
function ENT:DoSlam()
	self:ReactInCoroutine(function(self) self:ResumeCoroutine() end)

	self.DoCooldownCD = CurTime() + 1.1
	self.Grappled = true
	self:EndDash()
	self.MeleeCD = CurTime() + 5
	self.DisplayCD = CurTime() + 5
	self.PowerCD = CurTime() + 5
	self.AIPowerCD = CurTime() + (self.RegainRate*self.MaxDashes)
	self:EmitSound("dbd/mastermind/power/throw_"..math.random(1,4)..".mp3",90,math.random(90,110))
	self:CancelWipe()
	self:RemoveAllGestures()
	self:CreateTentacle("PRushSmash",1)
	self:Custom_PlaySequence("PRushSmash")
	
	
	timer.Simple(0.5,function() if IsValid(self) and IsValid(self.GrabEnt) then self:DBD_DashTauntSound() self:EmitSound("dbd/mastermind/power/smash_"..math.random(1,4)..".mp3",90,math.random(90,110)) self.GrabEnt:DoExtraSlamFuncs()  self.GrabEnt:SetSequence("Grab_Smash") end end)
	timer.Simple(1.5,function() if IsValid(self) and IsValid(self.GrabEnt) then 
	self.GrabEnt:Remove()  end end)
end
------------------------------------------------   
function ENT:DoThrow()
	self:ReactInCoroutine(function(self) self:ResumeCoroutine() end)
	self:EmitSound("dbd/mastermind/power/throw_"..math.random(1,4)..".mp3",90,math.random(90,95))
	self.DoCooldownCD = CurTime() + 1.2
	self.Grappled = true
	self:EndDash()
	self.MeleeCD = CurTime() + 5
	self.DisplayCD = CurTime() + 5
	self.PowerCD = CurTime() + 5 
	self.GrabEnt.MoveCD = CurTime() + 2
	self.AIPowerCD = CurTime() + (self.RegainRate*self.MaxDashes)
	self:CancelWipe()
	self:RemoveAllGestures()
	self:CreateTentacle("PRushThrow",1)
	self:Custom_PlaySequence("PRushThrow")
	self:SetMoveSpeed(self.DefaultRunSpeed*0.33)
	timer.Simple(0.6,function() if IsValid(self) and IsValid(self.GrabEnt) then self:DBD_DashTauntSound() self:EmitSound("dbd/mastermind/power/trigger_"..math.random(1,3)..".mp3",90,math.random(90,110)) self:CancelWipe() self:RemoveAllGestures()  self.GrabEnt:SetParent(nil) self.GrabEnt:SetAngles(self:GetAngles()) self.GrabEnt:MakeSolidC()  self.GrabEnt:ResetSequenceInfo() self.GrabEnt:ResetSequence(2) self.GrabEnt.Thrown = true end end)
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
	if self:IsPossessed() and self.CanMelee and !self.Aiming and !self.Dashing then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	self.AimCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self:CreateTentacle("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	self:EmitSound("dbd/mastermind/power/pwr_out_"..math.random(1,3)..".mp3",90,math.random(90,110))
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) self:EmitSound("dbd/mastermind/power/stop_"..math.random(1,5)..".mp3",90,math.random(90,110)) end end)
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	self:RemoveTent()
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
	self:DBD_AttackSound()
	self:EmitSound("dbd/mastermind/wep/wep_attack_"..math.random(1,5)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.CanMelee and !self.Aiming and !self.Dashing and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*33, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/mastermind/arm"..math.random(1,3)..".mp3",80,100)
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
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self.PowerCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:DBD_AttackSound()
	self:ResetBloodLust()
	self:EmitSound("dbd/mastermind/wep/wep_attack_"..math.random(1,5)..".mp3",80,100)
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
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.AimCD = CurTime() + cds
	self.PowerCD = CurTime() + cds
	self:ResetBloodLust()
	self:SetMoveAnims(ACT_WALK)
	self:DBD_AttackSound()
	self:EmitSound("dbd/mastermind/wep/wep_attack_"..math.random(1,5)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
	self:EmitSound("dbd/trapper/clean"..math.random(1,2)..".mp3",70,100)
	end end)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)

	if IsValid(self.GrabEnt) then
	
		self.GrabEnt:Remove()
		self.GrabEnt:FixRagdoll()
		
	end

	v:TakeDamageInfo(dmg)

	if v:Health() <= 0 then
		timer.Simple(0.75,function() if IsValid(self) then self:DBD_KillSound() end end)
		end	
		
		timer.Simple(1,function() if IsValid(self) and self.IsWiping == true then
		self:EmitSound("dbd/mastermind/wep/wep_clean_blood_"..math.random(1,5)..".mp3",80,100)
		end end)
		timer.Simple(1.8,function() if IsValid(self) and self.IsWiping == true then
		self:EmitSound("dbd/mastermind/wep/wep_clean_knife_"..math.random(1,5)..".mp3",80,100)
		end end)
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	self:SetMoveAnims(ACT_RUN)
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/mastermind/impact"..math.random(1,3)..".mp3",80,100)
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
	self:DBD_StunSound()
	self.PlacingTrap = false
	self.StunCD = CurTime() + 6
	self.DisplayCD = CurTime() + 3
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
	self.MeleeCD = CurTime() + 2.1
	self.DisplayCD = CurTime() + 2.1
	self.PowerCD = CurTime() + 6
	self:StopCustomSounds()
	self:RemoveAllGestures()
	self:ResetDash()
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:SetMoveAnims(ACT_RUN)

	timer.Simple(0.8,function() if IsValid(self) then self:DBD_StunDialogueSound() end end)
	end
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	if IsValid(self.GrabEnt) then self.GrabEnt:Remove() end
	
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
	self:Custom_StopSound(self.ST)
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	
	self:Custom_StopSound(self.SRunS)
	self:Custom_StopSound(self.SNormalS)
	self:Custom_StopSound(self.LaughS)
	self:Custom_StopSound(self.StunS)
	self:Custom_StopSound(self.DashS)
	self:Custom_StopSound(self.DashTS)
	self:Custom_StopSound(self.KillS)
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