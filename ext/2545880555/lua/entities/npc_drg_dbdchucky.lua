if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Good Guy"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/chucky_skin1_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 25)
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

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDGOODGUY"}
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

ENT.Tiptoe = false
ENT.Charging = false
ENT.Dashing = false
ENT.Pouncing = false
ENT.FSGlow = true

ENT.Footfall = true
ENT.FootfallCD = 0
ENT.FFallMin = 1
ENT.FFallMax = 3

ENT.TToeDur = 0
ENT.TToeTime = 20

ENT.Charges = 0
ENT.MaxCharges = 100
ENT.ChargeRate = 1.5
ENT.DashTime = 1.5
ENT.DashDur = 0
ENT.PowerCDAdd = 9
ENT.PounceCD = 0
ENT.PounceLandCD = 0
ENT.PounceDamageCD = 0
ENT.PMoveCD = 0
ENT.LeapForceAdd = 100

ENT.PowerCD = 0
ENT.AIPowerCD = 0
ENT.ButtonCD = 0

ENT.DashDamage = 60
ENT.DashSpeedMulti = 2
ENT.SneakMoveMulti = 0.9



-- FootFall --

ENT.FootDir = "RIGHT"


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

ENT.Chased = false --- For use with his hunt dialogue
ENT.ChaseCharges = 0 --- For use with his hunt dialogue

ENT.StepSoundLevel = 80
ENT.StepVolume = 1
ENT.StepSound = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.TipToeBreathSet = 1
ENT.TipToeBreathCD = 0
ENT.TipToeBreathSoundLevel = 40
ENT.TipToeBreathSound = nil

ENT.PToeEnterCD = 0
ENT.PToeEnterSound = nil

ENT.PToeExitCD = 0
ENT.PToeExitSound = nil

ENT.PChargeCD = 0
ENT.PChargeSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ChargeSet = 1
ENT.ChargeSoundCD = 0
ENT.ChargeSound = nil

ENT.ChargeSucSet = 1
ENT.ChargeSucSoundCD = 0
ENT.ChargeSucSound = nil

ENT.DashSet = 1
ENT.DashSoundCD = 0
ENT.DashSound = nil

ENT.SearchSet = 1
ENT.SearchSoundCD = 0
ENT.SearchSound = nil

ENT.SwingSet = 1
ENT.SwingSoundCD = 0
ENT.SwingSound = nil

ENT.DStunCD = 0
ENT.DStunSet = 1
ENT.DStunSound = nil

ENT.DRecoverCD = 0
ENT.DRecoverSet = 1
ENT.DRecoverSound = nil

ENT.DKillCD = 0
ENT.DKillSet = 1
ENT.DKillSound = nil

ENT.DToeEnterCD = 0
ENT.DToeEnterSet = 1
ENT.DToeEnterSound = nil

ENT.DCleanCD = 0
ENT.DCleanSet = 1
ENT.DCleanSound = nil

ENT.DRecoverSet = 1
ENT.DRecoverSoundCD = 0
ENT.DRecoverSound = nil

ENT.DSearchCD = 0
ENT.DSearchSet = 1
ENT.DSearchSound = nil

ENT.DFoundCD = 0
ENT.DFoundSet = 1
ENT.DFoundSound = nil

ENT.DChaseCD = 0
ENT.DChaseSet = 1
ENT.DChaseSound = nil

ENT.DHuntCD = 0
ENT.DHuntSet = 1
ENT.DHuntSound = nil

ENT.StealthEnterSet = 1
ENT.StealthEnterCD = 0
ENT.StealthEnterSound = nil

ENT.StealthExitSet = 1
ENT.StealthExitCD = 0
ENT.StealthExitSound = nil

ENT.CleanSet = 1
ENT.CleanSoundCD = 0
ENT.CleanSound = nil

ENT.ImpactSoundCD = 0

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 3, 30),
    distance = 40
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
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.StuckCharges < 25 and !self.Dashing and !self.Charging then
      self:Jump(50)
	  end
    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self.MeleeCD = CurTime() + 1
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.PowerCD = CurTime() + 0.75
	self.AIPowerCD = CurTime() + math.random(3,6)

	self.DToeEnterSet = math.random(1,3)
	self.DChaseSet = math.random(1,3)
	self.SwingSet = math.random(1,3)
	self.DCleanSet = math.random(1,3)
	self.DFoundSet = math.random(1,3)
	self.DStunSet = math.random(1,3)
	self.DRecoverSet = math.random(1,3)
	self.DKillSet = math.random(1,3)
	self.DHuntSet = math.random(1,3)

	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/chucky_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats() self:SetMoveSpeed(self.DefaultRunSpeed)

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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_chucky_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_chucky_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_chucky_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_chucky_speed", 1 )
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


	if Creator:GetInfoNum( "dbd_chucky_footfall", 1 ) == 0 then self.FootFall = false else self.FootFall = true  end

	self.PowerCDAdd = Creator:GetInfoNum( "dbd_chucky_powercd", 1 )
	self.TToeTime = Creator:GetInfoNum( "dbd_chucky_tiptoedur", 1 )
	self.DashDamage = Creator:GetInfoNum( "dbd_chucky_dashdamage", 1 )
	self.DashSpeedMulti = Creator:GetInfoNum( "dbd_chucky_dashspeedmulti", 1 )
	self.SneakMoveMulti = Creator:GetInfoNum( "dbd_chucky_sneakmovemulti", 1 )
	self.LeapForceAdd = Creator:GetInfoNum( "dbd_chucky_leapforceadd", 1 )
	self.ChargeRate = Creator:GetInfoNum( "dbd_chucky_chargerate", 1 )
	self.DashTime = Creator:GetInfoNum( "dbd_chucky_dashtime", 1 )
	self.FFallMin = Creator:GetInfoNum( "dbd_chucky_ffallmin", 1 )
	self.FFallMax = Creator:GetInfoNum( "dbd_chucky_ffalmax", 1 )

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_chucky_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_chucky_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_chucky_randomc", 1 ) == 0 then

		self:SetModel(Creator:GetInfo( "dbd_chucky_skin", 1 ))
		
		
		else 

		self:SetModel("models/dbd/chucky_skin"..math.random(1,3).."_ref.mdl")
		
		end

		if Creator:GetInfoNum( "dbd_chucky_randomwep", 1 ) == 0 then

			self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_chucky_wep", 1 ))
			
			
			else 
	
			self.WeaponEnt:SetModel("models/dbd/wepmodels/chucky_wep"..math.random(1,6)..".mdl")
			
			end

			self:SetCollisionBounds(
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
			)



			if self:GetModel() == "models/dbd/chucky_skin3.mdl" then
				self.DToeEnterSet = math.random(1,3)
				self.DChaseSet = math.random(1,3)
				self.SwingSet = math.random(1,3)
				self.DCleanSet = math.random(1,3)
				self.DFoundSet = math.random(1,3)
				self.DStunSet = math.random(1,3)
				self.DRecoverSet = math.random(1,3)
				self.DKillSet = math.random(1,3)
				self.DHuntSet = math.random(1,3)
			else
				self.DToeEnterSet = math.random(1,3)
				self.DChaseSet = math.random(1,23)
				self.SwingSet = math.random(1,3)
				self.DCleanSet = math.random(1,12)
				self.DFoundSet = math.random(1,11)
				self.DStunSet = math.random(1,14)
				self.DRecoverSet = math.random(1,5)
				self.DKillSet = math.random(1,32)
				self.DHuntSet = math.random(1,20)
				self.DSearchSet = math.random(1,12)
			end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PlaceFootfall()
	if self:GetNWBool('DBD_Undetectable',false) == false and self.FSGlow then

	local foot = ents.Create("prop_dynamic")
	foot:SetModel("models/dbd/wepmodels/chucky_foot.mdl")
	foot:SetNWBool('DBDChucky_footfall',true)
	foot:SetModelScale(0,0)
	foot:SetModelScale(1,0.5)
	timer.Simple(0.7,function() if IsValid(foot) then foot:SetModelScale(0,0.5) end end)
	timer.Simple(1.25,function() if IsValid(foot) then foot:Remove() end end)
	foot:SetSolid(SOLID_NONE)
	foot:SetMoveType(0)
	foot:SetMoveCollide(0)
	
	if self.FootDir == "RIGHT" then
		self.FootDir = "LEFT"
		foot:SetPos(self:GetPos() + self:GetRight()*5 + self:GetForward()*15)
	else
		self.FootDir = "RIGHT"
		foot:SetPos(self:GetPos() + self:GetRight()*-5 + self:GetForward()*15)
	end

	foot:SetAngles(self:GetAngles())
	foot:Spawn()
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
		
		self.StepSound:PlayEx(self.StepVolume,math.random(90,110))
		self:PlaceFootfall()
    end

	if event == "DBD.Kick" then
		self:EmitSound( "SolidMetal.ImpactHard" ) 
		
		self:Grunt_Swing()
		self.SwingSoundCD = CurTime() + 0.1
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
------------------------------------------------
function ENT:SetMoveAnim(act)
	self.RunAnimation = act
	self.WalkAnimation = act
