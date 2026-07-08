if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Trapper"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/trapper_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDTRAPPER"}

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
ENT.PlacingTrap = false
ENT.TrapBarProg = 0
ENT.TrapSetFraction = 0
ENT.TrapSetDrainMultiplier = 0.4
ENT.DisplayCD = 0
ENT.PickUpCD = 0
ENT.AITrapChanceDelay = 0
ENT.AITrapTime = 5
ENT.AITrapChanceMax = 3

ENT.TrapPlaceCD = 0
ENT.TrapPlaceCDAdd = 3
ENT.TrapSearchCD = 0
ENT.MinTrapDistance = 100
ENT.TrapLifeTime = 120
ENT.TrapTime = 5
ENT.TrapDamage = 25
ENT.CanSelfTrap = false
ENT.SelfTrapCD = 0
ENT.SelfTrapCDTime = 15
ENT.IsCaughtInTrap = false
ENT.MaxTraps = 10
ENT.Inventory = 10
ENT.TrapDespawn = true
ENT.AITrapManage = true
ENT.AITrapManageMin = 40
ENT.AITrapManageMax = 75
ENT.AITrapManageCD = 0
ENT.TargetedTrap = nil
ENT.PlaceHasteSpeed = 100
ENT.PlaceHasteDuration = 3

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
    offset = Vector(10, 4, 40),
    distance = 100,
	eyepos = false
  },
  {
    offset = Vector(12, 0, 0),
    distance = 0,
    eyepos = true
  }
}
ENT.PossessionBinds = {
  [IN_ATTACK] = {{
  }},
  [IN_ATTACK2] = {{
    coroutine = false,
    onkeydown = function(self)
	local ply = self:GetPossessor()
	if self.HasPower == true and CurTime() > self.TrapPlaceCD and !self:IsMeleeBusy() then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.MinTrapDistance)) do 
	self.TrapSearchCD = CurTime() + 1
	if v.IsDBDItem == true then return
	end 
	end

	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*5,self:GetForward()*60 + self:GetUp()*25,self)
	
	if !trace.HitWorld then
	self:PlaceBearTrapCode()
	self.TrapPlaceCD = CurTime() + self.TrapPlaceCDAdd
	end  
	
	if trace.HitWorld then
	ply:PrintMessage(4,"Too close to wall or solid object to place trap")
	end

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
		if not att then return end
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
	self.FPVBase:DeleteOnRemove(self.FPVWep)
	self:DeleteOnRemove(self.FPVWep)
	self.FPVWep:SetParent(self.FPVBase)
	self.FPVWep:AddEffects( EF_BONEMERGE )
	self.FPVWep:SetAngles(self.FPVBase:GetAngles())
	self.FPVWep:SetPos(self.FPVBase:GetPos())
	self.FPVWep:SetModel("models/dbd/wepmodels/trapper_wep1.mdl")
	
	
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


