if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.PrintName = "The Plague"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/plague_ref.mdl"}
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
ENT.Factions = {"FACTION_DBDPLAGUE"}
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
ENT.Vomiting = false
ENT.Corrupted = false
ENT.Searching = false
ENT.SelectedFountain = nil
ENT.SearchCD = 0
ENT.DrinkCD = 0
ENT.CloseRangeCD = 0
ENT.DisplayCD = 0

ENT.EffectCD = 0
ENT.NoEnemyEndCD = 0
ENT.AIStartVomitDist = 700
ENT.AimVomitCD = 0
ENT.AIAimVomitCD = 0
ENT.AimDuration = 0
ENT.AimTime = 2

ENT.VomitDuration = 0
ENT.VomitTime = 3
ENT.VomitEnt = "plague_vilepurgedbd"
ENT.VomitCD = 0
ENT.VomitD = 1
ENT.CorruptD = 15

ENT.AimMoveMulti = 0.8
ENT.VomitMoveMulti = 0.8

ENT.CorruptTime = 0
ENT.CorruptDur = 30
ENT.SearchRadius = 1250


ENT.VomitCharges = 0
ENT.MaxVomitCharges = 100
ENT.VomitGainCD = 0 
ENT.VomitChargeGainRate = 0.1
ENT.VomitChargeGainAmount = 5
ENT.VomitDrainCD = 0
ENT.VomitDrainRate = 0.12
ENT.VomitDrainAmount = 3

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

ENT.SoundTbl_FootStep = {"dbd/shared/barefoot/concretestep1.wav","dbd/shared/barefoot/concretestep2.wav", "dbd/shared/barefoot/concretestep3.wav", "dbd/shared/barefoot/concretestep4.wav"}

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

ENT.ChargeCD = 0
ENT.ChargeSound = nil

ENT.VomitSound = nil

ENT.AttackSet = 1
ENT.AttackSoundCD = 0
ENT.AttackSound = nil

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

	self.SearchCD = CurTime() + 0.5
	self.CloseRangeCD = CurTime() + math.random(3,6)
	self:AvoidObstacles(false)
	self.AimVomitCD = CurTime() + 1
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_dynamic")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/plague_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()

	end end)
	
	self.VomitSound = CreateSound(self,"dbd/plague/vomitloop.wav")
	self.VomitSound:SetSoundLevel(80)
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_plague_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_plague_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_plague_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_plague_speed", 1 )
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
	
	self.SearchRadius = Creator:GetInfoNum( "dbd_plague_searchradius", 1 )
	self.CorruptDur = Creator:GetInfoNum( "dbd_plague_corruptduration", 1 )
	self.VomitD = Creator:GetInfoNum( "dbd_plague_viledamage", 1 )
	self.CorruptD = Creator:GetInfoNum( "dbd_plague_corruptdamage", 1 )
	
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_plague_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_plague_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_plague_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_plague_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_plague_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_plague_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_plague_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_plague_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_plague_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,3))
	self:SetBodygroup(1,math.random(0,3))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/plague_wep"..math.random(1,7)..".mdl")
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
	if !self:UsingPower() and self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and self.Aiming == false and self.Vomiting == false then
	
	self.BreathCD = CurTime() + math.random(4,5)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/plague/breath"..math.random(1,4)..".mp3" )
	self.BreathSound:SetSoundLevel(65)
	self.BreathSound:PlayEx(0.66,100)

	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and self.Aiming == false and self.Vomiting == false then
	self.BreathSound = CreateSound( self, "dbd/plague/breath"..math.random(5,9)..".mp3" )
	self.BreathCD = CurTime() + math.random(4,5)
	self.BreathSound:SetSoundLevel(65)	
	self.BreathSound:PlayEx(0.66,100)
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
	self:DBDNetwork_Values()
	self:CreateVomit()
	
	if self.Vomiting == true and self.VomitCharges != 0 and CurTime() > self.VomitDrainCD then 
	
	self.VomitDrainCD = CurTime() + self.VomitDrainRate
	self.VomitCharges = math.max(0, self.VomitCharges - self.VomitDrainAmount)
	
	end	 
