if not DrGBase then return end
ENT.Base = "drgbase_nextbot"
-- Misc --
ENT.PrintName = "The Deathslinger"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/deathslinger_ref.mdl"}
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
ENT.Factions = {"FACTION_DBDDEATHSLINGER"}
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
ENT.Reeling = false
ENT.Loaded = true
ENT.Reloading = false
ENT.PosReeling = false

ENT.DisplayCD = 0
ENT.AimCD = 0
ENT.AIAimCD = 0
ENT.ReloadCD = 0
ENT.ReloadRate = 1
ENT.ReloadTime = 0
ENT.CloseRangeCD = 0
 
ENT.ImpaleDamage = 15
ENT.BreakDamage = 15

ENT.AIStartAimDist = 1500
ENT.AimCharges = 0
ENT.AimChargeCD = 0
ENT.ShootCharges = 0
ENT.ShootChargeCD = 0
ENT.MultiAimCharges = 0
ENT.MultiShootCharges = 0

ENT.AimMoveMulti = 0.8
ENT.ReelMoveMulti = 0.75

ENT.NextBotPenalty = 0.1
ENT.PlayerPenalty = 0.1
ENT.PullForce = 600

ENT.Harpoon = nil

ENT.ChainDrainRate = 3
ENT.ChainCharges = 0
ENT.MaxChainCharges = 100


ENT.PowerStunAnimRate = 1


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

ENT.AttackSet = 1
ENT.AttackSoundCD = 0
ENT.AttackSound = nil

ENT.EffortSet = 1
ENT.EffortSoundCD = 0
ENT.EffortSound = nil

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
    offset = Vector(12, 3.5, 1),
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
	
	self.LaughSet = math.random(1,3)
	self.AimCD = CurTime() + math.random(1,3)
	self.CloseRangeCD = CurTime() + math.random(6,12)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_dynamic")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/deathslinger_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	

	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()

	end end)
	
	
	if game.SinglePlayer() then
	return
	else
	self.MultiAimCharges = 15
	self.MultiShootCharges = 15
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_deathslinger_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_deathslinger_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_deathslinger_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_deathslinger_speed", 1 )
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
	
	self.ReloadRate = Creator:GetInfoNum( "dbd_deathslinger_reloadrate", 1 )
	self.PowerStunAnimRate = Creator:GetInfoNum( "dbd_deathslinger_chainbreakstunrate", 1 )
	self.PullForce = Creator:GetInfoNum( "dbd_deathslinger_pullforce", 1 )
	self.AimMoveMulti = Creator:GetInfoNum( "dbd_deathslinger_aimmovemulti", 1 )
	self.ReelMoveMulti = Creator:GetInfoNum( "dbd_deathslinger_reelmovemulti", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_deathslinger_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_deathslinger_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_deathslinger_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_deathslingerr_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_deathslingerr_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_deathslinger_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,4))
	self:SetBodygroup(1,math.random(0,4))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/deathslinger_wep"..math.random(1,5)..".mdl")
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
	
    if event == "DBD.Twist" then
       self:EmitSound("dbd/deathslinger/twist"..math.random(1,3)..".mp3",70)
    end
	
    if event == "DBD.Shell" then
       self:EmitSound("dbd/deathslinger/shell"..math.random(1,2)..".mp3",70)
    end
	
    if event == "DBD.Lock" then
       self:EmitSound("dbd/deathslinger/lock1.mp3",70)
    end
	
    if event == "DBD.Click" then
       self:EmitSound("dbd/deathslinger/click.mp3",70)
    end
	
    if event == "DBD.Laugh" then
       self:DoLaugh()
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
function ENT:UsingPower()
	if self.Aiming == true || self.Reloading == true || self.Reeling == true then
	return true
	else
	return false
	end
