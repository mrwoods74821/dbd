if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Hillbilly"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/hillbilly_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDHILLBILLY"}
ENT.CollisionBounds = Vector(7, 7, 72)

-- FPV Model --
ENT.UseFPVBase = true

ENT.FPVBase = nil
ENT.FPVMerge = nil
ENT.FPVWep = nil
ENT.FPVObject = nil
ENT.FPVCusView = nil
ENT.FPVAction = false

ENT.CusFOV = 75
ENT.OGFOV = 75

-- Locomotion --
ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 64
ENT.StepHeight = 25
ENT.MaxYawRate = 900
ENT.DefaultYawRate = 900
ENT.InitialSprintYawRate = 300
ENT.SprintYawRate = 100
ENT.InitialTurnTime = 0.7

-- Animations --
ENT.SprintAnimRate = 1.5

-- Power --
ENT.CSDamage = 100

ENT.LastSprintPos = nil
ENT.SprintStillTime = 0

ENT.SprintCancelCD = 0
ENT.CancelChainsawMissActive = false

ENT.Sprinting = false
ENT.Revving = false
ENT.LimitMovement = false
ENT.Collided = false
ENT.PatrolSprint = true
ENT.DisableCollidedStatusCD = 0

ENT.PatrolSprintCD = 0
ENT.CloseRangeCD = 0

ENT.SprintMulti = 2.5
ENT.RevSpeedMulti = 1
ENT.StartRevDist = 2500
ENT.RevToMeleeDist = 150
ENT.AIRevCDAdd = 2
ENT.AiRevCD = 0
ENT.PowerCD = 0
ENT.ChainsawCD = 0
ENT.RevTimeAdd = 3
ENT.RevTime = 0
ENT.RevFraction = 0
ENT.RevDrainMultiplier = 0.4
ENT.MoveLimitCD = 0
ENT.ChainsawDamageCD = 0
ENT.MoveCancelCD = 0
ENT.DetectCollisionCD = 0
ENT.MoveBackCD = 0
ENT.ChainsawDamageDist = 50
ENT.ChainsawDamage = 100
ENT.ChainsawRevCharges = 0

ENT.Temperature = 0
ENT.OverHeated = false
ENT.InitTempAdd = 0
ENT.IncreaseTempAmount = 2
ENT.TempDecreaseCD = 0
ENT.TempIncreaseCD = 0
ENT.TemperatureRevAdd = 0
ENT.ChainsawSoundCD = 0
ENT.TemperatureResetCD = 0

ENT.ChainsawSoundSet = 1
ENT.ChainsawSound = nil
ENT.ChainsawLayerSound = nil
ENT.ChainsawLayerSounds = nil
ENT.ChainsawLayerIndex = 0
ENT.ChainsawRevSound = nil

ENT.CSCooldownAmount = 5

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

-- Sounds --
ENT.StepSound = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.ScreamSound = nil
ENT.ScreamSoundSet = 1

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSound = nil

ENT.ImpactSoundCD = 0

ENT.StepSoundLevel = 70
ENT.StepVolume = 1

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionPrompt = true
ENT.PossessionCrosshair = false
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 15, 40),
    distance = 75
  },
  {
    offset = Vector(12, 0, 0),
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
		if IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return Vector(-3,-5,-6) end

		if !IsValid(IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil))) then
		return Vector(11,0,33)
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
function ENT:SetupFPVBase()
	--- FPV Model ---
	if self.UseFPVBase == true then
	self.FPVBase = ents.Create("prop_dbdfpv")
	self:DeleteOnRemove(self.FPVBase)
	self.FPVBase:SetModel("models/dbd/fpvmdls/hillbilly_fpv.mdl")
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
	self.FPVBase:DeleteOnRemove(self.FPVWep)
	self:DeleteOnRemove(self.FPVWep)
	self.FPVWep:SetParent(self.FPVBase)
	self.FPVWep:AddEffects( EF_BONEMERGE )
	self.FPVWep:SetAngles(self.FPVBase:GetAngles())
	self.FPVWep:SetPos(self.FPVBase:GetPos())
	self.FPVWep:SetModel("models/dbd/wepmodels/hillbilly_wep1.mdl")

	--- FPV Object ---
	self.FPVObject = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVObject)
	self:DeleteOnRemove(self.FPVObject)
	self.FPVObject:SetParent(self.FPVBase)
	self.FPVObject:AddEffects( EF_BONEMERGE )
	self.FPVObject:SetAngles(self.FPVBase:GetAngles())
	self.FPVObject:SetPos(self.FPVBase:GetPos())

	self.FPVObject:SetModel("models/dbd/wepmodels/hillbilly_chainsaw1.mdl")
	
	
	
	end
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


