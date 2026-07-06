if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Nemesis"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/nemesis_ref.mdl"}
ENT.ModelScale = 1
ENT.CollisionBounds = Vector(10, 10, 80)
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true

ENT.PerformingMori = false

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

-- FPV Model --
ENT.UseFPVBase = true

ENT.FPVBase = nil
ENT.FPVMerge = nil
ENT.FPVWep = nil
ENT.FPVObject = nil
ENT.FPVCusView = nil
ENT.FPVAction = false

ENT.CusFOV = 75
ENT.OGFOV = 75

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
ENT.Factions = {"FACTION_DBDNEMESIS"}
ENT.Frightening = true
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
ENT.SightFOV = 300
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.Aiming = false
ENT.Attacking = false
ENT.Recovering = false
ENT.ContFindCD = 0

------------------ aim and attacking --------------
ENT.AimCD = 0
ENT.AimCDAdd = 2
ENT.AttackCD = 0
ENT.AttackCDAdd = 1
ENT.FinAttackCD = 0
ENT.ButtonCD = 0
ENT.CloseRangeCD = 0
ENT.DisplayCD = 0

ENT.AimMoveMulti = 0.8
ENT.RecoverMoveMulti = 0.5
------------ tiers and contamination charges --------------
ENT.TierCD = 0
ENT.Tier = 1
ENT.Tier1TentAnimRate = 0.75
ENT.Tier2TentAnimRate = 1
ENT.Tier3TentAnimRate = 1.5
ENT.Charges = 0
ENT.TentNonContAdd = 33
ENT.TentContAdd = 25
ENT.ZombieContAdd = 25

ENT.NonContDamage = 15
ENT.ContDamage = 30
ENT.ContMeleeAdd = 15

ENT.Tier2DamageMulti = 10 
ENT.Tier3DamageMulti = 1.5
ENT.ChargeDrainRate = 0.5
ENT.CDrainTime = 0
ENT.ChargeDrainAmount = 1

ENT.TentEnt = nil

ENT.AimCharges = 0


--------------- Zombies ------------------

ENT.ZombieSpawnCD = 0
ENT.ZombieSpawnTime = 30
ENT.MaxZombies = 10

ENT.Tier1ZombieAmount = 1
ENT.Tier2ZombieAmount = 2
ENT.Tier3ZombieAmount = 3

ENT.ZombieHealth = 100
ENT.ZombieDamage = 15
ENT.ZombieDecayCD = 60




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
ENT.StarsCD = 0


ENT.StepSoundLevel = 70
ENT.StepVolume = 1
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

ENT.RoarSet = 1
ENT.RoarSoundCD = 0
ENT.RoarSound = nil

ENT.WhipSet = 1
ENT.WhipSoundCD = 0

ENT.ContSoundCD = 0
ENT.ImpactSoundCD = 0

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 10, 40),
    distance = 80
  },
  {
    offset = Vector(7.5, 0, 0),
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
		local offset = self:DecideViewOffsetDBDCustom(view)
		if self:DBDDecideFPVFollowHead() then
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DBDDecideFPVFollowHead()
	if !IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) and !IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) and self:CurrentViewPreset() == 1 then return false end
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) and !IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return false else return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DecideViewOffsetDBDCustom(view)
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) then 
		if IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return Vector(5,-5,-6) end

		if !IsValid(IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil))) then
		return Vector(0,0,30)
	end
	else
		return view.offset or Vector(0,0,0)
	end 
end
------------------------------------------------
function ENT:DBDFPV_CusViewPos()
	if self:IsPossessed() and IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then
		local ply = self:GetPossessor()
		local base = self.FPVBase
		local cusv = self:GetNWEntity('DBDNB_CusViewEnt',nil)
		local attn = base:LookupAttachment("CamDetails")
		local att = base:GetAttachment(attn)
		cusv:SetPos(att.Pos)
	end
end
------------------------------------------------
function ENT:DBDFPV_ForcePlayerLook(dur,useview,usepos,cusang)
	if self:CurrentViewPreset() == 2 and self:IsPossessed() and IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd')) then
		local ply = self:GetPossessor()
		local base = self.FPVBase
		local attn = base:LookupAttachment("CamDetails")
		local att = base:GetAttachment(attn)
		local ang = att.Ang

		if usepos then
		self.FPVCusView = ents.Create("prop_dynamic")
		local cusv = self.FPVCusView
		self:DeleteOnRemove(cusv)
		cusv:SetModel("models/hunter/blocks/cube025x025x025.mdl")
		cusv:SetPos(self:GetPos() + self:GetForward()*150)
		cusv:SetAngles(self:GetAngles())
		cusv:SetSolid(0)
		cusv:SetOwner(self) 
		cusv:SetModelScale(0,0)
		self:SetNWEntity('DBDNB_CusViewEnt',cusv)
		end

		if useview then
		ply:SetNWAngle('DBDNB_TargetView',ang)
		else
		ply:SetNWAngle('DBDNB_TargetView',ang + cusang)
		end

		timer.Simple(dur - 0.025,function()
		if IsValid(ply) then if IsValid(self) then ply:SetNWAngle('DBDNB_TargetView',self:GetAngles()) else ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetEyeAngles(Angle(ply:EyeAngles(),0,0)) end end
		end)

		timer.Simple(dur,function()
		if IsValid(ply) then ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) end
		if IsValid(self) then self:SetNWEntity('DBDNB_CusViewEnt',nil) self:SetNW2Bool('DBDNB_ForceEyePos',true) if IsValid(self.FPVCusView) then self.FPVCusView:Remove() end end
		end)
	end
