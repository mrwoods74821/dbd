if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Singularity"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/singularity_ref.mdl"}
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
ENT.LastWanderPos = Vector(0,0,0)


ENT.TeleportEffect = false
ENT.OCEffect = false

ENT.EffectCD = 0

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDSINGULARITY"}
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

ENT.Aiming = false
ENT.Scouting = false
ENT.Transing = false
ENT.Fired = false

ENT.MaxPods = 15
ENT.Pods = 15

ENT.TeleportCD = 0
ENT.TransitTime = 0
ENT.RadLineCD = 0
ENT.AimCD = 0
ENT.AIAimCD = 0
ENT.ShootCD = 0
ENT.ScoutCD = 0

ENT.ScoutTimeDecr = 0 --- subtract this amount from the AI Cooldown amount when placing pods to increase the chances it enters scout mode the more pods it places

ENT.OverClocked = false
ENT.OverClockDur = 0
ENT.OverClockTime = 7
ENT.OCSpeedAdd = 0
ENT.OCSpeedD = 100
ENT.OCDmgAdd = 10
ENT.OCDmg = 0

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

ENT.StepVolume = 1
ENT.StepSoundL = nil
ENT.StepSoundR = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.ScoutSound = nil

ENT.ImpactSoundCD = 0


ENT.StunSound = nil
ENT.StunSoundCD = 0
ENT.StunSoundTbl = {}

ENT.DestroySound = nil
ENT.DestroySoundCD = 0
ENT.DestroySoundTbl = {}

ENT.KillSound = nil
ENT.KillSoundCD = 0
ENT.KillSoundTbl = {}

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
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and self.StuckCharges < 25 and !self.Scouting then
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
	local gate = self:GetNWEntity('DBDSingu_CurPod',nil)
	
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
	self.MeleeCD = CurTime() + 1
	self.AimCD = CurTime() + 1
	self.ScoutCD = CurTime() + math.random(12,16)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.LastWanderPos = self:GetPos()
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)

	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()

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
	
	self.MeleeDamage = Creator:GetInfoNum( "dbd_singularity_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_singularity_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_singularity_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_singularity_speed", 1 )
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

	self.OCSpeedD = Creator:GetInfoNum( "dbd_singularity_ocspeedadd", 1 )
	self.OCDmgAdd = Creator:GetInfoNum( "dbd_singularity_ocdmgadd", 1 )
	self.Pods = Creator:GetInfoNum( "dbd_singularity_pods", 1 )
	self.MaxPods = Creator:GetInfoNum( "dbd_singularity_pods", 1 )
	self.OverClockTime = Creator:GetInfoNum( "dbd_singularity_octime", 1 )

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_singularity_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_singularity_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_singularity_randomc", 1 ) == 1 then
		local mdltbl = {
			"models/dbd/singularity_ref.mdl",
			"models/dbd/singularity_skin2.mdl"
 
		}
		self:SetModel(table.Random(mdltbl))
	else 
		self:SetModel(Creator:GetInfo( "dbd_singularity_skin", 1 ))
	end

	self:SetCollisionBounds(
		Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
		Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
	)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)

    if event == "DBD.RightLeg" then
		self:Custom_StopSound(self.StepSoundR)
	   local filter = RecipientFilter()
	   filter:AddAllPlayers()
	   self.StepSoundR = CreateSound(self,"dbd/singularity/leg_metal_"..math.random(1,2)..".mp3",filter)
	   self.StepSoundR:SetSoundLevel(95)
	   
	   self.StepSoundR:PlayEx(self.StepVolume,100)
   end

    if event == "DBD.LeftLeg" then
		self:Custom_StopSound(self.StepSoundL)
	   local filter = RecipientFilter()
	   filter:AddAllPlayers()
	   self.StepSoundL = CreateSound(self,"dbd/singularity/leg_metal_"..math.random(3,5)..".mp3",filter)
	   self.StepSoundL:SetSoundLevel(95)
	   
	   self.StepSoundL:PlayEx(self.StepVolume,105)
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
function ENT:FYShuffle( tInput ) ------ taken from hjpotter92's reply on stackoverflow
    local tReturn = {}
    for i = #tInput, 1, -1 do
        local j = math.random(i)
        tInput[i], tInput[j] = tInput[j], tInput[i]
        table.insert(tReturn, tInput[i])
    end

    return tReturn