------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self:SetupFPVBase()

	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.PatrolSprintCD = CurTime() + math.random(3,5)
	self.CloseRangeCD = CurTime() + math.random(4,8)
	self.ChainsawCD = 0

	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)

	self.WeaponEnt = ents.Create("prop_physics")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/hillbilly_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	
	
	self.ChainsawEnt = ents.Create("prop_dynamic")
	self.ChainsawEnt:SetModel("models/dbd/wepmodels/hillbilly_chainsaw1.mdl")
	self.ChainsawEnt:SetParent(self)
	self.ChainsawEnt:AddEffects(EF_BONEMERGE)
	self.ChainsawEnt:SetPos(self:GetPos())

		
	timer.Simple(0.01,function() if IsValid(self) then self:SetCustomStats()

	end end)
	self.ChainsawEnt:ResetSequence(1)
	self.ChainsawEnt:SetSequence(1)

	self.ChainsawSound = nil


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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_hillbilly_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.RunSpeed = Creator:GetInfoNum( "dbd_hillbilly_speed", 322 )
	self.WalkSpeed = self.RunSpeed
	self.DefaultRunSpeed = self.RunSpeed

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

	self.CusFOV = Creator:GetInfoNum( "dbd_killer_fov", 1 )
	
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
	
	self.CSDamage = Creator:GetInfoNum( "dbd_hillbilly_csdamage", 1 )
	
	self.AIRevCDAdd = Creator:GetInfoNum( "dbd_hillbilly_botrevcd", 1 )
	self.RevTimeAdd = Creator:GetInfoNum( "dbd_hillbilly_revtime", 1 )
	self.StartRevDist = Creator:GetInfoNum( "dbd_hillbilly_revdist", 1 )*0.8
	self.SprintMulti = Creator:GetInfoNum( "dbd_hillbilly_sprintmulti", 1 )
	self.RevSpeedMulti = Creator:GetInfoNum( "dbd_hillbilly_revmulti", 1 )
	self.IncreaseTempAmount = Creator:GetInfoNum( "dbd_hillbilly_tempincrease", 1 )
	self.CSCooldownAmount = Creator:GetInfoNum( "dbd_hillbilly_tempdecrease", 1 )
	self.SprintYawRate = Creator:GetInfoNum( "dbd_hillbilly_sprintyawrate", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_hillbilly_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_hillbilly_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end	

	if Creator:GetInfoNum( "dbd_hillbilly_sprintpatrol", 1 ) == 0 then self.PatrolSprint = false else self.PatrolSprint = true end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_hillbilly_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_hillbilly_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_hillbilly_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_hillbilly_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,6))
	self:SetBodygroup(1,math.random(0,4))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/hillbilly_wep"..math.random(1,12)..".mdl")
	end

	if IsValid(self.FPVWep) and IsValid(self.WeaponEnt) then
		self.FPVWep:SetModel(self.WeaponEnt:GetModel())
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

    if event == "DBDMori.StartChainsaw" then
		self:EmitSound("dbd/hillbilly/chainsaw"..math.random(1,4)..".mp3",80,100)
		timer.Create("DBDHillbilly_DoChainsaw_"..self:EntIndex(),.8,2,function() if IsValid(self) and self.PerformingMori then self:EmitSound("dbd/hillbilly/chainsawend"..math.random(1,4)..".mp3",80,100) end end)
    end

    if event == "DBDMori.StartBloodEffects" then
		self:EmitSound("dbd/wraith/gore_"..math.random(1,4)..".mp3",80,100)
		self:DoMoriBloodSpurtSurv()
		timer.Create("DBDHillbilly_DoBlood_"..self:EntIndex(),.15,12,function() if IsValid(self) and self.PerformingMori then self:DoMoriBloodSpurtSurv() end end)
		timer.Create("DBDHillbilly_DoBloodSnd_"..self:EntIndex(),.2,8,function() if IsValid(self) and self.PerformingMori then self:EmitSound("dbd/wraith/gore_"..math.random(1,4)..".mp3",80,100) end end)
    end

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

	if !self.SearchingLocker and CurTime() > self.MoriSearchCD and CurTime() < self.RandomPlayerCD then
		
		for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do
			if self:IsViableMori(v) and v:Visible(self) then
				self:RemovePatrol(self:GetPatrol())
				self:AddPatrolPos(v:GetPos())
				self.AiRevCD = CurTime() + math.Round(self.AiRevCD-CurTime(),0) + math.random(2,4)
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriBloodSpurtSurv()
	local attachname = self:LookupAttachment("MoriEffect")
	local att = self:GetAttachment(attachname)
	local effectdata = EffectData()
	effectdata:SetOrigin( att.Pos )
	effectdata:SetFlags(3)
	effectdata:SetScale(12)
	util.Effect( "BloodImpact", effectdata )