end
function ENT:PlayFPVGesture(ACT)
	if IsValid(self.FPVBase) then
		self.FPVBase:ForceAnimation(ACT)
	end
end
function ENT:PlayFPVWepGesture(ACT)
	if IsValid(self.FPVWep) then
		self.FPVWep:ForceAnimation(ACT)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RemoveFPVGesture(ACT)
	if IsValid(self.FPVBase) then
		self.FPVBase:RemoveGesture(ACT)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetupFPVBase()
	--- FPV Model ---
	if self.UseFPVBase == true then
	self.FPVBase = ents.Create("prop_dbdfpv")
	self:DeleteOnRemove(self.FPVBase)
	self.FPVBase:SetModel("models/dbd/fpvmdls/nemesis_fpv.mdl")
	self.FPVBase:SetParent(self)
	self.FPVBase:SetAngles(self:GetAngles())

	self.FPVBase:SetPos(self:GetPos())
	self.FPVBase:SetNW2Bool('DBDNB_FPVBase',true)
	self:SetNW2Entity('DBDNB_FPVBase_Fnd',self.FPVBase) 

	--- FPV Merge ---
	self.FPVMerge = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVMerge)
	self:DeleteOnRemove(self.FPVMerge)
	self.FPVMerge:SetParent(self.FPVBase)
	self.FPVMerge:AddEffects( EF_BONEMERGE )
	self.FPVMerge:SetAngles(self.FPVBase:GetAngles())
	self.FPVMerge:SetPos(self.FPVBase:GetPos())

	--- FPV Wep ---
	self.FPVWep = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVMerge)
	self:DeleteOnRemove(self.FPVMerge)
	self.FPVWep:SetParent(self.FPVBase)
	self.FPVWep:AddEffects( EF_BONEMERGE )
	self.FPVWep:SetAngles(self.FPVBase:GetAngles())
	self.FPVWep:SetPos(self.FPVBase:GetPos())

	self.FPVWep:SetModel("models/dbd/fpvmdls/nemesis_fpvtentacle.mdl")

	
	end
