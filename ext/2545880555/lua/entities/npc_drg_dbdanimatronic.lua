if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Misc --
ENT.PrintName = "The Animatronic"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/animatronic_skin1.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(5, 5, 75)
ENT.BehaviourType = AI_BEHAV_BASE
ENT.DisplayCD = 0
ENT.AvoidCD = 0
ENT.EnableDialogue = true
-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 0
ENT.ReachEnemyRange = 60
ENT.AvoidEnemyRange = 250

ENT.HasDialogue = true
ENT.HasSpawnVL = true

ENT.StuckCharges = 0
ENT.GoodPosCD = 0
ENT.LastGoodPos = Vector(0,0,0)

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

ENT.ArmAxeSound = nil
ENT.EffortCD = 0
ENT.EffortSound = nil
ENT.EffortSet = 1
ENT.AttackSoundCD = 0
ENT.AttackSound = nil
ENT.AttackSet = 1
ENT.CleanSoundCD = 0
ENT.CleanSound = nil
ENT.CleanSet = 1
ENT.AimSoundCD = 0
ENT.AimSound = nil
ENT.AimSet = 1
ENT.ScreamCD = 0
ENT.ScreamSound = nil
ENT.ScreamSet = 1
ENT.ScareSnd = nil
ENT.SatisfiedCD = 0
ENT.SatisfiedSound = nil
ENT.SatisfiedSet = 1
ENT.StepSoundLevel = 65
ENT.StepVolume = 0.75
ENT.StepSound = nil
ENT.StepSet = 1
ENT.BreathSet = 1
ENT.CBreathSet = 1
ENT.CbreathCD = 0
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil
ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil
ENT.FrustSet = 1
ENT.FrustSoundCD = 0
ENT.FrustSound = nil
ENT.ImpactSoundCD = 0
ENT.OfficeStepSound = nil
ENT.ComputerSound = nil
ENT.FanSound = nil
ENT.LockerDCD = 0
ENT.LockerDSet = 1
ENT.LockerDSound = nil
ENT.SpawnVLSound = nil
ENT.StunDCD = 0
ENT.StunDSet = 1
ENT.StunDSound = nil
ENT.DownedCD = 0
ENT.DownedSet = 1
ENT.DownedSound = nil
ENT.MoriDCD = 0
ENT.MoriDSet = 1
ENT.MoriDSound = nil
ENT.MoriLCD = 0
ENT.MoriLSet = 1
ENT.MoriLSound = nil
ENT.SelectSndCD = 0
ENT.SelectSnd = nil
ENT.OldSelCam = nil
ENT.DoorSound = nil

-- Stun --
ENT.StunCD = 0
ENT.StunAllowed = true
ENT.AllowBlastStun = true
ENT.AllowGeneral = true
ENT.GeneralDamageTres = 50
ENT.GeneralDamageChance = 50

-- AI --
ENT.SpotDuration = 10
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
ENT.GiveUpPatrolCD = 0
ENT.IsKicking = false
ENT.UseAxe = true
ENT.UseDoors = true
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

-- Mori --

ENT.PerformingMori = false
ENT.MoriBase = nil
ENT.MoriSearchCD = 0
ENT.MoriTarget = nil
ENT.MoriEndo = nil

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDANIMATRONIC"}
ENT.Frightening = true
ENT.Teamed = false
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 1200
ENT.Deceleration = 1000
ENT.MaxYawRate = 450

ENT.ClimbLedges = false
ENT.ClimbLaddersUp = false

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
ENT.EyeOffset = Vector(12, 0, 2)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 150
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-------- Power -----------

-- Misc --

ENT.SpawnDoors = true
ENT.PropBreakCharges = 0

ENT.AxeModel = nil
ENT.PCam = nil
ENT.PPos = Vector(0,0,0)
ENT.PAng = Angle(0,0,0)
ENT.Victim = nil
ENT.OCam = nil
ENT.PAxeTarget = nil
ENT.Initial = false



ENT.GrabBase = nil
ENT.GrabMerge = nil

ENT.PatrolCD =  0
ENT.RevealDur = 0
ENT.RevealTime = 12
-- Axe --

ENT.HasAxe = true
ENT.Aiming = false
ENT.Grabbing = false

ENT.GrabInstaKill = true
ENT.GrabDmg = 50

ENT.AimCD = 0
ENT.SpeedCD = 0
ENT.AimCharges = 0

ENT.AxeDamage = 50
ENT.InstaKillAxe = false

ENT.AxeRespawnT = 8
ENT.AxeRespawnCD = 0
ENT.ExtraDistTolerance = 1333 --- extra distance that he will tolerate not recalling his axe

-- Bubble --

ENT.Haste = false
ENT.HasteCD = 0
ENT.HasteTime = 5
ENT.HasteDur = 0
ENT.AxeSpeedAdd = 75
ENT.HasteSpeedAdd = 65

ENT.BubbleMaxScale = 1.5
ENT.BubbleScaleTime = 3

-- Door --
ENT.Traveling = false
ENT.HasDoor = false
ENT.UsingCam = false
ENT.SelectedDoor = nil
ENT.PatrolDoorCD = 0
ENT.DoorCD = 0
ENT.TravelDur = 0
ENT.SpotCD = 0
ENT.JumpscareCD = 0

ENT.DestPos = Vector(0,0,0)
ENT.DestAngles = Angle(0,0,0)

ENT.AIDoorMin = 15
ENT.AIDoorMax = 40
ENT.AIDoorTol = 5000

-- Melee Attack --

ENT.IsMeleeAttacking = false
ENT.CanMelee = true
ENT.IsWiping = false 
ENT.MeleeDist = 150
ENT.MeleeAttackRange = 50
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

-- Possession --

ENT.PossessionEnabled = true
ENT.PossessionPrompt = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 15, 20),
    distance = 100,
	eyepos = false
  },
  {
    offset = Vector(-1, 0, -3),
    distance = 0,
    eyepos = true
  }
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
------------------------------------------------
function ENT:GetPossessorPos(tr) 
	local pcam = self:GetNWEntity('DBDKiller_ViewCam',nil)
	local viewent = self:GetNW2Entity('DBDOffice_ViewEnt',nil)

	if IsValid(pcam) then ----- if the killers Viewcam is active then use the viewcam
	return pcam:GetPos(),pcam:GetAngles()
	end

	if !IsValid(pcam) then ------- if not then do regular view
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
end

if SERVER then
	function ENT:AvoidObstacles(forwardOnly)
		if IsValid(self:GetCreator()) and self:GetCreator():GetInfoNum("drgbase_avoid_obstacles", 1) == 0 then return end

		if !self:IsMoving() and !self:IsPossessed() then self:MoveForward() end

		if CurTime() > self.AvoidCD then

		self.AvoidCD = CurTime() + 0.8
		
		local hulls = self:CollisionHulls(nil, forwardOnly)
		local direction
		if forwardOnly then
			if hulls.NorthWest.Hit and hulls.NorthEast.Hit then
				direction = "N"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end ) 
			elseif hulls.NorthWest.Hit then
				direction = "NW"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
			elseif hulls.NorthEast.Hit then
				direction = "NE"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
			else return false end
			return true, direction
		else
			local nbHit = 0
			for k, tr in pairs(hulls) do
				if tr.Hit then nbHit = nbHit+1 end
			end
			if nbHit == 3 then
				if not hulls.NorthWest.Hit then
					direction = "SE"
					self:MoveForward(math.random(5,15))
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.NorthEast.Hit then
					direction = "SW"
					self:MoveForward(math.random(5,15))
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.SouthEast.Hit then
					direction = "NW"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.SouthWest.Hit then
					direction = "NE"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 2 then
				if hulls.NorthWest.Hit and hulls.NorthEast.Hit then
					direction = "N"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				elseif hulls.NorthEast.Hit and hulls.SouthEast.Hit then
					direction = "E"
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.SouthEast.Hit and hulls.SouthWest.Hit then
					direction = "S"
					self:MoveForward(math.random(5,15))
				elseif hulls.SouthWest.Hit and hulls.NorthWest.Hit then
					direction = "W"
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 1 then
				if hulls.SouthEast.Hit then
					direction = "SE"
					self:MoveForward(math.random(5,15))
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.SouthEast.Hit then
					direction = "SW"
					self:MoveForward(math.random(5,15))
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.NorthWest.Hit then
					direction = "NW"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.NorthEast.Hit then
					direction = "SE"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 0 then return false end
			return true, direction or "ALL"
		end

	end
	end
------------------------------------------------  
function ENT:CustomInitialize()
	self:RandomizeSoundSets()
	self:SetNWBool('DBDKiller_HasMori',true)
	self.BreathCD = CurTime() + 1
	self:SetNWBool('DBD_IsNextbot',true)
	self.AimCD = CurTime() + 1
	self.MeleeCD = CurTime() + 1
	self.PatrolDoorCD = CurTime() + math.max(5,math.random(self.AIDoorMin,self.AIDoorMax))
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)

	

	--self:CreateTestOfficeSequence()
	

	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/animatronic_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

	self.AxeModel = ents.Create("prop_dynamic")
	
	self.AxeModel:SetModel("models/dbd/wepmodels/animatronic_fireaxe.mdl")
	self.AxeModel:SetMoveParent(self)
	self.AxeModel:AddEffects(EF_BONEMERGE)
	self.AxeModel:SetPos(self:GetPos())
	self.AxeModel:SetNoDraw(true) 


	

	timer.Simple(0.1,function() if IsValid(self) then self:SetCustomStats()
	

	end end)

end
------------------------------------------------
function ENT:RandomizeSoundSets()
	self.StunSet = math.random(1,2)
	self.SatisfiedSet = math.random(1,3)
	self.AttackSet = math.random(1,3)
	self.EffortSet = math.random(1,3)
	self.FrustSet = math.random(1,3)
	self.StunDSet = math.random(1,2)
	self.LockerDSound = math.random(1,3)
	self.DownedSet = math.random(1,3)
	self.MoriDSet = math.random(1,3)