end
------------------------------------------------   
function ENT:PerformMori(moritarget)
	---------- variables -----------------
	local moriname = "MoriK03"
	local kseq = self:LookupSequence("Mori")
	local kdur = self:SequenceDuration(kseq) or 1
	local attn = self:LookupAttachment("Mori")
	local attach = self:GetAttachment(attn)
	local seq = moritarget:LookupSequence(moriname)
	local pos = self:GetPos() + self:GetForward()*-16
	local ang = self:GetAngles()
	self.PerformingMori = true
	self:SetNWBool('DBD_Undetectable',true)
	self:SetNWBool('DBD_NoChase',true)	
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_NoStain',true)
	self:SetGodMode(true)
	self:CreatePCam()
	self:SetNWEntity('DBDKiller_ViewCam',self.PCam)
	moritarget:SetNWEntity('DBDKiller_ViewCam',self.PCam)
	self:MoriCDS(kdur + 1)
				moritarget:DisableAI()
				self:Custom_PlaySequence("Mori")
				moritarget:SetNoDraw(true)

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
				base:SetSequence(base:LookupSequence(moriname))
				base:SetOwner(self)
				base:SetNWEntity('DBDMori_Owner',self)
				---------------------------------------------
				timer.Simple(kdur - .5,function()
					if IsValid(base) then base:Remove() end
				end)

				timer.Simple(kdur - 1,function()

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

				timer.Simple(kdur,function() if IsValid(self) and IsValid(self.PCam) then 
				self:SetNWEntity('DBDKiller_ViewCam',nil)
				if IsValid(moritarget) then moritarget:SetNWEntity('DBDKiller_ViewCam',nil) end 
				if IsValid(self.PCam) then self.PCam:Remove() end	
				end end)

		timer.Create("DBDKiller_MoriAnimChecks"..self:EntIndex(),0.1,10*kdur,function() if IsValid(self) and IsValid(moritarget) then
		
			if IsValid(moritarget) then
			moritarget:SetPos(pos)
			moritarget:SetAngles(ang)
			end

			if IsValid(moritarget) and moritarget:GetSequence() != seq then
			moritarget:DoMori(moriname)
			end

		end end)

end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.AiRevCD = CurTime() + num
	self.ChainsawCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
end
------------------------------------------------
function ENT:Custom_LockerOpen()
		self.ChainsawEnt:SetNoDraw(true)
		self:DBDFPV_ForcePlayerLook(3,true,true)

		timer.Simple(3,function() if IsValid(self) then
		self.ChainsawEnt:SetNoDraw(false)
		end end)
end
------------------------------------------------
function ENT:PowerCooldown()
	return self.ChainsawCD
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/hillbilly/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:SetSoundLevel(70)
	self.BreathSound:PlayEx(1,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/hillbilly/breath"..math.random(4,6)..".mp3" )
	self.BreathSound:SetSoundLevel(70)	
	self.BreathSound:PlayEx(1,100)
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = 1
	
	end
	end
end
------------------------------------------------   
function ENT:DBD_PersonalNV()

	if self:CurrentViewPreset() == 2 then
	self:SetNWBool('DBDNB_InFirstPerson',true)
	else
	self:SetNWBool('DBDNB_InFirstPerson',false)
	end

	self:SetNW2Bool('DBDNB_PerformingMori',self.PerformingMori) 

	--------------- chainsaw bar value ------------------------
	local revFraction = self.RevFraction or 0
	if self.Revving then
		local revRemaining = math.max(0, self.RevTime - CurTime())
		revFraction = (self.RevTimeAdd > 0) and math.Clamp(1 - revRemaining / self.RevTimeAdd, 0, 1) or 0
		self.RevFraction = revFraction
	elseif not self.Sprinting then
		self.RevFraction = math.Approach(self.RevFraction or 0, 0, FrameTime() * self.RevDrainMultiplier / math.max(self.RevTimeAdd, 0.001))
		revFraction = self.RevFraction
	end

	self:SetNWBool('DBDHillbilly_Revving',self.Revving)
	self:SetNWBool('DBDHillbilly_Sprinting',self.Sprinting)
	self:SetNWBool('DBDHillbilly_OverHeated',self.OverHeated)
	self:SetNWFloat('DBDHillbilly_RevFraction',revFraction)
	self:SetNWInt('DBDHillbilly_PowerCD',self.PowerCD)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)
	--------------------- cs cooldown ------------------------------

	if CurTime() < self.ChainsawCD then
	local cd = math.Round(self.ChainsawCD-CurTime(),0)
	self:SetNWInt('DBDHillbilly_CSCD',cd)
	else
	self:SetNWInt('DBDHillbilly_CSCD',0)
	end
	
	
	self:SetNWInt('DBDHillbilly_Temp',math.Round(self.Temperature,0))

end

function ENT:CustomThinkFuncs()
	self:DBDFPV_HandlePlayerFOV()
	self:FootstepSurfaceCode()

	---------- PCam Positioning -------------
	if IsValid(self.PCam) and self.PerformingMori then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(0,-90,-90))
	self.PCam:SetParent(self,attachment)

	end
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetFOV(0)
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
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:PossessorChainsawCode()
	self:ChainsawYawRate()
	self:PrepareChainsawRev()	
	self:DoChainsawSprint()
	self:ForceChainsawMovement()
	self:DoChainsawDamage()
	self:DetectChainsawCollision()
	self:ChainsawSoundCode()
	self:ChainsawOn()
	self:CheckChainsawCharges()
	self:CancelChainsawOnNoCharges()
	self:ChainsawIncreaseTemperature()
	self:ChainsawDecreaseTemperature()
	self:ChainsawHeatTexture()
	self:CancelChainsawPossessor()
	self:DoAfterCollideChecks()
	self:DoPatrolSprint()
	self:CancelChainsawOnMiss()	
		


	if self.Sprinting then
        local curPos = self:GetPos()
        if not self.LastSprintPos then
            self.LastSprintPos = curPos
            self.SprintStillTime = 0
        else
            if curPos:DistToSqr(self.LastSprintPos) < 2*2 then -- less than 2 units moved
                self.SprintStillTime = self.SprintStillTime + FrameTime()
                if self.SprintStillTime > 0.05 then
                    self:CollideCode()
                    self.LastSprintPos = nil
                    self.SprintStillTime = 0
                end
            else
                self.LastSprintPos = curPos
                self.SprintStillTime = 0
            end
        end
    else
        self.LastSprintPos = nil
        self.SprintStillTime = 0
    end
	
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	
	if self.Revving and self:HasEnemy() then
        local enemy = self:GetEnemy()
        if self:Visible(enemy) then
            self.RevLostSightTime = 0
        else
            self.RevLostSightTime = (self.RevLostSightTime or 0) + FrameTime()
            if self.RevLostSightTime > 0.4 then
                self:ChainsawEndCode()
				self.ChainsawCD = CurTime() + 1 + self.AIRevCDAdd
                self.RevLostSightTime = 0
            end
        end
    else
        self.RevLostSightTime = 0
    end
	end


	
