if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Dredge"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/dredge_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.CollisionBounds = Vector(9, 9, 75)
ENT.RagdollOnDeath = true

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

-- Stats --
ENT.SpawnHealth = 1500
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

-- Stun --
ENT.StunCD = 0
ENT.StunAllowed = true
ENT.AllowBlastStun = true
ENT.AllowGeneral = true
ENT.GeneralDamageTres = 50
ENT.GeneralDamageChance = 50

-- AI --
ENT.SpotDuration = 20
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
ENT.ArmsModel = nil

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDdredge"}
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
ENT.EyeBone = "joint_Cape38"
ENT.EyeOffset = Vector(-10, 0, 0)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 300
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.SpawnLockers = true
ENT.HasNF = true
ENT.HasTeleport = true
ENT.HasPatrolTP = true
ENT.Charging = false
ENT.Hiding = false
ENT.Remnant = nil
ENT.InLocker = false
ENT.Teleporting = false
ENT.LockerHabitat = nil
ENT.PowerCharges = 4
ENT.MaxPowerCharges = 4
ENT.PowerChargeCD = 0
ENT.PowerChargeCDAdd = 2.5
ENT.DisplayCD = 0

ENT.CDAdd = 6

ENT.ChargeCD = 0
ENT.PowerCD = 0
ENT.PowerCDAdd = 4
ENT.RemnantCD = 0
ENT.TeleportCD = 0
ENT.CloseRangeCD = 0
ENT.PatrolTPCD = 0
ENT.JumpCD = 0 
ENT.AIUsePowerDist = 750
ENT.PowerToMeleeDist = 350
ENT.RemnantTPDist = 190

---- Night Fall ----
ENT.NFWarned = false
ENT.NightFall = false
ENT.NFDurAdd = 60
ENT.NFDuration = 0
ENT.NFCD = 0
ENT.EffectCD = 0
ENT.SmokeCD = 0
ENT.FogCheckCD = 0
ENT.AICancelCD = 0
ENT.NFWarnCT = 0
ENT.NFCharges = 0

ENT.NFCDAdd = 2
ENT.NFMaxCharges = 1470

ENT.NFChargeCD = 0
ENT.NFBuildRate = 0.1
ENT.NFChargeAmnt = 1
ENT.NFLockerAdd = 2
ENT.NFHitAdd = 50

ENT.NFRevealCD = 0
ENT.NFPKICD = 0


ENT.TravelEnt = nil
ENT.TravelRate = 250


---- Fog Editor ----

ENT.FogEditor = nil ---- too lazy to use hooks so gonna use a fog editor

ENT.FogStart = 0
ENT.FogEnd = 180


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

ENT.FogSound = nil
ENT.FleshSound = nil
ENT.NightWailSnd = nil
ENT.NFSound = nil
ENT.FleshSTbl = {}
ENT.MoveSTbl = {}
ENT.FleshSCD = 0

ENT.VWhisperSCD = 0
ENT.VWhisperSound = nil
ENT.VWhisperSTbl = {}

ENT.VAttackSound = nil
ENT.VAttackTbl = {}
ENT.VAttackSCD = 0

ENT.TeleportSound = nil
ENT.TeleportSCD = 0
ENT.TeleportSFilter = nil

ENT.TeleActivateSound = nil
ENT.TeleDeActivateSound = nil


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



-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 3, 45),
    distance = 100
  },
  {
    offset = Vector(12, 0, 6),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and !self.InLocker and !self.Teleporting and CurTime() > self.JumpCD then
      self:Jump(50)
	  end
    end
  }}
}

function ENT:PossessorView()
	if not self:IsPossessed() then return end
	local current, view = self:CurrentViewPreset()

	local origin
	local distance
	if current == -1 or view.auto then
		origin = self:WorldSpaceCenter() +
			Vector(0, 0, self:Height() / 3)
		distance = self:Length() * 3
	else
		local offset = view.offset or Vector(0, 0, 0)
		if view.eyepos then
			origin = self:EyePos()
		elseif isstring(view.bone) then
			local boneid = self:LookupBone(view.bone)
			if boneid ~= nil then
				center = self:GetBonePosition(boneid)
			end
		else origin = self:WorldSpaceCenter() end

		local tr = self:TraceLine(
			self:PossessorForward() * offset.x * self:GetModelScale() +
			self:PossessorRight() * offset.y * self:GetModelScale() +
			self:PossessorUp() * offset.z * self:GetModelScale(), {
			start = origin,
		})

		origin = tr.HitPos
		distance = view.distance or 0
	end

	local tr = self:TraceLine(-self:PossessorNormal() * distance * self:GetModelScale(), {start = origin})
	return self:GetPossessorPos(tr)
end

function ENT:GetPossessorPos(tr)
	local gate = self:GetNWEntity('DBDDredge_TravelENT',nil)
	
	if IsValid(gate) then
	return gate:GetPos(), self:GetPossessor():EyeAngles()
	else
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
	
end

if SERVER then