end 
------------------------------------------------    
function ENT:DoStunSound()
	if CurTime() > self.StunSoundCD then
		self:EmitSound("dbd/singularity/power/scout_"..math.random(1,5)..".mp3",75,100)
	------------ handle table ------------------
	local count = table.Count(self.StunSoundTbl)
	if count == 0 then
	self:CreateStunSoundTbl()
	end
	
	local picked = table.maxn(self.StunSoundTbl)
	local sound = self.StunSoundTbl[picked]
	table.remove( self.StunSoundTbl )
	
	------------- play sound --------------------
	self.StunSoundCD = CurTime() + math.random(3,5)
	self.StunSound = CreateSound( self, sound )
	self.StunSound:SetSoundLevel(100) 
	self.StunSound:PlayEx(1,100)

	end
end
--------------------------------------------------------------------
function ENT:CreateStunSoundTbl()
	self.StunSoundTbl = {}
	for count = 1, 11, 1 do
	table.insert(self.StunSoundTbl, "dbd/singularity/voice/stun_"..count..".mp3")
	end
	self:FYShuffle(self.StunSoundTbl)
	
end
------------------------------------------------    
function ENT:DoDestroySound()
	if CurTime() > self.DestroySoundCD then
		
	------------ handle table ------------------
	local count = table.Count(self.DestroySoundTbl)
	if count == 0 then
	self:CreateDestroySoundTbl()
	end
	
	local picked = table.maxn(self.DestroySoundTbl)
	local sound = self.DestroySoundTbl[picked]
	table.remove( self.DestroySoundTbl )
	
	------------- play sound --------------------
	self.DestroySoundCD = CurTime() + math.random(2,3)
	self.DestroySound = CreateSound( self, sound )
	self.DestroySound:SetSoundLevel(100) 
	self.DestroySound:PlayEx(1,100)

	end
end
--------------------------------------------------------------------
function ENT:CreateDestroySoundTbl()
	self.DestroySoundTbl = {}
	for count = 1, 10, 1 do
	table.insert(self.DestroySoundTbl, "dbd/singularity/voice/destroy_"..count..".mp3")
	end
	self:FYShuffle(self.DestroySoundTbl)
	
end
------------------------------------------------    
function ENT:DoKillSound()
	if CurTime() > self.KillSoundCD then
		
	------------ handle table ------------------
	local count = table.Count(self.KillSoundTbl)
	if count == 0 then
	self:CreateKillSoundTbl()
	end
	
	local picked = table.maxn(self.KillSoundTbl)
	local sound = self.KillSoundTbl[picked]
	table.remove( self.KillSoundTbl )
	
	------------- play sound --------------------
	self.KillSoundCD = CurTime() + math.random(3,5)
	self.KillSound = CreateSound( self, sound )
	self.KillSound:SetSoundLevel(100) 
	self.KillSound:PlayEx(1,100)

	end