end

----- Power Setup ------

------------------------------------------------  
function ENT:PossessorChainsawCode()
    if self:IsPossessed() then
        local ply = self:GetPossessor()

        if self.Sprinting then
            self.PossessionMovement = POSSESSION_MOVE_1DIR
            local ang = self:GetAngles()
            local plyYaw = ply:EyeAngles().yaw
            local yawDiff = math.AngleDifference(plyYaw, ang.y)

			self:ReactInCoroutine(function()
			self:MoveForward(15)
			end)

            -- Track sprint start time
            if not self.SprintStartTime then
                self.SprintStartTime = CurTime()
            end

            local useInitial = (CurTime() - self.SprintStartTime) < self.InitialTurnTime
            local yawRate = useInitial and self.InitialSprintYawRate or self.SprintYawRate
            local maxTurn = yawRate * FrameTime()
            local newYaw

            if math.abs(yawDiff) > maxTurn then
                newYaw = ang.y + math.Clamp(yawDiff, -maxTurn, maxTurn)
            else
                newYaw = plyYaw
            end

            self:SetAngles(Angle(ang.p, newYaw, ang.r))
        else
            self.PossessionMovement = POSSESSION_MOVE_8DIR
            self.SprintStartTime = nil -- Reset when not sprinting
        end

        if not self.IsKicking and ply:KeyDown(IN_ATTACK2) and not self.OverHeated and not self.IsMeleeAttacking and not self.IsWiping and not self.IsKicking and not self.Revving and not self.Sprinting and self.HasPower and CurTime() > self.ChainsawCD then
            self:RevChainsaw()
        end
    end
end

------------------------------------------------
function ENT:DoPatrolSprint() 
	if self.PatrolSprint == true and !self:ChainsawOn() and !self:IsPossessed() and self.Temperature < 50 + self.TemperatureRevAdd*0.5 and self.OverHeated == false and self.IsMeleeAttacking == false and self.IsWiping == false and self.IsKicking == false and self.HasPower == true and CurTime() > self.ChainsawCD and CurTime() > self.PatrolSprintCD then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*10,self:GetForward()*10000 + self:GetUp()*15,self)
	
	if self:GetPos():Distance(trace.HitPos) > 1500 then
	self.PatrolSprintCD = CurTime() + math.random(5,12)
	self:RevChainsaw()
	self:RemovePatrol(self:GetPatrol())
	self:AddPatrolPos(trace.HitPos,true)
	timer.Simple(3,function() if IsValid(self) then self:RandomPos(self.WanderDist) end end)
	end
	
	
	end
end

------------------------------------------------
function ENT:ChainsawYawRate()
    if self.Sprinting == true then
		self.PossessionCrosshair = false
        self:SetMaxYawRate(self.SprintYawRate)
        if self.loco then self.loco:SetMaxYawRate(self.SprintYawRate) end
    else
		self.PossessionCrosshair = true
        self:SetMaxYawRate(self.DefaultYawRate)
        if self.loco then self.loco:SetMaxYawRate(self.DefaultYawRate) end
    end