------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.PowerCD = CurTime() + math.random(1.5,3)
	self.NFChargeCD = CurTime() + 1
	self.MeleeCD = CurTime() + 1
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self.CloseRangeCD = CurTime() + math.random(5,8)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/dredge_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()

	end end)
	
	
	------------ Sound Setup ----------------
	self.TeleportSFilter = RecipientFilter()
	

		
	for count = 1, 11, 1 do
	table.insert(self.MoveSTbl,"dbd/dredge/move_"..count..".mp3")
	end
	
	
	
	----------- Arms for the arm skin ------------

	self.ArmsModel = ents.Create("prop_dynamic")
	
	self.ArmsModel:SetModel("models/dbd/wepmodels/dredge_arms.mdl")
	self.ArmsModel:SetParent(self)
	self.ArmsModel:AddEffects(EF_BONEMERGE)
	self.ArmsModel:SetPos(self:GetPos())
	self.ArmsModel:ResetSequence(1)
	self.ArmsModel:SetSequence(1)
	self.ArmsModel:SetNoDraw(true)
	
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_dredge_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_dredge_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_dredge_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_dredge_speed", 1 )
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

	if Creator:GetInfoNum( "dbd_dredge_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	self.MaxPowerCharges = Creator:GetInfoNum( "dbd_dredge_maxpcharges", 1 )	
	self.PowerCharges = Creator:GetInfoNum( "dbd_dredge_maxpcharges", 1 )	
	self.NFMaxCharges = Creator:GetInfoNum( "dbd_dredge_maxnfcharges", 1 )	
	self.NFBuildRate = Creator:GetInfoNum( "dbd_dredge_nfchargerate", 1 )	
	self.NFChargeAmnt = Creator:GetInfoNum( "dbd_dredge_nfchargeamnt", 1 )	
	self.NFLockerAdd = Creator:GetInfoNum( "dbd_dredge_nflockeradd", 1 )	
	self.NFHitAdd = Creator:GetInfoNum( "dbd_dredge_nfhitadd", 1 )	
	self.NFDurAdd = Creator:GetInfoNum( "dbd_dredge_nfdur", 1 )	
	
	self:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_dredge_hasteleport", 1 ) == 0 then self.HasTeleport = false else self.HasTeleport = true  end

	if Creator:GetInfoNum( "dbd_dredge_hasnf", 1 ) == 0 then self.HasNF = false else self.HasNF = true  end

	if Creator:GetInfoNum( "dbd_dredge_spawnlockers", 1 ) == 1 then self.SpawnLockers = true else self.SpawnLockers = false end

	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end

	if self.SpawnLockers then self:AutoSpawnLockers() end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AutoSpawnLockers()
	local spawntbl = {}
	for k,v in pairs(ents.FindByClass("dbd_spawnlockers")) do
		table.insert(spawntbl,v)
	end

	if table.Count(spawntbl) == 0 then
	local locker = ents.Create("dbd_spawnlockers")
		locker:Spawn()
		self:DeleteOnRemove(locker)
	end


	if IsValid(self:GetCreator()) then
	local Creator = self:GetCreator()
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_dredge_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_dredge_arm", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_dredge_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_dredge_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,2))
	self:SetBodygroup(1,math.random(0,2))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/dredge_wep"..math.random(1,3)..".mdl")
	end
	
	if IsValid(self.ArmsModel) and self:GetBodygroup(1) == 3 then
	self.ArmsModel:SetNoDraw(false)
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
		self.PowerCD = CurTime() + 3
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
	if CurTime() > self.BreathCD and !self.Teleporting and !self.InLocker then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 1
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/dredge/breathin_"..math.random(1,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/dredge/breathout_"..math.random(1,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	
	end
	
	
	
	end
end
------------------------------------------------
function ENT:DBDFleshSound()
	if CurTime() > self.FleshSCD and !self.Teleporting and !self.InLocker then
	
	local count = table.Count(self.MoveSTbl)
	if count == 0 then

	for count = 1, 11, 1 do
	table.insert(self.MoveSTbl,"dbd/dredge/move_"..count..".mp3")
	end

	self:FYShuffle(self.MoveSTbl)
	end
	local picked = table.maxn(self.MoveSTbl)
	local sound = self.MoveSTbl[picked]
	table.remove( self.MoveSTbl )
	
	self:Custom_StopSound(self.FleshSound)
	
		if self:IsMoving() then
		self.FleshSCD = CurTime() + 1.45
		else
		self.FleshSCD = CurTime() + 1.75
		end
	
	self.FleshSound = nil
	self.FleshSound = CreateSound( self, sound )
	self.FleshSound:SetSoundLevel(80) 
	self.FleshSound:PlayEx(0.25,math.random(90,125))
		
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
------------------------------------------------   
function ENT:FixWeaponAnim() ---- plaything skin has seperate animations for the weapon, adjusted through pose parameters.
	if IsValid(self.WeaponEnt) then
		local wep = self.WeaponEnt
		if wep:GetModel() == "models/dbd/wepmodels/dredge_wep2.mdl" then
		self:SetPoseParameter("weapon_mode",100)
		else
		self:SetPoseParameter("weapon_mode",0)
		end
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
	self:MassSmoke()
	self:DBDBreathSound()
	self:DBDFleshSound()
	self:DBDNetworkValues()
	self:Ply_TPChecks()
	self:BuildNightFall()
	self:DoNFWarning()
	self:NFFogEditorChecks()
	self:StartNightFall()
	self:DBD_VillagerWhispers()
	if !self:IsPossessed() and !self:HasEnemy() and self.InLocker and IsValid(self.LockerHabitat) and CurTime() > self.RemnantCD then
	self:JumpOut()
	end

	
end
------------------------------------------------
function ENT:MassSmoke()
	if CurTime() > self.SmokeCD and !self.InLocker then
	self.SmokeCD = CurTime() + 0.75
	ParticleEffectAttach( "dredge_smoke",4,self, 0 )
	ParticleEffectAttach( "dredge_smoke",4,self, 1 )
	ParticleEffectAttach( "dredge_smoke",4,self, 2 )
	ParticleEffectAttach( "dredge_smoke",4,self, 3 )
	ParticleEffectAttach( "dredge_smoke",4,self, 4 )
	ParticleEffectAttach( "dredge_smoke",4,self, 5 )
	ParticleEffectAttach( "dredge_smoke",4,self, 6 )
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	self:SetNWBool('DBDDredge_NightFall',self.NightFall)
	self:SetNWBool('DBDDredge_Aiming',self.Charging)
	self:SetNWBool('DBDDredge_InLocker',self.InLocker)
	self:SetNWBool('DBDDredge_Teleporting',self.Teleporting)
	self:SetNWInt('DBDDredge_PCharges',self.PowerCharges) 
	self:SetNWInt('Dredge_DispCD',self.DisplayCD)
	self:SetNWInt('DBDDredge_Charges',self.NFCharges)
	self:SetNWInt('DBDDredge_MaxCharges',self.NFMaxCharges)
	self:SetNWInt('DBD_KICD',self.NFPKICD)
	---------- NF Duration -------------
	
	local cd = math.Round(self.NFDuration-CurTime(),0)
	self:SetNWInt('Dredge_NFDur',cd)
	
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	ply:SetNWEntity('DBDCen_GatePos',self.TravelEnt)
	end
	-------------- Locker Select ------------------

	
	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Teleporting and !self.Charging then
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
	
	function ENT:IsViableDoor(door,doortbl)
		if doortbl[door:GetClass()] then return true else return false end
	end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	self:FixWeaponAnim()
	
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
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:EndNightFall()
	self:NF_RandomPlayerTP()
	self:Dredge_PossessorInput()
	self:Ply_NFKillerInstinct()
	
	if IsValid(self.Remnant) and CurTime() > self.EffectCD then
	local rem = self.Remnant
	self.EffectCD = CurTime() + 0.1
	ParticleEffect("remnant_puff",rem:GetPos(),Angle(0,0,0))
	
	end
	
	--------- AI ------------
	
	self:AIDecideCharge()
	self:AIDecideCancel()
	self:AITeleportToRemnant()
	self:DecideLockerTPAI()
	self:AIDecideAmbush()
	self:AITeleportLockerPatrol()
	
	if self.Charging and !self:IsPossessed() and self:HasEnemy() and CurTime() > self.AICancelCD then
	self:CancelCharge()
	end
	
	if self.NightFall then

	for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
		
		if !v.NightFall then
		v.NFDuration = self.NFDuration
		v.NightFall = true
		end
	
	end
	
	end

	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	end 
end
------------------------------------------------
function ENT:Ply_NFKillerInstinct()
	if CurTime() > self.NFPKICD and self.InLocker and self.NightFall then
	self.NFPKICD = CurTime() + 0.5
	end
end
------------------------------------------------
function ENT:GetTravelSpeed()
	if self.NightFall then
	local base = 15
	local charges = self.NFCharges*0.1
	
		return math.min(45,base + charges)
	
	end
	
	if !self.NightFall then
	local base = 7
	local charges = self.NFCharges*0.01
	
		return math.min(25,(base*0.1) + (charges*0.65))
	
	end
end
------------------------------------------------   
function ENT:Ply_StartTP(locker) 
	if IsValid(locker) then
	self:CancelCharge()
	self.TravelEnt = ents.Create("dredge_teleportent")
	local ent = self.TravelEnt

	self:SetNWEntity('DBDDredge_TravelENT',ent)
	ent:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	ent:SetPos(self:GetPos() + self:GetUp()*50)
	local vec1 = self:GetPos()
	local vec2 = locker:GetPos()
	ent:SetAngles(( vec2 - vec1 ):Angle())
	ent.Locker = locker
	ent:SetOwner(self)
	self:DeleteOnRemove(ent)
	ent:Spawn()
	
	if self.NightFall then
	ent:DoRemoveTimers(3)
	else
	ent:DoRemoveTimers(10 - self:GetTravelSpeed()*0.25)
	end
	
	self:EnterLocker(locker)
	self.Teleporting = true
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local filter = RecipientFilter()
	filter:AddPlayer(ply)
	ply:SpectateEntity(ent,4)
	
	self.TeleActivateSound = CreateSound(self,"dbd/dredge/sfx/teleactivate.mp3")
	self.TeleActivateSound:SetSoundLevel(0)
	self.TeleActivateSound:PlayEx(1,100)
	
	end
	
	if self.TeleportSound then
	self.TeleportSound:ChangeVolume(1,0.5) 
	end
	
	end
end
------------------------------------------------   
function ENT:Ply_FinishTP(locker) 
	self.Teleporting = false
	self:SetNWEntity('DBDDredge_TravelENT',nil)
	
	if IsValid(self.LockerHabitat) then
	local lock = self.LockerHabitat
	local attach = lock:GetAttachment(6)
	self:SetPos(attach.Pos)
	end

	if self.TeleportSound then
	self.TeleportSound:ChangeVolume(0,0.1) 
	end	
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local filter = RecipientFilter()
	local finsnd = Sound("dbd/dredge/sfx/closet_impact"..math.random(1,4)..".mp3")
	filter:AddPlayer(ply)
	
	self.TeleDeActivateSound = CreateSound(self,finsnd) 
	self.TeleDeActivateSound:SetSoundLevel(0)
	self.TeleDeActivateSound:PlayEx(1,100)
	
	end

end
------------------------------------------------   
function ENT:Ply_TPChecks(locker) 
	local ent = self.TravelEnt
	
	if IsValid(ent) then
	local speed = self:GetTravelSpeed()
	ent:SetVelocity(ent:GetForward()*speed)
	end

end
------------------------------------------------   
function ENT:Dredge_PossessorInput() 
	
	if self:IsPossessed() then


	
	local ply = self:GetPossessor()
	local hastp = self.HasTeleport
	local aiming = self.Charging
	local inlocker = self.InLocker
	local m2down = ply:KeyDown(IN_ATTACK2)
	local m1down = ply:KeyDown(IN_ATTACK)
	local jumpdown = ply:KeyDown(IN_JUMP)
	local reloaddown = ply:KeyDown(IN_RELOAD)
	local teleporting = self.Teleporting
	local powercharges = self.PowerCharges
	local maxpowercharges = self.MaxPowerCharges
	local lockent = self:GetNWEntity('DBDDredge_Locker',nil)
	
	if !aiming and !inlocker and !teleporting and m2down and hastp and CurTime() > self.DisplayCD then
	self:ChargeTeleport()
	end

	if aiming and !m2down and CurTime() > self.DisplayCD then
	self:CancelCharge()
	end
	
	if aiming and reloaddown and CurTime() > self.DisplayCD and IsValid(self.Remnant) then
	self:TeleportToRemnant(self.Remnant)
	end

	if aiming || inlocker then
	if !teleporting and IsValid(lockent) and self.PowerCharges != 0 and m1down and CurTime() > self.DisplayCD and hastp then
	self:Ply_StartTP(lockent)
	end end 
	
	if !teleporting and inlocker and jumpdown and CurTime() > self.JumpCD then
	self.JumpCD = CurTime() + 1
	self:JumpOut()
	end
	
	------------------ Power Recharge --------------
	if !aiming and !inlocker and powercharges != maxpowercharges and CurTime() > self.PowerChargeCD and hastp and CurTime() > self.DisplayCD then
		local cdadd = self.PowerChargeCDAdd
	
		if self.NightFall then
		cdadd = self.PowerChargeCDAdd*0.5
		end
	
		self.PowerChargeCD = CurTime() + cdadd
		self.PowerCharges = math.min(self.MaxPowerCharges,powercharges + 1)
		end
	

	------------------ Locker Select --------------
	if aiming == true || inlocker then
	
	if !teleporting then
	
		local tbl = {}
		for k,v in pairs(ents.GetAll()) do
		if v:GetModel() != "models/dbd/dbdnb_entities/dbd_locker.mdl" then 
		table.insert(tbl,v)
		end
		end
		
		for k,v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
		if  self:GetPos():Distance(v:GetPos()) < 100 then
		table.insert(tbl,v)
		end
		end  
	
		local startpos = self:GetPos()  + self:GetUp()*75
		local endpos1 = startpos + ply:GetAimVector()*9999

		local tr = util.TraceLine( {
			start = startpos,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = true,
			mask = MASK_OPAQUE_AND_NPCS })
		
			if tr.Entity != nil and self.PowerCharges != 0 then
			self:SetNWEntity('DBDDredge_Locker',tr.Entity)
			else
			self:SetNWEntity('DBDDredge_Locker',nil)
			end
			
			if self.PowerCharges == 0 then
			self:SetNWEntity('DBDDredge_Locker',nil)
			end
		end
		end
	
	end
end
------------------------------------------------
function ENT:NF_RandomPlayerTP()
	if !self:HasEnemy() and !self:IsPossessed() and self.NightFall and CurTime() > self.NFRevealCD and CurTime() > self.TeleportCD then
	self.NFRevealCD = CurTime() + math.random(8,16)
	local ply = nil
	for k,v in RandomPairs(player.GetAll()) do
	ply = v
	end
	
	if IsValid(ply) then
	local locker = self:FindEnemyLocker(ply)
	if IsValid(locker) and CurTime() > self.RemnantCD then
	local attach = locker:GetAttachment(6)
	local dist = self:GetPos():Distance(locker:GetPos())*0.02
	locker:DoDredgeExit(self)
	self.RemnantCD = CurTime() + 2
	self.TeleportCD = CurTime() + 5
	self:CancelCharge()
	self:DecideChargeCD()
	self.MeleeCD = CurTime() + 0.6
	
	self:EnterLocker(locker)
	end
	
	
	end
	end
end
------------------------------------------------------------------------------------------------
function ENT:CreateFogEditor()
	self.FogEditor = ents.Create("edit_fog")
	local fog = self.FogEditor
	self:DeleteOnRemove(fog)
	fog:SetPos(Vector(0,0,0))
	
	
	
	fog:SetNoDraw(true)
	fog:SetCollisionGroup(1)
end
------------------------------------------------------------------------------------------------
function ENT:SetFogTimers(delay,reps,dense,text)
	local ascending = true
	timer.Create( "Dredge_"..text, delay, reps, function()
	if IsValid(self) then
	if dense == 10 then
	ascending = false
	end
	
	if dense == 0 then
	ascending = true
	end
	
	
	if ascending then
	dense = math.min(10,dense + 1)
	else
	dense = math.max(0,dense - 1)
	end
	
	self:SetupFogValues(0,225,dense*0.1,Vector(0,0,0))
	
	end
	
	end )
end
------------------------------------------------------------------------------------------------
function ENT:SetupFogValues(start,fend,dens,col)
	for k,fog in pairs(ents.FindByClass("edit_fog")) do
		fog:SetFogStart( start )
		fog:SetFogEnd( fend )
		fog:SetDensity( dens )
		fog:SetFogColor( col )
	end
end
------------------------------------------------------------------------------------------------
function ENT:ResetNightFall()

self.NFCharges = 0
self.NFWarned = false
self.NightFall = false
self.NFChargeCD = CurTime() + 5

timer.Simple(0.5,function() if IsValid(self) then
	self:RemoveAllFogEditors()
end end)
end
------------------------------------------------------------------------------------------------
function ENT:RemoveAllFogEditors()
	for k,v in pairs(ents.FindByClass("edit_fog")) do
	v:Remove() 
	end
end
------------------------------------------------------------------------------------------------
function ENT:HasActiveNightFall()
	for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
	
	return v.NightFall

	end
end
------------------------------------------------------------------------------------------------
function ENT:DoNFWarning()

	if !self:HasActiveNightFall() and !self.NightFall and !self.NFWarned and CurTime() > self.NFWarnCT then
		if self.NFCharges >= self.NFMaxCharges*0.75 then
		self.NFWarned = true
		self.NFWarnCT = CurTime() + 3
		self:SetFogTimers(0.045,60,0,"Nightfall_Warning")
		self:CreateFogEditor()
		timer.Simple(3,function() if IsValid(self) and IsValid(self.FogEditor) then
		self.FogEditor:Remove()
		end end)
		
		for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
			
		if !v.NightFall then	
			v.NFWarned = true
			v.NFCharges = self.NFCharges
			v.NFChargeCD = CurTime() + 3
			end
		end
	
		self:DBD_DoNFSound("dbd/dredge/sfx/nf_warning.mp3")
		
		
		end
	end
	
end
------------------------------------------------
function ENT:DBD_VillagerWhispers()
	if CurTime() > self.VWhisperSCD and self.NightFall then
	
	local count = table.Count(self.VWhisperSTbl)
	if count == 0 then

	for count = 1, 20, 1 do
	table.insert(self.VWhisperSTbl,"dbd/dredge/villagers/whisper_"..count..".mp3")
	end

	self:FYShuffle(self.VWhisperSTbl)
	end
	local picked = table.maxn(self.VWhisperSTbl)
	local sound = self.VWhisperSTbl[picked]
	local whspsnd = Sound(sound)
	table.remove( self.VWhisperSTbl )
	
	self:Custom_StopSound(self.VWhisperSound)
	
	self.VWhisperSCD = CurTime() + math.random(3,6)
	
	self.VWhisperSound = nil
	self.VWhisperSound = CreateSound( game.GetWorld(), whspsnd )
	self.VWhisperSound:SetSoundLevel(0) 
	self.VWhisperSound:PlayEx(0.5,100)
		
	end
end
------------------------------------------------------------------------------------------------
function ENT:NFFogEditorChecks()

	if self.NightFall and !IsValid(self.FogEditor) then
	self:CreateFogEditor()
	end
	
	if self.NightFall and CurTime() > self.FogCheckCD then
	self.FogCheckCD = CurTime() + 2
	self:SetupFogValues(0,225,1,Vector(0,0,0))
	end
end
------------------------------------------------------------------------------------------------
function ENT:StartNightFall()
	if  self.HasNF and !self:HasActiveNightFall() and !self.NightFall and self.NFCharges == self.NFMaxCharges and CurTime() > self.NFWarnCT then
	self.NFChargeCD = CurTime() + 1
	self.FogCheckCD = CurTime() + 0.6
	self.VWhisperSCD = CurTime() + math.random(1,3)
	self.NFDuration = CurTime() + self.NFDurAdd
	self.NightFall = true
	self:AddFlags(FL_NOTARGET)
	self:SetNWBool('DBD_Undetectable',true)
	self:DBD_DoNFSound("dbd/dredge/sfx/nf_activate.mp3")
	self:DBD_StartNFWail("dbd/dredge/villagers/nightfall_wail.wav")
	
	self:CreateFogEditor()
	self:SetFogTimers(0.045,10,0,"Start_Nightfall")
	
	for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
		if !v.NightFall then
		v.NightFall = true
		v.NFDuration = CurTime() + self.NFDurAdd
		end
	end
	
	
	end
	
	
end
------------------------------------------------------------------------------------------------
function ENT:DBD_DoNFSound(snd)
	local nfsnd = Sound(snd)
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	self.NFSound = CreateSound(self,nfsnd,filter)
	
	self.NFSound:SetSoundLevel(0)
	self.NFSound:Play(1,100) 
end
------------------------------------------------------------------------------------------------
function ENT:DBD_StartNFWail(snd)
	if self.NightWailSnd then self.NightWailSnd:Stop() end
	local filter = RecipientFilter()
	local s = Sound(snd)
	filter:AddAllPlayers()
	self.NightWailSnd = nil
	self.NightWailSnd = CreateSound(game.GetWorld(),s,filter)
	 
	self.NightWailSnd:SetSoundLevel(0)
	self.NightWailSnd:Play()
	self.NightWailSnd:ChangeVolume(0,0)
	self.NightWailSnd:ChangeVolume(1,5)
end
------------------------------------------------------------------------------------------------
function ENT:BuildNightFall()
	
	if self.HasNF and !self.NightFall and CurTime() > self.NFChargeCD then
	
	self.NFCharges = math.min(self.NFMaxCharges,self.NFCharges + self.NFChargeAmnt)
	self.NFChargeCD = CurTime() + self.NFBuildRate
	
	if self.InLocker then
	self.NFCharges = math.min(self.NFMaxCharges,self.NFCharges + self.NFLockerAdd)
	end
		
	
	end
end
------------------------------------------------------------------------------------------------
function ENT:EndNightFall()
	if self.NightFall and CurTime() > self.NFDuration and CurTime() > self.NFWarnCT then
	self.NFDuration = CurTime() + 1
	self.NFCheckCD = CurTime() + 2
	self:SetNWBool('DBD_Undetectable',false)
	self:RemoveFlags(FL_NOTARGET)
	self:ResetNightFall()
	self:SetFogTimers(0.045,10,10,"End_NightFall")
	timer.Simple(0.5,function() if IsValid(self) then
	self:RemoveAllFogEditors()
	end end)
	
	if self.NightWailSnd then
	self.NightWailSnd:FadeOut(1)
	end
	
	for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
	v:ResetNightFall()

	if v.NightWailSnd then
	v.NightWailSnd:FadeOut(1)
	end
	end
	
	self:DBD_DoNFSound("dbd/dredge/sfx/nf_deactivate.mp3")
		
	
	end
end
------------------------------------------------
function ENT:EnterLocker(lock)
	self:StopParticles()
	self.EffectCD = CurTime() + 1
	self.RemnantCD = CurTime() + 1
	self.DoorCheckCD = CurTime() + 0.5
	self.PowerCharges = self.PowerCharges - 1
	self:AddFlags(FL_NOTARGET)
	if !self:IsPossessed() then
	self:DisableAI()
	end
	
	self:SetNoDraw(true)
	self.WeaponEnt:SetNoDraw(true)

	if IsValid(self.ArmsModel) and self:GetBodygroup(1) == 3 then
	self.ArmsModel:SetNoDraw(true)
	end

	self:SetCollisionGroup(1)
	self.IdleAnimRate = 0.1
	self.InLocker = true
	self.LockerHabitat = lock
	self.PossessionMovement = POSSESSION_MOVE_CUSTOM

		self:SetAngles(lock:GetAngles())
		lock:DoDredgeEnter(self)
		
		if self:IsViableLockerVictim(lock)  then
		self.JumpCD = CurTime() + 4
		self.PowerCD = CurTime() + 8
		self.ChargeCD = CurTime() + 5
		self.RemnantCD = CurTime() + 3.5
		lock:DoDredgeVictim(self)
		self:EmitSound("dbd/dredge/sfx/locker_struggle.mp3",80,100)
		end
	
end
------------------------------------------------
function ENT:AITeleportLockerPatrol()

	if self.HasTeleport and !self:IsPossessed() and !self:HasEnemy() and !self.IsKicking and !self:IsMeleeBusy() and !self.SearchingLocker and self.HasPatrolTP and self.HasTeleport and CurTime() > self.PowerCD and CurTime() > self.PatrolTPCD then
	
	local locker = self:FindRandomFarLocker()
	if self:HasPatrol() then
	locker = self:FindRandomPatrolLocker()
	end
	
	if IsValid(locker) then

	self.LockerHabitat = locker
	self:EnterLocker(locker)
	self:DecideChargeCD()
	self.PowerCD = CurTime() + 2
	self.RemnantCD = CurTime() + 4
	self.PatrolTPCD = CurTime() + math.random(12,14)
	debugoverlay.Sphere(locker:GetPos(),125,5,Color(255,111,255),true)
	
	end
	
	end
end
------------------------------------------------
function ENT:FindRandomFarLocker()
	
		local lckrposes = {}
			for k,v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
				if self:GetPos():Distance(v:GetPos()) > 600 then
				lkrinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = self:GetPos():Distance(v:GetPos())}
				table.insert(lckrposes,lkrinfo) 
				table.SortByMember(lckrposes, "Dist")
				end
			end
	if table.Count(lckrposes) != 0 then
	return lckrposes[math.min(table.Count(lckrposes),math.random(1,2))].Ent
	end
end
------------------------------------------------
function ENT:FindRandomPatrolLocker()
		local patrol = self:GetPatrol()
		local pos = patrol:FetchPos(self)
		local lckrposes = {}
			for k,v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
				if pos:Distance(v:GetPos()) < 1250 then
				lkrinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = self:GetPos():Distance(v:GetPos())}
				table.insert(lckrposes,lkrinfo) 
				table.SortByMember(lckrposes, "Dist")
				end
			end
	if table.Count(lckrposes) != 0 then
	return lckrposes[math.min(table.Count(lckrposes),math.random(1,2))].Ent
	end