end
------------------------------------------------------------------------------------------------
function ENT:OpenTargetedLocker()
	if self.IsKicking == false and !self:UsingPower() and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
		self.DisplayCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		if self.Aiming == true then
		self:CancelAim()
		end
		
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
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/deathslinger/breath"..math.random(1,2)..".wav" )
	self.BreathSound:SetSoundLevel(60)
	self.BreathSound:PlayEx(1,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/deathslinger/breath"..math.random(3,4)..".wav" )
	self.BreathSound:SetSoundLevel(60)
	self.BreathSound:PlayEx(1,100)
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
	self:DBDNetwork_Values()
end
------------------------------------------------   
function ENT:DBDNetwork_Values()

	--------- Status ---------
	
	self:SetNWBool('DBDDeathslinger_Aiming',self.Aiming)
	self:SetNWBool('DBDDeathslinger_Loaded',self.Loaded)
	self:SetNWBool('DBDDeathslinger_Reloading',self.Reloading)
	self:SetNWInt('DBDSlinger_DispCD',self.DisplayCD)
	
	if IsValid(self.Harpoon) and IsValid(self.Harpoon.CurrentPullTarget)then
	self:SetNWBool('DBDDeathslinger_Reeling',true)
	else
	self:SetNWBool('DBDDeathslinger_Reeling',false)
	end
	
	if self.Reloading == false then
	self:SetNWInt('DBDDeathslinger_ReloadTime',0)
	end
	
	--------- Bar Values ---------	
	local rtime = math.Round(self.ReloadTime-CurTime(),2)
	self:SetNWInt('DBDDeathslinger_ReloadCD',rtime)
	
	
	self:SetNWInt('DBDDeathslinger_MaxReelCharges',self.MaxChainCharges)
	self:SetNWInt('DBDDeathslinger_ReelCharges',self.ChainCharges)
	
	
	
	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Aiming and !self.Reeling then
	local ply = self:GetPossessor()
	local door = self:GetNWEntity('DBDNB_DoorEntity',nil)

	local doortbl = {
	prop_door_rotating = true,
	prop_door = true }
	
	local doortbl2 = {
	func_door = true,
	func_door_rotating = true }
	
	if IsValid(door) and !self.Aiming and !self.Reeling then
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
	self:PrepareAim()
	self:DrainAimCharges()
	self:DrainAimChargesNoEnemy()
	self:GainShootCharges()
	self:ReloadGun()
	self:ReloadGunNoEnemy()
	self:ChainBreakCode()
	self:PossessorGunCode()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self:RemovePatrol(self:GetPatrol())
	
	end	
	
	self:ReactInCoroutine(function(self)
	if self.Reeling == true || self.Aiming == true || self:IsMeleeBusy() then
	if self:HasEnemy() then
	self:FaceInstant(self:GetEnemy())
	end end
	end)
	
	if self.Reloading == true and CurTime() > self.ReloadTime then
	self.Reloading = false
	self.Loaded = true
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
function ENT:PossessorGunCode()
	if self:IsPossessed() and !self:IsMeleeBusy() then
	
	local ply = self:GetPossessor()
	
	if self.IsKicking == false and self.Aiming == false and self.Loaded == true and self.Reeling == false and ply:KeyDown(IN_ATTACK2) then
	self:DoAim()
	end
	
	if self.IsKicking == false and self.Aiming == true and self.Loaded == true and self.Reeling == false and !ply:KeyDown(IN_ATTACK2) then
	self:CancelAim()
	end
	
	if self.IsKicking == false and self.Aiming == true and self.Loaded == true and self.Reeling == false and !IsValid(self.Harpoon) and ply:KeyDown(IN_ATTACK) then
	self:ShootGun()
	end	

	if self.IsKicking == false and self.Aiming == false and self.Loaded == false and self.PosReeling == false and self.Reeling == false and ply:KeyDown(IN_RELOAD) and self.Reloading == false and CurTime() > self.ReloadCD then
	self:DoReload()
	end
	
	if self.Reeling == false and ply:KeyDown(IN_ATTACK2) and IsValid(self.Harpoon) and IsValid(self.Harpoon.CurrentPullTarget) then
	
	self.Reeling = true
	self.Harpoon.ReelSound:ChangeVolume(1)
	self.WeaponEnt:ResetSequence(1)
	self.WeaponEnt:SetSequence(1)	
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1_LOW,false) 
	end		
	
	if self.Reeling == true and !ply:KeyDown(IN_ATTACK2) and IsValid(self.Harpoon) and IsValid(self.Harpoon.CurrentPullTarget) then
	
	self.Reeling = false
	self.Harpoon.ReelSound:ChangeVolume(0)
	self.WeaponEnt:ResetSequence(0)
	self.WeaponEnt:SetSequence(0)	
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW) 
	end		
	
	end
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
function ENT:ReloadGun()
	if self.HasPower == true and self.Loaded == false and self.Reloading == false and !self:IsMeleeBusy() and self.Reeling == false and self:HasEnemy() and !self:IsPossessed() and CurTime() > self.ReloadCD then
	local Enemy = self:GetEnemy()

	if Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist*1.4 and self:Visible(Enemy) then
	self:DoReload()
	
	end
	end