end
------------------------------------------------   
function ENT:PrepareChainsawRev() 
	if !self:IsPossessed() and self.Temperature < 50 + self.TemperatureRevAdd*0.5 and self.OverHeated == false and !self:IsMeleeBusy() and self.IsKicking == false and self.Revving == false and self.Sprinting == false and self.HasPower == true and CurTime() > self.ChainsawCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if self:IsInRangeBilly(Enemy) then
	local bonename = self:LookupBone("joint_head_01")
	local trace = util.QuickTrace( self:GetBonePosition(bonename), self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:RevChainsaw()
	
	end end end
end
------------------------------------------------
function ENT:CancelChainsawOnMiss(enemy)
    local enemy = self:GetEnemy()
    if self.Sprinting and self:HasEnemy() then
        if enemy:GetPos():DistToSqr(self:GetPos()) < 300 * 100 and CurTime() > self.SprintCancelCD and not self.CancelChainsawMissActive then
            self.SprintCancelCD = CurTime() + 1
            self.CancelChainsawMissActive = true
            timer.Simple(1, function()
                if IsValid(self) and self.Sprinting then
                    self:ChainsawEndCode()
                    self:FreezeChainsawRecovery(1.6)
                    self:Custom_PlayForcedSequence("ChainsawSwing",0.37)
					self:DBDFPV_ForcePlayerLook(1.6,true,true)
                    self:DoPropDamage()
                end
                if IsValid(self) then
                    self.CancelChainsawMissActive = false
                end
            end)
        end
    else
        self.CancelChainsawMissActive = false
    end
end
------------------------------------------------   
function ENT:Custom_PlayForcedSequence(anim,playback)
	self:CallInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------   
function ENT:CancelChainsawPossessor() 
	if self:IsPossessed() then
	local ply = self:GetPossessor()

	if self.Revving == true and !ply:KeyDown(IN_ATTACK2) then
	
	self:ChainsawEndCode()
	self:PlayChainsawRevSound(false)
	self.ChainsawCD = CurTime() + 0.5
	self.ChainsawSoundCD = CurTime() + 0.5
	self.PowerCD = CurTime() + 0.5
	self.DoorCheckCD = CurTime() + 0.5
	self.MeleeCD = CurTime() + 0.5
	end
	
	if self.Sprinting == true and !ply:KeyDown(IN_ATTACK2) then
	timer.Simple(0.1,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42) self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
	timer.Simple(0.15,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42)  self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
	self:ChainsawEndCode()
	self:FreezeChainsawRecovery(1.6)

	self:DoPropDamage()
	self.ChainsawCD = CurTime() + 3
	self.ChainsawSoundCD = CurTime() + 3
	end
	
	if self.Sprinting == true and ply:KeyDown(IN_BACK) then
	
	self:ReactInCoroutine(function(self)
	self:MoveForward(0.1)
	end)
	end	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ChainsawIncreaseTemperature() 
	if CurTime() > self.TempIncreaseCD and self:ChainsawOn() then
	self.TempIncreaseCD = CurTime() + 1
	self.Temperature = math.min(100,self.Temperature + self.IncreaseTempAmount + self.TemperatureRevAdd*0.33)

	
	if self.Temperature == 100 and self.OverHeated == false then 
	self.OverHeated = true 
	self.TemperatureRevAdd = 0
	self:ChainsawEndCode(true)
	self:EmitSound("dbd/hillbilly/overheat"..math.random(1,3)..".mp3",90,100)
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ChainsawDecreaseTemperature() --- haha copy and paste go brr
	if CurTime() > self.TempDecreaseCD and !self:ChainsawOn() then
	self.TempDecreaseCD = CurTime() +  1
	self.Temperature = math.max(0,self.Temperature - self.CSCooldownAmount + self.TemperatureRevAdd*0.15 - 1)
	
	
	if self.Temperature == 0 and self.OverHeated == true then 
	self.OverHeated = false 
	self:EmitSound("dbd/hillbilly/reload"..math.random(1,3)..".mp3",90,100)
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ChainsawHeatTexture() 
	if self.Temperature > 50 || self.OverHeated == true then
	self.ChainsawEnt:SetSkin(1) 
	else 
	self.ChainsawEnt:SetSkin(0)
	self:ResetTempAdd()
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetTempAdd()
	if !self:ChainsawOn() and self.OverHeated == false then
	if CurTime() > self.TemperatureResetCD then
	self.TemperatureResetCD = CurTime() + 5
	self.TemperatureRevAdd = self.TemperatureRevAdd*0.75
	end end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CancelChainsawOnNoCharges() ----- being too specific with function names lol
	if self.Revving == true and self.ChainsawRevCharges == 0 then
	
	self:ChainsawEndCode()
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:Custom_PlayForcedSequence("ChainsawSwing",0.37)
	timer.Simple(0.1,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42) self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
	timer.Simple(0.15,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42)  self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
	self:DBDFPV_ForcePlayerLook(1.6,true,true)
	self:DoPropDamage()
	self.DoorCheckCD = CurTime() + 0.5
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckChainsawCharges()
	if self.Revving == true then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*15,self:GetForward()*160 + self:GetUp()*30,self)
	if trace.HitWorld || trace.Hit then

	self.ChainsawRevCharges = math.max(0,self.ChainsawRevCharges - 0.4) 

	end
	
	
	
	end
end
------------------------------------------------   
function ENT:ChainsawOn() 
	if self.Revving == true || self.Sprinting == true then
	return true else return false end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ChainsawSoundCode()
	if not self:ChainsawOn() then
		if self.ChainsawSound and self.ChainsawSound:IsPlaying() then
			self.ChainsawSound:Stop()
		end
		if self.ChainsawLayerSound and self.ChainsawLayerSound:IsPlaying() then
			self.ChainsawLayerSound:Stop()
		end
		if self.ChainsawLayerSounds then
			for _, sound in pairs(self.ChainsawLayerSounds) do
				if sound and sound:IsPlaying() then sound:Stop() end
			end
		end
		if self.ChainsawRevSound and self.ChainsawRevSound:IsPlaying() then
			self.ChainsawRevSound:Stop()
		end
		self.ChainsawSound = nil
		self.ChainsawLayerSound = nil
		self.ChainsawLayerSounds = nil
		self.ChainsawRevSound = nil
		return
	end

	if not self.ChainsawSound then
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.ChainsawSound = CreateSound(self,"dbd/hillbilly/chainsawloop.wav",filter)
		if self.ChainsawSound then
			self.ChainsawSound:SetSoundLevel(100)
			self.ChainsawSound:PlayEx(0.65, 100)
		end
		return
	end

	if not self.ChainsawSound:IsPlaying() then
		self.ChainsawSound:PlayEx(0.65, 100)
	end

	self.ChainsawSound:ChangeVolume(0.65, 0.05)

	if CurTime() > self.ChainsawSoundCD then
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.ChainsawSoundCD = CurTime() + 3.5
		self.ChainsawLayerSounds = self.ChainsawLayerSounds or {}
		self.ChainsawLayerIndex = (self.ChainsawLayerIndex or 0) % 4 + 1
		self.ChainsawLayerSound = CreateSound(self,"dbd/hillbilly/chainsaw"..self.ChainsawLayerIndex..".mp3",filter)
		if self.ChainsawLayerSound then
			self.ChainsawLayerSound:SetSoundLevel(90)
			self.ChainsawLayerSound:PlayEx(1,math.random(95,105))
			self.ChainsawLayerSounds[#self.ChainsawLayerSounds + 1] = self.ChainsawLayerSound
		end
	end
end
------------------------------------------------   
function ENT:DoAfterCollideChecks() 
	if self.Collided == true and CurTime() > self.DisableCollidedStatusCD then
	self.Collided = false
	end
end
------------------------------------------------   
function ENT:DetectChainsawCollision() 

	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*30,self:GetForward()*52 + self:GetUp()*25,self)
	
	if trace.HitWorld || trace.Hit then
	if self.Sprinting == true  then
	self:CollideCode()
	end end
	
	local trace2 = util.QuickTrace(self:GetPos() + self:GetUp()*30 + self:GetRight()*6,self:GetForward()*52 + self:GetUp()*25 + self:GetRight()*1,self)
	
	if trace2.HitWorld || trace2.Hit then
	if self.Sprinting == true  then
	self:CollideCode()
	end end
	
	local trace3 = util.QuickTrace(self:GetPos() + self:GetUp()*30 + self:GetRight()*-6,self:GetForward()*52 + self:GetUp()*25 + self:GetRight()*-1,self)
	
	if trace3.HitWorld || trace3.Hit then
	if self.Sprinting == true  then
	self:CollideCode()
	end end

