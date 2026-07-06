if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Cenobite"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/pinhead_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(10, 10, 72)

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

-- FPV Model --
ENT.UseFPVBase = true

ENT.FPVBase = nil
ENT.FPVMerge = nil
ENT.FPVWep = nil
ENT.FPVObject = nil
ENT.FPVCusView = nil
ENT.FPVAction = false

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
ENT.ChainCreateCD = 0
ENT.ChainRemoveCD = 0
ENT.HasActiveChain = false
ENT.WeaponEnt = nil
ENT.WeaponModel = "models/dbd/wepmodels/pinhead_wep1.mdl"
ENT.HeadModel = nil
ENT.ChainENT = nil
ENT.BoxModel = nil
ENT.EffectCD = 0

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDCENOBITE"}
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

ENT.HuntTier = 1
ENT.ChainHunt = false
ENT.Aiming = false
ENT.Channeling = false
ENT.Teleporting = false
ENT.Closing = false
ENT.CloseTime = 0
ENT.GateWayENT = nil

ENT.PowerCDAdd = 6
ENT.AimCD = 0
ENT.PowerCD = 0
ENT.PickupCD = 0
ENT.CloseRangeCD = 0
ENT.PowerRange = 250

ENT.ChainHuntCD = 0
ENT.GracePeriod = 25
ENT.LamentAdd = 10

ENT.ChainCD = 0
ENT.ChainCDAdd = 5
ENT.SummonAmnt = 3
ENT.HuntSummonAdd = 1
ENT.MainChainDmg = 10
ENT.SmallChainDmg = 2
ENT.PassiveChainDmg = 1
ENT.PassiveChainDmgRate = 2
ENT.MaxChainCharges = 100
ENT.BoxPatrolCD = 0
ENT.DisplayCD = 0

ENT.MinAimDist = 400
ENT.MaxAimDist = 2000
ENT.CreateCD = 0
ENT.BoxSpawnCD = 0
ENT.BoxChainAmount = 3
ENT.RevealTime = 4
ENT.PullForce = 250

ENT.TeleportPos = Vector(0,0,0)
ENT.TeleportENT = nil
ENT.TeleportCD = 0
ENT.TeleportCDAdd = 5
ENT.TPDetectDist = 3000
ENT.TeleportDur = 0
ENT.TeleportAnimRate = 1 
ENT.TpChainAmnt = 3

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
ENT.BreathSoundLevel = 80
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ImpactSoundCD = 0

ENT.SpeechSound = nil
ENT.SpeechSoundGlobal = nil
ENT.Bell = nil
ENT.TPWhoosh = nil  
ENT.SpeechSet = 1
ENT.SpeechCD = 0

ENT.KillSound = nil
ENT.KillSoundCD = 0
ENT.KillSoundTbl = {}

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 6, 45),
    distance = 80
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
	if !IsValid(self:GetNWEntity('DBDNB_DoorEntity',nil)) then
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
---------------------------------------------------------------------------------------------------------------------------------------------w
function ENT:GetPossessorPos(tr)
	local gate = self:GetNWEntity('DBDCen_GatePos',nil)
	
	if IsValid(gate) then
	return gate:GetPos() + gate:GetForward()*12 + gate:GetUp()*5, self:GetPossessor():EyeAngles()
	else
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
	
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
		return Vector(12,0,35)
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
		cusv:SetPos(self:GetPos() + self:GetForward()*150)
		cusv:SetAngles(self:GetAngles())
		cusv:SetSolid(0)
		cusv:SetOwner(self) 
		cusv:SetModelScale(0,0)
		self:SetNWEntity('DBDNB_CusViewEnt',cusv)
		end

		if useview then
		ply:SetNWAngle('DBDNB_TargetView',ang)
		else
		ply:SetNWAngle('DBDNB_TargetView',ang + cusang)
		end

		timer.Simple(dur - 0.025,function()
		if IsValid(ply) then if IsValid(self) then ply:SetNWAngle('DBDNB_TargetView',self:GetAngles()) else ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetEyeAngles(Angle(ply:EyeAngles(),0,0)) end end
		end)

		timer.Simple(dur,function()
		if IsValid(ply) then ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) ply:SetNWAngle('DBDNB_TargetView',Angle(0,0,0)) end
		if IsValid(self) then self:SetNWEntity('DBDNB_CusViewEnt',nil) self:SetNW2Bool('DBDNB_ForceEyePos',true) if IsValid(self.FPVCusView) then self.FPVCusView:Remove() end end
		end)
	end
