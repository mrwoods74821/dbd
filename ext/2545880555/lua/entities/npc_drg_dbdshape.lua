if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Shape"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/shape_ref.mdl"}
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
ENT.StuckMaxDist = 25
ENT.StuckCD = 0

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDSHAPE"}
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
ENT.Stalking = false
ENT.Tier = 1
ENT.Tier3Duration = 0
ENT.Tier3Time = 30
ENT.Tier1MoveMulti = 0.75
ENT.Tier2MoveMulti = 1
ENT.Tier3MoveMulti = 1.25
ENT.StalkMoveMulti = 0.5
ENT.StalkToggleCD = 0
ENT.TierSoundCD = 0
ENT.DisplayCD = 0

ENT.AttackDamage = 50
ENT.Tier3Damage = 100

ENT.AIStartStalkDist = 2500
ENT.AIMaxStalkTime = 4
ENT.AIStalkTime = 0
ENT.AIStalkCD = 0
ENT.AIStalkCDAdd = 4

ENT.Tier3Time = 0
ENT.Tier3Duration = 45
ENT.ButtonCD = 0
ENT.MaxTier1StalkCharges = 100
ENT.MaxTier2StalkCharges = 300
ENT.StalkRate = 0.15
ENT.StalkCD = 0
ENT.TierUpStalkCD = 3
ENT.StalkCharges = 0

ENT.SwingAnim = ACT_MELEE_ATTACK1
ENT.HitAnim = ACT_MELEE_ATTACK2
ENT.MissAnim = "Miss"


ENT.Tier3DurationMessage = 30
ENT.PosDurCD = 0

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

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.mp3","dbd/shared/boots/concretestep2.mp3", "dbd/shared/boots/concretestep3.mp3", "dbd/shared/boots/concretestep4.mp3"}

ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StepSound = nil

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 60
ENT.BreathVolume = 1
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.Tier1Sound = nil
ENT.Tier2Sound = nil
ENT.Tier3Sound = nil
ENT.ImpactSoundCD = 0

ENT.StartStalkSound = nil
ENT.EndStalkSound = nil