end
------------------------------------------------   
function ENT:AIDecideAmbush()
	if !self:IsPossessed() and self.InLocker and IsValid(self.LockerHabitat) and CurTime() > self.RemnantCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),250)) do
		if self:Disposition(v) == D_HT then
		
		self:JumpOut()
		
		end
		
	end
	
	end
end
------------------------------------------------   
function ENT:JumpOut()
	
	if !self.NightFall then
	self:RemoveFlags(FL_NOTARGET)
	end
	
	
	if IsValid(self.LockerHabitat) then
	self.LockerHabitat:DoDredgeExit(self)
	
	local lock = self.LockerHabitat
	
	local attach = lock:GetAttachment(6)
		self:SetPos(attach.Pos)
		self:SetAngles(lock:GetAngles())
	end
	
	self.PowerChargeCD = CurTime() + self.PowerChargeCDAdd
	self.MeleeCD = CurTime() + 0.75
	self.CancelLockerSearchCD = 0
	self.DoorCheckCD = CurTime() + 0.5
	self.OpenCD = CurTime() + 2
	self.LockerCD = CurTime() + math.random(5,10)
	self:SetCollisionGroup(9)
	self.IdleAnimRate = 1
	self.InLocker = false
	self.LockerHabitat = nil
	self:Custom_PlaySequence("ExitLocker")
	self:EnableAI()
	self:SetNoDraw(false)
	self.WeaponEnt:SetNoDraw(false)

	if IsValid(self.ArmsModel) and self:GetBodygroup(1) == 3 then
	self.ArmsModel:SetNoDraw(false)
	end

	self.PossessionMovement = POSSESSION_MOVE_8DIR
	

	self:EmitSound("dbd/lockerent/open"..math.random(1,2)..".mp3",85,100)
	
	timer.Simple(0.5,function() if IsValid(self) then 
	self:EmitSound("dbd/lockerent/squeak"..math.random(1,2)..".mp3",90,100)
	end end)
	
	timer.Simple(0.65,function() if IsValid(self) then 
	self:EmitSound("dbd/dredge/sfx/closet_slam.mp3",90,100)
	end end)
	
	if IsValid(self.TravelEnt) then
	self.TravelEnt:Remove()
	end