------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self.TrapPlaceCD = CurTime() + math.max(3,self.TrapPlaceCDAdd*0.5)
	self:SetupFPVBase()
	self:SetNW2Angle('DBDNBFPV_AngleOffset',Angle(0,0,0))
	---------- Weapon ---------
	
	self.WeaponEnt = ents.Create("prop_physics")
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trapper_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	self.WeaponEnt:SetNW2Bool('DBDNB_IsNoDraw',false)

	-- initialize inventory
	self.MaxTraps = self.MaxTraps or 10
	self.Inventory = self.MaxTraps
	self.TrapDespawn = true
	self.AITrapManageCD = CurTime() + math.random(self.AITrapManageMin, self.AITrapManageMax)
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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_trapper_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.RunSpeed = Creator:GetInfoNum( "dbd_trapper_speed", 322 )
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

	if Creator:GetInfoNum( "dbd_killer_cankickdoors", 1 ) == 1 then self.CanKickDoors = true else self.CanKickDoors = false end
	
	if Creator:GetInfoNum( "dbd_killer_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	if Creator:GetInfoNum( "dbd_killer_climb", 1 ) == 0 then self.ClimbLedges = false else self.ClimbLedges = true end
	
	if Creator:GetInfoNum( "dbd_killer_checklockers", 1 ) == 0 then self.UseLockers = false else self.UseLockers = true end

	if Creator:GetInfoNum( "dbd_killer_wipelimit", 1 ) == 0 then self.WipeLimit = false else self.WipeLimit = true end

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

	--- Stun Settings ---

	if Creator:GetInfoNum( "dbd_killer_stunenabled", 1 ) == 0 then self.StunAllowed = false end
	if Creator:GetInfoNum( "dbd_killer_allowblast", 1 ) == 0 then self.AllowBlastStun = false end
	if Creator:GetInfoNum( "dbd_killer_allowgeneral", 1 ) == 0 then self.AllowGeneral = false end

	self.GeneralDamageTres = Creator:GetInfoNum( "dbd_killer_generaldmgtres", 1 )
	self.GeneralDamageChance = Creator:GetInfoNum( "dbd_killer_generaldmgchance", 1 )


	self.TrapPlaceCDAdd = Creator:GetInfoNum( "dbd_killer_trapcd", 1 )
	self.MinTrapDistance = Creator:GetInfoNum( "dbd_trapper_mintrapdist", 1 )
	self.TrapLifeTime = Creator:GetInfoNum( "dbd_trapper_traplife", 1 )
	self.TrapTime = Creator:GetInfoNum( "dbd_trapper_traptime", 1 )
	self.TrapDamage = Creator:GetInfoNum( "dbd_trapper_trapdamage", 1 )
	self.SelfTrapCDTime = Creator:GetInfoNum( "dbd_trapper_selftrap_cd", 1 )
	self.MaxTraps = Creator:GetInfoNum( "dbd_trapper_trapinventory", 10 )
	self.TrapDespawn = Creator:GetInfoNum( "dbd_trapper_trap_despawn", 1 ) == 1
	self.AITrapManage = Creator:GetInfoNum( "dbd_trapper_ai_trapmanage", 1 ) == 1
	self.AITrapManageMin = Creator:GetInfoNum( "dbd_trapper_ai_trapmanage_min", 10 )
	self.AITrapManageMax = Creator:GetInfoNum( "dbd_trapper_ai_trapmanage_max", 30 )
	self.AITrapTime = Creator:GetInfoNum( "dbd_trapper_ai_trap_chance_time", 5 )
	self.AITrapChanceMax = Creator:GetInfoNum( "dbd_trapper_ai_trap_chance_max", 3 )
	self.PlaceHasteSpeed = Creator:GetInfoNum( "dbd_trapper_trap_placehaste_speed", 100 )
	self.PlaceHasteDuration = Creator:GetInfoNum( "dbd_trapper_trap_placehaste_duration", 3 )
	if Creator:GetInfoNum( "dbd_trapper_m1stop", 1) == 1 then self.StopWhileAttacking = true else self.StopWhileAttacking = false end

	if Creator:GetInfoNum( "dbd_trapper_selftrap", 1 ) == 1 then self.CanSelfTrap = true else self.CanSelfTrap = false end

	-- initialize inventory from ConVar
	self.Inventory = self.MaxTraps

	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_trapper_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end
	
	

	if Creator:GetInfoNum( "dbd_trapper_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_trapper_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_trapperr_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_trapperr_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_trapper_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,4))
	self:SetBodygroup(1,math.random(0,4))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trapper_wep"..math.random(1,11)..".mdl")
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
	
	if event == "DBDMori.WeaponSwing" then
	self:EmitSound("dbd/trapper/swing"..math.random(1,3)..".mp3",70,math.random(95,110))
	end

	if event == "DBDMori.BloodSplatter" then
	self:EmitSound("dbd/trapper/impact"..math.random(1,3)..".mp3",80,100)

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
				self.TrapPlaceCD = CurTime() + math.Round(self.TrapPlaceCD-CurTime(),0) + math.random(2,4)
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end
------------------------------------------------   
function ENT:PerformMori(moritarget)
	---------- variables -----------------
	local moriname = "MoriK01"
	local kseq = self:LookupSequence("Mori")
	local kdur = self:SequenceDuration(kseq) or 1
	local attn = self:LookupAttachment("Mori")
	local attach = self:GetAttachment(attn)
	local seq = moritarget:LookupSequence(moriname)
	local pos = self:GetPos() + self:GetForward()*-70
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
			moritarget:DoMori("MoriK01")
			end

		end end)
end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.TrapPlaceCD = CurTime() + num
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
	return self.TrapPlaceCD
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 1
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/trapper/breath"..math.random(1,3)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/trapper/breath"..math.random(4,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)	
	self.BreathCD = CurTime() + math.random(3,4)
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
	
	----------- Trap Cooldown --------------
	if CurTime() < self.TrapPlaceCD then
	local cd = math.Round(self.TrapPlaceCD-CurTime(),0)
	self:SetNWInt('DBDTrapper_TrapCD',cd)
	else
	self:SetNWInt('DBDTrapper_TrapCD',0)
	end

	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)
	
	self:SetNWBool('DBDTrapper_PlacingTrap',self.PlacingTrap)
	self:SetNWBool('DBDNB_Kicking',self.IsKicking)
	self:SetNWBool('DBDTrapper_HasTargetTrap',IsValid(self.TargetedTrap))
	
	-- Inventory count for HUD
	self:SetNWInt('DBDTrapper_Inventory', self.Inventory or 0)

	-------------- Trap Visibility Check ---------
	
	for k,v in pairs(ents.FindByClass("dbd_trappertrap")) do
	if v:GetOwner() == self then
	if self:VisibleVec(v:GetPos() + v:GetUp()*50) then
	v:SetNWBool('DBDTrapper_TrapVisible',false)
	else
	v:SetNWBool('DBDTrapper_TrapVisible',true)
	end
	end
	end

	-------------- Trap Set Bar ---------

	local trapFraction = self.TrapSetFraction or 0
	if self.PlacingTrap then
		local trapRemaining = math.max(0, self.TrapBarProg - CurTime())
		trapFraction = (self.TrapBarProg > 0) and math.Clamp(1 - trapRemaining / 2.8, 0, 1) or 0
		self.TrapSetFraction = trapFraction
	else
		self.TrapSetFraction = math.Approach(self.TrapSetFraction or 0, 0, FrameTime() * self.TrapSetDrainMultiplier / 2.8)
		trapFraction = self.TrapSetFraction
	end
	self:SetNWFloat('DBDTrapper_SetFraction',trapFraction)

