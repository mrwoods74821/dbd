if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Xenomorph"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/xenomorph_skin1.mdl"}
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

ENT.PerformingMori = false

-- FPV Model --
ENT.UseFPVBase = true

ENT.FPVBase = nil
ENT.FPVMerge = nil
ENT.FPVCusView = nil
ENT.FPVAction = false

ENT.CusFOV = 75
ENT.OGFOV = 75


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
ENT.HasTunnels = true
ENT.HasRunner = true
ENT.CanKickDoors = true
ENT.CanBloodLust = true
ENT.BloodlustTime = 15
ENT.MaxBloodlustCharges = 3
ENT.BloodlustCharges = 0
ENT.BloodlustSpeedAdd = 25

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDXENOMORPH"}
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
ENT.MaxYawRate = 900


-- Climbing --
ENT.ClimbLedges = true
ENT.ShouldClimb = true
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
ENT.Runner = false
ENT.TailAttacking = false
ENT.Traveling = false

ENT.TravelEnt = nil
ENT.AISelStation = nil
ENT.SelStation = nil
ENT.TravelCD = 0
ENT.TravelSpeed = 15
ENT.PlyTries = 15

ENT.AIPatrolMin = 8
ENT.AIPatrolMax = 16
ENT.TailAtkRadius = 65

ENT.BackupPos = Vector(0,0,0)
ENT.AITravelTime = 0
ENT.AISelStationExpire = 0
ENT.PatrolTravelCD = 0

ENT.RunnerSpeedMulti = 1.25
ENT.MaxRunnerCharges = 500
ENT.RunnerCharges = 500
ENT.CDrainRate = 250

ENT.TailAttackCD = 0
ENT.TailDamageCD = 0
ENT.TailDamage = 50
ENT.Charges = 0
ENT.MaxCharges = 10000
ENT.ChargeCD = 0
ENT.ChargeAmount = 5
ENT.TravelChargeMulti = 5
ENT.StatEnterForceLookDur = 0

ENT.AITailAttackDist = 270
ENT.AILookAtCD = 0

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

ENT.TailAttackSet = 1
ENT.TailAttackSndCD = 0
ENT.TailAttackSound = nil

ENT.MeleeAttackSet = 1
ENT.MeleeAttackSndCD = 0
ENT.MeleeAttackSound = nil

ENT.BurnSet = 1
ENT.BurnSndCD = 0
ENT.BurnSound = nil

ENT.ExitSet = 1
ENT.ExitSndCD = 0
ENT.ExitSound = nil

ENT.PowerAlerted = false
ENT.AlertSndCD = 0  
ENT.PowerEnterSnd = nil
ENT.PowerExitSnd = nil

ENT.ImpactSoundCD = 0

-- Possession --

ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 40),
    distance = 100
  },
  {
    offset = Vector(14, 0, 15),
    distance = 0,
    eyepos = false
  }
}
ENT.PossessionBinds = { 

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
		local offset = self:DecideViewOffsetDBDCustom(view)

		if self:DBDDecideFPVFollowHead() then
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DBDDecideFPVFollowHead()
	if !IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) and !IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) and self:CurrentViewPreset() == 1 then return false end
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) and !IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return false else return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DecideViewOffsetDBDCustom(view)
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) then 
		if IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return Vector(5,-5,-6) end

		if !IsValid(IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil))) then
		if self:GetNWBool('DBDXeno_Runner',false) == true then
		return Vector(-2,-5,-6)
		else
		return Vector(-8,0,37)
		end
	end
	else
		return view.offset or Vector(0,0,0)
	end
end
------------------------------------------------
function ENT:DBDFPV_CusViewPos()
	if self:IsPossessed() and IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then
		local ply = self:GetPossessor()
		local base = self.FPVBase
		local cusv = self:GetNWEntity('DBDNB_CusViewEnt',nil)
		local attn = base:LookupAttachment("CamDetails")
		local att = base:GetAttachment(attn)
		cusv:SetPos(att.Pos)
	end
end
------------------------------------------------
function ENT:DBDFPV_ForcePlayerLook(dur,useview,usepos,cusang)
	if self:CurrentViewPreset() == 2 and self:IsPossessed() and IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd')) then
		local ply = self:GetPossessor()
		local base = self.FPVBase
		local attn = base:LookupAttachment("CamDetails")
		local att = base:GetAttachment(attn)
		local ang = att.Ang

		if usepos then
		self.FPVCusView = ents.Create("prop_dynamic")
		local cusv = self.FPVCusView
		self:DeleteOnRemove(cusv)
		cusv:SetModel("models/hunter/blocks/cube025x025x025.mdl")
		cusv:SetPos(self:GetPos() + self:GetUp()*50)
		cusv:SetAngles(self:GetAngles())
		cusv:SetSolid(0)
		cusv:SetOwner(self) 
		cusv:SetModelScale(0,0)
		cusv:Spawn()
		self:SetNWEntity('DBDNB_CusViewEnt',cusv)
		end

		if useview then
		ply:SetNWAngle('DBDNB_TargetView',ang)
		else
		ply:SetNWAngle('DBDNB_TargetView',cusang)
		end

		timer.Simple(dur - 0.05,function()
		if IsValid(ply) then if IsValid(self) then ply:SetNWAngle('DBDNB_TargetView',self:GetAngles()) else ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetEyeAngles(Angle(ply:EyeAngles(),0,0)) end end
		end)

		timer.Simple(dur,function()
		if IsValid(ply) then ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) end
		if IsValid(self) then self:SetNWEntity('DBDNB_CusViewEnt',nil) self:SetNW2Bool('DBDNB_ForceEyePos',true) if IsValid(self.FPVCusView) then self.FPVCusView:Remove() end end
		end)
	end