end
------------------------------------------------
function ENT:FindEnemyLocker(p)
	if !IsValid(p) then return end
	
	
		local lckrposes = {}
			for k,v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
				if (p:GetPos() + p:GetForward()*33):Distance(v:GetPos()) < 280 then
				lkrinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = p:GetPos():Distance(v:GetPos())}
				table.insert(lckrposes,lkrinfo) 
				table.SortByMember(lckrposes, "Dist", function(a, b) return a > b end)
				end
			end
	if table.Count(lckrposes) != 0 then
	return lckrposes[1].Ent
	end
end
------------------------------------------------
function ENT:DecideLockerTPAI()
	if self:HasEnemy() and self.Charging == true and CurTime() > self.RemnantCD then
	
	local Enemy = self:GetEnemy()

	if self:IsInRangeDredge(Enemy,self.AIUsePowerDist*0.5) then
	
	local locker = self:FindEnemyLocker(Enemy)
	if IsValid(locker) and CurTime() > self.RemnantCD then
	local attach = locker:GetAttachment(6)
	local dist = self:GetPos():Distance(locker:GetPos())*0.02
	locker:DoDredgeExit(self)
	self.RemnantCD = CurTime() + 2
	self:CancelCharge()
	self:DecideChargeCD()
	self.MeleeCD = CurTime() + 0.6
	self.LockerCD = CurTime() + math.random(5,10)
	self:Custom_PlaySequence("ExitLocker")
	self:SetPos(attach.Pos)
	self:SetAngles(locker:GetAngles())

	self:EmitSound("dbd/lockerent/open"..math.random(1,2)..".mp3",85,100)
	
	timer.Simple(0.5,function() if IsValid(self) then 
	self:EmitSound("dbd/lockerent/squeak"..math.random(1,2)..".mp3",90,100)
	end end)
	
	timer.Simple(0.65,function() if IsValid(self) then 
	self:EmitSound("dbd/dredge/sfx/closet_slam.mp3",90,100)
	end end)
	
	end
	end
	
	end