end
------------------------------------------------
function ENT:DBDNetwork_Values()

	------- status -------

	self:SetNWBool('DBDPlague_Aiming',self.Aiming)
	self:SetNWBool('DBDPlague_Vomiting',self.Vomiting)
	self:SetNWBool('DBDPlague_Corrupt',self.Corrupted)
	self:SetNWInt('DBDPlague_DispCD',self.DisplayCD)
	
	self:SetNWInt('DBDPlague_VomitCharges',self.VomitCharges)
	self:SetNWInt('DBDPlague_MaxVomitCharges',self.MaxVomitCharges)
	
	----------- Purge Duration --------------
	if CurTime() < self.CorruptTime then
	local cd = math.Round(self.CorruptTime-CurTime(),0)
	self:SetNWInt('DBDPlague_PurgeTime',cd)
	else
	self:SetNWInt('DBDPlague_PurgeTime',0)
	end
	
	
	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Aiming and !self.Vomiting then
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
			for k,v in pairs(ents.FindInSphere(self:GetPos(),125)) do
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
	self:StartVomit()
	self:ForceEndVomitAI()
	self:SearchForFountain()
	self:DrinkFountain()
	self:CorruptParticles()
	self:GiveUpFountainifFar()
	self:PossessorVomitCode()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:CorruptPurgeTimer()
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	if self.Corrupted == true then
	self.VomitEnt = "plague_corruptpurgedbd"
	else
	self.VomitEnt = "plague_vilepurgedbd"
	end
	end 
	
	
	if self.HasPower == false and CurTime() > self.AimVomitCD then
	self.AimVomitCD = CurTime() + 1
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
function ENT:PossessorVomitCode() 
	if self:IsPossessed() then

	local ply = self:GetPossessor()
	
	
	if self.Aiming == false and !self.IsKicking and ply:KeyDown(IN_ATTACK2) and self.Vomiting == false and CurTime() > self.AimVomitCD then
	
	self:ChargeUp()
	end
	
	if self.Aiming == true and self.Vomiting == false and !ply:KeyDown(IN_ATTACK2) then
	
	if self.VomitCharges < self.MaxVomitCharges*0.25 then
	
	self:VomitEnd()
	
	else
	
	self:DoVomit()
	
	end
	end	

	
	if self.Aiming == true and self.Vomiting == false and ply:KeyDown(IN_ATTACK2) and self.VomitCharges != self.MaxVomitCharges and CurTime() > self.VomitGainCD then
	self.VomitGainCD = CurTime() + self.VomitChargeGainRate
	self.VomitCharges = math.min(self.MaxVomitCharges, self.VomitCharges + self.VomitChargeGainAmount)
	
	end	 
	
	if self.Aiming == true and self.Vomiting == false and ply:KeyDown(IN_ATTACK) and self.VomitCharges >= self.MaxVomitCharges*0.25 then
	self:VomitEnd()
	end	 
	

	
	if self.Vomiting == false and self.Aiming == false and self.Corrupted == false then 
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*45,45)) do if
	v:GetClass() == "plague_fountaindbd" and self:Visible(v) and !IsValid(v.Occupier) and v.CorruptReady == true then
	
	elseif self.Vomiting == false and self.Aiming == false then 	
	 
	end end

	
	end	
	
	if self.Vomiting == false and self.Aiming == false then 
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*45,45)) do if
	v:GetClass() == "plague_fountaindbd" and self:Visible(v) and !IsValid(v.Occupier) and v.CorruptReady == true and CurTime() > self.DrinkCD  then
	
	if ply:KeyPressed(IN_RELOAD) then
	local fountain = v
	self.DrinkCD = CurTime() + 1
	self.CorruptTime = CurTime() + self.CorruptDur + 1
	self.Corrupted = true 
	
	self:SetNemesis(nil)
	self.SelectedFountain = nil
	self:Custom_PlaySequence("Corruption",1)
	
	timer.Simple(0.5,function() if IsValid(self) and IsValid(fountain) then
	fountain:CleanCode() 
	end end)
	
	
	end
	end
	end

	
	end	
	
	if self.Vomiting == true and self.VomitCharges == 0 then
	self:VomitEnd()
	end
	
	end