end
------------------------------------------------  
function ENT:CreateTestOfficeSequence()
	local vec0 = Vector(0,0,0)
	local ang0 = Angle(0,0,0)



	local office = ents.Create("prop_dynamic")
	self:SetNWEntity('DBDAnimatronic_Office',office)
	office:SetModel("models/dbd/structures/animatronic_officebase.mdl")
	office:SetPos(vec0)
	office:SetAngles(ang0)
	office:SetNWBool('DBD_IsOfficeSet',true)
	Entity(1):SetNWEntity('DBDAnimatronic_Office',office)
	Entity(1):SetNWBool('DBDPlayer_TravelingOffice',false)
	office:Spawn()

	local headcam = ents.Create("prop_dynamic")
	headcam:SetPos(vec0)
	headcam:SetAngles(ang0)
	headcam:SetModel("models/dbd/animatronic_playergestures.mdl")
	headcam:SetNWBool('DBD_IsOfficeSet',true)
	headcam:Spawn()
	headcam:SetNoDraw(true)
	local seq = headcam:LookupSequence("DBD_Office_Travel_Full")
	headcam:ResetSequenceInfo()
	headcam:SetSequence(seq)

	local attachn = headcam:LookupAttachment("anim_attachment_head")
	local attachment = headcam:GetAttachment(attachn)

	self.OCam = ents.Create("prop_dynamic")
	self.OCam:SetModel("models/xeon133/slider/slider_12x12x12.mdl")
	self.OCam:SetPos(attachment.Pos)
	self.OCam:SetAngles(attachment.Ang)
	self.OCam:SetParent(headcam,attachment)
	self.OCam:SetNWBool('DBD_IsOfficeSet',true)
	self.OCam:Spawn()
	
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_animatronic_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_animatronic_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_animatronic_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_animatronic_speed", 1 )
	self.MeleeHitSpeedDecrease = Creator:GetInfoNum( "dbd_killer_wipespeed_decrease", 1 )
	self.LungeSpeedAdd = Creator:GetInfoNum( "dbd_killer_lungespeedadd", 1 )
	self.LungeTime = Creator:GetInfoNum( "dbd_killer_lungetime", 1 )
	
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_killer_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_killer_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_killer_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime

	self.SpotDuration = Creator:GetInfoNum( "dbd_killer_spotduration", 1 )	
	
	self.WanderDist = Creator:GetInfoNum( "dbd_killer_wanderdistance", 1 )

	if Creator:GetInfoNum( "dbd_killer_cankickdoors", 1 ) == 1 then self.CanKickDoors = true else self.CanKickDoors = false end
	
	if Creator:GetInfoNum( "dbd_killer_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	if Creator:GetInfoNum( "dbd_killer_climb", 1 ) == 0 then self.ClimbLedges = false else self.ClimbLedges = true end
	
	if Creator:GetInfoNum( "dbd_killer_checklockers", 1 ) == 0 then self.UseLockers = false else self.UseLockers = true end

	if Creator:GetInfoNum( "dbd_killer_wipelimit", 1 ) == 0 then self.WipeLimit = false else self.WipeLimit = true  end

	self:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_animatronic_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	if Creator:GetInfoNum( "dbd_animatronic_dialogue", 1 ) == 0 then self.HasDialogue = false end

	if Creator:GetInfoNum( "dbd_animatronic_spawnvl", 1 ) == 1 then self:DoSpawn_Voiceline() end

	if Creator:GetInfoNum( "dbd_animatronic_spawndoors", 1 ) == 1 then self:SpawnDoors() end

	if Creator:GetInfoNum( "dbd_animatronic_useaxe", 1 ) == 0 then self.UseAxe = false end

	if Creator:GetInfoNum( "dbd_animatronic_usedoors", 1 ) == 0 then self.UseDoors = false end

	if Creator:GetInfoNum( "dbd_animatronic_grabkill", 1 ) == 0 then self.GrabInstaKill = false end

	if Creator:GetInfoNum( "dbd_animatronic_axeinstakill", 1 ) == 1 then self.InstaKillAxe = true end

	self.GrabDmg = Creator:GetInfoNum( "dbd_animatronic_grabdamage", 1 )

	self.HasteDur = Creator:GetInfoNum( "dbd_animatronic_hastespeeddur", 1 )

	self.HasteSpeedAdd = Creator:GetInfoNum( "dbd_animatronic_hastespeedadd", 1 )

	self.AxeSpeedAdd = Creator:GetInfoNum( "dbd_animatronic_axespeedadd", 1 )

	self.BubbleMaxScale = Creator:GetInfoNum( "dbd_animatronic_maxbubblescale", 1 )
	self.BubbleScaleTime = Creator:GetInfoNum( "dbd_animatronic_bubblescaletime", 1 )

	self.AIDoorMin = Creator:GetInfoNum( "dbd_animatronic_mindoortime", 1 )
	self.AIDoorMax = Creator:GetInfoNum( "dbd_animatronic_maxdoortime", 1 )

	self.AxeDamage = Creator:GetInfoNum( "dbd_animatronic_axedamage", 1 )
	self.AxeRespawnT = Creator:GetInfoNum( "dbd_animatronic_axerespawnt", 1 )

	self.PatrolDoorCD = CurTime() + math.max(5,math.random(self.AIDoorMin,self.AIDoorMax))

	--- Stun Settings ---

	if Creator:GetInfoNum( "dbd_killer_stunenabled", 1 ) == 0 then self.StunAllowed = false end
	if Creator:GetInfoNum( "dbd_killer_allowblast", 1 ) == 0 then self.AllowBlastStun = false end
	if Creator:GetInfoNum( "dbd_killer_allowgeneral", 1 ) == 0 then self.AllowGeneral = false end

	self.GeneralDamageTres = Creator:GetInfoNum( "dbd_killer_generaldmgtres", 1 )
	self.GeneralDamageChance = Creator:GetInfoNum( "dbd_killer_generaldmgchance", 1 )

	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_animatronic_randomc", 1 ) == 0 then

		self:SetModel(Creator:GetInfo( "dbd_animatronic_skin", 1 ))
		self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_animatronic_weapon", 1 ))
		else 

		self:SetModel("models/dbd/animatronic_skin"..math.random(1,6)..".mdl")
		local weprndm = math.random(1,8)
		

		self.WeaponEnt:SetModel("models/dbd/wepmodels/animatronic_wep"..math.min(6,weprndm)..".mdl")
			if weprndm == 7 then
			self.WeaponEnt:SetModel("models/dbd/wepmodels/trapper_wep2_edit.mdl")
			end

			if weprndm == 8 then
			self.WeaponEnt:SetModel("models/dbd/wepmodels/shape_wep4_edit.mdl")
			end
		
		end

		self:SetCollisionBounds(
			Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
			Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
		)

		self.WeaponEnt:SetAngles(self.WeaponEnt:GetAngles() + Angle(180,0,0))

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnDoors()
	if self.SpawnDoors  and table.Count(ents.FindByClass("dbd_spawnsecuritydoors")) == 0 then
		local doors = ents.Create("dbd_spawnsecuritydoors")
		doors:Spawn()
		self:DeleteOnRemove(doors)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
		self:DoFootstepSound()

		
    end

	if event == "DBD.Swing" then
		self:EmitSound("dbd/animatronic/weapon_swing_"..math.random(1,4)..".mp3",75,100)
		self:DoEffortSound()
	end

	if event == "DBD.Wipe" then
		self:EmitSound("dbd/animatronic/weapon_clean_"..math.random(1,3)..".mp3",75,math.random(98,102))
		self:DoCleanSound()
	end

	if event == "DBD.PanelHit" then
	self:EmitSound("dbd/animatronic/securitydoor/security_hit_"..math.random(1,4)..".mp3",80,100)
	end
	
	if event == "DBD.MetalMove" then
	local model = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/body_shuffle_"..math.random(1,7)..".mp3"
	if self:GetModel() == model then sound = "dbd/animatronic/glitchtrap/body_shuffle_"..math.random(1,4)..".mp3" end
	self:EmitSound(sound,90,math.random(90,115))
	
	end

	if event == "DBD.GrabAxe" then
	self:Custom_StopSound(self.ArmAxeSound)
	self:EmitSound("dbd/animatronic/axe_impact_"..math.random(1,3)..".mp3",70,100)
	self:EmitSound("dbd/animatronic/axe_reclaim_"..math.random(1,4)..".mp3",70,100)
	self.ArmAxeSound = CreateSound( self, "dbd/animatronic/axe_arm_"..math.random(1,3)..".mp3" )
	self.ArmAxeSound:PlayEx(1,100)
	self.ArmAxeSound:SetSoundLevel(90)
	timer.Simple(0.2,function() if IsValid(self) and self.ArmAxeSound then self.ArmAxeSound:ChangeVolume(0,1) end end)
	end

	if event == "DBD.MetalShuffle" then
		self:DoFootstepSound()
	end

	if event == "DBD.Scream" then
	self.BreathCD = CurTime() + 2
	self:DoScreamSound()
	end

	if event == "DBD.JawClank" and self:GetModel() != "models/dbd/animatronic_skin5.mdl" then
	self:EmitSound("dbd/animatronic/jaw_clank.mp3",80,100)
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

	if event == "DBD.AxeRemove" then
	self.AxeModel:SetNoDraw(true)
	end

	if event == "DBD.YRSmileIncr" then
		self:IncreaseYRSmileFlex(0.05,45,0.33)
	end

	if event == "DBD.YRSmileMoriIncr" then
		self:IncreaseYRSmileFlex(0.1,33,0.05)
	end

	if event == "DBD.YRScreamMori" then
		self:DecreaseYRSmileFlex(0.025,65,0.33)
		self:IncreaseYRScreamFlex(0.0,33,0.1)
		timer.Simple(0.9,function() if IsValid(self) then self:DecreaseYRScreamFlex(0.01,65,0.025) end end)
	end
	
	if event == "DBD.YRSmileDecr" then
		self:DecreaseYRSmileFlex(0.025,65,0.33)
	end

	if event == "DBD.YRScreamGrabIncr" then
		if self.Initial then
		self.Initial = false 
		self:IncreaseYRScreamFlex(0.0,44,0.1)
		
		else
		self:IncreaseYRScreamFlex(0.01,15,0.025)
		end
	end

	if event == "DBD.YRScreamGrabDecr" then
		self:DecreaseYRScreamFlex(0.01,65,0.025)
	end

	----------- facial animations -----------
	if IsValid(self.GrabMerge) then

	local merged = self.GrabMerge
	local jaw_drop = merged:GetFlexIDByName("jaw_drop") or 0
	local eyes_updown = merged:GetFlexIDByName("eyes_updown") or 0
	local eyes_rightleft = merged:GetFlexIDByName("eyes_rightleft") or 0
	local right_inner_raise = merged:GetFlexIDByName("right_inner_raise") or 0
	local left_inner_raise = merged:GetFlexIDByName("left_inner_raise") or 0
	local left_part = merged:GetFlexIDByName("left_part") or 0
	local right_part = merged:GetFlexIDByName("right_part") or 0
	local left_outer_raiser = merged:GetFlexIDByName("left_outer_raiser") or 0
	local right_outer_raiser = merged:GetFlexIDByName("right_outer_raiser") or 0
	local left_cheek_raiser = merged:GetFlexIDByName("left_cheek_raiser") or 0
	local right_cheek_raiser = merged:GetFlexIDByName("right_cheek_raiser") or 0
	local left_corner_depressor = merged:GetFlexIDByName("left_corner_depressor") or 0
	local right_corner_depressor = merged:GetFlexIDByName("right_corner_depressor") or 0
	local left_lowerer = merged:GetFlexIDByName("left_lowerer") or 0
	local right_lowerer = merged:GetFlexIDByName("right_lowerer") or 0
	local wrinkler = merged:GetFlexIDByName("wrinkler") or 0
	local blink = merged:GetFlexIDByName("blink") or 0
	local chin_raiser = merged:GetFlexIDByName("chin_raiser") or 0
	local jaw_clencher = merged:GetFlexIDByName("jaw_clencher") or 0
	local sneer_left = merged:GetFlexIDByName("sneer_left") or 0
	local lower_lip = merged:GetFlexIDByName("lower_lip") or 0
	local mouth_sideways = merged:GetFlexIDByName("mouth_sideways") or 0

	if event == "DBD.FaceGrabA" then 

	local adda = 0.03

	merged:SetEyeTarget(self:GetPos() + self:GetUp()*50)
	
	timer.Create("DBDAnimatronic_DoFacialAnim_A"..self:EntIndex(),0.0,100,function() if IsValid(merged) then
		
			
			merged:SetFlexWeight(mouth_sideways,0.5)
			merged:SetFlexWeight(eyes_updown,0.5)
			merged:SetFlexWeight(lower_lip,math.min(0.5,merged:GetFlexWeight(lower_lip) + adda))
			merged:SetFlexWeight(jaw_drop,math.min(0.4,merged:GetFlexWeight(jaw_drop) + adda))
			merged:SetFlexWeight(right_inner_raise,math.min(0.5,merged:GetFlexWeight(right_inner_raise) + adda))
			merged:SetFlexWeight(left_inner_raise,math.min(0.5,merged:GetFlexWeight(right_inner_raise) + adda))
			merged:SetFlexWeight(right_part,math.min(0.5,merged:GetFlexWeight(right_part) + adda))
			merged:SetFlexWeight(left_part,math.min(0.5,merged:GetFlexWeight(left_part) + adda))
	 end end )

	end

	if event == "DBD.FaceGrabB" then
	local merged = self.GrabMerge
	timer.Remove("DBDAnimatronic_DoFacialAnim_A"..self:EntIndex())
	
	timer.Create("DBDAnimatronic_DoFacialAnim_B"..self:EntIndex(),0.001,99,function() if IsValid(merged) then
			
			merged:SetFlexWeight(lower_lip,math.max(0.1,merged:GetFlexWeight(lower_lip) - 0.1))
			merged:SetFlexWeight(jaw_drop,math.max(0.33,merged:GetFlexWeight(jaw_drop) - 0.5))
			merged:SetFlexWeight(right_inner_raise,math.max(0,merged:GetFlexWeight(right_inner_raise) - 0.01))
			merged:SetFlexWeight(left_inner_raise,math.max(0,merged:GetFlexWeight(right_inner_raise) - 0.01))
			merged:SetFlexWeight(right_part,math.max(0.33,merged:GetFlexWeight(right_part) - 0.01))
			merged:SetFlexWeight(left_part,math.max(0.33,merged:GetFlexWeight(left_part) - 0.01))
			merged:SetFlexWeight(right_lowerer,math.min(1,merged:GetFlexWeight(right_lowerer) + 0.01))
			merged:SetFlexWeight(left_lowerer,math.min(1,merged:GetFlexWeight(left_lowerer) + 0.01))
			merged:SetFlexWeight(right_corner_depressor,math.min(1,merged:GetFlexWeight(right_lowerer) + 0.01))
			merged:SetFlexWeight(left_corner_depressor,math.min(1,merged:GetFlexWeight(left_lowerer) + 0.01))
			merged:SetFlexWeight(right_outer_raiser,math.min(1,merged:GetFlexWeight(right_outer_raiser) + 0.01))
			merged:SetFlexWeight(left_outer_raiser,math.min(1,merged:GetFlexWeight(left_outer_raiser) + 0.01))
			merged:SetFlexWeight(right_cheek_raiser,math.min(0.5,merged:GetFlexWeight(right_cheek_raiser) + 0.01))
			merged:SetFlexWeight(left_cheek_raiser,math.min(0.5,merged:GetFlexWeight(left_cheek_raiser) + 0.01))
			merged:SetFlexWeight(blink,math.min(1,merged:GetFlexWeight(blink) + 0.15))
			merged:SetFlexWeight(wrinkler,math.min(1,merged:GetFlexWeight(wrinkler) + 0.1))
			merged:SetFlexWeight(jaw_clencher,math.min(0.5,merged:GetFlexWeight(jaw_clencher) + 0.025))
			merged:SetFlexWeight(chin_raiser,math.min(1,merged:GetFlexWeight(chin_raiser) + 0.015))
	 end end )

	end


	if event == "DBD.FaceGrabC" then
	local merged = self.GrabMerge
	timer.Remove("DBDAnimatronic_DoFacialAnim_B"..self:EntIndex())
	

	timer.Create("DBDAnimatronic_DoFacialAnim_C"..self:EntIndex(),0,66,function() if IsValid(merged) then
		
	
			merged:SetFlexWeight(lower_lip,math.min(0.5,merged:GetFlexWeight(lower_lip) + 0.25))
			merged:SetFlexWeight(jaw_drop,math.min(0.4,merged:GetFlexWeight(jaw_drop) + 0.15))
			merged:SetFlexWeight(right_inner_raise,math.min(1,merged:GetFlexWeight(right_inner_raise) + 0.1))
			merged:SetFlexWeight(left_inner_raise,math.min(1,merged:GetFlexWeight(right_inner_raise) + 0.1))
			merged:SetFlexWeight(right_outer_raiser,math.min(1,merged:GetFlexWeight(right_outer_raiser) + 0.1))
			merged:SetFlexWeight(left_outer_raiser,math.min(1,merged:GetFlexWeight(left_outer_raiser) + 0.15))
			merged:SetFlexWeight(right_part,math.min(1,merged:GetFlexWeight(right_part) + 0.1))
			merged:SetFlexWeight(left_part,math.min(1,merged:GetFlexWeight(left_part) + 0.1))

			merged:SetFlexWeight(right_lowerer,math.max(0,merged:GetFlexWeight(right_lowerer) - 0.15))
			merged:SetFlexWeight(left_lowerer,math.max(0,merged:GetFlexWeight(left_lowerer) - 0.15))
			merged:SetFlexWeight(right_corner_depressor,math.max(0,merged:GetFlexWeight(right_lowerer) - 0.05))
			merged:SetFlexWeight(left_corner_depressor,math.max(0,merged:GetFlexWeight(left_lowerer) - 0.05))
			merged:SetFlexWeight(right_outer_raiser,math.max(0,merged:GetFlexWeight(right_outer_raiser) - 0.05))
			merged:SetFlexWeight(left_outer_raiser,math.max(0,merged:GetFlexWeight(left_outer_raiser) - 0.05))
			merged:SetFlexWeight(right_cheek_raiser,math.max(0,merged:GetFlexWeight(right_cheek_raiser) - 0.05))
			merged:SetFlexWeight(left_cheek_raiser,math.max(0,merged:GetFlexWeight(left_cheek_raiser) - 0.05))
			merged:SetFlexWeight(blink,math.max(0,merged:GetFlexWeight(blink) - 0.15))
			merged:SetFlexWeight(wrinkler,math.max(0,merged:GetFlexWeight(wrinkler) - 0.05))
			merged:SetFlexWeight(jaw_clencher,math.max(0,merged:GetFlexWeight(jaw_clencher) - 0.05))
			merged:SetFlexWeight(chin_raiser,math.max(0,merged:GetFlexWeight(chin_raiser) - 0.05))
	 end end )

	end

	if event == "DBD.RemoveMerge" then

	timer.Simple(0.15,function() 
		if IsValid(self.GrabBase) then
			self.Grabbing = false
			self:SetMultiCDs(1)
			self.GrabBase:Remove()
			if IsValid(self.GrabMerge) then self.GrabMerge:Remove() end
			self.Victim = nil
		end end)
	end

end

    if event == "DBD.BloodSpurt" then

		timer.Create("DBDAnimatronic_DoBloodSpurt_"..self:EntIndex(),0.12,17,function() if IsValid(self) and self.PerformingMori then self:DoMoriBloodSpurtSurv() end end)

    end

    if event == "DBD.BloodSpurtEndo" then
		timer.Create("DBDAnimatronic_DoBloodSpurtEndo_"..self:EntIndex(),0.25,15,function() if IsValid(self) and IsValid(self.MoriEndo) and self.PerformingMori then 

				for k = 1, 6 do
					self:DoMoriBloodSpurtEndo(math.min(6,k))
				end
	
		end end)

    end

	if event == "DBD.EndoAppear" then
		if IsValid(self.MoriEndo) then
		local appear = EffectData()
		appear:SetEntity( self.MoriEndo )
		appear:SetOrigin(self.MoriEndo:GetPos())
		util.Effect( "dbd_axemanifest", appear, true, true )
		self.MoriEndo:SetRenderMode(RENDERMODE_TRANSCOLOR)

		timer.Simple(0.96,function() if IsValid(self) and IsValid(self.MoriEndo) then self:EmitSound("dbd/animatronic/endo_start.mp3",70,100) end end)
		timer.Simple(1.45,function() if IsValid(self) and IsValid(self.MoriEndo) then self:EmitSound("dbd/animatronic/endo_grind.mp3",70,100) end end)
		timer.Simple(3,function() if IsValid(self) and IsValid(self.MoriEndo) then self:EmitSound("dbd/animatronic/goreadd.mp3",70,100) end end)		
	end
	end

	if event == "DBD.EndoVanish" then
		if IsValid(self.MoriEndo) then
		self.MoriEndo:SetRenderMode(RENDERMODE_TRANSCOLOR)
		local ed = EffectData()
		ed:SetEntity( self.MoriEndo )
		util.Effect( "dbd_doorenter", ed, true, true )
		end
	end

	if event == "DBD.MoriStab" then
		self:DoImpactSound()
	end

	if event == "DBD.GrabHead" then
		self:EmitSound("dbd/animatronic/mori_grab_"..math.random(1,3)..".mp3",70,100)
	end

	if event == "DBD.MoriDialogue" then
	self:DoMoriDialogue()
	end

	if event == "DBD.MoriLaugh" then
	self:DoMoriLaugh()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriBloodSpurtSurv()
	local attachname = self:LookupAttachment("WeaponBlood")
	local att = self:GetAttachment(attachname)
	local effectdata = EffectData()
	effectdata:SetOrigin( att.Pos )
	effectdata:SetFlags(3)
	effectdata:SetScale(12)
	util.Effect( "BloodImpact", effectdata )
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriBloodSpurtEndo(num)
	ParticleEffectAttach( "blood_advisor_puncture", 4,self.MoriEndo, num )

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IncreaseYRSmileFlex(delay,reps,add)
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then
	timer.Create("dbd_animatronic_YellowRabbit_IncreaseSmileFlex"..self:EntIndex(),delay,reps, function() if IsValid(self) then
			local face = self:GetFlexIDByName("Emote02")
			local beard = self:GetFlexIDByName("Emote03")
			local value = self:GetFlexWeight(face)
			self:SetFlexWeight(face,math.min(1,value + add))
			self:SetFlexWeight(beard,math.min(1,value + add))
	end end)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IncreaseYRScreamFlex(delay,reps,add)
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then
	timer.Create("dbd_animatronic_YellowRabbit_IncreaseScreamFlex"..self:EntIndex(),delay,reps, function() if IsValid(self) then
			local face = self:GetFlexIDByName("Emote01")
			local beard = self:GetFlexIDByName("Emote04")
			local value = self:GetFlexWeight(face)
			self:SetFlexWeight(face,math.min(1,value + add))
			self:SetFlexWeight(beard,math.min(1,value + add))
	end end)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DecreaseYRSmileFlex(delay,reps,add)
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then
	timer.Create("dbd_animatronic_YellowRabbit_IncreaseSmileFlex"..self:EntIndex(),delay,reps, function() if IsValid(self) then
		local face = self:GetFlexIDByName("Emote02")
		local beard = self:GetFlexIDByName("Emote03")
		local value = self:GetFlexWeight(face)
		self:SetFlexWeight(face,math.max(0,value - add))
		self:SetFlexWeight(beard,math.max(0,value - add))
	end end)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DecreaseYRScreamFlex(delay,reps,add)
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then
	timer.Create("dbd_animatronic_YellowRabbit_IncreaseScreamFlex"..self:EntIndex(),delay,reps, function() if IsValid(self) then
			local face = self:GetFlexIDByName("Emote01")
			local beard = self:GetFlexIDByName("Emote04")
			local value = self:GetFlexWeight(face)
			self:SetFlexWeight(face,math.max(0,value - add))
			self:SetFlexWeight(beard,math.max(0,value - add))
	end end)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetWeaponModel()
end
------------------------------------------------
function ENT:GetNearestDoor(bool,pos)
	local stposes = {}
		for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do 
			if !IsValid(v.Killer) then
			stinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = pos:Distance(v:GetPos())}
			table.insert(stposes,stinfo) 
			table.SortByMember(stposes, "Dist",bool)
			end
		end