end
--------------------------------------------------------------------
function ENT:CreateKillSoundTbl()
	self.KillSoundTbl = {}
	for count = 1, 23, 1 do
	table.insert(self.KillSoundTbl, "dbd/singularity/voice/kill_"..count..".mp3")
	end
	self:FYShuffle(self.KillSoundTbl)
	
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

		if navmesh.IsLoaded then ----- a better way for patrolling which encourages the bot to go across the map rather than back and forth within a small area most of the time
			local allnavs = navmesh.GetAllNavAreas()
			local navtbl = {}

			for k,v in SortedPairs(allnavs,true) do -- start sorting all nav areas by distance from current position
				table.insert(navtbl,{Pos = v:GetCenter(), Distance = self:GetPos():Distance(v:GetCenter())})
			end

			table.SortByMember( navtbl, "Distance" ) ---- sort table to farthest points are at the top of the list

			local tcount = table.Count(navtbl) ----- count how many nav areas there are so the math.random doesnt go over
	
			local finalpos = navtbl[math.min(tcount,math.random(1,400))].Pos --- pick randomly between the 5 farthest nav points
			self:AddPatrolPos(finalpos)
			debugoverlay.Sphere( finalpos, 150, 10,Color( 255, 255, 255 ), true )
		end

		self.GiveUpPatrolCD = CurTime() + math.random(8,18)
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
		self.GiveUpPatrolCD = CurTime() + math.random(10,17)
		local ppos = tbl[1]:DrG_RandomPos(350,650)
		self:AddPatrolPos(ppos)
		 debugoverlay.Sphere(ppos, 25, 8, Color( 255, 125, 255 ),true )
		else
		self:AddPatrolPos(self:RandomPos(self.WanderDist))
		self.GiveUpPatrolCD = CurTime() + math.random(8,15)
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
	
	self.BreathCD = CurTime() + 1
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/singularity/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/singularity/breath"..math.random(4,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(3,4)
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
	self:DBDNetworkValues()
	self:SinguEffects()
	self:PossessorControls_NoAI()
	if !self:IsPossessed() and self.Scouting and CurTime() > self.AIAimCD and CurTime() > self.TransitTime then
		self:ExitScout()
		self:Custom_PlaySequence("K32_PowerWakeUp_Out")
	end
end
------------------------------------------------   
function ENT:SinguEffects()
	if self.TeleportEffect and CurTime() > self.EffectCD then
		self.EffectCD = CurTime() + 0.15
		ParticleEffectAttach( "singularity_teleportgoop", 4, self, 0 )

	end

	if self.OCEffect and CurTime() > self.EffectCD then
		self.EffectCD = CurTime() + 0.25
		ParticleEffectAttach( "singularity_overclockstatic", 4, self, 2 )
		ParticleEffectAttach( "singularity_overclockstatic", 4, self, 3 )
		ParticleEffectAttach( "singularity_overclockstatic", 4, self, 4 )
	end