end
------------------------------------------------
function ENT:SetMoveSpeed(speed)
	self.RunSpeed = speed
	self.WalkSpeed = speed
end
------------------------------------------------------------------------------------------------
function ENT:OpenTargetedLocker()
	if self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD and !self.Dashing and !self.Charging then
		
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
		self:FaceInstant(lock)
		timer.Simple(0.45,function() if IsValid(self) then self:Grunt_Search() end end)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:DecideFoundDialogue()
		self:Custom_PlaySequence("SearchAttack")
		lock:SearchFound(self)		
		else
		self:Custom_PlaySequence("Search")
		lock:SearchEmpty(self)
		self:DecideSearchDialogue()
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
	if CurTime() > self.BreathCD and !self.Tiptoe then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			self:StopCustomSounds()
			self.BreathSound = CreateSound( self, "dbd/thegoodguy/tiffany/breath_normal"..self.BreathSet..".mp3" )
			self.BreathSet = math.min(14,self.BreathSet + math.random(1,2))

			self.BreathSound:PlayEx(1,math.random(96,104))
			self.BreathSound:SetSoundLevel(85)	
			self.BreathCD = CurTime() + math.random(3,4)
			
			if self.BreathSet == 14 then

			self.BreathSet = math.random(1,5)

			end

		else

			---- Chucky ----
			self:StopCustomSounds()
			self.BreathSound = CreateSound( self, "dbd/thegoodguy/chucky/breath_normal"..self.BreathSet..".mp3" )
			self.BreathSet = math.min(14,self.BreathSet + math.random(1,2))

			self.BreathSound:PlayEx(1,math.random(96,104))
			self.BreathSound:SetSoundLevel(85)	
			self.BreathCD = CurTime() + math.random(3,4)
			
			if self.BreathSet == 14 then

			self.BreathSet = math.random(1,5)

			end

		end

	end