if table.Count(stposes) != 0 then
return stposes[math.min(table.Count(stposes),1)].Ent
end
end
------------------------------------------------    
function ENT:OnIdle()
	local count = table.Count(ents.FindByClass("dbd_securitydoor"))
	if CurTime() > self.PatrolDoorCD and count >= 2 and count != 0 and !self.SearchingLocker and self.UseDoors == true then
		self.PatrolDoorCD = CurTime() + math.max(5,math.random(self.AIDoorMin,self.AIDoorMax))
		self.GiveUpPatrolCD = CurTime() + 8
		self.CancelLockerSearchCD = CurTime() + 8
		self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 8
		
		self.SelectedDoor = self:GetNearestDoor(true,self:GetPos())

		local door = self.SelectedDoor
		if IsValid(door) and CurTime() > door.KillerDuration then
		self.HasDoor = true
        local attachn = door:LookupAttachment("Attach")
        local att = door:GetAttachment(attachn)

		for k,v in ipairs(ents.FindByClass("npc_drg_dbdanimatronic")) do
			if v != self and CurTime() > self.PatrolDoorCD then 
				v.RandomPlayerCD = math.Round(v.RandomPlayerCD-CurTime(),0) + 10
				v.PatrolDoorCD = CurTime() + math.max(5,math.random(self.AIDoorMin,self.AIDoorMax))
				v.CancelLockerSearchCD = math.Round(v.CancelLockerSearchCD-CurTime(),0) + 2
				v.GiveUpPatrolCD = CurTime() + 0.5
				if v.Traveling == false then
					v.SelectedDoor = nil
				end
			end
		end
		self.AIDoorTol = 5000
		self:GoTo(att.Pos,nil,function() if CurTime() > self.GiveUpPatrolCD || self:GetPos():Distance(att.Pos) < self.AIDoorTol then return false end end)
		
	end
	 
	else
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
		self.GiveUpPatrolCD = CurTime() + math.random(4,8)
		end
	end
end

	if !self.SearchingLocker and !self.HasDoor and CurTime() > self.MoriSearchCD and CurTime() < self.RandomPlayerCD then
		
		for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do
			if self:IsViableMori(v) and v:Visible(self) then
				self:RemovePatrol(self:GetPatrol())
				self:AddPatrolPos(v:GetPos())
				self.AimCD = CurTime() + 5
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end
------------------------------------------------   
function ENT:PerformMori(moritarget)
	---------- variables -----------------
	local moriname = "MoriK40"
	local kseq = self:LookupSequence("Mori")
	local kdur = self:SequenceDuration(kseq) or 1
	local attn = self:LookupAttachment("Mori")
	local attach = self:GetAttachment(attn)
	local seq = moritarget:LookupSequence(moriname)
	local pos = self:GetPos()
	local ang = self:GetAngles()
	self.PerformingMori = true
	self:SetNWBool('DBD_Undetectable',true)
	self:SetNWBool('DBD_NoChase',true)	
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_NoStain',true)
	self:SetGodMode(true)
	self:MoriCDS(kdur + 1)
	self:DoSatisfiedSound()
	
	timer.Simple(0.5,function() if IsValid(self) then self.DisplayCD = CurTime() + kdur end end)


				moritarget:DisableAI()
				self:Custom_PlaySequence("Mori")
				
				moritarget:SetNoDraw(true)


				----- Endo ------
				if !IsValid(self.MoriEndo) then
				self.MoriEndo = ents.Create("prop_dynamic")
				end
				
				local endo = self.MoriEndo
				endo:SetModel("models/dbd/wepmodels/animatronic_moriendo.mdl")
				endo:SetPos(pos + self:GetRight()*2.5 )
				endo:SetAngles(ang)
				endo:SetParent(self)
				endo:ResetSequenceInfo()
				endo:SetPlaybackRate(1.8)
				endo:SetSequence("Mori")
				endo:SetOwner(self)
				endo:SetNWEntity('DBDMori_Owner',self)
				endo:SetRenderMode(RENDERMODE_NONE)
				--------- Create Fake Survivor Model ------------

				if !IsValid(self.MoriBase) then
				self.MoriBase = ents.Create("prop_dynamic")
				end

				local base = self.MoriBase
				base:SetModel(moritarget:GetModel())
				base:SetModelScale(moritarget:GetModelScale())
				for k = 0, base:GetNumBodyGroups() do
					base:SetBodygroup( k,moritarget:GetBodygroup(k) )
				end

				base:SetPos(pos )
				base:SetAngles(ang)
				base:SetParent(self,0)
				base:ResetSequenceInfo()
				base:SetPlaybackRate(0.985)
				base:SetSequence(base:LookupSequence(moriname))
				base:SetOwner(self)
				base:SetNWEntity('DBDMori_Owner',self)
				---------------------------------------------
				timer.Simple(kdur - 1,function()
					if IsValid(base) then base:Remove() end
				end)

				timer.Simple(kdur,function() if IsValid(self) and IsValid(self.PCam) then 
				self.PCam:Remove() 
				if IsValid(moritarget) then moritarget:SetNWEntity('DBDKiller_ViewCam',nil) end 
				end end)

				timer.Simple(kdur - 1,function()

				if IsValid(self.MoriEndo) then
					self.MoriEndo:Remove()
				end

				if IsValid(moritarget) then
				moritarget:SetNoDraw(false)
				end 

				if IsValid(self) then 
				self.PerformingMori = false 
				self:SetGodMode(false)
				self:SetNWBool('DBD_Undetectable',false)
				self:SetNWBool('DBD_NoChase',false)	
				self:SetNWBool('DBD_NoChase',false)
				self:SetNWBool('DBD_NoStain',false)
 				end
				
				end)

		timer.Create("DBDKiller_MoriAnimChecks"..self:EntIndex(),0.1,10*kdur,function() if IsValid(self) and IsValid(moritarget) then
		
			if IsValid(moritarget) then
			moritarget:SetPos(self:GetPos() + self:GetForward()*5)
			moritarget:SetAngles(ang)
			end

			if IsValid(moritarget) and moritarget:GetSequence() != seq then
			self.DisplayCD = CurTime() + 1
			moritarget:DoMori(moriname)
			end

		end end)

		

		self:CreatePCam()
		if IsValid(self.PCam) then
			moritarget:SetNWEntity('DBDKiller_ViewCam',self.PCam)
			self:SetNWEntity('DBDKiller_ViewCam',self.PCam)
		end 

end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.ButtonCD = CurTime() + num
	self.AimCD = CurTime() + num
	self.DisplayCD = CurTime() + num + 1
	self.MeleeCD = CurTime() + num + 1
end
------------------------------------------------
function ENT:IsViableMori(ent)
	if ent:IsMoriable()  then return true end
end
------------------------------------------------   
function ENT:MoriChecks()

	-------- Player -----------
	if self:IsPossessed() and !self:IsMeleeBusy() and !self.Aiming then 
	local ply = self:GetPossessor()

	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if self:GetPos():Distance(v:GetPos()) <= 75 and self:IsViableMori(v) then v:SetNWEntity('DBDMori_Inflictor',self) else v:SetNWEntity('DBDMori_Inflictor',nil) end end

	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if v:GetNWEntity('DBDMori_Inflictor',nil) == self and ply:KeyDown(IN_ATTACK) then 
	if v:IsValid() and self:IsViableMori(v) and CurTime() > self.MeleeCD and self:GetPos():Distance(v:GetPos()) <= 75 then
		self:PerformMori(v)


	end

	end

	end end


	--------- bot -------------
	if !self:IsPossessed() and !self:IsMeleeBusy() and !self.PerformingMori then
	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if self:GetPos():Distance(v:GetPos()) <= 75 then self:SetNWEntity('DBDMori_Target',v) end end
	local moritarget = self:GetNWEntity('DBDMori_Target',nil)
	
	if moritarget:IsValid() and self:IsViableMori(moritarget) and CurTime() > self.MeleeCD and self:GetPos():Distance(moritarget:GetPos()) <= 75 then
		self:FaceInstant(moritarget)
		self:PerformMori(moritarget)
		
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
		self.GiveUpPatrolCD = CurTime() + math.random(7,8)
		local ppos = tbl[1]:DrG_RandomPos(350,650)
		self:AddPatrolPos(ppos)
		 debugoverlay.Sphere(ppos, 25, 8, Color( 255, 125, 255 ),true )
		else
		self:AddPatrolPos(self:RandomPos(self.WanderDist))
		self.GiveUpPatrolCD = CurTime() + math.random(5,8)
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
		if self.Aiming then
		self:CancelAim()
		end
		self:CancelWipe()
		self:RemoveAllGestures()

		self:Custom_PlaySequence("SearchAttack")
		
		lock:SearchFound(self)
		
		timer.Simple(0.9,function() if IsValid(self) then self:IncreaseYRSmileFlex(0.05,55,0.25) end end)
		timer.Simple(0.15,function() if IsValid(self) and CurTime() > self.LockerDCD then  self:DoLockerFoundDialogue() end end)
		else
		self:Custom_PlaySequence("Search")
		lock:SearchEmpty(self)
		
		end
		
		timer.Simple(3,function() if IsValid(self) then
		self.IsKicking = false
		self:DecreaseYRSmileFlex(0.05,55,0.25)
		end end)

		end
end
------------------------------------------------    
function ENT:OnReachedPatrol()
    self:Wait(0.25)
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
function ENT:IsStuckInEnemy()
	local trace = self:DrG_TraceHull(Vector(0,0,0),{start = self:GetPos()})
	if trace.Entity:IsPlayer() || trace.Entity:IsNextBot() || trace.Entity:IsNPC() then
	return true
	else
	return false
	end
