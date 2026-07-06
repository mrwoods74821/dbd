if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Misc --
ENT.PrintName = "The Oni"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/oni_skin1.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDONI"}

-- FPV Model --
ENT.UseFPVBase = true

ENT.FPVBase = nil
ENT.FPVMerge = nil
ENT.FPVWep = nil
ENT.FPVObject = nil
ENT.FPVCusView = nil
ENT.FPVAction = false

ENT.MoriTongue = nil

ENT.CusFOV = 75
ENT.OGFOV = 75

-- Power --
ENT.StickEnt = nil
ENT.DisplayCD = 0
ENT.Transformed = false
ENT.ChargingMelee = false
ENT.DMeleeReady = false
ENT.ChargingCharge = false
ENT.ChargeReady = false
ENT.IsCharging = false
ENT.IsAbsorbing = false
ENT.AbsorbNext = 0
ENT.MHelperCD = 0
ENT.AbsorbCD = 0
ENT.MHelperTokens = 0

ENT.AIAbsorbChance = 2
ENT.AIAbsorbDuration = 5
ENT.AIAbsorbCooldown = 5
ENT.AIAbsorbChanceCD = 0
ENT.AIAbsorbRange = 300
ENT.BloodOrbChargesGain = 10
ENT.DemonDashYawRate = 30

ENT.TransformCD = 0
ENT.UnTransformCD = 0
ENT.CloseRangeCD = 0
ENT.PowerDuration = 60
ENT.PosDurMsg = 0
ENT.PosDurMsgCD = 0
ENT.EndDemonCD = 0
ENT.AIUsePowerDist = 6000
ENT.TransformRate = 1
ENT.DeactivateRate = 1
ENT.TMoveSpeed = 30

ENT.PowerMeleeCD = 0

ENT.BloodCharges = 0
ENT.MaxBloodCharges = 100
ENT.BloodMeleeAdd = 50

ENT.BloodGainRate = 1
ENT.BloodGainCD = 0
ENT.BloodGainAmount = 5

ENT.PEffectCD = 0
ENT.FEffectCD = 0

ENT.DMeleeTime = 0
ENT.DMeleeDMGAdd = 50
ENT.DemonMeleeCD = 0
ENT.AIStartDMeleeDist = 200
ENT.DMeleeChargeRate = 1.5
ENT.DashChargeRate = 1
ENT.DMeleeMoveMulti = 1.5
ENT.ChargeMoveMulti = 2
ENT.DemonMoveMulti = 1.1
ENT.DemonMissCD = 0
ENT.DemonLungeTime = 2
ENT.DemonMeleeDist = 75
ENT.ChargeStartTime = 0
ENT.AICancelDashCD = 0
ENT.AIMaxDashTime = 10
ENT.AIForceEndDashCD = 0
ENT.ChargeCancelCD = 0
ENT.CancelDashActive = false


ENT.BloodAbsorbSlow = 100

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

-- Sounds --
ENT.StepSoundLevel = 85
ENT.StepLevelAdd = 0
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 80
ENT.BreathVol = 0.8
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ScreamSet = 1
ENT.ScreamSoundCD = 0
ENT.ScreamSound = nil

ENT.ChargeSet = 1
ENT.ChargeSoundCD = 0
ENT.ChargeSound = nil

ENT.GruntSet = 1
ENT.GruntSoundCD = 0
ENT.GruntSound = nil

ENT.ImpactSoundCD = 0

ENT.FullChargePlayed = false

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 15, 40),
    distance = 100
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
------------------------------------------------
function ENT:GetPossessorPos(tr) 
	local pcam = self:GetNWEntity('DBDKiller_ViewCam',nil)
	local viewent = self:GetNW2Entity('DBDOffice_ViewEnt',nil)
	local cusview = self:GetNWEntity('DBDNB_CusViewEnt',nil)

	if IsValid(pcam) then ----- if the killers Viewcam is active then use the viewcam
	return pcam:GetPos(),pcam:GetAngles()
	end

	if IsValid(cusview) then ----- if the killers FPV Force Cam is active then use the viewcam
	return cusview:GetPos(),cusview:GetAngles()
	end

	if !IsValid(pcam) and !IsValid(cusview) then ------- if not then do regular view
	if IsValid(self.FPVBase) then
	local attachment = self.FPVBase:LookupAttachment("CamDetails")
	local att = self.FPVBase:GetAttachment(attachment)
	return att.Pos, self:GetPossessor():EyeAngles()
	else
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DBDDecideFPVFollowHead()
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) and !IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return false else return true end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DecideViewOffsetDBDCustom(view)
	if IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)) then 
		if IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil)) then return Vector(5,-5,-6) end

		if !IsValid(IsValid(self:GetNWEntity('DBDNB_CusViewEnt',nil))) then
		return Vector(9,-1,31)
	end
	else
		if self:CurrentViewPreset() == 1 then
		return Vector(0,0,0)
		else
		return view.offset or Vector(0,0,0)
		end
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
	if self:IsPossessed() and IsValid(self:GetNW2Entity('DBDNB_FPVBase_Fnd'))  and self:CurrentViewPreset() == 2  then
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

		timer.Simple(dur - 0.01,function()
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
function ENT:SetFPVSkin(num)

	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetSkin(num)

	timer.Simple(0.1,function() if IsValid(self) and IsValid(self.FPVMerge) then 
    for k, v in pairs(self:GetBodyGroups()) do
        self.FPVMerge:SetBodygroup(v.id, self:GetBodygroup(v.id))
    end
	end end)

	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetupFPVBase()
	--- FPV Model ---
	if self.UseFPVBase == true then
	self.FPVBase = ents.Create("prop_dbdfpv")
	self:DeleteOnRemove(self.FPVBase)
	self.FPVBase:SetModel("models/dbd/fpvmdls/oni_fpv.mdl")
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

	--- FPV Object ---
	self.FPVObject = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVObject)
	self:DeleteOnRemove(self.FPVObject)
	self.FPVObject:SetParent(self.FPVBase)
	self.FPVObject:AddEffects( EF_BONEMERGE )
	self.FPVObject:SetAngles(self.FPVBase:GetAngles())
	self.FPVObject:SetPos(self.FPVBase:GetPos())

	self.FPVObject:SetModel("models/dbd/wepmodels/oni_kanabo1.mdl")
	
	
	end
end

if SERVER then