end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:SearchNearbyTraps()
	self:CheckSelfTrapStatus()
	self:AITrapManagement()
	self:PossessorPickupTrap()	

	---------- PCam Positioning -------------
	if IsValid(self.PCam) and self.PerformingMori then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(25,-145,-90))
	self.PCam:SetParent(self,attachment)

	end


	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end

----- Power Setup ------

function ENT:PossessorPickupTrap()
	if self:IsPossessed() then
		local ply = self:GetPossessor()
		if IsValid(self.TargetedTrap) and CurTime() > self.TrapPlaceCD and ply:KeyDown(IN_ATTACK2) then
				if self.Inventory < self.MaxTraps then
					self.Inventory = math.min(self.MaxTraps, self.Inventory + 1)
					local pickupSound = CreateSound(self, "dbd/trapper/traparm.mp3")
					pickupSound:Play()
					timer.Simple(0.25, function() if IsValid(pickupSound) then pickupSound:Stop() end end)
					self.TrapPlaceCD = CurTime() + 1
					self.TargetedTrap:Remove()
					self:DBDFPV_ForcePlayerLook(1,true,false)
					self.MeleeCD = CurTime() + 1
				end
		end
	end

end
------------------------------------------------
function ENT:CheckSelfTrapStatus()
	if self.IsCaughtInTrap == true and !self:IsOnGround() then
		self.IsCaughtInTrap = false
	end
end
------------------------------------------------
function ENT:GetCaughtInTrap(trap)
	if self.CanSelfTrap == true and CurTime() > self.SelfTrapCD and !self.IsCaughtInTrap then
		self.IsCaughtInTrap = true
		self.SelfTrapCD = CurTime() + self.SelfTrapCDTime
		self.TrapPlaceCD = CurTime() + self.SelfTrapCDTime
		self.MeleeCD = CurTime() + 4
		self.StunCD = CurTime() + 3
		self.DoorCheckCD = CurTime() + 4
		
		self:EmitSound("dbd/trapper/stun4.mp3", 80, 100)
		self:EmitSound("dbd/trapper/disarm"..math.random(1,2)..".mp3", 70, 100)
		self:EmitSound("dbd/trapper/impact"..math.random(1,3)..".mp3", 70, 100)
		
		self:Custom_PlaySequence("Caught", 1)
		
		timer.Simple(0.1, function()
			if IsValid(self) and IsValid(trap) then
				self.IsCaughtInTrap = false
				-- Reset the trap
				trap.Triggered = false
				trap.IsArmed = false
				trap:SetSequence(0)
				timer.Simple(2, function()
					if IsValid(trap) then
						trap:SetSequence(1)
						trap.IsArmed = true
					end
				end)
			end
		end)
	end
