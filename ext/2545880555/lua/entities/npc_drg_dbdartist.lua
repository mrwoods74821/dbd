if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Artist"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/artist_ref.mdl"}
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
ENT.Factions = {"FACTION_DBDartist"}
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
ENT.Aiming = false
ENT.AllowPatrolCrows = true
ENT.AimMode = "Straight"
ENT.MaxCrows = 4
ENT.Crows = 4
ENT.ActiveCrows = 0

ENT.Pierce = false
ENT.CrowScale = 1.25
ENT.NonLethalDmg = 5
ENT.LethalDmg = 25
ENT.BonusDmg = 15
ENT.BonusDmgDist = 150

ENT.CrowRegenTime = 3
ENT.CrowRegenAmount = 2
ENT.CrowRegenCD = 0
ENT.DisplayCD = 0

ENT.AIMinAimDist = 4500
ENT.AIMinThrowDist = 600
ENT.AIThrowToMeleeDist = 200

ENT.CloseRangeCD = 0
ENT.PatrolCrowCD = 0
ENT.MoveCrowCD = 0
ENT.RCrowCD = 0
ENT.ForceCancelCD = 0
ENT.CrowCD = 0
ENT.AimCD = 0
ENT.ButtonCD = 0
ENT.AimMoveCD = 0
ENT.CancelCD = 0
ENT.AimCharges = 0

ENT.RevealCD = 0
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
ENT.ArtistAimTbl = {}
ENT.ArtistChargeTbl = {}
ENT.ArtistSwingTbl = {}
ENT.ArtistWipeTbl = {}
ENT.ArtistStunTbl = {}

ENT.AimSound = nil
ENT.AimSoundCD = 0
ENT.ChargeSound = nil
ENT.ChargeSoundCD = 0
ENT.SwingSound = nil
ENT.SwingSoundCD = 0
ENT.WipeSound = nil
ENT.WipeSoundCD = 0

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
ENT.PossessionCrosshair = true

ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 25),
    distance = 100
  },
  {
    offset = Vector(7 , 0, -1),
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

	self.AimCD = CurTime() + 1
	self.CloseRangeCD = CurTime() + math.random(5,12)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/artist_wep1.mdl")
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_artist_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_artist_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_artist_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_artist_speed", 1 )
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

	self.MaxCrows = Creator:GetInfoNum( "dbd_artist_maxcrows", 1 )
	self.Crows = Creator:GetInfoNum( "dbd_artist_maxcrows", 1 )
	self.CrowRegenTime = Creator:GetInfoNum( "dbd_artist_crowregentime", 1 )
	self.CrowRegenAmount = Creator:GetInfoNum( "dbd_artist_crowregenamount", 1 )
	self.NonLethalDmg = Creator:GetInfoNum( "dbd_artist_crownonlethaldmg", 1 )
	self.LethalDmg = Creator:GetInfoNum( "dbd_artist_crowlethaldmg", 1 )
	self.BonusDmg = Creator:GetInfoNum( "dbd_artist_crowbonusdmg", 1 )
	self.BonusDmgDist = Creator:GetInfoNum( "dbd_artist_crowbonusdmgdist", 1 )
	self.CrowScale = Creator:GetInfoNum( "dbd_artist_crowscale", 1 )
	
	if Creator:GetInfoNum( "dbd_artist_allowpatrolcrow", 1 ) == 0 then self.AllowPatrolCrows = false else self.AllowPatrolCrows = true  end
	if Creator:GetInfoNum( "dbd_artist_allowpierce", 1 ) == 0 then self.Pierce = false else self.Pierce = true  end

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_artist_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_artist_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_artist_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_artist_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_artist_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_artist_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,2))
	self:SetBodygroup(1,math.random(0,2))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/artist_wep"..math.random(1,3)..".mdl")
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
		
		self.StepSound:PlayEx(self.StepVolume*0.75,90)

		self:EmitSound("dbd/shared/add_medium_"..math.random(1,9)..".mp3",60,125)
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
	if self.IsKicking == false and self.SearchingLocker == true and self.Aiming == false and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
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
		self.CrowCD = CurTime() + 3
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
	if CurTime() > self.BreathCD and self.Aiming == false then
	
		if self.BreathSet == 1 and CurTime() > self.BreathCD  then
	
		self.BreathCD = CurTime() + math.random(5,7)
		self.BreathSet = 2
		self.BreathSound = CreateSound( self, "dbd/artist/idle"..math.random(1,2)..".mp3" )
		self.BreathSound:SetSoundLevel(80)
		self.BreathSound:PlayEx(0.25,100)
		end
	
		if self.BreathSet == 2 and CurTime() > self.BreathCD  then
	
		self.BreathCD = CurTime() + math.random(5,7)
		self.BreathSet = 3
		self.BreathSound = CreateSound( self, "dbd/artist/idle"..math.random(3,4)..".mp3" )
		self.BreathSound:SetSoundLevel(80)
		self.BreathSound:PlayEx(0.25,100)
		end
		
		if self.BreathSet == 3 and CurTime() > self.BreathCD  then
	
		self.BreathCD = CurTime() + math.random(5,7)
		self.BreathSet = 4
		self.BreathSound = CreateSound( self, "dbd/artist/idle"..math.random(5,6)..".mp3" )
		self.BreathSound:SetSoundLevel(80)
		self.BreathSound:PlayEx(0.25,100)
		end
		
		if self.BreathSet == 4 and CurTime() > self.BreathCD  then
	
		self.BreathCD = CurTime() + math.random(5,7)
		self.BreathSet = math.random(1,2)
		self.BreathSound = CreateSound( self, "dbd/artist/idle"..math.random(7,8)..".mp3" )
		self.BreathSound:SetSoundLevel(80)
		self.BreathSound:PlayEx(0.25,100)
		end
	
	end