------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self.CloseRangeCD = CurTime() + math.random(3,8)
	self.ScreamSet = math.random(1,3)
	self.ChargeSet = math.random(1,3)
	self.BloodGainCD = CurTime() + 1
	self:SetupFPVBase()
	---------- Weapon ---------
	
	self.WeaponEnt = ents.Create("prop_dynamic")

	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/oni_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	
	self.StickEnt = ents.Create("prop_dynamic")
	
	self.StickEnt:SetModel("models/dbd/wepmodels/oni_kanabo1.mdl")
	self.StickEnt:SetParent(self)
	self.StickEnt:AddEffects(EF_BONEMERGE)
	self.StickEnt:SetPos(self:GetPos())
	self.StickEnt:SetNoDraw(true)

	------- Mask ---------

	self.MaskModel = ents.Create("prop_dynamic")

	
	self.MaskModel:SetModel("models/dbd/dbd_oni_mask1.mdl")
	self.MaskModel:SetParent(self)
	self.MaskModel:AddEffects(EF_BONEMERGE)
	self.MaskModel:SetPos(self:GetPos())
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_oni_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_oni_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_oni_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_oni_speed", 1 )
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
	
	self.BloodGainRate = Creator:GetInfoNum( "dbd_oni_bloodregenrate", 1 )
	self.BloodGainAmount = Creator:GetInfoNum( "dbd_oni_bloodregenamount", 1 )
	self.BloodMeleeAdd = Creator:GetInfoNum( "dbd_oni_bloodmeleeadd", 1 )
	self.MaxBloodCharges = Creator:GetInfoNum( "dbd_oni_maxbloodchargesnew", 1 )
	
	self.AIAbsorbChance = Creator:GetInfoNum( "dbd_oni_aiabsorb_chance", 1 )
	self.AIAbsorbDuration = Creator:GetInfoNum( "dbd_oni_aiabsorb_duration", 1 )
	self.AIAbsorbCooldown = Creator:GetInfoNum( "dbd_oni_aiabsorb_cooldown", 1 )
	self.AIAbsorbRange = Creator:GetInfoNum( "dbd_oni_aiabsorb_range", 1 )
	
	self.PowerDuration = Creator:GetInfoNum( "dbd_oni_demonduration", 1 )
	self.TransformRate = Creator:GetInfoNum( "dbd_oni_transformrate", 1 )
	self.DeactivateRate = Creator:GetInfoNum( "dbd_oni_untransformrate", 1 )
	self.DemonMoveMulti = Creator:GetInfoNum( "dbd_oni_demonmovemulti", 1 )
	self.ChargeMoveMulti = Creator:GetInfoNum( "dbd_oni_dashmovemulti", 1 )
	self.DMeleeMoveMulti = Creator:GetInfoNum( "dbd_oni_demonmeleemovemulti", 1 )
	self.DashChargeRate = Creator:GetInfoNum( "dbd_oni_demondashchargerate", 1 )
	self.DMeleeChargeRate = Creator:GetInfoNum( "dbd_oni_demonmeleechargerate", 1 )
	self.DMeleeDMGAdd = Creator:GetInfoNum( "dbd_oni_kanabodamageadd", 1 )

	self.TMoveSpeed = Creator:GetInfoNum( "dbd_oni_tmovespeed", 1 )

	self.BloodAbsorbSlow = Creator:GetInfoNum( "dbd_oni_bloodabsorbslow", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_oni_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_oni_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	if IsValid(self.FPVMerge) then
	self.FPVMerge:SetModel(self:GetModel())

	timer.Simple(0.5,function() if IsValid(self) and IsValid(self.FPVMerge) then
    for k, v in pairs(self:GetBodyGroups()) do
        self.FPVMerge:SetBodygroup(v.id, self:GetBodygroup(v.id))
    end	
	end end)
	end
	
	self.AIAbsorbChance = Creator:GetInfoNum("dbd_oni_aiabsorb_chance", 2)
	self.AIAbsorbDuration = Creator:GetInfoNum("dbd_oni_aiabsorb_duration", 5)
	self.AIAbsorbCooldown = Creator:GetInfoNum("dbd_oni_aiabsorb_cooldown", 5)
	self.AIAbsorbRange = Creator:GetInfoNum("dbd_oni_aiabsorb_range", 300)
	self.BloodOrbChargesGain = Creator:GetInfoNum("dbd_oni_bloodorb_charges", 10)
	self.DemonDashYawRate = Creator:GetInfoNum("dbd_oni_dash_yawrate", 30) + 75
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_oni_randomc", 1 ) == 0 then

		self:SetModel(Creator:GetInfo( "dbd_oni_skin", 1 ))
		self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_oni_weapon", 1 ))
		self.MaskModel:SetModel(Creator:GetInfo( "dbd_oni_mask", 1 ))
		else 

		self:SetModel("models/dbd/oni_skin"..math.random(1,7)..".mdl")
		self.WeaponEnt:SetModel("models/dbd/wepmodels/oni_wep"..math.random(1,8)..".mdl")
		self.MaskModel:SetModel("models/dbd/dbd_oni_mask"..math.random(1,7)..".mdl")
		end

	if IsValid(self.FPVWep) and IsValid(self.WeaponEnt) then
		self.FPVWep:SetModel(self.WeaponEnt:GetModel())
	end

			self:SetCollisionBounds(
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
			)

	self:SetCollisionBounds(
		Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
		Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
	)
end
----------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
		self:EmitSound("dbd/oni/footstep_base_"..math.random(1,11)..".mp3",75,100)
		if self.IsCharging then
		self:EmitSound("dbd/oni/run"..math.random(1,4)..".mp3",math.min(100,self.StepSoundLevel + self.StepLevelAdd),math.random(98,102))
		else
		self:EmitSound("dbd/oni/footstep"..math.random(1,6)..".mp3",70,math.random(90,110))
		end
		self:EmitSound("dbd/shared/add_heavy_"..math.random(1,9)..".mp3",75,100)
    end
	
    if event == "DBD.Absorb" then
		self:SetNW2Bool('DBDOni_DoFPVBloodParticles',true)
        ParticleEffectAttach( "oni_bloodparticle", 4, self, 3 )
		self:EmitSound("dbd/oni/bloodcrush1.mp3",75,math.random(110,133))
		timer.Simple(0.5,function() if IsValid(self) then self:SetNW2Bool('DBDOni_DoFPVBloodParticles',false) end end)
    end
	
    if event == "DBD.SwapWep" then
	   self.WeaponEnt:SetNoDraw(true)
       self:SetBodygroup(2,1)
	   self.StickEnt:SetNoDraw(false)
    end
	
    if event == "DBD.SwapBack" then
	   self.WeaponEnt:SetNoDraw(false)
       self:SetBodygroup(2,0)
	   self.StickEnt:SetNoDraw(true)
    end	
	
    if event == "DBD.KonaboImpact" then


	self:KonaboDamage()
	self:DoPropDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	self:EmitSound("dbd/oni/kanabo_impact_"..math.random(1,5)..".mp3",150,math.random(95,105))
    end	
	
    if event == "DBD.KatanaSwing" then
	self:EmitSound("dbd/oni/wipeswing"..math.random(1,3)..".mp3",75,math.random(95,105))
	self:WeaponSwingEffect()
    end	

    if event == "DBD.MissGrunt" then
		self:DoChargeSound()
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

	if event == "DBDMori.HideKanabo" then
	self.StickEnt:SetNoDraw(true)
	end

	if event == "DBDMori.HideWep" then
	self.WeaponEnt:SetNoDraw(true)
	end

	if event == "DBDMori.ShowKanabo" then
	self.StickEnt:SetNoDraw(false)
	end

	if event == "DBDMori.ShowWep" then
	self.WeaponEnt:SetNoDraw(false)
	end

	if event == "DBDMori.HideKanaboCond" then
		if !self.Transformed then
		self.StickEnt:SetNoDraw(true)
		end
	end

	if event == "DBDMori.ShowWepCond" then
		if !self.Transformed then
		self.WeaponEnt:SetNoDraw(false)
		end
	end

	if event == "DBDMori.InitKatanaImpact" then
	self:EmitSound("dbd/oni/blunt_impact_"..math.random(1,8)..".mp3",90,100)
	self:EmitSound("dbd/oni/swing"..math.random(1,3)..".mp3",90,100)
	end

	if event == "DBDMori.BloodSplatter" then
		timer.Create("DBDOni_DoBloodSplatter_"..self:EntIndex(),0.12,17,function() if IsValid(self) and self.PerformingMori then self:DoMoriBloodSpurtSurv() end end)

	end

	if event == "DBDMori.TonguePullout" then
		timer.Create("DBDOni_DoBloodSplatterTongue_"..self:EntIndex(),0.12,17,function() if IsValid(self) and self.PerformingMori then self:DoMoriBloodSpurtTongue() end end)
	end

	if event == "DBDMori.KanaboImpact" then
		self:EmitSound("dbd/oni/kanabo_impact_"..math.random(1,5)..".mp3",100,math.random(95,105))
		self:EmitSound("dbd/oni/bone_crack_"..math.random(1,7)..".mp3",80,math.random(95,105))
		timer.Create("DBDOni_DoBloodSplatterKanabo_"..self:EntIndex(),0.06,3,function() if IsValid(self) and self.PerformingMori then self:DoMoriBloodSpurtKanabo() end end)
	end

	if event == "DBDMori.BloodSquish" then
	self:EmitSound("dbd/oni/blood_squish_"..math.random(1,4)..".mp3",100,math.random(102,112))
	end

	if event == "DBDMori.Grunt" then
	self:DoChargeSound()
	end

	if event == "DBDMori.ShowTongue" then
		if IsValid(self.MoriTongue) then
		self.MoriTongue:SetRenderMode(RENDERMODE_TRANSCOLOR)
		end
	end

	if event == "DBDMori.DeleteTongue" then
		if IsValid(self.MoriTongue) then
		self.MoriTongue:Remove()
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
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriBloodSpurtTongue()
	local attachname = self:LookupAttachment("TongueBlood")
	local att = self:GetAttachment(attachname)
	local effectdata = EffectData()
	effectdata:SetOrigin( att.Pos )
	effectdata:SetFlags(3)
	effectdata:SetScale(6)
	util.Effect( "BloodImpact", effectdata )
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoMoriBloodSpurtKanabo()
	local attachname = self:LookupAttachment("KanaboImpact")
	local att = self:GetAttachment(attachname)
	local effectdata = EffectData()
	effectdata:SetOrigin( att.Pos )
	effectdata:SetFlags(3)
	effectdata:SetScale(6)
	util.Effect( "BloodImpact", effectdata )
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
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end
------------------------------------------------   
function ENT:CreateMoriTongue()
	self.MoriTongue = ents.Create("prop_dynamic")
	local tongue = self.MoriTongue
	self:DeleteOnRemove(tongue)
	tongue:SetModel("models/dbd/wepmodels/oni_morimeat.mdl")
	tongue:SetPos(self:GetPos() )
	tongue:SetAngles(self:GetAngles())
	tongue:SetOwner(self)
	tongue:SetRenderMode(RENDERMODE_NONE)
	timer.Simple(0.1,function() if IsValid(self.MoriTongue) then
	tongue:ResetSequence(1)
	tongue:SetSequence(1)

	
	end end)

timer.Create("DBDOni_TonguePosAdjust_"..self:EntIndex(),0.1,10,function() if IsValid(self) and self.PerformingMori and IsValid(self.MoriTongue) then self.MoriTongue:SetPos(self:GetPos()) self.MoriTongue:SetAngles(self:GetAngles()) end end)
end
------------------------------------------------   
function ENT:PerformMori(moritarget)
	if self.ChargeReady or self.ChargingCharge or self.ChargingMelee or CurTime() < self.OpenCD then return end
	self:CreateMoriTongue()
	---------- variables -----------------
	local moriname = "MoriK18"
	local kseq = self:LookupSequence("Mori")
	local kdur = self:SequenceDuration(kseq) or 1
	local attn = self:LookupAttachment("Mori")
	local attach = self:GetAttachment(attn)
	local seq = moritarget:LookupSequence(moriname)
	local pos = self:GetPos()
	local ang = self:GetAngles()
	self.PerformingMori = true
	self.MoriCD = CurTime() + kdur + 0.5
	self.UnTransformCD = CurTime() + kdur + 0.5
	self:SetNWBool('DBD_Undetectable',true)
	self:SetNWBool('DBD_NoChase',true)	
	self:SetNWBool('DBD_NoChase',true)
	self:SetNWBool('DBD_NoStain',true)
	self:SetGodMode(true)
	self:CreatePCam()
	self.EndDemonCD = CurTime() + math.Round(self.EndDemonCD-CurTime(),0) + 1
	self:RemoveIdleGestureTemp(kdur + 2)
	self:SetNWEntity('DBDKiller_ViewCam',self.PCam)
	moritarget:SetNWEntity('DBDKiller_ViewCam',self.PCam)
	timer.Simple(kdur,function() if IsValid(self) and self.Transformed then self.WeaponEnt:SetNoDraw(true) self.StickEnt:SetNoDraw(false) end end)
	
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
				timer.Simple(kdur,function()
					if IsValid(base) then base:Remove() end
				end)

				timer.Simple(kdur,function()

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
			moritarget:DoMori("MoriK18")
			end

		end end)
end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.TransformCD = CurTime() + num + 1
	self.PowerMeleeCD = CurTime() + num + 1
	self.AimCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
	self.DemonMeleeCD = CurTime() + num + 1
	self.PowerMeleeCD = CurTime() + num +1
end
------------------------------------------------
function ENT:Custom_LockerOpen()
	self:RemoveIdleGestureTemp(4)
	self:DBDFPV_ForcePlayerLook(3,true,true)
end
------------------------------------------------
function ENT:PowerCooldown()
	return self.TransformCD
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	self:Custom_StopSound(self.BreathSound)
	
	self.BreathSet = 2

	if self.Transformed then
		self.BreathSound = CreateSound( self, "dbd/oni/state_crazy_in_"..math.random(1,9)..".mp3" )
		self.BreathCD = CurTime() + 2
	else
		self.BreathCD = CurTime() + math.random(2,3)
		self.BreathSound = CreateSound( self, "dbd/oni/state_normal_in_"..math.random(1,9)..".mp3" )
	end

	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(1,100)
	
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self:Custom_StopSound(self.BreathSound)

	if self.Transformed then
		self.BreathSound = CreateSound( self, "dbd/oni/state_crazy_out_"..math.random(1,10)..".mp3" )
	else
		self.BreathSound = CreateSound( self, "dbd/oni/state_normal_out_"..math.random(1,10)..".mp3" )
	end

	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	self.BreathSound:PlayEx(1,100)
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	
	end
	end
end
------------------------------------------------    
function ENT:DoScreamSound()
	if self.ScreamSet == 1 and CurTime() > self.ScreamSoundCD then
	self:Custom_StopSound(self.ScreamSound)
	self.ScreamSoundCD = CurTime() + 1
	self.ScreamSet = 2
	self.ScreamSound = CreateSound( self, "dbd/oni/scream"..math.random(1,2)..".mp3" )
	self.ScreamSound:SetSoundLevel(150)
	self.ScreamSound:PlayEx(1,100)
	end
	
	if self.ScreamSet == 2 and CurTime() > self.ScreamSoundCD then
	self:Custom_StopSound(self.ScreamSound)
	self.ScreamSoundCD = CurTime() + 1
	self.ScreamSet = 3
	self.ScreamSound = CreateSound( self, "dbd/oni/scream"..math.random(3,4)..".mp3" )
	self.ScreamSound:SetSoundLevel(150)
	self.ScreamSound:PlayEx(1,100)
	end
	
	if self.ScreamSet == 3 and CurTime() > self.ScreamSoundCD then
	self:Custom_StopSound(self.ScreamSound)
	self.ScreamSoundCD = CurTime() + 1
	self.ScreamSet = 1
	self.ScreamSound = CreateSound( self, "dbd/oni/scream"..math.random(5,6)..".mp3" )
	self.ScreamSound:SetSoundLevel(150)
	self.ScreamSound:PlayEx(1,100)
	end
	
	
end
------------------------------------------------    
function ENT:DoChargeSound()
	if self.ChargeSet == 1 and CurTime() > self.ChargeSoundCD then
	self:Custom_StopSound(self.ChargeSound)
	self.ChargeSoundCD = CurTime() + 0.5
	self.ChargeSet = 2
	self.ChargeSound = CreateSound( self, "dbd/oni/charge"..math.random(1,2)..".mp3" )
	self.ChargeSound:SetSoundLevel(150)
	self.ChargeSound:PlayEx(1,100)
	end
	
	if self.ChargeSet == 2 and CurTime() > self.ChargeSoundCD then
	self:Custom_StopSound(self.ChargeSound)
	self.ChargeSoundCD = CurTime() + 0.5
	self.ChargeSet = 3
	self.ChargeSound = CreateSound( self, "dbd/oni/charge"..math.random(3,4)..".mp3" )
	self.ChargeSound:SetSoundLevel(150)
	self.ChargeSound:PlayEx(1,100)
	end
	
	if self.ChargeSet == 3 and CurTime() > self.ChargeSoundCD then
	self:Custom_StopSound(self.ChargeSound)
	self.ChargeSoundCD = CurTime() + 0.5
	self.ChargeSet = 1
	self.ChargeSound = CreateSound( self, "dbd/oni/charge"..math.random(5,6)..".mp3" )
	self.ChargeSound:SetSoundLevel(150)
	self.ChargeSound:PlayEx(1,100)
	end
end
------------------------------------------------    
function ENT:DoGruntSound()

	if self.GruntSet == 1 and CurTime() > self.GruntSoundCD then
	self:Custom_StopSound(self.GruntSound)
	self.GruntSoundCD = CurTime() + 2
	self.GruntSet = 2
	self.GruntSound = CreateSound( self, "dbd/oni/swinggrunt"..math.random(1,2)..".mp3" )
	self.GruntSound:SetSoundLevel(150)
	self.GruntSound:PlayEx(1,100)
	end
	
	if self.GruntSet == 2 and CurTime() > self.GruntSoundCD then
	self:Custom_StopSound(self.GruntSound)
	self.GruntSoundCD = CurTime() + 2
	self.GruntSet = 3
	self.GruntSound = CreateSound( self, "dbd/oni/swinggrunt"..math.random(3,4)..".mp3" )
	self.GruntSound:SetSoundLevel(150)
	self.GruntSound:PlayEx(1,100)
	end
	
	if self.GruntSet == 3 and CurTime() > self.GruntSoundCD then
	self:Custom_StopSound(self.GruntSound)
	self.GruntSoundCD = CurTime() + 2
	self.GruntSet = 1
	self.GruntSound = CreateSound( self, "dbd/oni/swinggrunt"..math.random(5,6)..".mp3" )
	self.GruntSound:SetSoundLevel(150)
	self.GruntSound:PlayEx(1,100)
	end

end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	self:ForcePosMovement()
	self:PassiveEffects()
	self:BloodAbsorbThink()
	self:DBDFPV_HandlePlayerFOV()
	self:OniChargeMoveHelper()
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*71
	local trace = self:DrG_TraceLine(self:GetAimVector()*55,{start = pos})
	local trace2 = self:PossessorTrace()
	
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()
	self:AimAt(trace2.HitPos + self:GetAimVector()*33)
	
	end
	
	if !self:IsPossessed() then
	 
	self:AimAt(trace.HitPos)
	
	end
end
------------------------------------------------   
function ENT:OniChargeMoveHelper()
	if self.ChargeReady and CurTime() >  self.MHelperCD then

	if self:GetMovement() == Vector(0,0,0) then
	self.MHelperTokens = math.min(65,self.MHelperTokens + 1)

	else

	self.MHelperTokens = 0

	end

	if self.MHelperTokens == 65 then
	self.MHelperCD = CurTime() + 1
	self:SetVelocity(self:GetPos() + self:GetUp()*45 + self:GetForward()*-70)
	self.MHelperTokens = 0
	end

	end
end
------------------------------------------------
function ENT:DBD_StuckDetection()
	if CurTime() > self.StuckUpdateDelay and !self:UsingPower() and !self:IsPossessed() then
		self.StuckUpdateDelay = CurTime() + 0.1

		if self.loco:IsStuck() then
			self.StuckDrainCD = CurTime() + 5
			self.StuckTokens = math.min(22,self.StuckTokens + 1)

			if self.IsCharging then self.StuckUpdateDelay = CurTime() + 5 self.StuckTokens = math.max(0,self.StuckTokens*0.5) self:CancelDash() self.PowerMeleeCD = CurTime() + 4 end
		end

		if self.StuckTokens == 22 then
			self.StuckDrainCD = CurTime() + 5
			self.StuckTokens = 16
			self:Custom_FaceNearestNav()
			self:SetVelocity(self:GetUp()*80 + self:GetForward()*350)
			self:SetCollisionGroup(COLLISION_GROUP_IN_VEHICLE)
			self:SetSolid(SOLID_NONE)
			self:SetSolidMask(MASK_ALL)

			timer.Simple(0.1,function() if IsValid(self) then 
			self:SetCollisionGroup(9)
			self:SetSolid(2)
			self:SetSolidMask(33701899)
			
			end end)
			self.loco:ClearStuck()

		end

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
function ENT:DBD_PersonalNV()
	if self:CurrentViewPreset() == 2 and !self.PerformingMori then
	self:SetNWBool('DBDNB_InFirstPerson',true)
	else
	self:SetNWBool('DBDNB_InFirstPerson',false)
	end

	----- status -----
	
	self:SetNWBool('DBDOni_Demon',self.Transformed)
	self:SetNWBool('DBDOni_DMeleeReady',self.DMeleeReady)
	self:SetNWBool('DBDOni_DMeleeCharging',self.ChargingMelee)
	self:SetNWBool('DBDOni_DashReady',self.ChargeReady)
	self:SetNWBool('DBDOni_DashCharging',self.ChargingCharge)
	self:SetNWBool('DBDOni_Dashing',self.IsCharging)
	self:SetNWInt('DBDOni_Charges',self.BloodCharges)
	self:SetNWInt('DBDOni_MaxCharges',self.MaxBloodCharges)
	self:SetNWInt('DBDOni_DispCD',self.DisplayCD)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)
	----------- Demon Duration--------------
	local cd = math.Round(self.EndDemonCD-CurTime(),0)
	self:SetNWInt('DBDOni_DemonDur',cd)