end
------------------------------------------------   
function ENT:ReloadGunNoEnemy()
	if self.Loaded == false and !self:IsMeleeBusy() and self.Reloading == false and !self:HasEnemy() and !self:IsPossessed() and CurTime() > self.ReloadCD then
	self:DoReload()
	end

end
------------------------------------------------
function ENT:DoReload()
	local duration = self:SequenceDuration(19)/self.ReloadRate
	self.MeleeCD = CurTime() + duration - 0.25
	self.ReloadTime = CurTime() + duration - 0.25
	self.AimCD = CurTime() + duration + 0.15
	self:SetNWInt('DBDDeathslinger_ReloadTime',duration + 0.15)
	self:PlaySequence("ReloadGesture",self.ReloadRate)
	self.Reloading = true
end

function ENT:IsInRangeSlinger(Enemy)
	if Enemy:GetPos():Distance(self:GetPos()) < self.AIStartAimDist and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist*1.5 and self:Visible(Enemy) then return true end
	
	if !self:IsMeleeBusy() and CurTime() > self.CloseRangeCD and self:Visible(Enemy) and Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist*1.5 then return true end
end
------------------------------------------------   
function ENT:PrepareAim() 
	if !self:IsPossessed() and !self:IsMeleeBusy() and self.HasPower == true and self.Loaded == true and self.Reeling == false and self.Aiming == false and self:HasEnemy() and CurTime() > self.AimCD  and CurTime() > self.AIAimCD then
	
	local Enemy = self:GetEnemy()
	
	if self:IsInRangeSlinger(Enemy) then
	
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	self:DoAim()
	
	end end end
end
------------------------------------------------   
function ENT:DoAim()
	self.MeleeCD = CurTime() + 0.5
	self.CanMelee = false
	self.Aiming = true
	self.ShootCharges = 0
	self.AimCharges = 100
	
	self.IdleAnimation = ACT_IDLE_AIM_STIMULATED
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.RunSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.AimMoveMulti
end
------------------------------------------------   
function ENT:CancelAim()

	self.MeleeCD = CurTime() + 0.5
	self.AimCD = CurTime() + 1
	self.CanMelee = true
	self.Aiming = false
	
	self.IdleAnimation = ACT_IDLE
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed

end
------------------------------------------------   
function ENT:DrainAimCharges() 

	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() then

	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	local value = 2 + self.MultiAimCharges
	if trace.HitWorld then	
	
	
	
	self.AimCharges = math.max(0,self.AimCharges - value)
	end
	
	if !trace.HitWorld then
	
	self.AimCharges = math.min(100,self.AimCharges + value)

	
	end
	
	if self.AimCharges == 0 and self.Aiming == true then
	
	self:CancelAim()
	
	end
	end
end
------------------------------------------------   
function ENT:DrainAimChargesNoEnemy() 
	if self.Aiming == true and !self:HasEnemy() and !self:IsPossessed() then
	
	self.AimCharges = math.max(0,self.AimCharges - 3)

	if self.AimCharges == 0 and self.Aiming == true then
	
	self:CancelAim()
	
	end
	
	end