end
------------------------------------------------    
function ENT:DoAimSound()
	if CurTime() > self.AimSoundCD then
	
	local count = table.Count(self.ArtistAimTbl)
	
	if count == 0 then
	self.ArtistAimTbl = { "dbd/artist/charge1.mp3","dbd/artist/charge2.mp3","dbd/artist/charge3.mp3" }
	table.Shuffle(self.ArtistAimTbl)
		
	end
	

	
	local picked = table.maxn(self.ArtistAimTbl)
	local sound = self.ArtistAimTbl[picked]
	table.remove( self.ArtistAimTbl )

	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.AimSound)
	self.AimSoundCD = CurTime() + 0.75
	self.AimSound = nil
	self.AimSound = CreateSound( self, sound )
	self.AimSound:SetSoundLevel(80) 
	self.AimSound:PlayEx(0.4,100)
	
	self:EmitSound("dbd/artist/wpn_move"..math.random(1,7)..".mp3",70,math.random(95,105))
	
	end
end
------------------------------------------------    
function ENT:DoChargeSound()
	if CurTime() > self.ChargeSoundCD then
	
	local count = table.Count(self.ArtistChargeTbl)
	
	if count == 0 then
	self.ArtistChargeTbl = { "dbd/artist/fire1.mp3","dbd/artist/fire2.mp3","dbd/artist/fire3.mp3","dbd/artist/fire4.mp3" }
	table.Shuffle(self.ArtistChargeTbl)
		
	end
	
	local picked = table.maxn(self.ArtistChargeTbl)
	local sound = self.ArtistChargeTbl[picked]
	table.remove( self.ArtistChargeTbl )

	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.ChargeSound)
	self.ChargeSoundCD = CurTime() + 0.75
	self.ChargeSound = nil
	self.ChargeSound = CreateSound( self, sound )
	self.ChargeSound:SetSoundLevel(100) 
	self.ChargeSound:PlayEx(0.5,100)
	
	
	for k,v in pairs(player.GetAll()) do
	v:DBD_DoCrowStinger()
	end
	
	end
