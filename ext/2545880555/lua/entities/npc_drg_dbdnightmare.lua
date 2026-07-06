if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.PrintName = "The Nightmare"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/nightmare_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.CollisionBounds = Vector(10, 10, 72)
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
ENT.Factions = {"FACTION_DBDNIGHTMARE"}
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

ENT.UseSnares = true
ENT.UseTP = true
ENT.UseDreamWorld = true

ENT.CreatingSnare = false
ENT.MinSnareDist = 125
ENT.SnareCheckCD = 0
ENT.SnareCDAdd = 2
ENT.SnareCD = 0
ENT.DisplayCD = 0
ENT.SnareLifeSpan = 140
ENT.SnareDamage = 15
ENT.SnareDreamDamage = 10
ENT.SnareDreamDuration = 60
ENT.SlowTime = 2.5
ENT.SlowTimeDream = 3.5
ENT.DreamDuration = 160


ENT.IsTeleporting = false
ENT.TeleportEffects = false
ENT.TeleportCD = 0
ENT.TeleportCDAdd = 20
ENT.TeleportDur = 0
ENT.TeleportChargeTime = 3
ENT.MinTPDist = 2000
ENT.MaxTPDist = 4500

ENT.MinDetectDist = 800

ENT.TPTarget = nil
ENT.TPanimrate = 1
ENT.TpDurMes = 0
ENT.TPMesCD = 0

ENT.BloodPool = nil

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

ENT.SoundTbl_FootStep = {"dbd/shared/concretestep1.mp3","dbd/shared/concretestep2.mp3", "dbd/shared/concretestep3.mp3", "dbd/shared/concretestep4.mp3"}

ENT.HasLullabye = false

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

ENT.ImpactCD = 0

ENT.LullabyeSound = nil
ENT.LullabyeFilter = nil
ENT.FilterCD = 0

ENT.TeleportSound = nil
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
    offset = Vector(8, 0, -1), 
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
	self.TeleportCD = CurTime() + self.TeleportCDAdd
	self.SnareCD = CurTime() + self.SnareCDAdd
	self.StunSet = math.random(1,2)

	self.TeleportSound = CreateSound(self,"dbd/nightmare/teleport.mp3")
	self.TeleportSound:SetSoundLevel(100)
	self.TeleportSound:PlayEx(0.33,100)
	self.TeleportSound:ChangeVolume(0)

	
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	timer.Simple(0.05,function() if IsValid(self) then 
	self:SetCustomStats()
	self:DoLullabye()
	end end)
end