end
------------------------------------------------
function ENT:PossessorControls_NoAI()
	if self.HasPower and self:IsPossessed() then

		if !self.Scouting then self:SetNWEntity('DBDSingu_CurPod',"") end

		local ply = self:GetPossessor()
		local m1down = ply:KeyDown(IN_ATTACK)
		local m2down = ply:KeyDown(IN_ATTACK2)
		local rdown = ply:KeyDown(IN_RELOAD)
		local transittime = CurTime() > self.TransitTime
		local shootcd = CurTime() > self.ShootCD
		local selpod = self:GetNWEntity('DBDSingu_SelPod')
		----------- Enter Scout -----------------

		if !self.Aiming and !self.OverClocked and shootcd and rdown and IsValid(selpod) and self:GetNWEntity('DBDSingu_CurPod',nil) != selpod then
			self.ShootCD = CurTime() + 1.4
			ply:SpectateEntity(selpod)
			self:SetNWEntity('DBDSingu_CurPod',selpod)
			self:SetNWInt('DBDPod_InfectCharges',0)
			ply:SetEyeAngles(selpod:GetAngles())
			self:EnterScout()
			self.TeleportCD = CurTime() + 0.1

			local ffilter = RecipientFilter()
			ffilter:RemoveAllPlayers()
			ffilter:AddPlayer(ply)
			self:Custom_StopSound(self.ScoutSound)
			self.ScoutSound = CreateSound(self,"dbd/singularity/pods/enter_"..math.random(1,5)..".mp3",ffilter)
			self.ScoutSound:SetSoundLevel(0)
			self.ScoutSound:PlayEx(0.5,100)
		end

		----------- Exit Scout -----------------

		if self.Scouting and shootcd and m2down then
			self.ShootCD = CurTime() + 0.5 
			
			self:ExitScout()
			self:Custom_PlaySequence("K32_PowerWakeUp_Out")
		end

	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	self:SetNWBool('DBDSing_Scouting',self.Scouting)
	self:SetNWBool('DBDSing_Aiming',self.Aiming)
	self:SetNWBool('DBDSing_Overclocked',self.OverClocked)
	self:SetNWInt('DBDSing_Pods',self.Pods)
	self:SetNWInt('DBDSing_DispCD',self.DisplayCD)
	-------------- Drone Select ----------------

	if !self.Aiming and self:IsPossessed() then
		
			local ftbl = {}
			local ply = self:GetPossessor()
			local startpos = self:GetShootPos() + self:GetUp()*10
			local endpos1 = startpos + ply:GetAimVector()*9999
			local curpod = self:GetNWEntity('DBDSingu_CurPod',nil)
			if self.Scouting and IsValid(curpod) then
			startpos =  self:GetPossessor():EyeAngles():Forward()*999999
			endpos1 = curpod:GetPos() + curpod:GetUp()*5
			end
			
			for k,ent in pairs(ents.GetAll()) do
			if ent:GetClass() != "dbd_biopod"  then
			table.insert(ftbl,ent)
			end
			end

		
			local trace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( ent:GetClass() == "dbd_biopod" ) end,
				mins = Vector( -66, -66, -66 ),
				maxs = Vector( 66, 66, 66 )
				})
				
				if trace.Entity != nil then
				self:SetNWEntity('DBDSingu_SelPod',trace.Entity)
				else
				self:SetNWEntity('DBDSingu_SelPod',nil)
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
	self:DoEnemyPoseParameters()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:AIPatrolAim()
	self:AIPatrolScout()
	self:AIChooseShootPositions()
	self:DoAimTransition()
	self:AICancelAim()
	self:DisableOverClock()
	self:OCDestroyDoors()
	self:PossessorControls()
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:PossessorControls()
	if self.HasPower and self:IsPossessed() then
		local ply = self:GetPossessor()
		local m1down = ply:KeyDown(IN_ATTACK)
		local m2down = ply:KeyDown(IN_ATTACK2)
		local rdown = ply:KeyDown(IN_RELOAD)
		local transittime = CurTime() > self.TransitTime
		local shootcd = CurTime() > self.ShootCD
		local selpod = self:GetNWEntity('DBDSingu_SelPod')
		---------- start aim --------
		if !self.IsKicking and !self:IsMeleeBusy() and !self.OverClocked and !self.Scouting and !self.Aiming and CurTime() > self.AimCD and transittime and m2down then
			self:AimBalls()
		end

		---------- end aim --------
		if !self.IsKicking and !self:IsMeleeBusy() and self.Aiming and CurTime() > self.AimCD and transittime and !m2down then
			self:ExitAim()
		end



		----------- Ball Shoot -----------------
		if self.Aiming then
			local ptrace = self:PossessorTrace()
			self:SetNWVector('DBDSingu_PosTrace',ptrace.HitPos)

				if ptrace.Entity then
					if ptrace.Entity:GetNWBool('DBDSingu_Infected',false) == true then
					self:SetNWBool('DBDSingu_ValidTarget',true)
				else
					self:SetNWBool('DBDSingu_ValidTarget',false)
				end
				end

				if ptrace.HitWorld then

					if  ptrace.HitSky ||  ptrace.HitTexture == "TOOLS/TOOLSSKYBOX" then
					self:SetNWBool('DBDSingu_ValidTarget',false)
					else
					self:SetNWBool('DBDSingu_ValidTarget',true)
					end

				end
		end

		if self.Aiming and transittime and m1down and shootcd then

			local startpos = self:GetShootPos() + self:GetUp()*10
			local endpos1 = startpos + ply:GetAimVector()*9999
			local ptrace = self:PossessorTrace()
		if ptrace.HitWorld then

			self:FirePod(ptrace.HitPos)	
			self.ShootCD = CurTime() + 0.5 
			
		else

		if ptrace.Entity then
			if ptrace.Entity:GetNWBool('DBDSingu_Infected',false) == true then
			self.ShootCD = CurTime() + 2
			self:DoProxyTeleport(ptrace.Entity)
			end 
		end

		end
	end

	end
