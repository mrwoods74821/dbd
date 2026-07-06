if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.PrintName = "The Pig"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/pig_ref.mdl"}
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
ENT.Factions = {"FACTION_DBDpig"}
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

ENT.Crouched = false
ENT.Crouching = false
ENT.Ambushing = false
ENT.ShouldAmbushSound = true

ENT.AICrouchCD = 0
ENT.AICrouchCDAdd = 5 
ENT.DisplayCD = 0

ENT.CrouchCD = 0
ENT.CrouchDamageAdd = 25
ENT.CrouchSpeedMulti = 0.75

ENT.StartCrouchDistance = 400
ENT.EndCrouchDistance = 800 

ENT.DoAmbushDist = 350
ENT.AmbushCD = 0
ENT.AmbushSpeedMulti = 2.5
ENT.AmbushLungeTime = 0
ENT.AmbushTime = 3
ENT.AmbushPrepTime = 0

ENT.AmbushBleedEnemy = false

ENT.AmbushBleedReps = 5
ENT.AmbushBleedTimePerRep = 3
ENT.AmbushBleedDamage = 5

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

-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/concretestep1.wav","dbd/shared/concretestep2.wav", "dbd/shared/concretestep3.wav", "dbd/shared/concretestep4.wav"}

ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StepSound = nil
ENT.DefaultStepSoundLevel = 70
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil


ENT.AmbushVoice = nil
ENT.AmbushSound = nil

