if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Knight"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/knight_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_MECH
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

-- Wipe Options --

ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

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
ENT.Factions = {"FACTION_DBDKNIGHT"}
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
ENT.SightFOV = 300
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 100
ENT.HearingCoefficient = 1


-- Melee Attack --

ENT.IsMeleeAttacking = false
ENT.WipeLimit = true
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
ENT.DisplayCD = 0


-- Power --
ENT.Summoning = false
ENT.HuskEnt = nil
ENT.GuardEnt = nil
ENT.PatrolSummon = true
ENT.AIRecallTime = 0
ENT.RecallTime = 0
ENT.SummonMoveMulti = 2.5
ENT.SummonCD = 0
ENT.PSummonCD = 0
ENT.MaxAISummonTime = 0
ENT.CloseRangeCD = 0
ENT.PatrolSummonCD = 0
ENT.POpenCD = 0

ENT.GuardTbl = {}
ENT.CurGuardSel = 1

ENT.SummonCharges = 0
ENT.MaxSummonCharges = 400
ENT.ChargeCD = 0
ENT.SummonType = "Default"
ENT.LatestCharge = nil

ENT.PatrolTokens = 0
ENT.MaxPTokens = 2
ENT.TokenOrder = 1
ENT.EffectCD = 0

ENT.PatrolCD = 0
ENT.CurPatrolPoint = 1
ENT.PatrolPoints = {}

ENT.CarnifexCount = 1
ENT.AssassinCount = 1
ENT.JailerCount = 1

ENT.CarniSearchScale = 12
ENT.CarniChaseSpeed = 375
ENT.CarniChaseTime = 18
ENT.CarniPatrolTime = 25
ENT.CarniBannerTime = 12
ENT.CarniPatrolSpeed = 250

ENT.AssassinSearchScale = 16
ENT.AssassinChaseSpeed = 415
ENT.AssassinChaseTime = 20
ENT.AssassinPatrolTime = 30
ENT.AssassinBannerTime = 8
ENT.AssassinPatrolSpeed = 275

ENT.JailerSearchScale = 25
ENT.JailerChaseSpeed = 375
ENT.JailerChaseTime = 24
ENT.JailerPatrolTime = 40
ENT.JailerBannerTime = 12
ENT.JailerPatrolSpeed = 275

-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.StepSoundLevel = 75
ENT.StepVolume = 1
ENT.StepSound = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.SwingSet = 1
ENT.SwingSCD = 0
ENT.SwingSound = nil

ENT.WipeSet = 1
ENT.WipeSCD = 0
ENT.WipeSound = nil