end
------------------------------------------------
function ENT:AddTravelProgress() ------- also  check for travelers to jumpscare :D
    if self:IsPossessed() then 
    local ply = self:GetPossessor()
	local doorsel = ply:GetNW2Entity('DBDPly_DoorSel',nil)
	local initdoor = ply:GetNWEntity('DBDPly_InitDoor',nil)

	if CurTime() > self.JumpscareCD and CurTime() < self.TravelDur then
	
	if IsValid(doorsel.Traveler) and doorsel.Traveler:GetNWBool('DBDPlayer_InitiatingTP',false) == false then
		ply:DBD_PlayGrabScene_FPV(self:GetModel(),self.WeaponEnt:GetModel(),doorsel.Traveler:GetModel())
		doorsel:PlayJumpScare(doorsel.Traveler,self)
		self.JumpscareCD = CurTime() + 10
		timer.Simple(3.5,function() if IsValid(self) and CurTime() > self.DownedCD then self:DoSecurityFoundDialogue() end end)

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
    dofilter:AddPlayer(ply)
    
    self.ScareSnd = CreateSound( ply, "dbd/animatronic/securitydoor/office_jumpscare.mp3",dofilter )
	self.ScareSnd:SetSoundLevel(0)
	self.ScareSnd:PlayEx(0.9,100)
	end

	if IsValid(initdoor.Traveler) and initdoor.Traveler:GetNWBool('DBDPlayer_InitiatingTP',false) == false  then
		ply:DBD_PlayGrabScene_FPV(self:GetModel(),self.WeaponEnt:GetModel(),initdoor.Traveler:GetModel())
		initdoor:PlayJumpScare(initdoor.Traveler,self)
		self.JumpscareCD = CurTime() + 10
		timer.Simple(3.5,function() if IsValid(self) and CurTime() > self.DownedCD then self:DoSecurityFoundDialogue() end end)

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
    dofilter:AddPlayer(ply)
    
    self.ScareSnd = CreateSound( ply, "dbd/animatronic/securitydoor/office_jumpscare.mp3",dofilter )
	self.ScareSnd:SetSoundLevel(0)
	self.ScareSnd:PlayEx(0.9,100)
	end

end

	if self.Traveling then
	
    local prog = ply:GetNWInt('DBDPly_DoorProgress',0)
	local door = ply:GetNW2Entity('DBDPly_DoorB',nil)
    ply:SetNWInt('DBDPly_DoorProgress',math.min(1000,prog + 0.9))

    if prog >= 150 and IsValid(door) and CurTime() > door:GetNWInt('DBDDoor_OpenCD',0) then
        door:SetNWInt('DBDDoor_OpenCD',CurTime() + 5)
        door:ResetSequenceInfo()
        door:SetPlaybackRate(1)
        door:SetSequence("Door_Open_Stay")

    self.DoorSound = CreateSound( self, "dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",dfilter )
	self.DoorSound:SetSoundLevel(0)
	self.DoorSound:PlayEx(0.33,100)
    end

	end
	end
end
function ENT:NewStuckChecks()
	local maxcharges = 150
			local ktrace = util.TraceHull({
				start = self:GetPos(),
				endpos = self:GetPos() + self:GetUp() + self:GetForward(),
				ignoreworld = false,
				filter = self,
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0),
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z)
				})

				if !ktrace.Hit then
				self.StuckCharges = math.max(0,self.StuckCharges - 0.25) 
				end
				 

				if ktrace.Hit then
					self.StuckCharges = math.min(maxcharges,self.StuckCharges + 1)
					
					

				end


				if self.StuckCharges == maxcharges then
					self.StuckCharges = 50
					self:SetPos(self:RandomPos(12,12))
					self:SetCollisionGroup(COLLISION_GROUP_VEHICLE_CLIP)
					timer.Simple(1,function() if IsValid(self) then self:SetCollisionGroup(9) end end)
				end
end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	self:DBDBreathSound()
	self:DBDNetworkValues()
	self:DoHasteEffect()
	self:AddTravelProgress()

	---------- PCam Positioning -------------
	if IsValid(self.PCam) and (self.Grabbing || self.PerformingMori) then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(0,-90,-90))
	self.PCam:SetParent(self,attachment)

	end

	if !self:IsPossessed() then

	local proptbl = {
	func_glass = true,
	prop_physics = true,
	prop_physics_multiplayer = true,
	prop_dynamic = true,
	func_breakable = true,
	func_breakable_surf = true
	}

			local ktrace = util.TraceHull({
				start = self:GetPos(),
				endpos = self:GetPos() + self:GetForward()*4,
				ignoreworld = true,
				filter = function( ent ) return ( proptbl[ent:GetClass()] ) end,
				mins = Vector( Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0) ),
				maxs = Vector( Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z) )
				})
				if IsValid(ktrace.Entity) then
					local ent = ktrace.Entity
					if self.PropBreakCharges == 100 then
					self.PropBreakCharges = 0
						if ent:GetModel() != "models/props_c17/oildrum001_explosive.mdl" then
						ent:TakeDamage(15)
						end

						local phys = ent:GetPhysicsObject()

						if IsValid(phys) then phys:SetVelocity(self:GetForward()*5) end

						
						 
					else
					self.PropBreakCharges = math.min(100,self.PropBreakCharges + 2)
					end
				end
	end

	if self.HasDoor then
	self.AIDoorTol = math.max(0,self.AIDoorTol - 5)
	end


	if self:GetNWBool('DBDAnimatronic_Revealed',false) == true and CurTime() > self.RevealDur then
		self:SetNWBool('DBDAnimatronic_Revealed',false)
	end

	if !self.HasAxe and self:HasEnemy() and !self:IsPossessed() then
	self.ExtraDistTolerance = math.max(0,self.ExtraDistTolerance - 1)
	end

	if !self:IsAIDisabled() then
		self:DrainAimCharges()
	end
end
------------------------------------------------   
function ENT:DoHasteEffect()

		local rateadd = 0

		if !self.HasAxe and !self.Haste then rateadd = 0.025 end
	
		if !self.HasAxe and self.Haste then rateadd = 0.075 end

		if self.HasAxe and self.Haste then rateadd = 0.05 end

		if !self:IsMeleeBusy() then
		self.RunAnimRate =  1 + rateadd
		self.WalkAnimRate = 1 + rateadd
		end


	if self.Haste and CurTime() > self.HasteCD then
		if CurTime() > self.HasteDur then self.Haste = false end
		end


	if CurTime() > self.SpeedCD and CurTime() > self.MeleeCD then
		if !self.HasAxe || self.Haste then
		if game.SinglePlayer() then self.SpeedCD = CurTime() + 0.03 else self.SpeedCD = CurTime() + 0.08 end
		local axeadd = 0
		local haste = 0

		local axenum = self.AxeSpeedAdd
		local hastenum = self.HasteSpeedAdd

			if self.Haste then
				haste = hastenum
			end

			if !self.HasAxe then
				axeadd = axenum
			end
		self:SetDesiredSpeed(self:GetDesiredSpeed() + axeadd + haste)
		if game.SinglePlayer() == false then
		self.HasteCD = CurTime() + 0.1
		end
		
	end
	
end
end
------------------------------------------------   
function ENT:DBD_PersonalNV()
	
	self:SetNWBool('DBDNB_UseAxe',self.UseAxe)
	self:SetNWBool('DBDNB_Kicking',self.IsKicking)
	self:SetNWBool('DBDAnimatronic_Aiming',self.Aiming)
	self:SetNWBool('DBDAnimatronic_HasAxe',self.HasAxe)
	self:SetNWBool('DBDAnimatronic_Traveling',self.Traveling)
	self:SetNWBool('DBDAnimatronic_UsingCam',self.UsingCam)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)
	self:SetNWInt('DBDAnimatronic_RespawnCD',self.AxeRespawnCD)

	----------- Cooldown --------------
	if CurTime() < self.AxeRespawnCD then
	local cd = math.Round(self.AxeRespawnCD-CurTime(),0)
	self:SetNWInt('DBDAnimatronic_RespawnTime',cd)
	else
	self:SetNWInt('DBDAnimatronic_RespawnTime',0)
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
function ENT:UsingPower()
	return false
end
------------------------------------------------
function ENT:IsViableDoor(door,doortbl)
	if doortbl[door:GetClass()] then return true else return false end
end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:MoriChecks()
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
	self:MeleeFaceEnemy()
	self:AIAimCheck()
	self:RegainAxeCheck()
	self:AIGrabChecks()
	self:AIDoorChecks()
	self:PossessorControls()




	if CurTime() > self.GiveUpPatrolCD and !self:IsPossessed() then
	
	if self.SearchingLocker == false and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self.HasDoor = false
	self.SelectedDoor = nil
	self:ClearPatrols()
	end
	end

end
end

------------------------------------------------   
function ENT:PossessorControls() 
	if self:IsPossessed() then
	local ply = self:GetPossessor()


		------------ Aim Axe -------------
		if self.UseAxe and !self:IsMeleeBusy() and CurTime() > self.AimCD and !self.Aiming and self.HasAxe and ply:KeyDown(IN_ATTACK2) then
			self:AimFireAxe()
		end 

		------------ Throw Axe -------------

		if CurTime() > self.AimCD and self.Aiming and !ply:KeyDown(IN_ATTACK2) then
			self:ThrowAxe()
		end

		------------ Lower Axe -------------

		if CurTime() > self.AimCD and self.Aiming and ply:KeyDown(IN_ATTACK) and self.HasAxe then
			self:CancelAim()
			self:AddGesture(ACT_RANGE_ATTACK2_LOW,false)
			timer.Simple(0.5,function() if IsValid(self) then self:RemoveGesture(ACT_RANGE_ATTACK2_LOW) end end)
		end

		------------ Retrieve Axe -------------

		if CurTime() > self.AimCD and CurTime() > self.AxeRespawnCD and !self.Aiming and !self.HasAxe and ply:KeyDown(IN_ATTACK2) then
			self:AddGesture(ACT_PICKUP_RACK,false)
			self:RegainAxe()
			self:EmitSound("dbd/animatronic/axe_reclaim_"..math.random(1,4)..".mp3",90,100)
			self:EmitSound("dbd/animatronic/axe_reclaim_whoosh_"..math.random(1,3)..".mp3",90,100)
			self:AxeRegainEffect(true)
			self:DoSatisfiedSound()
		end

		------------- Grab Axe --------------
		if !self.UsingCam then
		local startpos = self:GetPos() + self:GetUp()*33
		local endpos1 = startpos + self:GetAngles():Forward()*32

			local ktrace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( (ent:IsNPC() || ent:IsPlayer() || ent:IsNextBot()) and self:Disposition(ent) == D_HT and ent:GetNWBool('DBDAxe_Attached',false) == true ) end,
				mins = Vector( -65, -65, -65 ),
				maxs = Vector( 65, 65, 65 )
				})
				
				if IsValid(ktrace.Entity) then
					self.PAxeTarget = ktrace.Entity
					self:SetNW2Entity('DBDAnimatronic_AxeTarget',ktrace.Entity)
				else
					self.PAxeTarget = nil
					self:SetNW2Entity('DBDAnimatronic_AxeTarget',nil)
				end

			

			if IsValid(self.PAxeTarget) and !self:IsMeleeBusy() and CurTime() > self.AimCD and ply:KeyDown(IN_ATTACK) then
				self:DoAxeGrab(self.PAxeTarget)
			end

			end


		------------ Exit Door -------------------
		if self.UsingCam and CurTime() > self.DoorCD and CurTime() > self.DisplayCD and IsValid(ply:GetNWEntity('DBDPly_InitDoor',nil)) and ply:KeyDown(IN_JUMP) then
			local initdoor = ply:GetNWEntity('DBDPly_InitDoor',nil)
    		local attn = initdoor:LookupAttachment("Attach")
   	 		local attach = initdoor:GetAttachment(attn)
			local epos = attach.Pos
			self.UsingCam = false
			ply:SetNWBool('DBDPly_AnimatronicCams',false)
			ply:SetEyeAngles(initdoor:GetAngles())
			initdoor:KillerExit(self)
			self:SetAngles(initdoor:GetAngles())
			timer.Create("DBDAnimatronic_ForceDoorPos"..self:EntIndex(),0.05,3,function() if IsValid(self) and util.IsInWorld(epos) then self:SetPos(epos) debugoverlay.Sphere(epos, 25, 4, Color( 125, 255, 255 ),true ) end end)
			initdoor.ButtonCD = CurTime() + 3
			self:ExitDoor()
		end

	------------- Security Door Detection --------------
		if !self.UsingCam and self.UseDoors then
		local startpos = self:GetPos() + self:GetUp()*33
		local endpos1 = startpos + self:GetAngles():Forward()*25

			local dtrace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( ent:GetClass() == "dbd_securitydoor" ) end,
				mins = Vector( -20, -20, -20 ),
				maxs = Vector( 20, 20, 20 )
				})
				
				if IsValid(dtrace.Entity) then
					self.DoorTarget = dtrace.Entity
					ply:SetNW2Entity('DBDPly_DoorTarget',dtrace.Entity)
				else
					self.DoorTarget = nil
					ply:SetNW2Entity('DBDPly_DoorTarget',nil)
				end
			end

		------------ Enter Door -------------------
		if !self.UsingCam and CurTime() > self.DoorCD and CurTime() > self.DisplayCD and !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) and IsValid(self.DoorTarget) and CurTime() > self.DoorCD and ply:KeyDown(IN_JUMP) then
			self.DoorCD = CurTime() + 1
			self.DisplayCD = CurTime() + 1
			
			self.Traveling = false
			self.UsingCam = true
			local door = self.DoorTarget
			local ang = door:GetAngles()
			ply:SetNWEntity('DBDPly_InitDoor',door)
			self:EnterDoor()
			door:EnableKiller(self)
			door:KillerEnter(self)
			self.DoorCD = CurTime() + 3

			local fardoor = self:GetNearestDoor(true,self:GetPos())
			if IsValid(fardoor) then
			local vec1 = fardoor:GetPos() + fardoor:GetUp()*50
			local vec2 = self:GetPos() + self:GetUp()*50
			local ang = (vec1 - vec2):Angle()
			timer.Simple(2,function() if IsValid(self) and IsValid(ply) then  end end)
			end

    timer.Simple(1.65,function() if IsValid(ply) then
    if IsValid(self.PMerge) then self.PMerge:SetRenderMode(RENDERMODE_NONE) end
    ply:ScreenFade( SCREENFADE.OUT, Color( 0, 0, 0, 255 ), 0.6, 0.1 )
	
   
        timer.Simple(0.6,function() if IsValid(ply) then
		self.DisplayCD = CurTime() + 1
		ply:SetNWBool('DBDPly_AnimatronicCams',true)
        ply:ScreenFade( SCREENFADE.IN, Color( 0, 0, 0, 255 ), 1,0 )
			
        end end)

    end end)

	--------- Positioning --------------
    		local attn = door:LookupAttachment("Attach")
   	 		local attach = door:GetAttachment(attn)
			local epos = attach.Pos
			self:SetAngles(attach.Ang)
			timer.Create("DBDAnimatronic_ForceDoorPos"..self:EntIndex(),0.05,3,function() if IsValid(self) and util.IsInWorld(epos) then self:SetPos(epos) end end)
	end

	------------- Door Teleport Selection  --------------
		if self.UsingCam and CurTime() > self.DisplayCD then
		local startpos = self:GetPos() + self:GetUp()*150
		local endpos1 = startpos + ply:EyeAngles():Forward()*9999
		local initdoor = ply:GetNWEntity('DBDPly_InitDoor',nil)
			local dtrace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return  ( ent != initdoor and ent:GetClass() == "dbd_securitydoor" and ent != self.DoorTarget )  end,
				mins = Vector( -65, -65, -50 ),
				maxs = Vector( 65, 65, 50 )
				})

				debugoverlay.Sphere(dtrace.HitPos,50,0.5,Color(255,255,255),true)

				if dtrace.Entity != nil and dtrace.Entity != self.DoorTarget then

					ply:SetNW2Entity('DBDPly_DoorSel',dtrace.Entity)

                if self.OldSelCam != dtrace.Entity then self.SelectSndCD = 0 end

                self:PlaySelectSound(ply,ply:GetNW2Entity('DBDPly_DoorSel'))

				else
					ply:SetNW2Entity('DBDPly_DoorSel',nil)
				end
	end

	-------------- Do Door TP ------------------
	local doorsel = ply:GetNW2Entity('DBDPly_DoorSel',nil)

	if self.UsingCam and IsValid(doorsel) and CurTime() > self.DisplayCD and ply:KeyDown(IN_ATTACK) then
		self.Traveling = true
		self.TravelDur = CurTime() + 4
		self.DisplayCD = CurTime() + 4
		self:DoPlyDoorTP(ply)
		ply:DBD_PlayKillerTravelScene(self:GetModel(),self.WeaponEnt:GetModel())

    ------------- Audio ---------------

    local office = ply:GetNW2Entity('DBDAnimatronic_Office',nil)
    local entity = self

    if IsValid(office) then entity = office end

    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)

    self.DoorSound = CreateSound( self, "dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",dfilter )
	self.DoorSound:SetSoundLevel(0)
	self.DoorSound:PlayEx(0.33,100)

    self.OfficeStepSound = CreateSound( self, "dbd/animatronic/securitydoor/killer_office_travel.mp3",dfilter )
	self.OfficeStepSound:SetSoundLevel(0)
	self.OfficeStepSound:PlayEx(0.33,100)

    self.ComputerSound = CreateSound( entity, "dbd/animatronic/securitydoor/computer_loop.wav",dfilter )
	self.ComputerSound:SetSoundLevel(50)
	self.ComputerSound:PlayEx(0.05,100)

    self.FanSound = CreateSound( entity, "dbd/animatronic/securitydoor/fan_loop.wav",dfilter )
	self.FanSound:SetSoundLevel(40)
	self.FanSound:PlayEx(0.01,100)
	end

	-------------- Finish Door TP ------------------
	if !self.UsingCam and self.Traveling and CurTime() > ply:GetNWInt('DBDPly_ButtonCD',0)  then
		self:FinishPlyTP(ply)
	end