end
------------------------------------------------
function ENT:GiveUpFountainifFar()
	if IsValid(self.SelectedFountain) and !self:IsPossessed() then
	
	local fountain = self.SelectedFountain
	
	if self:GetPos():Distance(fountain:GetPos()) > self.SearchRadius*2 then
	
	self.SearchCD = CurTime() + 2
	self.Searching = false
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	self.SelectedFountain = nil
	self:SetNemesis(nil)
	end
	end
end
------------------------------------------------
function ENT:CorruptParticles()
if self.Corrupted == true and CurTime() > self.EffectCD then ParticleEffectAttach( "plague_corruptparticles",4, self, 1 ) self.EffectCD = CurTime() + 0.5 end
end
------------------------------------------------   
function ENT:SearchForFountain()
	if self.Vomiting == false and !self:IsMeleeBusy() and self.Searching == false and self.Corrupted == false and self.HasPower == true and !self:IsPossessed() and !IsValid(self.SelectedFountain) and CurTime() > self.SearchCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.SearchRadius)) do if
	v:GetClass() == "plague_fountaindbd" and !self:HasNemesis() and v.Occupier != self and v.IsOccupied == false and v.CorruptReady == true then
	self.SelectedFountain = v
	self.SelectedFountain.IsOccupied = true
	self.SelectedFountain.Occupier = self
	self.SelectedFountain:SetOwner(self)
	self.SelectedFountain.IsOccupied = true
	self.SelectedFountain.Occupier = self
	self.Searching = true
	self:SetNemesis(v)

	if self.Vomiting == true then
	self:VomitEnd()
	
	else
	self:VomitEndStun()
	
	end
	
	end
	end
	end


	if IsValid(self:GetNemesis()) then
	self.SelectedFountain.Occupier = self
	self:SetNemesis(self:GetNemesis())
	self:FollowPath(self:GetNemesis())

	end


end
------------------------------------------------   
function ENT:DrinkFountain()
	if IsValid(self.SelectedFountain) and self.SelectedFountain.Occupier == self and !self:IsPossessed() and CurTime() > self.DrinkCD then
	local fountain = self.SelectedFountain
	if self:GetPos():Distance(fountain:GetPos()) < 100 then
	self.CorruptTime = CurTime() + self.CorruptDur + 1
	self.Corrupted = true 
	self.DrinkCD = CurTime() + 1
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	self:SetNemesis(nil)
	self.SelectedFountain = nil
	self:Custom_PlaySequence("Corruption",1)
	
	timer.Simple(0.5,function() if IsValid(self) and IsValid(fountain) then
	fountain:CleanCode() 
	end end)
	
	end
	end
	
end
------------------------------------------------   
function ENT:CorruptPurgeTimer()
	if CurTime() > self.CorruptTime and self.Corrupted == true then
	self:EndCorruption()
	
	end
end
------------------------------------------------   
function ENT:EndCorruption()
	self.Corrupted = false
	self.SearchCD = CurTime() + 10
	self.Searching = false
	self:SetNemesis(nil)
	
	if IsValid(self.SelectedFountain) then
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	self.SelectedFountain = nil
	end
end
------------------------------------------------   
function ENT:IsMeleeBusy() 
	if self.IsMeleeAttacking == true || self.IsWiping == true then
	return true else
	return false end
end
------------------------------------------------ 
function ENT:IsInRangePlague(Enemy)

	if Enemy:GetPos():Distance(self:GetPos()) < self.AIStartVomitDist and self:Visible(Enemy) and Enemy:GetClass() != "plague_fountaindbd" then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetClass() != "plague_fountaindbd" and Enemy:GetPos():Distance(self:GetPos()) > self.AIStartVomitDist then return true end
 

end
------------------------------------------------   
function ENT:PrepareAimCode() 
	if !self:IsPossessed() and !self:IsMeleeBusy() and self.HasPower == true and self.Vomiting == false and self.Aiming == false and self:HasEnemy() and CurTime() > self.AIAimVomitCD and CurTime() > self.AimVomitCD then
	
	local Enemy = self:GetEnemy() 
	
	if self:IsInRangePlague(Enemy) then
	
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	self:ChargeUp()
	
	end end end