end
------------------------------------------------
function ENT:AITrapManagement()
	-- Only run if not possessed, AI trap management is enabled, and not doing other activities
	if self:IsPossessed() or not self.AITrapManage or self:IsMeleeBusy() or self.IsKicking or self.SearchingLocker then
		return
	end

	-- Check if it's time to target a trap
	if not IsValid(self.TargetedTrap) and CurTime() > self.AITrapManageCD and not self:HasEnemy() then
		-- Find all owned traps
		local ownedTraps = {}
		for k, v in pairs(ents.FindByClass("dbd_trappertrap")) do
			if IsValid(v) and v:GetOwner() == self then
				table.insert(ownedTraps, v)
			end
		end

		-- Pick a random trap if any exist
		if #ownedTraps > 0 then
			self.TargetedTrap = ownedTraps[math.random(1, #ownedTraps)]
		else
			-- No traps, restart timer
			self.AITrapManageCD = CurTime() + math.random(self.AITrapManageMin, self.AITrapManageMax)
		end
	end

	-- Path to targeted trap
	if IsValid(self.TargetedTrap) and not self:HasEnemy() then
		local trapPos = self.TargetedTrap:GetPos()
		local distance = self:GetPos():Distance(trapPos)

		if distance > 75 then
			-- Path to trap
			self:AddPatrolPos(trapPos)
		else
			-- Reached trap, flip coin
			local coinFlip = math.random(0, 1)
			
			if coinFlip == 1 then
				-- Heads: Pick up trap (if inventory has space)
				if self.Inventory < self.MaxTraps then
					self.Inventory = math.min(self.MaxTraps, self.Inventory + 1)
					local pickupSound = CreateSound(self, "dbd/trapper/traparm.mp3")
					pickupSound:Play()
					timer.Simple(0.25, function() if IsValid(pickupSound) then pickupSound:Stop() end end)
					self.TrapPlaceCD = CurTime() + 1
					self.TargetedTrap:Remove()
					self.MeleeCD = CurTime() + 1
					
				end
			else
				-- Tails: Reset trap (if it's disarmed)
				if self.TargetedTrap.Triggered and not self.TargetedTrap.IsArmed then
					self.TargetedTrap.Triggered = false
					self.TargetedTrap.IsArmed = true
					self.TargetedTrap:SetNWBool('DBDTrapper_TrapTriggered', false)
					self.TargetedTrap:SetSequence(1)
					self.TargetedTrap.TrapCD = CurTime() + self.SelfTrapCDTime
					self.SelfTrapCD = CurTime() + self.SelfTrapCDTime
					self.TrapPlaceCD = CurTime() + 1
					local resetSound = CreateSound(self, "dbd/trapper/traparm.mp3")
					resetSound:Play()
					timer.Simple(0.25, function() if IsValid(resetSound) then resetSound:Stop() end end)
					self:Custom_PlaySequence("Settrap", 0.7)
					
					self.DisplayCD = CurTime() + 3
					self.MeleeCD = CurTime() + 3
				end
			end
			-- Clear target and restart timer
			self.TargetedTrap = nil
			self.AITrapManageCD = CurTime() + math.random(self.AITrapManageMin, self.AITrapManageMax)
		end
	end
end

------------------------------------------------   
function ENT:SearchNearbyTraps() 
	if self.HasPower == true and !self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and !IsValid(self:GetNemesis()) and CurTime() > self.TrapPlaceCD and CurTime() > self.TrapSearchCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.MinTrapDistance)) do 
	self.TrapSearchCD = CurTime() + 1
	if v.IsDBDItem == true then return
	end
	end

	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*5,self:GetForward()*60 + self:GetUp()*25,self)
	
	if !trace.HitWorld and CurTime() > self.TrapPlaceCD then
		-- only place if inventory available (if inventory not managed, fall back to placing)
		if not self.Inventory or self.Inventory > 0 then
			if self.AITrapChanceDelay <= CurTime() and not self:HasEnemy() then
				if math.random(1,self.AITrapChanceMax) == 1 then
					self:PlaceBearTrapCode()
				end
				self.AITrapChanceDelay = CurTime() + self.AITrapTime
			end
		end
	end

	end