end
end
------------------------------------------------   
function ENT:DoPlyDoorTP(ply)
	self.Traveling = true 
	self.UsingCam = false
	self.TravelDur = CurTime() + 4
	ply:SetNWInt('DBDPly_ButtonCD',CurTime() + 4)
	ply:SetNWInt('DBDPly_DoorProgress',0)
	ply:SetNWBool('DBDPly_AnimatronicCams',false)
	ply:SetNWBool('DBDPlayer_TravelingOffice',true)

    ply:SetNW2Vector('DBDPly_OfficeLoc',ply:GetPos())
    ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 0.5)
    ply:SetNWBool('DBDPlayer_InitiatingTP',true)

	self:SetPlyOfficePos(ply)
end
------------------------------------------------
function ENT:SetPlyOfficePos(ply)
    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1000,-1000,-1000),Vector(1000,1000,1000))) do
        if v:GetSizeY() > 75 and v:GetSizeX() > 75 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,25,0))
         
        end
    end 

    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1500,-1500,-1500),Vector(1500,1500,1500))) do
        if v:GetSizeY() > 150 and v:GetSizeX() > 150 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,25,0))
        end 
    end
    
    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1500,-1500,-1500),Vector(1500,1500,1500))) do
        if v:GetSizeY() > 250 and v:GetSizeX() > 250 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,25,0))
        end
    end
end
------------------------------------------------   
function ENT:FinishPlyTP(ply)
	self.DoorCD = CurTime() + 1
	self.Traveling = false
	self.UsingCam = false
    --------- Teleport to destination --------------
	local doorsel = ply:GetNW2Entity('DBDPly_DoorSel',nil)
	if IsValid(doorsel) then
    local attn = doorsel:LookupAttachment("Attach")
    local attach = doorsel:GetAttachment(attn)
    self:SetPos(attach.Pos + doorsel:GetForward()*5)
    ply:SetEyeAngles(doorsel:GetAngles())
	doorsel:EnableKiller(self)
	doorsel:KillerExit(self)
	end

	ply:SetNWBool('DBDPly_AnimatronicCams',false)
	ply:SetNWBool('DBDPlayer_TravelingOffice',false)
    ply:SetNWBool('DBDPlayer_InitiatingTP',false)
	ply:SetNWBool('DBDPly_Jumpscared',false)
    ply:DBD_OfficeSceneCleanup()
	ply:SetViewEntity(ply)
	ply:SetNWEntity('DBDPly_InitDoor',nil)
	ply:SetNW2Entity('DBDPly_DoorSel',nil)


	self:ExitDoor()
end
------------------------------------------------  
function ENT:AxeRegainEffect(regain)
	self.AxeModel:SetNoDraw(false)
	

	local ed = EffectData()
	ed:SetEntity( self.AxeModel )
	util.Effect( "dbd_axemanifest", ed, true, true )

	if regain == true then
		timer.Simple(1.5,function() if IsValid(self.AxeModel) then self.AxeModel:SetNoDraw(true) end end)
	end
end
------------------------------------------------  
function ENT:RevealSelf()
	if self:GetNWBool('DBDAnimatronic_Revealed',false) == false then
	self.RevealDur = CurTime() + self.RevealTime
	self:EmitSound("dbd/animatronic/securitydoor/killer_revealed.mp3",120,100)
	self:SetNWBool('DBDAnimatronic_Revealed',true)
end
end
------------------------------------------------
function ENT:AIDoorChecks()
	if !self:IsPossessed() then
	if self.Traveling and CurTime() > self.DoorCheckCD then
		if IsValid(self.SelectedDoor) then
		local door = self.SelectedDoor
    	local attn = door:LookupAttachment("Attach")
   	 	local attach = door:GetAttachment(attn)
		local epos = attach.Pos
		self:SetAngles(door:GetAngles())
		timer.Create("DBDAnimatronic_ForceDoorPos"..self:EntIndex(),0.05,3,function() if IsValid(self) and util.IsInWorld(epos) then self:SetPos(epos) debugoverlay.Sphere(epos, 25, 4, Color( 125, 255, 255 ),true ) end end)
		door.ButtonCD = CurTime() + 3
		
		door:KillerExit(self)
		end
		self:ExitDoor()
		self:SetRenderMode(RENDERMODE_NONE)
		timer.Simple(0.5,function() if IsValid(self) then self:SetRenderMode(RENDERMODE_TRANSCOLOR) end end)
	end


	if self.Aiming == false and self.Traveling == false and IsValid(self.SelectedDoor) and !self:IsMeleeBusy() and CurTime() > self.DoorCD and CurTime() > self.SelectedDoor.ButtonCD then
		local door = self.SelectedDoor
		
        local attachn = door:LookupAttachment("Attach")
        local att = door:GetAttachment(attachn)
        local pos = att.Pos 
		if self:GetPos():Distance(pos) < 120 then
		self.DoorCheckCD = CurTime() + 1
		self.HasDoor = false

		self.GiveUpPatrolCD = CurTime() + 3
		self:ClearPatrols()

		for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do
			if v != self and v:GetPos():Distance(self:GetPos()) <= 1000 then
				v.CancelLockerSearchCD = 0
				v.PatrolDoorCD = CurTime() + math.random(10,25)
				v.GiveUpPatrolCD = 0
				v.HasDoor = false
				v.SelectedDoor = nil
			end
		end

		if IsValid(self.SelectedDoor) then
		self.SelectedDoor:EnableKiller(self)
		else
		self.SelectedDoor = door
		door:EnableKiller(self)
		end

		self:EnterDoor()
		door:KillerEnter(self)

		self.GiveUpPatrolCD = CurTime() + 6

		local randomplayerchance = math.random(0,1000)

		if randomplayerchance <= 500 then
		for k,v in RandomPairs(player.GetAll()) do
			self.SelectedDoor = self:GetNearestDoor(true,v:GetPos())
			debugoverlay.Sphere(self.SelectedDoor:GetPos(),25,25,Color(0,255,0),true)
		end
		else
		self.SelectedDoor = self:GetNearestDoor(false,self:GetPos())
		end

		timer.Create("DBDAnimatronic_ForceDoorPos"..self:EntIndex(),0,55,function() if IsValid(self) and util.IsInWorld(pos) and self:GetPos():Distance(pos) >= 1.25 then self:SetPos(pos) self:SetAngles(att.Ang) end end)

		end

	end
end
end
------------------------------------------------
function ENT:EnterDoor()
	self:Custom_PlaySequence("Security_Enter")
	self:DisableSelf()
	self.DoorCheckCD = CurTime() + 6
    self.PatrolDoorCD = CurTime() + 3.2
    self.DoorCheckCD = CurTime() + 3.2
	self.DisplayCD = CurTime() + 2.5
	self.DoorCD = CurTime() + 2.5

	self:PlayEnterEffects()
	debugoverlay.Sphere(self:GetPos(), 25, 4, Color( 125, 255, 255 ),true )

	timer.Simple(1.5,function()
    if ( IsValid(self.SelectedDoor)) then
        self.PatrolDoorCD = CurTime() + 3.2 
        self.DoorCheckCD = CurTime() + 3.2
		self.GiveUpPatrolCD = CurTime() + 3.5
		local door = self.SelectedDoor
		local ply = self.SelectedDoor.TeleportTarget

		if IsValid(ply) and ply:IsPlayer() then
			for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
				if IsValid(door) and v.TeleportTarget == ply and ply:GetNWBool('DBDPlayer_TravelingOffice',false) == true then
					v:PlayJumpScare(ply,self)
					timer.Simple(3.5,function() if IsValid(self) and CurTime() > self.DownedCD then self:DoSecurityFoundDialogue() end end)
				end
			end
		end

    end
	end)

	timer.Simple(2,function()
	if IsValid(self) then self:SetRenderMode(RENDERMODE_NONE) end 
	if IsValid(self.WeaponEnt) then self.WeaponEnt:SetRenderMode(RENDERMODE_NONE) end
	end)
end
------------------------------------------------
function ENT:PlayEnterEffects()
	local ed = EffectData()
	ed:SetEntity( self )
	util.Effect( "dbd_doorenter", ed, true, true )

	local ed2 = EffectData()
	ed2:SetEntity( self.WeaponEnt )
	util.Effect( "dbd_doorenter", ed2, true, true )
end
------------------------------------------------
function ENT:PlayExitEffects()
	local ed = EffectData()
	ed:SetEntity( self )
	util.Effect( "dbd_doorexit", ed, true, true )

	local ed2 = EffectData()
	ed2:SetEntity( self.WeaponEnt )
	util.Effect( "dbd_doorexit", ed2, true, true )
end
------------------------------------------------
function ENT:ExitDoor()
	self:Custom_PlaySequence("Security_Exit")
	self:EnableSelf()
	self.Traveling = false
	self.HasDoor = false
	self.SelectedDoor = nil
	self.GiveUpPatrolCD = CurTime() + 3
	self.CancelLockerSearchCD = CurTime() + 3
	self.PatrolDoorCD = CurTime() + math.max(5,math.random(self.AIDoorMin,self.AIDoorMax))
    self:Custom_StopSound(self.StepSound)
    self:Custom_StopSound(self.ComputerSound)
    self:Custom_StopSound(self.FanSound)

	self:PlayExitEffects()

	self:SetRenderMode(RENDERMODE_TRANSCOLOR)
	self.WeaponEnt:SetRenderMode(RENDERMODE_TRANSCOLOR)
	debugoverlay.Sphere(self:GetPos(), 25, 4, Color( 255, 255, 125 ),true )
end
------------------------------------------------
function ENT:EnableSelf()
	self:SetMultiCDs(3)
	self:SetNWBool('DBD_NoChase',false)
	self:SetNWBool('DBD_NoStain',false)
	self.CanMelee = true
	self.Traveling = false
	self.BehaviourType = AI_BEHAV_BASE
	self:SetMovements(ACT_RUN,self.DefaultRunSpeed)
	self:DrawShadow(true)
	self:RemoveFlags(FL_NOTARGET)
	self:SetSolidMask(MASK_NPCSOLID)
	self:SetCollisionGroup(COLLISION_GROUP_NPC)
    self:Custom_StopSound(self.StepSound)
    self:Custom_StopSound(self.ComputerSound)
    self:Custom_StopSound(self.FanSound)
end
------------------------------------------------
function ENT:DisableSelf()
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_NoStain',true)
	self.CanMelee = false
	self.Traveling = true
	if !self:IsPossessed() then
	self.BehaviourType = AI_BEHAV_CUSTOM
	end
	self:SetMultiCDs(5)
	self:SetMovements(ACT_IDLE,0)
	self:DrawShadow(false)
	self:AddFlags(FL_NOTARGET)
	self:SetCollisionGroup(1)
end
------------------------------------------------
function ENT:SetMovements(act,speed)
	self.RunAnimation = act
	self.WalkAnimation = act
	self.RunSpeed = speed
	self.WalkSpeed = speed
end
------------------------------------------------   
function ENT:AIGrabChecks()
	if !self:IsPossessed() and CurTime() > self.MeleeCD and self:HasEnemy() then

		local Enemy = self:GetEnemy()
		local meleedist = 150

		local dist = Enemy:GetPos():Distance(self:GetPos()) < meleedist
		if dist and Enemy:GetNWBool('DBDAxe_Attached',false) == true and Enemy:Visible(self) then
		self:DoAxeGrab(Enemy)
		end

	end
end
function ENT:CreatePCam()
	------ Player Grab Cam -----------
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam = ents.Create("prop_dynamic")
	self.PCam:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetParent(self,attachment)
	self.PCam:SetRenderMode(RENDERMODE_NONE)
	self.PCam:DrawShadow(false)