end
------------------------------------------------   
function ENT:ChargeUp() 
	self.CanMelee = false
	self.Aiming = true
	self.VomitCharges = 0
	self:DoChargeSound()
	self.DisplayCD = CurTime() + self.AimTime + 0.5
	self.AimDuration = CurTime() + self.AimTime
	self.RunAnimation = ACT_RUN_PROTECTED
	self.WalkAnimation = ACT_RUN_PROTECTED
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.RunSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.AimMoveMulti
	self:Custom_StopSound(self.BreathSound)
end
------------------------------------------------   
function ENT:DoChargeSound() 
	if CurTime() > self.ChargeCD then
	
	self.ChargeSound = CreateSound(self,"dbd/plague/charge.mp3")
	self.ChargeSound:SetSoundLevel(80)
	self.ChargeSound:PlayEx(1,100)
	
	end

end
------------------------------------------------   
function ENT:UsingPower()
	if self.Aiming == true || self.Vomiting == true then
	return true
	end
end
------------------------------------------------   
function ENT:StartVomit()
	if self.Aiming == true and self.Vomiting == false and !self:IsPossessed() and CurTime() > self.AimDuration then
	self:DoVomit()
	end

end
------------------------------------------------   
function ENT:DoVomit() 
	self.VomitDuration = CurTime() + self.VomitTime
	self.MeleeCD = CurTime() + self.VomitTime
	self.Aiming = false
	self.Vomiting = true
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.RunSpeed = self.DefaultRunSpeed*self.VomitMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.VomitMoveMulti
	self.VomitSound:PlayEx(0.1,100)
end
------------------------------------------------   
function ENT:ForceEndVomitAI() 
	if self.Vomiting == true and !self:IsPossessed() and CurTime() > self.VomitDuration then
	
	self:VomitEnd()
	
	end
	
	if self.Vomiting == true and self:HasEnemy() then
	self.NoEnemyEndCD = CurTime() + 0.5
	end
	
	if self.Vomiting == true and !self:HasEnemy() and !self:IsPossessed() and CurTime() > self.NoEnemyEndCD then
	self:VomitEnd()
	end 

end
------------------------------------------------   
function ENT:VomitEnd() 
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	self.AimVomitCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1
	self.BreathCD = CurTime() + math.random(3,4)
	self.CloseRangeCD = CurTime() + math.random(5,10)
	self.DisplayCD = CurTime() + 1
	self.OpenCD = CurTime() + 1
	self.CanMelee = true
	self.Aiming = false
	self.Vomiting = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SPECIAL_ATTACK1) end end)
	self.VomitSound:Stop()
end
------------------------------------------------   
function ENT:VomitEndStun() 
	self.AimVomitCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.BreathCD = CurTime() + math.random(3,4)
	self.CanMelee = true
	self.Aiming = false
	self.Vomiting = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.VomitSound:Stop()
end
------------------------------------------------   
function ENT:CreateVomit() 
	if self:HasEnemy() and !self:IsPossessed() and self.Vomiting == true and CurTime() > self.VomitCD then
	self.VomitCD = CurTime() + 0.1
	self:CreateVomitEntity()
	
	end
	
	if self:IsPossessed() and self.Vomiting == true and CurTime() > self.VomitCD then
	self:CreateVomitEntityPossessed()
	end
