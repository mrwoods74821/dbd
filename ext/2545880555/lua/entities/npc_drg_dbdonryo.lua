if not DrGBase then return end
ENT.Base = "drgbase_nextbot"
 
-- Misc --
ENT.PrintName = "The Onryo"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/onryo_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true 
ENT.RenderGroup = RENDERGROUP_BOTH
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
ENT.Factions = {"FACTION_DBDonryo"}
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
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Power --
ENT.Demanifested = false
ENT.Charging = false
ENT.Boosted = false
ENT.CanManifest = true
ENT.CanTeleport = true
ENT.TPSpeedBoostDur = 0
ENT.TPSpeedBoostTime = 6
ENT.TPSpeedBoostMulti = 1.5
ENT.ManifestRate = 1
ENT.DisplayCD = 0
ENT.MoriCD = 0
ENT.ManifestCD = 0
ENT.AIManifestCD = 0
ENT.ManifestCDAdd = 2
ENT.ManifestChargeCD = 0
ENT.ManifestChargeTime = 0
ENT.ManifestChargeFraction = 0
ENT.ManifestChargeDrainMultiplier = 0.2
ENT.RandomFadeCD = 0
ENT.PatrolManifestCD = 0
ENT.CloseRangeCD = 0
ENT.WeaponColor = Color(255, 255, 255)

ENT.TPCondRadius = 1200
ENT.TPCondAdd = 25

ENT.TeleportCD = 0
ENT.TeleportPatrolCD = 0
ENT.TeleportCDAdd = 0.1
ENT.TeleportCDAddAI = 3
ENT.EnemyTVTPDist = 500

ENT.BoostDur = 0.5
ENT.BoostTime = 0
ENT.BoostMulti = 1.5

ENT.Light = nil
ENT.LightBrightness = 4
ENT.LightDistance = 55
ENT.LightColor = Color(255, 255, 255)

ENT.VisibilityMeter = 0 ---- when meter is at 100, run certain actions, like teleport to tv by an enemy.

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

ENT.ImpactSoundCD = 0

ENT.PresenceSound = nil
ENT.PresenceSet = 1
ENT.PresenceSoundCD = 0

ENT.ChargeSound = nil
ENT.ChargeSet = 1
ENT.ChargeSoundCD = 0

-- Possession --
ENT.PossessionCrosshair = true

ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 25),
    distance = 100
  },
  {
    offset = Vector(12, 0,18),
    distance = 0,
    eyepos = false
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
	
	self.ManifestCD = CurTime() + 1
	self.TeleportPatrolCD = CurTime() + math.random(1,2)
	self.PatrolManifestCD = CurTime() + math.random(6,14)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_dynamic")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/onryo_wep.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	self.WeaponEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
	self.WeaponEnt:SetNoDraw(true)
	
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

		local lcolr = Creator:GetInfoNum( "dbd_onryo_lightcolor_r",255 )
		local lcolg = Creator:GetInfoNum( "dbd_onryo_lightcolor_g",255 )
		local lcolb = Creator:GetInfoNum( "dbd_onryo_lightcolor_b",255 )	
		
		self.LightColor = Color(lcolr,lcolg,lcolb,255)

	self.MeleeDamage = Creator:GetInfoNum( "dbd_onryo_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_onryo_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_onryo_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_onryo_speed", 1 )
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
	
	self.TPCondAdd = Creator:GetInfoNum( "dbd_onryo_tpcondadd", 1 )
	self.TPCondRadius = Creator:GetInfoNum( "dbd_onryo_tpcondradius", 1 )
	self.ManifestRate = Creator:GetInfoNum( "dbd_onryo_manifestrate", 1 )
	
	self:SetCosmeticsCreator(Creator)
	
	if Creator:GetInfoNum( "dbd_onryo_manifest", 1 ) == 0 then self.CanManifest = false else self.CanManifest = true  end

	if Creator:GetInfoNum( "dbd_onryo_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	if Creator:GetInfoNum( "dbd_onryo_teleport", 1 ) == 0 then self.CanTeleport = false else self.CanTeleport = true  end

	if IsValid(self.WeaponEnt) then
		local colr = Creator:GetInfoNum( "dbd_onryo_wepcolor_r",255 )
		local colg = Creator:GetInfoNum( "dbd_onryo_wepcolor_g",255 )
		local colb = Creator:GetInfoNum( "dbd_onryo_wepcolor_b",255 )
	self.WeaponEnt:SetColor(Color(colr,colg,colb,255))
	 
	end
	

	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
	
	

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)
	self.WeaponEnt:SetModel("models/dbd/wepmodels/onryo_wep.mdl")
	if Creator:GetInfoNum( "dbd_onryo_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_onryo_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_onryo_body", 1 ) - 1)
	else 

	self:SetBodygroup(0,math.random(0,4))
	self:SetBodygroup(1,math.random(0,4))
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" and self.Demanifested == false then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
    end
	
	if event == "DBD.RingFadeIn" then
	self:RingFadeIn()
	end
	
	if event == "DBD.RingFadeOut" then
	self:RingFadeOut()
	end
	
	if event == "DBD.RingRemove" then
	self.WeaponEnt:SetNoDraw(true)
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
	self:DBDNetworkValues()
	if self:HasEnemy() then
	self:EnemyVisibleMeter(self:GetEnemy())
	end
	