end
function ENT:FootstepSurfaceCode()
end
------------------------------------------------   
function ENT:SetSoundCDS(cd)
	self.BreathCD = CurTime() + cd
	self.AimSoundCD = CurTime() + cd
end
------------------------------------------------   
function ENT:DoAxeGrab(ent)
	local axe = self:GetNWEntity('DBDAnimatronic_Fireaxe',nil)
	self:CreatePCam()
	self.Initial = true
	self.MeleeCD = CurTime() + 7

	if self:GetModel() != "models/dbd/animatronic_skin5.mdl" then
		self:DoSatisfiedSound()
	end

	self:SetSoundCDS(7)


	if IsValid(axe) then
		axe:Remove()
	end

	if IsValid(self.PCam) then

	self:SetNWEntity('DBDKiller_ViewCam',self.PCam)

	end

	timer.Simple(0.28,function() if IsValid(self) and IsValid(self.AxeModel) then self.AxeModel:SetNoDraw(false) end end)

	self:SetMultiCDs(5.15)
	self.MeleeCD = CurTime() + 6
	
	self.Grabbing = true
	self.HasAxe = true

	self:DoFootstepSound()
	
	self:DisableEnemy(ent,4.9,ent:GetMoveType())
	self.Victim = ent
	ent:SetVelocity(Vector(0,0,0))

	timer.Simple(5.2,function() if IsValid(self) then
	self.Grabbing = false
	self.Initial = true
	self:SetNWEntity('DBDKiller_ViewCam',nil)
	self.PCam:Remove()
	end end)

	if ent:GetBoneName(0) == "ValveBiped.Bip01_Pelvis" || ent:GetBoneName(0) == "joint_Char" then
		local oldrendermode = ent:GetNoDraw()
		ent:SetNoDraw(true)


		if ent:GetBoneName(0) == "ValveBiped.Bip01_Pelvis" then
		self:CreateVictimProp(ent)
		elseif ent:GetBoneName(0) == "joint_Char" then
		self:CreateSurvivorProp(ent)
		end


		timer.Simple(5.15,function() if IsValid(ent) then
		ent:SetNoDraw(oldrendermode) 
		end end)
	end
	self:Custom_PlaySequence("Axe_Grab",1)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateVictimProp(ent)
	self.GrabBase = ents.Create("prop_dynamic")
	self.GrabMerge = ents.Create("prop_dynamic")
	local base = self.GrabBase
	local merge = self.GrabMerge
	self:SetNWEntity('DBDAnim_Victim',ent)

	base:SetModel("models/dbd/animatronic_playergestures.mdl")
	base:SetPos(self:GetPos())
	base:SetAngles(self:GetAngles())
	base:SetRenderMode(RENDERMODE_NONE)
	self:DeleteOnRemove(base)

	if ent:IsPlayer() then
		ent:SetNWEntity('DBDAnim_OldView',ent:GetViewEntity())
		if IsValid(self.PCam) then ent:SetViewEntity(self.PCam) end
	end	

	-------- set color -----------
	timer.Simple(0.025,function() if IsValid(base) and IsValid(merge) and IsValid(ent) then
	if ent:IsPlayer() then
		local color = ent:GetPlayerColor()

	end	
	end end)

	merge:SetModel(ent:GetModel())
	merge:SetPos(base:GetPos())
	merge:SetAngles(base:GetAngles())
	merge:SetParent(base)
	merge:AddEffects(EF_BONEMERGE)
	base:DeleteOnRemove(merge)
	merge:SetSkin(ent:GetSkin())

	for k = 0, ent:GetNumBodyGroups() do
		base:SetBodygroup( k,ent:GetBodygroup(k) )
	end

	local seq = base:LookupSequence("DBD_Axe_Grabbed")
	base:ResetSequenceInfo()
	base:SetPlaybackRate(1.32)
	base:SetSequence(seq)


	timer.Create("DBDAnimatronic_TeleportBase"..self:EntIndex(),0.1,20,function() if IsValid(base) and IsValid(merge) then
		base:SetPos(self:GetPos() + self:GetForward()*7 + self:GetRight()*1.5)
		base:SetAngles(self:GetAngles())

	end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CreateSurvivorProp(ent)
	if IsValid(self.GrabBase) then self.GrabBase:Remove() end

	self.GrabBase = ents.Create("prop_dynamic")
	local gbase = self.GrabBase
	self:SetNWEntity('DBDAnim_Victim',ent)
	ent:SetNWEntity('DBDKiller_ViewCam',self.PCam)
	gbase:SetModel(ent:GetModel())
	gbase:SetPos(self:GetPos())
	gbase:SetAngles(self:GetAngles())
	
	self:DeleteOnRemove(gbase)

	for k = 0, ent:GetNumBodyGroups() do
		gbase:SetBodygroup( k,ent:GetBodygroup(k) )
	end

	ent:Custom_PlaySequence("K40AxeGrab")
	local seq = gbase:LookupSequence("K40AxeGrab")
	gbase:ResetSequenceInfo()
	gbase:SetPlaybackRate(0.85)
	gbase:SetSequence(seq)

	timer.Simple(5,function() if IsValid(gbase) then gbase:Remove() end if IsValid(ent) then 
	ent:SetNWEntity('DBDKiller_ViewCam',nil) end end)

	timer.Create("DBDAnimatronic_TeleportBaseS"..self:EntIndex(),0.1,20,function() if IsValid(gbase) then
		gbase:SetPos(self:GetPos() + self:GetForward()*2 + self:GetRight()*1.5)
		gbase:SetAngles(self:GetAngles())
	end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PelvisBoneName(ent)
	return ent:GetBoneName(0)
end 
------------------------------------------------
function ENT:SetMultiCDs(num)
	self.AimCD = CurTime() + num
	self.MeleeCD = CurTime() + num
	self.OpenCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.DoorCheckCD = CurTime() + num
end
------------------------------------------------   
function ENT:DisableEnemy(ent,num,oldmovetype)
		local dmg = DamageInfo()
		local damage = math.max(1,self.GrabDmg)
		dmg:SetDamage( damage )
		dmg:SetAttacker( self )
		dmg:SetDamageType( DMG_GENERIC )



	-------- NPC --------

	if ent:IsNPC() then
		local oldmove = ent:CapabilitiesHas(CAP_MOVE_GROUND)
		ent:SetSchedule(SCHED_NPC_FREEZE)
		ent:SetNPCState(NPC_STATE_INVALID)
		ent:CapabilitiesRemove(CAP_MOVE_GROUND)
		ent:SetPos(self:GetPos() + self:GetForward()*55)

		local oldvjmelee = ent.HasMeleeAttack or false
		local oldvjwep = ent.Weapon_Disabled or true
		ent:SetNWBool('DBDVJ_OldMelee',ent.HasMeleeAttack or false)
		ent:SetNWBool('DBDVJ_OldWep',ent.Weapon_Disabled or true)

		if ent.IsVJBaseSNPC || ent.IsVJBaseSNPC_Human then


		ent.Weapon_Disabled = false
		ent.HasMeleeAttack = false

		end

		local weps = ent:GetWeapons()
		for k,v in pairs(weps) do
			v:SetNoDraw(true)
		end

		timer.Simple(num + 0.1,function() if IsValid(ent) and IsValid(self) then 
			ent:SetRenderMode(RENDERMODE_TRANSTEXTURE) 

		for k,v in pairs(ent:GetWeapons()) do
			v:SetNoDraw(false)
		end

		if ent.IsVJBaseSNPC || ent.IsVJBaseSNPC_Human then
			
		ent.HasMeleeAttack = oldvjmelee
		ent.Weapon_Disabled = oldvjwep
		end

		if oldmove then
		ent:CapabilitiesAdd(CAP_MOVE_GROUND)
		end

		ent:SetSchedule(SCHED_COMBAT_FACE)
		ent:SetNPCState(NPC_STATE_COMBAT)
		ent:SetCondition(COND.NPC_UNFREEZE)

		if self.GrabInstaKill then dmg:SetDamage(ent:Health()*2) end
		ent:ClearSchedule()
		ent:SetCondition(COND.NPC_UNFREEZE)
		ent:TakeDamageInfo(dmg)
			
		end end)		
	end

	-------- Nextbot --------

	if ent:IsNextBot() then

		if ent.IsDrGNextbot then
			ent:DisableAI()
		end

	timer.Simple(num + 0.1,function() if IsValid(ent) and IsValid(self) then 

		if ent.IsDrGNextbot then
			ent:EnableAI()
		end

		if self.GrabInstaKill then dmg:SetDamage(ent:Health()*2) end
		ent:TakeDamageInfo(dmg)

	end end)

	end

	-------- Player --------

	if ent:IsPlayer() then
		ent:Freeze(true)
		ent:SetMoveType(8)
		ent:Flashlight( false )
		timer.Simple(num,function() if IsValid(ent) and IsValid(self) then
			ent:SetRenderMode(RENDERMODE_TRANSTEXTURE) 
			ent:SetViewEntity(ent:GetNWEntity('DBDAnim_OldView',ent)) 
			ent:SetMoveType(oldmovetype)
			ent:Freeze(false)
			if self.GrabInstaKill then dmg:SetDamage(ent:Health()*2) end
			ent:TakeDamageInfo(dmg)
		end end)

	end

end
------------------------------------------------
function ENT:EnableEnemyInterrupted(ent)
	--------- NPC ----------
	if ent:IsNPC() then

	end

	--------- Nextbot ----------
	if ent:IsNextBot() then

	end

	--------- Player ----------
	if ent:IsPlayer() then
			ent:SetRenderMode(RENDERMODE_TRANSTEXTURE) 
			ent:SetViewEntity(ent:GetNWEntity('DBDAnim_OldView',ent)) 
			ent:SetMoveType(2)
			ent:Freeze(false)
	end

end
------------------------------------------------   
function ENT:RegainAxeCheck() 

	if !self:IsPossessed() and !self:IsMeleeBusy() and !self.HasAxe and CurTime() > self.AimCD and CurTime() > self.AxeRespawnCD then

		if self:HasEnemy() then
			local Enemy = self:GetEnemy()
			local meleedist = self.MeleeDist + self.ExtraDistTolerance
			local dist = Enemy:GetPos():Distance(self:GetPos()) > meleedist

				if dist then 
				self:RegainAxe()
				self:DoSatisfiedSound()
				self:AddGesture(ACT_PICKUP_RACK,false)
				self:AxeRegainEffect(true)
			self:EmitSound("dbd/animatronic/axe_reclaim_"..math.random(1,4)..".mp3",90,100)
			self:EmitSound("dbd/animatronic/axe_reclaim_whoosh_"..math.random(1,3)..".mp3",90,100)
				end
		else
			
			self:RegainAxe()
			self:DoSatisfiedSound()
			self:AddGesture(ACT_PICKUP_RACK,false)
			self:AxeRegainEffect(true)
			self:EmitSound("dbd/animatronic/axe_reclaim_"..math.random(1,4)..".mp3",90,100)
			self:EmitSound("dbd/animatronic/axe_reclaim_whoosh_"..math.random(1,3)..".mp3",90,100)
		end


	end
end
------------------------------------------------   
function ENT:RegainAxe() 
	self:SetMultiCDs(1.5)
	self.HasAxe = true
	self.AimCharges = 0

	local axe = self:GetNWEntity('DBDAnimatronic_Fireaxe',nil)

	if IsValid(axe) then
		axe:Remove()
	end

	timer.Simple(1.5,function() if IsValid(self) then self:RemoveGesture(ACT_PICKUP_RACK) end end)
end
------------------------------------------------   
function ENT:DrainAimCharges() 

	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() and CurTime() > self.AimCD then
	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local DistSmall = self:GetPos():Distance(Enemy:GetPos())*0.17

	local trace = util.TraceLine( {
		start = self:GetPos() + self:GetUp()*65,
		endpos = Enemy:GetPos() + Enemy:GetUp()*5 + Enemy:GetUp()*DistSmall,
		filter = {self,Enemy}
	} )

	if trace.HitWorld then	
	self.AimCharges = math.max(1,self.AimCharges - .8)
	end
	
	if !trace.HitWorld || !self:NoGodMode(Enemy) then
	
	self.AimCharges = math.min(80,self.AimCharges + .65)

	
	end

	end
end
------------------------------------------------   
function ENT:AIAimCheck()
	if self.UseAxe then




	if !self:IsPossessed() and self:HasEnemy() and CurTime() > self.AimCD and !self:IsMeleeBusy() then
		local Enemy = self:GetEnemy()
		local Dist = self:GetPos():Distance(Enemy:GetPos())



		if self.Aiming and CurTime() > self.AimCD and self.AimCharges >= 45 then

			self:ThrowAxe()

		end


		if !self.Aiming and self.HasAxe and self:GetPos():Distance(Enemy:GetPos()) > 150 and self:GetPos():Distance(Enemy:GetPos()) < 1000 then

			local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*125,self)
	
				if !trace.HitWorld then
					
					self:AimFireAxe()

				end 

		end

	if (self.AimCharges <= 12 || Dist >= 2000) and CurTime() > self.AimCD and self.Aiming == true then
	if CurTime() > self.AimCD then
	
	self:CancelAim()
	end
	end



	end

end
end
------------------------------------------------   
function ENT:ThrowAxe()
	self:EmitSound("dbd/animatronic/axe_throw_"..math.random(1,4)..".mp3",75,math.random(98,102))
	self:DoEffortSound()
	self.AimCD = CurTime() + 1
	self.DisplayCD = CurTime() + 0.85
	self.OpenCD = CurTime() + 2
	self.MeleeCD = CurTime() + 1.5
	self.ExtraDistTolerance = 1250
	self.AxeRespawnCD = CurTime() + self.AxeRespawnT
	self.HasAxe = false
	self.Aiming = false
	self.CanMelee = true
	self:AddGesture(ACT_RANGE_ATTACK2,false)
	self:RemoveGesture(ACT_RANGE_ATTACK2_LOW)
	self:RemoveGesture(ACT_RANGE_ATTACK1)

	timer.Simple(0.8,function() if IsValid(self) then self:RemoveGesture(ACT_RANGE_ATTACK2)  end end)
	
	timer.Simple(0.33,function() if IsValid(self) then
	
	if !self:IsPossessed() then self:CreateAxeEntity() else self:CreateAxeEntityPossessed() end 
	end end)

	timer.Simple(0.3,function() if IsValid(self) then self.AxeModel:SetNoDraw(true) end end)
end
------------------------------------------------   
function ENT:AimFireAxe() 
	self.AimCD = CurTime() + 1.1
	self.MeleeCD = CurTime() + 1
	self.DisplayCD = CurTime() + 1.12
	self.AimCharges = 40
	self.Aiming = true
	self.CanMelee = false

	self:Custom_StopSound(self.ArmAxeSound)
	self.ArmAxeSound = CreateSound( self, "dbd/animatronic/axe_arm_"..math.random(1,3)..".mp3" )
	self.ArmAxeSound:PlayEx(1,100)
	self.ArmAxeSound:SetSoundLevel(100)

	self:DoAimSound()

	self:AxeRegainEffect(false)

	timer.Simple(0.1,function() if IsValid(self.AxeModel) then self.AxeModel:SetNoDraw(false) end end)

	self:AddGesture(ACT_RANGE_ATTACK1,false)
end
------------------------------------------------   
function ENT:CancelAim() 
	self.AimCD = CurTime() + 1.6
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 1.5
	self.Aiming = false
	self.CanMelee = true
	self:RemoveGesture(ACT_RANGE_ATTACK1)
	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_RANGE_ATTACK2_LOW,false)
	timer.Simple(0.5,function() if IsValid(self) then self:RemoveGesture(ACT_RANGE_ATTACK2_LOW) end end)
	timer.Simple(0.33,function() if IsValid(self) then self.AxeModel:SetNoDraw(true) end end)
	