end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:PassiveBloodGain()
	self:ReaddIdleGestureCode()
	self:PrepareTransformation()
	self:PrepareDemonMelee()
	self:PrepareDemonDash()
	self:DoDemonMeleeSwing()
	self:DoDemonMiss()
	self:AICancelDash()
	self:DemonEnd()
	self:PossessorPower()
	self:FullChargeAlert()
	self:AIDemonDashMovement()
	self:CancelDemonDashOnMiss()

	-- AI Blood Orb Absorption
	if CurTime() > self.AIAbsorbChanceCD and not self.IsAbsorbing and self.Transformed == false and not self:IsMeleeBusy() then
		self:AICheckBloodOrbs()
	end

	---------- PCam Positioning -------------
	if IsValid(self.PCam) and self.PerformingMori then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(-15,-90,-90))
	self.PCam:SetParent(self,attachment)

	end


	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
-----------------------------------
function ENT:FootstepSurfaceCode()
end

----- Power Setup ------
----------------------------------------------------------------
function ENT:KonaboDamage()

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange*0.8)) do 
	
	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	
	local dmgk = DamageInfo()

	dmgk:SetDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	dmgk:SetAttacker(self)
	dmgk:SetDamageType(DMG_SLASH)
	dmgk:SetInflictor(self)
	v:TakeDamageInfo(dmgk)	
	self:DoImpactSound()
	
	-- Try to spawn blood orbs from the victim
	self:TrySpawnBloodOrbs(v)
	end
	end
	end


