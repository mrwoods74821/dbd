if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Huntress"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/huntress_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDHUNTRESS"}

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

ENT.Aiming = false
ENT.Throwing = true
ENT.Charged = false
ENT.InstaKillHatchets = false

ENT.ThrowPower = 0
ENT.PowerAddT = 0
ENT.AIMinThrowDist = 2500
ENT.AIThrowToMeleeDist = 200
ENT.AIAimCD = 0
ENT.AIAimTime = 1
ENT.AIHatchetCD = 0
ENT.AIHatchetCDTime = 4
ENT.CloseRangeCD = 0
ENT.HatchetAimTime = 1
ENT.AimCharges = 0

ENT.HatchetCD = 0
ENT.HatchetCDAdd = 2
ENT.HatchetCount = 7
ENT.MaxHatchetCount = 7
ENT.CancelCD = 0
ENT.ThrowCD = 0
ENT.DisplayCD = 0

ENT.AimMoveMulti = 1

ENT.HatchetDamage = 50

ENT.HatchetModel = nil

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

-- Sounds --
ENT.StepSoundLevel = 70

ENT.HitStinger = nil

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.AttackSet = 1
ENT.AttackSoundCD = 0
ENT.AttackSound = nil

ENT.PrepareCD = 0
ENT.PrepareSet = 1
ENT.PrepareSoundCD = 0
ENT.PrepareSound = nil

ENT.ThrowSet = 1
ENT.ThrowSoundCD = 0
ENT.ThrowSound = nil

ENT.HasLullabye = true
ENT.LullabyeToggleCD = 0
ENT.LullabyeOn = false
ENT.LullabyeSound = nil
ENT.LullabyeVolume = 1
ENT.LullabyeButtonCD = 0
ENT.ImpactSoundCD = 0
ENT.StepType = barefoot

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR


ENT.PossessionViews = {
  {
    offset = Vector(0, 15, 40),
    distance = 80,
	eyepos = false
  },
  {
    offset = Vector(8, 0, 1),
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
		return Vector(8,2,33)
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
	self.FPVBase:SetModel("models/dbd/fpvmdls/huntress_fpv.mdl")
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
	self.FPVWep:SetModel("models/dbd/wepmodels/huntress_wep1.mdl")

	--- FPV Object ---
	self.FPVObject = ents.Create("prop_dbdfpv")
	self.FPVBase:DeleteOnRemove(self.FPVObject)
	self:DeleteOnRemove(self.FPVObject)
	self.FPVObject:SetParent(self.FPVBase)
	self.FPVObject:AddEffects( EF_BONEMERGE )
	self.FPVObject:SetAngles(self.FPVBase:GetAngles())
	self.FPVObject:SetPos(self.FPVBase:GetPos())

	self.FPVObject:SetModel("models/dbd/wepmodels/huntress_hatchet1.mdl")
	
	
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

	if IsValid(cusview) then ----- if the killers FPV Force Cam is active then use the viewcam
	return cusview:GetPos(),cusview:GetAngles()
	end

	if !IsValid(pcam) and !IsValid(cusview) then ------- if not then do regular view
	return tr.HitPos, self:GetPossessor():EyeAngles()
	end
end

if SERVER then

util.PrecacheSound("dbd/huntress/mu_k08_lullaby.wav")

------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self:SetupFPVBase()

	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1

	self:SetPoseParameter("look_hatchet",20)
	self.CloseRangeCD = CurTime() + math.random(3,6)
	self.HatchetCD = CurTime() + self.HatchetCDAdd

	self.PrepareSet = math.random(1,3)
	self.ThrowSet = math.random(1,3)
	self.AttackSet = math.random(1,4)
	self.StunSet = math.random(1,4)
	self.BreathSet = math.random(1,4)
	self.BreathCD = CurTime() + math.random(2,4)

	---------- Weapons ---------

	self.WeaponEnt = ents.Create("prop_dynamic")
	self.WeaponEnt:SetModel("models/dbd/wepmodels/huntress_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	
	self.HatchetModel = ents.Create("prop_physics")
	self.HatchetModel:SetModel("models/dbd/wepmodels/huntress_hatchet1.mdl")
	self.HatchetModel:SetParent(self)
	self.HatchetModel:AddEffects(EF_BONEMERGE)
	self.HatchetModel:SetPos(self:GetPos())
	self.HatchetModel:SetNoDraw(true) 
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats()
	self:StartLullabye()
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_huntress_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.RunSpeed = Creator:GetInfoNum( "dbd_huntress_speed", 308 )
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

	self.AIMinThrowDist = Creator:GetInfoNum( "dbd_huntress_aiminthrowdist", 1 )
	self.HatchetDamage = Creator:GetInfoNum( "dbd_huntress_hatchetdamage", 1 )
	self.AIHatchetCDTime = Creator:GetInfoNum( "dbd_huntress_aihatchetcd", 1 )
	self.AimMoveMulti = Creator:GetInfoNum( "dbd_huntress_aimspeedmulti", 1 )
	self.LullabyeVolume = Creator:GetInfoNum( "dbd_huntress_lullabyevol", 1 )
	
	self.HatchetCD = CurTime() + self.HatchetCDAdd
	self.HatchetCount = self.MaxHatchetCount
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_huntress_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_huntress_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	self.HasLullabye = true

	if Creator:GetInfoNum( "dbd_huntress_instakillhatchets", 1 ) == 0 then self.InstaKillHatchets = false else self.InstaKillHatchets = true end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_huntress_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_huntresss_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_huntresss_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_huntress_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,5))
	self:SetBodygroup(1,math.random(0,5))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/huntress_wep"..math.random(1,9)..".mdl")
	end

	if IsValid(self.FPVWep) and IsValid(self.WeaponEnt) then
		self.FPVWep:SetModel(self.WeaponEnt:GetModel())
	end

end
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" and !self:IsAIDisabled() then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,90)

		self:EmitSound("dbd/shared/add_medium_"..math.random(1,9)..".mp3",50,100)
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

	if event == "DBDMori.StopLullabye" then
	self.LullabyeToggleCD = CurTime() + 10
	self:MuteLullabye()
	end

	if event == "DBDMori.ResumeLullabye" then self.LullabyeToggleCD = CurTime() + 0.1 end

	if event == "DBDMori.GruntPrep" then self:DoPrepareSound() end
	if event == "DBDMori.GruntAttack" then self:DoAttackSound() end
	
	if event == "DBDMori.Cloth" then 
	self:EmitSound("dbd/huntress/body_move_"..math.random(1,10)..".mp3",80,100)
	local attn = self:LookupAttachment("MoriEffect")
	local attach = self:GetAttachment(attn)

	local effectdata = EffectData()
	effectdata:SetOrigin( attach.Pos )
	effectdata:SetStart( attach.Pos )
	effectdata:SetEntity( self )
	effectdata:SetScale(math.random(1,3))
	util.Effect( "BloodImpact", effectdata )
	
	end

	if event == "DBDMori.Impact" || event == "DBDMori.Pullout" then 
	self:DoImpactSound() 

	local attn = self:LookupAttachment("MoriEffect")
	local attach = self:GetAttachment(attn)

	local effectdata = EffectData()
	effectdata:SetOrigin( attach.Pos )
	effectdata:SetStart( attach.Pos )
	effectdata:SetEntity( self )
	effectdata:SetScale(math.random(1,3))
	util.Effect( "BloodImpact", effectdata )	
	end

end
------------------------------------------------    
function ENT:OnIdle()
	if self.SearchingHuntressLocker then return end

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
				self.HatchetCD = CurTime() + 7
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end 
------------------------------------------------   
function ENT:PerformMori(moritarget)
	---------- variables -----------------
	local moriname = "MoriK08"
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
			moritarget:DoMori("MoriK08")
			end

		end end)
end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.HatchetCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
end
------------------------------------------------
function ENT:Custom_LockerOpen()
	self:DBDFPV_ForcePlayerLook(3,true,true)