function ENT:DoLullabye()
	if self.HasLullabye == true then
	self.LullabyeSound = CreateSound(self,"dbd/nightmare/lullabye.wav")
	self.LullabyeSound:SetSoundLevel(80)
	self.LullabyeSound:PlayEx(0.15,100)
	else return end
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_nightmare_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_nightmare_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_nightmare_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_nightmare_speed", 1 )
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
	
	self.SnareLifeSpan = Creator:GetInfoNum( "dbd_nightmare_snarelifetime", 1 )
	self.SnareDamage = Creator:GetInfoNum( "dbd_nightmare_snaredamage", 1 )
	self.SnareDreamDamage = Creator:GetInfoNum( "dbd_nightmare_snaredamageadd", 1 )
	self.SnareDreamDuration = Creator:GetInfoNum( "dbd_nightmare_snaredreamduration", 1 )
	self.SlowTime = Creator:GetInfoNum( "dbd_nightmare_snareslowtime", 1 )
	self.SlowTimeDream = Creator:GetInfoNum( "dbd_nightmare_snareslowtimedream", 1 )	
	self.SnareCDAdd = Creator:GetInfoNum( "dbd_nightmare_snarecd", 1 )
	self.TeleportCDAdd = Creator:GetInfoNum( "dbd_nightmare_teleportcd", 1 )	
	self.TeleportChargeTime = Creator:GetInfoNum( "dbd_nightmare_teleportchargetime", 1 )
	self.TPanimrate = Creator:GetInfoNum( "dbd_nightmare_teleportclimbrate", 1 )
	self.DreamDuration = Creator:GetInfoNum( "dbd_nightmare_dreamduration", 1 )
	
	self:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_nightmare_haslullabye", 1 ) == 0 then self.HasLullabye = false else self.HasLullabye = true end

	if Creator:GetInfoNum( "dbd_nightmare_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	if Creator:GetInfoNum( "dbd_nightmare_snares", 1 ) == 0 then self.UseSnares = false else self.UseSnares = true  end
	
	if Creator:GetInfoNum( "dbd_nightmare_teleport", 1 ) == 0 then self.UseTP = false else self.UseTP = true  end
	
	if Creator:GetInfoNum( "dbd_nightmare_dreamworld", 1 ) == 0 then self.UseDreamWorld = false else self.UseDreamWorld = true  end

	self.TeleportCD = CurTime() + self.TeleportCDAdd	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end 
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_nightmare_randomc", 1 ) == 0 then
	self:SetSkin(Creator:GetInfoNum( "dbd_nightmare_skin", 1 ))
	else 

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
	
	if event == "DBD.WipeClaw" then

	self:EmitSound("dbd/nightmare/blade"..math.random(1,4)..".mp3",75,100)
	end
	
	if event == "DBDLocker.OpenFast" then
	self:EmitSound("dbd/lockerent/open"..math.random(1,2)..".mp3",90,100)
	end
	if event == "DBDLocker.CloseFast" then
	self:EmitSound("dbd/lockerent/squeak"..math.random(1,2)..".mp3",90,100)
	end
	if event == "DBDLocker.Slam" then
	self:EmitSound("dbd/lockerent/nightmare_scrape.mp3",90,100)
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
	if self.IsKicking == false and self.SearchingLocker == true and self.IsTeleporting == false and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(6,8)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/nightmare/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:SetSoundLevel(80)
	self.BreathSound:PlayEx(0.5,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/nightmare/breath"..math.random(4,5)..".mp3" )
	self.BreathSound:SetSoundLevel(80)	
	self.BreathSound:PlayEx(0.5,100)
	self.BreathCD = CurTime() + math.random(6,8)
	self.BreathSet = 3
	
	end
	
	if self.BreathSet == 3 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/nightmare/breath"..math.random(6,7)..".mp3" )
	self.BreathSound:SetSoundLevel(80)	
	self.BreathSound:PlayEx(0.5,100)
	self.BreathCD = CurTime() + math.random(6,8)
	self.BreathSet = 1
	
	end
	
	
	
	end
end
------------------------------------------------   
function ENT:DoLaughCode() 
	if self.LaughSet == 1 and CurTime() > self.LaughSoundCD then
	
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 2
	self.LaughSound = CreateSound( self, "dbd/nightmare/laugh"..math.random(1,2)..".mp3" )
	self.LaughSound:SetSoundLevel(90)
	self.LaughSound:PlayEx(0.5,100)
	end
	
	if self.LaughSet == 2 and CurTime() > self.LaughSoundCD then
	
	self.LaughSoundCD = CurTime() + 1
	self.LaughSet = 1
	self.LaughSound = CreateSound( self, "dbd/nightmare/laugh"..math.random(3,5)..".mp3" )
	self.LaughSound:SetSoundLevel(90)
	self.LaughSound:PlayEx(0.5,100)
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
	if !self:IsAIDisabled() then
	

	self:FindDreamVictims()
	self:BloodPoolEffects()
	end
end
------------------------------------------------   
function ENT:DBDNetwork_Values()

	-------- Status ------------
	
	self:SetNWBool('DBDNightmare_Teleporting',self.IsTeleporting)
	self:SetNWInt('DBDNightmare_MaxTPDur',self.TeleportChargeTime)
	self:SetNWInt('DBDNightmare_MaxTPCD',self.TeleportCDAdd)
	self:SetNWInt('DBDNightmare_DispCD',self.DisplayCD)
	----------- Snare Cooldown --------------
	if CurTime() < self.SnareCD then
	local cd = math.Round(self.SnareCD-CurTime(),0)
	self:SetNWInt('DBDNightmare_SnareCD',cd)
	else
	self:SetNWInt('DBDNightmare_SnareCD',0)
	end
	
	----------- Teleport Cooldown --------------
	if CurTime() < self.TeleportCD then
	local cd = math.Round(self.TeleportCD-CurTime(),0)
	self:SetNWInt('DBDNightmare_TeleportCD',cd)
	else
	self:SetNWInt('DBDNightmare_TeleportCD',0)
	end
	
	----------- Teleport Timer --------------
	if self.IsTeleporting == true then
	local cd = math.Round(self.TeleportDur-CurTime(),2)
	self:SetNWInt('DBDNightmare_TeleportDur',cd)
	else
	self:SetNWInt('DBDNightmare_TeleportDur',0)
	end


	------------ Player Duck Detection ----------
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	if ply:KeyDown(IN_DUCK) then
	self:SetNWBool('DBDNightmare_Crouch',true)
	else
	self:SetNWBool('DBDNightmare_Crouch',false)
	end
	
	end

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
	self:CheckForNearbyDreamSnares()
	self:PrepareTP()
	self:TeleportNearVictim()	
	self:PossessorPower()
	self:StuckDetection()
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
	
	
	if !self:IsMeleeBusy() and self.IsTeleporting == false and self.UseSnares == true and CurTime() > self.SnareCD and ply:KeyDown(IN_ATTACK2) then
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.MinSnareDist)) do 
	if v.IsDBDItem == true and v:Visible(self) then 
	ply:PrintMessage(4,"Another DBD Item is nearby")
	return
	end end

	self:CreateDreamSnare()	
	end
	
	if !self:IsMeleeBusy() and self.IsTeleporting == false and self.IsKicking == false and CurTime() > self.TeleportCD and self.UseTP == true and ply:KeyDown(IN_RELOAD) then
	self.TeleportDur = CurTime() + self.TeleportChargeTime
	self.TPMesCD = CurTime() + 1 
	self.TpDurMes = self.TeleportChargeTime
	self.IsTeleporting = true
	self.CanMelee = false
	self.TeleportSound:ChangeVolume(0.5,0.25)
	self:AddGesture(ACT_ARM,false)
	timer.Simple(0.5,function() if IsValid(self) and self.IsTeleporting == true then
	self:RemoveGesture(ACT_ARM)
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	end end)
end
	
	
	if self.IsTeleporting == true and CurTime() > self.TeleportDur and ply:KeyDown(IN_RELOAD)then
		
		if IsValid(self.TPTarget) then
		self:DoTeleport(self.TPTarget:DrG_RandomPos(25,50))
		else
		self:DoTeleport(self:DrG_RandomPos(self.MinTPDist,self.MaxTPDist))
		end
		
	end
	
	if self.IsTeleporting == true and !ply:KeyDown(IN_RELOAD) then
	
	self:EndTP() 

	end
	
	end