end
------------------------------------------------
function ENT:DBDTToeBreathSound()
	if CurTime() > self.TipToeBreathCD and self.Tiptoe then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			self:StopCustomSounds()
			self.TipToeBreathSound = CreateSound( self, "dbd/thegoodguy/tiffany/breath_tiptoe"..self.TipToeBreathSet..".mp3" )
			self.TipToeBreathSet = math.min(7,self.TipToeBreathSet + math.random(1,3))
			self.TipToeBreathSound:PlayEx(1,math.random(96,104))
			self.TipToeBreathSound:SetSoundLevel(75)	
			self.TipToeBreathCD = CurTime() + math.random(4,5)
			
			if self.TipToeBreathSet == 7 then

			self.TipToeBreathSet = math.random(1,2)

			end
 
		else

			---- Chucky ----
			self:StopCustomSounds()
			self.TipToeBreathSound = CreateSound( self, "dbd/thegoodguy/chucky/breath_tiptoe"..self.TipToeBreathSet..".mp3" )
			self.TipToeBreathSet = math.min(7,self.TipToeBreathSet + math.random(1,3))
			self.TipToeBreathSound:PlayEx(1,math.random(96,104))
			self.TipToeBreathSound:SetSoundLevel(75)	
			self.TipToeBreathCD = CurTime() + math.random(4,5)
			
			if self.TipToeBreathSet == 7 then

			self.TipToeBreathSet = math.random(1,2)

			end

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
	if navmesh.IsLoaded() and !self.Dashing and !self.Charging then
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
function ENT:Grunt_Swing()
	if CurTime() > self.SwingSoundCD then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.SwingSound = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_attack"..self.SwingSet..".mp3" )
			self.SwingSet = math.min(6,self.SwingSet + math.random(1,2))

			self.SwingSound:PlayEx(1,math.random(96,104))
			self.SwingSound:SetSoundLevel(100)	
			self.SwingSoundCD = CurTime() + 1.5
			
			if self.SwingSet == 6 then

			self.SwingSet = math.random(1,3)

			end

		else

			---- Chucky ----

			self.SwingSound = CreateSound( self, "dbd/thegoodguy/chucky/grunt_attack"..self.SwingSet..".mp3" )
			self.SwingSet = math.min(8,self.SwingSet + math.random(1,2))

			self.SwingSound:PlayEx(1,math.random(96,104))
			self.SwingSound:SetSoundLevel(100)	
			self.SwingSoundCD = CurTime() + 1.5
			
			if self.SwingSet == 8 then

			self.SwingSet = math.random(1,3)

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Clean()
	if CurTime() > self.CleanSoundCD then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.CleanSound = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_clean"..self.CleanSet..".mp3" )
			self.CleanSet = math.min(4,self.CleanSet + math.random(1,2))

			self.CleanSound:PlayEx(1,math.random(96,104))
			self.CleanSound:SetSoundLevel(100)	
			self.CleanSoundCD = CurTime() + 1.5
			
			if self.CleanSet == 4 then

			self.CleanSet = 1

			end

		else

			---- Chucky ----

			self.CleanSound = CreateSound( self, "dbd/thegoodguy/chucky/grunt_clean"..self.CleanSet..".mp3" )
			self.CleanSet = math.min(4,self.CleanSet + math.random(1,2))

			self.CleanSound:PlayEx(1,math.random(96,104))
			self.CleanSound:SetSoundLevel(100)	
			self.CleanSoundCD = CurTime() + 1.5
			
			if self.CleanSet == 4 then

			self.CleanSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Charge()
	if CurTime() > self.ChargeSoundCD then
		self:StopCustomSounds()
		self.DChaseCD = CurTime() + math.random(6,12)
		self.DHuntCD = CurTime() + math.random(6,12)

		if self:IsPossessed() then
			local ply = self:GetPossessor()
			local cfilter = RecipientFilter()
			cfilter:AddPlayer(ply)
			self:Custom_StopSound(self.PChargeSound)
			self.PChargeSound = CreateSound( game.GetWorld(), "dbd/thegoodguy/power/power_chargeup.mp3",cfilter )
			self.PChargeSound:SetSoundLevel(0)	
			self.PChargeSound:PlayEx(1,math.random(96,104))
			
			self.PChargeCD = CurTime() + 0.9
		end


		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.ChargeSound = CreateSound( self, "dbd/thegoodguy/tiffany/power_charge"..self.ChargeSet..".mp3" )
			self.ChargeSet = math.min(4,self.ChargeSet + math.random(1,2))

			self.ChargeSound:SetSoundLevel(100)	
			self.ChargeSound:PlayEx(1,math.random(96,104))
			
			self.ChargeSoundCD = CurTime() + 0.9
			
			if self.ChargeSet == 4 then

			self.ChargeSet = 1

			end

		else

			---- Chucky ----

			self.ChargeSound = CreateSound( self, "dbd/thegoodguy/chucky/power_charge"..self.ChargeSet..".mp3" )
			self.ChargeSet = math.min(3,self.ChargeSet + 1)

			self.ChargeSound:SetSoundLevel(100)	
			self.ChargeSound:PlayEx(1,math.random(96,104))
			
			self.ChargeSoundCD = CurTime() + 0.9
			
			if self.ChargeSet == 3 then

			self.ChargeSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_ChargeSuc()
	if CurTime() > self.ChargeSucSoundCD then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.ChargeSucSound = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_slice_success"..self.ChargeSucSet..".mp3" )
			self.ChargeSucSet = math.min(2,self.ChargeSucSet + math.random(1,2))

			self.ChargeSucSound:SetSoundLevel(80)	
			self.ChargeSucSound:PlayEx(1,math.random(96,104))
			
			self.ChargeSucSoundCD = CurTime() + 0.9
			
			if self.ChargeSucSet == 2 then

			self.ChargeSucSet = 1

			end

		else

			---- Chucky ----

			self.ChargeSucSound = CreateSound( self, "dbd/thegoodguy/chucky/grunt_slice_success"..self.ChargeSucSet..".mp3" )
			self.ChargeSucSet = math.min(5,self.ChargeSucSet + math.random(1,2))

			self.ChargeSucSound:SetSoundLevel(80)	
			self.ChargeSucSound:PlayEx(1,math.random(96,104))
			
			self.ChargeSucSoundCD = CurTime() + 0.9
			
			if self.ChargeSucSet == 5 then

			self.ChargeSucSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Dash()
	if CurTime() > self.DashSoundCD then
		self:StopCustomSounds()

		self.DChaseCD = CurTime() + math.random(6,12)
		self.DHuntCD = CurTime() + math.random(6,12)		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.DashSound = CreateSound( self, "dbd/thegoodguy/tiffany/power_start"..self.DashSet..".mp3" )
			self.DashSet = math.min(5,self.DashSet + 1)
			self.DashSound:SetSoundLevel(120)	
			self.DashSound:Play()
			self.DashSoundCD = CurTime() + 0.9
			
			if self.DashSet == 4 then

			self.DashSet = 1

			end

		else

			---- Chucky ----

			self.DashSound = CreateSound( self, "dbd/thegoodguy/chucky/power_start"..self.DashSet..".mp3" )
			self.DashSet = math.min(3,self.DashSet + 1)
			self.DashSound:SetSoundLevel(120)	
			self.DashSound:Play()
			self.DashSoundCD = CurTime() + 0.9
			
			if self.DashSet == 3 then

			self.DashSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Stun()
	if CurTime() > self.StunSoundCD then
		self:StopCustomSounds()

		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.StunSound = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_stun"..self.StunSet..".mp3" )
			self.StunSet = math.min(5,self.CleanSet + math.random(1,2))

			self.StunSound:SetSoundLevel(80)	
			self.StunSound:PlayEx(1,math.random(96,104))
			
			self.StunSoundCD = CurTime() + 1.5
			
			if self.StunSet == 5 then

			self.StunSet = 1

			end

		else

			---- Chucky ----

			self.StunSound = CreateSound( self, "dbd/thegoodguy/chucky/grunt_stun"..self.StunSet..".mp3" )
			self.StunSet = math.min(4,self.CleanSet + math.random(1,2))

			self.StunSound:SetSoundLevel(80)	
			self.StunSound:PlayEx(1,math.random(96,104))
			
			self.StunSoundCD = CurTime() + 1.5
			
			if self.StunSet == 4 then

			self.StunSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Recover()
	if CurTime() > self.DRecoverCD then
		self:StopCustomSounds()

		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.DRecover = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_recover"..self.DRecoverSet..".mp3" )
			self.DRecoverSet = math.min(4,self.CleanSet + math.random(1,2))

			self.DRecover:SetSoundLevel(80)
			self.DRecover:PlayEx(1,math.random(96,104))
				
			self.DRecoverCD = CurTime() + 1.5
			
			if self.StunSet == 4 then

			self.StunSet = 1

			end

		else

			---- Chucky ----

			self.DRecover = CreateSound( self, "dbd/thegoodguy/chucky/grunt_recover"..self.DRecoverSet..".mp3" )
			self.DRecoverSet = math.min(5,self.CleanSet + math.random(1,2))

			self.DRecover:SetSoundLevel(80)
			self.DRecover:PlayEx(1,math.random(96,104))
				
			self.DRecoverCD = CurTime() + 1.5
			
			if self.StunSet == 5 then

			self.StunSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_Search()
	if CurTime() > self.SearchSoundCD then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.SearchSound = CreateSound( self, "dbd/thegoodguy/tiffany/grunt_search"..self.SearchSet..".mp3" )
			self.SearchSet = math.min(3,self.SearchSet + math.random(1,2))

			self.SearchSound:SetSoundLevel(80)	
			self.SearchSound:PlayEx(1,math.random(96,104))
			
			self.SearchSound = CurTime() + 1.5
			
			if self.SearchSet == 3 then

			self.SearchSet = 1

			end

		else

			---- Chucky ----

			self.SearchSound = CreateSound( self, "dbd/thegoodguy/chucky/grunt_search"..self.SearchSet..".mp3" )
			self.SearchSet = math.min(4,self.SearchSet + math.random(1,2))

			self.SearchSound:SetSoundLevel(80)	
			self.SearchSound:PlayEx(1,math.random(96,104))
			
			self.SearchSound = CurTime() + 1.5
			
			if self.SearchSet == 4 then

			self.SearchSet = 1

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_StealthEnter()
	if CurTime() > self.StealthEnterCD then
		self:StopCustomSounds()
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----

			self.StealthEnterSound = CreateSound( self, "dbd/thegoodguy/tiffany/stealth_enter"..self.StealthEnterSet..".mp3" )
			self.StealthEnterSet = math.min(3,self.StealthEnterSet + math.random(1,2))
			self.StealthEnterSound:SetSoundLevel(80)
			self.StealthEnterSound:PlayEx(1,math.random(96,104))
				
			self.StealthEnterCD = CurTime() + 1.5
			
			if self.StealthEnterSet == 3 then

			self.StealthEnterSet = math.random(1,2)

			end

		else

			---- Chucky ----

			self.StealthEnterSound = CreateSound( self, "dbd/thegoodguy/chucky/stealth_enter"..self.StealthEnterSet..".mp3" )
			self.StealthEnterSet = math.min(5,self.StealthEnterSet + math.random(1,2))
			self.StealthEnterSound:SetSoundLevel(80)
			self.StealthEnterSound:PlayEx(1,math.random(96,104))
				
			self.StealthEnterCD = CurTime() + 1.5
			
			if self.StealthEnterSet == 5 then

			self.StealthEnterSet = math.random(1,2)

			end

		end

	end