end
------------------------------------------------ 
function ENT:IsInRangeDredge(Enemy,dist)
	if Enemy:GetPos():Distance(self:GetPos()) > dist then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) < dist then return true end
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if trace.HitWorld then
	return true
	end
	
end
------------------------------------------------   
function ENT:AIDecideCharge()

	if self.HasTeleport and self.HasPower and self:HasEnemy() and !self:IsMeleeBusy() and self.Charging == false and !self:IsPossessed() and CurTime() > self.ChargeCD and CurTime() > self.PowerCD and self:IsInRangeDredge(self:GetEnemy(),self.AIUsePowerDist) then
		
		self:ChargeTeleport()

	end
end
------------------------------------------------   
function ENT:AIDecideCancel()
	if !self:IsPossessed() and self.Charging == true and CurTime() > self.PowerCD then
	
		if self:HasEnemy() then
		local ent = self:GetEnemy()
		
			if ent:GetPos():Distance(self:GetPos()) < self.PowerToMeleeDist then
			self:CancelCharge()
			self.PowerCD = CurTime() + 1
			self.MeleeCD = CurTime() + 0.5
			
			self:AddGesture(ACT_SIGNAL2,true)
			end
		end
		
		
	end
end
------------------------------------------------   
function ENT:ChargeTeleport()
	self.RemnantCD = CurTime() + 0.75
	self.TeleportCD = CurTime() + 2
	self.PowerCD = CurTime() + 1.75
	self.DisplayCD = CurTime() + 0.25
	self.AICancelCD = CurTime() + 3
	self.Charging = true
	self.CanMelee = false
	self:RemoveGesture(ACT_SIGNAL1)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self:AddGesture(ACT_SIGNAL1,false)
	timer.Simple(0.5,function() if IsValid(self) and self.Charging then
	self:AddGesture(ACT_IDLE_ANGRY,false)
	end end)
	self:ResetBloodLust()
	self:CreateRemnant()