end
------------------------------------------------    
function ENT:DoAttackSound()
	if CurTime() > self.SwingSoundCD then
	
	local count = table.Count(self.ArtistSwingTbl)
	
	if count == 0 then

	for count = 1, 19, 1 do
	table.insert(self.ArtistSwingTbl,"dbd/artist/attack"..count..".mp3")
	end

	table.Shuffle(self.ArtistSwingTbl)
		
	end
	

	
	local picked = table.maxn(self.ArtistSwingTbl)
	local sound = self.ArtistSwingTbl[picked]
	table.remove( self.ArtistSwingTbl )

	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.SwingSound)
	self.SwingSoundCD = CurTime() + 0.75
	self.SwingSound = nil
	self.SwingSound = CreateSound( self, sound )
	self.SwingSound:SetSoundLevel(80) 
	self.SwingSound:PlayEx(0.22,100)
	
	end
end
------------------------------------------------    
function ENT:DoWipeSound()
	if CurTime() > self.WipeSoundCD then
	
	local count = table.Count(self.ArtistWipeTbl)
	
	if count == 0 then

	for count = 1, 14, 1 do
	table.insert(self.ArtistWipeTbl,"dbd/artist/wipe_grunt"..count..".mp3")
	end

	table.Shuffle(self.ArtistWipeTbl)
		
	end
	

	
	local picked = table.maxn(self.ArtistWipeTbl)
	local sound = self.ArtistWipeTbl[picked]
	table.remove( self.ArtistWipeTbl )

	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.WipeSound)
	self.WipeSoundCD = CurTime() + 0.75
	self.WipeSound = nil
	self.WipeSound = CreateSound( self, sound )
	self.WipeSound:SetSoundLevel(80) 
	self.WipeSound:PlayEx(0.33,100)
	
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
	self:DBDNetworkValues()
	self:DrainAimCharges()
	self:DrainAimChargesNoEnemy()


end
------------------------------------------------   
function ENT:DBDNetworkValues()

	self:SetNWInt('DBDArtist_Crows',self.Crows)
	self:SetNWInt('DBDArtist_MaxCrows',self.MaxCrows)
	self:SetNWInt('DBDArtist_ActiveCrows',self.ActiveCrows)
	self:SetNWInt('DBDArtist_DisplayCD',self.DisplayCD)
	self:SetNWBool('DBDArtist_Aiming',self.Aiming)
	self:SetNWString('DBDArtist_AimType',self.AimMode)
	----------- Aim Cooldown --------------
	if CurTime() < self.AimCD then
	local cd = math.Round(self.AimCD-CurTime(),0)
	self:SetNWInt('DBDArtist_AimCD',cd)
	else
	self:SetNWInt('DBDArtist_AimCD',0)
	end
	self:SetNWInt('DBDArtist_MaxChargeCD',self.CrowRegenTime)
	----------- Crow Regen Cooldown --------------
	if CurTime() < self.CrowRegenCD then
	self:SetNWInt('DBDArtist_CrowRegenCD',self.CrowRegenCD-CurTime())
	else
	self:SetNWInt('DBDArtist_CrowRegenCD',0)
	end
	
	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Aiming then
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
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:PrepareAim()
	self:AISpawnCrowChecks()
	self:ShootCrowCheckAI()
	self:RegenCrows()
	self:PatrolCrows()
	self:ForceCancelAimAI()
	self:AimMoveBackIfClose()
	self:PossessorCrows()
	self:RevealSwarmed()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()	

	
		if self.Aiming == true and CurTime() > self.CancelCD and !self:IsPossessed() then
		self:CancelAim()
		end	
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	
	end 
end
------------------------------------------------ 
function ENT:RevealSwarmed()
	if CurTime() > self.RevealCD then
	self.RevealCD = CurTime() + 2
	
		for k,v in pairs(ents.GetAll()) do
	
		if v:GetNWBool('DBDArtist_Swarmed',false) == true then
		self:SpotEntity(v)
		end
	
		end
		
	end