end
------------------------------------------------
function ENT:Grunt_StealthExit()
	if CurTime() > self.StealthExitCD then
		self:StopCustomSounds()

		if self:IsPossessed() then
			local ply = self:GetPossessor()
			local cfilter = RecipientFilter()
			cfilter:AddPlayer(ply)
			self:Custom_StopSound(self.PToeExitSound)
			self.PToeExitSound = CreateSound( game.GetWorld(), "dbd/thegoodguy/power/tiptoe_exit"..math.random(1,2)..".mp3",cfilter )
			self.PToeExitSound:SetSoundLevel(0)	
			self.PToeExitSound:PlayEx(1,math.random(96,104))
			
			self.PToeExitCD = CurTime() + 0.9
		end	
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/stealth_Exit"..self.StealthExitSet..".mp3"
			self.StealthExitSound = CreateSound( self,sound  )
			self.StealthExitSet = math.min(4,self.StealthExitSet + math.random(1,2))

			self.StealthExitSound:PlayEx(1,math.random(96,104))
			self.StealthExitSound:SetSoundLevel(100)	
			self.StealthExitCD = CurTime() + 1.5
			
			if self.StealthExitSet == 4 then

			self.StealthExitSet = math.random(1,3)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/stealth_Exit"..self.StealthExitSet..".mp3"
			self.StealthExitSound = CreateSound( self,sound  )
			self.StealthExitSet = math.min(9,self.StealthExitSet + math.random(1,2))

			self.StealthExitSound:PlayEx(1,math.random(96,104))
			self.StealthExitSound:SetSoundLevel(100)	
			self.StealthExitCD = CurTime() + 1.5
			
			if self.StealthExitSet == 5 then

			self.StealthExitSet = math.random(1,3)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideCleanDialogue(vic)
	local chance = math.random(1,1000)

	if vic:Health() != 0 then


	if chance >= 500 then

		if IsValid(vic) and vic:Health() >= self.MeleeDamage and CurTime() > self.DCleanCD then
			timer.Simple(0.8,function() if IsValid(self) then  self:Dialogue_Clean() end end)
		else
			timer.Simple(1.5,function() if IsValid(self) then  self:Grunt_Clean() end end)
		end

	else
		timer.Simple(1.5,function() if IsValid(self) then 
		self:Grunt_Clean()
		end end)
	end

end

end
------------------------------------------------
function ENT:DecideChaseDialogue()
	
	if self.Chased and CurTime() > self.DChaseCD and !self.Tiptoe then
		
	local chance = math.random(1,1000)
	if chance >= 250 and self:ViableEnemyDialogue() then
		self:Dialogue_Chase() 
		self.DChaseCD = CurTime() + math.random(7,18)
		
	else
		self.DChaseCD = CurTime() + math.random(3,6)
	end

	end

end
------------------------------------------------
function ENT:DecideStealthEnterDialogue()
		
	local chance = math.random(1,1000)
	if chance >= 250 and self:ViableEnemyDialogue() and CurTime() > self.DToeEnterCD then
		self:Dialogue_StealthEnter() 
		self.DToeEnterCD = CurTime() + math.random(7,18)
		
	else
		self:Grunt_StealthEnter()
	end

end
------------------------------------------------
function ENT:Dialogue_StealthEnter()
	if CurTime() > self.DToeEnterCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Chucky ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_power_start"..self.DToeEnterSet..".mp3"
			self.DToeEnterSound = CreateSound( self,sound  )
			self.DToeEnterSet = math.min(3,self.DToeEnterSet + math.random(1,2))
			self.DToeEnterSound:SetSoundLevel(80)	
			self.DToeEnterSound:PlayEx(1,math.random(96,104))
			
			self.DToeEnterCD = CurTime() + math.random(8,16)
			
			if self.DToeEnterSet == 3 then

			self.DToeEnterSet = math.random(1,5)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_power_start"..self.DToeEnterSet..".mp3"
			self.DToeEnterSound = CreateSound( self,sound  )
			self.DToeEnterSet = math.min(8,self.DToeEnterSet + math.random(1,2))
			self.DToeEnterSound:SetSoundLevel(80)	
			self.DToeEnterSound:PlayEx(1,math.random(96,104))
			
			self.DToeEnterCD = CurTime() + math.random(5,10)
			
			if self.DToeEnterSet == 8 then

			self.DToeEnterSet = math.random(1,5)

			end

		end

	end
end
------------------------------------------------
function ENT:ViableEnemyDialogue()
	if self:HasEnemy() and self:GetPos():Distance(self:GetEnemy():GetPos()) >= 350 then return true end
	if self:IsPossessed() then return true end