ENT.StalkSoundFilter = nil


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

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1

	self.StalkSoundFilter = RecipientFilter()
	self.StalkCD = CurTime() + 0.5
	self.AIStalkCD = CurTime() + 0.5
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2) 
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	end)
	self.TierSoundCD = CurTime() + 0.5
	self:EnterTier1()
	self.BloodLustCD = CurTime() + 1
	self.WeaponEnt = ents.Create("prop_dynamic")

	self.WeaponEnt:SetModel("models/dbd/wepmodels/shape_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_shape_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 )) 
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_shape_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_shape_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_shape_speed", 1 )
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
	
	self.Tier1MoveMulti = Creator:GetInfoNum( "dbd_shape_tier1movemulti", 1 )
	self.Tier2MoveMulti = Creator:GetInfoNum( "dbd_shape_tier2movemulti", 1 )
	self.Tier3MoveMulti = Creator:GetInfoNum( "dbd_shape_tier3movemulti", 1 )
	self.StalkMoveMulti = Creator:GetInfoNum( "dbd_shape_stalkmovemulti", 1 )
	
	self.StalkRate = Creator:GetInfoNum( "dbd_shape_stalkrate", 1 )
	self.Tier3Duration = Creator:GetInfoNum( "dbd_shape_tier3dur", 1 )
	self.Tier3Damage = Creator:GetInfoNum( "dbd_shape_tier3damage", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_shape_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_shape_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	self:SetStartTier(Creator)
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetStartTier(Creator)

	if Creator:GetInfoNum( "dbd_shape_starttier", 1 ) == 1 then self:EnterTier1() end
	if Creator:GetInfoNum( "dbd_shape_starttier", 1 ) == 2 then self:EnterTier2() end
	if Creator:GetInfoNum( "dbd_shape_starttier", 1 ) == 3 then self:EnterTier3() end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_shape_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_shape_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_shape_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_shape_weapon", 1 ))
	else 

	self:SetBodygroup(1,math.random(0,1))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/shape_wep"..math.random(1,4)..".mdl")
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
		self.StunCD = CurTime() + 3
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(4,5)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/shape/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(self.BreathVolume,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/shape/breath"..math.random(4,6)..".mp3" )
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(self.BreathVolume,100)
	self.BreathCD = CurTime() + math.random(4,5)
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
	self:DoStalk()
	self:DoStalkPossessor()
	self:DBDNetwork_Values()
	if CurTime() > self.PosDurCD and self.Tier == 3 then
	self.PosDurCD = CurTime() + 1
	self.Tier3DurationMessage = math.max(0,self.Tier3DurationMessage - 1)
	end
end

function ENT:DBDNetwork_Values()
	
	--------- Status ----------
	
	self:SetNWBool('DBDShape_Stalking',self.Stalking)
	self:SetNWInt('DBDShape_CurTier',self.Tier)
	
	self:SetNWInt('DBDShape_StalkCharges',self.StalkCharges)
	self:SetNWInt('DBDShape_MaxTier1StalkCharges',self.MaxTier1StalkCharges)
	self:SetNWInt('DBDShape_MaxTier2StalkCharges',self.MaxTier2StalkCharges)
	self:SetNWInt('DBDShape_MaxDur',self.Tier3Duration)
	self:SetNWInt('DBDShape_Tier3Dur',self.Tier3DurationMessage)
	self:SetNWInt('DBDShape_DispCD',self.DisplayCD)
	
	
	----------- Stalk Indicator -------------------

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	if self.Stalking == true then
		for k,v in pairs(self:EnemiesInCone(180, 8000)) do
			if self:Visible(v) then
			v:SetNWBool('DBDShape_Stalked'..self:EntIndex(),true)
			else
			v:SetNWBool('DBDShape_Stalked'..self:EntIndex(),false)
			end
		end
	else
	
		for k,v in pairs(ents.GetAll()) do
		v:SetNWBool('DBDShape_Stalked'..self:EntIndex(),false)
		end
		
	end
	
	
	end	
	
	
	-------------- Door Button Pop up ---------
	if !self.Stalking and self:IsPossessed() then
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
function ENT:DoStalk()
	if !self:IsAIDisabled() and !self:IsPossessed() and self.Stalking == true and CurTime() > self.StalkCD then
	
	
	for k,v in pairs(self:EnemiesInCone(90, 8000)) do
	local Enemy = v
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*45,self:GetAimVector()*8000,self)
	
	if !trace.HitWorld then
	
	self.StalkCD = CurTime() + self.StalkRate
	
	
	if self.Tier == 1 then
	local distance = self:GetPos():Distance(v:GetPos())*0.0022
	local value = math.max(1,6 - distance)
	self.StalkCharges = math.min(self.MaxTier1StalkCharges,self.StalkCharges + value)
	if self.StalkCharges == self.MaxTier1StalkCharges then
	
	self:EnterTier2()
	
	end
	
	end
	
	if self.Tier == 2 then
	local distance2 = self:GetPos():Distance(v:GetPos())*0.0038
	local value2 = math.max(1,5 - distance2)	
	self.StalkCharges = math.min(self.MaxTier2StalkCharges,self.StalkCharges + value2)
	if self.StalkCharges == self.MaxTier2StalkCharges then
	
	self:EnterTier3()
	
	end

	end
	end
	
	
	end
	
	
	
	
	end
end
------------------------------------------------   
function ENT:DoStalkPossessor()
	if !self:IsAIDisabled() and self:IsPossessed() and self.Stalking == true and CurTime() > self.StalkCD then
	
	
	for k,v in pairs(self:EnemiesInCone(90, 8000)) do
	local Enemy = v

	if self:Visible(Enemy) then
	self.StalkCD = CurTime() + self.StalkRate
	
	
	if self.Tier == 1 then
	local distance = self:GetPos():Distance(v:GetPos())*0.0022
	local value = math.max(1,6 - distance)
	self.StalkCharges = math.min(self.MaxTier1StalkCharges,self.StalkCharges + value)
	if self.StalkCharges == self.MaxTier1StalkCharges then
	
	self:EnterTier2()
	
	end
	
	end
	
	if self.Tier == 2 then
	local distance2 = self:GetPos():Distance(v:GetPos())*0.0038
	local value2 = math.max(1,5 - distance2)	
	self.StalkCharges = math.min(self.MaxTier2StalkCharges,self.StalkCharges + value2)
	if self.StalkCharges == self.MaxTier2StalkCharges then
	
	self:EnterTier3()


	end
	end
	end
	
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
	self:AIPrepareStalk()
	self:AIForceEndStalk()
	self:AIForceEndStalkNotVisible()
	self:ExitTier3()
	self:PossessorStalkCode()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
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
function ENT:PossessorStalkCode() 
	if self:IsPossessed() and self.HasPower == true then
	local ply = self:GetPossessor()


	if self.Tier != 3 and self.Stalking == false and !self.IsKicking and self.IsMeleeAttacking == false and self.IsWiping == false and ply:KeyDown(IN_ATTACK2) and CurTime() > self.ButtonCD then
	self.ButtonCD = CurTime() + 0.15
	self:EnterStalk()
	self:Custom_StopSound(self.StartStalkSound)
	self:Custom_StopSound(self.EndStalkSound)
	self.StartStalkSound = CreateSound(self,"dbd/shape/stalknoise.mp3",self.StalkSoundFilter)
	self.StartStalkSound:SetSoundLevel(0)
	self.StartStalkSound:PlayEx(1,100)
	end
	
	if self.Tier != 3 and self.Stalking == true and !ply:KeyDown(IN_ATTACK2) and CurTime() > self.ButtonCD then
	self.ButtonCD = CurTime() + 0.33
	self:ExitStalk()
	
	self:Custom_StopSound(self.StartStalkSound)
	self:Custom_StopSound(self.EndStalkSound)
	self.EndStalkSound = CreateSound(self,"dbd/shape/stalkexit.mp3",self.StalkSoundFilter)
	self.EndStalkSound:SetSoundLevel(0)
	self.EndStalkSound:PlayEx(1,100)	
	end

	end
end
------------------------------------------------   
function ENT:AIForceEndStalkNotVisible()
	if self:HasEnemy() and !self:IsPossessed() and self.Stalking == true then
	local Enemy = v
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*45,self:GetAimVector()*8000,self)
	
	if trace.HitWorld then	
	
	self:ExitStalk()
	self.AIStalkCD = CurTime() + self.AIStalkCDAdd*0.25
	
	end
	
	end

end
------------------------------------------------
function ENT:AIPrepareStalk() 
	if self.Stalking == false and self:HasEnemy() and !self:IsMeleeBusy() and !self:IsPossessed() and self.Tier != 3 and CurTime() > self.StalkCD and CurTime() > self.StalkToggleCD and CurTime() > self.AIStalkCD and self.HasPower == true then
	local Enemy = v
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*45,self:GetAimVector()*8000,self)
	
	if !trace.HitWorld then
	self:EnterStalk()
	
	
	end
	end