ENT.SwingSoundCD = 0
ENT.ImpactSoundCD = 0
ENT.WipeSoundCD = 0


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
	
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self.BreathSet = math.random(1,3)
	self.BreathCD = CurTime() + math.random(3,6)
	self.AICrouchCD = CurTime() + self.AICrouchCDAdd
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_pig_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_pig_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_pig_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_pig_speed", 1 )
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
	
	self.StartCrouchDistance = Creator:GetInfoNum( "dbd_pig_docrouchdistance", 1 )
	self.EndCrouchDistance = Creator:GetInfoNum( "dbd_pig_douncrouchdistance", 1 ) 
	self.DoAmbushDist = Creator:GetInfoNum( "dbd_pig_doambushdistance", 1 )
	self.CrouchDamageAdd = Creator:GetInfoNum( "dbd_pig_ambushdamageadd", 1 )
	self.CrouchSpeedMulti = Creator:GetInfoNum( "dbd_pig_crouchspeedmulti", 1 )
	self.AmbushSpeedMulti = Creator:GetInfoNum( "dbd_pig_ambushspeedmulti", 1 )
	self.AmbushTime = Creator:GetInfoNum( "dbd_pig_ambushtime", 1 )

	self.AmbushBleedReps = Creator:GetInfoNum( "dbd_pig_ambushbleedreps", 1 )
	self.AmbushBleedTimePerRep = Creator:GetInfoNum( "dbd_pig_ambushbleedtimeperrep", 1 )
	self.AmbushBleedDamage = Creator:GetInfoNum( "dbd_pig_ambushbleeddamage", 1 )

	self:SetCosmeticsCreator(Creator)
	
	self.AICrouchCD = self.AICrouchCD + self.AICrouchCDAdd
	
	if Creator:GetInfoNum( "dbd_pig_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_pig_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	if Creator:GetInfoNum( "dbd_pig_ambushbleedenemy", 1 ) == 0 then self.AmbushBleedEnemy = false else self.AmbushBleedEnemy = true  end
	
	if Creator:GetInfoNum( "dbd_pig_ambushnoise", 1 ) == 0 then self.ShouldAmbushSound = false else self.ShouldAmbushSound = true  end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_pig_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_pig_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_pig_body", 1 ) - 1)
	self:SetBodygroup(2,Creator:GetInfoNum( "dbd_pig_weapon", 1 ) - 1)
	else 

	self:SetBodygroup(0,math.random(0,3))
	self:SetBodygroup(1,math.random(0,3))
	self:SetBodygroup(2,math.random(0,3))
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
	
    if event == "DBD.HitBladeIn" then
       self:EmitSound("dbd/pig/hitbladein.mp3",70,100)
    end
	
    if event == "DBD.HitBladeOut" then
       self:EmitSound("dbd/pig/hitbladeout.mp3",70,100)
    end
	
    if event == "DBD.UnCrouchBlade" then
       self:EmitSound("dbd/pig/bladeendcrouch.mp3",70,100)
    end
	
    if event == "DBD.Wipe" then
		self:EmitSound("dbd/pig/clean"..math.random(1,3)..".mp3",70,100)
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
	if self.IsKicking == false and self.Ambushing == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
	
	self.BreathCD = CurTime() + math.random(5,7)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/pig/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:SetSoundLevel(55)
	self.BreathSound:PlayEx(0.65,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/pig/breath"..math.random(4,5)..".mp3" )
	self.BreathSound:SetSoundLevel(55)
	self.BreathSound:PlayEx(0.65,100)	
	self.BreathCD = CurTime() + math.random(5,7)
	self.BreathSet = 3
	
	end
	
	if self.BreathSet == 3 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/pig/breath"..math.random(6,7)..".mp3" )
	self.BreathSound:SetSoundLevel(55)	
	self.BreathSound:PlayEx(0.65,100)
	self.BreathCD = CurTime() + math.random(5,7)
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
function ENT:DBDNetwork_Values()

	------------ Status -------------
	
	self:SetNWBool('DBDPig_Crouched',self.Crouched)
	self:SetNWBool('DBDPig_Ambushing',self.Ambushing)
	self:SetNWInt('DBDPig_DispCD',self.DisplayCD)
	
	
	----------- Crouch Cooldown --------------
	if CurTime() < self.CrouchCD then
	local cd = math.Round(self.CrouchCD-CurTime(),0)
	self:SetNWInt('DBDPig_CrouchCD',cd)
	else
	self:SetNWInt('DBDPig_CrouchCD',0)
	end
	
	
	-------- Ambush bar ---------
	
	self:SetNWInt('DBDPig_AmbushPrepTime',self.AmbushPrepTime)
	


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
		if  door:GetClass() != "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_JUMP) and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and !self:IsMeleeBusy() and self.IsKicking == false then
			for k,v in pairs(ents.FindInSphere(self:GetPos(),111)) do
			if doortbl[v:GetClass()] || doortbl[v:GetClass()] then

			if self:IsDoorLocked(v) == false then
			
			if !self:DoorIsOpen(v) then
				
			v:Fire("Use",self,0,self,self)
			else
			v:Fire("Close",self,0,self,self)
			end
			
			
			else
			self.OpenCD = CurTime() + 3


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
	self:PatrolCrouchCode()
	self:SetStatusAnims()
	self:PrepareAmbush()
	self:DoAmbushDamage()
	self:DoAmbushMiss()
	self:DoCrouchUnCrouchEnemy()
	self:PossessorCrouch()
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
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if self.IsMeleeAttacking == false and CurTime() > self.MeleeCD and self.CanMelee == true and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
	end
end
------------------------------------------------   
function ENT:DoCrouchUnCrouchEnemy() 
	if self:HasEnemy() and !self:IsPossessed() and self.HasPower == true then
	
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.StartCrouchDistance and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist*2 and self.Crouched == false and CurTime() > self.CrouchCD and self.Ambushing == false and !self:MeleeBusy() then
	
	self:CrouchCode()
	
	end
	
	if Enemy:GetPos():Distance(self:GetPos()) > self.EndCrouchDistance and self.Crouched == true and CurTime() > self.CrouchCD and self.Ambushing == false and !self:MeleeBusy() then
	
	self:UnCrouchCode()
	
	end
	
	end
end
------------------------------------------------   
function ENT:SetStatusAnims() 

	if self.Crouched == false and self.Crouching == false and self.Ambushing == false and !self:MeleeBusy() then 
	
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	end
	
	if self.Crouched == true and self.Crouching == false and self.Ambushing == false and !self:MeleeBusy() then 
	
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
	self.IdleAnimation = ACT_IDLE_RELAXED
	self.RunSpeed = self.DefaultRunSpeed*self.CrouchSpeedMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.CrouchSpeedMulti
	end	
	
	if self.Ambushing == true and !self:MeleeBusy() then 
	
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed*self.AmbushSpeedMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.AmbushSpeedMulti
	end	
	


end
------------------------------------------------   
function ENT:PatrolCrouchCode() 
	if self.HasPower == true and !self:HasEnemy() and !self:IsPossessed() and !self:MeleeBusy() and self.Crouched == false and CurTime() > self.AICrouchCD and CurTime() > self.CrouchCD then
	self.AICrouchCD = CurTime() + self.AICrouchCDAdd
	self.CrouchCD = CurTime() + 3
	self:CrouchCode()
	end
end
------------------------------------------------   
function ENT:PossessorCrouch() 
	if self:IsPossessed() and self.HasPower == true then
	
	local ply = self:GetPossessor()
	
	if !self.IsKicking and ply:KeyDown(IN_ATTACK2) and CurTime() > self.CrouchCD and self.Crouched == true and self.Ambushing == false then
	self:UnCrouchCode()
	end

	if !self.IsKicking and ply:KeyDown(IN_ATTACK2) and CurTime() > self.CrouchCD and self.Crouched == false then
	self:CrouchCode()
	end 
	
	if !self.IsKicking and ply:KeyDown(IN_ATTACK) and CurTime() > self.AmbushCD and self.Crouched == true and self.Ambushing == false then
	self:StartAmbushCode() 
	end 
	
	
	if !ply:KeyDown(IN_ATTACK) and self.Ambushing == true then

	if CurTime() > self.AmbushPrepTime then
	self.AmbushLungeTime = 0
	else
	self:CancelAmbush()
	end
	end 
	
	end
end
------------------------------------------------   
function ENT:CrouchCode()
	if self.HasPower == true then
	self.OpenCD = CurTime() + 3
	self.Crouched = true
	self.CanMelee = false
	self.Crouching = true
	self.MeleeCD = CurTime() + 3
	self.AmbushCD = CurTime() + 1.8
	self.CrouchCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,true)
	self.StepSoundLevel = 40
	timer.Simple(1,function() if IsValid(self) then self.Crouching = false end end)
	self:EmitSound("dbd/pig/bladestartcrouch.mp3",60,100)
	end
end
------------------------------------------------   
function ENT:UnCrouchCode()
	self.Crouched = false
	self.CanMelee = true
	self.Crouching = true
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.CrouchCD = CurTime() + 2.2
	self.DisplayCD = CurTime() + 2.2
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK2,true)
	self.StepSoundLevel = self.DefaultStepSoundLevel
	timer.Simple(1,function() if IsValid(self) then self.Crouching = false end end)
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
end
------------------------------------------------   
function ENT:PrepareAmbush() 
	if self.Crouched == true and !self:IsPossessed() and self:HasEnemy() and CurTime() > self.AmbushCD then
	
	local Enemy = self:GetEnemy()

	if Enemy:GetPos():Distance(self:GetPos()) < self.DoAmbushDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartAmbushCode()
	
	end	
	end
	end