end
------------------------------------------------
function ENT:PowerCooldown()
	return self.HatchetCD
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD and self.LullabyeOn == false and self.Aiming == false then
	
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = math.random(2,3)
	self.BreathSound = CreateSound( self, "dbd/huntress/breath"..math.random(1,2)..".mp3" )
	self.BreathSound:SetSoundLevel(65)	
	self.BreathSound:PlayEx(1,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD and self.LullabyeOn == false and self.Aiming == false then
	self.BreathSound = CreateSound( self, "dbd/huntress/breath"..math.random(3,4)..".mp3" )
	self.BreathSound:SetSoundLevel(65)	
	self.BreathSound:PlayEx(1,100)
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = 3
	
	end
	
	if self.BreathSet == 3 and CurTime() > self.BreathCD and self.LullabyeOn == false and self.Aiming == false then
	self.BreathSound = CreateSound( self, "dbd/huntress/breath"..math.random(5,6)..".mp3" )
	self.BreathSound:SetSoundLevel(65)	
	self.BreathSound:PlayEx(1,100)
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = 4
	
	end
	
	if self.BreathSet == 4 and CurTime() > self.BreathCD and self.LullabyeOn == false and self.Aiming == false then
	self.BreathSound = CreateSound( self, "dbd/huntress/breath"..math.random(7,8)..".mp3" )
	self.BreathSound:SetSoundLevel(65)	
	self.BreathSound:PlayEx(1,100)
	self.BreathCD = CurTime() + math.random(2,4)
	self.BreathSet = math.random(1,2)
	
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

	------ Status -------
	
	self:SetNWBool('DBDHuntress_Aiming',self.Aiming)
	self:SetNWBool('DBDHuntress_HasLullabye',self.LullabyeOn)
	self:SetNWInt('DBDHuntr_DispCD',self.DisplayCD)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)
	self:SetNWInt('DBDHuntress_HatchetCount',self.HatchetCount)
	----------- Hatchet Cooldown --------------
	if CurTime() < self.HatchetCD then
	local cd = math.Round(self.HatchetCD-CurTime(),0)
	self:SetNWInt('DBDHuntress_HatchetCD',cd)
	else
	self:SetNWInt('DBDHuntress_HatchetCD',0)
	end

end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:JumpClimbRestrictions()
	self:PrepareHatchetCode()
	self:AIThrowHatchet()
	self:DrainAimCharges()
	self:DrainAimChargesNoEnemy()
	self:PossessorHatchetCode()
	self:ToggleLullabye()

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

----- Power Setup ------

------------------------------------------------    
function ENT:ToggleLullabye()
    -- AI will never mute the lullaby automatically
    -- Only unmute if not in chase and lullaby is enabled
    if self.LullabyeOn == false and !self:HasEnemy() and self.HasLullabye == true and CurTime() > self.LullabyeToggleCD then
        self.LullabyeToggleCD = CurTime() + 1
        self:UnmuteLullabye()
    end
end
------------------------------------------------    
function ENT:MuteLullabye()
	if self.LullabyeSound then
	
	self.LullabyeSound:ChangeVolume(0,0.25)
	self.LullabyeOn = false
	
	end


end
------------------------------------------------    
function ENT:UnmuteLullabye()
	if self.LullabyeSound and self.HasLullabye == true then	
	self.LullabyeSound:ChangeVolume(self.LullabyeVolume,0.75)
	self.LullabyeOn = true
	end
end
------------------------------------------------   
function ENT:PossessorHatchetCode()
	if self:IsPossessed() and self.HasPower == true then

	local ply = self:GetPossessor()

	if self.Aiming == true then
	self.LullabyeToggleCD = CurTime() + 1
	end

	if self.IsKicking then
		if self.Aiming then self:CancelHatchet() end
		return
	end

	if self.Aiming == false and CurTime() > self.HatchetCD and !self:IsMeleeBusy() and ply:KeyDown(IN_ATTACK2) and self.HatchetCount > 0 then
	self:AimHatchet()
	end
	
	if self.Aiming == true and CurTime() > self.CancelCD and ply:KeyDown(IN_ATTACK) then
	self:CancelHatchet()
	end
	
	if self.Aiming == true and CurTime() > self.ThrowCD and !ply:KeyDown(IN_ATTACK2) then
	self:ThrowHatchet()
	end


	end
end