end
------------------------------------------------
function ENT:OCDestroyDoors()
	if self.OverClocked and CurTime() > self.DoorCheckCD then
		self.DoorCheckCD = CurTime() + 0.25
		local doortbl = {
			prop_door_rotating = true,
			prop_door = true,
			func_door = true,
			func_door_rotating = true }

		for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*15,60)) do
			
		----- Overclock Auto destroy Door ----

			if doortbl[v:GetClass()] then
				timer.Simple(1,function() if IsValid(self) and CurTime() > self.DestroySoundCD then self:DoDestroySound() end end)
				local drprp = ents.Create("prop_physics")
				local cb = v:GetCollisionBounds()*0.5
				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()
				v:Remove()
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				timer.Simple(1,function() if IsValid(drprp) then drprp:Remove() end end)
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				
			end
		end
end

end
------------------------------------------------
function ENT:DisableOverClock()
	if self.OverClocked and !self:IsMeleeBusy() and CurTime() > self.OverClockDur then

		self.OverClocked = false
		self.OCEffect = false
		self:SetMoveSpeed(self.DefaultRunSpeed)
		self.OCDmg = 0
		self.OCSpeedAdd = 0
		self.RunAnimRate = 1
		self.WalkAnimRate = 1
	end
end
------------------------------------------------
function ENT:EnableOverClock()
	self.OverClockDur = CurTime() + self.OverClockTime
	self.OCDmg = self.OCDmgAdd
	self.OverClocked = true
	self.OCEffect = true
	self.OCSpeedAdd = self.OCSpeedD
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)

	if self.OCSpeedD >= 50 then
		self.RunAnimRate = 1.33
		self.WalkAnimRate = 1.33
	end

end
------------------------------------------------   
function ENT:ShouldScoutEnemy()

	if !self:HasEnemy() and CurTime() > self.ScoutCD and !self.Aiming then
		return true
	end

	if self:HasEnemy() and CurTime() > self.ScoutCD and !self.Aiming then
		local Enm = self:GetEnemy()

		if self:GetPos():Distance(Enm:GetPos()) > 420 and self:GetPos():Distance(Enm:GetPos()) < 5000 then
			return true
	end
end
end
------------------------------------------------   
function ENT:AIPatrolAim()
	if self.HasPower and !self:IsPossessed() and !self.OverClocked and !self.IsKicking and !self:IsMeleeBusy() and !self.Aiming and CurTime() > self.AimCD and CurTime() > self.AIAimCD and CurTime() > self.TransitTime and self:AINotNearBioPod(self:GetPos(),500) then
		
			if !self:HasEnemy() then
				self:AimBalls()
			else
				local Enm = self:GetEnemy()

				if self:GetPos():Distance(Enm:GetPos()) > 380 and self:GetPos():Distance(Enm:GetPos()) < 4500 then

						self:AimBalls()

				end
			
			end


	end

	if !self:IsPossessed() and self.Aiming and CurTime() > self.AIAimCD and CurTime() > self.TransitTime then
		self:ExitAim()
	end


end
------------------------------------------------   
function ENT:AIPatrolScout()
	if self.HasPower and !self:IsPossessed() and !self.OverClocked and !self.IsKicking and !self:IsMeleeBusy()  and self:ShouldScoutEnemy() and CurTime() > self.AimCD  then
		
			if !self:HasEnemy() then
				self:EnterScout()
			else
				local Enm = self:GetEnemy()

				if self:GetPos():Distance(Enm:GetPos()) > 380 and self:GetPos():Distance(Enm:GetPos()) < 4000 then
					self:EnterScout()
				end
			
			end


	end


end