end
------------------------------------------------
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
if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNWBool('DBD_IsNextbot',true)
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1
	
	self.BoxSpawnCD = CurTime() + self.GracePeriod
	self.PickupCD = CurTime() + 1
	self.ChainHuntCD = CurTime() + self.GracePeriod
	self.PowerCD = CurTime() + self.PowerCDAdd*0.5
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self.SpeechSet = math.random(1,2)
	self:ResetBloodLust()
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	end)

	------------- Head ----------
	
	self.HeadModel = ents.Create("prop_dynamic")
	self.HeadModel:SetModel("models/dbd/heads/pinhead_head1.mdl")
	self.HeadModel:SetParent(self)
	self.HeadModel:AddEffects(EF_BONEMERGE)
	self.HeadModel:SetPos(self:GetPos())
	
	------------- Weapon ----------
	---- Creating a decoy to obtain its model and some info when creating animation props, sequences are being a bitch (including the bonemerge stuff so they can easily remove whenever he is rmeoved
	self.WeaponEnt = ents.Create("prop_dynamic")
	self.WeaponEnt:SetModel("models/dbd/wepmodels/pinhead_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	self.WeaponEnt:SetNoDraw(true)
	
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()

	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetupFPVBase()
	--- FPV Model ---
	if self.UseFPVBase == true then
	self.FPVBase = ents.Create("prop_dbdfpv")
	self:DeleteOnRemove(self.FPVBase)
	self.FPVBase:SetModel("models/dbd/fpvmdls/trapper_fpv.mdl")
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

	--- FPV Wep ---
	self.FPVWep = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVMerge)
	self:DeleteOnRemove(self.FPVMerge)
	self.FPVWep:SetParent(self.FPVBase)
	self.FPVWep:AddEffects( EF_BONEMERGE )
	self.FPVWep:SetAngles(self.FPVBase:GetAngles())
	self.FPVWep:SetPos(self.FPVBase:GetPos())
	
	
	end
end
------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

    for _, ply in ipairs(player.GetAll()) do
        if ply:IsListenServerHost() and ply:GetInfoNum( "dbd_killer_useserver", 1 ) == 1 then
            Creator = ply
        end
    end

	self.MeleeDamage = Creator:GetInfoNum( "dbd_cenobite_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_cenobite_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_cenobite_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_cenobite_speed", 1 )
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

	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetModel(self:GetModel())

	timer.Simple(0.5,function() if IsValid(self) and IsValid(self.FPVMerge) then
    for k, v in pairs(self:GetBodyGroups()) do
        self.FPVMerge:SetBodygroup(v.id, self:GetBodygroup(v.id))
    end	
	end end)
	end

	self.PowerCDAdd = Creator:GetInfoNum( "dbd_cenobite_chainstrikecd", 1 )
	self.TpChainAmnt = Creator:GetInfoNum( "dbd_cenobite_tpchainamnt", 1 )
	self.GracePeriod = Creator:GetInfoNum( "dbd_cenobite_chainhuntgraceperiod", 1 )
	self.MainChainDmg = Creator:GetInfoNum( "dbd_cenobite_mainchaindamage", 1 )
	self.SmallChainDmg = Creator:GetInfoNum( "dbd_cenobite_smallchaindamage", 1 )
	self.PassiveChainDmg = Creator:GetInfoNum( "dbd_cenobite_passivechaindamage", 1 )
	self.PassiveChainDmgRate = Creator:GetInfoNum( "dbd_cenobite_passivechaindamagerate", 1 )
	self.SummonAmnt = Creator:GetInfoNum( "dbd_cenobite_chainstrikechainamnt", 1 )
	self.BoxChainAmount = Creator:GetInfoNum( "dbd_cenobite_boxchainamnt", 1 )
	self.PullForce = Creator:GetInfoNum( "dbd_cenobite_pullforce", 1 )

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_cenobite_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_cenobite_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
-------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_cenobite_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_cenobite_body", 1 ) - 1)
	self.HeadModel:SetModel(Creator:GetInfo( "dbd_cenobite_head", 1 )) 
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_cenobite_weapon", 1 ))
	self.WeaponModel = Creator:GetInfo( "dbd_cenobite_weapon", 1 )
	else

	local headtbl = { "models/dbd/heads/pinhead_head1.mdl", "models/dbd/heads/chatter_head1.mdl" }
	self:SetBodygroup(0,math.random(0,4))
	self.HeadModel:SetModel(table.Random(headtbl))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/pinhead_wep"..math.random(1,3)..".mdl")
	self.WeaponModel = "models/dbd/wepmodels/pinhead_wep"..math.random(1,3)..".mdl"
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
	
   if event == "DBD.DoorChain" then
	self:EmitSound("dbd/cenobite/doorchain"..math.random(1,3)..".mp3",70,100)
   end
   
   if event == "DBD.ChainWipe" then
	self:EmitSound("cenobite_chainwipe"..math.random(1,3))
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
	self:EmitSound("dbd/cenobite/impact"..math.random(1,3)..".mp3",80,100)

	if IsValid(self.ChainENT) then
	self.ChainENT:StopParticles()
	self.ChainENT:Remove()
	end
	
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
		self.DisplayCD = CurTime() + 3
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
		timer.Simple(1.5,function() if IsValid(self) then self:PlayChainKickAnim() end end)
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
	if self:GetCenoVoice() == "pinhead" and self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/cenobite/breath"..math.random(1,2)..".mp3" )
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(1,100)
	end
	
	if self:GetCenoVoice() == "pinhead" and self.BreathSet == 2 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 1
	self.BreathSound = CreateSound( self, "dbd/cenobite/breath"..math.random(3,4)..".mp3" )
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(1,100)
	end
	end
end
------------------------------------------------
function ENT:GetCenoVoice() ----- for different voicelines depending on the head cosmetic
	local head = self.HeadModel
	if head:GetModel() == "models/dbd/heads/pinhead_head1.mdl" then return "pinhead" end
	if head:GetModel() == "models/dbd/heads/chatter_head1.mdl" then return "chatterer" end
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
	self:ForceRemoveChain()
	self:DoChainEffects()
	self:DBDFPV_CusViewPos()
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()  
		---------- Aim Display -------
	if ply:KeyDown(IN_ATTACK2) and self.Aiming == true then
	self:PossessorGateWayLocation()
	end
	end
end

------------------------------------------------ 
function ENT:DoChainEffects()
	if CurTime() > self.EffectCD and IsValid(self.ChainENT)  then
	self.EffectCD = CurTime() + 0.12
		if self.IsWiping == true then
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,1)
		elseif self.IsKicking == false then
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,1)
		else
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,1)
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,2)
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,3)
		ParticleEffectAttach("cenobite_chainportalmini",4,self.ChainENT,4)
		end
	end