end
------------------------------------------------   
function ENT:CreateVomitEntity() 

	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	
	
	local vomitent = ents.Create(self.VomitEnt)
	vomitent:SetPos(self:GetPos() + self:GetUp()*60 + self:GetForward()*6)
	vomitent:SetOwner(self)
	vomitent:SetPhysicsAttacker(self)
	vomitent.VomitD = self.VomitD
	vomitent.CorruptD = self.CorruptD
	constraint.NoCollide(vomitent,self,0,0) 
	constraint.NoCollide(self,vomitent,0,0)
	vomitent:Spawn()
	vomitent:Activate()


	local phys = vomitent:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()


	local DistanceAdd =  250 + self:GetPos():Distance(Enemy:GetPos())*999999999999
	local DistAddForward = self:GetPos():Distance(Enemy:GetPos())*0.75
	local DistAddUp = self:GetPos():Distance(Enemy:GetPos())*0.075
	local DirAim = self:GetAimVector()*DistanceAdd
	local Dir =  self:GetAimVector()
	local DirPlayerLeft  = self:GetAimVector() + self:GetRight()*0.06
	local DirPlayerRight  = self:GetAimVector() + self:GetRight()*-0.06
	local DirPlayerLeftSprint = self:GetAimVector()  + self:GetRight()*0.09
	local DirPlayerRightSprint  = self:GetAimVector() + self:GetRight()*-0.09

	if Enemy:IsNextBot() || Enemy:IsNPC() then
	phys:SetVelocity( DirAim*10 )
	phys:AddVelocity( self:GetUp()*DistAddUp)
	end
	
	if Enemy:IsPlayer() then
	local ply = Enemy
	phys:SetVelocity(Dir*DistanceAdd + self:GetForward()*DistAddForward )
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	
	if ply:KeyDown(IN_MOVELEFT) and !ply:KeyDown(IN_SPEED) and !ply:KeyDown(IN_MOVERIGHT) then
	
	phys:SetVelocity(DirPlayerLeft*DistanceAdd + self:GetForward()*DistAddForward )
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end
	
	if ply:KeyDown(IN_MOVERIGHT) and !ply:KeyDown(IN_SPEED) and !ply:KeyDown(IN_MOVELEFT) then
	phys:SetVelocity(DirPlayerRight*DistanceAdd + self:GetForward()*DistAddForward)
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end
	
	if ply:KeyDown(IN_MOVERIGHT) and ply:KeyDown(IN_MOVELEFT) and !ply:KeyDown(IN_SPEED) then
	phys:SetVelocity(Dir*DistanceAdd + self:GetForward()*DistAddForward)
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end
	
	if ply:KeyDown(IN_MOVERIGHT) and ply:KeyDown(IN_MOVELEFT) and ply:KeyDown(IN_SPEED) then
	phys:SetVelocity(Dir*DistanceAdd + self:GetForward()*DistAddForward)
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end
	
	if ply:KeyDown(IN_FORWARD) and !ply:KeyDown(IN_MOVELEFT) and !ply:KeyDown(IN_MOVERIGHT)then
	phys:SetVelocity(Dir*DistanceAdd + ply:GetForward()*DistanceAdd*math.random(0.08,0.12))
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end


	if ply:KeyDown(IN_SPEED) and ply:KeyDown(IN_MOVELEFT) and !ply:KeyDown(IN_MOVERIGHT) then
	phys:SetVelocity(DirPlayerLeftSprint*DistanceAdd + self:GetForward()*DistAddForward) 	
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)
	end
	
	if ply:KeyDown(IN_SPEED) and ply:KeyDown(IN_MOVERIGHT) and !ply:KeyDown(IN_MOVELEFT) then
	
	phys:SetVelocity(DirPlayerRightSprint*DistanceAdd + self:GetForward()*DistAddForward) 	
	phys:AddVelocity( self:GetUp()*DistAddUp*2 + self:GetForward()*DistAddUp)

	end
	end


	end
  phys:AddAngleVelocity( Vector(1000,0,0))
	end