function ENT:IsInRangeHunt(Enemy)
    local dist = Enemy:GetPos():Distance(self:GetPos())
    -- Don't throw if enemy is closer than 315 units
    if dist < 315 then return false end

    if dist < self.AIMinThrowDist and dist > self.MeleeDist and self:Visible(Enemy) then return true end
    if CurTime() > self.CloseRangeCD and dist < self.MeleeDist and self:Visible(Enemy) then return true end
    return false
end
------------------------------------------------   
function ENT:PrepareHatchetCode() 
	if !self:IsPossessed() and !self:IsMeleeBusy() and self.HasPower == true and self.Aiming == false and self:HasEnemy() and CurTime() > self.HatchetCD  and CurTime() > self.AIHatchetCD and self.HatchetCount > 0 then
	
	local Enemy = self:GetEnemy()
	
	if self:IsInRangeHunt(Enemy) then
	
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld then
	self:AimHatchet()
	
	end end end

end
function ENT:PlayHitStinger(ply)

	local filter = RecipientFilter() 

	filter:AddPlayer(ply)

	self.HitStinger = CreateSound(self,"dbd/huntress/hit_stinger_"..math.random(1,5)..".mp3",filter)
	self.HitStinger:SetSoundLevel(0)
	self.HitStinger:PlayEx(1,100)

end
------------------------------------------------
function ENT:AIAddAimTime()
	local cd = self.AIAimTime
	local dist = 0
	if self:HasEnemy() then
	dist = math.min(cd*1.02,self:GetPos():Distance(self:GetEnemy():GetPos())*0.0006)
	end
	return cd + dist
end
------------------------------------------------   
function ENT:AimHatchet() 

	self.AimCharges = math.random(100,150)
	self.PowerAddT = CurTime() + 0.5
	self.ThrowPower = 0

	if !self:IsPossessed() then
	self.ThrowPower = 5
	end

	self.HatchetCD = CurTime() + self.HatchetCDAdd
	self.AIAimCD = CurTime() + self:AIAddAimTime()
	self.ThrowCD = CurTime() + 1
	self.CancelCD = CurTime() + 0.7
	self.ChargeCD = CurTime() + 1.33
	self:MuteLullabye()
	self.LullabyeToggleCD = CurTime() + 1
	self.HatchetModel:SetNoDraw(false)
	self.Aiming = true
	self.CanMelee = false
	self:DoPrepareSound()
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1_LOW,false)
	self:PlayFPVGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self.IdleAnimation = ACT_IDLE_ANGRY
	self.RunAnimation = ACT_RUN_AIM
	self.RunSpeed = self.DefaultRunSpeed*self.AimMoveMulti + 0.15	 
	self.RunAnimRate = 1*self.AimMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.AimMoveMulti + 0.15
	self.WalkAnimRate = 1*self.AimMoveMulti + 0.15
	self.WalkAnimation = ACT_RUN_AIM
	self:Custom_StopSound(self.BreathSound)
	timer.Simple(0.5,function() if IsValid(self) and self.Aiming == true then self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW) end end)

	if self.Aiming == true then
	self.LullabyeToggleCD = CurTime() + 1
	end
end
------------------------------------------------   
function ENT:DrainAimChargesNoEnemy() 
	if self.Aiming == true and !self:HasEnemy() and !self:IsPossessed() then
	
	self.AimCharges = math.max(0,self.AimCharges - 1)

	if self.AimCharges == 0 and self.Aiming == true then
	
	self:CancelHatchet()
	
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
	
	self.AimCharges = math.max(0,self.AimCharges - 1)
	end
	
	if !trace.HitWorld then
	
	self.AimCharges = math.min(100,self.AimCharges + 1.5)

	
	end
	
	if self.AimCharges == 0 and self.Aiming == true then
	
	self:CancelHatchet()
	
	end
	end
end
------------------------------------------------   
function ENT:AIThrowHatchet()
	if self.IsKicking then return end
	if self.Aiming == true and self:HasEnemy() and CurTime() > self.AIAimCD then

	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*75, self:GetAimVector()*Dist,self)
	
	if !trace.HitWorld and self.AimCharges > 50 then
	

	self:ThrowHatchet()
	end
	end