end
------------------------------------------------   
function ENT:ForceRemoveChain()
	if CurTime() > self.ChainRemoveCD and IsValid(self.ChainENT) then
	self.ChainENT:Remove()
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	if self:CurrentViewPreset() == 2 then
	self:SetNWBool('DBDNB_InFirstPerson',true)
	else
	self:SetNWBool('DBDNB_InFirstPerson',false)
	end

	self:SetNWBool('DBDCen_Aiming',self.Aiming)
	self:SetNWBool('DBDCen_Channeling',self.Channeling)
	self:SetNWBool('DBDCen_Chainhuntstat',self.ChainHunt)
	self:SetNWBool('DBDCen_Teleporting',self.Teleporting)
	self:SetNWInt('DBDCen_ChainTier',self.HuntTier)
	self:SetNWInt('DBDCen_DispCD',self.DisplayCD)
	---------- channel waypoint --------
	if self.Aiming == true and self:IsPossessed() then
	self:SetNWVector('DBDCen_GatewayPos',self:PossessorGateWayLocation())
	self:SetNWInt('DBDCen_PowerRange',self.PowerRange)
	end
	
	
	--------- Cooldowns -----------
	if CurTime() < self.AimCD then
	local cd = math.Round(self.AimCD-CurTime(),0)
	self:SetNWInt('DBDCen_AimCD',cd)
	else
	self:SetNWInt('DBDCen_AimCD',0)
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
	
	if IsValid(door) and !self.Aiming and !self.Channeling then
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
	self:CreateGateway() 
	self:FaceGateWay()
	self:ActivateChainHunt()
	self:SpawnHuntChains()
	self:FindSolvingPlayers()
	self:FinishTeleportCeno()
	self:PickupLamentConfig()
	self:SpawnLamentBox()
	self:PossessorPower()
	self:FinishPickup()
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

	------------- Aim GateWay -------------
	if ply:KeyDown(IN_ATTACK2) and !self:UsingPower() and CurTime() > self.AimCD and CurTime() > self.PowerCD and self.IsKicking == false then
	self.PowerCD = CurTime() + 0.5
	self.PowerRange = 250
	self.Aiming = true
	self.CanMelee = false
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	timer.Simple(self:SequenceDuration("Charge_IN"),function() if IsValid(self) and self.Aiming == true then self:CancelWipe() self:RemoveAllGestures() self:AddGesture(ACT_IDLE_ANGRY,false) end end)
	self.CreateCD = CurTime() + 0.25
	
	local gatesnd = CreateSound( self, "dbd/cenobite/box/sparks"..math.random(1,3)..".mp3" )
	gatesnd:SetSoundLevel(80)
	gatesnd:PlayEx(0.25,math.random(90,110))
	gatesnd:ChangeVolume(0.25)
	end
	------------- Cancel Aim -------------
	if !ply:KeyDown(IN_ATTACK2) and self.Aiming == true and self.Channeling == false and CurTime() > self.PowerCD then
	self:CancelGateway()
	end
	
	--------- Create Gateway -----------
	if ply:KeyDown(IN_ATTACK) and self.Aiming == true and CurTime() > self.CreateCD then
	self.CreateCD = CurTime() + 0.5
	self:SetNWBool('DBD_NoChase',true)
	self.Channeling = true
	self.Aiming = false
	self:CancelWipe()
	self:RemoveAllGestures()
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.WalkAnimation = ACT_IDLE_STIMULATED
	self.RunAnimation = ACT_IDLE_STIMULATED
	self.WalkSpeed = 0
	self.RunSpeed = 0

	self.GateWayENT = ents.Create("cenobite_mainchainspawn") 
	local gate = self.GateWayENT
	gate:SetPos(self:PossessorGateWayLocation())
	gate:SetOwner(self)
	gate:SetUpPossession(ply)
	gate.ChainDmg = self.MainChainDmg
	gate.MaxCharges = self.MaxChainCharges
	gate:SetAngles(self:GetAngles())
	gate:Spawn()
	ply:SpectateEntity(gate,4)
	self:SetNWEntity('DBDCen_GatePos',gate)
	end
	
	--------- Cancel Gateway -----------
	if ply:KeyDown(IN_RELOAD) and self.Channeling == true and CurTime() > self.CreateCD then
	self:RecoverGateway()
	
	
		if IsValid(self.GateWayENT) then
		self:SetNWEntity('DBDCen_GatePos',nil)
		self.GateWayENT:Remove()
		end
	
	end
	
	--------- Pickup Box -----------
	if !self:UsingPower() and CurTime() > self.PickupCD then
	
		for k,v in pairs(ents.FindByClass("cenobite_lamentspawn")) do
	
		if !self:UsingPower() and self:GetPos():Distance(v:GetPos()) < 75 and CurTime() > self.PickupCD and CurTime() > self.MeleeCD then
		
		if  ply:KeyDown(IN_RELOAD) then
		self.MeleeCD = CurTime() + 3
		self.PickupCD = CurTime() + 6
		v:Remove()
		self:DoPickup()
		end
		end
		end 
 
	--------- Teleport to solving player -----------
	if !self:UsingPower() and CurTime() > self.TeleportCD and ply:KeyDown(IN_DUCK) then
	
		for k,v in pairs(player.GetAll()) do	
	
		if v:GetNWBool('DBDCen_Solving',false) == true and CurTime() > self.TeleportCD then
		self.TeleportCD = CurTime() + 1
		self:SpawnPassiveGateway(v,self.TpChainAmnt)
		self:TeleportToPlayerCeno(v)
	
		if v:GetActiveWeapon():GetClass() == "weapon_dbdlamentconfig" then
		v:GetActiveWeapon():DoTeleportAction()
		end
	
		end
		end
	end
		
	end
	end