end
------------------------------------------------
function ENT:GetPossessorPos(tr) 
	local pcam = self:GetNWEntity('DBDKiller_ViewCam',nil)
	local viewent = self:GetNW2Entity('DBDOffice_ViewEnt',nil)
	local cusview = self:GetNWEntity('DBDNB_CusViewEnt',nil)

	if IsValid(pcam) then ----- if the killers Viewcam is active then use the viewcam
	return pcam:GetPos(),pcam:GetAngles()
	end

	if IsValid(cusview) then ----- if the killers FPV Force Cam is active then use the viewcam
	return cusview:GetPos(),cusview:GetAngles()
	end

	if !IsValid(pcam) and !IsValid(cusview) then ------- if not then do regular view
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
end

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self:SetupFPVBase()
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1
	
	self.ZombieSpawnCD = CurTime() + self.ZombieSpawnTime 
	self.AimCD = CurTime() + 0.5
	self:SetNWInt('DBDNemesis_CurTier',1)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	
	self.TentEnt = ents.Create("prop_dynamic")
	self.TentEnt:SetModel("models/dbd/wepmodels/nemesis_tentacle.mdl")
	self.TentEnt:SetParent(self)
	self.TentEnt:AddEffects(EF_BONEMERGE)
	self.TentEnt:SetPos(self:GetPos())
	self.TentEnt:SetNoDraw(true)
	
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_nemesis_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_nemesis_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_nemesis_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_nemesis_speed", 1 )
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

	if Creator:GetInfoNum( "dbd_killer_hasfpv", 1 ) == 0 then self:SetNW2Entity('DBDNB_FPVBase_Fnd',nil)
	if IsValid(self.FPVBase) then self.FPVBase:Remove() end
	end

	self.CusFOV = Creator:GetInfoNum( "dbd_killer_fov", 1 )

	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetModel(self:GetModel())

	timer.Simple(0.5,function() if IsValid(self) and IsValid(self.FPVMerge) then
    for k, v in pairs(self:GetBodyGroups()) do
        self.FPVMerge:SetBodygroup(v.id, self:GetBodygroup(v.id))
    end	
	end end)
	end
	
	self.AimCDAdd = Creator:GetInfoNum( "dbd_nemesis_aimcd", 1 )
	self.AimMoveMulti = Creator:GetInfoNum( "dbd_nemesis_aimmovemulti", 1 )
	self.RecoverMoveMulti = Creator:GetInfoNum( "dbd_nemesis_recovermovemulti", 1 )

	self.Tier1TentAnimRate = Creator:GetInfoNum( "dbd_nemesis_tentaclerate1", 1 )
	self.Tier2TentAnimRate = Creator:GetInfoNum( "dbd_nemesis_tentaclerate2", 1 )
	self.Tier3TentAnimRate = Creator:GetInfoNum( "dbd_nemesis_tentaclerate3", 1 )

	self.TentNonContAdd = Creator:GetInfoNum( "dbd_nemesis_tentnoncontadd", 1 )
	self.TentContAdd = Creator:GetInfoNum( "dbd_nemesis_tentcontadd", 1 )
	self.ZombieContAdd = Creator:GetInfoNum( "dbd_nemesis_zombiecontadd", 1 )

	self.NonContDamage = Creator:GetInfoNum( "dbd_nemesis_tentnoncontdmg", 1 )
	self.ContDamage = Creator:GetInfoNum( "dbd_nemesis_tentcontdmg", 1 )
	self.ContMeleeAdd = Creator:GetInfoNum( "dbd_nemesis_meleecontadd", 1 )

	self.Tier2DamageMulti = Creator:GetInfoNum( "dbd_nemesis_tenttier2multi", 1 ) 
	self.Tier3DamageMulti = Creator:GetInfoNum( "dbd_nemesis_tenttier3multi", 1 )
	self.ChargeDrainRate = Creator:GetInfoNum( "dbd_nemesis_tier3chargedrainrate", 1 )

	self.ZombieSpawnTime = Creator:GetInfoNum( "dbd_nemesis_zombiespawncd", 1 )
	self.MaxZombies = Creator:GetInfoNum( "dbd_nemesis_maxzombies", 1 )
	self.ZombieSpawnCD = CurTime() + self.ZombieSpawnTime
	self.Tier1ZombieAmount = Creator:GetInfoNum( "dbd_nemesis_tier1zombies", 1 )
	self.Tier2ZombieAmount = Creator:GetInfoNum( "dbd_nemesis_tier2zombies", 1 )
	self.Tier3ZombieAmount = Creator:GetInfoNum( "dbd_nemesis_tier3zombies", 1 )
 
	self.ZombieHealth = Creator:GetInfoNum( "dbd_nemesis_zombiehealth", 1 )
	self.ZombieDamage = Creator:GetInfoNum( "dbd_nemesis_zombiedamage", 1 )
	self.ZombieDecayCD = Creator:GetInfoNum( "dbd_nemesis_zombiedecaytime", 1 )
	
	if Creator:GetInfoNum( "dbd_nemesis_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_nemesis_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(80)
		
		self.StepSound:PlayEx(self.StepVolume,90)
		
		
		local heavystep = CreateSound(self,"dbd/shared/add_heavy_"..math.random(1,9)..".mp3",filter)
		heavystep:SetSoundLevel(85)
		heavystep:PlayEx(1,90)
    end
	
	if event == "DBD.Recover" then
	self:DoTentacleRecoverSound()
	end
	
	if event == "DBD.Roar" then
	self:DoRoarSound()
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
		self:DBDFPV_ForcePlayerLook(3,true,true)
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self.DisplayCD = CurTime() + 3
		self:FaceInstant(lock)
		self:ResetTentacleAttack()
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:Custom_PlaySequence("SearchAttack")
		self:DBDFPV_ForcePlayerLook(2,true,false)
		lock:SearchFound(self)
		timer.Simple(0.55,function() if IsValid(self) and CurTime() > self.StarsCD then
		self:EmitSound("dbdnem_stars"..math.random(1,3),85,100)
		end end)
		else
		self:Custom_PlaySequence("Search")
		self:DBDFPV_ForcePlayerLook(2,true,false)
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
	self.BreathSound = CreateSound( self, "dbd/nemesis/breathin"..math.random(1,10)..".mp3" )
	self.BreathSound:SetSoundLevel(90)	
	self.BreathSound:PlayEx(0.33,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/nemesis/breathout"..math.random(1,10)..".mp3" )
	self.BreathSound:SetSoundLevel(90)	
	self.BreathSound:PlayEx(0.33,100)
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	
	end
	end
end

function ENT:StopBreath(dur)
	self.BreathCD = CurTime() + dur
	self.BreathSet = 1
	self:Custom_StopSound(self.BreathSound)
end
------------------------------------------------    
function ENT:DoAttackSound()
	if self.AttackSet == 1 and CurTime() > self.AttackSoundCD then
	self:StopBreath(math.random(1,2))
	
	self.AttackSoundCD = CurTime() + 1.5
	self.AttackSet = 2
	self.AttackSound = CreateSound( self, "dbd/nemesis/attack"..math.random(1,3)..".mp3" )
	self.AttackSound:SetSoundLevel(90)	
	self.AttackSound:PlayEx(0.45,100)
	end
	
	if self.AttackSet == 2 and CurTime() > self.AttackSoundCD then
	self:StopBreath(math.random(1,2))
	
	self.AttackSoundCD = CurTime() + 1.5
	self.AttackSet = 3
	self.AttackSound = CreateSound( self, "dbd/nemesis/attack"..math.random(4,6)..".mp3" )
	self.AttackSound:SetSoundLevel(90)	
	self.AttackSound:PlayEx(0.45,100)
	end
	
	if self.AttackSet == 3 and CurTime() > self.AttackSoundCD then
	self:StopBreath(math.random(1,2))
	
	self.AttackSoundCD = CurTime() + 1.5
	self.AttackSet = 1
	self.AttackSound = CreateSound( self, "dbd/nemesis/attack"..math.random(7,9)..".mp3" )
	self.AttackSound:SetSoundLevel(90)	
	self.AttackSound:PlayEx(0.45,100)
	end
end
------------------------------------------------    
function ENT:DoRoarSound()
	if self.RoarSet == 1 and CurTime() > self.RoarSoundCD then
	self:StopBreath(math.random(1,2))
	
	self.RoarSoundCD = CurTime() + 1.5
	self.RoarSet = 2
	self.RoarSound = CreateSound( self, "dbd/nemesis/roar"..math.random(1,2)..".mp3" )
	self.RoarSound:SetSoundLevel(90)	
	self.RoarSound:PlayEx(0.5,math.random(95,105))
	end
	
	if self.RoarSet == 2 and CurTime() > self.RoarSoundCD then
	self:StopBreath(math.random(1,2))
	
	self.RoarSoundCD = CurTime() + 1.5
	self.RoarSet = 1
	self.RoarSound = CreateSound( self, "dbd/nemesis/roar"..math.random(3,4)..".mp3" )
	self.RoarSound:SetSoundLevel(90)	
	self.RoarSound:PlayEx(0.5,math.random(95,105))
	end
end
------------------------------------------------    
function ENT:DoTentacleArmSound()
		local filter = RecipientFilter()
		filter:AddAllPlayers()	
		local armsound = CreateSound(self,"dbd/nemesis/whiparm"..math.random(1,4)..".mp3",filter)
		armsound:SetSoundLevel(90)
		armsound:PlayEx(self.StepVolume*0.65,math.random(95,105))
end
------------------------------------------------    
function ENT:DoTentacleCancelSound()
		local filter = RecipientFilter()
		filter:AddAllPlayers()	
		local cancelsound = CreateSound(self,"dbd/nemesis/whipcancel"..math.random(1,5)..".mp3",filter)
		cancelsound:SetSoundLevel(90)
		cancelsound:PlayEx(0.5,math.random(95,105))
end
------------------------------------------------    
function ENT:DoTentacleWhipSound()
	if self.WhipSet == 1 and CurTime() > self.WhipSoundCD then
		local filter = RecipientFilter()
		filter:AddAllPlayers()	
		local whipsound = CreateSound(self,"dbd/nemesis/whip"..math.random(1,3)..".mp3",filter)
		whipsound:SetSoundLevel(90)
		whipsound:PlayEx(0.5,math.random(95,105))
		self.WhipSet = 2
		self.WhipSoundCD = CurTime() + 1
	end
	
	if self.WhipSet == 2 and CurTime() > self.WhipSoundCD then
		local filter = RecipientFilter()
		filter:AddAllPlayers()	
		local whipsound = CreateSound(self,"dbd/nemesis/whip"..math.random(4,5)..".mp3",filter)
		whipsound:SetSoundLevel(90)
		whipsound:PlayEx(0.5,math.random(95,105))
		self.WhipSet = 1
		self.WhipSoundCD = CurTime() + 1
	end
end
------------------------------------------------    
function ENT:DoContaminateSound()
	if CurTime() > self.ContSoundCD then
	self.ContSoundCD = CurTime() + 1
	self:EmitSound("dbdnem_contaminate")
	end 
end
------------------------------------------------    
function ENT:DoTentacleRecoverSound()
		local filter = RecipientFilter()
		filter:AddAllPlayers()	
		local recoversound = CreateSound(self,"dbd/nemesis/whiprecover"..math.random(1,3)..".mp3",filter)
		recoversound:SetSoundLevel(90)
		recoversound:PlayEx(0.65,math.random(95,105))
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
	self:DrainAimCharges()
	self:DBDFPV_HandlePlayerFOV()
end
------------------------------------------------   
function ENT:DBDFPV_HandlePlayerFOV()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
		if self:CurrentViewPreset() == 2 and !self.PerformingMori then
			ply:SetFOV(self.CusFOV)
		else
			ply:SetFOV(0)
		end
	end
end
------------------------------------------------ 
function ENT:DrainAimCharges()
	if self.Aiming == true and !self:IsPossessed() then
	
		if !self:HasEnemy() then
		self.AimCharges = math.max(0,self.AimCharges - 3)
		else
		local trace = util.QuickTrace(self:GetPos() + self:GetUp()*65, self:GetAimVector()*500,self)
	
		if trace.HitWorld then	
		self.AimCharges = math.max(0,self.AimCharges - 1.5)
		end
		
		end
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	if self:CurrentViewPreset() == 2 then
	self:SetNWBool('DBDNB_InFirstPerson',true)
	else
	self:SetNWBool('DBDNB_InFirstPerson',false)
	end

	-------------- Status ----------------
	self:SetNWInt('DBDNemesis_Charges',self.Charges)
	self:SetNWBool('DBDNemesis_Aiming',self.Aiming)
	self:SetNWBool('DBDNemesis_Attacking',self.Attacking)
	self:SetNWBool('DBDNemesis_Recovering',self.Recovering)
	self:SetNWInt('DBDNem_DispCD',self.DisplayCD)
	self:SetNWInt('DBDNem_MaxZombies',self.MaxZombies)
	--------- Cooldowns -----------
	if CurTime() < self.AimCD then
	local cd = math.Round(self.AimCD-CurTime(),0)
	self:SetNWInt('DBDNemesis_AimCD',cd)
	else
	self:SetNWInt('DBDNemesis_AimCD',0)
	end
	
	if CurTime() < self.ZombieSpawnCD then
	local cd = math.Round(self.ZombieSpawnCD-CurTime(),0)
	self:SetNWInt('DBDNemesis_ZombieSpawnCD',cd)
	else
	self:SetNWInt('DBDNemesis_ZombieSpawnCD',0)
	end
	

	-------------- Door Button Pop up ---------
	
	if self:IsPossessed() and !self.Aiming then
		local ply = self:GetPossessor()
		local door = self:GetNWEntity('DBDNB_DoorEntity',nil)
		
		if IsValid(door) then
			if  door:GetClass() != "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and self.IsKicking == false then
				if self:IsDoorLocked(door) == false then
				self.DoorCheckCD = CurTime() + 1.5
				
				if !self:DoorIsOpen(door) then
					
				door:Fire("Use",self,0,self,self)
				else
				door:Fire("Close",self,0,self,self)
				end
				
				
				else
				self.OpenCD = CurTime() + 3
				self.DoorCheckCD = CurTime() + 1.5
				self:KickOpenDoor(door)
				end
			end
			
			if door:GetClass() == "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.LockerCD and !self:IsMeleeBusy() then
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
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:PrepareTentAttack()
	self:DoTentacleAttack()
	self:DoTentacleDamage()
	self:AIAttackZombie()
	self:SpawnZombies()
	self:PossessorPower()
	self:DrainTier3()
	self:FindContaminatedEnemies()
	self:CancelAimNoCharges()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()	
	
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	end 
end
------------------------------------------------ 
function ENT:CancelAimNoCharges()
	if self.Aiming == true and self.AimCharges == 0 then
	self.MeleeCD = CurTime() + 1
	self:DoTentacleCancelSound()
	self:ResetTentacleAttack()
	end
end
------------------------------------------------ 
function ENT:IsViableEntity(ent)
	if ent:IsPlayer() || ent:IsNextBot() || ent:IsNPC() then
	return true
	end
end
------------------------------------------------ 
function ENT:HasContEffect(ent)
	if ent:GetNWBool('DBDNem_Vaccured',false) == true || ent:GetNWBool('DBDNem_ZomRevealed',false) == true || ent:GetNWBool('DBDNem_CrateRevealed',false) == true then
	return true
	end
end
------------------------------------------------   
function ENT:FindContaminatedEnemies() 
	if CurTime() > self.ContFindCD and !self:HasEnemy() then
		for k,v in pairs(ents.GetAll()) do
	
		if self:IsViableEntity(v) and self:HasContEffect(v) then
		self.ContFindCD = CurTime() + 5
		self:SpotEntity(v)
		end
		end
	end
end
------------------------------------------------   
function ENT:DrainTier3() 
	if self.Tier == 3 then
	
	if CurTime() > self.CDrainTime then
	self.CDrainTime = CurTime() + self.ChargeDrainRate
	self.Charges = math.max(0,self.Charges - self.ChargeDrainAmount)
	end
	
	if self.Charges == 0 then
	self.TierCD = CurTime() + 1
	self.Charges = 0
	self.Tier = 2
	self:SetNWInt('DBDNemesis_CurTier',2)
	self:EmitSound("dbdnem_tier2")
	end
	
	
	end
end
------------------------------------------------   
function ENT:PossessorPower() 
	if self:IsPossessed() and self.HasPower == true then
	
	local ply = self:GetPossessor()
	
	------------ start aim ---------------
	if CurTime() > self.AimCD and !self:IsMeleeBusy() and self.Aiming == false and self.Recovering == false and ply:KeyDown(IN_ATTACK2) then
	self.ButtonCD = CurTime() + 0.5
	self:StartTentAttack()
	self.AttackCD = CurTime() + 0.65
	end
	
	---------------- reset on button release --------------
	if self.Aiming == true and self.Attacking == false and CurTime() > self.ButtonCD and CurTime() > self.AttackCD and !ply:KeyDown(IN_ATTACK2) then
	self.MeleeCD = CurTime() + 1
	self:DoTentacleCancelSound()
	self:ResetTentacleAttack()
	end
	
	----------------------------- do attack ---------------------
	if self.Aiming == true and self.Attacking == false and CurTime() > self.AttackCD and ply:KeyDown(IN_ATTACK) then
	self:TentAttack()
	end
	
	
	----------------- zombies -------------------
	
	local tbl = ents.FindByClass("npc_drg_dbdzombie") 
	if ply:KeyDown(IN_RELOAD) and CurTime() > self.ZombieSpawnCD and table.Count(tbl) < self.MaxZombies then --------- make sure he doesnt spawn any more if there is already the max amount
	self.ZombieSpawnCD = CurTime() + self.ZombieSpawnTime
	------------ run loop to spawn the zombies -------------------
	for count = 1, self:GetZombieAmount(), 1 do
	local nav = navmesh.GetNearestNavArea( self:DrG_RandomPos(1000,2000), true,10000,false,false,TEAM_ANY)
	if nav:IsValid() then
	self:CreateZombie(nav:GetRandomPoint())
	end
	end
 
	end
	
	end
end
------------------------------------------------   
function ENT:GetZombieAmount()
	if self.Tier == 1 then return self.Tier1ZombieAmount end
	if self.Tier == 2 then return self.Tier2ZombieAmount end
	if self.Tier == 3 then return self.Tier3ZombieAmount end
end
------------------------------------------------   
function ENT:SpawnZombies()
	local tbl = ents.FindByClass("npc_drg_dbdzombie") 
	if !self:IsPossessed() and CurTime() > self.ZombieSpawnCD and table.Count(tbl) < self.MaxZombies then --------- make sure he doesnt spawn any more if there is already 30
	self.ZombieSpawnCD = CurTime() + self.ZombieSpawnTime
	------------ run loop to spawn the zombies -------------------
	for count = 1, self:GetZombieAmount(), 1 do
	local nav = navmesh.GetNearestNavArea( self:DrG_RandomPos(1000,2000), true,10000,false,false,TEAM_ANY)
	if nav:IsValid() then
	self:CreateZombie(nav:GetRandomPoint())
	end
	end

	end
end
------------------------------------------------   
function ENT:CreateZombie(pos)
	local zombie = ents.Create("npc_drg_dbdzombie")
	 
	zombie:SetOwner(self) 
	zombie:SetPos(pos)
	zombie:Spawn() 
	zombie:SetNWEntity('DBDZomb_Owner',self)
	zombie.DecayCD = CurTime() + self.ZombieDecayCD
	zombie:SetHealth(self.ZombieHealth)
	zombie:SetMaxHealth(self.ZombieHealth)
	zombie.AttackDamage = self.ZombieDamage
	


end
------------------------------------------------   
function ENT:AIAttackZombie() 

	if !self:HasEnemy() and !self:IsPossessed() and self.CanMelee == true then
	
	for k,v in pairs(ents.FindByClass("npc_drg_dbdzombie")) do 

	if self:GetPos():Distance(v:GetPos()) < 60 then
	if !self:IsMeleeBusy() then
	self:StartMeleeAttack()
	else
	self:FaceInstant(v)
	end
	end
	end
	
	


	end

end
function ENT:IsInRangeNem(Enemy)
	if self:GetPos():Distance(Enemy:GetPos()) > self.MeleeDist*1.5 and self:GetPos():Distance(Enemy:GetPos()) < 350 then return true end

	if CurTime() > self.CloseRangeCD and self:GetPos():Distance(Enemy:GetPos()) < 350 then return true end
end
------------------------------------------------   
function ENT:PrepareTentAttack() 

	if self.HasPower == true and !self:IsPossessed() and !self:IsMeleeBusy() and self:HasEnemy() and CurTime() > self.AimCD and self.Aiming == false and self.Recovering == false then
	local Enemy = self:GetEnemy()

		if self:IsInRangeNem(Enemy) then
	
		local trace = util.QuickTrace(self:GetPos() + self:GetUp()*65, self:GetAimVector()*500,self)
	
		if !trace.HitWorld then	
		
		self:StartTentAttack()
	
		end
	end
	end
end
------------------------------------------------   
function ENT:StartTentAttack()
	self.AimCharges = 100
	self.OpenCD = CurTime() + 1
	self.DisplayCD = CurTime() + 0.1
	self.AttackCD = CurTime() + self.AttackCDAdd
	self.Aiming = true
	self.CanMelee = false
	self:DoTentacleArmSound()
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.RunAnimRate = 1*self.AimMoveMulti
	self.RunAnimation = ACT_WALK_AIM
	self.RunSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self.WalkAnimRate = 1*self.AimMoveMulti
	self.WalkAnimation = ACT_WALK_AIM
	self.WalkSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self.TentEnt:SetNoDraw(false)
	self.TentEnt:ResetSequenceInfo()
	self.TentEnt:SetSequence(3)

end
------------------------------------------------   
function ENT:GetTentAttackRate()
	if self.Tier == 1 then return self.Tier1TentAnimRate end
	if self.Tier == 2 then return self.Tier2TentAnimRate end
	if self.Tier == 3 then return self.Tier3TentAnimRate end
end
------------------------------------------------   
function ENT:DoTentacleAttack()
	if !self:IsPossessed() and self:HasEnemy() and self.Aiming == true and self.Attacking == false and CurTime() > self.AttackCD then
	local Enemy = self:GetEnemy()
		local trace = util.QuickTrace(self:GetPos() + self:GetUp()*65, self:GetAimVector()*500,self)
	
		if !trace.HitWorld and self:GetPos():Distance(Enemy:GetPos()) < 500 then		
			self:TentAttack()
		end	
	end
end
------------------------------------------------ 
function ENT:TentAttack()
	local seq = self:LookupSequence("PowerSwing")
	local dur = self:SequenceDuration(seq)/self:GetTentAttackRate()
	self.StunCD = CurTime() + 1
	self.AttackCD = CurTime() + dur
	self.FinAttackCD = CurTime() + dur*0.11
	self.MeleeCD = CurTime() + math.Round(dur,1)
	self.OpenCD = CurTime() + math.Round(dur,1)
	self.DisplayCD = CurTime() + math.Round(dur,1) + 0.1
	self.Attacking = true
	self.RunAnimRate = 1*self.RecoverMoveMulti
	self.RunSpeed = self.DefaultRunSpeed*self.RecoverMoveMulti
	self.WalkAnimRate = 1*self.RecoverMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.RecoverMoveMulti
	self:SetPoseParameter("aim_yaw",0) 
	self:PlaySequence(seq,self:GetTentAttackRate())
	self:PlayWhipAnim(self.TentEnt)
	self:DoAttackSound()
	self:DoTentacleWhipSound()
	timer.Simple(0.1,function() if IsValid(self) then self:DBDFPV_ForcePlayerLook(dur*0.1,true,false) end end)
	self:PlayFPVGesture(ACT_MELEE_ATTACK_SWING_GESTURE)
	self:PlayFPVWepGesture(ACT_MELEE_ATTACK_SWING_GESTURE)


	------------------ timer -------------------------
	timer.Simple(dur - 0.25,function() if IsValid(self) then
	self:ResetTentacleAttack()
	self:RemoveFPVGesture(ACT_MELEE_ATTACK_SWING_GESTURE)
	end end)	
	
	---------- cooldown -------------------
	dur = dur + self.AimCDAdd
	self.AttackCD = CurTime() + math.Round(dur,1)
	self.AimCD = CurTime() + math.Round(dur,1)
end
------------------------------------------------   
function ENT:DoTentacleDamage()
	if self.Attacking == true and CurTime() > self.FinAttackCD then
	self.Attacking = false
	self.FinAttackCD = CurTime() + 1
	ParticleEffectAttach("dbdnem_fire1",4,self,3)
	for k,v in pairs(ents.FindInCone( self:GetPos() + self:GetForward()*-33, self:GetAimVector(), 415, math.cos( math.rad( 40 )))) do
	if self:Disposition(v) == D_HT and v:VisibleVec(self:GetPos() + self:GetUp()*70) then
	self:TentacleEffects(v)
	v:DBDContaminate()
	self:DoImpactSound()
	
	end
	end
	end
end
------------------------------------------------   
function ENT:GetTentDamage()
	if self.Tier == 1 then return self.NonContDamage end
	if self.Tier == 2 then return self.NonContDamage*self.Tier2DamageMulti end
	if self.Tier == 3 then return self.NonContDamage*self.Tier3DamageMulti end
end
------------------------------------------------   
function ENT:GetContTentDamage()
	if self.Tier == 1 then return self.ContDamage end
	if self.Tier == 2 then return self.ContDamage*self.Tier2DamageMulti end
	if self.Tier == 3 then return self.ContDamage*self.Tier3DamageMulti end
end
------------------------------------------------   
function ENT:TentacleEffects(ent)
	if ent:GetNWBool('DBDNem_Contaminated',false) == false then
	self.Charges = math.min(100,self.Charges + self.TentNonContAdd)
	self:CheckTierUp(self.Charges,self.TentNonContAdd)
	self:DoContaminateSound()
	local dmg = DamageInfo()
	dmg:SetDamage(self:GetTentDamage())
	dmg:SetAttacker(self)
	dmg:SetInflictor(self)
	dmg:SetDamageType(DMG_SLASH)
	ent:TakeDamageInfo(dmg)
	else
	self.Charges = math.min(100,self.Charges + self.TentContAdd)
	self:CheckTierUp(self.Charges,self.TentContAdd)

	local dmg2 = DamageInfo()
	dmg2:SetDamage(self:GetContTentDamage())
	dmg2:SetAttacker(self)
	dmg2:SetInflictor(self)
	dmg2:SetDamageType(DMG_SLASH)
	ent:TakeDamageInfo(dmg2)
	end
end
------------------------------------------------   
function ENT:CheckTierUp(charges,add)
	if charges >= 100 and self.Tier != 3 then
	self:EnterTierTwo()
	self:EnterTierThree()
	end
end
------------------------------------------------   
function ENT:EnterTierTwo()
	if CurTime() > self.TierCD and self.Tier == 1 then
	self.TierCD = CurTime() + 1
	self.Charges = 0
	self.Tier = 2
	self:SetBodygroup(3,0)
	self:SetNWInt('DBDNemesis_CurTier',2)
	self:EmitSound("dbdnem_tier2")

	if IsValid(self.FPVMerge) then self.FPVMerge:SetBodygroup(3,0) end
	end
end
------------------------------------------------   
function ENT:EnterTierThree()
	if CurTime() > self.TierCD and self.Tier == 2 then
	self.TierCD = CurTime() + 1
	self.Charges = 100
	self.Tier = 3
	self:SetBodygroup(3,1)
	self:SetNWInt('DBDNemesis_CurTier',3)
	self:EmitSound("dbdnem_tier3")

	if IsValid(self.FPVMerge) then self.FPVMerge:SetBodygroup(3,1) end
	end
end
------------------------------------------------   
function ENT:PlayWhipAnim(tent)
	local seq = tent:LookupSequence("PowerAttackIn")
	local dur = self:SequenceDuration(seq)/self:GetTentAttackRate()
	
	tent:ResetSequenceInfo()
	tent:SetPlaybackRate(self:GetTentAttackRate())
	tent:SetSequence(5)

	if IsValid(self.FPVWep) then
	local seq = self.FPVWep:LookupSequence("PowerAttackIn")
	local dur = self:SequenceDuration(seq)/self:GetTentAttackRate()
	
	self.FPVWep:ResetSequenceInfo()
	self.FPVWep:SetPlaybackRate(self:GetTentAttackRate())
	self.FPVWep:SetSequence(5)


	end
end
------------------------------------------------   
function ENT:ResetTentacleAttack()

	self.Attacking = false
	self.Aiming = false
	self.CanMelee = true
	self.IdleAnimation = ACT_IDLE
	self.RunAnimRate = 1
	self.RunAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	
	self.WalkAnimRate = 1
	self.WalkAnimation = ACT_RUN
	self.WalkSpeed = self.DefaultRunSpeed
	
	if IsValid(self.TentEnt) then
	self.TentEnt:SetNoDraw(true)
	end


end
------------------------------------------------   
function ENT:MeleeFaceEnemy() 
	self:ReactInCoroutine(function(self)
	if self:HasEnemy() then
	if self.IsMeleeAttacking == true || self.Aiming == true || self.Attacking == true then
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	self:FaceInstant(self:GetEnemy())
	end end end
	end)
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() and self.CanMelee == true then
	
	local ply = self:GetPossessor()

      if !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
    [85] = { sounds = "dirt",     volume = 1 },
    [68] = { sounds = "dirt",     volume = 1 },
    [67] = { sounds = "Concrete", volume = 1 },
    [84] = { sounds = "Concrete", volume = 1 },
    [77] = { sounds = "Metal",    volume = 1 },
    [87] = { sounds = "Wood",     volume = 1 },
    [89] = { sounds = "Glass",    volume = 1 },
    [75] = { sounds = "Snow",     volume = 1 }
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
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true || self:IsClimbing() || self.IsKicking == true then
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
	if !self.CanKickDoors then return end
    self:KickOpenDoor(v)
	end
	
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:KickOpenDoor(v)  
	local drprp = ents.Create("prop_physics")
	local cb = v:GetCollisionBounds()*0.5
	self.MeleeCD = CurTime() + 3
	self.AimCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self:DBDFPV_ForcePlayerLook(3,true,true)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	self.IsKicking = false 
				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()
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
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/nemesis/swing_"..math.random(1,5)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:DoPropDamage()
	self:DoAttackSound()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.CanMelee == true and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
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
	self:EmitSound("dbd/nemesis/arm"..math.random(1,2)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.1
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/nemesis/swing_"..math.random(1,5)..".mp3",80,100)
	self:DoPropDamage()
	self:DoAttackSound()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
end
------------------------------------------------
function ENT:DoMeleeTimer(dur)
	self.DisplayCD = CurTime() + dur
	self:DoAttackSound()
	timer.Simple(dur,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.RunAnimation = ACT_RUN
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimRate = 1
	self.WalkAnimation = ACT_RUN
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK2)
	self.IsWiping = false
	end end) 
end
------------------------------------------------   
function ENT:DoMeleeDamage()
	if self.IsMeleeAttacking == true and CurTime() > self.MeleeDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	if self:Disposition(v) == D_HT || v:GetClass() == "npc_drg_dbdzombie" then
	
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
	self.WipeGest = ACT_GESTURE_RANGE_ATTACK1_LOW

	else
	self.WipeTime = 2.55
	self.WipeGest = ACT_MELEE_ATTACK2
		if self.Tier == 3 then 
			self.WipeTime = 1.5
			self.WipeGest = ACT_GESTURE_MELEE_ATTACK2
		end
	end
	
	local cds = self.WipeTime + 0.15

	------------- Zombie Gambit -----------------------
	if v:GetClass() == "npc_drg_dbdzombie" then
		self.MeleeCD = CurTime() + 3.1
		self.MeleeDamageCD = CurTime() + 1
		self.IsWiping = true
		self.Charges = math.min(100,self.Charges + self.ZombieContAdd)
		self:CheckTierUp(self.Charges,self.ZombieContAdd)
	
		local dmgz = DamageInfo()
	
		dmgz:SetDamage(v:Health())
		dmgz:SetAttacker(self)
		dmgz:SetDamageType(DMG_SLASH)
		dmgz:SetInflictor(self)
		v:TakeDamageInfo(dmgz)	
	end

	self:DoPropDamage()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.TrapPlaceCD = CurTime() + cds
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
	
	self:ResetBloodLust()
	self:EmitSound("dbd/nemesis/swing_"..math.random(1,5)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self:PlayFPVGesture(self.WipeGest)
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

	if v:GetNWBool('DBDNem_Contaminated') == true then
		local dmgadd = DamageInfo()
	
		dmgadd:SetDamage(self.ContMeleeAdd)
		dmgadd:SetAttacker(self)
		dmgadd:SetDamageType(DMG_SLASH)
		dmgadd:SetInflictor(self)
		v:TakeDamageInfo(dmgadd)
		
		end
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
		self.ImpactSoundCD = CurTime() + 1
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		local impsound = CreateSound(self,"dbd/nemesis/impact"..math.random(1,2)..".mp3",filter)
		impsound:SetSoundLevel(85)
		impsound:PlayEx(0.65,math.random(95,105))
		self:EmitSound("dbd/nemesis/blunt_impact_"..math.random(1,6)..".mp3",80,100)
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
function ENT:OnNewEnemy(new)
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
	self.AttackCD = CurTime() + math.max(2,self.AimCDAdd*0.75) 
	self.AimCD = CurTime() + math.max(2,self.AimCDAdd*0.75)
	self:ResetTentacleAttack()
	self.StunCD = CurTime() + 6
	self.DisplayCD = CurTime() + 3
	self.StarsCD = CurTime() + 3
	self:Custom_PlaySequence("Stun",1)
	self:DBDFPV_ForcePlayerLook(2,true,true)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK2)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:StopBreath(1.5)
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/nemesis/stun"..math.random(1,4)..".mp3" )
	self.StunSound:SetSoundLevel(85)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/nemesis/stun"..math.random(5,8)..".mp3" )
	self.StunSound:SetSoundLevel(85)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed

	if IsValid(self.FPVBase) then
	self:CycleViewPresets()
	end
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
	old:SetFOV(0)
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