end
------------------------------------------------  
function ENT:HitStinger()
	if self:IsPossessed() then
		local stingerh = RecipientFilter()
		stingerh:AddPlayer(self:GetPossessor())
		if stinger then
		stinger:Stop()
		end
	
		local stingerc = CreateSound( self, "dbd/artist/crowimpact.mp3",stingerh )
		stingerc:SetSoundLevel(0)
		stingerc:PlayEx(0.5,100)
	end
end
------------------------------------------------   
function ENT:PossessorCrows()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	if !self:IsMeleeBusy() and CurTime() > self.CrowCD and self.Aiming == false and self.ActiveCrows != 0 and ply:KeyDown(IN_RELOAD) then
	self:ShootCrows()
	self.AimCD = CurTime() + 2
	end
	
	if  self:AimReady() and ply:KeyDown(IN_ATTACK2) then
	self:AimCrows()
	end
	
	if self.Aiming == true and CurTime() > self.ButtonCD and !ply:KeyDown(IN_ATTACK2) then
	self:CancelAim()
	end
	
	if self.Aiming == true and CurTime() > self.ButtonCD and ply:KeyDown(IN_DUCK) then
		self.ButtonCD = CurTime() + 0.45
		if self.AimMode == "Straight" then
		self.AimMode = "Free"
		else
		self.AimMode = "Straight"
		end
	
	end
	
	if self.Aiming == true and CurTime() > self.CrowCD and ply:KeyDown(IN_ATTACK) then
	
		for k,v in pairs(ents.FindByClass("artist_crowdbd")) do
		
		if self:GetPos():Distance(v:GetPos()) < 100 then
		return
		end 
		end
		self.CrowCD = CurTime() + 0.33	
		self:SummonCrowPoss(ply)
	end
	


	end
end
------------------------------------------------   
function ENT:SummonCrowPoss(ply)

	local RCrow = self:GetNWEntity('DBDArtist_RemoveCrow',nil)
	local maxcrows = self.MaxCrows
	if self.ActiveCrows == maxcrows and IsValid(RCrow) and CurTime() > self.RCrowCD then
	self.RCrowCD = CurTime() + 0.05
	RCrow:Remove()
	self.ActiveCrows = math.max(0,self.ActiveCrows - 1)
	end

	self:SpawnCrowAnim()
	local crow = ents.Create("artist_crowdbd")
	local Enemy = self:GetEnemy()
	local trace = self:PossessorTrace().HitPos + self:PossessorTrace().Normal

	local ang = (trace - self:PossessorView())
	ang:Normalize()
	crow:SetPos(self:GetPos() + self:GetForward()*111)
	crow:SetOwner(self)
	crow.HasOwner = true
	self:SetCrowStats(crow)
	if self.AimMode == "Straight" then
	crow:SetAngles(self:GetForward():Angle())
	else
	crow:SetAngles(ang:Angle())
	end
	
	crow:Spawn()
	crow:SetNWEntity("DBDArtist_Owner",self)
	if self.Crows == 0 then
	self:CancelAim()
	end
	


end
------------------------------------------------   
function ENT:SetCrowStats(crow)
	crow.Pierce = self.Pierce
	
	crow.CrowScale = self.CrowScale
	crow.NonLethalDmg = self.NonLethalDmg
	crow.LethalDmg = self.LethalDmg
	crow.BonusDmg = self.BonusDmg
	crow.BonusDmgDist = self.BonusDmgDist
end
------------------------------------------------
function ENT:AimMoveBackIfClose() ----- could of picked a shorter name lol
	if CurTime() > self.AimMoveCD and self.Aiming == true and !self:IsPossessed() and self:HasEnemy() then
		local Enemy = self:GetEnemy()
		
		if self:GetPos():Distance(Enemy:GetPos()) < self.MeleeDist then
		self.AimMoveCD = CurTime() + math.random(0.25,0.6)
		self:ReactInCoroutine(function() 
		local dir = math.random(1,2)
		
		self:MoveBackward(12) 
		if dir == 1 then
		self:MoveLeft(40)
		else
		self:MoveRight(40)
		end
		end)
		
		
		end
		
		
	end