end
------------------------------------------------
function ENT:UsingPower()
	if self.Aiming == true || self.Channeling == true then return true end
end
------------------------------------------------
function ENT:SpawnLamentBox() 
	if CurTime() > self.BoxSpawnCD then
	local tbl = ents.FindByClass("cenobite_lamentspawn")
	if table.Count(tbl) <= 0 then 
	self:PickLamentSpot()
	end    
	end
end
------------------------------------------------
function ENT:PickLamentSpot()
	local pos = self:DrG_RandomPos(2000,3000)
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() and self:GetPos():Distance(pos) > 1000 then
	local box = ents.Create("cenobite_lamentspawn")
	self.BoxSpawnCD = CurTime() + self.GracePeriod
	box:SetPos(nav:GetRandomPoint())
	box:SetOwner(self)
	box:Spawn()
	end 
end
------------------------------------------------   
function ENT:PickupLamentConfig()
	if CurTime() > self.PickupCD and !self:IsPossessed() and self.Aiming == false and self.Channeling == false and self.Teleporting == false then
	
	for k,v in pairs(ents.FindByClass("cenobite_lamentspawn")) do
	
	if !self:UsingPower() and self:GetPos():Distance(v:GetPos()) < 75 and CurTime() > self.PickupCD and CurTime() > self.MeleeCD then
	self.PickupCD = CurTime() + 6
	v:Remove()
	self:DoPickup()

	end
	
	end

	end
end
------------------------------------------------
function ENT:DoPickup()
	local seq = self:LookupSequence("Pickup_Box")
	self.CloseTime = CurTime() + self:SequenceDuration(seq)
	self.MeleeCD = CurTime() + 3
	self.StunCD = CurTime() + 3
	self.AimCD = CurTime() + 3
	self.PowerCD = CurTime() + 3
	self.TeleportCD = CurTime() + 3
	self.Closing = true
	self.BoxModel = ents.Create("prop_dynamic")
	self.BoxModel:SetModel("models/dbd/items/lament_box.mdl")
	self.BoxModel:SetParent(self)
	self.BoxModel:AddEffects(EF_BONEMERGE)
	self.BoxModel:SetPos(self:GetPos())
	self.BoxModel:ResetSequenceInfo()
	self.BoxModel:SetSequence(2)
	self:Custom_PlaySequence("Pickup_Box")
	self:SetNWBool('DBDCen_Opening',true)
	self:EmitSound("dbd/cenobite/box/pickupbox.mp3",75,100)
	
	for k,v in pairs(player.GetAll()) do
	
	if v:HasWeapon("weapon_dbdlamentconfig") and v:GetActiveWeapon():GetClass() == "weapon_dbdlamentconfig" then
	v:GetActiveWeapon():DoTeleportAction()
	elseif v:HasWeapon("weapon_dbdlamentconfig") then
	v:StripWeapon("weapon_dbdlamentconfig")
	end
	
	end
end
------------------------------------------------
function ENT:FinishPickup()
	if self.Closing == true and CurTime() > self.CloseTime then
	self.ChainHunt = true
	self.HuntTier = math.min(3,self.HuntTier + 1)
	self.ChainHuntCD = CurTime() + self.GracePeriod
	self.Closing = false
	timer.Simple(self.RevealTime,function() if IsValid(self) then self:SetNWBool('DBDCen_Opening',false) end end)
	
		if IsValid(self.BoxModel) then
		self.BoxModel:Remove()
		end
	
		for k,v in pairs(ents.GetAll()) do
		if self:Disposition(v) == D_HT then
		self:SpotEntity(v)
		v:DBDReveal_LamentPickup(self.RevealTime)
		self:SpawnPassiveGateway(v,math.min(4,self.BoxChainAmount))
		end
		end
	
	end
end
------------------------------------------------ 
function ENT:FindSolvingPlayers() ---- Detect when players are solving the box and teleport.
	if CurTime() > self.TeleportCD and !self:IsMeleeBusy() and self.Channeling == false and self.Aiming == false and !self:IsPossessed() then
	local pos = self:GetPos()
	for k,v in pairs(player.GetAll()) do

	if self:IsViableDistCeno(v) and self:Disposition(v) == D_HT and v:GetNWBool('DBDCen_Solving',false) == true then
	self.TeleportCD = CurTime() + 1
	self:SpawnPassiveGateway(v,self.TpChainAmnt)
	self:TeleportToPlayerCeno(v)
	
	if v:GetActiveWeapon():GetClass() == "weapon_dbdlamentconfig" then
	v:GetActiveWeapon():DoTeleportAction()
	end
	
	end
 
	end
	end
end
------------------------------------------------ 
function ENT:IsViableDistCeno(ent) 
	local pos = self:GetPos()
	if pos:Distance(ent:GetPos()) < self.TPDetectDist and pos:Distance(ent:GetPos()) > 300 then return true end
	
	if pos:Distance(ent:GetPos()) > 300 and !ent:Visible(self) then return true end
end
------------------------------------------------
function ENT:GetHuntAdd()
	if self.ChainHunt == true then
	return self.HuntSummonAdd
	else
	return 0
	end