end

function ENT:FreezeChainsawRecovery(duration)
	duration = duration or 1.6
	self:SetVelocity(Vector(0,0,0))
	if self.loco then self.loco:SetVelocity(Vector(0,0,0)) end
	self.RunSpeed = 0
	self.WalkSpeed = 0
	self.Acceleration = 0
	self.Deceleration = 8000
	self:SetAcceleration(self.Acceleration)
	self:SetDeceleration(self.Deceleration)
	self:SetDesiredSpeed(0)
	self:ClearStuck()

	timer.Simple(duration,function() if IsValid(self) and not self.Sprinting and not self.Revving then
	self.Acceleration = 2500
	self.Deceleration = 2500
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:SetAcceleration(self.Acceleration)
	self:SetDeceleration(self.Deceleration)
	self:SetDesiredSpeed(self.DefaultRunSpeed)
	self:ClearStuck()
	end end)
end

function ENT:CollideCode()
	self:DoPropDamage()
	local wasSprinting = self.Sprinting
	self:SetVelocity(Vector(0,0,0))
	if self.loco then self.loco:SetVelocity(Vector(0,0,0)) end
	self.RunSpeed = 0
	self.WalkSpeed = 0
	self.Deceleration = 8000
	self.Acceleration = 0
	self:SetDeceleration(self.Deceleration)
	self:SetAcceleration(self.Acceleration)
	self:ClearStuck()
	if wasSprinting then
		self:ChainsawEndCode()
		self:FreezeChainsawRecovery(1.6)
	else
		self.Sprinting = false
		self.PossessionMovement = POSSESSION_MOVE_8DIR
		self.Deceleration = 2500
		self.Acceleration = 2500
		self.RunSpeed = self.DefaultRunSpeed
		self.WalkSpeed = self.DefaultRunSpeed
		self:SetDeceleration(self.Deceleration)
		self:SetAcceleration(self.Acceleration)
		self:SetDesiredSpeed(self.DefaultRunSpeed)
		self:ClearStuck()
	end
	self.MoveLimitCD = CurTime() + 1
	self:Custom_PlaySequence("ChainsawSwing",0.42)
	self:DBDFPV_ForcePlayerLook(1.6,true,true)
	self:EmitSound("dbd/hillbilly/collide"..math.random(1,5)..".mp3",90,100)
	self.DetectCollisionCD = CurTime() + 1
	self.DisableCollidedStatusCD = CurTime() + 1
	self.Collided = true
	timer.Simple(0.1,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42) self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
	timer.Simple(0.15,function() if IsValid(self) then self:Custom_PlaySequence("ChainsawSwing",0.42)  self:DBDFPV_ForcePlayerLook(1.6,true,true) end end)