end
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	self:SetNWBool('DBDOnryo_Demanifested',self.Demanifested)
	
	--------------- cloak bar values ------------------------
	local chargeDur = self:GetNWInt('DBDOnryo_ChargeDur',1)
	if self.Charging then
		local remaining = math.max(0,self.ManifestChargeTime-CurTime())
		self.ManifestChargeFraction = (chargeDur > 0) and math.Clamp(1 - remaining / chargeDur, 0, 1) or 0
	else
		self.ManifestChargeFraction = math.Approach(self.ManifestChargeFraction or 0, 0, FrameTime() * self.ManifestChargeDrainMultiplier / math.max(chargeDur, 0.001))
	end
	local chargetime = math.Round((self.ManifestChargeFraction or 0) * chargeDur,1)
	self:SetNWBool('DBDOnryo_Charging',self.Charging)
	self:SetNWInt('DBDOnryo_ChargeTime',chargetime)
	self:SetNWInt('DBDOnryo_DispCD',self.DisplayCD)
	--------------------- cloak cooldown ------------------------------

	if CurTime() < self.ManifestCD then
	local cd = math.Round(self.ManifestCD-CurTime(),0)
	self:SetNWInt('DBDOnryo_ManifestCD',cd)
	else
	self:SetNWInt('DBDOnryo_ManifestCD',0)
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
			for k,v in pairs(ents.FindInSphere(self:GetPos(),125)) do
			if doortbl[v:GetClass()] || doortbl2[v:GetClass()] then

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
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:DecideManifestAI()
	self:FinishManifest()
	self:RandomFadeManifest()
	self:DecideTVTPEnemy()
	self:TeleportTVPatrol()
	self:DoInexplorableStareAI()
	self:DecideCloseDemanifestTPAI()
	self:PossessorPower()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	
	if !self:IsPossessed() and self.CanManifest == true and self:ManifestReady() and !self:IsMeleeBusy() and !self:HasEnemy() and self.Demanifested == false and CurTime() > self.PatrolManifestCD then
	self.PatrolManifestCD = CurTime() + math.random(6,14)
	self:ChargeManifest()
	end
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:IsViableEnemy(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	end
end
------------------------------------------------
function ENT:DoEnemyTracesCond(startpos,ply)
		local endpos2 = startpos + ply:GetAimVector()*550

		local tr = util.TraceLine( {
			start = startpos,
			endpos = endpos2,
			filter = self,
			mask = MASK_OPAQUE_AND_NPCS})
			
			local ent = tr.Entity
			if ent != nil then
			self:SetNWEntity('DBDOnryo_TargettedEnemy',ent)
			self:SetNWInt('DBDOnryo_PosEnemRel',self:Disposition(ent))
			end
	
end
------------------------------------------------   
function ENT:PossessorPower()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local startpos = self:GetShootPos() + self:GetUp()*10
	local endpos1 = startpos + ply:GetAimVector()*9999


	if self.CanManifest == true and self.Charging == false and CurTime() > self.ManifestCD and CurTime() > self.ManifestChargeCD and !self:IsMeleeBusy() and ply:KeyDown(IN_ATTACK2) then
	self:ChargeManifest()
	end
	
	if self.Charging == true and !ply:KeyDown(IN_ATTACK2) then
	self:CancelCharge()
	end
	

	--------------- Enemy Condemned Status ---------------
	
	self:DoEnemyTracesCond(startpos,ply)
	
	-------- Do Stare ------------
	local enemy = self:GetNWEntity('DBDOnryo_TargettedEnemy',nil)
	if !self:IsMeleeBusy() and self.Demanifested == false and CurTime() > self.MoriCD and ply:KeyDown(IN_RELOAD) then
		if IsValid(enemy) and enemy:GetNWInt('DBDOnryo_CondemnedProgress',0) == 100 and self:GetNWInt('DBDOnryo_PosEnemRel',4) == 1 then
		self:DoStareSequence(enemy)
		end
	end	

	-------------- TV Select ----------------

	if self.Demanifested == true and self.CanTeleport == true then
	
		local tbl = {}
		for k,v in pairs(ents.GetAll()) do
		if v:GetClass() != "dbdonryo_tv"  then
		table.insert(tbl,v)
		end
		end
	
		local tr = util.TraceLine( {
			start = startpos,
			endpos = endpos1,
			filter = tbl,
			ignoreworld = true,
			mask = MASK_OPAQUE_AND_NPCS })
		
			if tr.Entity != nil then
			self:SetNWEntity('DBDOnryo_TargettedTV',tr.Entity)
			else
			self:SetNWEntity('DBDOnryo_TargettedTV',nil)
			end
		
		---------- TV Teleport -------------
	
		local stv = self:GetNWEntity('DBDOnryo_TargettedTV',nil)
	
		if IsValid(stv) and stv:GetNWBool('DBDTV_TurnedOn',false) == true and self:TPReady() and ply:KeyDown(IN_RELOAD) then
			self.TeleportCD = CurTime() + 1
			self:Custom_PlaySequence("Tv_Teleport",1)
			timer.Simple(0.1,function() if IsValid(self) then
		
			self:DoTeleportSequence(stv:GetPos() + stv:GetForward()*50,stv:GetAngles(),stv)
			end end)
	
		end
	
	end
	
	end
end
------------------------------------------------
function ENT:ManifestReady()
	if self.CanManifest == true and !self:IsMeleeBusy() and self.Charging == false and CurTime() > self.ManifestCD and CurTime() > self.ManifestChargeCD and CurTime() > self.AIManifestCD then
	return true end
end
------------------------------------------------
function ENT:DecideCloseDemanifestTPAI()
end
------------------------------------------------
function ENT:DoInexplorableStareAI()
	if !self:IsMeleeBusy() and self:HasEnemy() and !self:IsPossessed() and CurTime() > self.MoriCD and self.Demanifested == false then
	local Enemy = self:GetEnemy()
	
	
	if Enemy:GetNWBool('DBD_BeingMoried',false) == false and Enemy:GetNWInt('DBDOnryo_CondemnedProgress',0) == 100 and self:EnemyVisible(Enemy) and self:GetPos():Distance(Enemy:GetPos()) < 300 then
	self:DoStareSequence(Enemy)
	end
	
	end
	
	if self:HasEnemy() and self:GetEnemy():GetNWBool('DBD_BeingMoried',false) == true then
	self:FaceInstant(self:GetEnemy())
	
	end
	
end
------------------------------------------------
function ENT:DoStareSequence(ent)
	self.MoriCD = CurTime() + 5
	self.MeleeCD = CurTime() + 4
	self.StunCD = CurTime() + 5
	self:PlaySequence("Stare",1)
	self:Custom_PlaySequence("Stare")
	ent:StareReaction(self)
	
			self.Light = ents.Create("light_dynamic")
			self.Light:SetKeyValue("brightness", self.LightBrightness)
			self.Light:SetKeyValue("distance", self.LightDistance)
			self.Light:SetLocalPos(self:GetPos() + self:GetForward()*20 + self:GetUp()*50)
			self.Light:SetLocalAngles(self:GetAngles())
			self.Light:Fire("Color", self.LightColor.r.." "..self.LightColor.g.." "..self.LightColor.b)
			self.Light:SetParent(self)
			self.Light:Spawn()
			self.Light:Activate()
			self.Light:Fire("TurnOn","",6)
			self:DeleteOnRemove(self.Light)
			
	timer.Simple(1,function() if IsValid(self) and IsValid(self.Light) then
	self.Light:Remove()
	
		if IsValid(ent) then
		ent:SetNWEntity('DBD_MoriCaller',nil)
		end
		
	end end)
	
	
	self:EmitSound("dbdonryo_stare")
end
------------------------------------------------
function ENT:TeleportTVPatrol()
	if CurTime() > self.TeleportPatrolCD and !self:IsPossessed() and !self:HasEnemy() and self:TPReady() then
	local tv = self:FindFarthestTV()
	
		if IsValid(tv) then
		self.TeleportCD = CurTime() + 1
		self:PlaySequence("Tv_Teleport",1)
		self:Custom_PlaySequence("Tv_Teleport",1)
		timer.Simple(0.1,function() if IsValid(self) then
		self:DoTeleportSequence(tv:GetPos() + tv:GetForward()*50,tv:GetAngles(),tv)
		self.TeleportPatrolCD = CurTime() + math.random(6,12)
		end end)
		
		end
		
		
	end
end
------------------------------------------------
function ENT:FindFarthestTV()
		local tvposes = {}
		for k,v in pairs(ents.FindByClass("dbdonryo_tv")) do
			if v:GetNWBool('DBDTV_TurnedOn',false) == true and self:GetPos():Distance(v:GetPos()) > 850 then
			tvinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = self:GetPos():Distance(v:GetPos())}
			table.insert(tvposes,tvinfo)
			
			table.SortByMember(tvposes, "Dist",function(a, b) return b > a end)
			end
		end
	if table.Count(tvposes) != 0 then
	return tvposes[table.Count(tvposes)].Ent
	end