end

------------------------------------------------   
function ENT:FindDreamVictims()
	if !self:HasEnemy() then
	
	for k,v in pairs(self:EnemiesInCone(210, 10000)) do
	
	if self:Disposition(v) == D_HT and !self:IsPossessed() and self:GetPos():Distance(v:GetPos()) < self.MinDetectDist and v:GetNWBool('DBDDreamWorld') == true then
	
	self:SpotEntity(v)
	
	end
	end
	end
end
------------------------------------------------
function ENT:BloodPoolEffects()
	if IsValid(self.BloodPool) and self.TeleportEffects == true then
	self.BloodPool:SetPos(self:GetPos())
	ParticleEffectAttach("nightmare_bloodsplatter_b",4,self,0) 
	
	end
	
	if self.TeleportEffects == true and CurTime() > self.EndTeleportEffectsTime then
	self.TeleportEffects = false
	end
	
end
------------------------------------------------   
function ENT:PrepareTP() 
	if self:IsTPViable() and CurTime() > self.TeleportCD and self.UseTP == true and !self:IsPossessed() and !self:IsMeleeBusy() and self.IsTeleporting == false and self.CreatingSnare == false then
	self.TeleportDur = CurTime() + self.TeleportChargeTime
	self.IsTeleporting = true
	self.CanMelee = false
	self.TeleportSound:ChangeVolume(0.5,0.25)
	self:AddGesture(ACT_ARM,false)
	timer.Simple(0.5,function() if IsValid(self) and self.IsTeleporting == true then
	self:RemoveGesture(ACT_ARM)
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	end end)
	
	
	end
