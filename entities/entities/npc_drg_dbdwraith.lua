if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Wraith"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/wraith_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDWRAITH"}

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

-- Power --

ENT.Cloaked = false
ENT.IsCloaking = false
ENT.IsUnCloaking = false
ENT.IsBoosted = false
ENT.CancelledCloak = false
ENT.CloakCD = 0
ENT.CloakOpacity = 200
ENT.CloakSpeedMulti = 2
ENT.Opacity = 0

ENT.CloakMat = nil

ENT.TotalInvis = true
ENT.SilentBell = false

ENT.UncloakSpeedDecreaseMulti = 0.35
ENT.UncloakSpeedBoostMulti = 2
ENT.UncloakCloakCD = 4
ENT.UnCloakDistance = 125
ENT.UnCloakBoostTime = 3

ENT.CloakDistance = 1000

ENT.CloakTime = 0
ENT.UnCloakTime = 0
ENT.CloakFraction = 0
ENT.UncloakFraction = 0
ENT.CloakDrainMultiplier = 0.4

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

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionPrompt = true
ENT.PossessionCrosshair = false
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(3, 10, 40),
    distance = 100,
	eyepos = false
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
		if IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return Vector(5,-5,-6) end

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
		-- Snap the anchor to the FPV model's CamDetails attachment so the
		-- camera rides the first-person viewmodel instead of the main model's
		-- jittery head bone during forced-look animations.
		self:DBDFPV_CusViewPos()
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
	self.FPVBase:SetModel("models/dbd/fpvmdls/wraith_fpv.mdl")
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
	self.FPVWep:SetModel("models/dbd/wepmodels/wraith_wep1.mdl")

	--- FPV Object ---
	self.FPVObject = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVObject)
	self:DeleteOnRemove(self.FPVObject)
	self.FPVObject:SetParent(self.FPVBase)
	self.FPVObject:AddEffects( EF_BONEMERGE )
	self.FPVObject:SetAngles(self.FPVBase:GetAngles())
	self.FPVObject:SetPos(self.FPVBase:GetPos())

	self.FPVObject:SetModel("models/dbd/wepmodels/wraith_fpvbell.mdl")
	
	
	end
end
------------------------------------------------
function ENT:GetPossessorPos(tr) 
	local pcam = self:GetNWEntity('DBDKiller_ViewCam',nil)
	local viewent = self:GetNW2Entity('DBDOffice_ViewEnt',nil)
	local cusview = self:GetNWEntity('DBDNB_CusViewEnt',nil)

	if IsValid(pcam) then ----- if the killers Viewcam is active then use the viewcam
	return pcam:GetPos(),pcam:GetAngles()
	end

	-- When a forced-look anchor is active, read the FPV viewmodel's camera
	-- attachment DIRECTLY here. GetPossessorPos runs client-side from
	-- DrGBase's CalcView hook, where self.FPVBase's bones are properly
	-- animated. Reading the attachment in a single realm is smooth.
	--
	-- The old code returned cusview:GetPos(), but cusview is a server-spawned
	-- entity whose position was written by BOTH the server (CustomThinkFuncs)
	-- and the client (PreRender) and then network-interpolated between them.
	-- That server/client tug-of-war is what produced the rapid up/down jitter
	-- during hits. Bypassing the networked entity removes the conflict.
	if IsValid(cusview) then
		local base = self:GetNW2Entity('DBDNB_FPVBase_Fnd')
		if IsValid(base) then
			local attn = base:LookupAttachment("CamDetails")
			local att = (attn ~= 0) and base:GetAttachment(attn) or nil
			if att then
				-- Return the attachment's angle too, so the camera rides the
				-- wipe animation instead of fighting the server's frozen eye
				-- angle (another source of the jitter).
				return att.Pos, att.Ang
			end
		end
	end

	if !IsValid(pcam) then ------- if not then do regular view
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
end

if SERVER then