end
------------------------------------------------
function ENT:DoTeleportSequence(pos,ang,ent)
	self.StuckDrainCD = CurTime() + 3
	local col = self:GetColor()
	self.DisplayCD = CurTime() + 3
	self:SetColor(Color(col.r,col.g,col.b,0))
	self:SetRenderFX(7)
	self.TeleportCD = CurTime() + 5
	self.ManifestCD = CurTime() + 2
	self.StuckCharges = 0
	self.ManifestCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1.5
	self.AIManifestCD = CurTime() + 2
	self.ManifestChargeCD = CurTime() + 2
	self:ResetBloodLust()
	
	self:SetPos(pos)
	self:SetAngles(ang)
	
		if self:IsPossessed() then
		self:GetPossessor():SetEyeAngles(ang)
		end
	
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TPCondRadius)) do
		if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then 
		v:AddCondemned(self.TPCondAdd)
		end
	end 
	
	timer.Simple(1.5,function() if IsValid(self) then
	self:Manifest()
	

	end end) 
	
	
	if IsValid(ent) then
	ent:DoTeleportEffect()
	end
	
	

	
end
------------------------------------------------
function ENT:SetMoveSpeed(speed)
	
	self.RunSpeed = speed
	self.WalkSpeed = speed

	if self.Boosted == true then
	self.Boosted = false
	end