end
------------------------------------------------
function ENT:TeleportToPlayerCeno(ply)
	local randompos = ply:DrG_RandomPos(50,100)
	local seq = self:LookupSequence("Teleport")
	local duration = self:SequenceDuration(seq)/self.TeleportAnimRate
	local tptime = duration - 2
	self.StunCD = CurTime() + duration*1.05
	self.TeleportDur = CurTime() + tptime
	self.MeleeCD = CurTime() + duration*1.1
	self.AimCD = CurTime() + duration*1.1
	self.TeleportCD = CurTime() + self.TeleportCDAdd + duration
	self.Teleporting = true
	self:Custom_PlaySequence("Teleport",self.TeleportAnimRate)
	
	----- Do Teleport Dialogue -----
	
	if self:GetCenoVoice() == "pinhead" then self:TeleportDialoguePinhead(ply) end
	
	--------- pick start pos so he has some position to teleport to incase the player leaves the game (like a pussy) ------------
	
	local nav = navmesh.GetNearestNavArea( randompos, true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then	
	self.TeleportPos = nav:GetRandomPoint()
	end
	
end 
------------------------------------------------
function ENT:TeleportDialoguePinhead(ply)
	if self.SpeechSound then self.SpeechSound:Stop() end
	if self.TPWhoosh then self.TPWhoosh:Stop() end
	
	local filter = RecipientFilter()
	filter:RemoveAllPlayers()
	filter:AddPlayer(ply)
	
	local filter2 = RecipientFilter()
	filter2:AddAllPlayers()
	filter2:RemovePlayer(ply)
	self.SpeechSound = CreateSound(self,"dbd/cenobite/dialogue/teleport_"..math.random(1,2)..".mp3",filter)
	self.SpeechSoundGlobal =  CreateSound(self,"dbd/cenobite/dialogue/teleport_"..math.random(1,2)..".mp3",filter2)
	
	self.SpeechSound:SetSoundLevel(0)
	self.SpeechSound:Play()
	self.SpeechSoundGlobal:SetSoundLevel(80)
	self.SpeechSoundGlobal:Play()
end
------------------------------------------------
function ENT:TeleportDialogueChatterer(ply)
	if self.SpeechSound then self.SpeechSound:Stop() end
	self.SpeechSound = CreateSound(self,"dbd/cenobite/chatterer/teleport.mp3")
	self.SpeechSound:SetSoundLevel(100)
	self.SpeechSound:Play()
end
------------------------------------------------
function ENT:FinishTeleportCeno()
	if self.Teleporting == true and CurTime() > self.TeleportDur then

	
	self.Teleporting = false
		if IsValid(self.TeleportENT) then
		
		local ply = self.TeleportENT
		local randompos = ply:DrG_RandomPos(100,200)

		
		self:SpotEntity(ply)
		self:UpdateKnownPosition(ply)
			------ pick random point near player ------------------
			local nav = navmesh.GetNearestNavArea( randompos, true,99999999,false,false,TEAM_ANY)
			if nav:IsValid() then	
			self:SetPos(nav:GetRandomPoint())
			end	
		else
		
		self:SetPos(self.TeleportPos)
		if self.Bell then self.Bell:Stop() end
		self.Bell = CreateSound(self,"dbd/cenobite/box/teleportbell.mp3")	
		self.Bell:SetSoundLevel(0)
		self.Bell:PlayEx(0.8,100)	
		
		if self:GetCenoVoice() == "chatterer" then self:TeleportDialogueChatterer() end
	end
	end
end
------------------------------------------------ 
function ENT:ActivateChainHunt() --- after grace period cooldown ends, activate chain hunt or make it gain a tier (to a maximum of 3)
	if CurTime() > self.ChainHuntCD then
	self.ChainHuntCD = CurTime() + self.GracePeriod
	if self.ChainHunt == false then
	self.HuntTier = 1
	self.ChainHunt = true
	else 
	self.HuntTier = math.min(3,self.HuntTier + 1)
	end
	end
end
------------------------------------------------ 
function ENT:SpawnHuntChains() ---- spawn chains while hunt is active
	if self.ChainHunt == true and CurTime() > self.ChainCD then
	self.ChainCD = CurTime() + self:GetChainSpawnAmount()
	self:PickChainTarget()
end
end
------------------------------------------------
function ENT:PickChainTarget()
for k,v in RandomPairs(ents.GetAll()) do
		if self:IsViable(v) and self:Disposition(v) == D_HT then
		self:SetNWEntity('ChainHuntTarget',v)
		end
	end
	
		local ent = self:GetNWEntity('ChainHuntTarget',nil)
		if IsValid(ent) then
		self:SpawnPassiveGateway(ent,1)
		end
end
------------------------------------------------
function ENT:GetChainSpawnAmount()
	if self.HuntTier == 1 then return 8 end
	if self.HuntTier == 2 then return 6 end
	if self.HuntTier == 3 then return 4 end
end
------------------------------------------------
function ENT:SpawnPassiveGateway(ent,count)
	local amount = ents.FindByClass("cenobite_passivechainspawn")
	if table.Count(amount) <= 30 then ------ make sure things dont get too crazy
	for count = 1, count, 1 do
	local pos = ent:DrG_RandomPos(25,33)
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
	local gate = ents.Create("cenobite_passivechainspawn") 
	gate:SetPos(nav:GetClosestPointOnArea(pos))
	gate:SetNWEntity('ChainTarget',ent)
	gate:SetOwner(self)
	gate.Cen = self
	gate.ChainDmg = self.MainChainDmg
	gate.PDamageCDAdd = self.PassiveChainDmgRate
	gate.PassiveDamage = self.PassiveChainDmg
	gate.ChainDamage = self.SmallChainDmg
	gate.MaxCharges = self.MaxChainCharges
	gate:Spawn()
	end
	end
end
------------------------------------------------ 
function ENT:ResetChainHunt()
	self.ChainHuntCD = CurTime() + self.GracePeriod + self.LamentAdd
	self.ChainHunt = false
	self.HuntTier = 1
end
------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end
------------------------------------------------ 
function ENT:FaceGateWay()
	if IsValid(self.GateWayENT) then
	local gate = self.GateWayENT 
	self:FaceInstant(gate)
	end
end
------------------------------------------------   
function ENT:PossessorGateWayLocation()
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	if ply:KeyDown(IN_SPEED) then
	self.PowerRange = math.min(3000,self.PowerRange + 10)
	end
	
	if ply:KeyDown(IN_DUCK) then
	self.PowerRange = math.max(250,self.PowerRange - 10)
	end
	

	local reduce = self.PowerRange*0.5

	local pos = self:GetPos() + self:GetAimVector()*self.PowerRange + self:GetForward()*-reduce
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
	local final = nav:GetClosestPointOnArea(pos)
	debugoverlay.Sphere( final, 5, 0.1,Color( 255, 255, 255 ),true)
	return final
	end
end
------------------------------------------------ 
function ENT:IsViableDistAIAim(ent) 
	local pos = self:GetPos()
	if pos:Distance(ent:GetPos()) > self.MinAimDist and pos:Distance(ent:GetPos()) < self.MaxAimDist then return true end
	
	if pos:Distance(ent:GetPos()) > 25 and !ent:Visible(self) then return true end
	
	if CurTime() > self.CloseRangeCD and pos:Distance(ent:GetPos()) < self.MaxAimDist then return true end
end
------------------------------------------------   
function ENT:PrepareAim() 
	if !self:IsPossessed() and !self:IsMeleeBusy() and self.HasPower == true and self.Aiming == false and self.Teleporting == false and self.Channeling == false and self:HasEnemy() and CurTime() > self.PowerCD then
	
	local Enemy = self:GetEnemy()
	if self:IsViableDistAIAim(Enemy) then
	self:AimGateway()
	
	end end

end
------------------------------------------------   
function ENT:AimGateway()
	self:SetNWBool('DBD_NoChase',true)
	self.AimCharges = 100
	self.PowerCD = CurTime() + 1
	self.PickupCD = CurTime() + 1
	self.Aiming = true
	self.CanMelee = false
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	timer.Simple(self:SequenceDuration("Charge_IN"),function() if IsValid(self) and self.Aiming == true then self:CancelWipe() self:RemoveAllGestures() self:AddGesture(ACT_IDLE_ANGRY,false) end end)
	self.CreateCD = CurTime() + 1
	
	local gatesnd = CreateSound( self, "dbd/cenobite/box/sparks"..math.random(1,3)..".mp3" )
	gatesnd:SetSoundLevel(80)
	gatesnd:PlayEx(0.25,math.random(90,110))
	gatesnd:ChangeVolume(0.25)
end
------------------------------------------------
function ENT:CreateGateway()
	if !self:IsPossessed() and self.Aiming == true and CurTime() > self.CreateCD and self:HasEnemy() then
	self.CreateCD = CurTime() + 1
	self:SetNWBool('DBD_NoChase',true)
	self.Channeling = true
	self.Aiming = false
	self:CancelWipe()
	self:RemoveAllGestures()
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.WalkAnimation = ACT_IDLE_STIMULATED
	self.RunAnimation = ACT_IDLE_STIMULATED
	self.WalkSpeed = 0
	self.RunSpeed = 0

	local Enemy = self:GetEnemy() 
	local pos = Enemy:DrG_RandomPos(125,150)
	local nav = navmesh.GetNearestNavArea( pos, true,99999999,false,false,TEAM_ANY)
	
	self.GateWayENT = ents.Create("cenobite_mainchainspawn") 
	local gate = self.GateWayENT
	gate:SetPos(nav:GetClosestPointOnArea(pos))
	gate:SetNWEntity('ChainTarget',self:GetEnemy())
	gate:SetOwner(self)
	gate.ChainDmg = self.MainChainDmg
	gate.MaxCharges = self.MaxChainCharges
	gate:Spawn()
	end
end
------------------------------------------------
function ENT:CancelGateway()
	self:SetNWBool('DBD_NoChase',false)
	self.DisplayCD = CurTime() + 1
	self.OpenCD = CurTime() + 1
	self.AimCD = CurTime() + self.ChainCDAdd*0.33
	self.PowerCD = CurTime() + self.ChainCDAdd*0.33
	self.CreateCD = CurTime() + 1.25
	self.MeleeCD = CurTime() + 1.25
	self.TeleportCD = CurTime() + 2
	self.Channeling = false
	self.Aiming = false
	self.CanMelee = true
	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK2,true)
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self:ResetBloodLust()
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunSpeed = self.DefaultRunSpeed
end
------------------------------------------------
function ENT:RecoverGateway()
	self:SetNWBool('DBD_NoChase',false)
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self.AimCD = CurTime() + self.ChainCDAdd
	self.CreateCD = CurTime() + self.ChainCDAdd
	self.MeleeCD = CurTime() + 0.5
	self.TeleportCD = CurTime() + 3
	self.CloseRangeCD = CurTime() + math.random(self.ChainCDAdd*22.5,self.ChainCDAdd*22)
	self.PowerCD = CurTime() + self.ChainCDAdd
	self.Channeling = false
	self.Aiming = false
	self.CanMelee = true

	self:CancelWipe()
	self:RemoveAllGestures()
	self:AddGesture(ACT_SIGNAL2,true)
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self:ResetBloodLust()
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunSpeed = self.DefaultRunSpeed
	
	if self:GetCenoVoice() == "pinhead" then self:EmitSound("cenobite_repossess"..math.random(1,6)) end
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
---------------------------------------------------------------------------------------------------------------------------------------------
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
	if !self.Aiming and !self.Channeling and CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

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
	self.CloakCD = CurTime() + 3
	v:Fire("Use") 
	self:PlayChainKickAnim()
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
	self:EmitSound("cenobite_attack"..math.random(1,3))
	self.MeleeCD = CurTime() + 2.5
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 3
	self.PowerCD = CurTime() + 2
	self:DoPropDamage()
	self.MissedAttack = true
	timer.Simple(2,function() if IsValid(self) then self.MissedAttack = false end end)
	self:PlayChainMissAnim()
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.CanMelee == true and !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() and self.CanMelee == true then 
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25 + self:GetForward()*-5, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true

	self:EmitSound("cenobite_arm"..math.random(1,5))
	
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.PowerCD = CurTime() + self.LungeTime + 0.5
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	
	--------- delete old chain
	
	if IsValid(self.ChainENT) then
	self.ChainENT:Remove()
	end
	self:DoChainArm()
	