end
------------------------------------------------   
function ENT:AimReady()
	if self.HasPower == true and self.Aiming == false and CurTime() > self.AimCD and self.Crows != 0 and !self:IsMeleeBusy() then
	return true 
	end
end
------------------------------------------------   
function ENT:PatrolCrows() 
	if CurTime() > self.PatrolCrowCD and !self:HasEnemy() and self:AimReady() and !self:IsPossessed() then
	
	self:AimCrows()
	
	end
end
------------------------------------------------
function ENT:RegenCrows()
	if CurTime() > self.CrowRegenCD then
	self.CrowRegenCD = CurTime() + self.CrowRegenTime
	
	self.Crows = math.min(self.MaxCrows,self.Crows + self.CrowRegenAmount)

	end
end
------------------------------------------------   
function ENT:DrainAimChargesNoEnemy() 
	if self.Aiming == true and !self:HasEnemy() and !self:IsPossessed() then
	
	self.AimCharges = math.max(0,self.AimCharges - 0.4)

	if self.AimCharges == 0 and self.Aiming == true and !self:IsPossessed() then
	
	self:CancelAim()
	
	end
	
	end
end
------------------------------------------------   
function ENT:DrainAimCharges() 

	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() then
	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if trace.HitWorld then	
	
	self.AimCharges = math.max(0,self.AimCharges - 0.25)
	end
	
	if !trace.HitWorld then
	
	self.AimCharges = math.min(100,self.AimCharges + 0.25)

	
	end
	
	if self.Aiming == true and !self:IsPossessed() then
		if self.AimCharges == 0 || self.Crows == 0 then
		self:CancelAim()
		end
	end
	

	end
end
------------------------------------------------
function ENT:IsInRangeArtist(Enemy)
	if  Enemy:GetPos():Distance(self:GetPos()) < self.AIMinAimDist and Enemy:GetPos():Distance(self:GetPos()) > self.MeleeDist then return true end
	
	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then return true end
end
------------------------------------------------   
function ENT:PrepareAim() 
	if  !self:IsPossessed() and !self:IsMeleeBusy() and self:AimReady() and self:HasEnemy() then
	
	local Enemy = self:GetEnemy()
	
	if self:IsInRangeArtist(Enemy) and self.Crows >= self.MaxCrows*0.6 then
	self:AimCrows()
	end end

end
------------------------------------------------   
function ENT:AimCrows()
	self:DoAimSound()
	self.AimCharges = 100
	self.DisplayCD = CurTime() + 0.1
	self.CrowCD = CurTime() + 0.5
	self.OpenCD = CurTime() + 2
	self.ButtonCD = CurTime() + 1
	self.ForceCancelCD = CurTime() + math.random(2.5,2.75)
	self.CancelCD = CurTime() + math.random(1,1.5)*self.MaxCrows
	self.Aiming = true
	self.CanMelee = false
	self:SetMoveAnim(ACT_RUN_AIM)
	self.IdleAnimation = ACT_IDLE_ANGRY
	if !self:IsPossessed() then
	self:AddPatrolPos(self:RandomPos(self.WanderDist))
	end
end
------------------------------------------------   
function ENT:CancelAim() 
	self.DisplayCD = CurTime() + 0.5
	self.OpenCD = CurTime() + 1
	self.MeleeCD = CurTime() + 1
	self.CrowCD = CurTime() + 0.5
	self.AimCD = CurTime() + 0.5
	self.Aiming = false
	self.CanMelee = true
	self:SetMoveAnim(ACT_RUN)
	self.IdleAnimation = ACT_IDLE
	
	self.PatrolCrowCD = CurTime() + math.random(4,8)