end
------------------------------------------------   
function ENT:ThrowHatchet() 
    self.HatchetCount = math.max(0, self.HatchetCount - 1)
    self.LullabyeToggleCD = CurTime() + 2
    self.DisplayCD = CurTime() + 2
    self.OpenCD = CurTime() + 2
    self.MeleeCD = CurTime() + 1 -- block melee for 1.5s
    self.HatchetCD = CurTime() + 2 -- block aiming for 1.5s
    self.AIHatchetCD = CurTime() + self.AIHatchetCDTime
    self.Aiming = false
    self.CanMelee = false -- block melee
    self.Throwing = true
    self.Charged = false
    local aimMoveMulti = self.AimMoveMulti or 1
    self.IdleAnimation = ACT_IDLE
    self.RunAnimation = ACT_RUN
    self.RunSpeed = self.DefaultRunSpeed * aimMoveMulti + 0.15
    self.RunAnimRate = 1 * aimMoveMulti
    self.WalkSpeed = self.DefaultRunSpeed * aimMoveMulti + 0.15
    self.WalkAnimRate = 1 * aimMoveMulti + 0.15
    self.WalkAnimation = ACT_RUN
    self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	
    self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self:RemoveFPVGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self:PlayFPVGesture(ACT_GESTURE_RANGE_ATTACK1)
    timer.Simple(0.85,function() if IsValid(self) then self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1) end end)
    self:DoThrowSound()
    if self:IsPossessed() then
        timer.Simple(0.2,function() if IsValid(self) and self.Throwing == true then self.Throwing = false self.HatchetModel:SetNoDraw(true) self:CreateHatchetEntityPossessed() end end)
    else
        timer.Simple(0.2,function() if IsValid(self) and self.Throwing == true then self.Throwing = false self.HatchetModel:SetNoDraw(true) self:CreateHatchetEntity() end end)
        self:UnmuteLullabye()
    end
    timer.Simple(2, function()
        if IsValid(self) then
            self.IdleAnimation = ACT_IDLE
            self.RunAnimation = ACT_RUN
            self.RunSpeed = self.DefaultRunSpeed
            self.RunAnimRate = 1
            self.WalkSpeed = self.DefaultRunSpeed
            self.WalkAnimRate = 1
            self.WalkAnimation = ACT_RUN
            self.CanMelee = true -- re-enable melee
        end
    end)
end
------------------------------------------------   
function ENT:CancelHatchet() 
    self.MeleeCD = CurTime() + 1 -- block melee for 2s
    self.HatchetCD = CurTime() + 2 -- block aiming for 2s
    self.AIHatchetCD = CurTime() + 2
    self:AddGesture(ACT_GESTURE_RANGE_ATTACK2_LOW,false)
	self:PlayFPVGesture(ACT_GESTURE_RANGE_ATTACK2_LOW)
    self.HatchetModel:SetNoDraw(true)
    self.Aiming = false
    self.CanMelee = false -- block melee
    self.Charged = false

    local aimMoveMulti = self.AimMoveMulti or 1
    self.IdleAnimation = ACT_IDLE
    self.RunAnimation = ACT_RUN
    self.RunSpeed = self.DefaultRunSpeed * aimMoveMulti + 0.15
    self.RunAnimRate = 1 * aimMoveMulti
    self.WalkSpeed = self.DefaultRunSpeed * aimMoveMulti + 0.15
    self.WalkAnimRate = 1 * aimMoveMulti + 0.15
    self.WalkAnimation = ACT_RUN

    timer.Simple(2, function()
        if IsValid(self) then
            self.IdleAnimation = ACT_IDLE
            self.RunAnimation = ACT_RUN
            self.RunSpeed = self.DefaultRunSpeed
            self.RunAnimRate = 1
            self.WalkSpeed = self.DefaultRunSpeed
            self.WalkAnimRate = 1
            self.WalkAnimation = ACT_RUN
            self.CanMelee = true -- re-enable melee
        end
    end)

    self:EmitSound("dbd/huntress/cancel.mp3",80,math.random(85,115))
    timer.Simple(0.4,function() if IsValid(self) then self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2_LOW) end end)
    
    if self:IsPossessed() then
        local ply = self:GetPossessor()
        ply:PrintMessage(4,"")
    end