end

function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end
------------------------------------------------   
function ENT:TeleportNearVictim()
	if self.IsTeleporting == true and CurTime() > self.TeleportDur then 

	local Ents = ents.GetAll()
	local tbl = {}
	for k,v in RandomPairs(Ents) do
	
	if self:IsViable(v) and self:Disposition(v) == D_HT and v:GetNWBool('DBDDreamWorld',false) == true and CurTime() > self.TeleportCD then
	self.TeleportCD = CurTime() + 1
	table.insert(tbl,Ents[ k ])
	
	local ent = tbl[ math.random( #tbl ) ]
	local pos = ent:GetPos()

	if self:HasEnemy() then
	self.TPTarget = self:GetEnemy()
	else
	self.TPTarget = v
	end


	end
	end
	end
	
	
	if IsValid(self.TPTarget) and self.IsTeleporting == true and CurTime() > self.TeleportDur and !self:IsPossessed() then
	local pos = self.TPTarget:DrG_RandomPos(25,50)
	self:DoTeleport(pos)

	end
	
	if !IsValid(self.TPTarget) and self.IsTeleporting == true and CurTime() > self.TeleportDur and !self:IsPossessed() then
	local posrand = self:DrG_RandomPos(self.MinTPDist,self.MaxTPDist)
	self:DoTeleport(posrand)

	end
end
------------------------------------------------   
function ENT:DoTeleport(pos)
	local duration = self:SequenceDuration(18)/self.TPanimrate
	self.TeleportEffects = true
	self.EndTeleportEffectsTime = CurTime() + duration
	self:Custom_PlaySequence("HuskClimb",self.TPanimrate)
	self.MeleeCD = CurTime() + duration + 0.25
	self.StunCD = CurTime() + duration + 0.25
	self.SnareCD = CurTime() + duration + 0.25
	self.DoorCheckCD = CurTime() + duration + 0.25
	self.TeleportCD = CurTime() + self.TeleportCDAdd
	self.IsTeleporting = false
	self.TPTarget = nil
	self:RemoveGesture(ACT_ARM)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:EmitSound("dbd/nightmare/husk.mp3",75,100)
	self.TeleportSound:ChangeVolume(0,0.25)
	self.BloodPool = ents.Create("prop_dynamic")
	self:DoLaughCode()
	self.BloodPool:SetModel("models/dbd/dream_snares.mdl")
	self.BloodPool:SetModelScale(0)
	self.BloodPool:SetModelScale(1.5,(self.TPanimrate))
	self.BloodPool:Spawn()
	timer.Simple(duration,function() if IsValid(self.BloodPool) then self.BloodPool:Remove() end end)
	
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then
	self:SetPos(nav:GetRandomPoint())
	else return
	end
	
end
------------------------------------------------   
function ENT:EndTP()
	self.SnareCD = CurTime() + self.SnareCDAdd
	self.IsTeleporting = false
	self.TPTarget = nil
	self:RemoveGesture(ACT_ARM)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self.TeleportSound:ChangeVolume(0,0.5)
end
------------------------------------------------   
function ENT:IsTPViable() 
	if !self:HasEnemy() then
	return true
	elseif self:HasEnemy() then
	
	local Enemy = self:GetEnemy()
	
	if Enemy:GetNWBool('DBDDreamWorld',false) == true and self:GetPos():Distance(Enemy:GetPos()) > self.MinTPDist*0.75 then
	return true
	end
	if Enemy:GetNWBool('DBDDreamWorld',false) == true and self:GetPos():Distance(Enemy:GetPos()) < self.MinTPDist*0.75 then
	return false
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckForNearbyDreamSnares()
	if CurTime() > self.SnareCheckCD and !self:IsPossessed() and !self:IsMeleeBusy() and self.UseSnares == true and self.IsTeleporting == false then
	self.SnareCheckCD = CurTime() + 1.25
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.MinSnareDist)) do 
	if v:GetClass() == "sent_nightmare_dreamsnare" and v:Visible(self) then 
	return
	end end

	self:CreateDreamSnare()	