end
------------------------------------------------
function ENT:CancelDemonDashOnMiss(enemy)
    local enemy = self:GetEnemy()
    if self.IsCharging and self:HasEnemy() then
        if enemy:GetPos():DistToSqr(self:GetPos()) < 300 * 100 and CurTime() > self.ChargeCancelCD and not self.CancelDashActive then
            self.ChargeCancelCD = CurTime() + 1
            self.CancelDashActive = true
            timer.Simple(1, function()
                if IsValid(self) and self.IsCharging then
                    self:CancelDash()
                end
                if IsValid(self) then
                    self.CancelDashActive = false
                end
            end)
        end
    else
        self.CancelDashActive = false
    end
end
-----------------------------------------------
function ENT:FullChargeAlert()
	if self.FullChargePlayed == false and self.Transformed == false and self.BloodCharges == self.MaxBloodCharges then
		self.FullChargePlayed = true
		self:EmitSound("dbd/oni/fullcharge.mp3",0,math.random(100,100))
	end
end
------------------------------------------------   
function ENT:ForcePosMovement()
	if self:IsPossessed() and self.ChargeReady == true then
		local ply = self:GetPossessor()
		
		-- Get the model's forward and right vectors
		local forward = self:GetForward()
		local right = self:GetRight()
		
		-- Primary forward movement (always move forward during dash)
		local moveDir = forward * 100
		
		-- Add slight strafe component (only 15% strength compared to forward)
		local strafeStrength = 0.15
		if ply:KeyDown(IN_MOVELEFT) then
			moveDir = moveDir - right * (100 * strafeStrength)
		end
		if ply:KeyDown(IN_MOVERIGHT) then
			moveDir = moveDir + right * (100 * strafeStrength)
		end
		
		-- Allow back input to slow down (50% reverse speed)
		if ply:KeyDown(IN_BACK) and not ply:KeyDown(IN_FORWARD) then
			moveDir = forward * -50
		end
		
		-- Apply movement
		local targetPos = self:GetPos() + moveDir
		self:Approach(targetPos)
		
		self:PossessionMoveForward()
	end
	
	if self.Transformed == true and CurTime() > self.PosDurMsgCD then
		self.PosDurMsgCD = CurTime() + 1
		self.PosDurMsg = math.max(0,self.PosDurMsg - 1)
	end