end
------------------------------------------------   
function ENT:CreateVomitEntityPossessed() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local vomitent = ents.Create(self.VomitEnt)
	vomitent:SetPos(self:GetPos() + self:GetUp()*55 + self:GetForward()*10)
	vomitent:SetOwner(self)
	vomitent:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 	
	vomitent:SetPhysicsAttacker(self)
	vomitent.VomitD = self.VomitD
	vomitent.CorruptD = self.CorruptD
	constraint.NoCollide(self,vomitent,0,0)
	vomitent:Spawn()
	vomitent:Activate()
	
	
	local phys = vomitent:GetPhysicsObject()
	if IsValid(phys) then
	phys:Wake()
	local dist = self:PossessorTrace().HitPos
	phys:SetVelocity((dist - self:LocalToWorld(Vector(0,0,10)))*100 + self:GetUp()*25) 
	phys:AddVelocity( self:GetUp()*15 )	

	end
	phys:AddAngleVelocity( Vector(1000,0,0))
	end
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() and self.CanMelee == true then
	
	local ply = self:GetPossessor()

      if self.IsMeleeAttacking == false and self.IsKicking == false and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
    [85] = { sounds = "dirt",     volume = 0.4 },
    [68] = { sounds = "dirt",     volume = 0.4 },
    [67] = { sounds = "Concrete", volume = 0.25 },
    [84] = { sounds = "Concrete", volume = 0.25 },
    [77] = { sounds = "Metal",    volume = 0.4 },
    [87] = { sounds = "Wood",     volume = 0.4 },
    [89] = { sounds = "Glass",    volume = 0.4 },
    [75] = { sounds = "Snow",     volume = 0.4 }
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
        self.SoundTbl_FootStep = {"dbd/shared/barefoot/"..footstep.sounds.."_run_"..math.random(1,10)..".mp3"}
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

	for k,v in pairs(ents.FindInSphere(self:GetPos(),125)) do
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
	self.VomitCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("ForceOpen",1)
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
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/plague/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:DoAttackSound()
	self:EmitSound("dbd/plague/swing"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/plague/chain"..math.random(1,4)..".mp3",80,100)
	self:DoPropDamage()
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.IsMeleeAttacking == false and self.CanMelee == true and self.IsKicking == false and CurTime() > self.MeleeCD and CurTime() < self.AimVomitCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) and Enemy:GetClass() != "plague_fountaindbd" then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/plague/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.OpenCD = CurTime() + self.LungeTime
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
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
	self.IsWiping = true
	self:DoAttackSound()
	self:StopCustomSounds()
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:DoPropDamage()
	self:EmitSound("dbd/plague/swing"..math.random(1,3)..".mp3",80,100)
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
end
------------------------------------------------   
function ENT:DoAttackSound()

	if CurTime() > self.AttackSoundCD and self.AttackSet == 1 then
	self.AttackSoundCD = CurTime() + 1
	self.AttackSound = CreateSound(self,"dbd/plague/attack"..math.random(1,3)..".mp3")
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(0.9,100)
	self.AttackSet = 2
	self:EmitSound("dbd/plague/chain"..math.random(1,4)..".mp3",80,100)
	end
	
	if CurTime() > self.AttackSoundCD and self.AttackSet == 2 then
	self.AttackSoundCD = CurTime() + 1
	self.AttackSound = CreateSound(self,"dbd/plague/attack"..math.random(4,5)..".mp3")
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(0.9,100)
	self.AttackSet = 1
	self:EmitSound("dbd/plague/chain"..math.random(1,4)..".mp3",80,100)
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
	self:DoAttackSound()
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	self:EmitSound("dbd/plague/swing"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/plague/chain"..math.random(1,4)..".mp3",80,100)
	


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
	self:EmitSound("dbd/plague/impact"..math.random(1,3)..".mp3",70,100)
	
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
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self:StopCustomSounds()
	self:StunSoundCode()
	self:VomitEndStun()
	
	
	if IsValid(self.SelectedFountain) then
	self.SearchCD = CurTime() + 2
	self.Searching = false
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	self:SetNemesis(nil)
	self.SelectedFountain = nil
	end
	
	end
end
------------------------------------------------
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/plague/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1.25,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/plague/stun"..math.random(3,5)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1.25,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	if IsValid(self.SelectedFountain) then
	self.SearchCD = CurTime() + 2
	self.Searching = false
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	self:SetNemesis(nil)
	self.SelectedFountain = nil
	end
	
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
	self:StopCustomSounds()
	
	if self.SelectedFountain then
	self.SelectedFountain.IsOccupied = false
	self.SelectedFountain.Occupier = nil
	end
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.ChargeSound)
	self:Custom_StopSound(self.VomitSound)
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