end end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateDreamSnare()

	if CurTime() > self.SnareCD and !self:IsMeleeBusy() and self.IsTeleporting == false then
	self.MeleeCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1
	local tracepos = self:GetPos() + self:GetUp()*4
	local traceang = self:GetUp()*-30 + self:GetForward()*80
	local tracedata = {}
	tracedata.start = tracepos 
	tracedata.endpos = tracepos + (traceang*50)
	tracedata.filter = self
	local trace = util.TraceLine(tracedata)
	
	if trace.HitWorld then
	self.CreatingSnare = true
	self.SnareCD = CurTime() + self.SnareCDAdd
	self.DoorCheckCD = CurTime() + 0.5
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	self:SpawnDreamSnare(trace)
	timer.Simple(1.5,function() if IsValid(self) then self.CreatingSnare = false end end)
end end end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnDreamSnare(trace)
	local snare = ents.Create("sent_nightmare_dreamsnare")

	local ang = trace.HitNormal:Angle()
	ang.pitch = ang.pitch + 90
	local min = snare:OBBMins()
	self.SnareCD = CurTime() + self.SnareCDAdd
	snare:SetOwner(self)
	snare:SetPos( trace.HitPos - trace.HitNormal * min.z )
	snare:SetAngles(ang)
	snare.Lifespan = self.SnareLifeSpan
	snare.TriggerDamage = self.SnareDamage
	snare.DreamDamage = self.SnareDreamDamage
	snare.SlowTime = self.SlowTime
	snare.SlowTimeDream = self.SlowTimeDream
	snare.DreamDuration = self.SnareDreamDuration
	snare:Spawn()
	timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SPECIAL_ATTACK1) end end)

end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if self.IsKicking == false and !self:IsMeleeBusy() and self.IsTeleporting == false and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	local skin = v:GetSkin()
	local cb = v:GetCollisionBounds()*0.5
	self.MeleeCD = CurTime() + 3
	self.SnareCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound("dbd/lockerent/nightmare_scrape.mp3",math.random(90,110),100)  end end)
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
	self:EmitSound("dbd/nightmare/swing"..math.random(1,3)..".mp3",70,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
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
------------------------------------------------
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self:EmitSound("dbd/nightmare/knifearm"..math.random(1,3)..".mp3",80,100)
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
	self:DoPropDamage()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/nightmare/swing"..math.random(1,3)..".mp3",70,100)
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
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.SnareCD = CurTime() + self.SnareCDAdd + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/nightmare/swing"..math.random(1,3)..".mp3",70,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:ImpactSoundCode()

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

	if self.UseDreamWorld == true then

		v:EnterDreamWorld(self.DreamDuration)
		
	end

end
------------------------------------------------
function ENT:ImpactSoundCode()
	if CurTime() > self.ImpactCD then
	self:EmitSound("dbd/nightmare/slice"..math.random(1,3)..".mp3",70,100)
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
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:EndTP()
	self:Custom_StopSound(self.LaughSound)
	
	end
end
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/nightmare/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/nightmare/stun"..math.random(3,5)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:ConCommand("pp_sobel 0")
	ply:ConCommand("pp_colormod 0")	
	ply:SetNWBool('DBDDreamWorld',false) 

	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.LaughSound)
	self:Custom_StopSound(self.LullabyeSound)
	self:Custom_StopSound(self.TeleportSound)
	if IsValid(self.BloodPool) then self.BloodPool:Remove() end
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