end
------------------------------------------------   
function ENT:GainShootCharges() 

	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() then

	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	local value = 1.5 + self.MultiAimCharges
	if !trace.HitWorld then	
	
	self.ShootCharges = math.min(100,self.ShootCharges + value)
	end
	
	if trace.HitWorld then
	
	self.ShootCharges = math.max(0,self.ShootCharges - value)

	
	end
	
	if self.ShootCharges == 100 and self.Aiming == true then
	
	self:ShootGun()
	
	end
	end
end
------------------------------------------------   
function ENT:ShootGun()
	self.MeleeCD = CurTime() + 1
	self.AimCD = CurTime() + 2
	self.ReloadCD = CurTime() + 2
	self.OpenCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1
	self.CanMelee = true
	self.Aiming = false
	self.Loaded = false
	self.ChainCharges = 0
	self:DoHarpoon()
	self:EmitSound("dbd/deathslinger/shoot.wav",80,100)
	self:EmitSound("dbd/deathslinger/shootdistance"..math.random(1,3)..".wav",150,100)
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SPECIAL_ATTACK1) end end)
end
------------------------------------------------ 
function ENT:DoHarpoon()
	if self:IsPossessed() then
	self:CreateharpoonEntityPossessed()
	else
	self:CreateharpoonEntity()
	end
end
------------------------------------------------   
function ENT:StartReel()
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:AddGesture(ACT_SPECIAL_ATTACK2,false)
	self:SetNWBool('DBD_NoChase',true)
	self.ChainCharges = 0
	self.CanMelee = true
	self.Aiming = false
	self.Reeling = true
	self.PosReeling = true
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.RunAnimation = ACT_RUN_PROTECTED
	self.WalkAnimation = ACT_RUN_PROTECTED
	self.RunSpeed = self.DefaultRunSpeed*self.ReelMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.ReelMoveMulti
	timer.Simple(0.25,function() if IsValid(self) and self.Reeling == true then self:DoLaugh() end end)
	timer.Simple(1.15,function() if IsValid(self) and IsValid(self.WeaponEnt) and self.Reeling == true then 

	self:RemoveGesture(ACT_SPECIAL_ATTACK2) 
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1_LOW,false) 
	self.WeaponEnt:ResetSequence(1)
	self.WeaponEnt:SetSequence(1)
	 end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ChainBreakCode() 
	if self.Reeling == true and IsValid(self.Harpoon) then
	local Harpoon = self.Harpoon
	
	if self.ChainCharges == self.MaxChainCharges and !self:IsMeleeBusy() then
	
	self:EndReelBreak()


	if IsValid(Harpoon.CurrentPullTarget) then 
	Harpoon.CurrentPullTarget:TakeDamage(self.BreakDamage,self,self)

	end end end
	
	
end 
------------------------------------------------   
function ENT:EndReel()
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self:SetNWBool('DBD_NoChase',false)
	self.WeaponEnt:ResetSequence(0)
	self.WeaponEnt:SetSequence(0)	
	self.MeleeCD = CurTime() + 1.5
	self.AimCD = CurTime() + 2
	self.ReloadCD = CurTime() + 2
	self.Aiming = false
	self.Reeling = false
	self.PosReeling = false
	self.IdleAnimation = ACT_IDLE
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed	
	
	if IsValid(self.Harpoon) then self.Harpoon:Remove() end
end
------------------------------------------------   
function ENT:EndReelBreak()
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self.WeaponEnt:ResetSequence(0)
	self.WeaponEnt:SetSequence(0)	
	self:DoImpactSound()
	self:StunSoundCode()
	local seq = self:LookupSequence("StunPower")
	local duration = self:SequenceDuration(seq)/self.PowerStunAnimRate

	self:Custom_PlaySequence("StunPower",self.PowerStunAnimRate)
	self.MeleeCD = CurTime() + duration
	self.AimCD = CurTime() + duration
	self.ReloadCD = CurTime() + duration
	
	self.Aiming = false
	self.Reeling = false
	self.PosReeling = false
	self.IdleAnimation = ACT_IDLE
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed	
	
	if IsValid(self.Harpoon) then self.Harpoon:Remove() end