end
------------------------------------------------   
function ENT:DoChainsawDamage()
	if self.Sprinting == true and CurTime() > self.ChainsawDamageCD  then

	self.DoorCheckCD = CurTime() + 0.5
	
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*8,self.ChainsawDamageDist)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	
	if self:Disposition(v) == D_HT then

	local dmg = DamageInfo()

	dmg:SetDamage(self.CSDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	
	self:DoImpactSound()
	self:CollideCode()
	self:DoPropDamage()
	end
	end
	end
	
	end
	
end
------------------------------------------------
function ENT:PlayChainsawEndSound()
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	self:EmitSound("dbd/hillbilly/chainsawend"..math.random(1,4)..".mp3",90,100,1,CHAN_AUTO,0,0,filter)
end
------------------------------------------------
function ENT:ChainsawEndCode(suppressEndSound)
	local wasSprinting = self.Sprinting
	if wasSprinting and not suppressEndSound then
		self:PlayChainsawEndSound()
	end

	self.OpenCD = CurTime() + 2
	self.PowerCD = CurTime() + 2
	self.MoveLimitCD = CurTime() + 1
	self.BloodlustCD = CurTime() + 3 + self.BloodlustTime
	self.MeleeCD = CurTime() + 1.5
	self.DoorCheckCD = CurTime() + 1
	self.CloseRangeCD = CurTime() + math.random(3,9)
	self.CanMelee = true
	self.Sprinting = false
	self.Revving = false
	self.PossessionMovement = POSSESSION_MOVE_8DIR
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.Deceleration = 2500
	self.Acceleration = 2500
	self:SetDeceleration(self.Deceleration)
	self:SetAcceleration(self.Acceleration)
	self:ClearStuck()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:SetDesiredSpeed(self.DefaultRunSpeed)
	self.MoveLimitCD = CurTime() + 0.5
	self.ChainsawEnt:ResetSequence(1)
	self.ChainsawEnt:SetSequence(1)
	if self.ChainsawSound and self.ChainsawSound:IsPlaying() then
		self.ChainsawSound:Stop()
	end
	if self.ChainsawLayerSound and self.ChainsawLayerSound:IsPlaying() then
		self.ChainsawLayerSound:Stop()
	end
	if self.ChainsawLayerSounds then
		for _, sound in pairs(self.ChainsawLayerSounds) do
			if sound and sound:IsPlaying() then sound:Stop() end
		end
	end
	if self.ChainsawRevSound and self.ChainsawRevSound:IsPlaying() then
		self.ChainsawRevSound:Stop()
	end
	self.ChainsawSound = nil
	self.ChainsawLayerSound = nil
	self.ChainsawLayerSounds = nil
	self.ChainsawRevSound = nil
	timer.Simple(1,function() if IsValid(self) then self.Acceleration = 2500 self:SetAcceleration(self.Acceleration) end end)
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	
	if self:IsPossessed() then
	self.ChainsawCD = CurTime() + 3
	else
	self.ChainsawCD = CurTime() + 3 + self.AIRevCDAdd
	end
	
	if !self:HasEnemy() then
	self:RandomPos(self.WanderDist)
	end
end
------------------------------------------------
function ENT:IsInRangeBilly(Enemy)
	if Enemy:GetPos():Distance(self:GetPos()) < self.StartRevDist and Enemy:GetPos():Distance(self:GetPos()) > self.RevToMeleeDist and self:Visible(Enemy) then return true end

	if CurTime() > self.CloseRangeCD and Enemy:GetPos():Distance(self:GetPos()) < self.RevToMeleeDist then return true end
end

------------------------------------------------   
function ENT:PlayChainsawRevSound(trackSound)
	local path = "dbd/hillbilly/rev"..math.random(1,4)..".mp3"
	local filter = RecipientFilter()
	filter:AddAllPlayers()

	if trackSound == false then
		self:EmitSound(path,80,math.random(95,105),1,CHAN_AUTO,0,0,filter)
		return
	end

	if self.ChainsawRevSound and self.ChainsawRevSound:IsPlaying() then
		self.ChainsawRevSound:Stop()
	end
	self.ChainsawRevSound = CreateSound(self,path,filter)
	if self.ChainsawRevSound then
		self.ChainsawRevSound:SetSoundLevel(80)
		self.ChainsawRevSound:PlayEx(1,math.random(95,105))
	end
end
------------------------------------------------
function ENT:RevChainsaw() 
	self.ChainsawRevCharges = 100
	local remaining = self.RevTimeAdd * (1 - math.Clamp(self.RevFraction or 0, 0, 1))
	self.RevTime = CurTime() + remaining
	self.PowerCD = CurTime() + remaining + 0.5
	self.DoorCheckCD = CurTime() + remaining + 0.5
	self.CanMelee = false
	self.Revving = true
	self.BloodLustLevel = 0
	self:AddGesture(ACT_SPECIAL_ATTACK1,false)
	self:PlayFPVGesture(ACT_SPECIAL_ATTACK1)

	if IsValid(self.FPVObject) then
	self.FPVObject:AddGesture(ACT_SPECIAL_ATTACK1)
	end

	self.RunAnimation = ACT_WALK_AIM
	self.WalkAnimation = ACT_WALK_AIM
	self.TempIncreaseCD = CurTime() + 2
	self.Temperature = math.min(100,self.Temperature + 2 + self.TemperatureRevAdd)
	self.TemperatureRevAdd = math.min(25,self.TemperatureRevAdd + 2)
	self.RunAnimRate = math.min(1.25,self.RevSpeedMulti)
	self.WalkAnimRate = math.min(1.25,self.RevSpeedMulti)
	self.RunSpeed = self.DefaultRunSpeed*self.RevSpeedMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.RevSpeedMulti
	self.ChainsawEnt:ResetSequence(2)
	self.ChainsawEnt:SetSequence(2)
	self:PlayChainsawRevSound(true)
	self.ChainsawSoundCD = CurTime() + 0.5
end
------------------------------------------------
function ENT:PlayChainsawScreamSound()
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	if self.ScreamSoundSet == 1 then
		self.ScreamSoundSet = 2
		self:EmitSound("dbd/hillbilly/scream"..math.random(1,2)..".mp3",100,100,0.8,CHAN_AUTO,0,0,filter)
	else
		self.ScreamSoundSet = 1
		self:EmitSound("dbd/hillbilly/scream"..math.random(3,4)..".mp3",100,100,0.8,CHAN_AUTO,0,0,filter)
	end
end
------------------------------------------------
function ENT:DoChainsawSprint()
	if self.Revving == true and CurTime() > self.RevTime then

	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*15,self:GetForward()*160 + self:GetUp()*30,self)
	if !trace.HitWorld || !trace.Hit then
	self.MoveCancelCD = CurTime() + 1
	self.DetectCollisionCD = CurTime() + 0.5
	self.RevTime = CurTime() + 1
	self.Deceleration = 8000
	self:SetDeceleration(self.Deceleration)
	self.Sprinting = true
	self.Revving = false
	self.RevFraction = 0
	self.LimitMovement = true
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.RunSpeed = self.DefaultRunSpeed*self.SprintMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.SprintMulti
	self.Acceleration = 5000
	self.Deceleration = 5000
	self:SetAcceleration(self.Acceleration)
	self:SetDeceleration(self.Deceleration)
	self.RunAnimRate = self.SprintAnimRate
    self.WalkAnimRate = self.SprintAnimRate

	self:PlayChainsawScreamSound()

	end
	end