------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self.CloakCD = CurTime() + 1
	self:SetupFPVBase()
	---------- Weapon ---------
	
	self.WeaponEnt = ents.Create("prop_dynamic")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/wraith_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

	timer.Simple(0.065,function() if IsValid(self) then
	if self.HasPower == true then 
	self:FinishCloakCode()
	else self.CanMelee = true end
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_wraith_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.RunSpeed = Creator:GetInfoNum( "dbd_wraith_speed", 322 )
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
	
	self.CloakSpeedMulti = Creator:GetInfoNum( "dbd_wraith_cloakspeedmulti", 1 )
	self.UncloakSpeedBoostMulti = Creator:GetInfoNum( "dbd_wraith_uncloakspeedmulti", 1 )
	self.UnCloakDistance = Creator:GetInfoNum( "dbd_wraith_uncloakdistance", 1 )
	self.CloakDistance = Creator:GetInfoNum( "dbd_wraith_cloakdistance", 1 )
	self.UnCloakBoostTime = Creator:GetInfoNum( "dbd_wraith_uncloakboosttime", 1 )

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_wraith_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_wraith_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	if Creator:GetInfoNum( "dbd_wraith_totalinvisibility", 1 ) == 0 then self.TotalInvis = false else self.TotalInvis = true end

	if Creator:GetInfoNum( "dbd_wraith_silentbell", 1 ) == 1 then self.SilentBell = true else self.SilentBell = false end

	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_wraith_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_wraith_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_wraith_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_wraith_weapon", 1 ))
	self.WeaponEnt:ResetSequenceInfo(1)	
	self.WeaponEnt:SetSequence(1)

	else 

	self:SetBodygroup(0,math.random(0,6))
	self:SetBodygroup(1,math.random(0,6))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/wraith_wep"..math.random(1,11)..".mdl")
	self.WeaponEnt:ResetSequenceInfo(1)	
	self.WeaponEnt:SetSequence(1)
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
		
		if self.Cloaked == true then
		self.StepSound:PlayEx(self.StepVolume*0.33,math.random(95,105))
		else
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
		end
	end
	
	if event == "DBD.Bell.In" and self.SilentBell == false then self:EmitSound("dbd/wraith/bell"..math.random(3,4)..".mp3",80,math.random(90,110)) self:EmitSound("dbd/wraith/belldistance"..math.random(3,4)..".mp3",0,math.random(90,110)) end 
	if event == "DBD.Bell.Out" and self.SilentBell == false then self:EmitSound("dbd/wraith/bell"..math.random(1,2)..".mp3",80,math.random(90,110)) self:EmitSound("dbd/wraith/belldistance"..math.random(1,2)..".mp3",0,math.random(90,110)) end 
	if event == "DBD.Noise" and self.SilentBell == false then 	self:EmitSound("dbd/wraith/boneclick"..math.random(1,3)..".mp3",85,math.random(90,110)) end 
	if event == "DBD.Wipe" then self:EmitSound("dbd/wraith/clean"..math.random(1,2)..".mp3",75,100) end 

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

	if event == "DBDMori.Grab" then
	self:EmitSound("dbd/wraith/cloth_move_"..math.random(1,3)..".mp3",100,100)
	end

	if event == "DBDMori.Swing" then
	self:EmitSound("dbd/wraith/weapon_swing"..math.random(1,3)..".mp3",100,100)
	end

	if event == "DBDMori.Slice" then
	self:EmitSound("dbd/wraith/impact"..math.random(1,3)..".mp3",100,100)
	self:EmitSound("dbd/wraith/gore_"..math.random(1,4)..".mp3",100,100)

	local attn = self:LookupAttachment("MoriEffect")
	local attach = self:GetAttachment(attn)

	local effectdata = EffectData()
	effectdata:SetOrigin( attach.Pos )
	effectdata:SetStart( attach.Pos )
	effectdata:SetEntity( self )
	effectdata:SetScale(math.random(2,6))
	util.Effect( "BloodImpact", effectdata )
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
				self.CloakCD = CurTime() + 7
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end 
------------------------------------------------   
function ENT:PerformMori(moritarget)
	---------- variables -----------------
	local moriname = "MoriK02"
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
				timer.Simple(kdur - 1,function()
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
	self.CloakCD = CurTime() + num
	self.AimCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
end
------------------------------------------------
function ENT:Custom_LockerOpen()
	self:DBDFPV_ForcePlayerLook(3,true,true)
end
------------------------------------------------
function ENT:PowerCooldown()
	return self.CloakCD
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/wraith/breath"..math.random(1,2)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/wraith/breath"..math.random(3,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 3
	
	end
	
	if self.BreathSet == 3 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/wraith/breath"..math.random(6,8)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 4
	
	end
	
	if self.BreathSet == 4 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/wraith/breath"..math.random(9,10)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(4,6)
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

	-------- Status -------
	self:SetNWBool('DBDWraith_Cloaked',self.Cloaked)

	--------------- cloak bar values ------------------------
	local cloakFraction = self.CloakFraction or 0
	if self.IsCloaking then
		local cloakRemaining = math.max(0, self.CloakTime - CurTime())
		cloakFraction = (self.CloakTime > 0) and math.Clamp(1 - cloakRemaining / 1.3, 0, 1) or 0
		self.CloakFraction = cloakFraction
	elseif not self.Cloaked then
		self.CloakFraction = math.Approach(self.CloakFraction or 0, 0, FrameTime() * self.CloakDrainMultiplier / 1.3)
		cloakFraction = self.CloakFraction
	end

	local uncloakFraction = self.UncloakFraction or 0
	if self.IsUnCloaking then
		local uncloakRemaining = math.max(0, self.UnCloakTime - CurTime())
		uncloakFraction = (self.UnCloakTime > 0) and math.Clamp(1 - uncloakRemaining / 2.5, 0, 1) or 0
		self.UncloakFraction = uncloakFraction
	elseif self.Cloaked then
		self.UncloakFraction = math.Approach(self.UncloakFraction or 0, 0, FrameTime() * self.CloakDrainMultiplier / 2.5)
		uncloakFraction = self.UncloakFraction
	end

	self:SetNWBool('DBDWraith_Cloaking',self.IsCloaking)
	self:SetNWFloat('DBDWraith_CloakFraction',cloakFraction)
	self:SetNWBool('DBDWraith_Uncloaking',self.IsUnCloaking)
	self:SetNWFloat('DBDWraith_UncloakFraction',uncloakFraction)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)

	--------------------- cloak cooldown ------------------------------

	if CurTime() < self.CloakCD then
	local cd = math.Round(self.CloakCD-CurTime(),0)
	self:SetNWInt('DBDWraith_CloakCD',cd)
	else
	self:SetNWInt('DBDWraith_CloakCD',0)
	end

end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:PossessorCloakCode()
	self:UnCloakEffect()
	self:CheckIfShouldCloak()
	self:CheckIfShouldUnCloak()
	self:ManualCloakCancel()
	self:CloakWhenNoEnemies()
	self:DoCloakTimers()
	self:ClearDecals()
	self:TotalInvisibility() 

	---------- PCam Positioning -------------
	if IsValid(self.PCam) and self.PerformingMori then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(0,-90,-90))
	self.PCam:SetParent(self,attachment)

	end


	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end

----- Power Setup ------

------------------------------------------------  
function ENT:PossessorCloakCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

	if self.Cloaked == true and self.HasPower == true and self.IsMeleeAttacking == false and CurTime() > self.CloakCD and ply:KeyDown(IN_ATTACK2) then self:StartUnCloakCode() self.CloakCD = CurTime() + 3
	end
	if self.Cloaked == false and self.HasPower == true and self.IsMeleeAttacking == false and CurTime() > self.GPowerCD and CurTime() > self.CloakCD and ply:KeyDown(IN_ATTACK2) then self:StartCloakCode() self.CloakCD = CurTime() + 2
	end
    end
end
------------------------------------------------   
function ENT:SetFPVMaterials(mat)

	if IsValid(self.FPVBase) then
	self.FPVBase:SetMaterial(mat)
	end

	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetMaterial(mat)
	end

	if IsValid(self.FPVWep) then
	self.FPVWep:SetMaterial(mat)
	end

	if IsValid(self.FPVObject) then
	self.FPVObject:SetMaterial(mat)
	end
end
------------------------------------------------   
function ENT:TotalInvisibility()
	if self.TotalInvis == true and self.Cloaked == true then
	
	if !self:IsMoving() and self.IsKicking == false then
	
	self:SetMaterial("models/dbd/wraith/invis")
	self.WeaponEnt:SetMaterial("models/dbd/wraith/invis")
	self:SetFPVMaterials("models/dbd/wraith/invis")
	else 
	
	self:SetMaterial("models/dbd/wraith/cloak")
	self.WeaponEnt:SetMaterial("models/dbd/wraith/cloak")
	self:SetFPVMaterials("models/dbd/wraith/cloak")
	end
	
	if self.IsUnCloaking == true then
	self:SetMaterial("models/dbd/wraith/cloak")
	self.WeaponEnt:SetMaterial("models/dbd/wraith/cloak")
	self:SetFPVMaterials("models/dbd/wraith/cloak")
	end
	end
end
------------------------------------------------   
function ENT:DoCloakTimers()
	if self.IsCloaking == true and CurTime() > self.CloakTime then 
	self:FinishCloakCode()
	end

	if self.IsUnCloaking == true and self.IsMeleeAttacking == false and self.IsWiping == false and CurTime() > self.UnCloakTime then 
	self:FinishUnCloakCode()
	end
end
------------------------------------------------  
function ENT:ClearDecals()
	if self.Cloaked == true then
	self:RemoveAllDecals()
end
end
------------------------------------------------   
function ENT:ManualCloakCancel() 

	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

	if self.IsUnCloaking == true and !ply:KeyDown(IN_ATTACK2) then
	
	self.IsUnCloaking = false
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self.Cloaked = true
	self:SetBodygroup(2,0)	

	self.CancelledCloak = true
	self.RunSpeed = self.DefaultRunSpeed*self.CloakSpeedMulti 
	self.WalkSpeed = self.DefaultRunSpeed*self.CloakSpeedMulti
	self.CloakCD = CurTime() + 0.5
	self.DoorCheckCD = CurTime() + 0.33
	end
	
	if self.IsCloaking == true and !ply:KeyDown(IN_ATTACK2) then
	
	self.IsCloaking = false
	self:SetBodygroup(2,0)

	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self.Cloaked = false
	self.CanMelee = true
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.CloakCD = CurTime() + 0.5
	self.DoorCheckCD = CurTime() + 0.33
	end

	end
end
------------------------------------------------   
function ENT:CheckIfShouldUnCloak()
	if self:HasEnemy() and self.Cloaked == true and self.HasPower == true and self.IsUnCloaking == false and CurTime() > self.CloakCD and !self:IsMeleeBusy() and self.SearchingLocker == false then

	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.UnCloakDistance then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartUnCloakCode()
	
	end end end


end
------------------------------------------------   
function ENT:CheckIfShouldCloak()

	if self.Cloaked == false and self.HasPower == true and self.CanMelee == true then if self:HasEnemy() and self.IsCloaking == false and !self:IsMeleeBusy() and self.SearchingLocker == false and CurTime() > self.CloakCD then

	local Enemy = self:GetEnemy()
	
	if CurTime() > self.GPowerCD and Enemy:GetPos():Distance(self:GetPos()) > self.CloakDistance and self.Cloaked == false then

	self:StartCloakCode()
	
	end
	end
	end

end
------------------------------------------------   
function ENT:StartCloakCode()
	if self.IsCloaking == false then 
	self.IsCloaking = true
	self.CanMelee = false
	self:SetBodygroup(2,1)
	self:AddGesture(ACT_SPECIAL_ATTACK1)
	self:PlayFPVGesture(ACT_SPECIAL_ATTACK1)
	self.CloakTime = CurTime() + 1.3 * (1 - math.Clamp(self.CloakFraction or 0, 0, 1))
	self.DoorCheckCD = CurTime() + 6
	end
end
------------------------------------------------   
function ENT:FinishCloakCode()
	self.DoorCheckCD = CurTime() + 0.33
	self:SetNWBool('DBD_Undetectable',true)
	self.Cloaked = true
	self.IsCloaking = false
	self.CloakFraction = 0
	self:DrawShadow(false)
	self.WeaponEnt:DrawShadow(false)
	self:EmitSound("dbd/wraith/whoosh"..math.random(1,3)..".mp3",100,100)
	self:SetMaterial("models/dbd/wraith/cloak")
	self.WeaponEnt:SetMaterial("models/dbd/wraith/cloak")
	self:SetFPVMaterials("models/dbd/wraith/cloak")
	self:RemoveGesture(ACT_SPECIAL_ATTACK1)
	self:RemoveFPVGesture(ACT_SPECIAL_ATTACK1)
	self.CanMelee = false
	self.CanBloodLust = false
	self:SetBloodColor(DONT_BLEED)
	self.RunSpeed = self.DefaultRunSpeed*self.CloakSpeedMulti 
	self.WalkSpeed = self.DefaultRunSpeed*self.CloakSpeedMulti
	self:SetBodygroup(2,0)
	self:AddFlags(65536)
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
end
------------------------------------------------   
function ENT:StartUnCloakCode()
	self.CloakCD = CurTime() + 4 + self.UncloakCloakCD
	self.DoorCheckCD = CurTime() + 6
	self.IsUnCloaking = true
	self:AddGesture(ACT_SPECIAL_ATTACK2)
	self:PlayFPVGesture(ACT_SPECIAL_ATTACK2)
	self.Opacity = 15
	self:RemoveFlags(65536)
	self:SetBodygroup(2,1)

	self.RunAnimRate = 0.35
	self.RunSpeed = self.DefaultRunSpeed*self.UncloakSpeedDecreaseMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.UncloakSpeedDecreaseMulti
	self.UnCloakTime = CurTime() + 2.5 * (1 - math.Clamp(self.UncloakFraction or 0, 0, 1))
end
------------------------------------------------   
function ENT:FinishUnCloakCode()
	self.CloakCD = CurTime() + 1.5
	self:SetNWBool('DBD_Undetectable',false)
	self:RemoveGesture(ACT_SPECIAL_ATTACK2)
	self:RemoveFPVGesture(ACT_SPECIAL_ATTACK2)
	self.Cloaked = false
	self.IsUnCloaking = false
	self.UncloakFraction = 0
	self.CanMelee = true
	self.IsBoosted = true
	self.CanBloodLust = true
	self.DoorCheckCD = CurTime() + 0.33
	self:SetMaterial("")
	self:SetBloodColor(BLOOD_COLOR_RED)
	self.WeaponEnt:SetMaterial("")
	self:SetFPVMaterials("")
	self:DrawShadow(true)
	self.WeaponEnt:DrawShadow(true)
	self:RemoveFlags(65536)
	self.RunAnimRate = 1.3
	self.RunSpeed = self.DefaultRunSpeed*self.UncloakSpeedBoostMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.UncloakSpeedBoostMulti
	self:SetBodygroup(2,0)
	self:EmitSound("dbd/wraith/whoosh"..math.random(1,3)..".mp3",100,100)
	timer.Simple(self.UnCloakBoostTime,function() if IsValid(self) and self.IsBoosted == true and self.IsMeleeAttacking == false and self.Cloaked == false and self.IsCloaking == false and self.IsWiping == false then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:UnCloakEffect() 

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CloakWhenNoEnemies() 
	if self.Cloaked == false and self.SearchingLocker == false and self.HasPower == true and CurTime() > self.CloakCD and !self:HasEnemy() and !self:IsPossessed() then
	self:StartCloakCode()
	end
	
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
	return self.IsCloaking
end

-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self.CloakCD = CurTime() + 4
	self:Custom_PlaySequence("DestroyWall",1)
	self:DBDFPV_ForcePlayerLook(3,true,true)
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
	self:EmitSound("dbd/trapper/arm"..math.random(1,3)..".mp3",80,100)
	self:EmitSound("dbd/wraith/boneclick"..math.random(1,3)..".mp3",75,math.random(90,110))
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	local cd = math.Round(self.CloakCD-CurTime(),0)
	self.CloakCD = CurTime() + cd + 2
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:EndMeleeAttack()
	self:WeaponSwingEffect()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/wraith/weapon_swing"..math.random(1,3)..".mp3",75,math.random(90,110))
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
function ENT:CancelMeleePossessor()
	if IsValid(self:GetPossessor()) then
	
	local ply = self:GetPossessor()
	
	if self.IsMeleeAttacking == true and !ply:KeyDown(IN_ATTACK) and CurTime() > self.MeleeDamageCD then
		self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:EndMeleeAttack()
	self:WeaponSwingEffect()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/wraith/weapon_swing"..math.random(1,3)..".mp3",75,math.random(90,110))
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

	self:WeaponSwingEffect()
	self:DoPropDamage()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.CloakCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/wraith/weapon_swing"..math.random(1,3)..".mp3",85,math.random(90,110))
	self.RunSpeed = self.MeleeHitCrawlSpeed or 45
	self.WalkSpeed = self.MeleeHitCrawlSpeed or 45
	self:EndMeleeAttack()
	self:DBDFPV_ForcePlayerLook(cds, true, true)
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
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/wraith/impact"..math.random(1,3)..".mp3",80,100)
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	self:StunSoundCode()
	self.CloakCD = CurTime() + 2
	self:DBDFPV_ForcePlayerLook(2,true,true)
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/wraith/stun"..math.random(1,3)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/wraith/stun"..math.random(4,6)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed()
	if !self.Cloaked then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	end

	if IsValid(self.FPVBase) then
	self:CycleViewPresets()
	end
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetFOV(0)
end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	self:DBDFPV_HandlePlayerFOV()
	-- NOTE: DBDFPV_CusViewPos is intentionally NOT called here anymore.
	-- Positioning the cusview entity server-side fought with the client-side
	-- PreRender positioning + network interpolation and caused the melee
	-- hit camera jitter. The camera now reads the FPV attachment directly
	-- in GetPossessorPos (client realm), so server-side positioning is both
	-- unnecessary and harmful.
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
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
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
function ENT:Custom_OnTookDamage()
	
end
------------------------------------------------
function ENT:OnTakeDamage(dmg)
    self:SpotEntity(dmg:GetAttacker())
	
	if self.Cloaked == true then return 0 end
end
------------------------------------------------
 function ENT:OnLastEnemy(ent)
	self.CloakCD = CurTime() + 4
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

	if veh:VisibleVec(self:GetPos()) == true then
		self.CloakCD = CurTime() + 6
		self:HuntPlayerLockerVisible(ent,veh)
		
		else
		self.CloakCD = CurTime() + 6
		self:HuntPlayerLockerGuess(ent,veh)
		end
		
	end
	
	if !self:IsPossessed() then
	self.CloakCD = CurTime() + math.random(1,2)
	end
	
end

------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)