end
------------------------------------------------   
function ENT:CreateharpoonEntity()
	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	local attachpos = self:LookupAttachment( "ChainSpawn" )
	local aimvec = self:GetAimVector()*1000
	self.Harpoon = ents.Create("obj_dbd_harpoon")
	local harpoon = self.Harpoon
	harpoon:SetPos(self:GetPos() + self:GetUp()*40 + self:GetForward()*-25)
	harpoon:SetAngles((self:GetAimVector():GetNormal()):Angle()) 	
	harpoon:SetOwner(self)
	self:SetNWEntity("DBDSlinger_HarpoonEnt",harpoon)
	harpoon:SetPhysicsAttacker(self)
	harpoon:Spawn()
	harpoon:Activate()

	constraint.NoCollide(self,harpoon,0,0)
	
	local phys = harpoon:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()


	local DistanceAdd =  250 + self:GetPos():Distance(Enemy:GetPos())*999999999999
	local DistanceAddSprint =  250 + self:GetPos():Distance(Enemy:GetPos())*50
	local DistAddUp = self:GetPos():Distance(Enemy:GetPos())*0.033
	local DirAim = self:GetAimVector():GetNormal()*DistanceAdd
	local Dir =  self:GetAimVector()
	local DirPlayerLeft  = self:GetAimVector() + self:GetRight()*0.042
	local DirPlayerRight  = self:GetAimVector() + self:GetRight()*-0.042
	local DirPlayerLeftSprint = self:GetAimVector() + self:GetRight()*math.random(0.044,0.065)
	local DirPlayerRightSprint  = self:GetAimVector() + self:GetRight()*math.random(-0.044,-0.065)

	if Enemy:IsNextBot() || Enemy:IsNPC() then
	phys:SetVelocity( DirAim*10 )
	phys:AddVelocity( self:GetUp()*DistAddUp)
	end
	
	if Enemy:IsPlayer() then
	local ply = Enemy
	
		if ply:Crouching() then
		harpoon:SetPos(harpoon:GetPos() + harpoon:GetUp()*-33)
		end
	
	local dist = math.min(math.random(7,12),self:GetPos():Distance(ply:GetPos())*0.025)
	local multi = math.random(8,11)*0.01
	local vel = ply:GetVelocity()*multi
	local displacement = vel*dist
	phys:SetVelocity(Dir*DistanceAdd )
	phys:AddVelocity( self:GetUp()*DistAddUp + Vector(displacement.x,displacement.y,displacement.z*0.5))
	end


	end
 
	end