end
------------------------------------------------   
function ENT:ForceEndHatchet() 
	self.MeleeCD = CurTime() + 2.86
	self.HatchetCD = CurTime() + 3
	self.AIHatchetCD = CurTime() + 4.5
	self.HatchetModel:SetNoDraw(true)
	self.Aiming = false
	self.Throwing = false
	self.CanMelee = true
	self.Charged = false
	self.IdleAnimation = ACT_IDLE
	self.RunAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed	
	self.RunAnimRate = 1
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimRate = 1
	self.WalkAnimation = ACT_RUN
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1_LOW)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2_LOW)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	ply:PrintMessage(4,"")
	end
end
------------------------------------------------   
function ENT:CreateHatchetEntity() 

	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	
	
	local hatchet = ents.Create("obj_dbd_hatchet")

	hatchet:SetPos(self:GetPos() + self:GetUp()*65 + self:GetForward()*-10 + self:GetRight()*-8)

	hatchet:SetOwner(self)
	hatchet:SetPhysicsAttacker(self)
	hatchet.HatchetDamage = self.HatchetDamage
	hatchet.InstaKill = self.InstaKillHatchets
	hatchet.InstaKill = self.InstaKillHatchets
	hatchet:Spawn()
	hatchet:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 
	hatchet:Activate()
		
	
	hatchet:DrG_AimAt(Enemy:GetPos(),1000)
	//constraint.NoCollide(self,hatchet,0,0)
	
	local phys = hatchet:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()

	local HatchetSpeed = 1500 + self.ThrowPower -- adjust as needed
	local targetPos = Enemy:WorldSpaceCenter() or Enemy:GetPos()
	local myPos = self:GetPos() + self:GetUp()*65 + self:GetForward()*-10 + self:GetRight()*-8
	local dist = myPos:Distance(targetPos)

	-- Calculate aim vector
	local aimVec = (targetPos - myPos):GetNormalized()

	-- Add elevation based on distance
	local elevation = Vector(0, 0, dist * 0.15)
	local finalVec = (aimVec * HatchetSpeed) + elevation

phys:SetVelocity(finalVec)

	end
  phys:AddAngleVelocity( Vector(1000,0,0))
	end
end
------------------------------------------------   
function ENT:CreateHatchetEntityPossessed() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local hatchet = ents.Create("obj_dbd_hatchet")
	hatchet:SetPos(self:GetPos() + self:GetUp()*45 + self:GetForward()*10 + self:GetRight()*-8)
	hatchet:SetOwner(self)
	hatchet:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 	
	hatchet:SetPhysicsAttacker(self)
	hatchet.HatchetDamage = self.HatchetDamage
	hatchet.InstaKill = self.InstaKillHatchets
	hatchet:Spawn()
	hatchet:Activate()
	//constraint.NoCollide(self,hatchet,0,0)
	
	local phys = hatchet:GetPhysicsObject()
	if IsValid(phys) then
	phys:Wake()
	local dist = self:PossessorTrace().HitPos
	local HatchetSpeed = 2000 + self.ThrowPower -- same value as above
	phys:SetVelocity(self:GetUp()*-1.5 +self:GetAimVector() * HatchetSpeed)

	end
	phys:AddAngleVelocity( Vector(1000,0,0))
	end
end

---------- Sounds ----------