end
------------------------------------------------
function ENT:Dialogue_Chase()
	if CurTime() > self.DChaseCD then
		self:StopCustomSounds()
		self.CleanSoundCD = CurTime() + 3
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Chucky ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_chase"..self.DChaseSet..".mp3"
			self.DChaseSound = CreateSound( self,sound  )
			self.DChaseSet = math.min(5,self.DChaseSet + math.random(1,2))
			self.DChaseSound:SetSoundLevel(80)	
			self.DChaseSound:PlayEx(1,math.random(96,104))
			
			self.DChaseCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			
			if self.DChaseSet == 5 then

			self.DChaseSet = math.random(1,5)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_chase"..self.DChaseSet..".mp3"
			self.DChaseSound = CreateSound( self,sound  )
			self.DChaseSet = math.min(23,self.DChaseSet + math.random(1,2))
			self.DChaseSound:SetSoundLevel(80)	
			self.DChaseSound:PlayEx(1,math.random(96,104))
			
			self.DChaseCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			
			if self.DChaseSet == 23 then

			self.DChaseSet = math.random(1,5)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideHuntDialogue()
	
	if self.Chased and CurTime() > self.DHuntCD and !self:HasEnemy() and !self.Dashing and !self.Charging then
	local chance = math.random(1,1000)
	if chance >= 250 then
		self:Dialogue_Hunt() 
		self.DHuntCD = CurTime() + math.random(8,15)
		
	else
		self.DHuntCD = CurTime() + math.random(3,5)
	end

	end

end
------------------------------------------------
function ENT:Dialogue_Hunt()
	if CurTime() > self.DHuntCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_hunt"..self.DHuntSet..".mp3"
			self.DHuntSound = CreateSound( self,sound  )
			self.DHuntSet = math.min(3,self.DHuntSet + math.random(1,2))
			self.DHuntSound:SetSoundLevel(80)
			self.DHuntSound:PlayEx(1,math.random(96,104))
			
			self.DHuntCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			if self.DHuntSet == 3 then

			self.DHuntSet = math.random(1,5)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_hunt"..self.DHuntSet..".mp3"
			self.DHuntSound = CreateSound( self,sound  )
			self.DHuntSet = math.min(20,self.DHuntSet + math.random(1,2))
			self.DHuntSound:SetSoundLevel(80)
			self.DHuntSound:PlayEx(1,math.random(96,104))
			
			self.DHuntCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			if self.DHuntSet == 20 then

			self.DHuntSet = math.random(1,5)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideKillDialogue()
	local chance = math.random(1,1000)

			if  CurTime() > self.DKillCD then
				self.CleanSoundCD = CurTime() + 2
				timer.Simple(0.8,function() if IsValid(self) then  self:Dialogue_Kill() end end)

			else
				self.CleanSoundCD = CurTime() + 2
				self:Grunt_ChargeSuc()
			end

end
------------------------------------------------
function ENT:Dialogue_Kill()
	if CurTime() > self.DKillCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Chucky ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_downed"..self.DKillSet..".mp3"
			self.DKillSound = CreateSound( self,sound  )
			self.DKillSet = math.min(5,self.DKillSet + math.random(1,2))
			self.DKillSound:SetSoundLevel(80)	
			self.DKillSound:PlayEx(1,math.random(96,104))
			
			self.DKillCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			
			if self.DKillSet == 5 then

			self.DKillSet = math.random(1,2)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_downed"..self.DKillSet..".mp3"
			self.DKillSound = CreateSound( self,sound  )
			self.DKillSet = math.min(32,self.DKillSet + math.random(1,6))
			self.DKillSound:SetSoundLevel(80)	
			self.DKillSound:PlayEx(1,math.random(96,104))
			
			self.DKillCD = CurTime() + math.random(8,16)
			self.StealthEnterCD = CurTime() + 3
			self.StealthExitCD = CurTime() + 3
			
			if self.DKillSet == 32 then

			self.DKillSet = math.random(1,3)

			end

		end

	end
end
------------------------------------------------
function ENT:Dialogue_Clean()
	if CurTime() > self.DCleanCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_attack"..self.DCleanSet..".mp3"
			self.DCleanSound = CreateSound( self,sound  )
			self.DCleanSet = math.min(3,self.DCleanSet + math.random(1,2))
			self.DCleanSound:SetSoundLevel(80)	
			self.DCleanSound:PlayEx(1,math.random(96,104))
			
			self.DCleanCD = CurTime() + math.random(7,14)
			
			if self.DCleanSet == 3 then

			self.DCleanSet = math.random(1,2)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_attack"..self.DCleanSet..".mp3"
			self.DCleanSound = CreateSound( self,sound  )
			self.DCleanSet = math.min(12,self.DCleanSet + math.random(1,2))
			self.DCleanSound:SetSoundLevel(80)	
			self.DCleanSound:PlayEx(1,math.random(96,104))
			
			self.DCleanCD = CurTime() + math.random(7,14)
			
			if self.DCleanSet == 12 then

			self.DCleanSet = math.random(1,2)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideSearchDialogue()
	local chance = math.random(1,1000)

	if chance >= 250 then

		if  CurTime() > self.DSearchCD then
			timer.Simple(2,function() if IsValid(self) then  self:Dialogue_Search() end end)
		end
	end

end
------------------------------------------------
function ENT:Dialogue_Search()
	if CurTime() > self.DSearchCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_search"..self.DSearchSet..".mp3"
			self.DSearchSound = CreateSound( self,sound  )
			self.DSearchSet = math.min(5,self.DSearchSet + math.random(1,2))
			self.DSearchSound:SetSoundLevel(80)
			self.DSearchSound:PlayEx(1,math.random(96,104))
				
			self.DSearchCD = CurTime() + math.random(5,7)
			
			if self.DSearchSet == 5 then

			self.DSearchSet = math.random(1,2)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_search"..self.DSearchSet..".mp3"
			self.DSearchSound = CreateSound( self,sound  )
			self.DSearchSet = math.min(12,self.DSearchSet + math.random(1,2))
			self.DSearchSound:SetSoundLevel(80)
			self.DSearchSound:PlayEx(1,math.random(96,104))
				
			self.DSearchCD = CurTime() + math.random(5,7)
			
			if self.DSearchSet == 12 then

			self.DSearchSet = math.random(1,2)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideFoundDialogue()
	local chance = math.random(1,1000)

	if chance >= 250 then

		if CurTime() > self.DFoundCD then
			
			timer.Simple(1,function() if IsValid(self) then  self:Dialogue_Found() end end)
		end

	end