------------------------------------------------
function ENT:AICancelAim()

	if self.Aiming and !self:IsPossessed() and self.Fired and CurTime() > self.TransitTime then
		self.Fired = false
		self:ExitAim()
	end
end
------------------------------------------------   
function ENT:AIChooseShootPositions()
	if !self:IsPossessed() and self.Aiming and CurTime() > self.TeleportCD and CurTime() > self.RadLineCD and CurTime() > self.ShootCD and CurTime() > self.TransitTime then

		if self:HasEnemy() and self:Visible(self:GetEnemy()) and self:GetEnemy():GetNWBool('DBDSingu_Infected') == true then
			self.TeleportCD = CurTime() + 5
			self:DoProxyTeleport(self:GetEnemy())

		else

		local radraceline = self:TraceLineRadial(1000,600,{start = self:GetPos() + self:GetUp()*math.random(80,133)})
		self.RadLineCD = CurTime() + 0.5
		local randbool = true
		local randnum = math.random(0,100)

		if randnum <= 50 then
		 randbool = true
		else
		 randbool = false
		end

		for i,x in RandomPairs(radraceline,randbool) do
		
		if radraceline[i].Hit and !radraceline[i].HitSky and self:GetPos():Distance(radraceline[i].HitPos) >= 100   and self:AINotNearBioPod(radraceline[i].HitPos,1000) and radraceline[i].HitNormal:Length() >= 1 and CurTime() > self.ShootCD then
		self.ShootCD = CurTime() + 1
		
			if isvector(radraceline[i].HitPos) then
				debugoverlay.Sphere(radraceline[i].HitPos,25,1,Color(255,255,255),true)
			self:FaceInstant(radraceline[i].HitPos)
			self:FirePod(radraceline[i].HitPos)
			end
		end
		end

	end

	end
end
------------------------------------------------   
function ENT:AINotNearBioPod(pos,dist)
	if table.Count(ents.FindByClass("dbd_biopod")) == 0 then return true end

	for k,v in pairs(ents.FindByClass("dbd_biopod")) do

		if pos:Distance(v:GetPos()) >= dist then
		return true

		else return false

		end

	end

end
------------------------------------------------   
function ENT:SetMoveSpeed(num)
	self.RunSpeed = num
	self.WalkSpeed = num
end
------------------------------------------------   
function ENT:EnterScout()
	if self.Scouting == false then
		self:Custom_PlaySequence("K32_PowerWakeUp_In")
		self:EmitSound("dbd/singularity/power/scout_"..math.random(1,5)..".mp3",75,100)
	end
	self:SetMoveSpeed(0)
	self.AIAimCD = CurTime() + 2.5
	self.TeleportCD = CurTime() + 1.5
	self.Scouting = true
	
	self.IdleAnimation = ACT_IDLE_AIM_RELAXED
	self.PossessionMovement = POSSESSION_MOVE_CUSTOM
	self:DisableAI()

end
------------------------------------------------   
function ENT:ExitScout()

	if self.Scouting then
		self:EmitSound("dbd/singularity/power/scout_"..math.random(1,5)..".mp3",75,100)
		self.AimCD = CurTime() + 2
		self:SetMoveSpeed(self.DefaultRunSpeed)
		self.ScoutCD = CurTime() + math.max(2,(math.random(10,20) - self.ScoutTimeDecr))
		self.Scouting = false
		self.IdleAnimation =  ACT_IDLE
		self.PossessionMovement = POSSESSION_MOVE_8DIR
		self:EnableAI()
	end
end
------------------------------------------------   
function ENT:AimBalls()
		self:EmitSound("dbdsingu_chargeloop")
		self:EmitSound("dbdsingu_charge_start")
	self.TransitTime = CurTime() + 0.16
	self.TeleportCD = CurTime() + 1
	self.AIAimCD = CurTime() + math.random(3,5)
	self.Aiming = true
	self.Transing = true
	self.ShootCD = CurTime() + 0.1
	self:AddGesture(ACT_IDLE_AIM_STIMULATED,false)
	self:AddGesture(ACT_RANGE_ATTACK1_LOW,true)
	