end
------------------------------------------------   
function ENT:DoChainArm()
	local wep = self.WeaponEnt
	self.ChainRemoveCD = CurTime() + self.LungeTime
	self.EffectCD = CurTime() + 0.15
	------------------ Create Model --------------
		self.ChainENT = ents.Create("prop_dynamic")
		self.ChainENT:SetModel(self.WeaponModel)
		self.ChainENT:SetParent(self)
		self.ChainENT:AddEffects(EF_BONEMERGE)
		self.ChainENT:SetPos(self:GetPos())
	self.ChainENT:ResetSequenceInfo()
	self.ChainENT:SetSequence(1)
end
------------------------------------------------   
function ENT:PlayChainMissAnim() 
	if CurTime() > self.ChainCreateCD then
	--------- delete old chain
	
	if IsValid(self.ChainENT) then
	self.ChainENT:StopParticles()
	self.ChainENT:Remove()
	end
	
	
	
	self.ChainRemoveCD = CurTime() + 1.65
	self.ChainCreateCD = CurTime() + 0.5
	self.MeleeCD = CurTime() + 1.5
	self.EffectCD = CurTime() + 0.15
	------------------ Create Model --------------
		self.ChainENT = ents.Create("prop_dynamic")
		self.ChainENT:SetModel(self.WeaponModel)
		self.ChainENT:SetParent(self)
		self.ChainENT:AddEffects(EF_BONEMERGE)
		self.ChainENT:SetPos(self:GetPos())
		self.ChainENT:ResetSequenceInfo()
		self.ChainENT:SetSequence(3)
	end