end
------------------------------------------------
function ENT:Dialogue_Found()
	if CurTime() > self.DFoundCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_found"..self.DFoundSet..".mp3"
			self.DFoundSound = CreateSound( self,sound  )
			self.DFoundSet = math.min(5,self.DFoundSet + math.random(1,2))
			self.DFoundSound:SetSoundLevel(80)	
			self.DFoundSound:PlayEx(1,100)
			
			self.DFoundCD = CurTime() + 1
			
			if self.DFoundSet == 5 then

			self.DFoundSet = math.random(1,2)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_found"..self.DFoundSet..".mp3"
			self.DFoundSound = CreateSound( self,sound  )
			self.DFoundSet = math.min(12,self.DFoundSet + math.random(1,2))
			self.DFoundSound:SetSoundLevel(80)	
			self.DFoundSound:PlayEx(1,100)
			
			self.DFoundCD = CurTime() + 1
			
			if self.DFoundSet == 12 then

			self.DFoundSet = math.random(1,2)

			end

		end

	end
end
------------------------------------------------
function ENT:DecideStunDialogue(vic)
	local chance = math.random(1,1000)

	if chance >= 500 and CurTime() > self.DRecoverCD then
			self:Dialogue_Stun()
		else
			self:Grunt_Recover()
		end 

end
------------------------------------------------
function ENT:Dialogue_Stun()
	if CurTime() > self.DStunCD then
		self:StopCustomSounds()
		
		if self:GetModel() == "models/dbd/chucky_skin3_ref.mdl" then

			---- Tiffany ----
			local sound = "dbd/thegoodguy/tiffany/dialogue/dialogue_stun"..self.DStunSet..".mp3"
			self.DStunSound = CreateSound( self,sound  )
			self.DStunSet = math.min(9,self.DStunSet + math.random(1,2))
			self.DStunSound:SetSoundLevel(80)	
			self.DStunSound:PlayEx(1,math.random(96,104))
			
			self.DStunCD = CurTime() + math.random(5,7)
			
			if self.DStunSet == 9 then

			self.DStunSet = math.random(1,2)

			end

		else
			
			---- Chucky ----
			local sound = "dbd/thegoodguy/chucky/dialogue/dialogue_stun"..self.DStunSet..".mp3"
			self.DStunSound = CreateSound( self,sound  )
			self.DStunSet = math.min(14,self.DStunSet + math.random(1,2))
			self.DStunSound:SetSoundLevel(80)	
			self.DStunSound:PlayEx(1,math.random(96,104))
			
			self.DStunCD = CurTime() + math.random(5,7)
			
			if self.DStunSet == 14 then

			self.DStunSet = math.random(1,2)

			end

		end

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
	self:DBDTToeBreathSound()
	self:DBDNetworkValues()
	self:DashCharges()
	self:DecideChaseCharges()
end
------------------------------------------------
function ENT:DecideChaseCharges()
	if !self.Chased then
		if self:HasEnemy() || self:GetNWBool("IsTargeting", true) == true then
		self.ChaseCharges = math.min(100,self.ChaseCharges + 1)
		end
	end

	if !self:HasEnemy() and self:GetNWBool("IsTargeting", true) == false then
		self.ChaseCharges = math.max(0,self.ChaseCharges - 0.2)
	end

	if !self.Chased and self.ChaseCharges == 100 then
		self.Chased = true
	end

	if self.Chased and self.ChaseCharges == 0 then
		self:DecideHuntDialogue()
		self.Chased = false
	end
end
------------------------------------------------
function ENT:DashCharges()

	if self:IsPossessed() and CurTime() > self.PMoveCD then
		if self.Dashing then
			self.PMoveCD = CurTime() + 0.2 
			
				local ply = self:GetPossessor()
 
				if !ply:KeyDown(IN_FORWARD) then
					self:ReactInCoroutine(function() self:MoveForward(8) end)
				end 

				self:ReactInCoroutine(function() self:MoveForward(1) end)
		end
	end


	if CurTime() > self.PowerCD then

	if self.Dashing and !self:IsAIDisabled() then

		if self:IsPossessed() then

			else
			self:CallInCoroutine(function()self:MoveForward(10) end)
		end
	end

	if self.Tiptoe and self.Charging and !self:IsMeleeBusy() then

		self.Charges = math.min(self.MaxCharges,self.Charges + self.ChargeRate)
	else

		self.Charges = math.max(0,self.Charges - self.ChargeRate * 0.4)
	end
end
end	
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	self:SetNWBool('DBDChuck_TipToe',self.Tiptoe)
	self:SetNWBool('DBDChuck_Charging',self.Charging)
	self:SetNWBool('DBDChuck_Dashing',self.Dashing)
	
	self:SetNWInt('DBDChuck_Cooldown',self.PowerCD)
	self:SetNWInt('DBDChuck_CDText',math.Round(self.PowerCD-CurTime(),0))
	self:SetNWInt('DBDChuck_TToeText',math.Round(self.TToeDur-CurTime(),0))
	self:SetNWInt('DBDChuck_DispCD',self.DisplayCD)
	self:SetNWInt('DBDChuck_Charges',self.Charges)

	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Dashing then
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
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:DoLeapDamage()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:AIEnterTipToe()
	self:AIDoDash()
	self:DoDashDuration()
	self:DoTipToeDuration()
	self:PossessorControls()
	self:TiptoeFootfall()
	self:DecideChaseDialogue()
	self:DoChargeSound()
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:DoChargeSound()

	if self.Charging and CurTime() > self.ChargeSoundCD and !self.Dashing then
		self:StopCustomSounds()
		self:Grunt_Charge()
		self.ChargeSoundCD = CurTime() + 99
	end

end
------------------------------------------------   
function ENT:GetRandomNFPlayer() 
	for k,v in RandomPairs(ents.GetAll()) do
		if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
		return v
	end
	end 
end
------------------------------------------------   
function ENT:TiptoeFootfall() 
	if self.Footfall and self.Tiptoe and CurTime() > self.FootfallCD then

		

		local ent = self:GetRandomNFPlayer()

		if IsValid(ent) then
			local pos = ent:DrG_RandomPos(350,650)
			if self:Disposition(ent) == D_HT and ent:VisibleVec(pos + Vector(0,10,0)) == false then
				self.FootfallCD = CurTime() + math.random(self.FFallMin,self.FFallMax)
				local pos = ent:DrG_RandomPos(350,650)
				local ffall = ents.Create("dbd_footfall")
				ffall:SetPos(pos)
				ffall:SetAngles(self:GetAngles() + Angle(0,math.random(-360,360),0))
				ffall:Spawn()

			end
		
		end


	end