end
------------------------------------------------   
function ENT:CancelCharge()
	self.MeleeCD = CurTime() + 0.33
	self.StunCD = CurTime() + 0.33
	self.PowerCD = CurTime() + 3
	self.DisplayCD = CurTime() + 2
	self.Charging = false
	self.CanMelee = true
	self:RemoveGesture(ACT_SIGNAL1)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	
	self:AddGesture(ACT_SIGNAL2,false)
	
	timer.Simple(0.5,function() if IsValid(self) and !self.Charging then
	self:RemoveGesture(ACT_SIGNAL2)
	end end)
	
	
	if IsValid(self.Remnant) then
	self.Remnant:Remove()
	end
end
------------------------------------------------   
function ENT:CreateRemnant()
	self.Remnant = ents.Create("prop_dynamic")
	local rem = self.Remnant

	rem:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	rem:SetCollisionGroup(1)
	rem:SetSolid(SOLID_NONE)
	rem:SetNoDraw(true)
	rem:SetPos(self:GetPos() + self:GetUp()*25)
	rem:Spawn()	
	rem:SetAngles(rem:GetAngles())
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	rem:SetAngles(ply:LocalEyeAngles())  
	end
end
------------------------------------------------   
function ENT:AITeleportToRemnant()
	if !self:IsPossessed() and IsValid(self.Remnant) and self.Charging == true and self:HasEnemy() and CurTime() > self.RemnantCD then
	
		local rem = self.Remnant
		local Enemy = self:GetEnemy()
		
		
		
		if  Enemy:VisibleVec(rem:GetPos()) and Enemy:GetPos():Distance(rem:GetPos()) < self.RemnantTPDist then
	
		self:TeleportToRemnant(rem)
	
		end

	end