end
------------------------------------------------
function ENT:GetPossessorPos(tr)
	local gate = self:GetNWEntity('DBDXeno_TravelENT',nil)
	local cusview = self:GetNWEntity('DBDNB_CusViewEnt',nil)
	if IsValid(gate) then
	return gate:GetPos(), self:GetPossessor():EyeAngles() else return tr.HitPos, self:GetPossessor():EyeAngles() end
end



if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self:SetNWBool('DBDXeno_IsThreatToTurret',true)
	

	local afilter = RecipientFilter()
	afilter:AddAllPlayers()

	self.MeleeCD = CurTime() + 1
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.PatrolTravelCD = CurTime() + math.random(self.AIPatrolMin,self.AIPatrolMax)
	self:AvoidObstacles(false)
	self.CDrainRate = 1000
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self:SetupFPVBase()
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()
	self.PatrolTravelCD = CurTime() + math.random(self.AIPatrolMin,self.AIPatrolMax)
	
	end end)

end
function ENT:SetupFPVBase()
	--- FPV Model ---
	if self.UseFPVBase == true then
	self.FPVBase = ents.Create("prop_dbdfpv")
	self:DeleteOnRemove(self.FPVBase)
	self.FPVBase:SetModel("models/dbd/fpvmdls/xenomorph_fpv.mdl")
	self.FPVBase:SetParent(self)
	self.FPVBase:SetAngles(self:GetAngles())

	self.FPVBase:SetPos(self:GetPos())
	self.FPVBase:SetNW2Bool('DBDNB_FPVBase',true)
	self:SetNW2Entity('DBDNB_FPVBase_Fnd',self.FPVBase) 

	--- FPV Merge ---
	self.FPVMerge = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVMerge)
	self:DeleteOnRemove(self.FPVMerge)
	self.FPVMerge:SetParent(self.FPVBase)
	self.FPVMerge:AddEffects( EF_BONEMERGE )
	self.FPVMerge:SetAngles(self.FPVBase:GetAngles())
	self.FPVMerge:SetPos(self.FPVBase:GetPos())
	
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_xenomorph_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_xenomorph_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_xenomorph_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_xenomorph_speed", 1 )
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

	if Creator:GetInfoNum( "dbd_killer_hasfpv", 1 ) == 0 then self:SetNW2Entity('DBDNB_FPVBase_Fnd',nil)
	if IsValid(self.FPVBase) then self.FPVBase:Remove() end
	end

	self.CusFOV = Creator:GetInfoNum( "dbd_killer_fov", 1 )

	self.MaxCharges = Creator:GetInfoNum( "dbd_xenomorph_maxcharges", 1 )
	self.AIPatrolMin = Creator:GetInfoNum( "dbd_xenomorph_minpatrolstation", 1 )
	self.AIPatrolMax = Creator:GetInfoNum( "dbd_xenomorph_maxpatrolstation", 1 )
	self.TravelSpeed = Creator:GetInfoNum( "dbd_xenomorph_travelspeed", 1 )
	self.CDrainRate = (25 + self.MaxCharges*0.025 + Creator:GetInfoNum( "dbd_xenomorph_cdrainrate", 1 ))
	self.TravelChargeMulti = Creator:GetInfoNum( "dbd_xenomorph_travelchargemulti", 1 )
	self.TailDamage = Creator:GetInfoNum( "dbd_xenomorph_taildamage", 1 )
	self.RunnerSpeedMulti = Creator:GetInfoNum( "dbd_xenomorph_runnerspeedmulti", 1.25 )

	self:SetCosmeticsCreator(Creator)
	
	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetModel(self:GetModel())
	end

	if Creator:GetInfoNum( "dbd_xenomorph_power", 1 ) == 0 then self.HasTunnels = false else self.HasTunnels = true  end

	if Creator:GetInfoNum( "dbd_xenomorph_runner", 1 ) == 0 then self.HasRunner = false else self.HasRunner = true  end
	
	if Creator:GetInfoNum( "dbd_xenomorph_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)


	end
end
function ENT:PlayFPVGesture(ACT)
	if IsValid(self.FPVBase) then
		self.FPVBase:ForceAnimation(ACT)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RemoveFPVGesture(ACT)
	if IsValid(self.FPVBase) then
		self.FPVBase:RemoveGesture(ACT)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_xenomorph_randomc", 1 ) == 0 then

		self:SetModel(Creator:GetInfo( "dbd_xenomorph_skin", 1 ))
		
		else 

		self:SetModel("models/dbd/xenomorph_skin"..math.random(1,3)..".mdl")
		
		end

		self:SetCollisionBounds(
			Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
			Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
		)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)

    if event == "DBD.Step" then
		local mode = "normal_"
		if self.Runner then mode = "quad_" end
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,"dbd/xenomorph/step_"..mode..math.random(1,9)..".mp3",filter)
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
------------------------------------------------
function ENT:FindNearestStation()
	if !self.HasTunnels then return end
	local stposes = {}
		for k,v in pairs(ents.FindByClass("dbd_turretstation")) do 
			if self:GetPos():Distance(v:GetPos()) < 3000 then
			stinfo = {Ent = v,Pos = v:GetPos() + v:GetForward()*42,Dist = self:GetPos():Distance(v:GetPos())}
			table.insert(stposes,stinfo) 
			table.SortByMember(stposes, "Dist")
			end
		end