end
------------------------------------------------   
function ENT:ForceCancelAimAI() ------ eventually force cancel the bots aim for cases where she gets stuck in one spot.
	if !self:IsPossessed() and self.Aiming == true and CurTime() > self.ForceCancelCD then
	self:CancelAim()
	self.AimCD = CurTime() + math.random(2,5)
	end
end
------------------------------------------------   
function ENT:AISpawnCrowChecks() 
	if !self:IsPossessed() and self.Aiming == true and CurTime() > self.CrowCD then
	
		for k,v in pairs(ents.FindByClass("artist_crowdbd")) do
		
		if self:GetPos():Distance(v:GetPos()) < 100 then
		return
		end 
		end
		
		self.CrowCD = CurTime() + 0.33
		
		if self:HasEnemy() then
		self:SummonCrowAI()
		else
		self:SummonCrowPatrol()
		end
	
	end
end
------------------------------------------------   
function ENT:SummonCrowAI()
	self:SpawnCrowAnim()
	local crow = ents.Create("artist_crowdbd")
	local Enemy = self:GetEnemy()
	crow:SetPos(self:GetPos())
	crow:SetOwner(self)
	crow.HasOwner = true
	self:SetCrowStats(crow)
		if self:HasEnemy() then
		crow:SetAngles(self:GetAimVector():Angle() + self:GetAimAhead(Enemy))
		else crow:SetAngles(self:GetAngles())
		end
	crow:Spawn()
	crow:SetNWEntity("DBDArtist_Owner",self)
	if self.Crows == 0 then
	self:CancelAim()
	end
end
------------------------------------------------   
function ENT:SummonCrowPatrol()
	self:SpawnCrowAnim()
	local crow = ents.Create("artist_crowdbd")
	local pos = self:DrG_RandomPos(500,10000)
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,true,TEAM_ANY)
	
		if nav then
			if nav:IsValid() then
		local vec1 = self:GetPos()
		local vec2 = nav:GetRandomPoint()
		self:FaceInstant(vec2)
		crow:SetAngles(self:GetForward():Angle())
		crow:SetPos(self:GetPos() + self:GetUp()*-25)
		crow:SetOwner(self)
		self:SetCrowStats(crow)
		crow:Spawn()
		crow.HasOwner = true
		crow:SetNWEntity("DBDArtist_Owner",self)
		end end
	if self.Crows == 0 then
	self:CancelAim()
	end
end
------------------------------------------------
function ENT:SpawnCrowAnim()
	self.Crows = math.max(0,self.Crows - 1)
	self.ActiveCrows = math.min(self.MaxCrows,self.ActiveCrows + 1)
	self.CrowRegenCD = CurTime() + self.CrowRegenTime
	self:AddGesture(ACT_ARM,true)
	timer.Simple(0.1,function() if IsValid(self) then self:RemoveGesture(ACT_ARM) end end)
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
function ENT:ShootCrowCheckAI()
	if !self:IsPossessed() and CurTime() > self.CrowCD and !self:IsMeleeBusy() and self.Aiming == false and self.ActiveCrows != 0 then

	self:ShootCrows()
	
	end
end
------------------------------------------------
function ENT:ShootCrows()
	local dur = self:SequenceDuration(18)
	self:DoChargeSound()
	self:CancelAim()
	self.ActiveCrows = 0
	self.CrowCD = CurTime() + dur + 3
	self.MeleeCD = CurTime() + 0.1 + dur 
	self.AimCD = CurTime() + math.random(self.CrowRegenTime,self.CrowRegenTime*2)
	self:AddGesture(ACT_SIGNAL2,false)
	self:SetMoveAnim(ACT_WALK_AIM)
	self.RunSpeed = self.RunSpeed*0.5
	self.RunAnimRate = 0.5
	self.WalkSpeed = self.WalkSpeed*0.5
	self.WalkAnimRate = 0.5
	
	for k,v in pairs(ents.FindByClass("artist_crowdbd")) do
		if v:GetNWEntity("DBDArtist_Owner",nil) == self then
		v:Charge()
		end
	end
	
	timer.Simple(dur,function() if IsValid(self) then
	self:RemoveGesture(ACT_SIGNAL2)
	self:SetMoveAnim(ACT_RUN)
	self.RunSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimRate = 1
	end end)