end
------------------------------------------------   
function ENT:PlaceBearTrapCode()
	if self.Inventory == 0 then 
		local ply = self:GetPossessor()
		ply:PrintMessage(4,"Not enough traps in inventory!")
		return 
	end
	if CurTime() > self.TrapPlaceCD then
	self.PickUpCD = CurTime() + 3
	self.PlacingTrap = true
	local remaining = 2.8 * (1 - math.Clamp(self.TrapSetFraction or 0, 0, 1))
	self.TrapBarProg = CurTime() + remaining
	self.MeleeCD = CurTime() + remaining
	self.DoorCheckCD = CurTime() + remaining
	self:Custom_PlaySequence("Settrap",0.7)	
	local dur = self:SequenceDuration("Settrap")
	self:DBDFPV_ForcePlayerLook(2.6,true,true)
	self.DisplayCD = CurTime() + 3
	
	timer.Simple(remaining,function() if IsValid(self) then
		self.PlacingTrap = false
		self.TrapSetFraction = 0
		self.WalkSpeed = self.WalkSpeed + self.PlaceHasteSpeed
		self.RunSpeed = self.RunSpeed + self.PlaceHasteSpeed
		self.CurrentRunSpeed = self.RunSpeed + self.PlaceHasteSpeed
		self.CurrentWalkSpeed = self.WalkSpeed + self.PlaceHasteSpeed
		timer.Simple(self.PlaceHasteDuration,function() if IsValid(self) then
			if self.IsWiping == false then
				self.WalkSpeed = self.DefaultRunSpeed
				self.RunSpeed = self.DefaultRunSpeed
			end
			self.CurrentRunSpeed = self.DefaultRunSpeed
			self.CurrentWalkSpeed = self.DefaultRunSpeed
		end end)
	end end)
	
	timer.Simple(0.5,function() if IsValid(self) then
	self.TrapPlaceCD = CurTime() + self.TrapPlaceCDAdd + 3
	self.SelfTrapCD = CurTime() + self.SelfTrapCDTime
	-- decrement inventory when placing
	if self.Inventory and self.Inventory > 0 then
		self.Inventory = math.max(0, self.Inventory - 1)
	end
	local beartrap = ents.Create("dbd_trappertrap")
	
	beartrap:SetPos(self:GetPos() + self:GetUp()*0 + self:GetForward()*35 + self:GetRight()*0)
	beartrap:SetAngles(self:GetAngles() + Angle(0,85,0))
	beartrap:SetOwner(self)
	self:AddEntityRelationship( beartrap, D_LI, 99 )
	beartrap:AddEntityRelationship( self, D_LI, 99 )
	beartrap:Spawn()
	beartrap:DropToFloor()
	beartrap.TrapDamage = self.TrapDamage
	beartrap.TrapLifeTime = self.TrapLifeTime
	beartrap.TrapTime = self.TrapTime
	self:EmitSound("dbd/trapper/traparm.mp3",70,math.random(85,95))
	end end)
	end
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
	return self.PlacingTrap
end

-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self.TrapPlaceCD = CurTime() + 4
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
	self:EmitSound("dbd/trapper/arm"..math.random(1,3)..".mp3",80,100)
	self:PlayFPVGesture(ACT_MELEE_ATTACK1)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	local cd = math.Round(self.TrapPlaceCD-CurTime(),0)
	self.TrapPlaceCD = CurTime() + cd + 2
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
	self:EmitSound("dbd/trapper/swing"..math.random(1,3)..".mp3",80,100)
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
	self:EmitSound("dbd/trapper/swing"..math.random(1,3)..".mp3",80,100)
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
	self.TrapPlaceCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/trapper/swing"..math.random(1,3)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self:PlayFPVGesture(self.WipeGest)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
	self:EmitSound("dbd/trapper/clean"..math.random(1,2)..".mp3",70,100)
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
	self:EmitSound("dbd/trapper/impact"..math.random(1,3)..".mp3",80,100)
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	self:StunSoundCode()
	self.TrapPlaceCD = CurTime() + 2.5 
	self:DBDFPV_ForcePlayerLook(1.7,true,true)
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/trapper/stun"..math.random(1,2)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/trapper/stun"..math.random(3,4)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end	
end
------------------------------------------------  
function ENT:OnPossessed() 
	self.TrapPlaceCDAdd = math.max(1,self.TrapPlaceCDAdd*0.5)
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed

	if IsValid(self.FPVBase) then
	self:CycleViewPresets()
	end
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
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
	
	-- Remove all bear traps owned by this Trapper
	for k, v in pairs(ents.FindByClass("dbd_trappertrap")) do
		if IsValid(v) and v:GetOwner() == self then
			v:Remove()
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