end
------------------------------------------------
function ENT:PossessorPower() ---- lot of ifs
	if self:IsPossessed() and !self.PerformingMori then
	local ply = self:GetPossessor()

	-- Handle possessor RMB toggle for Blood Absorb (edge detect)
	if not self._PrevPossAttack2Pressed then self._PrevPossAttack2Pressed = false end
	local down = ply:KeyDown(IN_ATTACK2)
	if down and not self._PrevPossAttack2Pressed then
		if self.IsAbsorbing then
			-- Always allow stopping absorption
			self:BloodAbsorbStop()
		elseif not self.Transformed and self.BloodCharges < self.MaxBloodCharges and not self:IsMeleeBusy() and CurTime() > self.AbsorbCD then
			-- Only start absorbing when not transformed, not full, and not busy
			if !self.IsAbsorbing then
			self:BloodAbsorbStart()
			end
		end
	end
	self._PrevPossAttack2Pressed = down

	if !self.PerformingMori and !self.IsAbsorbing and self.Transformed == false and self.BloodCharges == self.MaxBloodCharges and ply:KeyDown(IN_ATTACK2) then
	self:DoTransform()
	end
	----------- Demon Melee -----------
	if self.Transformed == true and self.ChargingMelee == false and self.DMeleeReady == false and self.ChargingCharge == false and CurTime() > self.PowerMeleeCD and ply:KeyDown(IN_ATTACK) then
	self:ChargeDemonMelee()
	end
	if self.Transformed == true and self.DMeleeReady == true and !ply:KeyDown(IN_ATTACK) then
	self:DecidePosHit()
	end
	if self.Transformed == true and self.DMeleeReady == true and CurTime() > self.DemonMissCD then
	self:DecidePosHit()
	end
	
	-------------- Demon Dash -------------
	if self.Transformed == true and self.ChargingMelee == false and self.DMeleeReady == false and self.ChargingCharge == false and CurTime() > self.PowerMeleeCD and ply:KeyDown(IN_ATTACK2) then
	self:ChargeDemonDash()
	end	
	if self.Transformed == true and self.ChargeReady == true and !ply:KeyDown(IN_ATTACK2) then
	self:DecidePosHit()
	end	
	end
end
------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsNPC() || ent:IsPlayer() || ent:IsNextBot() then
	return true
	else return false
	end
end
------------------------------------------------
function ENT:DecidePosHit()
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*20,self.MeleeAttackRange*1.9)) do 

		local doortbl = {
			prop_door_rotating = true,
			prop_door = true,
			func_door = true,
			func_door_rotating = true }
			
			if doortbl[v:GetClass()] then
				local drprp = ents.Create("prop_physics")
				local cb = v:GetCollisionBounds()*0.5
				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				v:Remove() 
				drprp:Spawn()
				
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				timer.Simple(1,function() if IsValid(drprp) then drprp:Remove() end end)
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				
			
			end

	if self:IsViable(v) and self:Disposition(v) == D_HT then

	self:DoGruntSound()
	self:EmitSound("dbd/oni/kanabo_impact_"..math.random(1,5)..".mp3",150,math.random(95,105))
	local seq = self:LookupSequence("ChargeHit")
	local duration = self:SequenceDuration(seq)/1

	self:DBDFPV_ForcePlayerLook(duration - (duration*0.05),true,true)
	self.MoriCD = CurTime() + duration + 2
	self.PowerMeleeCD = CurTime() + duration + 0.25
	self.DisplayCD = CurTime() + duration + 2
	self.OpenCD = CurTime() + duration + 2
	self:EndDemonMelee()
	self:Custom_PlaySequence("ChargeHit",1)
	
	
	timer.Simple(1,function() if IsValid(self) then 
	self.GruntSoundCD = 0
	self:DoChargeSound()
	
	end end)

	if self.ChargeReady then
	self:EmitSound("dbd/oni/dash_stop.mp3",80,100)
	end
	
	local dmg = DamageInfo()
	self.StunCD = CurTime() + duration
	dmg:SetDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)	
	self:DoPropDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	self:DoImpactSound()
	return
	end
	end
	self:DoGruntSound()
	local seq2 = self:LookupSequence("ChargeMiss")
	local duration2 = self:SequenceDuration(seq2)/1	

	self.MoriCD = CurTime() + duration2 + 2
	if self.ChargeReady then
	self:EmitSound("dbd/oni/dash_stop.mp3",80,100)
	end

	self:DBDFPV_ForcePlayerLook(duration2 - 0.12,true,true)
	self.PowerMeleeCD = CurTime() + duration2 + 1
	
	self:EndDemonMelee()
	self:Custom_PlaySequence("ChargeMiss",1)
	self:DoPropDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	self.StunCD = CurTime() + duration2 + 0.25 

	self.MoriCD = CurTime() + 5
end
------------------------------------------------   
function ENT:DoPropDamage(dmgamnt)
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

	dmgprop:SetDamage(dmgamnt)
	dmgprop:SetAttacker(self)
	dmgprop:SetDamageType(DMG_SLASH)
	dmgprop:SetInflictor(self)
	v:TakeDamageInfo(dmgprop)
	
	end


	end
end
------------------------------------------------
function ENT:AICancelDash()
	if self.ChargeReady == true and CurTime() > self.AIForceEndDashCD and !self:IsPossessed() then
	self:EndDemonMelee()
	local seq = self:LookupSequence("ChargeMiss")
	local duration = self:SequenceDuration(seq)/1
	self:DBDFPV_ForcePlayerLook(duration - (duration*0.1),true,true)	
	self.PowerMeleeCD = CurTime() + duration + 1
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self:Custom_PlaySequence("ChargeMiss",1)

	if self.ChargeReady then
	self:EmitSound("dbd/oni/dash_stop.mp3",80,100)
	end

	end
end
------------------------------------------------
function ENT:CancelDash()
	self:EndDemonMelee()
	local seq = self:LookupSequence("ChargeMiss")
	local duration = self:SequenceDuration(seq)/1
	self:DBDFPV_ForcePlayerLook(duration - (duration*0.1),true,true)	
	self.PowerMeleeCD = CurTime() + duration + 1
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self:Custom_PlaySequence("ChargeMiss",1)

	self:EmitSound("dbd/oni/dash_stop.mp3",100,100)
end
------------------------------------------------
function ENT:AIDemonDashMovement()
	-- When demon dashing, move in the direction the Oni is facing instead of pathfinding
	if self.ChargeReady == true and self.IsCharging == true and !self:IsPossessed() then
		-- Get the forward direction
		local forward = self:GetForward()
		
		-- Calculate target position ahead of current facing direction
		local targetPos = self:GetPos() + forward * 100
		
		-- Use Approach to move forward (prevents gliding)
		self:Approach(targetPos)
		
		-- Face towards enemy while moving, but move forward
		if self:HasEnemy() then
			self:FaceTowards(self:GetEnemy():GetPos())
		end
	end
end
------------------------------------------------
function ENT:IsInRangeOni(Enemy)
	if self:GetPos():Distance(Enemy:GetPos()) < self.AIUsePowerDist then return true end
	
	if CurTime() > self.CloseRangeCD and self:GetPos():Distance(Enemy:GetPos()) < self.AIUsePowerDist then return true end
end
------------------------------------------------   
function ENT:PrepareTransformation() 
	if !self.IsAbsorbing and self.Transformed == false and self:HasEnemy() and self.BloodCharges == self.MaxBloodCharges and !self:IsMeleeBusy() and CurTime() > self.TransformCD then
	local Enemy = self:GetEnemy()
	if self:IsInRangeOni(Enemy) then
	
	self:DoTransform()
	
	
	end
	
	
	end