end
------------------------------------------------
function ENT:DoAimTransition()
	if self.Transing and CurTime() > self.TransitTime then
		self.Transing = false
		self.TransitTime = CurTime() + 0.33
		
		self:RemoveGesture(ACT_RANGE_ATTACK2_LOW)
		self:RemoveGesture(ACT_RANGE_ATTACK1_LOW)
	end
end
------------------------------------------------   
function ENT:ExitAim()
	self:StopSound("dbdsingu_chargeloop")
	self:EmitSound("dbdsingu_charge_end")
	self.TransitTime = CurTime() + 0.1
	self.AimCD = CurTime() + 0.5
	self.AIAimCD = CurTime() + math.random(7,9)
	self.ScoutCD = CurTime() + 1 + math.max(0,(math.random(5,20) - self.ScoutTimeDecr))
	self.ShootCD = CurTime() + 0.5
	self.Aiming = false
	self.Transing = true
	self:RemoveGesture(ACT_IDLE_AIM_STIMULATED)
	self:AddGesture(ACT_RANGE_ATTACK2_LOW,false)
	
end
function ENT:RemoveOldestPod()
	if self.Pods == 0 then
		local psorttbl = {}
		for k,v in pairs(ents.FindByClass("dbd_biopod")) do
			if v:GetOwner() == self then
				table.insert(psorttbl,v:GetNWInt('DBDPod_Order',1),v)
			end
		end
		local pcount = table.Count(psorttbl)
		if IsValid(psorttbl[pcount]) then
			psorttbl[pcount]:DoRemoveSequence(false)
		end
	end
end
------------------------------------------------
function ENT:FirePod(hpos)
	self:EmitSound("dbdsingu_shoot_"..math.random(1,5))
	self.TransitTime = CurTime() + 0.4
	self.ScoutTimeDecr = math.min(20,self.ScoutTimeDecr + math.random(1,4))
	if self.ScoutTimeDecr == 20 then
		self.ScoutTimeDecr = math.random(0,7)
	end

	self.Fired = true
	
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,true)
	local proj = ents.Create("dbd_biopod_projectile")
	local angleadd = self:GetAngles()
	if self:IsPossessed() then 
		proj:SetPos(self:GetPos() + self:GetUp()*55 + self:GetRight()*-10)

		local angdown = 12

		if hpos:Distance(self:GetPos()) >= 250 then angdown = 7 end

		if hpos:Distance(self:GetPos()) >= 500 then angdown = 3 end

		if hpos:Distance(self:GetPos()) <= 100 then angdown = 24 end

		proj:SetAngles((hpos - self:GetPos() ):Angle() + Angle(angdown,0,0))

		
	else
		proj:SetPos(self:GetPos() + self:GetRight()*-33 + self:GetUp()*45)
		proj:SetAngles((hpos - self:GetPos() ):Angle())
	end

	proj:SetOwner(self)
	self:DeleteOnRemove(proj)
	proj:Spawn()
	proj:Activate()