end
------------------------------------------------   
function ENT:PossessorControls() 
	if self:IsPossessed() then

		local ply = self:GetPossessor()

		if self:CanUsePower() and !self.Tiptoe and !self.Dashing and !self.Charging and ply:KeyDown(IN_DUCK) then
			self:EnterTipToe()
			self.PMoveCD = CurTime() + 1.25
		end

		if self:CanUsePower() and self.Tiptoe and !self.Dashing and !self.Charging and ply:KeyDown(IN_DUCK) and CurTime() > self.PMoveCD then
			self:AddGesture(ACT_SIGNAL2,true)
			timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SIGNAL2) end end)
			self:ExitTipToe()
			self:Grunt_StealthExit()
			self.PMoveCD = CurTime() + 1.25

	
		end

		if self.Tiptoe and !self.Dashing and self:CanUsePower() and CurTime() > self.PMoveCD then

			if ply:KeyDown(IN_ATTACK2) then
			self.Charging = true
			else
			self.Charging = false
			self.Charges = 0
			self.ChargeSoundCD = CurTime() + 0.25
			end
		end

		if self.Charging and self.Charges == self.MaxCharges then
			self:DoDash()
		end


		if self.Dashing and CurTime() > self.AIPowerCD and !ply:KeyDown(IN_ATTACK2) then
			self:EndDash()
			self:DoLeap()
		end

	end
end
------------------------------------------------
function ENT:CanUsePower()
	if !self:IsMeleeBusy() and self.HasPower and CurTime() > self.PowerCD  then
		return true
	end
end
------------------------------------------------
function ENT:AIEnterTipToe()
	if !self:IsPossessed() and self:CanUsePower() and CurTime() > self.AIPowerCD and !self.Tiptoe then

		if !self:HasEnemy() then

			self:EnterTipToe()

		else
			if IsValid(self:GetEnemy()) then
				local Enemy = self:GetEnemy()
			
				if self:GetPos():Distance(Enemy:GetPos()) >= self.MeleeDist*1.2 then

					self:EnterTipToe()

				end


			end

		end

	end
end
------------------------------------------------
function ENT:AIDoDash()
	if !self:IsPossessed() and self:CanUsePower() and CurTime() > self.AIPowerCD  and self:HasEnemy() then

		if IsValid(self:GetEnemy()) then
			local Enemy = self:GetEnemy()

			if self.Charging and self.Charges == self.MaxCharges then
				self:DoDash()
			end
		
			if self:GetPos():Distance(Enemy:GetPos()) >= self.MeleeDist*1.25 and self:GetPos():Distance(Enemy:GetPos()) <= 1700  then

				self.Charging = true
				self.MeleeCD = CurTime() + 0.1
			else
				self.Charging = false
				
			end
		end

	end
end
------------------------------------------------
function ENT:DoDash()
	self.PowerCD = CurTime() + self.DashTime
	self.AIPowerCD = CurTime() + 0.5
	self.DashDur = CurTime() + self.DashTime
	self.ChargeSoundCD = CurTime() + self.DashTime
	
	self.CanMelee = false
	self.Dashing = true
	self.Charging = false
	self.Tiptoe = false
	self.ChargeSoundCD = CurTime() + 1
	self.IdleAnimation = ACT_RUN_AIM
	self:SetMoveAnim(ACT_RUN_AIM)
	self:SetMoveSpeed(self.DefaultRunSpeed*self.DashSpeedMulti)
	self:StopCustomSounds()
	self:Grunt_Dash()

end
------------------------------------------------
function ENT:EndDash()
	self.PowerCD = CurTime() + self.PowerCDAdd
	self.AIPowerCD = CurTime() + 2
	self.DashDur = CurTime() + 1
	self.MeleeCD = CurTime() + 1.5
	self.DChaseCD = CurTime() + math.random(5,9)
	self.ChargeSoundCD = CurTime() + 1
	self:SetNWBool('DBD_Undetectable',false)
	self.CanMelee = true
	self.Dashing = false
	self.Charging = false
	self.Tiptoe = false

	self.IdleAnimation = ACT_IDLE
	self:SetMoveAnim(ACT_RUN)
	self:SetMoveSpeed(self.DefaultRunSpeed)
end
------------------------------------------------
function ENT:DoLeap()
	self:StopCustomSounds()
	self:Grunt_Swing()
	self:EmitSound("dbd/thegoodguy/weapon/swing"..math.random(1,5)..".mp3",70,100)
	self:Jump(80)
	self.StuckCharges = 0
	self.Pouncing = true
	self.PounceLandCD = CurTime() + 0.22
	self.DisplayCD = CurTime() + 5
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	timer.Simple(0.15,function() if IsValid(self) and self.Pouncing then
	self:EmitSound("dbd/demogorgon/leapwhoosh.mp3",60,100)
    self:SetVelocity(self.loco:GetVelocity()+self:GetAimVector()*(20 + self.LeapForceAdd) + self:GetForward()*(20 + self.LeapForceAdd) + self:GetUp()*25)
	self:FaceTowards(self:GetPos()+self:GetVelocity())
	end end)
	timer.Simple(2.5,function() if IsValid(self) and self.Pouncing == true then
		self:DoLeapMiss()
	end end)
end 
------------------------------------------------   
function ENT:DoLeapMiss() 
	
	local seq = self:LookupSequence("Power_Miss")
	local duration = self:SequenceDuration(seq)/1
	local duradd = duration + 0.25
	local durasub = duration - 0.5
	self.MeleeCD = CurTime() + duradd
	self.PounceCD = CurTime() + duradd
	self.StunCD = CurTime() + duradd
	self.RunSpeed = self.DefaultRunSpeed*0.15
	self.WalkSpeed = self.DefaultRunSpeed*0.15
	self.DisplayCD = CurTime() + duradd
	self.OpenCD = CurTime() + duradd
	self.PowerCD = CurTime() + self.PowerCDAdd + duradd
	self.AIPowerCD = CurTime() + duradd + 2
	self.RunAnimRate = 0.15
	self.WalkAnimRate = 0.15
	self:SetMoveAnim(ACT_WALK)
	self.IdleAnimation = ACT_IDLE
	self.Pouncing = false
	self.CanMelee = true
	self:RemoveAllGestures()
	self:DoPropDamage()
	self.loco:SetVelocity(Vector(0,0,-1000))
	self:PlaySequence("Power_Miss",1)
	timer.Simple(duration,function() if IsValid(self) then
	
	self:SetMoveAnim(ACT_RUN)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	
	self.PounceCD = CurTime() + 1

	
	end end)