end
------------------------------------------------   
function ENT:TPReady() 
	if self.CanTeleport == true and CurTime() > self.TeleportCD and self.Demanifested == true and self.Charging == false and !self:IsMeleeBusy() then
	return true
	end
end
------------------------------------------------
function ENT:FindNearbyEnemyTV(ent)
		local tvposes = {}
		if IsValid(ent) then
			for k,v in pairs(ents.FindByClass("dbdonryo_tv")) do
				if ent:GetPos():Distance(v:GetPos()) < self.EnemyTVTPDist and v:GetNWBool('DBDTV_TurnedOn',false) == true then
				tvinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = self:GetPos():Distance(v:GetPos())}
				table.insert(tvposes,tvinfo)
				table.SortByMember(tvposes, "Dist", function(a, b) return a > b end)
				end
			end
		
		if table.Count(tvposes) != 0 then
		return tvposes[1].Ent
		end
	end
end
------------------------------------------------  
function ENT:DecideTVTPEnemy() 
	if self:TPReady() and self:HasEnemy() then
	local Enemy = self:GetEnemy() 
	local tv = self:FindNearbyEnemyTV(Enemy)
	
	if IsValid(tv) and CurTime() > self.TeleportCD then
	
		if self:ValidTPEnemy(Enemy) || self.VisibilityMeter == 100 then
		self.TeleportCD = CurTime() + 1
		self:Custom_PlaySequence("Tv_Teleport",1)
		timer.Simple(0.1,function() if IsValid(self) then
		
		self:DoTeleportSequence(tv:GetPos() + tv:GetForward()*50,tv:GetAngles(),tv)
		end end)
		end
	end
	end