end
------------------------------------------------   
function ENT:PlayChainWipeAnim()
	self.EffectCD = CurTime() + 1
	if CurTime() > self.ChainCreateCD then
	--------- delete old chain
	if IsValid(self.ChainENT) then
	self.ChainENT:StopParticles()
	self.ChainENT:Remove()
	end
	self.ChainRemoveCD = CurTime() + self.WeaponEnt:SequenceDuration(2) - 0.25
	self.ChainCreateCD = CurTime() + 0.5
	self.EffectCD = CurTime() + 0.15
	------------------ Create Model --------------
		self.ChainENT = ents.Create("prop_dynamic")
		self.ChainENT:SetModel(self.WeaponModel)
		self.ChainENT:SetParent(self)
		self.ChainENT:AddEffects(EF_BONEMERGE)
		self.ChainENT:SetPos(self:GetPos())
		self.ChainENT:ResetSequenceInfo()
		self.ChainENT:SetSequence(2)
	end
end
------------------------------------------------   
function ENT:PlayChainKickAnim() 
	if CurTime() > self.ChainCreateCD then
	--------- delete old chain
	
	if IsValid(self.ChainENT) then
	self.ChainENT:StopParticles()
	self.ChainENT:Remove()
	end
	
	self.ChainRemoveCD = CurTime() + 2
	self.ChainCreateCD = CurTime() + 0.5
	self.MeleeCD = CurTime() + 1.5
	self.EffectCD = CurTime() + 0.15
	------------------ Create Model --------------
		self.ChainENT = ents.Create("prop_dynamic")
		self.ChainENT:SetModel("models/dbd/wepmodels/pinhead_chainint.mdl")
		self.ChainENT:SetParent(self)
		self.ChainENT:AddEffects(EF_BONEMERGE)
		self.ChainENT:SetPos(self:GetPos())
		self.ChainENT:ResetSequenceInfo()
		self.ChainENT:SetSequence(1)
	end
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.TeleportCD = CurTime() + 5
	self.IsMeleeAttacking = false
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self.MeleeCD = CurTime() + 1
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self.PowerCD = CurTime() + 2
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + self:SequenceDuration("Miss")
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	
	self:EmitSound("cenobite_attack"..math.random(1,3))
	
	self:DoPropDamage()
	self:PlayChainMissAnim()

	self.MissedAttack = true
	timer.Simple(2,function() if IsValid(self) then self.MissedAttack = false end end)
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
	self.MeleeCD = CurTime() + cds
	self.PowerCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EndMeleeAttack()
	self:DoImpactSound()

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	
	if v:IsPlayer() then
		if v:Health() > dmg:GetDamage() || !v:HasWeapon("weapon_dbdlamentconfig") then
		self:DoMeleeDamageAnim(cds)
		else
		self:DoMeleeDamageAnim(cds)
		self:CancelWipe()
		self:RemoveAllGestures()
		self:DoPickup()
		
			if IsValid(self.ChainENT) then
			self.ChainENT:StopParticles()
			self.ChainENT:Remove()
			end  
		
		end
	end	
	
	v:TakeDamageInfo(dmg)

	if v:Health() <= 0 then
		timer.Simple(0.75,function() if IsValid(self) then self:DoKillSound() end end)
		end	
	
	if v:IsNPC() || v:IsNextBot() then
	self:DoMeleeDamageAnim(cds)
	end