end
------------------------------------------------
function ENT:AIForceEndStalk() 
	if self.Stalking == true and CurTime() > self.AIStalkTime and !self:IsPossessed() then
	self:ExitStalk()
	end
end
------------------------------------------------
function ENT:EnterStalk()
	self.StalkToggleCD = CurTime() + 0.25
	self.AIStalkTime = CurTime() + self.AIMaxStalkTime
	self.Stalking = true
	self.RunAnimRate = 1*self.StalkMoveMulti
	self.WalkAnimRate = 1*self.StalkMoveMulti
	self.RunSpeed = self.DefaultRunSpeed*self.StalkMoveMulti*0.5
	self.WalkSpeed = self.DefaultRunSpeed*self.StalkMoveMulti*0.5
end
------------------------------------------------   
function ENT:ExitStalk() 
	self.StalkToggleCD = CurTime() + 0.25
	self.AIStalkCD = CurTime() + self.AIStalkCDAdd
	self.Stalking = false
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	
	if self.Tier == 1 then
	self.RunSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	elseif self.Tier == 2 then
	self.RunSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	end 
end
------------------------------------------------   
function ENT:EnterTier1() 
	if CurTime() > self.TierUpStalkCD then
	self:SetNWBool('DBD_Undetectable',true)
	self.StalkCD = CurTime() + self.TierUpStalkCD
	self:ExitStalk()
	self.CanBloodLust = false
	self.Tier = 1
	self.RunSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	self.BreathVolume = 0.35 
	self.BreathSoundLevel = 60
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimation = ACT_WALK
	self.RunAnimation = ACT_WALK
	self.SwingAnim = ACT_MELEE_ATTACK1
	self.HitAnim = ACT_MELEE_ATTACK2
	self.MissAnim = "Miss"	
	self.StepSoundLevel = 50
	self.AttackDamage = self.MeleeDamage
	if CurTime() > self.TierSoundCD then
	self:EmitSound("dbdshape_tier1")
	end end