end
------------------------------------------------
function ENT:ValidTPEnemy(Enemy)
	if self:GetPos():Distance(Enemy:GetPos()) > 450 || CurTime() > self.CloseRangeCD then
	return true
	end
end
------------------------------------------------
function ENT:Demanifest()
	local col = self:GetColor()
	self:SetRenderFX(16)
	self:SetRenderMode(RENDERMODE_TRANSTEXTURE)
	self:SetColor(Color(col.r,col.g,col.b,75))
	self.Charging = false
	self.ManifestChargeFraction = 0
	self.ManifestCD = CurTime() + 1
	self.TeleportCD = CurTime() + self.TeleportCDAdd
	self.AIManifestCD = CurTime() + math.random(1,2)
	self:SetSkin(1)
	self:AddFlags(65536)
	self.Demanifested = true
	self.CanMelee = false
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_Undetectable',true)
	self:ResetBloodLust()
	self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
end
------------------------------------------------
function ENT:Manifest()
	local col = self:GetColor()
	self.CloseRangeCD = CurTime() + math.random(1,2)
	self:SetRenderMode(RENDERMODE_TRANSCOLOR)
	self:SetColor(Color(col.r,col.g,col.b,255))
	self.MoriCD = CurTime() + 1
	self.Charging = false
	self.ManifestCD = CurTime() + 1
	self.AIManifestCD = CurTime() + math.random(3,6)
	self:SetSkin(0)
	self:RemoveFlags(65536)
	self.Demanifested = false
	self.CanMelee = true
	self:SetRenderFX(0)
	self:SetNWBool('DBD_NoChase',false)
	self:SetNWBool('DBD_Undetectable',false)

	self:ResetBloodLust()
	self:SetCollisionGroup(COLLISION_GROUP_NPC)
	
	if self:IsStuckInEnemy() then
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then
	self.StuckCharges = 0
	self:SetPos(nav:GetRandomPoint())
	else return
	end 
	end
end
------------------------------------------------
function ENT:DoPresenceSound()
	if CurTime() > self.PresenceSoundCD then
		self:Custom_StopSound(self.PresenceSound)
		if self.PresenceSet == 1 and CurTime() > self.PresenceSoundCD then
	
		self.PresenceSoundCD = CurTime() + 1
		self.PresenceSet = 2
		self.PresenceSound = CreateSound( self, "dbd/onryo/presence"..math.random(1,3)..".mp3" )
		self.PresenceSound:PlayEx(0.25,100)
		self.PresenceSound:SetSoundLevel(80)
		end
		
		if self.PresenceSet == 2 and CurTime() > self.PresenceSoundCD then
	
		self.PresenceSoundCD = CurTime() + 1
		self.PresenceSet = 3
		self.PresenceSound = CreateSound( self, "dbd/onryo/presence"..math.random(4,6)..".mp3" )
		self.PresenceSound:PlayEx(0.25,100)
		self.PresenceSound:SetSoundLevel(80)
		end
		
		if self.PresenceSet == 3 and CurTime() > self.PresenceSoundCD then
	
		self.PresenceSoundCD = CurTime() + 1
		self.PresenceSet = 1
		self.PresenceSound = CreateSound( self, "dbd/onryo/presence"..math.random(7,9)..".mp3" )
		self.PresenceSound:PlayEx(0.25,100)
		self.PresenceSound:SetSoundLevel(80)
		end
	
	end