end
------------------------------------------------   
function ENT:GetAimAhead(ply) ---- so the crows can try aiming ahead of moving players
	local diradd = 0
	local dirf = 0
	local vel = ply:GetVelocity().y*0.01
	local velr = ply:GetVelocity().y*0.0015
	
	if ply:IsPlayer() then
		
		if ply:KeyDown(IN_MOVELEFT) then
		
			if ply:KeyDown(IN_SPEED) then
			diradd = -15 - velr
			else
			diradd = -5  -  vel
			
			end
		
		end
		
		if ply:KeyDown(IN_MOVERIGHT) then
		
			if ply:KeyDown(IN_SPEED) then
			diradd = 15 - velr
			else
			diradd = 5 - vel
			
			end
			
		end
		
		if ply:KeyDown(IN_FORWARD) then
		diradd = 0 + vel
		end
	
		return Angle(0,diradd,0)
	end
	
	if !ply:IsPlayer() then
	return Angle(0,0,0)
	end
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
	if  self.BloodLustLevel >= self.MaxBloodlustCharges and !self:IsPossessed() and self.Aiming == false then return elseif 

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
	if !self.Aiming and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self:EmitSound("dbd/artist/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.OpenCD = CurTime() + 3
	self:DoPropDamage()
	self.IsWiping = true
	self:SetMoveAnim(ACT_RUN)
	self:DoAttackSound()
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
	self:EmitSound("dbd/artist/arm"..math.random(1,2)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:SetMoveAnim(ACT_WALK_AIM)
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
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/artist/swing"..math.random(1,3)..".mp3",80,100)
	self:DoPropDamage()
	self.IsWiping = true
	self:SetMoveAnim(ACT_RUN)
	self:DoAttackSound()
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
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.AimCD = CurTime() + cds
	self:ResetBloodLust()
	self:EmitSound("dbd/artist/swing"..math.random(1,3)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
		self:EmitSound("dbd/artist/wipe"..math.random(1,4)..".mp3",70,100)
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
	self:SetMoveAnim(ACT_RUN)
	end end) 
end
------------------------------------------------   
function ENT:SetMoveAnim(act)
	self.WalkAnimation = act
	self.RunAnimation = act
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/artist/impact"..math.random(1,2)..".mp3",80,100)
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
	self:StopCustomSounds()
	self:StunSoundCode()
	self:SetMoveAnim(ACT_RUN)
	self:RemoveGesture(ACT_SIGNAL2)
	if self.Aiming == true then
	self:CancelAim()
	end
	
	self.MeleeCD = CurTime() + 2.8
	self.CrowCD = CurTime() + 2.8
	self.AimCD = CurTime() + 3
	
	end
end
------------------------------------------------    
function ENT:StunSoundCode()
	if CurTime() > self.StunSoundCD then
	
	local count = table.Count(self.ArtistStunTbl)
	
	if count == 0 then
	self.ArtistStunTbl = { "dbd/artist/stun1.mp3","dbd/artist/stun2.mp3","dbd/artist/stun3.mp3","dbd/artist/stun4.mp3","dbd/artist/stun5.mp3" }
	table.Shuffle(self.ArtistStunTbl)
		
	end
	

	
	local picked = table.maxn(self.ArtistStunTbl)
	local sound = self.ArtistStunTbl[picked]
	table.remove( self.ArtistStunTbl )

	self:StopCustomSounds()
	self.StunSoundCD = CurTime() + 0.75
	self.StunSound = nil
	self.StunSound = CreateSound( self, sound )
	self.StunSound:SetSoundLevel(80) 
	self.StunSound:PlayEx(0.5,100)
	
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
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.AimSound)
	self:Custom_StopSound(self.WipeSound)
	self:Custom_StopSound(self.SwingSound)
	self:Custom_StopSound(self.ChargeSound)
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