end
------------------------------------------------   
function ENT:CancelAmbush() 
	self.AmbushCD = CurTime() + 0.25
	self.CrouchCD = CurTime() + 0.25
	self.Ambushing = false
	self.Crouching = false
	self.Crouched = true
	self:RemoveGesture(ACT_ARM)
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK2)
	self:Custom_StopSound(self.AmbushVoice) 
end
------------------------------------------------   
function ENT:StartAmbushCode() 
	self:StopCustomSounds()
	self.AmbushDamageCD = CurTime() + 0.4
	self.AmbushPrepTime = CurTime() + 0.3
	self.DoorCheckCD = CurTime() + self.AmbushTime
	self.DisplayCD = CurTime() + self.AmbushTime + 0.5
	self.AmbushLungeTime = CurTime() + self.AmbushTime
	self.Ambushing = true
	self.Crouched = false
	self:AddGesture(ACT_ARM,false)
	self:Custom_PlaySequence("AmbushStart",1)
	self.AmbushVoice = CreateSound(self,"dbd/pig/ambushvoice"..math.random(1,2)..".mp3")
	self.AmbushVoice:SetSoundLevel(80)
	self.AmbushVoice:PlayEx(1,100)
	
	timer.Simple(0.3,function() if IsValid(self) and self.Ambushing == true and self.ShouldAmbushSound == true then
	self.AmbushSound = CreateSound(self,"dbd/pig/ambushsound.mp3")
	self.AmbushSound:SetSoundLevel(80)
	self.AmbushSound:PlayEx(0.5,100) end end)