end
------------------------------------------------
function ENT:DoManifestSound()
	if CurTime() > self.ChargeSoundCD then
		self:Custom_StopSound(self.ChargeSound)
		
		if self.ChargeSet == 1 and CurTime() > self.ChargeSoundCD then
	
		self.ChargeSoundCD = CurTime() + 1
		self.ChargeSet = 2
		self.ChargeSound = CreateSound( self, "dbd/onryo/manifest1.mp3" )
		self.ChargeSound:PlayEx(0.5,100)
		self.ChargeSound:SetSoundLevel(80)
		end
		
		if self.ChargeSet == 2 and CurTime() > self.ChargeSoundCD then
	
		self.ChargeSoundCD = CurTime() + 1
		self.ChargeSet = 1
		self.ChargeSound = CreateSound( self, "dbd/onryo/manifest"..math.random(2,3)..".mp3" )
		self.ChargeSound:PlayEx(0.5,100)
		self.ChargeSound:SetSoundLevel(80)
		end		
	end
end
------------------------------------------------
function ENT:RandomFadeManifest()
local col = self:GetColor()
	if self.Demanifested == true and CurTime() > self.RandomFadeCD  then
	

		if col == Color(col.r,col.g,col.b,75) then
		self.RandomFadeCD = CurTime() + math.random(1,2)
		self:SetRenderFX(6)
		timer.Simple(0.5,function() if IsValid(self) and self.Demanifested == true then self:SetColor(Color(col.r,col.g,col.b,0)) end end)
		end
		
	if col == Color(col.r,col.g,col.b,0)then 
		self:DoPresenceSound()
		self.RandomFadeCD = CurTime() + math.random(3,5)
		self:SetRenderFX(8)
		timer.Simple(0.33,function() if IsValid(self) and self.Demanifested == true then self:SetColor(Color(col.r,col.g,col.b,75)) self:SetRenderFX(16) end end)
	end
		
	end
end
------------------------------------------------
function ENT:EnemyVisibleMeter(Enemy)
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	self.VisibilityMeter = math.max(0,self.VisibilityMeter - 1.5)
	else
	self.VisibilityMeter = math.min(100,self.VisibilityMeter + 1.5)
	end
end
------------------------------------------------
function ENT:EnemyVisible(Enemy)
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	return true
	end
end
------------------------------------------------   
function ENT:DecideManifestAI()
	
	if !self:IsMeleeBusy() and self:HasEnemy() and CurTime() > self.MeleeCD and self:ManifestReady() then
	
	local Enemy = self:GetEnemy()
	
			if self.Demanifested == true and self:GetPos():Distance(Enemy:GetPos()) < 250 then
			self:ChargeManifest()
			end

			if self.Demanifested == false then
				if self:GetPos():Distance(Enemy:GetPos()) > 850 || self.VisibilityMeter == 100 then
				self:ChargeManifest()
				end
			end
			
	end
end
------------------------------------------------   
function ENT:CancelCharge()
	self.Charging = false
	self.ManifestCD = CurTime() + 0.5
	self.ManifestChargeCD = CurTime() + 0.5
	self.MeleeCD = CurTime() + 1.33
	self:PlaySequence(1,100)