if table.Count(stposes) != 0 then
return stposes[math.min(table.Count(stposes),math.random(1,2))].Ent
end
end
------------------------------------------------    
function ENT:OnIdle()
	if CurTime() > self.PatrolTravelCD and !IsValid(AISelStation) then
		local station = self:FindNearestStation()
		
		if IsValid(station) then
			self.PatrolTravelCD = CurTime() + math.random(self.AIPatrolMin,self.AIPatrolMax)
			self.AISelStation = station 
			self.AISelStationExpire = CurTime() + math.random(8,14)
			self:GoTo(station:GetPos(),1,function() if self:HasEnemy() || CurTime() > self.AISelStationExpire || self:IsPossessed() then return false end end)
		else
			self.PatrolTravelCD = CurTime() + math.random(self.AIPatrolMin,self.AIPatrolMax)
			self:AddPatrolPos(self:RandomPos(self.WanderDist))
			self.GiveUpPatrolCD = CurTime() + math.random(6,10)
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
		self.GiveUpPatrolCD = CurTime() + math.random(6,10)
	
		end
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
		self.MeleeCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self:DBDFPV_ForcePlayerLook(3,true,true)
		
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
			self:DoMeleeAttackSound()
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
	if CurTime() > self.BreathCD and !self.Traveling then

		local mode = "normal_"
		if self.Runner then mode = "runner_" end
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 1
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/xenomorph/breathe_in_"..mode..math.random(1,8)..".mp3" )
	self.BreathSound:PlayEx(0.75,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/xenomorph/breathe_out_"..mode..math.random(1,9)..".mp3" )
	self.BreathSound:PlayEx(0.75,100)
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
	self:FPV_PoseParams()
	self:DBDFPV_HandlePlayerFOV()

	if !self:IsAIDisabled() then
		self:TailAttackChecks()
		self:GainCharges()
	end
end
------------------------------------------------   
function ENT:DBDFPV_HandlePlayerFOV()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
		if self:CurrentViewPreset() == 2 and !self.PerformingMori then
			ply:SetFOV(self.CusFOV)
		else
			ply:SetFOV(0)
		end
	end
end
------------------------------------------------   
function ENT:FPV_PoseParams()
end
------------------------------------------------
function ENT:GainCharges()
	--PrintMessage(4,self.Charges)
	if CurTime() > self.ChargeCD and self.HasRunner then
		self.ChargeCD = CurTime() + 0.01
		self.RunnerCharges = math.min(self.MaxRunnerCharges,self.RunnerCharges + 0.5)
		local amnt = self.ChargeAmount

		if self.Traveling then amnt = self.ChargeAmount*self.TravelChargeMulti end

		self.Charges = math.min(self.MaxCharges, self.Charges + amnt)
		if !self.Runner and self.Charges == self.MaxCharges and !self:IsMeleeBusy() then self:EnterRunnerMode() end
		
	end

	if self.Runner and self.RunnerCharges == 0 and !self.TailAttacking then
		self:ExitRunnerMode() 
	end 
end
------------------------------------------------
function ENT:EnterRunnerMode()
	self.MeleeCD = CurTime() + 0.25
	self.TailAttackCD = CurTime() + 1
	self.RunnerCharges = self.MaxCharges
	self.Charges = self.MaxCharges
	self.Runner = true
	self.ClimbLedges = false
	self.RunAnimation = ACT_RUN_CROUCH
	self.WalkAnimation = ACT_RUN_CROUCH
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.RunSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
	self:StopSound("dbdxeno_chargealert")
	self:EmitSound("dbdxeno_enterpower")
end
------------------------------------------------
function ENT:ExitRunnerMode()
	self.MeleeCD = CurTime() + 0.25
	self.ChargeCD = CurTime() + 2
	self.TailAttackCD = CurTime() + 1
	self.Charges = 0
	self.Runner = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed

	if self.ShouldClimb then
		self.ClimbLedges = true
	end
	self:EmitSound("dbdxeno_exitpower")
end
------------------------------------------------
function ENT:TailAttackChecks()
	if self.TailAttacking and self.Runner and CurTime() > self.TailDamageCD then
		local attach = self:GetAttachment(1)
		local pos = attach.Pos + Vector(0,0,-5) + self:GetForward()*50

		self.TailAtkRadius = math.max(0,self.TailAtkRadius - 1.5)

		local enttbl = {
		prop_physics = true,
		prop_physics_multiplayer = true,
		func_breakable = true
		}

		debugoverlay.Sphere( pos, self.TailAtkRadius, 0.1, Color( 255,255,255 ),true )
		for k,v in pairs(ents.FindInSphere(pos,self.TailAtkRadius)) do
			if self:Disposition(v) == D_HT || enttbl[v:GetClass()] then 
			local trace = util.QuickTrace(self:GetPos() + self:GetUp()*55, self:GetAimVector()*100,self)
			if CurTime() > v:GetNWInt('DBDXeno_CD'..self:EntIndex(),0) and !trace.HitWorld then
				v:SetNWInt('DBDXeno_CD'..self:EntIndex(),CurTime() + 1)
				local Dmg = DamageInfo()
				Dmg:SetAttacker(self)
				Dmg:SetInflictor(self)
				Dmg:SetDamage(self.TailDamage)
				Dmg:SetDamageType(DMG_SLASH)

				v:TakeDamageInfo(Dmg)
				self:DoImpactSound(false)

			end
			
			end

		end
	end
end
------------------------------------------------
function ENT:DoTailAttackSound()
	if CurTime() > self.TailAttackSndCD then

		self.TailAttackSndCD = CurTime() + 1
	

		if self.TailAttackSet == 1 then
		self.TailAttackSound = CreateSound( self, "dbd/xenomorph/quad/attack_quad_"..math.random(1,2)..".mp3" )
		self.TailAttackSet = 2
		else
		self.TailAttackSound = CreateSound( self, "dbd/xenomorph/quad/attack_quad_"..math.random(3,4)..".mp3" )
		self.TailAttackSet = 1
		end

		self.TailAttackSound:PlayEx(0.75,100)
		self.TailAttackSound:SetSoundLevel(80)
	end



end
------------------------------------------------
function ENT:DoStationExitSound()

	if CurTime() > self.ExitSndCD then

		
		self.ExitSndCD = CurTime() + 1
		local mode = "biped"

		if self.Runner then mode = "quad" end

		if self.ExitSet == 1 then
		self.ExitSound = CreateSound( self, "dbd/xenomorph/"..mode.."/exit_vent_"..mode.."_"..math.random(1,2)..".mp3" )
		self.ExitSet = 2
		else
		self.ExitSound = CreateSound( self,  "dbd/xenomorph/"..mode.."/exit_vent_"..mode.."_"..math.random(3,4)..".mp3" )
		self.ExitSet = 1
		end

		self.ExitSound:PlayEx(0.75,100)
		self.ExitSound:SetSoundLevel(80)

		self:EmitSound("dbd/xenomorph/airvent/exit_gore_"..math.random(1,4)..".mp3",80,100)
		self:EmitSound("dbd/xenomorph/airvent/exit_rumble_"..math.random(1,2)..".mp3",80,100)
	end

end
------------------------------------------------
function ENT:DoMeleeAttackSound()
	if CurTime() > self.MeleeAttackSndCD then

		self.MeleeAttackSndCD = CurTime() + 1
	

		if self.MeleeAttackSet == 1 then
		self.MeleeAttackSound = CreateSound( self, "dbd/xenomorph/biped/attack_biped_"..math.random(1,3)..".mp3" )
		self.MeleeAttackSet = 2
		else
		self.MeleeAttackSound = CreateSound( self, "dbd/xenomorph/biped/attack_biped_"..math.random(4,6)..".mp3" )
		self.MeleeAttackSet = 1
		end

		self.MeleeAttackSound:PlayEx(0.75,100)
		self.MeleeAttackSound:SetSoundLevel(80)
	end



end
------------------------------------------------
function ENT:DoBurnSound()
	if CurTime() > self.BurnSndCD then

		self:Custom_StopSound(self.BreathSound)
		self:Custom_StopSound(self.BurnSound)
		self.BurnSndCD = CurTime() + 1
		self.BreathCD = CurTime() + 1.5

		if self.BurnSet == 1 then
		self.BurnSound = CreateSound( self, "dbd/xenomorph/grunt_burn_"..math.random(1,2)..".mp3" )
		self.BurnSet = 2
		end

		if self.BurnSet == 2 then
		self.BurnSound = CreateSound( self, "dbd/xenomorph/grunt_burn_"..math.random(3,4)..".mp3" )
		self.BurnSet = 3
		end

		if self.BurnSet == 3 then
		self.BurnSound = CreateSound( self, "dbd/xenomorph/grunt_burn_"..math.random(5,6)..".mp3" )
		self.BurnSet = 4
		end

		if self.BurnSet == 4 then
		self.BurnSound = CreateSound( self, "dbd/xenomorph/grunt_burn_"..math.random(7,8)..".mp3" )
		self.BurnSet = 5
		end

		if self.BurnSet == 5 then
		self.BurnSound = CreateSound( self, "dbd/xenomorph/grunt_burn_"..math.random(9,10)..".mp3" )
		self.BurnSet = 1
		end

		self.BurnSound:PlayEx(0.75,100)
		self.BurnSound:SetSoundLevel(80)
	end
end
------------------------------------------------
function ENT:DoTailAttack()
	self.TailAttackCD = CurTime() + math.min(3,7)
	self.TailAttacking = true
	self.TailDamageCD = CurTime() + 0.01
	self.DisplayCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	local value = math.random(1,50)
	self.AILookAtCD = CurTime() + math.max(0.1,value*0.01)
	self.TailAtkRadius = 65

	local csnd = CreateSound( self, "dbd/xenomorph/quad/tail_charge_"..math.random(1,5)..".mp3")
	local asnd = CreateSound( self, "dbd/xenomorph/quad/tail_attack_"..math.random(1,5)..".mp3")
	csnd:SetSoundLevel(80)
	csnd:PlayEx(1,100)

	self.BreathCD = CurTime() + 3
	self:Custom_StopSound(self.BreathSound)

	timer.Simple(0.165,function() if IsValid(self) and self.TailAttacking then self:DoTailAttackSound() asnd:SetSoundLevel(80) asnd:PlayEx(1,100) end end)

	

	timer.Create("DBDXeno_DoSpeedDecrease"..self:EntIndex(),0.05,33,function() if IsValid(self) and self.TailAttacking then
		self.RunSpeed = math.max(self.DefaultRunSpeed*0.1,self.RunSpeed - 16)
		self.WalkSpeed = math.max(self.DefaultRunSpeed*0.1,self.RunSpeed - 16)
		self.RunAnimRate = math.max(0.1,self.RunAnimRate - 0.5)
		self.WalkAnimRate = math.max(0.1,self.RunAnimRate - 0.5)

		if !self:IsPossessed() and self:HasEnemy() and CurTime() > self.AILookAtCD == false then
			self:ReactInCoroutine(function() if self:HasEnemy() then self:FaceInstant(self:GetEnemy()) end end)
		end
	end end)

	self.RunAnimation = ACT_RUN_CROUCH
	self.WalkAnimation = ACT_RUN_CROUCH
	self:AddGesture(ACT_SIGNAL1,false)
	self:PlayFPVGesture(ACT_SIGNAL1)
	timer.Simple(0.5,function() if IsValid(self) then self.TailDamageCD = CurTime() + 5 end end)
	timer.Simple(2,function() if IsValid(self) then 
	self:RemoveAllGestures() 
	self.TailAttacking = false
	self.RunAnimRate = 1
	self.WalkAnimRate = 1


	if !self:IsPossessed() and self:HasEnemy() then
	local enm = self:GetEnemy()
		if self:GetPos():Distance(enm:GetPos()) >= 200 then 
		self:CallInCoroutine(function() self:MoveBackward(50) end)
		
		end
	end

	if self.Runner then
		self.RunAnimation = ACT_RUN_CROUCH
		self.WalkAnimation = ACT_RUN_CROUCH
		self.RunSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
		self.WalkSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
	else
		self.RunAnimation = ACT_RUN
		self.WalkAnimation = ACT_RUN
		self.RunSpeed = self.DefaultRunSpeed
		self.WalkSpeed = self.DefaultRunSpeed
	end

	end end)
end
------------------------------------------------   
function ENT:DBDNetworkValues()

	if self:CurrentViewPreset() == 2 then
	self:SetNWBool('DBDNB_InFirstPerson',true)
	else
	self:SetNWBool('DBDNB_InFirstPerson',false)
	end

	if IsValid(self.SelStation) then
		self:SetNWEntity('DBDXen_SelStation',self.SelStation)
	else
		self:SetNWEntity('DBDXen_SelStation',"NIL")
	end

	if IsValid(self.TravelEnt) then
		self:SetNWEntity('DBDXeno_TravelENT',self.TravelEnt)
		self:GetPossessor():SetPos(self.TravelEnt:GetPos())
	else
		self:SetNWEntity('DBDXeno_TravelENT',"NIL")
	end

	self:SetNWBool('DBDXeno_TailAttacking',self.TailAttacking)
	self:SetNWBool('DBDXeno_Traveling',self.Traveling)
	self:SetNWBool('DBDXeno_Runner',self.Runner)
	self:SetNWInt('DBDXeno_DispCD',self.DisplayCD)

	self:SetNWInt('DBDXeno_Charges',self.Charges)
	self:SetNWInt('DBDXeno_MaxCharges',self.MaxCharges)

	-------------- Door Button Pop up ---------
	if self:IsPossessed() and !self.Traveling then
		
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
	self:PossessorPower()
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
	self:StuckDetection()
	self:MeleeFaceEnemy()
	self:AITailAttack()
	self:TravelEntChecks() 
	self:DoAIPatrolChecks()

	if self.Charges >= self.MaxCharges*0.9 and !self.Runner and CurTime() > self.AlertSndCD then
		self.AlertSndCD = CurTime() + 5
		self:EmitSound("dbdxeno_chargealert")
	end

	if self.Charges <= self.MaxCharges*0.75 and CurTime() > self.AlertSndCD then
		self.AlertSndCD = CurTime() + 3
		self:StopSound("dbdxeno_chargealert")
	end

	if self.Runner then self:StopSound("dbdxeno_chargealert") end
	
	if CurTime() > self.PatrolTravelCD and !IsValid(AISelStation) and self:HasPatrol() then
	self:ClearPatrols()
	end

	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:AITailAttack()
	if self.Runner and self:HasEnemy() and CurTime() > self.TailAttackCD and !self:IsPossessed() and !self.Traveling then
		local En = self:GetEnemy()

		if self:GetPos():Distance(En:GetPos()) <= self.AITailAttackDist and En:Visible(self) and CurTime() > self.TailAttackCD then
			
		self:DoTailAttack()

		end
	end
end
------------------------------------------------
function ENT:DoAIPatrolChecks()
	if !self:IsPossessed() then

	if !self.Traveling and IsValid(self.AISelStation) and CurTime() > self.AISelStationExpire then
		self.AISelStation = nil
		self.PatrolTravelCD = CurTime() + math.random(self.AIPatrolMin,self.AIPatrolMax)
	end

	if CurTime() > self.TravelCD and !self.Traveling and IsValid(self.AISelStation) then
		local station = self.AISelStation
			if self:GetPos():Distance(station:GetPos()) < 75 then
				self:EnterStationBot(station)
			end
	end

	---- picking random station to exit ---

	if self.Traveling and CurTime() > self.AITravelTime then
		-------- find random station, if none are spawned then abort and "Exit" at the original enter point
		local plytbl = {}

		---------- get a table of all alive and valid players ----------
		for k,v in pairs(player.GetAll()) do
			if v:Alive() and v:IsValid() then table.insert(plytbl,v) end
		end
		----------------------------------------------------------------

		local numroll = math.random(0,100)
		if table.Count(plytbl) == 0 || numroll >= 50 then ------ if numroll fails or if there are no players, then just pick any random station

			for k,v in RandomPairs(ents.FindByClass("dbd_turretstation")) do
				self:ExitStationBot(v)
			end

		else ----- pick random player if the numroll succeeds or if there is a player then pick a station near a player

			for k,v in RandomPairs(ents.FindByClass("dbd_turretstation")) do
				
				if self.PlyTries == 0 then self:ExitStationBot(v) 

				else

					if self:StationNearPlayer(v,table.Random(plytbl)) then
					self:ExitStationBot(v)
					else
						self.PlyTries = math.max(0,self.PlyTries - 1)
					end

			end
			end

		end

		if self:HasNoValidStations() then
			self:ExitStationFail(self.BackupPos)
		end

	end

	end

end
------------------------------------------------   
function ENT:StationNearPlayer(v,ply)
	if v:GetPos():Distance(ply:GetPos()) <= 1500 then return true end
end
------------------------------------------------   
function ENT:HasNoValidStations()
	local stations = {}

	for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
		if v != self.AISelStation then table.insert(stations,v) end
	end

	if table.Count(stations) == 0 then return true end
end
------------------------------------------------   
function ENT:SetStationStatus(bool)

	if bool then
	self:SetNW2Bool('DBDNB_IsNoDraw',true)
	self:SetNoDraw(true)
	self.RunSpeed = 0
	self.WalkSpeed = 0
	self.CanMelee = false
	else
	
		timer.Simple(0.1,function() if IsValid(self) then self:SetNW2Bool('DBDNB_IsNoDraw',false) self:SetNoDraw(false) end end)

		if self.Runner then
			self.RunSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
			self.WalkSpeed = self.DefaultRunSpeed*self.RunnerSpeedMulti
		else
			self.RunSpeed = self.DefaultRunSpeed
			self.WalkSpeed = self.DefaultRunSpeed
		end

	self.CanMelee = true
	end	
end
------------------------------------------------   
function ENT:PossessorPower() 

	if IsValid(self.SelStation) and CurTime() < self.StatEnterForceLookDur then
		self:ReactInCoroutine(function() if IsValid(self.SelStation) then self:FaceInstant(self.SelStation) end end)
	end


	if self:IsPossessed() then
		local ply = self:GetPossessor()
		if !self.TailAttacking and !self.Traveling and self.Runner and ply:KeyDown(IN_ATTACK2) and !self:IsMeleeBusy() then

			self:DoTailAttack()

		end

		--------- station detection non travel ---------

		if !self:IsMeleeBusy() and !self.TailAttacking and CurTime() > self.TravelCD and self.HasTunnels then
		local detectpos = self:GetPos() + self:GetForward()*55 + self:GetUp()*35

			if IsValid(self.TravelEnt) then
				local ent = self.TravelEnt
				detectpos = self.TravelEnt:GetPos() + self.TravelEnt:GetForward()*55
			end

		for k,v in pairs(ents.FindInSphere(detectpos,33)) do
			if v:GetClass() == "dbd_turretstation"	then
				self.SelStation = v
			end
		end
	end

		local selfpos = self:GetPos()

		if IsValid(self.TravelEnt) then selfpos = self.TravelEnt:GetPos() end

		if !IsValid(self.SelStation) || self.SelStation:GetPos():Distance(selfpos) >= 150 then
			self.SelStation = nil
		end

		----- Station Use -----

		if !self.Traveling and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and IsValid(self.SelStation) and CurTime() > self.TravelCD and ply:KeyDown(IN_DUCK) then

			self:EnterStationPoss(self.SelStation,ply)
		end

		if self.Traveling and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and IsValid(self.SelStation) and CurTime() > self.TravelCD and ply:KeyDown(IN_DUCK) then

			self:ExitStationPoss(self.SelStation,ply)
		end

	end
end
------------------------------------------------   
function ENT:EnterStationPoss(stat,ply)
	self:SetPos(stat:GetPos() + stat:GetForward()*44)
	self:DBDFPV_ForcePlayerLook(1.6,true,true)
	self.TravelCD = CurTime() + 1
	self.StatEnterForceLookDur = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self.StuckCharges = 0
	local vec1 = stat:GetPos()
	local vec2 = self:GetPos()
	self:SetStationStatus()
	self:EmitSound("dbd/xenomorph/airvent/exit_gore_"..math.random(1,4)..".mp3",80,100)
	self:EmitSound("dbd/xenomorph/airvent/exit_rumble_"..math.random(1,2)..".mp3",80,100)
	timer.Simple(0.1,function() if IsValid(self) then 
		self:Custom_PlaySequence("Enter_ControlStation")
	end end)

	timer.Simple(0.33,function() if IsValid(self) then 
		self:SetPos(stat:GetPos() + stat:GetForward()*44) self:SetAngles((vec1 - vec2):Angle())
	end end)

	timer.Simple(1.5,function() if IsValid(self) then 
	self.Traveling = true
	self:InitiateTravelEntity(ply)
	
	end end)
end
------------------------------------------------   
function ENT:EnterStationBot(stat)
	self:SetPos(stat:GetPos() + stat:GetForward()*44)
	self.BackupPos = stat:GetPos()
	self.TravelCD = CurTime() + 3
	self.StatEnterForceLookDur = CurTime() + 2
	self.OpenCD = CurTime() + 3
	local vec1 = stat:GetPos()
	local vec2 = self:GetPos()
	self.StuckCharges = 0
	self.PlyTries = 15
	self:SetPossessionEnabled(false)
	self:EmitSound("dbd/xenomorph/airvent/exit_gore_"..math.random(1,4)..".mp3",80,100)
	self:EmitSound("dbd/xenomorph/airvent/exit_rumble_"..math.random(1,2)..".mp3",80,100)

	timer.Simple(0.1,function() if IsValid(self) then 
		self:Custom_PlaySequence("Enter_ControlStation")
	end end)

	timer.Simple(0.25,function() if IsValid(self) then 
		self:SetPos(stat:GetPos() + stat:GetForward()*44) self:SetAngles((vec1 - vec2):Angle())
	end end)

	timer.Simple(1.5,function() if IsValid(self) then 
	self.AITravelTime = CurTime() + math.random(2,4)
	self:SetStationStatus(true)
	self.Traveling = true
	end end)
end
------------------------------------------------   
function ENT:InitiateTravelEntity(ply)
	self:SetStationStatus(true)
	self:SetCollisionGroup(1)
	self.TravelEnt = nil
	self.PossessionMovement = POSSESSION_MOVE_CUSTOM
	self:AddFlags(FL_NOTARGET)
	if IsValid(ply) and self:IsPossessed() then

	self.TravelEnt = ents.Create("prop_dynamic")
	local ent = self.TravelEnt
	ent:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	ent:SetNWBool('DBDXeno_IsThreatToTurret',true)
	ent:SetPos(self:GetPos() + self:GetUp()*50)
	ent:SetAngles(self:GetAngles())
	ent:SetSolid(0)
	ent:SetOwner(self) 
	ent:SetModelScale(0,0)
	ent:Spawn()
	end
end
------------------------------------------------
function ENT:MalfunctionNearbyTurrets()
	for k,v in pairs(ents.FindByClass("npc_drg_dbdflameturret")) do
		if self:GetPos():Distance(v:GetPos()) >= 300 then

			v:Malfunction(2.5)
			v:EmitSound("dbd/xenomorph/turret/mal_beep.mp3",80,100)
			v:EmitSound("dbd/xenomorph/turret/turret_closed_"..math.random(1,3)..".mp3",80,100)
		end
	end
end
------------------------------------------------   
function ENT:ExitStationPoss(stat,ply)
	self.TravelCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 3
	self.DisplayCD = CurTime() + 3
	self.Traveling = false
	self:MalfunctionNearbyTurrets()
	
	self:DoStationExitSound()
	self:DBDFPV_ForcePlayerLook(1.4,false,true,stat:GetAngles())

	for k,v in pairs(ents.FindByClass("prop_dynamic")) do

		if v:GetOwner() == self then v:Remove() end

	end


	if self.Runner then
		self.RunAnimation = ACT_RUN_CROUCH
		self.WalkAnimation = ACT_RUN_CROUCH
	else
		self.RunAnimation = ACT_RUN
		self.WalkAnimation = ACT_RUN
	end
	
	self:SetCollisionGroup(1)
	local vec1 = stat:GetPos()
	local vec2 = ply:GetPos()
	self:SetPos(vec1)
	timer.Simple(0.1,function() if IsValid(self) then 
	self:SetNoDraw(false)
	self:SetNW2Bool('DBDNB_IsNoDraw',false)
	if self.Runner then
		self:Custom_PlaySequence("Exit_ControlStation_Quad")
	else
		self:Custom_PlaySequence("Exit_ControlStation")
	end

	if IsValid(self.FPVBase) then
		self.FPVBase:SetPos(self:GetPos())
	end

	end end)

	self:SetPos(stat:GetPos() + stat:GetForward()*75)
	ply:SetPos(self:GetPos())
	timer.Simple(0.25,function() if IsValid(self) then ply:SetEyeAngles(stat:GetAngles()) self:SetAngles(stat:GetAngles()) end end)

	self:DisableTravelEntity(ply)
	self:SetPossessionEnabled(true)

	if self:IsPossessed() then self:GetPossessor():SetViewEntity() end
end
------------------------------------------------   
function ENT:ExitStationBot(stat)
	self:SetPos(stat:GetPos() + stat:GetForward()*75)
	self.TravelCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 3
	self.Traveling = false
	

	for k,v in pairs(ents.FindByClass("prop_dynamic")) do

		if v:GetOwner() == self then v:Remove() end
		
	end

	self:DoStationExitSound()
	self:SetCollisionGroup(1)
	local vec1 = stat:GetPos()
	self:SetPos(vec1)
	timer.Simple(0.1,function() if IsValid(self) then 
	
	if self.Runner then
		self:Custom_PlaySequence("Exit_ControlStation_Quad")
	else
		self:Custom_PlaySequence("Exit_ControlStation")
	end
	end end)

	
	timer.Simple(0.25,function() if IsValid(self) then self:SetNW2Bool('DBDNB_IsNoDraw',false) self:SetNoDraw(false) self:SetPos(stat:GetPos() + stat:GetForward()*75) end end)
	timer.Simple(0.33,function() if IsValid(self) then self:SetAngles(stat:GetAngles()) end end)

	self:SetStationStatus(false)
	self:SetCollisionGroup(9)
	self.PossessionMovement = POSSESSION_MOVE_8DIR
	self:RemoveFlags(FL_NOTARGET)
	self:SetPossessionEnabled(true)

	if self:IsPossessed() then self:GetPossessor():SetViewEntity() end
end
------------------------------------------------   
function ENT:ExitStationFail(pos)
	self.TravelCD = CurTime() + 3
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 3
	self.Traveling = false

	local vec1 = pos
	self:SetPos(vec1)
	timer.Simple(0.1,function() if IsValid(self) then 
		self:SetNoDraw(false)
		self:SetNW2Bool('DBDNB_IsNoDraw',false)
		if self.Runner then
			self:Custom_PlaySequence("Exit_ControlStation_Quad")
		else
			self:Custom_PlaySequence("Exit_ControlStation")
		end
		end end)
	
		
		timer.Simple(0.5,function() if IsValid(self) then self:SetPos(vec1) end end)


	self:SetStationStatus(false)
	self:SetCollisionGroup(9)
	self.PossessionMovement = POSSESSION_MOVE_8DIR
	self:RemoveFlags(FL_NOTARGET)
	self:SetPossessionEnabled(true)
end
------------------------------------------------   
function ENT:DisableTravelEntity(ply)
	self:SetStationStatus(false)
	self:SetCollisionGroup(9)
	self.PossessionMovement = POSSESSION_MOVE_8DIR
	self:RemoveFlags(FL_NOTARGET)
	self.TravelEnt:Remove()
	ply:SetViewEntity()
end
------------------------------------------------   
function ENT:TravelEntChecks()
	if self:IsPossessed() then
		local ply = self:GetPossessor()

		if self.Runner and !self.TailAttacking and ply:KeyDown(IN_RELOAD) then self:ExitRunnerMode() end

		if IsValid(self.TravelEnt) then
			local ent = self.TravelEnt
			ent:SetAngles(ply:EyeAngles())
			ply:SetViewEntity(ent)
			ply:SetPos(ent:GetPos())
			if ply:KeyDown(IN_FORWARD) then ent:SetPos(ent:GetPos() + ent:GetForward()*self.TravelSpeed) end
			if ply:KeyDown(IN_BACK) then ent:SetPos(ent:GetPos() + ent:GetForward()*-self.TravelSpeed) end
			if ply:KeyDown(IN_MOVERIGHT) then ent:SetPos(ent:GetPos() + ent:GetRight()*self.TravelSpeed) end
			if ply:KeyDown(IN_MOVELEFT) then ent:SetPos(ent:GetPos() + ent:GetRight()*-self.TravelSpeed) end
		end

	else
		if IsValid(self.TravelEnt) then
			self.TravelEnt:Remove()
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

      if !self.Runner and !self.Traveling and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
	end
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*75
	local pos2 = self:GetPos() + self:GetUp()*55
	local trace = self:DrG_TraceLine(self:GetAimVector()*150,{start = pos2})
	local trace2 = self:PossessorTrace({start = self:GetPos()})  
	
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()
	self:AimAt(trace2.HitPos)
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
function ENT:FootstepSurfaceCode() 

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
	self.TrapPlaceCD = CurTime() + 4
	self:DBDFPV_ForcePlayerLook(3,true,true)
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	timer.Simple(1.9,function() if IsValid(v) and IsValid(self) then 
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
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:Custom_PlaySequence("Miss",1)
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/xenomorph/wpn/wpn_attack_"..math.random(1,4)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self:DoMeleeAttackSound()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*55, self:GetAimVector()*100,self)
	
	if !self.Runner and !self.Traveling and !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/xenomorph/wpn/arm"..math.random(1,2)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.1
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
	self.EndMeleeCD = CurTime() + self.LungeTime
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	
	if self.Runner then
		self.RunAnimation = ACT_RUN_CROUCH
		self.WalkAnimation = ACT_RUN_CROUCH
		self.IdleAnimation = ACT_IDLE_STIMULATED
	else
		self.RunAnimation = ACT_RUN
		self.WalkAnimation = ACT_RUN
		self.IdleAnimation = ACT_IDLE
	end
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:DoMeleeAttackSound()
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/xenomorph/wpn/wpn_attack_"..math.random(1,4)..".mp3",80,100)
	self:DoPropDamage()
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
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
	if v:GetClass() == "npc_drg_dbdflameturret" then return true end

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
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self:DoMeleeAttackSound()
	self:ResetBloodLust()
	self:EmitSound("dbd/xenomorph/wpn/wpn_attack_"..math.random(1,4)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self:PlayFPVGesture(self.WipeGest)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound(true)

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
function ENT:DoImpactSound(wpn)
	if CurTime() > self.ImpactSoundCD then
		if wpn then
			self:EmitSound("dbd/xenomorph/wpn/wpn_impact_"..math.random(1,3)..".mp3",80,100)
		else
			self:EmitSound("dbd/xenomorph/quad/tail_impact_"..math.random(1,3)..".mp3",80,100)
		end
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
	if dmg:GetDamageType() == DMG_BURN  then
		self.ChargeCD = CurTime() + 0.65
		self.Charges = math.max(0,self.Charges - self.CDrainRate)
		self.RunnerCharges = math.max(0,self.Charges - self.CDrainRate)
		self:DoBurnSound()
	end


	if self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false then
	self.StunCD = CurTime() + 6
	self.DisplayCD = CurTime() + 3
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
	self:StopCustomSounds()
	self:StunSoundCode()
	self:DBDFPV_ForcePlayerLook(2.2,true,true)

	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/xenomorph/frustration_short_"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(0)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/xenomorph/frustration_short_"..math.random(3,4)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0 
	self.Locker = nil

	if IsValid(self.FPVBase) then
	self:CycleViewPresets()
	end
	
	local ply = self:GetPossessor()
	ply:Flashlight(false)
	ply:AllowFlashlight(false)
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
	old:AllowFlashlight(true)
	old:SetViewEntity()
	old:SetFOV(0)

	if IsValid(self.TravelEnt) then
	self.TravelEnt:Remove()
	end


	if self.Traveling then
		for k,v in RandomPairs(ents.FindByClass("dbd_turretstation")) do
			if CurTime() > self.TravelCD then
			self:ExitStationBot(v)
			end
		end

		self:DisableTravelEntity(old)
	end
end
------------------------------------------------  
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopSound("dbdxeno_chargealert")
	self:StopCustomSounds()

	if self:IsPossessed() then
		self:GetPossessor():SetViewEntity()
	end
end 
------------------------------------------------
function ENT:OnDeath() 
	self:EmitSound("dbd/xenomorph/turret/turret_destroyed_"..math.random(1,3)..".mp3",80,100)
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.TailAttackSound)
	self:Custom_StopSound(self.MeleeAttackSound)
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
------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)