------------------------------------------------  
function ENT:DoPrepareSound()

	if CurTime() > self.PrepareCD then
	
	if self.PrepareSet == 1 and CurTime() > self.PrepareCD then

	
	self.PrepareCD = CurTime() + 1
	self.PrepareSet = 2
	self.PrepareSound = CreateSound( self, "dbd/huntress/prepare"..math.random(1,3)..".mp3" )
	self.PrepareSound:SetSoundLevel(90)
	self.PrepareSound:PlayEx(1,100)
	end
	
	if self.PrepareSet == 2 and CurTime() > self.PrepareCD then

	
	self.PrepareCD = CurTime() + 1
	self.PrepareSet = 3
	self.PrepareSound = CreateSound( self, "dbd/huntress/prepare"..math.random(4,6)..".mp3" )
	self.PrepareSound:SetSoundLevel(90)
	self.PrepareSound:PlayEx(1,100)
	end

	if self.PrepareSet == 3 and CurTime() > self.PrepareCD then

	
	self.PrepareCD = CurTime() + 1
	self.PrepareSet = 1
	self.PrepareSound = CreateSound( self, "dbd/huntress/prepare"..math.random(7,8)..".mp3" )
	self.PrepareSound:SetSoundLevel(90)
	self.PrepareSound:PlayEx(1,100)
	end

	end
end
------------------------------------------------  
function ENT:DoThrowSound()
	

	if CurTime() > self.ThrowSoundCD then
	
	if self.ThrowSet == 1 and CurTime() > self.ThrowSoundCD then

	
	self.ThrowSoundCD = CurTime() + 1
	self.ThrowSet = 2
	self.ThrowSound = CreateSound( self, "dbd/huntress/throw"..math.random(1,3)..".mp3" )
	self.ThrowSound:SetSoundLevel(80)
	self.ThrowSound:PlayEx(1,100)
	end
	
	if self.ThrowSet == 2 and CurTime() > self.ThrowSoundCD then

	
	self.ThrowSoundCD = CurTime() + 1
	self.ThrowSet = 3
	self.ThrowSound = CreateSound( self, "dbd/huntress/throw"..math.random(4,6)..".mp3" )
	self.ThrowSound:SetSoundLevel(80)
	self.ThrowSound:PlayEx(1,100)
	end

	if self.ThrowSet == 3 and CurTime() > self.ThrowSoundCD then

	
	self.ThrowSoundCD = CurTime() + 1
	self.ThrowSet = 1
	self.ThrowSound = CreateSound( self, "dbd/huntress/throw"..math.random(7,8)..".mp3" )
	self.ThrowSound:SetSoundLevel(80)
	self.ThrowSound:PlayEx(1,100)
	end




	end
end
------------------------------------------------  
function ENT:DoAttackSound()

	if CurTime() > self.AttackSoundCD then
	
	if self.AttackSet == 1 and CurTime() > self.AttackSoundCD then

	
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = 2
	self.AttackSound = CreateSound( self, "dbd/huntress/attack"..math.random(1,3)..".mp3" )
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(1,100)
	end
	
	if self.AttackSet == 2 and CurTime() > self.AttackSoundCD then

	
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = math.random(3,4)
	self.AttackSound = CreateSound( self, "dbd/huntress/attack"..math.random(4,5)..".mp3" )
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(1,100)
	end
	
	if self.AttackSet == 3 and CurTime() > self.AttackSoundCD then

	
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = 4
	self.AttackSound = CreateSound( self, "dbd/huntress/attack"..math.random(6,9)..".mp3" )
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(1,100)
	end

	if self.AttackSet == 4 and CurTime() > self.AttackSoundCD then

	
	self.AttackSoundCD = CurTime() + 1
	self.AttackSet = math.random(1,2)
	self.AttackSound = CreateSound( self, "dbd/huntress/attack"..math.random(10,12)..".mp3" )
	self.AttackSound:SetSoundLevel(80)
	self.AttackSound:PlayEx(1,100)
	end



	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StartLullabye()
	if self.HasLullabye ~= true then return end
	if self.LullabyeSound then return end

	self.LullabyeSound = CreateSound(self, "dbd/huntress/mu_k08_lullaby.wav")
	if not self.LullabyeSound then return end

	self.LullabyeOn = true
	self.LullabyeSound:SetSoundLevel(100)
	self.LullabyeSound:PlayEx(self.LullabyeVolume, 92)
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

	local steptype = "barefoot"

	if self:GetBodygroup(1) == 0 || self:GetBodygroup(1) == 2 then
	steptype = "barefoot"
	else
	steptype = "boots"
	end

    local trace = util.TraceLine({
        start = pos,
        endpos = pos - up * 50,
        filter = self
    })

    if not trace.HitWorld then return end

    local footstep = FootstepMaterials[trace.MatType]
    if footstep then
        self.SoundTbl_FootStep = {"dbd/shared/"..steptype.."/"..footstep.sounds.."_run_"..math.random(1,10)..".mp3"}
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
	return self.Aiming