end
------------------------------------------------   
function ENT:DoTransform() 

	if self.HasPower == false then return end

	ParticleEffectAttach( "oni_explosion", 4, self, 3 )
	
	self:SetPoseParameter("demon_status",1)
	self.EndDemonCD = CurTime() + self.PowerDuration
	self.CanMelee = false
	self.Transformed = true
	self.MoriCD = CurTime() + 5
	self.RunAnimation = ACT_IDLE_ANGRY
	self.WalkAnimation = ACT_IDLE_ANGRY
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.RunAnimRate = 0.1
	self.RunSpeed = self.TMoveSpeed
	self.WalkSpeed = self.TMoveSpeed
	self.WalkAnimRate = 0.1
	self:SetSkin(1)
	self:SetFPVSkin(1)
	self:StopCustomSounds()
	self.BreathCD = CurTime() + 2
	self:DoScreamSound()
	self.BreathSoundLevel = 100
	self.BreathVol = 2
	self.StepLevelAdd = 20
	self:EmitSound("dbd/oni/ragestart"..math.random(1,2)..".mp3",100,100)
	timer.Simple(0.1,function() if IsValid(self) then self:EmitSound("dbd/oni/transform_echo_"..math.random(1,3)..".mp3",0,100) end end)
	local seq = self:LookupSequence("Activate")
	local duration = self:SequenceDuration(seq)/self.TransformRate
	self:DBDFPV_ForcePlayerLook(duration,true,true)
	self:RemoveIdleGestureTemp(duration)
	self.StunCD = CurTime() + duration
	self.MeleeCD = CurTime() + duration
	self.PowerMeleeCD = CurTime() + duration
	self:PlaySequence("Activate",1 * self.TransformRate)
	self.WeaponEnt:SetNoDraw(true)
	self:PlayFPVGesture(ACT_SPECIAL_ATTACK1)
	--- Model Changes ---

	--- Main Body ---
	local mainbg = self:FindBodygroupByName("armor_acc")
	self:SetSkin(1)
	self:SetFPVSkin(1)
	self:SetBodygroup(mainbg,1)

	-- Mask Model --
	if IsValid(self.MaskModel) then
	local maskbg = self.MaskModel:FindBodygroupByName("Tacc")
	self.MaskModel:SetSkin(1)
	self.MaskModel:SetBodygroup(maskbg,1)
	end

	---------------------

	timer.Simple(duration,function() if IsValid(self) then
	self.RunAnimRate = 1*self.DemonMoveMulti
	self.RunSpeed = self.DefaultRunSpeed*self.DemonMoveMulti
	self.RunAnimation = ACT_RUN_STIMULATED
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.WalkAnimRate = 1*self.DemonMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DemonMoveMulti
	self.WalkAnimation = ACT_RUN_STIMULATED
	
	end end)
end
------------------------------------------------   
function ENT:DemonEnd()
	if !self.PerformingMori and self.Transformed == true and CurTime() > self.EndDemonCD and CurTime() > self.UnTransformCD then
	self:EndDemonMelee()
	self:SetPoseParameter("demon_status",0)
	self:EmitSound("dbd/oni/power_end.mp3",0,100)
	self.BloodGainCD = CurTime() + 1
	self.MeleeCD = CurTime() + 3
	self.MoriCD = CurTime() + 7
	self.BloodCharges = 0
	self.Transformed = false
	self.FullChargePlayed = false
	self.RunAnimRate = 0.1
	self.RunSpeed = self.TMoveSpeed
	self.WalkSpeed = self.TMoveSpeed
	self.WalkAnimRate = 0.1
	self.BloodLustLevel = 0
	self.BreathSoundLevel = 80
	self.BreathVol = 1
	self.StepLevelAdd = 0
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self:SetSkin(0)
	self:SetFPVSkin(0)
	self:EmitSound("dbd/oni/ragestart"..math.random(1,2)..".mp3",100,100)
	self:StunSoundCode(100)

	local seq = self:LookupSequence("Deactivate")
	local duration = self:SequenceDuration(seq)/self.DeactivateRate
	self.MeleeCD = CurTime() + duration + 2
	self.MoriCD = CurTime() + duration + 1.9
	self:DBDFPV_ForcePlayerLook(duration + 0.25,true,true)
	self:PlaySequence("Deactivate", 0.5 * self.DeactivateRate)
	self.BloodGainCD = CurTime() + duration + 1
	self.StunCD = CurTime() + duration + 0.8
	self.AbsorbCD = CurTime() + duration + 1

	--- Model Changes ---

	--- Main Body ---
	local mainbg = self:FindBodygroupByName("armor_acc")
	self:SetSkin(0)
	self:SetFPVSkin(0)
	self:SetBodygroup(mainbg,0)

	-- Mask Model --
	if IsValid(self.MaskModel) then
	local maskbg = self.MaskModel:FindBodygroupByName("Tacc")
	self.MaskModel:SetSkin(0)
	self.MaskModel:SetBodygroup(maskbg,0)
	end

	timer.Simple(duration + 1.25,function() if IsValid(self) then
	self.CanMelee = true
	self.RunAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.RunAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimRate = 1
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimation = ACT_RUN
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + duration + 1
	end end)	
	end
end
------------------------------------------------
function ENT:DemonEndGrab()
	self.WeaponEnt:SetNoDraw(false)
    self:SetBodygroup(2,0)
	self.StickEnt:SetNoDraw(true)
	  
	self:EndDemonMelee()
	self:SetPoseParameter("demon_status",0)
	self.BloodGainCD = CurTime() + 1
	self.BloodCharges = 0
	self.Transformed = false
	self.FullChargePlayed = false
	self.RunAnimRate = 0.1
	self.RunSpeed = 25
	self.WalkSpeed = 25
	self.WalkAnimRate = 0.1
	self.BloodLustLevel = 0
	self.BreathSoundLevel = 80
	self.BreathVol = 1
	self.StepLevelAdd = 0
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self:SetSkin(0)
	self:SetFPVSkin(0)

	self.CanMelee = true
	self.RunAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.RunAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.WalkAnimRate = 1
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimation = ACT_RUN
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + 1
end
------------------------------------------------   
function ENT:PrepareDemonMelee()
	if self.Transformed == true and self.ChargingMelee == false and self.DMeleeReady == false and self.ChargingCharge == false and CurTime() > self.PowerMeleeCD and self:HasEnemy() then
	
	local Enemy = self:GetEnemy()
	
	if self:GetPos():Distance(Enemy:GetPos()) < self.AIStartDMeleeDist then
	
	self:ChargeDemonMelee()
	
	
	end
	end
	
	
	if self.ChargingMelee == true and CurTime() > self.DemonMeleeCD then
	self.DemonMissCD = CurTime() + self.DemonLungeTime
	self.ChargingMelee = false
	self.DMeleeReady = true	
	self:AddGesture(ACT_GESTURE_MELEE_ATTACK1,false)
	self:PlayFPVGesture(ACT_GESTURE_MELEE_ATTACK1)
	self.RunSpeed = self.DefaultRunSpeed*self.DMeleeMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DMeleeMoveMulti
	
	end

end
------------------------------------------------   
function ENT:PrepareDemonDash()
	if self.PerformingMori then return end

	if self.Transformed == true and self.ChargingMelee == false and self.DMeleeReady == false and self.ChargingCharge == false and CurTime() > self.PowerMeleeCD and self:HasEnemy() then
	
	local Enemy = self:GetEnemy()
	
	if self:GetPos():Distance(Enemy:GetPos()) > self.AIStartDMeleeDist then
	
	self:ChargeDemonDash()
	
	
	end
	end

	if self.ChargingCharge == true and self.ChargeReady == false and CurTime() > self.ChargeStartTime then
	self.ChargeReady = true
	self.RunAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.WalkAnimation = ACT_RUN_AIM
	self.AIForceEndDashCD = CurTime() + self.AIMaxDashTime
	self.RunSpeed = self.DefaultRunSpeed*self.ChargeMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.ChargeMoveMulti
	self.IsCharging = true
	self:EmitSound("dbd/oni/charge_start_"..math.random(1,3)..".mp3",100,105)
	self:SetMaxYawRate(self.DemonDashYawRate) -- Limited turn rate during dash
end

	-- Maintain limited yaw rate while charging/dashing
	if self.IsCharging == true or self.ChargeReady == true then
		self:SetMaxYawRate(self.DemonDashYawRate)
	end


end
------------------------------------------------   
function ENT:ChargeDemonDash()
	self.ChargingCharge = true
	local seq = self:LookupSequence("ChargeStartGest")
	local duration = self:SequenceDuration(seq)/self.DashChargeRate  - 0.1
	self.StunCD = CurTime() + duration + 1
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self:PlaySequence("ChargeStartGest",self.DashChargeRate)
	self.ChargeStartTime = CurTime() + duration
	self:DoChargeSound()
	self.MoriCD = CurTime() + 5