ENT.ImpactSoundCD = 0
ENT.PathLoop = nil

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
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) then
      self:Jump(50)
	end

    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.MeleeCD = CurTime() + 1
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.CloseRangeCD = CurTime() + math.random(4,8)
	self.PatrolSummonCD = CurTime() + math.random(3,3)
	self.SummonCD = CurTime() + 3
	
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/knight_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()
	self:CreateGuardTable()
	end end)

	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateGuardTable()
	
	local tbl = self.GuardTbl
	
	
	for count = 1, self.CarnifexCount, 1 do
		table.insert(tbl,"Carnifex")
	end
	
	for count = 1, self.AssassinCount, 1 do
		table.insert(tbl,"Assassin")
	end
	
	for count = 1, self.JailerCount, 1 do
		table.insert(tbl,"Jailer")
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_knight_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_knight_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_knight_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_knight_speed", 1 )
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
	
	self.MaxSummonCharges = Creator:GetInfoNum( "dbd_knight_summoncharges", 1 )
	self.MaxPTokens = Creator:GetInfoNum( "dbd_knight_patroltokens", 1 )
	self.SummonMoveMulti = Creator:GetInfoNum( "dbd_knight_summonmovemulti", 1 )
	
	self.CarnifexCount = Creator:GetInfoNum( "dbd_knight_carnicount", 1 )
	self.AssassinCount = Creator:GetInfoNum( "dbd_knight_assassincount", 1 )
	self.JailerCount = Creator:GetInfoNum( "dbd_knight_jailercount", 1 )	
	
	self.CarniSearchScale = Creator:GetInfoNum( "dbd_knight_carniscale", 1 )	
	self.CarniChaseSpeed = Creator:GetInfoNum( "dbd_knight_carnichasespeed", 1 )	
	self.CarniChaseTime = Creator:GetInfoNum( "dbd_knight_carnichasetime", 1 )	
	self.CarniPatrolTime = Creator:GetInfoNum( "dbd_knight_carniptime", 1 )	
	self.CarniBannerTime = Creator:GetInfoNum( "dbd_knight_carnibtime", 1 )	
	self.CarniPatrolSpeed = Creator:GetInfoNum( "dbd_knight_carnipspeed", 1 )
	
	self.AssassinSearchScale = Creator:GetInfoNum( "dbd_knight_assassinscale", 1 )	
	self.AssassinChaseSpeed = Creator:GetInfoNum( "dbd_knight_assassinchasespeed", 1 )	
	self.AssassinChaseTime = Creator:GetInfoNum( "dbd_knight_assassinchasetime", 1 )	
	self.AssassinPatrolTime = Creator:GetInfoNum( "dbd_knight_assassinptime", 1 )	
	self.AssassinBannerTime = Creator:GetInfoNum( "dbd_knight_assassinbtime", 1 )	
	self.AssassinPatrolSpeed = Creator:GetInfoNum( "dbd_knight_assassinpspeed", 1 )
	
	self.JailerSearchScale = Creator:GetInfoNum( "dbd_knight_jailerscale", 1 )	
	self.JailerChaseSpeed = Creator:GetInfoNum( "dbd_knight_jailerchasespeed", 1 )	
	self.JailerChaseTime = Creator:GetInfoNum( "dbd_knight_jailerchasetime", 1 )	
	self.JailerPatrolTime = Creator:GetInfoNum( "dbd_knight_jailerptime", 1 )	
	self.JailerBannerTime = Creator:GetInfoNum( "dbd_knight_jailerbtime", 1 )	
	self.JailerPatrolSpeed = Creator:GetInfoNum( "dbd_knight_jailerpspeed", 1 )

	self:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_knight_psummon", 1 ) == 0 then self.PatrolSummon = false else self.PatrolSummon = true  end
	
	if Creator:GetInfoNum( "dbd_knight_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end
	
	if Creator:GetInfoNum( "dbd_knight_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_knight_randomc", 1 ) == 0 then
	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_knightt_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_knightt_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_knight_weapon", 1 ))
	self:SetSkin(Creator:GetInfo( "dbd_knight_skin", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,1))
	self:SetBodygroup(1,math.random(0,1))
	self:SetSkin(math.random(0,2))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/knight_wep"..math.random(1,3)..".mdl")
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" and !self.Summoning then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,"dbd/knight/armor/footstep_0"..math.random(1,6)..".mp3",filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))

		self:EmitSound("dbd/shared/add_heavy_"..math.random(1,9)..".mp3",85,100)
    end
	
	if event == "DBD.Wipe" then
	self:EmitSound("dbd/knight/weapon/clean_0"..math.random(1,3)..".mp3",80,100)
	self:DBD_WipeSound()
	end	
	
	if event == "DBD.ArmorMove" then
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",80,math.random(90,110))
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
    self:Wait(0.25)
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and !self.Summoning then
	
	self.BreathCD = CurTime() + 0.9
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/knight/breath_in_"..math.random(1,12)..".mp3" )
	self.BreathSound:PlayEx(0.8,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and !self.Summoning then
	self.BreathSound = CreateSound( self, "dbd/knight/breath_out_"..math.random(1,12)..".mp3" )
	self.BreathSound:PlayEx(0.8,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + 2.5
	self.BreathSet = 1
	
	end
	end
end
------------------------------------------------   
function ENT:DBD_SwingSound()
	if self.SwingSet == 1 and CurTime() > self.SwingSCD and !self.Summoning then
	
	self.SwingSCD = CurTime() + 0.9
	self.SwingSet = 2
	self.SwingSound = CreateSound( self, "dbd/knight/attack_"..math.random(1,3)..".mp3" )
	self.SwingSound:PlayEx(0.85,100)
	self.SwingSound:SetSoundLevel(90)
	end
	
	if self.SwingSet == 2 and CurTime() > self.SwingSCD and !self.Summoning then
	
	self.SwingSCD = CurTime() + 0.9
	self.SwingSet = math.random(3,4)
	self.SwingSound = CreateSound( self, "dbd/knight/attack_"..math.random(4,6)..".mp3" )
	self.SwingSound:PlayEx(0.85,100)
	self.SwingSound:SetSoundLevel(90)
	end
	
	if self.SwingSet == 3 and CurTime() > self.SwingSCD and !self.Summoning then
	
	self.SwingSCD = CurTime() + 0.9
	self.SwingSet = 4
	self.SwingSound = CreateSound( self, "dbd/knight/attack_"..math.random(7,9)..".mp3" )
	self.SwingSound:PlayEx(0.85,100)
	self.SwingSound:SetSoundLevel(90)
	end
	
	if self.SwingSet == 4 and CurTime() > self.SwingSCD and !self.Summoning then
	
	self.SwingSCD = CurTime() + 0.9
	self.SwingSet = math.random(1,2)
	self.SwingSound = CreateSound( self, "dbd/knight/attack_"..math.random(10,11)..".mp3" )
	self.SwingSound:PlayEx(0.85,100)
	self.SwingSound:SetSoundLevel(90)
	end
	
end
------------------------------------------------   
function ENT:DBD_WipeSound()
	if self.WipeSet == 1 and CurTime() > self.WipeSCD and !self.Summoning then
	
	self.WipeSCD = CurTime() + 0.9
	self.WipeSet = 2
	self.WipeSound = CreateSound( self, "dbd/knight/clean_"..math.random(1,6)..".mp3" )
	self.WipeSound:PlayEx(0.85,100)
	self.WipeSound:SetSoundLevel(90)
	end
	
	if self.WipeSet == 2 and CurTime() > self.WipeSCD and !self.Summoning then
	
	self.WipeSCD = CurTime() + 0.9
	self.WipeSet = 3
	self.WipeSound = CreateSound( self, "dbd/knight/clean_"..math.random(7,12)..".mp3" )
	self.WipeSound:PlayEx(0.85,100)
	self.WipeSound:SetSoundLevel(90)
	end
	
	if self.WipeSet == 3 and CurTime() > self.WipeSCD and !self.Summoning then
	
	self.WipeSCD = CurTime() + 0.9
	self.WipeSet = 1
	self.WipeSound = CreateSound( self, "dbd/knight/clean_"..math.random(13,17)..".mp3" )
	self.WipeSound:PlayEx(0.85,100)
	self.WipeSound:SetSoundLevel(90)
	end
end
------------------------------------------------
function ENT:DBD_StartPathLoopSound()
	local snd = Sound("dbd/knight/objects/path_loop.wav")
	local pathlocalfilter = RecipientFilter()
	pathlocalfilter:AddAllPlayers()
	self.PathLoop = CreateSound( self, snd,pathlocalfilter)
	
	self.PathLoop:PlayEx(0.1,100)
	self.PathLoop:ChangeVolume(0.5,3)
	self.PathLoop:SetSoundLevel(75)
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
	self:PossessorReduceCharges()
end
------------------------------------------------
function ENT:SelectNextGuard()
	local tbl = self.GuardTbl
	local count = table.Count(tbl)
	

	self.CurGuardSel = self.CurGuardSel + 1
	
	if self.CurGuardSel > count then
	self.CurGuardSel = 1
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	local cpoint = self:CanPlacePatrolPoint()
	local stype = self.SummonType
	local summoning = self.Summoning
	local guard = self.GuardEnt
	local dispcd = self.DisplayCD
	local summoncd = math.Round(self.SummonCD-CurTime(),0) 
	local maxcharges = self.MaxSummonCharges
	local charges = self.SummonCharges
	local ptokens = self.PatrolTokens
	
	------------ Icon ---------------
	self:SetNWBool('DBDKnight_Summoning',summoning)
	self:SetNWBool('DBDKnight_PPoint',cpoint)
	self:SetNWInt('DBDKnight_SummonCD',summoncd)
	self:SetNWInt('DBDKnight_SummonType',stype)
	self:SetNWInt('DBDKnight_DisplayCD',dispcd)
	self:SetNWInt('DBDKnight_Charges',charges)
	self:SetNWInt('DBDKnight_PTokens',ptokens)
	self:SetNWInt('DBDKnight_MaxCharges',maxcharges)
	self:SetNWInt('DBDKnight_CurGuard',self.GuardTbl[self.CurGuardSel])
	self:SetNWEntity('DBDKnight_Guard',guard)

	
	-------------- Door Button Pop up ---------
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local door = self:GetNWEntity('DBDNB_DoorEntity',nil)
	local doortbl = {prop_door_rotating = true,prop_door = true,func_door = true, func_door_rotating = true}
	
	if IsValid(door) then
		if  door:GetClass() != "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and self.IsKicking == false then
			if self:IsDoorLocked(door) == false then

			self.DoorCheckCD = CurTime() + 1.5
			
			if !self:DoorIsOpen(door) then 
			
				if self.Summoning and CurTime() > self.SummonCD and CurTime() > self.POpenCD then
				self.OpenCD = CurTime() + 2
				self.SummonCD = CurTime() + 3
				self:CreateGuard(self.PatrolPoints,self.GuardTbl,true,door,self:GetPos())
				self:EndSummon(true)
				self.SummonCD = CurTime() + 3
				
				else
				
				door:Fire("Use",self,0,self,self)
				
				
				end
			
			
			else
			door:Fire("Close",self,0,self,self)
			end
			
			
			else
			self.OpenCD = CurTime() + 3
			self.DoorCheckCD = CurTime() + 1.5

			for k,v in pairs(ents.FindInSphere(self:GetPos(),111)) do
			if doortbl[v:GetClass()] || doortbl[v:GetClass()] then
				if !self.CanKickDoors then return end
    self:KickOpenDoor(v)
			end
		end
			
			end
		end
		
		if door:GetClass() == "prop_vehicle_prisoner_pod" and !self.Summoning and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.LockerCD and !self:IsMeleeBusy() then
		self:OpenLocker(door)
		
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

function ENT:IsViableDoor(door,doortbl)
	if doortbl[door:GetClass()] then return true else return false end
end
------------------------------------------------
function ENT:CreatePatrolCharge()
		self.LatestCharge = ents.Create("info_target")
		
		table.insert(self.PatrolPoints,self:GetPos())
		local info = self.LatestCharge
		info:SetPos(self:GetPos())
		info:SetName("DBDKNIGHT_CHARGE"..self:EntIndex())
		info:Spawn()
		self.ChargeCD = CurTime() + 1
		self.PatrolTokens = math.max(0,self.PatrolTokens - 1)
end
------------------------------------------------
function ENT:CanPlacePatrolPoint()

	if self.SummonType == "Wander" then return false end

	if IsValid(self.LatestCharge) and IsValid(self.HuskEnt) then
	if self:GetPos():Distance(self.LatestCharge:GetPos()) > 450 and self:GetPos():Distance(self.HuskEnt:GetPos()) > 450 
	then return true else return false
	end
	else
	return false
	end
end
------------------------------------------------
function ENT:PossessorReduceCharges()

		-------- effects for patrol points ---------
		
		local tbl = self.PatrolPoints
		
		if self.Summoning then
		ParticleEffectAttach("dbdknight_puff",1,self,0)
		end
		
		
		
		if self.Summoning || IsValid(self.GuardEnt) then
		if CurTime() > self.EffectCD then
		
			self.EffectCD = CurTime() + 1
			for k,v in pairs(tbl) do 
			ParticleEffect("dbdknight_patrolpoint",tbl[k],Angle(0,0,0),self)
			end
			
		end
		else
		self:StopParticles()
		end


		if IsValid(self.GuardEnt) and self.GuardEnt.Pursuing then
		self:StopParticles()
		end

	if self:IsPossessed() then
	

	
		-------- cancel power if husk is gone ---------
		if self.Summoning and !IsValid(self.HuskEnt) then
		self:EndSummon(false)
		end
	
	local ply = self:GetPossessor()
	local m1down = ply:KeyDown(IN_ATTACK)
	
	
		------------- Set Limit for waypoints ------------------
		if self.SummonType == "Default" and CurTime() > self.ChargeCD and m1down and self.Summoning then
		
		if self.PatrolTokens != 0 and self:CanPlacePatrolPoint() then
		self:CreatePatrolCharge()
		
		end
		
		end	
	
	if self.Summoning and self:IsMoving() then
	self.SummonCharges = math.max(0,self.SummonCharges - 1)
	end	
	
	if self.Summoning and self.SummonCharges == 0 then
	self:EndSummon(false)
	end

	
	end
end
------------------------------------------------   
function ENT:PossessorControls()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local m1down = ply:KeyDown(IN_ATTACK)
	local m2down = ply:KeyDown(IN_ATTACK2)
	local dispcd = CurTime() > self.DisplayCD
	
	if !self.Summoning and CurTime() > self.DisplayCD and CurTime() > self.RecallTime and ply:KeyDown(IN_DUCK) and IsValid(self.GuardEnt) and !self.GuardEnt.Activated then
	self.DisplayCD = CurTime() + 3
	self.RecallTime = CurTime() + 3
	self.GuardEnt:DoExpire()
	end	
	
	if self:IsSummonReady() and m2down and dispcd then
	self.DisplayCD = CurTime() + 0.5
	self:StartSummon()
	end

	if self.Summoning and CurTime() > self.DisplayCD and m2down then
	self:EndSummon(false)
	end	
	
	
	if !self.Summoning and ply:KeyDown(IN_RELOAD) and CurTime() > self.DisplayCD then
	self.DisplayCD = CurTime() + 0.5
	
	
	if self.SummonType == "Default" then
	self.SummonType = "Wander"
	else
	self.SummonType = "Default"
	end
	

	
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
	self:DoEnemyPoseParameters()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:DecideEnemySummon()
	self:AICancelSummon()
	self:AIPatrolSummon()
	self:PossessorControls()
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:AIPatrolSummon()
	local cd = self.PatrolSummonCD
	
	
	if !self:IsPossessed() and !self:HasEnemy() and self:IsSummonReady() and self.PatrolSummon and CurTime() > cd and !self.SearchingLocker then
	self.PatrolSummonCD = CurTime() + 3
	local ppos = self:RandomPos(1200,1600)
	local dist = self:GetPos():Distance(ppos)*0.0025
	
	self.MaxAISummonTime = CurTime() + dist
	self:StartSummon()
	self:CallInCoroutine(function(self, delay)
	self:ClearPatrols()
	self:RemovePatrol(self:GetPatrol())
	self:AddPatrolPos(ppos)
	
	end)
	
	end
end
------------------------------------------------
function ENT:AICancelSummon()
	if self.Summoning and CurTime() > self.DisplayCD and !self:IsPossessed() then
	
	if CurTime() > self.MaxAISummonTime and !self:IsPossessed() then
	self:EndSummon(false)
	end
	
	end
	
	
	
	
	
	--------- including ai guard recall code here lol ------------
	
	if !self:IsPossessed() and self:HasEnemy() and IsValid(self.GuardEnt) and CurTime() > self.AIRecallTime then
	local guard = self.GuardEnt
	local enm = self:GetEnemy()
	
	if enm:GetPos():Distance(guard:GetPos()) >= 1750 and !guard.Activated then
	self.DisplayCD = CurTime() + 3
	self.AIRecallTime = CurTime() + 3
	self.GuardEnt:DoExpire()
	end
	
	end
	
	
end
------------------------------------------------   
function ENT:IsSummonReady()
	
	if !IsValid(self.GuardEnt) and !self.Summoning and CurTime() > self.SummonCD and CurTime() > self.DisplayCD and !self.IsMeleeAttacking and !self.IsWiping and self.HasPower and !self.IsKicking then
	return true
	else return false
	end

end
------------------------------------------------   
function ENT:IsInRangeKnight(Enemy)
	if  Enemy:GetPos():Distance(self:GetPos()) < 2000 and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then return true end
end
------------------------------------------------   
function ENT:DecideEnemySummon() 
	if self:IsSummonReady() and self:HasEnemy() then
	
		local ent = self:GetEnemy()
	
		if self:IsInRangeKnight(ent) then
			local dist = self:GetPos():Distance(ent:GetPos())*0.0016
			self.MaxAISummonTime = CurTime() + dist
			self:StartSummon()
		end
	
	end
end
------------------------------------------------   
function ENT:StartSummon()

	self.SummonCharges = self.MaxSummonCharges
	self.AIRecallTime = CurTime() + 5
	self.SummonCD = CurTime() + 1
	self.MeleeCD = CurTime() + 0.33
	self.DisplayCD = CurTime() + 1
	self.PatrolTokens = self.MaxPTokens + 1
	self.TokenOrder = 1
	self:Custom_StopSound(self.PathLoop)
	self:DBD_StartPathLoopSound()
	self:EmitSound("dbd/knight/weapon/slam_0"..math.random(1,5)..".mp3",65,100)
	self.CurPatrolPoint = 1
	self.PatrolPoints = {}
	self:EmitSound("dbdknight_powerstartglobal")
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_NoStain',true)
	self:CreatePatrolCharge()
	self:EnableGodMode()
	self.Summoning = true
	self.CanMelee = false
	self:DrawShadow(false)
	self:SetNoDraw(true)
	self:SetNW2Bool('DBDNB_IsNoDraw',true)
	self.WeaponEnt:SetNW2Bool('DBDNB_IsNoDraw',true)
	self.WeaponEnt:SetNoDraw(true)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:CreateHuskCode()
	self:AddFlags(FL_NOTARGET)
	self:SetSolidMask(MASK_NPCWORLDSTATIC)
	self:SetCollisionGroup(7)
	self:SetMoveSpeed(self.DefaultRunSpeed*self.SummonMoveMulti)
	
	if !self:IsPossessed() and self:HasEnemy() then
	local enm = self:GetEnemy()
	local randompos = enm:DrG_RandomPos(25,55)
	local dist = self:GetPos():Distance(randompos)*0.0025
	self.MaxAISummonTime = CurTime() + dist
	self:CallInCoroutine(function() self:GoTo(randompos) end)
	end
	
	if !self:IsPossessed() and !self:HasEnemy() then
	local randompos = self:DrG_RandomPos(1500,3000)
	local dist = self:GetPos():Distance(randompos)*0.0025
	self.MaxAISummonTime = CurTime() + dist
	self:CallInCoroutine(function() self:AddPatrolPos(randompos) end)
	end
end
------------------------------------------------   
function ENT:EndSummon(destroy)
	self:Custom_PlaySequence("Charge_Cancel")
	self.RecallTime = CurTime() + 1.5
	self.SummonCD = CurTime() + 2.5
	self.MeleeCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1
	self.OpenCD = CurTime() + 2
	self.CloseRangeCD = CurTime() + math.random(4,8)
	self:SetNWBool('DBD_NoChase',false)
	self:SetNWBool('DBD_NoStain',false)
	self:DisableGodMode()
	table.insert(self.PatrolPoints,self:GetPos())
	
	if !destroy then
	self:CreateGuard(self.PatrolPoints,self.GuardTbl,false,self:GetPos())
	end
	
	self.Summoning = false
	self.CanMelee = true
	self:DrawShadow(true)
	self:SetNoDraw(false)
	self:SetNW2Bool('DBDNB_IsNoDraw',false)
	self.WeaponEnt:SetNW2Bool('DBDNB_IsNoDraw',false)
	self.WeaponEnt:SetNoDraw(false)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:RemoveFlags(FL_NOTARGET)
	self:SetSolidMask(MASK_NPCSOLID)
	self:SetCollisionGroup(9)
	self:SetMoveSpeed(self.DefaultRunSpeed)
	
	if self.PathLoop then self.PathLoop:FadeOut(0.5) end
	
	
	if IsValid(self.HuskEnt) then
	local pos = self.HuskEnt:GetPos()
	self.HuskEnt:Remove()
	
	self:SetPos(pos)
	end
	
	
	if self.SummonType == "Wander" then
	self.PatrolPoints = {}
	end
end
------------------------------------------------
function ENT:PossessionMoveBackward()
		if !self.Summoning then
		return self:Approach(self:GetPos() - self:PossessorForward())
		end
end
------------------------------------------------   
function ENT:CreateGuard(tbl,grd,destroy,door,pos)
	if CurTime() > self.POpenCD then
	self.GuardEnt = ents.Create("npc_drg_dbdguard")
	local ent = self.GuardEnt
	local currentguard = self.GuardTbl[self.CurGuardSel]
	local tblrvrs = table.Reverse(tbl)
	self.POpenCD = CurTime() + 3
	self:DeleteOnRemove(ent)
	ent:SetPos(tbl[table.Count(tbl)])
	ent:SetOwner(self)
	if !destroy then
	ent.PatrolPositions = tblrvrs
	ent.SummonType = self.SummonType
	else
	ent.Destroying = true
	end


	ent:Spawn()
	ent:JoinFactions(self:GetFactions())
	ent:SetNWEntity('DBDKnight_Owner',self)
	
	if destroy and IsValid(door) then
	ent:DestroyDoor(door)
	timer.Simple(0.25,function() if IsValid(ent) then ent:SetPos(pos) end end)
	end	
	
	if currentguard == "Carnifex" then
	ent:SetModel("models/dbd/guards/carnifex_ref.mdl")
	ent:SetCollisionBounds(Vector(-1, -1, 0),Vector(1, 1, 60))
	ent.WepModel = "models/dbd/wepmodels/guards/carnifex_wep1.mdl"
	ent.SearchScale = self.CarniSearchScale
	ent.ChaseSpeed = self.CarniChaseSpeed
	ent.ChaseTime = self.CarniChaseTime
	ent.PatrolTime = self.CarniPatrolTime
	ent.BannerTime = self.CarniBannerTime
	ent:SetMoveSpeed(self.CarniPatrolSpeed)
	end

	if currentguard == "Assassin" then
	ent:SetModel("models/dbd/guards/assassin_ref.mdl")
	ent:SetCollisionBounds(Vector(-1, -1, 0),Vector(1, 1, 60))
	ent.WepModel = "models/dbd/wepmodels/guards/assassin_wep1.mdl"
	ent.SearchScale = self.AssassinSearchScale
	ent.ChaseSpeed = self.AssassinChaseSpeed
	ent.ChaseTime = self.AssassinChaseTime
	ent.PatrolTime = self.AssassinPatrolTime
	ent.BannerTime = self.AssassinBannerTime
	ent:SetMoveSpeed(self.AssassinPatrolSpeed)
	
	end
	
	if currentguard == "Jailer" then
	ent:SetModel("models/dbd/guards/jailer_ref.mdl")
	ent:SetCollisionBounds(Vector(-1, -1, 0),Vector(1, 1, 60))
	ent.WepModel = "models/dbd/wepmodels/guards/jailer_wep1.mdl"
	ent.SearchScale = self.JailerSearchScale
	ent.ChaseSpeed = self.JailerChaseSpeed
	ent.ChaseTime = self.JailerChaseTime
	ent.PatrolTime = self.JailerPatrolTime
	ent.BannerTime = self.JailerBannerTime
	ent:SetMoveSpeed(self.JailerPatrolSpeed)
	
	end	
	
	self:SelectNextGuard()
	
	if self:IsPossessed() then
	self:GetPossessor():SpectateEntity(self.GuardEnt)
	end

end
end
------------------------------------------------   
function ENT:CreateHuskCode()

	
	self.HuskEnt = ents.Create("npc_drg_dbdknighthusk")
	local ent = self.HuskEnt
	ent:SetHealth(self:Health())
	ent:SetMaxHealth(self:GetMaxHealth())
	ent:SetPos(self:GetPos())
	ent:SetAngles(self:GetAngles())
	ent:SetCollisionBounds(Vector(0,0, 0),Vector(0,0, 0))
	
	self:DeleteOnRemove(ent)
	
	if IsValid(self.WeaponEnt) then
	ent.WepMdl = self.WeaponEnt:GetModel()
	end
	
	ent:SetOwner(self)
	ent:Spawn()
	ent:SetDBDFaction()
	ent:SetSkin(self:GetSkin())
	ent:SetBodygroup(0,self:GetBodygroup(0))
	ent:SetBodygroup(1,self:GetBodygroup(1))
end
------------------------------------------------   
function ENT:SetMoveSpeed(speed)
	self.WalkSpeed = speed
	self.RunSpeed = speed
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

      if self.CanMelee and !self.Summoning and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
    
    if !self.Summoning and CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then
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
	if !self.Summoning and CurTime() > self.POpenCD then
	local drprp = ents.Create("prop_physics")
	local cb = v:GetCollisionBounds()*0.5
	local skin = v:GetSkin()
	self.MeleeCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",90,math.random(90,110))
	self.DoorCheckCD = CurTime() + 0.5
	self.SummonCD = CurTime() + 3
	self.IsKicking = true
	timer.Simple(1.8,function() if IsValid(v) and IsValid(self) and IsValid(drprp) then self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) self.IsKicking = false

				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()
				drprp:SetSkin(skin)
				self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",90,math.random(90,110))
				self:EmitSound("dbd/knight/weapon/swing_0"..math.random(1,6)..".mp3",90,100)
				self:DBD_SwingSound()
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				timer.Simple(1,function() if IsValid(drprp) then drprp:Remove() end end)
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				v:Remove()
	end end)
	
	else
	self.OpenCD = CurTime() + 3
	self:CreateGuard(self.PatrolPoints,self.GuardTbl,true,v,self:GetPos())
	self:EndSummon(true)
	
	end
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
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",90,math.random(90,110))
	self:EmitSound("dbd/knight/weapon/swing_0"..math.random(1,6)..".mp3",90,100)
	self:DBD_SwingSound()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:DoPropDamage()
	self.IsWiping = true
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + 2

	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.CanMelee and !self.Summoning and !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25 + self:GetForward()*-10, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/knight/weapon/arm"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",80,math.random(90,110))
	
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.1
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
	self.OpenCD = CurTime() + 2.5
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",90,math.random(90,110))
	self:EmitSound("dbd/knight/weapon/swing_0"..math.random(1,6)..".mp3",90,100)
	self:DBD_SwingSound()
	self:DoPropDamage()
	self.IsWiping = true
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + 2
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
	local trail = util.SpriteTrail( self, 1, Color( 255, 255, 255 ), false, 1, 0.1, 0.5, 1 / ( 5 + 1 ) * 0.5, "trails/laser" )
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
	
	self:ResetBloodLust()
	self:WeaponSwingEffect()
	self:EmitSound("dbd/knight/armor/move_0"..math.random(1,8)..".mp3",90,math.random(90,110))
	self:EmitSound("dbd/knight/weapon/swing_0"..math.random(1,6)..".mp3",90,100)
	self:DBD_SwingSound()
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
	self.ImpactSoundCD = CurTime() + 1
	self:EmitSound("dbd/knight/weapon/impact"..math.random(1,3)..".mp3",80,100)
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
	self:EmitSound("dbd/knight/hurt_0"..math.random(1,8)..".mp3",80,100)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 1.5
	self:StopCustomSounds()
	self:StunSoundCode()
	self:RemoveAllGestures()
	self.IsWiping = false

	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/knight/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/knight/stun"..math.random(3,4)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed(ent)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	
	
	
	
	
	if IsValid(self.GuardEnt) and self.GuardEnt.Target == v then
	self.GuardEnt:Remove()
	end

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
	self:Custom_StopSound(self.PathLoop)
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
			
			self.SummonCD = CurTime() + 3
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
			
			self.SummonCD = CurTime() + 3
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