end
------------------------------------------------   
function ENT:EnterTier2() 
	if CurTime() > self.TierUpStalkCD then
	self:SetNWBool('DBD_Undetectable',false)
	self.StalkCD = CurTime() + self.TierUpStalkCD
	self:ExitStalk()
	self.CanBloodLust = false
	self.Tier = 2
	self.RunSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	self.BreathVolume = 0.65
	self.BreathSoundLevel = 75
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self.SwingAnim = ACT_MELEE_ATTACK1
	self.HitAnim = ACT_MELEE_ATTACK2
	self.MissAnim = "Miss"		
	self.StepSoundLevel = 65
	self.AttackDamage = self.MeleeDamage
	if CurTime() > self.TierSoundCD then
	self:EmitSound("dbdshape_tier2")
	end end
end
------------------------------------------------   
function ENT:EnterTier3() 
	if CurTime() > self.TierUpStalkCD then
	self:SetNWBool('DBD_Undetectable',false)
	self.Tier3DurationMessage = self.Tier3Duration
	self:ExitStalk()
	self.CanBloodLust = false
	self.Tier3Time = CurTime() + self.Tier3Duration
	self.Tier = 3
	self.RunSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
	self.BreathVolume = 0.65
	self.BreathSoundLevel = 90
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.WalkAnimation = ACT_RUN_AIM
	self.RunAnimation = ACT_RUN_AIM
	self.SwingAnim = ACT_SPECIAL_ATTACK1
	self.HitAnim = ACT_SPECIAL_ATTACK2
	self.MissAnim = "BruteMiss"	
	self.StepSoundLevel = 80
	self.AttackDamage = self.Tier3Damage 
	if CurTime() > self.TierSoundCD then
	self:EmitSound("dbdshape_tier3")
	end end
end
------------------------------------------------   
function ENT:ExitTier3() 
	if self.Tier == 3 and CurTime() > self.Tier3Time and !self:IsMeleeBusy() then
	self:EnterTier2()
	self.StalkCharges = self.MaxTier1StalkCharges
	
	end
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and self.IsMeleeAttacking == false and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	if !self.Stalking and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self.StalkCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Kick",1)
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
	
	self:Custom_PlaySequence(self.MissAnim,1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/shape/knifeswing"..math.random(1,2)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self:DoPropDamage()
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.IsMeleeAttacking == false and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end

function ENT:StartMeleeAttack()
	self:ExitStalk()
	local bloodlust = self.BloodlustSpeedAdd*self.BloodLustLevel
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/shape/knifearm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self:AddGesture(self.SwingAnim,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self:ExitStalk()
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd + bloodlust
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd + bloodlust

end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(self.SwingAnim)
	self.IsMeleeAttacking = false
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self:Custom_PlaySequence(self.MissAnim,1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoPropDamage()
	self:EmitSound("dbd/shape/knifeswing"..math.random(1,2)..".mp3",80,100)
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
	self.WipeTime = 2.55
	self.WipeGest = ACT_RELOAD_LOW

	else
	self.WipeTime = 2.55
	self.WipeGest = self.HitAnim
	end
	
	local cds = self.WipeTime + 0.15

	self:DoPropDamage()
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.StalkCD = CurTime() + cds

	self:ResetBloodLust()
	self:EmitSound("dbd/shape/knifeswing"..math.random(1,2)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()

	local dmg = DamageInfo()

	dmg:SetDamage(self.AttackDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping == true then
		self:EmitSound("dbd/shape/clean"..math.random(1,2)..".mp3",70,100)
		end end)
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then

		if self.Tier == 1 then
			self.RunSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
			self.WalkSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
			end
			
			if self.Tier == 2 then
			self.RunSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
			self.WalkSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
			end
			
			if self.Tier == 3 then
			self.RunSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
			self.WalkSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
	end

	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/shape/slice"..math.random(1,3)..".mp3",80,100)
	end
end
------------------------------------------------   
function ENT:DoPropDamage()
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*30,self.MeleeAttackRange*1.5)) do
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
	self:RemoveGesture(self.HitAnim)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self.DisplayCD = CurTime() + 3
	self:StopCustomSounds()
	self:StunSoundCode()
	self:ExitStalk()

	
	end
end
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/shape/stun1.mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/shape/stun2.mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
	self.StalkSoundFilter:AddPlayer(ply)
	if self.Tier == 1 then
	self.RunSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier1MoveMulti
	end
	
	if self.Tier == 2 then
	self.RunSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier2MoveMulti
	end
	
	if self.Tier == 3 then
	self.RunSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.Tier3MoveMulti
	end
	
end
------------------------------------------------  
function ENT:OnDispossessed(old) 
	self.StalkSoundFilter:RemoveAllPlayers() 
	old:SetCanZoom(true)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.StartStalkSound)
	self:Custom_StopSound(self.EndStalkSound)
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