end
------------------------------------------------
function ENT:ForceChainsawMovement()
	if self.Sprinting == true and CurTime() > self.MoveLimitCD then

	self:ReactInCoroutine(function(self)
	if CurTime() > self.MoveLimitCD and self.Sprinting == true then
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*15 + self:GetRight()*5,self:GetForward()*100 + self:GetUp()*30 + self:GetRight()*-5,self)
	if !trace.Hit then
	self:MoveForward(10) 
	self.MoveLimitCD = CurTime() + 0.1
	end end end)
	end
end
local FootstepMaterials = {
    [85] = { sounds = "dirt",     volume = 0.5 },
    [68] = { sounds = "dirt",     volume = 0.5 },
    [67] = { sounds = "Concrete", volume = 0.33 },
    [84] = { sounds = "Concrete", volume = 0.33 },
    [77] = { sounds = "Metal",    volume = 0.65 },
    [87] = { sounds = "Wood",     volume = 0.5 },
    [89] = { sounds = "Glass",    volume = 0.5 },
    [75] = { sounds = "Snow",     volume = 0.5 }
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
------------------------------------------------   
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true || self:IsClimbing() then
		return true
	else
		return false
	end
end
------------------------------------------------
function ENT:UsingPower()
	return self.Revving or self.Sprinting
end

-------- Door Setup -------
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self.PowerCD = CurTime() + 4
	self.AiRevCD = CurTime() + 4
	self:Custom_PlaySequence("Destroy",1)
	self:DBDFPV_ForcePlayerLook(1.6,true,true)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
	end end)
end

-------- Melee Setup ---------

------------------------------------------------   
function ENT:Custom_StartMeleeAttack()
	self:EmitSound("dbd/hillbilly/attackarm"..math.random(1,2)..".mp3",80,100)
	self.PowerCD = CurTime() + self.LungeTime + 0.5
	self.ChainsawCD = CurTime() + self.LungeTime
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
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
	self.OpenCD = CurTime() + 3
	self:Custom_PlaySequence("Miss",1)
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:ResetBloodLust()
	self.PowerCD = CurTime() + 1.5
	self.ChainsawCD = CurTime() + 1.5
	self:DoPropDamage()
	self:EmitSound("dbd/hillbilly/swing"..math.random(1,2)..".mp3",80,100)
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
function ENT:CancelMeleePossessor()
	if IsValid(self:GetPossessor()) then
	
	local ply = self:GetPossessor()
	
	if self.IsMeleeAttacking == true and !ply:KeyDown(IN_ATTACK) and CurTime() > self.MeleeDamageCD then
	
	self:Custom_PlaySequence("Miss",1)
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:WeaponSwingEffect()
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/hillbilly/swing"..math.random(1,2)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self.PowerCD = CurTime() + 3
	self.OpenCD = CurTime() + 3
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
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
	self.ChainsawCD = CurTime() + cds
	self.PowerCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/hillbilly/swing"..math.random(1,2)..".mp3",80,100)
	self.RunSpeed = self.MeleeHitCrawlSpeed or 45
	self.WalkSpeed = self.MeleeHitCrawlSpeed or 45
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self:PlayFPVGesture(self.WipeGest)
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
	self.WalkAnimation = ACT_RUN
	self.RunAnimation = ACT_RUN
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/hillbilly/impact"..math.random(1,2)..".mp3",80,100)
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	self:StunSoundCode()
	self:DBDFPV_ForcePlayerLook(3,true,true)
	self.StunCD = CurTime() + 4
	self:ChainsawEndCode()
end
------------------------------------------------  
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/hillbilly/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/hillbilly/stun"..math.random(3,5)..".mp3" )
	self.StunSound:SetSoundLevel(80)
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
	ply:SetCanZoom(false)
end

------------------------------------------------  
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopCustomSounds()
	self:Custom_StopSound(self.ChainsawSound)
	self:Custom_StopSound(self.ChainsawLayerSound)
	self:Custom_StopSound(self.ChainsawRevSound)
	if self.ChainsawLayerSounds then
		for _, sound in pairs(self.ChainsawLayerSounds) do
			self:Custom_StopSound(sound)
		end
	end
	self:Custom_StopSound(self.CsSound)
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
	self:ClearPatrols()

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
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)