end
------------------------------------------------   
function ENT:CreateAxeEntity(Enemy) 

	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	
	
	local fireaxe = ents.Create("obj_dbd_fireaxe")

	if IsValid(Enemy) then
	local vec1 = self:GetPos()
	local vec2 = Enemy:GetPos()

	fireaxe:SetAngles( ( vec1 - vec2 ):Angle() )

	end

	fireaxe:SetPos(self:GetPos() + self:GetUp()*65 + self:GetForward()*-10 + self:GetRight()*-11)

	fireaxe:SetOwner(self)
	fireaxe.Owner = self
	fireaxe:SetPhysicsAttacker(self)
	fireaxe:Spawn()
	fireaxe.AxeDamage = self.AxeDamage
	fireaxe.InstaKill = self.InstaKillAxe
	fireaxe.HasteTime = self.HasteTime
	fireaxe.BubbleMaxScale = self.BubbleMaxScale
	fireaxe.BubbleScaleTime = self.BubbleScaleTime
	self:DeleteOnRemove(fireaxe)
	fireaxe:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 
	fireaxe:Activate()
	
	fireaxe:DrG_AimAt(Enemy:GetPos(),1000)
	//constraint.NoCollide(self,fireaxe,0,0)
	
	local phys = fireaxe:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()


	local DistanceAdd =  math.random(0,65) + self:GetPos():Distance(Enemy:GetPos())*math.random(4,4.5)
	local DistAddUp = math.random(0,55) + self:GetPos():Distance(Enemy:GetPos())*0.2
	local DirAim = self:GetAimVector():GetNormal()*(math.max(50,DistanceAdd))
	local Dir =  self:GetAimVector()
	local DirPlayerLeft  = self:GetAimVector() + self:GetRight()*0.042
	local DirPlayerRight  = self:GetAimVector() + self:GetRight()*-0.042
	local DirPlayerLeftSprint = self:GetAimVector() + self:GetRight()*math.random(0.088,0.092)
	local DirPlayerRightSprint  = self:GetAimVector() + self:GetRight()*math.random(-0.088,-0.092)
	
	if Enemy:IsNextBot() || Enemy:IsNPC() then
		
	phys:SetVelocity( DirAim*2 )
	phys:AddVelocity(  self:GetUp()*DistAddUp )
	phys:SetAngles(self:GetAngles())
	end
	
	if Enemy:IsPlayer() then
	local ply = Enemy
	
		if ply:Crouching() then
		fireaxe:SetPos(fireaxe:GetPos() + fireaxe:GetUp()*-5)
		end
	
	local dist = math.max(12,math.min(math.random(12,14),self:GetPos():Distance(ply:GetPos())*0.025))
	local multi = math.random(6,8)*0.01
	local vel = ply:GetVelocity()*multi
	local displacement = vel*dist
	phys:SetVelocity(Dir*DistanceAdd + Vector(0,0,55 + DistAddUp))
	phys:AddVelocity( self:GetUp()*DistAddUp + Vector(displacement.x,displacement.y,displacement.z*0.5))
	end


	end
  phys:AddAngleVelocity( Vector(1000,0,0))
	end
end
------------------------------------------------   
function ENT:CreateAxeEntityPossessed() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local fireaxe = ents.Create("obj_dbd_fireaxe")
	fireaxe:SetPos(self:GetPos() + self:GetUp()*45 + self:GetForward()*5 + self:GetRight()*-9)
	fireaxe:SetOwner(self)
	fireaxe:Spawn()
	fireaxe:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 	
	fireaxe:SetPhysicsAttacker(self)
	
	fireaxe.AxeDamage = self.AxeDamage
	fireaxe.InstaKill = self.InstaKillAxe
	fireaxe.HasteTime = self.HasteTime
	fireaxe.BubbleMaxScale = self.BubbleMaxScale
	fireaxe.BubbleScaleTime = self.BubbleScaleTime
	fireaxe:Activate()
	//constraint.NoCollide(self,fireaxe,0,0)
	
	local phys = fireaxe:GetPhysicsObject()
	if IsValid(phys) then
	phys:Wake()
	local dist = self:PossessorTrace().HitPos
	local AxeSpeed = 3500 -- same value as above
	phys:SetVelocity(self:GetAimVector() * AxeSpeed)
	phys:AddVelocity(self:GetUp()*-75)

	end
	phys:AddAngleVelocity( Vector(1000,0,0))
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

      if !IsValid(self.PAxeTarget) and self.CanMelee and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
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
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.BloodLustLevel = 0
end
------------------------------------------------   
function ENT:IsMeleeBusy()
	if self.Traveling == true || self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true then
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
	self:Custom_PlaySequence("Destroy",1)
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
	self:EmitSound("dbd/animatronic/weapon_swing_"..math.random(1,4)..".mp3",70,100)
	self:DoAttackSound()
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self.Grabbing and self.CanMelee and !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld and Enemy:GetNWBool('DBDAxe_Attached',false) == false and !self:NoGodMode(Enemy) then

	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:NoGodMode(ply)
	
	if ply:IsPlayer() and ply:HasGodMode() then
		return true
	else
	return ply:GetNWBool('DBDPlayer_UsingCam',false) == false and ply:GetNWBool('DBDPlayer_InitiatingTP',false) == true
	end 
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/animatronic/weapon_arm_"..math.random(1,6)..".mp3",80,100)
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
	self:WeaponSwingEffect()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self:EmitSound("dbd/animatronic/weapon_swing_"..math.random(1,4)..".mp3",70,100)
	self:DoAttackSound()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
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
	local trail = util.SpriteTrail( self, 1, Color( 255, 255, 255 ), false, 1, 0.1, 0.25, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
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

	self:WeaponSwingEffect()
	
	local cds = self.WipeTime + 0.15

	self:DoPropDamage()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/animatronic/weapon_swing_"..math.random(1,4)..".mp3",70,100)
	self:DoAttackSound()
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

	if v:Health() <= 0 then
		timer.Simple(0.65,function() if IsValid(self) then self:DoDownedDialogue() end end)
	end	

	timer.Simple(0.75,function() if IsValid(self) and IsValid(v) and v.HealthState == "dying" then self:DoDownedDialogue() end end)
	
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
	
	if self.Grabbing == true || self.Traveling == true || self.PerformingMori == true then return 0 end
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

	if self.Aiming then
	self:CancelAim()
	end

	self.StunCD = CurTime() + 6
	self.AimCD = CurTime() + 5
	self.DoorCD = CurTime() + 5
	self.HasDoor = false
	self.SelectedDoor = false
	local rndm = math.random(0,1000)
	if rndm <= 500 then
	self:Custom_PlaySequence("Stun",1)
	else
	self:Custom_PlaySequence("Stun2",1)
	end
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveAllGestures()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	self:DecreaseYRSmileFlex(0.05,10,0.45)

	local chance = math.random(0,110)

	timer.Simple(1.8,function() if IsValid(self) then
	if chance <= 65 and self:GetModel() == "models/dbd/animatronic_skin4.mdl" and self.HasDialogue == true then
		self:DoStunDialogue()
	else
		self:DoFrustratedSound()
	end

	end end)
	
	end
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed

	self.DoorCD = CurTime() + 0.8
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[JUMP (Default : Spacebar)] to jump")
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	if old:IsPlayer() then

	old:SetCanZoom(true)
	old:SetNWBool('DBDPly_AnimatronicCams',false)
	old:SetNWEntity('DBDPly_InitDoor',nil)
	old:SetNWBool('DBDPly_AnimatronicCams',false)
	old:SetNWBool('DBDPlayer_TravelingOffice',false)
    old:SetNWBool('DBDPlayer_InitiatingTP',false)
    old:DBD_OfficeSceneCleanup()
	old:SetViewEntity(old)

	end

end
------------------------------------------------  
function ENT:OnRemove()
    self:Custom_StopSound(self.StepSound)
    self:Custom_StopSound(self.ComputerSound)
    self:Custom_StopSound(self.FanSound)

	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopCustomSounds()


	if IsValid(self.Victim) then
	self:EnableEnemyInterrupted(self.Victim)
	end
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.AimSound)
	self:Custom_StopSound(self.SatisfiedSound)
	self:Custom_StopSound(self.FrustSound)
	self:Custom_StopSound(self.AttackSound)
	self:Custom_StopSound(self.EffortSound)
	self:Custom_StopSound(self.StunSound)
	self:Custom_StopSound(self.SpawnVLSound)
	self:Custom_StopSound(self.StunDSound)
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

	self:ClearPatrols()

	if self.Aiming then
		self:CancelAim()
	end

	if CurTime() > self.SpotCD then
	self.SpotCD = CurTime() + 1
	self.GiveUpPatrolCD = CurTime() + 8
	self.RandomPlayerCD = CurTime() + math.random(15,25)
	self.RunSpeed = self.RunSpeed - self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed - self.BloodlustSpeedAdd*self.BloodLustLevel
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3

	-------- Door Actions ----------------
		if ent:IsPlayer() then
			
		for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
			if v:GetPos():Distance(self:GetPos()) <= 1250 and v.User == ent then
				self:HuntPlayerDoor(ent,v)
			end
		end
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
end
------------------------------------------------
function ENT:OnSpotted() 
	if !self.Traveling and !self:IsPossessed() then
	self.HasDoor = false
	self.SelectedDoor = nil
	self.PatrolDoorCD = CurTime() + 5
	self.RandomPlayerCD = CurTime() + 5
	self.DoorCD = CurTime() + 5
	end
end
------------------------------------------------
 function ENT:HuntPlayerDoor(ent,door)
	if self.UseDoors then
			local cancelcd = math.random(8,16)
			self.CancelLockerSearchCD = CurTime() + cancelcd
			self.GiveUpPlayerLockerCD = CurTime() + cancelcd
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			self.OpenCD = CurTime() + 4
			self.FindCD = CurTime() + 5
			self.DoorCD = CurTime() + 2
			self.LockerCD = CurTime() + 6
   			local attn = door:LookupAttachment("Attach")
    		local attach = door:GetAttachment(attn)
			self:RemovePatrol(self:GetPatrol())
			self.HasDoor = true
			self.SelectedDoor = door
			self.PatrolDoorCD = 0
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoStunDialogue()
	if CurTime() > self.StunDCD and self.HasDialogue and self:GetModel() != "models/dbd/animatronic_skin5.mdl" then
	local set = self.StunDSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/scream_1.mp3"
	self:Custom_StopSound(self.ScreamSound)

	if set == 1 then
		sound = "dbd/animatronic/dialogue/yellowrabbit/stunned_"..math.random(1,3)..".mp3"
		self.StunDSet = 2

	else

		sound = "dbd/animatronic/dialogue/yellowrabbit/stunned_"..math.random(4,5)..".mp3"
		self.StunDSet = 1
	
	end

	self.StunDCD = CurTime() + 1
	self.ScreamSound = CreateSound( self, sound )
	self.ScreamSound:SetSoundLevel(120)
	self.ScreamSound:PlayEx(1,100)
	if mdl == glitch then
	self.ScreamSound:ChangeVolume(0,2)
	end