end
------------------------------------------------   
function ENT:DoLeapDamage()
	if self.Pouncing and CurTime() > self.PounceDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	self.IsWiping = true
	self.PounceDamageCD = CurTime() + 1
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self.DChaseCD = CurTime() + math.random(6,12)
	self.DHuntCD = CurTime() + math.random(6,12)
	
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:AddGesture(ACT_GESTURE_MELEE_ATTACK1,false)
	self:SetMoveAnim(ACT_WALK)
	self.RunAnimRate = math.min(0.75,self.MeleeHitSpeedDecrease*0.5)
	self.WalkAnimRate = math.min(0.75,self.MeleeHitSpeedDecrease*0.5)
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 2.5
	self:DoPropDamage()
	local dmg = DamageInfo()
	self:DoImpactSound()
	dmg:SetDamage(self.DashDamage) 
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	timer.Simple(0.8,function() if IsValid(self) then self:Grunt_ChargeSuc() end end)
	
	timer.Simple(2.5,function() if IsValid(self) then
    local seq = self:GetSequence()
    local cycle = self:GetCycle()
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:SetMoveAnim(ACT_RUN)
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
    if self.Pouncing and CurTime() > self.PounceLandCD then
	self:DoLeapMiss()
	end

  end
------------------------------------------------
function ENT:DoDashDuration()

	if self:HasEnemy() and self.Dashing and CurTime() > self.AIPowerCD then

		local Enemy = self:GetEnemy()

			if self:GetPos():Distance(Enemy:GetPos()) <= self.MeleeDist*1.5  and Enemy:Visible(self) then
				self:EndDash()
				self:DoLeap()
			end

	end


	if self.Dashing and CurTime() > self.DashDur then

		self:EndDash()
		self:DoLeap()

	end

end
------------------------------------------------
function ENT:DoTipToeDuration()

	if self.Tiptoe and !self.Charging and !self.Dashing and !self:IsMeleeBusy() and CurTime() > self.TToeDur then
		self:AddGesture(ACT_SIGNAL2,true)
		timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SIGNAL2) end end)
		self:ExitTipToe()
		self:Grunt_StealthExit()
	end

end
------------------------------------------------
function ENT:ExitTipToe()
	self.MeleeCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1
	self.ChargeSoundCD = CurTime() + 1
	self.Charges = 0
	self.Tiptoe = false
	self.Charging = false
	self.StepSoundLevel = 90
	self.PowerCD = CurTime() + self.PowerCDAdd
	self.FootfallCD = CurTime() + math.random(self.FFallMin,self.FFallMax)
	self.IdleAnimation = ACT_IDLE
	self:SetMoveAnim(ACT_RUN)
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:SetNWBool('DBD_Undetectable',false)
end
------------------------------------------------
function ENT:EnterTipToe()
	self.PowerCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 0.5
	self.MeleeCD = CurTime() + 1.5
	self.TToeDur = CurTime() + self.TToeTime
	self.FootfallCD = CurTime() + math.random(self.FFallMin,self.FFallMax)
	self.Tiptoe = true
	self.StepSoundLevel = 80
	self.TipToeBreathCD = CurTime() + 4
	self:StopCustomSounds()
	self:DecideStealthEnterDialogue()
	self.DHuntCD = CurTime() + math.random(5,6)
	self:SetNWBool('DBD_Undetectable',true)
	self:AddGesture(ACT_SIGNAL1,false)
	timer.Simple(0.8,function() if IsValid(self) then self:RemoveGesture(ACT_SIGNAL1) end end)
	self.IdleAnimation = ACT_CROUCHIDLE
	self:SetMoveAnim(ACT_RUN_RELAXED)
	self:SetMoveSpeed(self.DefaultRunSpeed*self.SneakMoveMulti)


	if self:IsPossessed() then
		local ply = self:GetPossessor()
		local cfilter = RecipientFilter()
		cfilter:AddPlayer(ply)
		self:Custom_StopSound(self.PToeEnterSound )
		self.PToeEnterSound = CreateSound( game.GetWorld(), "dbd/thegoodguy/power/tiptoe_enter"..math.random(1,3)..".mp3",cfilter )
		self.PToeEnterSound:SetSoundLevel(0)	
		self.PToeEnterSound:PlayEx(1,math.random(96,104))
		
		self.PToeEnterCD = CurTime() + 0.9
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
	if self:IsPossessed() and self.CanMelee then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and !self.Charging and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
	end
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*25
	local trace = self:DrG_TraceLine(self:GetAimVector()*75,{start = pos})
	local trace2 = self:PossessorTrace()
	
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()
	self:AimAt(trace2.HitPos + self:GetAimVector()*33)
	
	end
	
	if !self:IsPossessed() then
	 
	self:AimAt(trace.HitPos )
	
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
	if !self:IsPossessed() and !self.Dashing and !self.Charging then
	return true
	end

	if self:IsPossessed() and !self.Dashing and !self.Charging then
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
	timer.Simple(0.25,function() if IsValid(self) then 	self:Grunt_Swing() self.SwingSoundCD = CurTime() + 0.1 end end)
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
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
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/thegoodguy/weapon/swing"..math.random(1,5)..".mp3",70,100)
	self:Grunt_Swing()
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.CanMelee and !self.Charging and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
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
	self:EmitSound("dbd/thegoodguy/weapon/arm"..math.random(1,5)..".mp3",80,100)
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
	self:Grunt_Swing()
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/thegoodguy/weapon/swing"..math.random(1,5)..".mp3",70,100)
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
	self:Grunt_Swing()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self:SetMoveAnim(ACT_WALK)
	
	self:ResetBloodLust()
	self:EmitSound("dbd/thegoodguy/weapon/swing"..math.random(1,5)..".mp3",70,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.75,self.MeleeHitSpeedDecrease*0.5)
	self.WalkAnimRate = math.min(0.75,self.MeleeHitSpeedDecrease*0.5)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()

	self:DecideCleanDialogue(v)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	if v:Health() <= 0 then
		self:DecideKillDialogue()
		self.DChaseCD = CurTime() + math.random(6,12)
		self.DHuntCD = CurTime() + math.random(6,12)
	end	
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:SetMoveAnim(ACT_RUN)
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end

------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
		self:EmitSound("dbd/thegoodguy/weapon/impact"..math.random(1,9)..".mp3",80,100)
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
		local powercdadd = math.Round(self.PowerCD-CurTime(),0)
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
	self.PowerCD = CurTime() + powercdadd + 3
	self.DChaseCD = CurTime() + math.random(5,9)
	self:StopCustomSounds()
	self:Grunt_Stun()
	self:RemoveAllGestures()
	timer.Simple(0.5,function() if IsValid(self) then self:DecideStunDialogue() end end)
	if self.Tiptoe then
		self:ExitTipToe()
	end

	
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
	self.TipToeBreathCD = CurTime() + 3
	self.BreathCD = CurTime() + math.random(3,4)

	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.TipToeBreahSound)
	self:Custom_StopSound(self.StunSound)
	self:Custom_StopSound(self.SwingSound)
	self:Custom_StopSound(self.CleanSound)
	self:Custom_StopSound(self.DCleanSound)
	self:Custom_StopSound(self.DChaseSound)
	self:Custom_StopSound(self.DSearchSound)
	self:Custom_StopSound(self.DStunSound)
	self:Custom_StopSound(self.DashSound)
	self:Custom_StopSound(self.ChargeSound)
	self:Custom_StopSound(self.StealthEnterSound)
	self:Custom_StopSound(self.DHuntSound)
	self:Custom_StopSound(self.DChaseSound)
	self:Custom_StopSound(self.DToeEnterSound)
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