end
------------------------------------------------   
function ENT:ChargeDemonMelee()
	local seq = self:LookupSequence("DemonChargeSwingGest")
	local duration = self:SequenceDuration(seq)/self.DMeleeChargeRate - 0.1
	self.DemonMeleeCD = CurTime() + duration
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self.MoriCD = CurTime() + 5
	self.ChargingMelee = true
	self:PlaySequence("DemonChargeSwingGest",self.DMeleeChargeRate)
	self.StunCD = CurTime() + duration + 1
	self:DoChargeSound()
end
------------------------------------------------   
function ENT:DoDemonMiss()
	if self.DMeleeReady == true and CurTime() > self.DemonMissCD and !self:IsPossessed() then
	self:EndDemonMelee()
	self:WeaponSwingEffect()
	local seq = self:LookupSequence("ChargeMiss")
	local duration = self:SequenceDuration(seq)/1  - 0.1
	self:DBDFPV_ForcePlayerLook(duration - (duration*0.1),true,true)
	self.PowerMeleeCD = CurTime() + duration + 1
	self:DoGruntSound()
	self:Custom_PlaySequence("ChargeMiss",1)
	self:DoPropDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	self.StunCD = CurTime() + duration + 0.25
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self.MoriCD = CurTime() + 3
	if self.ChargeReady then
	self:EmitSound("dbd/oni/dash_stop.mp3",80,100)
	end
	
	end
end
------------------------------------------------   
function ENT:DoDemonMeleeSwing()
	if self.DMeleeReady == true || self.ChargeReady == true then
	if self.Transformed == true and self:HasEnemy() and !self:IsPossessed() then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetAimVector()*10,(self.MeleeAttackRange*0.65))) do

	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then 
	if self:Disposition(v) == D_HT then
	self:DoGruntSound()
	self:EndDemonMelee()
	self:WeaponSwingEffect()
	local seq = self:LookupSequence("ChargeHit")
	local duration = self:SequenceDuration(seq)/1  - 0.1
	self:DBDFPV_ForcePlayerLook(duration - (duration*0.1),true,true)
	self.OpenCD = CurTime() + duration + 3
	self.DisplayCD = CurTime() + duration + 3
	self.PowerMeleeCD = CurTime() + duration + 0.25
	self:Custom_PlaySequence("ChargeHit",1)
	local dmg = DamageInfo()
	self.StunCD = CurTime() + duration
	self.MoriCD = CurTime() + 3
	dmg:SetDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	if self.ChargeReady then
	self:EmitSound("dbd/oni/dash_stop.mp3",80,100)
	end

	timer.Simple(1,function() if IsValid(self) then 
	self.GruntSoundCD = 0
	self:DoChargeSound()
	
	end end)

	
	-- Try to spawn blood orbs from the victim
	self:TrySpawnBloodOrbs(v)
	
	self:EmitSound("dbd/oni/kanabo_impact_"..math.random(1,5)..".mp3",150,math.random(95,105))
	self:DoImpactSound()
	self:DoPropDamage(self.MeleeDamage + self.DMeleeDMGAdd)
	end
	end
	end
	end

	end
end
------------------------------------------------   
function ENT:EndDemonMelee()
	self.DisplayCD = CurTime() + 2
	self.OpenCD = CurTime() + 2
	self.MeleeCD = CurTime() + 3
	self.DMeleeReady = false
	self.IsCharging = false
	self.ChargingMelee = false
	self.ChargingCharge = false
	self.ChargeReady = false
	self:RemoveGesture(ACT_GESTURE_MELEE_ATTACK1)
	self.RunAnimation = ACT_RUN_STIMULATED
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.WalkAnimation = ACT_RUN_STIMULATED
	self.RunAnimRate = 1*self.DemonMoveMulti
	self.RunSpeed = self.DefaultRunSpeed*self.DemonMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DemonMoveMulti
	self.WalkAnimRate = 1*self.DemonMoveMulti
	self:SetMaxYawRate(900) -- Restore normal turn rate

end
------------------------------------------------ 
function ENT:PassiveEffects()
	if self.BloodCharges == self.MaxBloodCharges and CurTime() > self.PEffectCD and self.HasIdleGesture == true and self.Transformed == false then
	self.PEffectCD = CurTime() + 0.5
	ParticleEffectAttach( "oni_bloodparticle", 4, self, 3 )

	end

	if self.Transformed == true and CurTime() > self.FEffectCD then
	self.FEffectCD = CurTime() + 0.5
	ParticleEffectAttach( "oni_fire", 4, self, 4 )	
	end
end
------------------------------------------------   
function ENT:RemoveIdleGestureTemp(dur)
	self:RemoveGesture(ACT_COMBAT_IDLE)
	self:RemoveFPVGesture(ACT_COMBAT_IDLE)
	self.HasIdleGesture = false  
	self.ReaddIdleGestureCD = CurTime() + dur
end
------------------------------------------------   
function ENT:ReaddIdleGestureCode() 
	if self.HasIdleGesture == false and CurTime() > self.ReaddIdleGestureCD and self.BloodCharges == self.MaxBloodCharges and self.Transformed == false then
	self.HasIdleGesture = true
	self:RemoveAllGestures()
	self:AddGesture( ACT_COMBAT_IDLE,false)
	self:PlayFPVGesture(ACT_COMBAT_IDLE)
	end
end
------------------------------------------------ 
function ENT:PassiveBloodGain()
	if self.BloodCharges != self.MaxBloodCharges and CurTime() > self.BloodGainCD and self.Transformed == false and !self.PerformingMori then
	self.BloodGainCD = CurTime() + self.BloodGainRate
	self.BloodCharges = math.min(self.MaxBloodCharges, self.BloodCharges + self.BloodGainAmount)
	self.CloseRangeCD = CurTime() + math.random(3,6)
	self:RemoveIdleGestureTemp(0.25)
	end