end
end
------------------------------------------------    
function ENT:DoSpawn_Voiceline()
	local chance = math.random(0,100)
	if chance <= 65 and self.HasDialogue and self:GetModel() != "models/dbd/animatronic_skin5.mdl" then
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/dialogue/spawn_"..math.random(1,22)..".mp3"

	if mdl == yellow then sound = "dbd/animatronic/dialogue/yellowrabbit/spawn_"..math.random(1,17)..".mp3" end

	
	self.SpawnVLSound = CreateSound( self, sound )
	self.SpawnVLSound:SetSoundLevel(80)
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + 1
	timer.Simple(0.5,function() if IsValid(self) and !self:HasEnemy() then self.SpawnVLSound:PlayEx(0.9,100)  end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoLockerFoundDialogue()
	if CurTime() > self.LockerDCD  and self:GetModel() != "models/dbd/animatronic_skin5.mdl" and self.HasDialogue then
	local set = self.LockerDSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(7,10)..".mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(1,3)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/locker_spotted_"..math.random(1,5)..".mp3"
		end

		self.LockerDSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(4,6)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/locker_spotted_"..math.random(6,10)..".mp3"
		end

		self.LockerDSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(7,10)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/locker_spotted_"..math.random(11,16)..".mp3"
		end

		self.LockerDSet = 1

	end


	self.LockerDCD = CurTime() + 1
	self.LockerDSound = CreateSound( self, sound )
	self.LockerDSound:SetSoundLevel(80)
	self.LockerDSound:PlayEx(1,100)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDownedDialogue()
	local chance = math.random(0,100)
	local num = 50
	if self:GetModel() == "models/dbd/animatronic_skin5.mdl" then num = math.random(15,25) end
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then num = 38 end
	
	if chance <= 50 and CurTime() > self.DownedCD and self.HasDialogue then
	local set = self.DownedSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/dialogue/downed_"..math.random(1,10)..".mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/dialogue/downed_"..math.random(1,5)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(1,2)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/downed_"..math.random(1,2)..".mp3"
		end

		self.DownedSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/dialogue/downed_"..math.random(6,10)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(3,5)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/downed_"..math.random(3,4)..".mp3"
		end

		self.DownedSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/dialogue/downed_"..math.random(11,16)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(6,8)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/downed_"..math.random(5,6)..".mp3"
		end

		self.DownedSet = 1

	end

	local pitch = 100

	if mdl == glitch then pitch = math.random(80,110) end

	self.DownedCD = CurTime() + math.random(3,6)
	self.CleanSoundCD = CurTime() + 3
	self.DownedSound = CreateSound( self, sound )
	self.DownedSound:SetSoundLevel(80)
	self.DownedSound:PlayEx(1,100)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriDialogue()
	local chance = math.random(0,100)
	local num = 50
	if self:GetModel() == "models/dbd/animatronic_skin5.mdl" then num = math.random(15,25) end
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then num = 38 end
	
	if CurTime() > self.MoriDCD and self.HasDialogue then
	local set = self.MoriDSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/dialogue/mori_"..math.random(1,10)..".mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/dialogue/mori_"..math.random(1,10)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/mori_"..math.random(1,5)..".mp3"
		end

		self.MoriDSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/dialogue/mori_"..math.random(11,19)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/mori_"..math.random(6,9)..".mp3"
		end

		self.MoriDSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/dialogue/mori_"..math.random(20,29)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/mori_"..math.random(10,13)..".mp3"
		end

		self.MoriDSet = 1

	end

	local pitch = 100

	if mdl == glitch then pitch = math.random(80,110) end

	self.MoriDCD = CurTime() + math.random(3,6)
	self.CleanSoundCD = CurTime() + 3
	self.MoriDSound = CreateSound( self, sound )
	self.MoriDSound:SetSoundLevel(80)
	self.MoriDSound:PlayEx(1,100)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriLaugh()
	local chance = math.random(0,100)
	local num = 50
	if self:GetModel() == "models/dbd/animatronic_skin5.mdl" || self:GetModel() == "models/dbd/animatronic_skin4.mdl" then return end
	
	if CurTime() > self.MoriLCD then
	local set = self.MoriLSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/vo/laugh_mori_"..math.random(1,7)..".mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/laugh_mori_"..math.random(1,3)..".mp3"

		self.MoriLSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/laugh_mori_"..math.random(4,5)..".mp3"

		self.MoriLSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/laugh_mori_"..math.random(6,7)..".mp3"

		self.MoriLSet = 1

	end

	self.MoriLCD = CurTime() + math.random(3,6)
	self.MoriLSound = CreateSound( self, sound )
	self.MoriLSound:SetSoundLevel(80)
	self.MoriLSound:PlayEx(1,100)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoSecurityFoundDialogue()
	local chance = math.random(0,100)
	local num = 50
	if self:GetModel() == "models/dbd/animatronic_skin5.mdl" then num = math.random(20,30) end
	if self:GetModel() == "models/dbd/animatronic_skin4.mdl" then num = 80 end
	
	if chance <= 65 and CurTime() > self.DownedCD and self.HasDialogue then
	local set = self.DownedSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/dialogue/downed_"..math.random(1,10)..".mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(1,3)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(1,2)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/grabbed_"..math.random(1,4)..".mp3"
		end

		self.DownedSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(4,7)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(3,5)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/grabbed_"..math.random(5,8)..".mp3"
		end

		self.DownedSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/dialogue/locker_spotted_"..math.random(8,10)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(6,8)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/dialogue/yellowrabbit/grabbed_"..math.random(9,11)..".mp3"
		end

		self.DownedSet = 1

	end

	local pitch = 100

	if mdl == glitch then pitch = math.random(80,110) end

	self.DownedCD = CurTime() + math.random(3,6)
	self.CleanSoundCD = CurTime() + 3
	self.DownedSound = CreateSound( self, sound )
	self.DownedSound:SetSoundLevel(80)
	self.DownedSound:PlayEx(1,100)

	end
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	local set = self.BreathSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/scream_1.mp3"
	local vol = 1
	self:Custom_StopSound(self.ScreamSound)
	self.BreathCD = CurTime() + math.random(3,5)
	if set == 1 then

		sound = "dbd/animatronic/vo/breathe_"..math.random(1,2)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/breathe_"..math.random(1,5)..".mp3"
		end

		if mdl == yellow then

			if self:HasEnemy() then
			sound = "dbd/animatronic/vo/yellowrabbit/breathe_"..math.random(1,7)..".mp3"
			self.BreathCD = CurTime() + 1
			else
			sound = "dbd/animatronic/vo/yellowrabbit/breathe_"..math.random(1,7)..".mp3"
			self.BreathCD = CurTime() + 1
			end

		end

		self.BreathSet = 2

	else

		sound = "dbd/animatronic/vo/breathe_3.mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/breathe_"..math.random(6,10)..".mp3"
		end

		if mdl == yellow then

			if self:HasEnemy() and CurTime() > self.CbreathCD then

				if self.CBreathSet == 1 then
				sound = "dbd/animatronic/vo/yellowrabbit/breathe_chase_"..math.random(1,3)..".mp3"
				self.CBreathSet = 2
				end

				if self.CBreathSet == 2 then
				sound = "dbd/animatronic/vo/yellowrabbit/breathe_chase_"..math.random(4,5)..".mp3"
				self.CBreathSet = 3
				end

				if self.CBreathSet == 3 then
				sound = "dbd/animatronic/vo/yellowrabbit/breathe_chase_"..math.random(6,7)..".mp3"
				self.CBreathSet = 1
				end

			self.CbreathCD = CurTime() + math.random(6,9)
			self.BreathCD = CurTime() + math.random(2,3)
			vol = 0.5
			else
			sound = "dbd/animatronic/vo/yellowrabbit/breathe_out_"..math.random(1,4)..".mp3"
			self.BreathCD = CurTime() + math.random(2,3)
			end

		end

		self.BreathSet = 1
	
	end

	

	self.BreathSound = CreateSound( self, sound )
	self.BreathSound:SetSoundLevel(80)
	self.BreathSound:PlayEx(vol,100)
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoFootstepSound()
		local sound = "dbd/animatronic/body_move_"..math.random(1,4)..".mp3"
		local model = "models/dbd/animatronic_skin5.mdl"

		if self:GetModel() != model then

		self:EmitSound("dbd/animatronic/step_heavy_"..math.random(1,7)..".mp3",90,math.random(90,110))
		self:EmitSound("dbd/animatronic/body_move_"..math.random(1,10)..".mp3",90,math.random(90,110))

		if self.StepSet == 1 then
		sound = "dbd/animatronic/body_move_"..math.random(1,3)..".mp3"
		self.StepSet = 2
		end

		if self.StepSet == 2 then
		sound = "dbd/animatronic/body_move_"..math.random(4,5)..".mp3"
		self.StepSet = 3
		end

		if self.StepSet == 3 then
		sound = "dbd/animatronic/body_move_"..math.random(6,7)..".mp3" --- !!!!!!!!
		self.StepSet = 4
		end

		if self.StepSet == 4 then
		sound = "dbd/animatronic/body_move_"..math.random(8,10)..".mp3"
		self.StepSet = 1
		end

		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		local vol = 1

		if mdl == glitch then vol = 0.8 end
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,sound,filter)
		self.StepSound:SetSoundLevel(90)
		self.StepSound:PlayEx(vol,math.random(95,102))

		else

		self:EmitSound("dbd/animatronic/glitchtrap/body_move_"..math.random(1,7)..".mp3",60,math.random(90,110))

		end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoScreamSound()
	if CurTime() > self.ScreamCD then
	local set = self.ScreamSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/scream_1.mp3"
	self:Custom_StopSound(self.ScreamSound)

	if set == 1 then

		sound = "dbd/animatronic/vo/scream_"..math.random(1,3)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/shhh_"..math.random(1,3)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/scream_"..math.random(1,2)..".mp3"
		end

		self.ScreamSet = 2

	else

		sound = "dbd/animatronic/vo/scream_"..math.random(4,5)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/shhh_"..math.random(4,5)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/scream_3.mp3"
		end

		self.ScreamSet = 1
	
	end

	self.ScreamCD = CurTime() + 1
	self.ScreamSound = CreateSound( self, sound )
	self.ScreamSound:SetSoundLevel(120)
	self.ScreamSound:PlayEx(1,100)
	if mdl == glitch then
	self.ScreamSound:ChangeVolume(0,2)
	end
end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoSatisfiedSound()
	if CurTime() > self.SatisfiedCD  then
	local set = self.SatisfiedSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local sound = "dbd/animatronic/vo/scream_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/satisfied_"..math.random(1,5)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(1,3)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/satisfied_"..math.random(1,5)..".mp3"
		end

		self.SatisfiedSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/satisfied_"..math.random(6,10)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(4,5)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/satisfied_"..math.random(6,10)..".mp3"
		end

		self.SatisfiedSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/satisfied_"..math.random(11,15)..".mp3"

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/laugh_"..math.random(6,7)..".mp3"
		end

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/satisfied_"..math.random(11,15)..".mp3"
		end

		self.SatisfiedSet = 1

	end


	self.SatisfiedCD = CurTime() + 1
	self.SatisfiedSound = CreateSound( self, sound )
	self.SatisfiedSound:SetSoundLevel(80)
	self.SatisfiedSound:PlayEx(0.75,100)
	self.SatisfiedSound:ChangeVolume(1)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoAimSound()
	if CurTime() > self.AimSoundCD then 
	local set = self.AimSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/axe_aim_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/axe_aim_"..math.random(1,3)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/axe_aim_"..math.random(1,3)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/axe_aim_"..math.random(1,3)..".mp3"
		end

		self.AimSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/axe_aim_"..math.random(4,7)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/axe_aim_"..math.random(4,7)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/axe_aim_"..math.random(4,7)..".mp3"
		end

		self.AimSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/axe_aim_"..math.random(8,10)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/axe_aim_"..math.random(8,10)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/axe_aim_"..math.random(8,10)..".mp3"
		end

		self.AimSet = 1

	end

	local vol = 1

	if mdl == glitch then vol = 0.5 end

	self.AimSoundCD = CurTime() + 1
	self.AimSound = CreateSound( self, sound )
	self.AimSound:SetSoundLevel(80)
	self.AimSound:PlayEx(vol,100)
	self.AimSound:ChangeVolume(1)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoEffortSound()
	if CurTime() > self.EffortCD then 
	local set = self.EffortSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/axe_aim_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/attack_"..math.random(1,3)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/efforthard_"..math.random(1,6)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/efforthard_"..math.random(1,6)..".mp3"
		end

		self.EffortSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/attack_"..math.random(4,6)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/efforthard_"..math.random(7,14)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/efforthard_"..math.random(7,16)..".mp3"
		end

		self.EffortSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/attack_"..math.random(7,8)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/efforthard_"..math.random(15,20)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/efforthard_"..math.random(17,22)..".mp3"
		end

		self.EffortSet = 1

	end


	self.EffortCD = CurTime() + 1
	self.EffortSound = CreateSound( self, sound )
	self.EffortSound:SetSoundLevel(80)
	self.EffortSound:PlayEx(1,100)
	self.EffortSound:ChangeVolume(1)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoAttackSound()
	if CurTime() > self.AttackSoundCD then 
	local set = self.AttackSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/axe_aim_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/attack_"..math.random(1,3)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/attack_"..math.random(1,5)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/attack_"..math.random(1,5)..".mp3"
		end

		self.AttackSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/attack_"..math.random(4,6)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/attack_"..math.random(6,10)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/attack_"..math.random(6,10)..".mp3"
		end

		self.AttackSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/attack_"..math.random(7,8)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/attack_"..math.random(11,15)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/attack_"..math.random(11,15)..".mp3"
		end

		self.AttackSet = 1

	end


	self.AttackSoundCD = CurTime() + 1
	
	self.AttackSound = CreateSound( self, sound )
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(1,100)
	self.AttackSound:ChangeVolume(1)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoCleanSound()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	if CurTime() > self.CleanSoundCD and self:GetModel() != glitch then 
	local set = self.CleanSet
	local mdl = self:GetModel()
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/axe_aim_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/clean_"..math.random(1,5)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/clean_"..math.random(1,4)..".mp3"
		end

		self.CleanSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/clean_"..math.random(6,8)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/clean_"..math.random(5,8)..".mp3"
		end

		self.CleanSet = 3


	end

	if set == 3 then

		sound = "dbd/animatronic/vo/clean_"..math.random(9,13)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/clean_"..math.random(9,11)..".mp3"
		end

		self.CleanSet = 1

	end


	self.CleanSoundCD = CurTime() + 1
	self.CleanSound = CreateSound( self, sound )
	self.CleanSound:SetSoundLevel(80)
	self.CleanSound:PlayEx(1,100)
	self.CleanSound:ChangeVolume(1)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StunSoundCode()
	if CurTime() > self.StunSoundCD then 
	local set = self.StunSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/stunned.mp3"
	self:StopCustomSounds()

	if set == 1 then

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/stun_"..math.random(1,3)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/stun_"..math.random(1,3)..".mp3"
		end

		self.StunSet = 2

	end

	if set == 2 then

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/stun_"..math.random(4,5)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/stun_"..math.random(4,5)..".mp3"
		end

		self.StunSet = 1

	end


	self.StunSoundCD = CurTime() + 1
	
	self.StunSound = CreateSound( self, sound )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	self.StunSound:ChangeVolume(0.8)

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoFrustratedSound()
	if CurTime() > self.FrustSoundCD then 
	local set = self.FrustSet
	local mdl = self:GetModel()
	local glitch = "models/dbd/animatronic_skin5.mdl"
	local yellow = "models/dbd/animatronic_skin4.mdl"
	local sound = "dbd/animatronic/vo/frustrated_1.mp3"
	self:StopCustomSounds()

	if set == 1 then

		sound = "dbd/animatronic/vo/frustrated_"..math.random(1,5)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/frustrated_"..math.random(1,5)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/frustrated_"..math.random(1,5)..".mp3"
		end

		self.FrustSet = 2

	end

	if set == 2 then

		sound = "dbd/animatronic/vo/frustrated_"..math.random(6,10)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/frustrated_"..math.random(6,10)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/frustrated_"..math.random(6,10)..".mp3"
		end

		self.FrustSet = 3

	end

	if set == 3 then

		sound = "dbd/animatronic/vo/frustrated_"..math.random(11,15)..".mp3"

		if mdl == yellow then
		sound = "dbd/animatronic/vo/yellowrabbit/frustrated_"..math.random(11,15)..".mp3"
		end

		if mdl == glitch then
		sound = "dbd/animatronic/vo/glitchtrap/frustrated_"..math.random(11,15)..".mp3"
		end

		self.FrustSet = 1

	end


	self.FrustSoundCD = CurTime() + 1
	
	self.FrustSound = CreateSound( self, sound )
	self.FrustSound:SetSoundLevel(80)
	self.FrustSound:PlayEx(1,100)
	self.FrustSound:ChangeVolume(0.8)

	end
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/animatronic/weapon_impact_"..math.random(1,5)..".mp3",80,math.random(98,102))
	end
end
------------------------------------------------
function ENT:PlaySelectSound(ply,selcam)
    if CurTime() > self.SelectSndCD and IsValid(selcam) then
    
    self.OldSelCam = selcam
    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)
   
    self.SelectSnd = CreateSound( self, "dbd/animatronic/securitydoor/door_hover.mp3",dfilter )
	self.SelectSnd:SetSoundLevel(0)
	self.SelectSnd:PlayEx(0.33,100)
    self.SelectSndCD = CurTime() + 999
    end
end
------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)