end
------------------------------------------------
function ENT:DoMeleeDamageAnim(cds)
	self.IsWiping = true
	
	if self.WipeGest == ACT_MELEE_ATTACK2 then
	self:PlayChainWipeAnim(self.WeaponEnt)
	self:AddGesture(ACT_MELEE_ATTACK2,false)
	else
	self:PlayChainMissAnim(self.WeaponEnt)
	self:AddGesture(ACT_RELOAD_LOW,false)
	end
	
	self.EffectCD = CurTime() + 0.5
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	
	timer.Simple(cds,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:CancelWipe()
	self:RemoveAllGestures()
	self.IsWiping = false
	end end)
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
	self.KillSound:SetSoundLevel(80) 
	self.KillSound:PlayEx(0.8,100)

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
--------------------------------------------------------------------
function ENT:CreateKillSoundTbl()
	self.KillSoundTbl = {}
	for count = 1, 6, 1 do
	table.insert(self.KillSoundTbl, "dbd/cenobite/dialogue/kill_"..count..".mp3")
	end
	self:FYShuffle(self.KillSoundTbl)
	
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("cenobite_chainimp"..math.random(1,4))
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

	if self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false and self.Channeling == false then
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
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()
	if self.Aiming == true then
	self:CancelGateway()
	end
	
	end
end
------------------------------------------------ 
function ENT:StunSoundCode()

	if self:GetCenoVoice() == "pinhead" then

		if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
		self.StunSoundCD = CurTime() + 1
		self.StunSet = 2
		self.StunSound = CreateSound( self, "dbd/cenobite/stun"..math.random(1,2)..".mp3" )
		self.StunSound:SetSoundLevel(85)
		self.StunSound:PlayEx(0.5,100)
		end
		if self.StunSet == 2 and CurTime() > self.StunSoundCD then
		self.StunSoundCD = CurTime() + 1
		self.StunSet = 1
		self.StunSound = CreateSound( self, "dbd/cenobite/stun"..math.random(3,5)..".mp3" )
		self.StunSound:SetSoundLevel(85)
		self.StunSound:PlayEx(0.5,100)
		end
	
	else
	
	self:EmitSound("dbd/cenobite/chatterer/stun"..math.random(1,4)..".mp3",75,100)
	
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
	
	if IsValid(self.GateWayENT) then
	self.GateWayENT:Remove()
	end
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()

	
	if IsValid(self.GateWayENT) then
	self.GateWayENT:Remove()
	end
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

-------------- add head to ragdoll ----------
  function ENT:OnKilled(dmg)
    if self:IsDead() then return end
    local hitgroup = self._DrGBaseHitGroupToHandle and self:LastHitGroup() or HITGROUP_GENERIC
    self._DrGBaseHitGroupToHandle = false
    self:SetHealth(0)
    self:SetNW2Bool("DrGBaseDying", true)
    self:DrG_DeathNotice(dmg:GetAttacker(), dmg:GetInflictor())
    if #self.OnDeathSounds > 0 then
      self:EmitSound(self.OnDeathSounds[math.random(#self.OnDeathSounds)])
    end
    if dmg:IsDamageType(DMG_DISSOLVE) then self:DrG_Dissolve() end
    if isfunction(self.OnDeath) then
      local data = util.DrG_SaveDmg(dmg)
      self.BehaveThread = coroutine.create(function()
        self:SetNW2Bool("DrGBaseDying", false)
        self:SetNW2Bool("DrGBaseDead", true)
        if RemoveDead:GetBool() and GetConVar("drgbase_remove_ragdolls"):GetFloat() >= 0 then
          self:Timer(GetConVar("drgbase_remove_ragdolls"):GetFloat(), self.Remove)
        end
        local now = CurTime()
        dmg = self:OnDeath(util.DrG_LoadDmg(data), hitgroup)
        if dmg == nil then
          dmg = util.DrG_LoadDmg(data)
          if CurTime() > now then
            dmg:SetDamageForce(Vector(0, 0, 1))
          end
        end
       local ragdoll = self:BecomeRagdoll(dmg)
	local head = ents.Create("prop_dynamic")
	head:SetModel(self.HeadModel:GetModel())
	head:SetParent(ragdoll)
	head:AddEffects(EF_BONEMERGE)
	head:SetPos(ragdoll:GetPos())
      end)
    else
      self:SetNW2Bool("DrGBaseDying", false)
      self:SetNW2Bool("DrGBaseDead", true)
      local ragdoll = self:BecomeRagdoll(dmg)
	local head = ents.Create("prop_dynamic")
	head:SetModel(self.HeadModel:GetModel())
	head:SetParent(ragdoll)
	head:AddEffects(EF_BONEMERGE)
	head:SetPos(ragdoll:GetPos())
    end
  end

end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)