end
------------------------------------------------   
function ENT:CreateharpoonEntityPossessed() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local attachpos = self:LookupAttachment( "ChainSpawn" )
	local attachment = self:GetAttachment(attachpos)
	self.Harpoon = ents.Create("obj_dbd_harpoon")
	local harpoon = self.Harpoon
	harpoon:SetPos(attachment.Pos)
	harpoon:SetAngles((self:GetAimVector():GetNormal()):Angle())
	self:SetNWEntity("DBDSlinger_HarpoonEnt",harpoon)
	harpoon:SetOwner(self)
	harpoon:SetPhysicsAttacker(self)
	harpoon:Spawn()
	harpoon:Activate()
	constraint.NoCollide(self:GetPossessor(),harpoon,0,0)
	constraint.NoCollide(self,harpoon,0,0)
	constraint.NoCollide(self.WeaponModel,harpoon,0,0)
	local phys = harpoon:GetPhysicsObject()
	if IsValid(phys) then
	phys:Wake()
	local trace = self:PossessorTrace().HitPos + self:PossessorTrace().Normal

	local ang = (trace - self:PossessorView())
	phys:SetAngles(ang:Angle() + Angle(self:GetForward()*0.5)) 
	phys:SetVelocity(harpoon:GetForward()*2500)
	phys:AddVelocity( self:GetUp()*-15 )	
	end
	end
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
------------------------------------------------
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
	if !self.Aiming and !self.Reeling and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self.OpenCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/deathslinger/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self:DoAttack()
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
	self:EmitSound("dbd/deathslinger/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self:EndReel()
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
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
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoAttack() 
	self:DoPropDamage()
	self:EmitSound("dbd/deathslinger/swing"..math.random(1,3)..".mp3",80,100)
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
	self:DoImpactSound()
	self:DoAttack()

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
	
	self.ImpactSoundCD = CurTime() + 1
	self:EmitSound("dbd/deathslinger/impact"..math.random(1,5)..".wav",70,100)
	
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
	self.OpenCD = CurTime() + 3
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
	self:EndReel()
	self.ReloadCD = CurTime() + 2.8

	
	end
end
------------------------------------------------
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/deathslinger/stun"..math.random(1,2)..".wav" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 3
	self.StunSound = CreateSound( self, "dbd/deathslinger/stun"..math.random(3,4)..".wav" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
	
	if self.StunSet == 3 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/deathslinger/stun"..math.random(5,7)..".wav" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------
function ENT:DoLaugh()
	if self.LaughSet == 1 and CurTime() > self.LaughSoundCD then
	
	self:Custom_StopSound(self.LaughSound)
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 2
	self.LaughSound = CreateSound( self, "dbd/deathslinger/laugh"..math.random(1,2)..".wav" )
	self.LaughSound:SetSoundLevel(75)
	self.LaughSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self:Custom_StopSound(self.BreathSound)

	end


	if self.LaughSet == 2 and CurTime() > self.LaughSoundCD then
	
	self:Custom_StopSound(self.LaughSound)
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 3
	self.LaughSound = CreateSound( self, "dbd/deathslinger/laugh"..math.random(3,4)..".wav" )
	self.LaughSound:SetSoundLevel(75)
	self.LaughSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self:Custom_StopSound(self.BreathSound)
	
	end	
	
	if self.LaughSet == 3 and CurTime() > self.LaughSoundCD then
	
	self:Custom_StopSound(self.LaughSound)
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 1
	self.LaughSound = CreateSound( self, "dbd/deathslinger/laugh"..math.random(5,7)..".wav" )
	self.LaughSound:SetSoundLevel(75)
	self.LaughSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self:Custom_StopSound(self.BreathSound)
	
	end	
end
------------------------------------------------
function ENT:DoAttack()
	if self.AttackSet == 1 and CurTime() > self.AttackSoundCD then
	
	self:Custom_StopSound(self.AttackSound)
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = 2
	self.AttackSound = CreateSound( self, "dbd/deathslinger/grunt"..math.random(1,2)..".wav" )
	self.AttackSound:SetSoundLevel(75)
	self.AttackSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self.LaughSoundCD = CurTime() + 0.5
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.BreathSound)

	end


	if self.AttackSet == 2 and CurTime() > self.AttackSoundCD then
	
	self:Custom_StopSound(self.AttackSound)
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = 3
	self.AttackSound = CreateSound( self, "dbd/deathslinger/grunt"..math.random(3,4)..".wav" )
	self.AttackSound:SetSoundLevel(75)
	self.AttackSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self.LaughSoundCD = CurTime() + 0.5
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.BreathSound)
	
	end	
	
	if self.AttackSet == 3 and CurTime() > self.AttackSoundCD then
	
	self:Custom_StopSound(self.AttackSound)
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = 1
	self.AttackSound = CreateSound( self, "dbd/deathslinger/grunt"..math.random(5,7)..".wav" )
	self.AttackSound:SetSoundLevel(75)
	self.AttackSound:PlayEx(1,100)
	self.BreathCD = CurTime() + 3
	self.LaughSoundCD = CurTime() + 0.5
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.BreathSound)
	
	end	
end
------------------------------------------------
function ENT:DoEffort()

end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:EndReel()
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[JUMP (Default : Spacebar)] to jump")
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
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
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.AttackSound)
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