end
------------------------------------------------   
function ENT:ChargeManifest()
	self:DoManifestSound()
	self.Charging = true
	local duration = self:SequenceDuration(12)/self.ManifestRate
	self.DoorCheckCD = CurTime() + duration + 0.5
	self.ManifestCD = CurTime() + duration + 0.5
	self.DisplayCD = CurTime() + duration + 0.5
	self.MeleeCD = CurTime() + duration
	self.ManifestChargeTime = CurTime() + duration * (1 - math.Clamp(self.ManifestChargeFraction or 0, 0, 1))
	self:SetNWInt('DBDOnryo_ChargeDur',duration)
	self:SetNWInt('DBDOnryo_ManifestTime',duration + 0.15)
	self:PlaySequence("ManifestGesture",1)
end
------------------------------------------------   
function ENT:FinishManifest()
	if self.Charging == true and CurTime() > self.ManifestChargeTime then
	self.ManifestChargeCD = CurTime() + 1
	
	self.Charging = false
	self.ManifestChargeFraction = 0
	self.ManifestCD = CurTime() + self.ManifestCDAdd
	
	
		if self.Demanifested == true then
		self:Manifest()
		else
		self:Demanifest()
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
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true || self:IsClimbing() || self.Charging == true then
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
	v:Fire("Use") 
	self:Custom_PlaySequence("ForceOpen",1)
	self.DisplayCD = CurTime() + 3
	self:Custom_PlaySequence("ForceOpen",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.33,function() if IsValid(self) then self:EmitSound( "dbd/onryo/destroydoor.mp3", 80, 100, 1 ) end end)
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
				self.WeaponEnt:SetNoDraw(true)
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
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:EmitSound("dbd/onryo/attack"..math.random(1,8)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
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
	
	if Enemy:GetNWInt('DBDOnryo_CondemnedProgress',0) != 100 and Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self:EmitSound("dbd/onryo/arm"..math.random(1,2)..".mp3",80,100)
	self.IsMeleeAttacking = true
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self:SetMoveSpeed(self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel)
	self:SetMoveSpeed(self.RunSpeed + self.LungeSpeedAdd)
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
end
------------------------------------------------
function ENT:RingFadeIn()
	self.WeaponEnt:SetNoDraw(false)
	local value = 0
	local col = self.WeaponEnt:GetColor()
	local fadeintimer = timer.Create("FadeInTimer",0.00001,255,function() 
	value = math.min(125,value + 5)
	if IsValid(self.WeaponEnt) then self.WeaponEnt:SetColor(Color(col.r,col.g,col.b,value)) end
	if value == 125 and fadeintimer then fadeintimer.Destroy() end
	end)
end
------------------------------------------------
function ENT:RingFadeOut()
	local value2 = 125
	local col = self.WeaponEnt:GetColor()
	local fadeouttimer = timer.Create("FadeInTimer",0.00001,255,function() 
		value2 = math.max(0,value2 - 6)
	if IsValid(self.WeaponEnt) then self.WeaponEnt:SetColor(Color(col.r,col.g,col.b,value2)) end
	if value2 == 0 and fadeouttimer then fadeouttimer.Destroy() end
	end)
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
	self.OpenCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:ResetBloodLust()
	self:EmitSound("dbd/onryo/attack"..math.random(1,8)..".mp3",80,100)
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/onryo/impact"..math.random(1,3)..".mp3",80,100)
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
	self:EmitSound("dbd/onryo/attack"..math.random(1,8)..".mp3",80,100)
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + 1
	self.OpenCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	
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
function ENT:OnTakeDamage(dmg)
    self:SpotEntity(dmg:GetAttacker())
	if self.Demanifested == true || self.DoingMori == true then return 0 end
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

	if  self.Demanifested == false and self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false then
	self.StunCD = CurTime() + 6
	self.TeleportCD = CurTime() + 5
	self.OpenCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	self:PlaySequence("Stun",1)
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveGesture(ACT_MELEE_ATTACK2)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:SetMoveSpeed(self.DefaultRunSpeed)
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:CancelCharge()
	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSound = CreateSound( self, "dbd/onryo/stunned.mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(0.6,math.random(90,110))
	
	end
end
------------------------------------------------  
function ENT:OnPossessed() 
	self:SetMoveSpeed(self.DefaultRunSpeed)
	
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