end

-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self.HatchetCD = CurTime() + 4
	self:Custom_PlaySequence("Destroy",1)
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
	self:EmitSound("dbd/huntress/arm"..math.random(1,3)..".mp3",80,100)

	self.LullabyeToggleCD = CurTime() + 2
	self:MuteLullabye()
	self.LullabyeToggleCD = CurTime() + self.LungeTime
	self:UnmuteLullabye()
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	local cd = math.Round(self.HatchetCD-CurTime(),0)
	self.HatchetCD = CurTime() + cd + 2
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self:WeaponSwingEffect()
	self:DBDFPV_ForcePlayerLook(1.4,true,false)
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/huntress/swing"..math.random(1,3)..".mp3",80,100)
	self:DoAttackSound()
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
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:EmitSound("dbd/huntress/swing"..math.random(1,3)..".mp3",80,100)
	self:DoAttackSound()
	self.MeleeCD = CurTime() + 1.5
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

	self:WeaponSwingEffect()
	
	local cds = self.WipeTime + 0.15

	self:DoPropDamage()
	self.IsWiping = true
	self.MeleeDamageCD = CurTime() + cds
	self.OpenCD = CurTime() + cds
	self.DisplayCD = CurTime() + cds
	self.HatchetCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/huntress/swing"..math.random(1,3)..".mp3",80,100)
	self:DoAttackSound()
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
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
	self:EmitSound("dbd/huntress/clean"..math.random(1,2)..".mp3",70,100)
	end end)

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)
	
	timer.Simple(cds,function() if IsValid(self) then
	self.RunSpeed = self.CurrentWalkSpeed
	self.WalkSpeed = self.CurrentRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end)
end
------------------------------------------------
function ENT:DoImpactSound()
	if CurTime() > self.ImpactSoundCD then
	self:EmitSound("dbd/huntress/impact"..math.random(1,3)..".mp3",70,100)
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	self:ForceEndHatchet()
	self:MuteLullabye()
	self.LullabyeToggleCD = CurTime() + 4

	self:StunSoundCode()

	self:DBDFPV_ForcePlayerLook(2.7,true,true)
end
------------------------------------------------
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/huntress/stun"..math.random(1,3)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 3
	self.StunSound = CreateSound( self, "dbd/huntress/stun"..math.random(4,5)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	

	if self.StunSet == 3 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 4
	self.StunSound = CreateSound( self, "dbd/huntress/stun"..math.random(6,9)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	

	if self.StunSet == 4 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/huntress/stun"..math.random(10,11)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.HatchetCD = CurTime() + 2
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
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetFOV(0)
end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	self:DBDFPV_HandlePlayerFOV()

	-- Recover lullaby if CreateSound failed or the sound channel died.
	if self.HasLullabye and CurTime() > (self.DBD_LullabyeRetryCD or 0) then
		local needsRestart = not self.LullabyeSound
		if self.LullabyeSound and self.LullabyeOn and isfunction(self.LullabyeSound.IsPlaying) and not self.LullabyeSound:IsPlaying() then
			needsRestart = true
		end
		if needsRestart then
			self.DBD_LullabyeRetryCD = CurTime() + 3
			if self.LullabyeSound then self.LullabyeSound:Stop() end
			self.LullabyeSound = nil
			self:StartLullabye()
		end
	end

	if self.Aiming and CurTime() > self.PowerAddT then
	local max = 5000
	self.ThrowPower = math.min(max,self.ThrowPower + 1 + (math.Round(self.ThrowPower*0.06,1)))

	if self.ThrowPower == max then
	self.PowerAddT = CurTime() + 120
	self:EmitSound("dbd/huntress/charge_full.mp3",0,100)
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
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.AttackSound)
	self:Custom_StopSound(self.PrepareSound)
	self:Custom_StopSound(self.ThrowSound)
	self:Custom_StopSound(self.LullabyeSound)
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