end
------------------------------------------------
function ENT:TrySpawnBloodOrbs(victim)

	-- Both Oni and victim must be below their health thresholds to spawn orbs
	if not IsValid(victim) then return end
	
	-- Check if Oni is below blood charge capacity
	if self.BloodCharges >= self.MaxBloodCharges then return end
	
	-- Check if victim is below health threshold (using blood orb's threshold)
	local victimHealthPercent = victim:Health() / victim:GetMaxHealth()
	local thresholdConVar = GetConVar("dbd_bloodorb_hpthreshold")
	local spawnThreshold = thresholdConVar and thresholdConVar:GetFloat() or 0.80
	
	if victimHealthPercent < spawnThreshold then
		local currentOrbs = 0
		for _, ent in ipairs(ents.FindByClass("dbd_bloodorb")) do
			if IsValid(ent) then
				currentOrbs = currentOrbs + 1
			end
		end
		
		local maxOrbsConVar = GetConVar("dbd_bloodorb_maxactive")
		local maxOrbs = maxOrbsConVar and maxOrbsConVar:GetInt() or 50
		if currentOrbs >= maxOrbs then
			return
		end
		
		if not BloodOrbSpawnCooldowns then BloodOrbSpawnCooldowns = {} end
		local victimID = victim:EntIndex()
		if BloodOrbSpawnCooldowns[victimID] and CurTime() < BloodOrbSpawnCooldowns[victimID] then
			return
		end
		
		local orbsToSpawn = 4
		for i = 1, orbsToSpawn do
			local offset = Vector(math.random(-50, 50), math.random(-50, 50), 20)
			local spawnPos = victim:GetPos() + offset
			
			local orb = ents.Create("dbd_bloodorb")
			if IsValid(orb) then
				orb:SetPos(spawnPos)
				orb:Spawn()
				orb.SourceEntity = victim
				orb.OniEntity = self
				orb.OniEntIndex = self:EntIndex() -- Store EntIndex for reliable comparison
			end
		end
		
		local spawnRateConVar = GetConVar("dbd_bloodorb_spawnrate")
		local spawnRate = spawnRateConVar and spawnRateConVar:GetInt() or 10
		BloodOrbSpawnCooldowns[victimID] = CurTime() + spawnRate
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
	return false
end
------------------------------------------------
-- Blood Absorb Ability
function ENT:BloodAbsorbStart()
	if self.IsAbsorbing then return end
	if self.Transformed then return end
	if self.BloodCharges >= self.MaxBloodCharges then return end
	if self:IsMeleeBusy() then return end
	self.IsAbsorbing = true
	self:RemoveGesture(self.WipeGest)
	self:AddGesture(ACT_COMBAT_IDLE, false)
	self:PlayFPVGesture(ACT_COMBAT_IDLE)
	self.AbsorbNext = 0
	self:EmitSound("dbd/oni/gauge_loop1.wav", 50, 100)
	self:EmitSound("dbd/oni/gauge_loop2.wav", 75, 50)
	self.WalkSpeed = self.WalkSpeed - self.BloodAbsorbSlow
	self.RunSpeed = self.RunSpeed - self.BloodAbsorbSlow
	self.WalkAnimRate = 0.75
	self.RunAnimRate = 0.75
end

function ENT:BloodAbsorbStop()
	if not self.IsAbsorbing then return end
	self.IsAbsorbing = false
	self:RemoveGesture(ACT_COMBAT_IDLE)
	self:StopSound("dbd/oni/gauge_loop1.wav")
	self:StopSound("dbd/oni/gauge_loop2.wav")
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkAnimRate = 1
	self.RunAnimRate = 1
end

function ENT:BloodAbsorbThink()
	if not self.IsAbsorbing then return end
	-- End if transformed or full
	if self.Transformed or self.BloodCharges >= self.MaxBloodCharges then
		self:BloodAbsorbStop()
		return
	end

	if CurTime() < (self.AbsorbNext or 0) then return end
	self.AbsorbNext = CurTime() + 0.25 -- absorb every 0.25s

	local absorbRadius = 100
	local perOrb = self.BloodOrbChargesGain or 10
	perOrb = math.max(1, perOrb)
	
	for _, orb in ipairs(ents.FindInSphere(self:GetPos(), absorbRadius)) do
		if IsValid(orb) and orb:GetClass() == "dbd_bloodorb" then
			-- Absorb orb
			self.BloodCharges = math.min(self.MaxBloodCharges, self.BloodCharges + perOrb)
			orb:Remove()
			
			-- Play random blood squish sound
			local squishSounds = {
				"dbd/oni/blood_squish_1.mp3",
				"dbd/oni/blood_squish_2.mp3",
				"dbd/oni/blood_squish_3.mp3",
				"dbd/oni/blood_squish_4.mp3"
			}
			self:EmitSound(table.Random(squishSounds), 75, math.random(95, 105))
			
			-- Stop early if full
			if self.BloodCharges >= self.MaxBloodCharges then
				self:BloodAbsorbStop()
				break
			end
		end
	end
end
------------------------------------------------
function ENT:AICheckBloodOrbs()
	if self:IsPossessed() then return end
	-- Find nearby blood orbs
	local nearbyOrbs = {}
	if !self:HasEnemy() then
		for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.AIAbsorbRange)) do
			if IsValid(ent) and ent:GetClass() == "dbd_bloodorb" then
				table.insert(nearbyOrbs, ent)
				self:BloodAbsorbStart()
				timer.Simple(self.AIAbsorbDuration, function() if IsValid(self) then
					self:BloodAbsorbStop()
				end end)
			end
		end
	end
	
	if self:HasEnemy() and self.AIAbsorbChanceCD <= CurTime() then
		for _, ent in ipairs(ents.FindInSphere(self:GetPos(), self.AIAbsorbRange)) do
			if IsValid(ent) and ent:GetClass() == "dbd_bloodorb" then
				table.insert(nearbyOrbs, ent)
				if math.random(1,self.AIAbsorbChance) == 1 then
					self:BloodAbsorbStart()
					timer.Simple(self.AIAbsorbDuration, function() if IsValid(self) then
						self:BloodAbsorbStop()
						self.AIAbsorbChanceCD = CurTime() + self.AIAbsorbCooldown
					end end)
				else
					self.AIAbsorbChanceCD = CurTime() + self.AIAbsorbCooldown
				end
			end
		end
	end
end

-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self.PowerMeleeCD = CurTime() + 4
	self.TransformCD = CurTime() + 4
	self:Custom_PlaySequence("Destroy",1)
	self:DBDFPV_ForcePlayerLook(2,true,true)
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
	self:EmitSound("dbd/oni/arm"..math.random(1,3)..".mp3",80,100)
	self:RemoveIdleGestureTemp(self.LungeTime + 0.25)
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	local cd = math.Round(self.PowerMeleeCD-CurTime(),0)
	self.PowerMeleeCD = CurTime() + 4
	self.TransformCD = CurTime() + 4
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self.IsWiping = true
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:RemoveIdleGestureTemp(2)
	self:Custom_PlaySequence("Miss",1)
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/oni/swing"..math.random(1,3)..".mp3",80,100)
	self:DoPropDamage(self.MeleeDamage)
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
					self.ReaddIdleGestureCD = CurTime() + 3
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
	self.IsWiping = true
	self:Custom_PlaySequence("Miss",1)
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/oni/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self:RemoveIdleGestureTemp(2)
	self:DoPropDamage(self.MeleeDamage)
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------
function ENT:AddBlood(ent)
	if self.BloodCharges != self.MaxBloodCharges and self.HasPower then
		self.BloodCharges = math.min(self.MaxBloodCharges, self.BloodCharges + self.BloodMeleeAdd)
		self.WipeTime = 2.5
		self.WipeGest = ACT_MELEE_ATTACK_SWING_GESTURE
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
		self:AddBlood(v)
	else
		self.WipeTime = 2.55
		if self.BloodCharges < self.MaxBloodCharges then
			self.WipeGest = self:LookupSequence("hitabsorbgesture")
			self:AddBlood(v)
		else
			self.WipeGest = ACT_MELEE_ATTACK2
		end 
	end

	local cds = self.WipeTime + 0.15
	

	self:DoPropDamage()
	self:WeaponSwingEffect()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.PhaseCD = CurTime() + cds
	self:RemoveIdleGestureTemp(cds + 1)
	
	self:ResetBloodLust()
	self:EmitSound("dbd/spirit/swing"..math.random(1,6)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self:PlayFPVGesture(self.WipeGest)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)

	if self.BloodCharges == self.MaxBloodCharges and !self:IsPossessed() then
	self.MeleeCD = CurTime() + cds + 1
	else
	self.MeleeCD = CurTime() + cds + 0.33
	end

	self:DoImpactSound()
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	-- Try to spawn blood orbs from the victim
	self:TrySpawnBloodOrbs(v)
	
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
	self:EmitSound("dbd/oni/impact"..math.random(1,3)..".mp3",80,math.random(95,105))
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	-- Stop absorbing when taking damage
	if self.IsAbsorbing then
		self:BloodAbsorbStop()
	end

	if self.Transformed == true then
	if self.ChargeReady == true || self.DMeleeReady == true then
	self:EndDemonMelee()
	end
	end

	self:RemoveIdleGestureTemp(3)
	self:Custom_StopSound(self.ChargeSound)

	self:StunSoundCode(80)
	self:DBDFPV_ForcePlayerLook(2.6,true,true)
end
------------------------------------------------
function ENT:StunSoundCode(sndlvl)
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/oni/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(sndlvl)
	self.StunSound:PlayEx(0.5,100)
	
	end

	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/oni/stun"..math.random(3,5)..".mp3" )
	self.StunSound:SetSoundLevel(sndlvl)
	self.StunSound:PlayEx(0.5,100)
	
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
	self.OGFOV = ply:GetFOV()
	
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetFOV(0)
end
------------------------------------------------  
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopCustomSounds()
	
	self:StopCustomSounds()
	self:Custom_StopSound(self.ScreamSound)
	self:Custom_StopSound(self.GruntSound)
	self:Custom_StopSound(self.ChargeSound)
	-- Stop absorption sounds
	self:StopSound("dbd/oni/gauge_loop1.wav")
	self:StopSound("dbd/oni/gauge_loop2.wav")
	
	-- Remove ALL blood orbs when ANY Oni is removed
	for _, orb in ipairs(ents.FindByClass("dbd_bloodorb")) do
		if IsValid(orb) then
			orb:Remove()
		end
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
	if CurTime() > self.MoriCD then
	self:ClearPatrols()
	end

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