end
------------------------------------------------
function ENT:DoProxyTeleport(ent)

		self:EnableOverClock()
		self.MeleeCD = CurTime() + 1.5
		self.DoorCheckCD = CurTime() + 1.5
		self.AimCD = CurTime() + 1.5
		self:ExitScout()
		self:CancelWipe()
		self:RemoveAllGestures()
		self:Custom_PlaySequence("Teleport_OUT")
		self:StopSound("dbdsingu_chargeloop")
		self:EmitSound("dbd/singularity/power/teleport_"..math.random(1,4)..".mp3",80,100)
		self:EmitSound("dbd/singularity/power/husk.mp3",80,100)

		self.TeleportEffect = true
		timer.Simple(1,function() if IsValid(self) then self.TeleportEffect = false end end)

		if navmesh.IsLoaded() then
			local pos = ent:DrG_RandomPos(0,50)
			local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
			if nav:IsValid() then
			self:SetPos(nav:GetRandomPoint( )) 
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
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and !self.Aiming and !self.Scouting and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)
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
    
    if !self.OverClocked and CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then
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
	if !self.OverClocked and CurTime() > self.DoorCheckCD  and !self.Aiming and !self.Scouting and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	local ktime1 = 0.85
	local ktime2 = 2
	self:Custom_PlaySequence("Destroy",1)
	self.DisplayCD = CurTime() + 2.5
	self.MeleeCD = CurTime() + 3
	v:Fire("Use")
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(ktime1,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	timer.Simple(ktime2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	timer.Simple(1,function() if IsValid(self) and CurTime() > self.DestroySoundCD then self:DoDestroySound() end end)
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
	self:EmitSound("dbd/singularity/wep/attack_"..math.random(1,5)..".mp3",80,100)
	self:EndMeleeAttack()
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and !self.Aiming and !self.Scouting and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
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
	self:EmitSound("dbd/singularity/wep/arm_"..math.random(1,5)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.1
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd + self.LungeSpeedAdd + self.BloodlustSpeedAdd*self.BloodLustLevel )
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
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:SetMoveSpeed(self.DefaultRunSpeed  + self.OCSpeedAdd)
	self:ResetBloodLust()
	self:EmitSound("dbd/singularity/wep/attack_"..math.random(1,5)..".mp3",80,100)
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
	if (self.WipeLimit || self.OverClocked) and  v:Health() > self.MeleeDamage then return true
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
	
	self:ResetBloodLust()
	self:EmitSound("dbd/singularity/wep/attack_"..math.random(1,5)..".mp3",80,100)
	self:SetMoveSpeed( self.DefaultRunSpeed - self.MeleeHitSpeedDecrease )
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
		self:EmitSound("dbd/singularity/wep/clean_blade_"..math.random(1,5)..".mp3",80,100)
		self:EmitSound("dbd/singularity/wep/clean_blood_"..math.random(1,5)..".mp3",80,100)
	end end)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage + self.OCDmg)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	if v:Health() <= 0 then
		timer.Simple(0.75,function() if IsValid(self) then self:DoKillSound() end end)
		end	
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then

		if self.OverClocked then
			self.RunAnimRate = 1.33
			self.WalkAnimRate = 1.33
		else
			self.RunAnimRate = 1
			self.WalkAnimRate = 1
		end

	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	self:SetMoveSpeed( self.DefaultRunSpeed + self.OCSpeedAdd)
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/singularity/wep/impact_"..math.random(1,9)..".mp3",80,100)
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
	if self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false and !self.OverClocked then
	local scdadd = math.max(0,math.Round(self.ScoutCD - CurTime(),0))
	self.StunCD = CurTime() + 6
	self.AimCD = CurTime() + 2
	self.DestroySoundCD = CurTime() + 2
	self.KillSoundCD = CurTime() + 2
	self.ScoutCD = CurTime() + scdadd + 2
	self.DisplayCD = CurTime() + 2
	self:StopSound("dbdsingu_chargeloop")
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveAllGestures()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:EmitSound("dbd/singularity/power/scout_"..math.random(1,5)..".mp3",75,100)
	timer.Simple(0.5,function() if IsValid(self) then self.KillSoundCD = CurTime() + 1 self:DoStunSound() end end)

	if self.Aiming then
		self:ExitAim()
		self:RemoveAllGestures()
	end

	if self.Scouting then
		self:ExitScout()
		self:RemoveAllGestures()
	end
	
	end
end
------------------------------------------------
function ENT:OnTakeDamage(dmg)
    self:SpotEntity(dmg:GetAttacker())
	if self.OverClocked then return math.Round(dmg:GetDamage()*0.5,0) end
  end
------------------------------------------------  
function ENT:OnPossessed() 
	self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)
	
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
	self:StopSound("dbdsingu_chargeloop")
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
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3

	if !self.IsWiping then
		self:SetMoveSpeed(self.DefaultRunSpeed + self.OCSpeedAdd)
	end
	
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