end
------------------------------------------------   
function ENT:DoAmbushDamage()
	if self.Ambushing == true and CurTime() > self.AmbushDamageCD then
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*15,50)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	
	self.IsWiping = true
	self:ForceEndCrouch()
	self.MeleeDamageCD = CurTime() + 1
	self.OpenCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	self:ResetBloodLust()
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:AddGesture(ACT_GESTURE_MELEE_ATTACK2,false)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self:SwingSoundCode()
	self:ImpactSoundCode()
	self:WeaponSwingEffect()
	self.MeleeCD = CurTime() + 2.8
	self.Ambushing = false
	self:DoPropDamage()
	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage + self.CrouchDamageAdd)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	timer.Simple(2.5,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK2)
	self.IsWiping = false
	end end)


	if !self:IsPossessed() then
	self.CrouchCD = CurTime() + 6
	else
	self.CrouchCD = CurTime() + 3
	end
	
	if self.AmbushBleedEnemy == true then
	
	function v:BleedCode(reps, damage, reptime,dealer,healthcheck)
	if self:Health() > healthcheck then
	local timername = "Timer_"..self:EntIndex().."Bleed"
	timer.Create( timername, reptime, reps, function()
	if IsValid(self) && self:Health() > 0 then	

	self:TakeDamage(damage,dealer,dealer)
	
	else
	timer.Remove(timername)
	
	end end)
	end
	end
	
	
	v:BleedCode(self.AmbushBleedReps,self.AmbushBleedDamage,self.AmbushBleedTimePerRep,self,self.MeleeDamage + self.CrouchDamageAdd)
end
	
	end
	end	
	end
	end
end
------------------------------------------------   
function ENT:DoAmbushMiss()
	if CurTime() > self.AmbushLungeTime and self.Ambushing == true then
	self.Ambushing = false
	self.MeleeCD = CurTime() + 3
	self.CrouchCD = CurTime() + 3
	self.OpenCD = CurTime() + 2.5
	self.DisplayCD = CurTime() + 2.5
	self:ResumeCoroutine()
	self:Custom_PlaySequence("AmbushMiss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ForceEndCrouch()
	self:ResetBloodLust()
	self:SwingSoundCode()
	self:DoPropDamage()
	end
end
------------------------------------------------   
function ENT:ForceEndCrouch()
	self:RemoveGesture(ACT_ARM)
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self.CrouchCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.CanMelee = true
	self.Crouched = false
	self.Ambushing = false
	self.StepSoundLevel = self.DefaultStepSoundLevel
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
end
------------------------------------------------   
function ENT:MeleeBusy() 
	if self.IsMeleeAttacking == true || self.IsWiping == true then
	return true else
	return false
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

	self:HasEnemy() and CurTime() > self.BloodLustCD and self.Crouched == false then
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

function ENT:SwingSoundCode()

	if self:GetBodygroup(2) == 1 and CurTime() > self.SwingSoundCD then
	self.SwingSoundCD = CurTime() + 1
	self:EmitSound("dbd/pig/electricswing"..math.random(1,4)..".mp3",75,100)
	end

	if self:GetBodygroup(2) == 2 and CurTime() > self.SwingSoundCD then
	self.SwingSoundCD = CurTime() + 1
	self:EmitSound("dbd/pig/drillimpact"..math.random(1,2)..".mp3",75,100)
	end
	
	if self:GetBodygroup(2) == 0 || self:GetBodygroup(2) == 3 and CurTime() > self.SwingSoundCD then
	self.SwingSoundCD = CurTime() + 1
	self:EmitSound("dbd/pig/swing"..math.random(1,3)..".mp3",75,100) 
	end

end

function ENT:ImpactSoundCode()
	if  CurTime() > self.ImpactSoundCD then
	self.ImpactSoundCD = CurTime() + 1
	self:EmitSound("dbd/pig/impact"..math.random(1,3)..".mp3",75,100) 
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
	self.AmbushCD = CurTime() + 3
	self.CrouchCD = CurTime() + 3
	self.DoorCheckCD = CurTime() + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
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
	self:SwingSoundCode()
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.IsMeleeAttacking == false and self.CanMelee == true and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end

function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/pig/arm"..math.random(1,3)..".mp3",80,100)
	self.OpenCD = CurTime() + self.LungeTime 
	self.MeleeDamageCD = CurTime() + 0.4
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
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.OpenCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:SwingSoundCode()
	self:DoPropDamage()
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
	self.WipeGest = ACT_SIGNAL_HALT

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
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:SwingSoundCode()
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
	self.OpenCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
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
	self.CrouchCD = CurTime() + 3
	self:StopCustomSounds()
	self:Custom_StopSound(self.AmbushVoice) 
	self:Custom_StopSound(self.AmbushSound)
	self:StunSoundCode()
	self:ForceEndCrouch()
	
	end
end
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/pig/stun"..math.random(1,4)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/pig/stun"..math.random(5,8)..".mp3" )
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
	self:Custom_StopSound(self.StunSound)
	self:Custom_StopSound(self.AmbushSound) 
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.AmbushVoice) 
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