end
------------------------------------------------   
function ENT:TeleportToRemnant(rem)
	local ang = rem:GetAngles()
	self.DisplayCD = CurTime() + 1.5
	self:CancelCharge()
	self:DecideChargeCD()
	self:RemoveGesture(ACT_SIGNAL1)
	self:SetPos(rem:GetPos())
	
	self:EmitSound("dbd/dredge/sfx/decharge.mp3",80,100)
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	ply:SetEyeAngles(ang)  
	end
end

function ENT:DecideChargeCD()

	if self.NightFall == true then
	self.ChargeCD = CurTime() + self.NFCDAdd
	
	else
	
	self.ChargeCD = CurTime() + self.CDAdd
	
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
	if !self.InLocker and self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if self.CanMelee == true and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnNewEnemy()
	self.CloseRangeCD = CurTime() + math.random(6,8)
	self.BloodLustCD = CurTime() + self.BloodlustTime
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BloodLust()
	if  self.CanMelee == true and self.BloodLustLevel >= self.MaxBloodlustCharges and !self:IsPossessed() then return elseif 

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
    
    if !self.InLocker and CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then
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
	self.PowerCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	v:Fire("Use") 
	self:StunSoundCode()
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
		self:DBD_VillagerAttackSound()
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
	self:EmitSound("dbd/dredge/wep/attack_"..math.random(1,4)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2.5
	self:DBD_VillagerAttackSound()
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end
end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.CanMelee == true and !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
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
	self:EmitSound("dbd/dredge/shuffle_"..math.random(1,6)..".mp3",75,math.random(90,110))
	self.MeleeDamageCD = CurTime() + 0.4
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	
	if self.NightFall then
	self:RemoveFlags(FL_NOTARGET)
	end
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	self.CloseRangeCD = CurTime() + math.random(6,8)
	

end
------------------------------------------------
function ENT:DBD_VillagerAttackSound()
	if CurTime() > self.VAttackSCD then
	
	local count = table.Count(self.VAttackTbl)
	if count == 0 then

	for count = 1, 13, 1 do
	table.insert(self.VAttackTbl,"dbd/dredge/villagers/attack_"..count..".mp3")
	end

	self:FYShuffle(self.VAttackTbl)
	end
	local picked = table.maxn(self.VAttackTbl)
	local sound = self.VAttackTbl[picked]
	table.remove( self.VAttackTbl )
	
	self:Custom_StopSound(self.FleshSound)
	
	self.VAttackSCD = CurTime() + 1
	
	self.VAttackSound = nil
	self.VAttackSound = CreateSound( self, sound )
	self.VAttackSound:SetSoundLevel(100) 
	self.VAttackSound:PlayEx(1,100)
		
	end
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:DBD_VillagerAttackSound()
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/dredge/wep/attack_"..math.random(1,4)..".mp3",80,100)
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then

	if self.NightFall then
	self:AddFlags(FL_NOTARGET)
	end

	self.IsWiping = false end end)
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
	self:DBD_VillagerAttackSound()
	

	if !self.NightFall then
		self.NFCharges = math.min(self.NFMaxCharges, self.NFCharges + self.NFHitAdd)
	end
	
	self:ResetBloodLust()
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping == true then
		self:EmitSound("dbd/dredge/wep/clean_"..math.random(1,4)..".mp3",70,math.random(90,110))
	end end)

	timer.Simple(2.5,function() if IsValid(self) then
	
		if self.NightFall then
		self:AddFlags(FL_NOTARGET)
		end
	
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
	self:EmitSound("dbd/dredge/wep/impact"..math.random(1,2)..".mp3",80,math.random(95,105))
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

	if !self.InLocker and self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false then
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
	self.DisplayCD = CurTime() + 3
	self:StopCustomSounds()
	self:StunSoundCode()
	

	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if CurTime() > self.StunSoundCD then
	self:EmitSound("dbd/dredge/shuffle_"..math.random(1,6)..".mp3",80,100)
	self.StunSoundCD = CurTime() + 1
	self.StunSound = CreateSound( self, "dbd/dredge/stun_"..math.random(1,6)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end
end
------------------------------------------------  
function ENT:OnPossessed()
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	
	if self.TeleportSFilter then
	self.TeleportSFilter:AddPlayer(ply)
	end
	
	self.TeleportSound = CreateSound(self,"dbd/dredge/sfx/teleport_loop.wav",self.TeleportSFilter)
	self.TeleportSound:SetSoundLevel(0)
	self.TeleportSound:PlayEx(1,100)
	self.TeleportSound:ChangeVolume(0,0)
	

	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
	self:Custom_StopSound(self.TeleportSound)
	
	
	if IsValid(self.TravelEnt) then
	self.TravelEnt:Remove()
	end
	
	if self.TeleportSFilter then
	self.TeleportSFilter:RemovePlayer(old)
	end
	
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:RemoveAllFogEditors()
	
	if self.NightFall then
	
	self:DBD_DoNFSound("dbd/dredge/sfx/nf_deactivate.mp3")
		
		if self.NightWailSnd then self.NightWailSnd:FadeOut(1) end
	
		for k,v in pairs(ents.FindByClass("npc_drg_dbddredge*")) do
		v:ResetNightFall()

		if v.NightWailSnd then
		v.NightWailSnd:FadeOut(1)
		end
	
		end
	

	end
	
	if IsValid(self.Remnant) then self.Remnant:Remove() end
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.TeleportSound) 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.FogSound)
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