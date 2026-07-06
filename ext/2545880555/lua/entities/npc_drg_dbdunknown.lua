if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Unknown"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/unknown_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDUNKNOWN"}

ENT.MoriProp = nil
ENT.MoriAngOffset = 0
ENT.MoriSurv = nil

ENT.ChatterCD = 0
ENT.ChatterCharges = 0
ENT.Gender = "male"

ENT.ChatterSound = nil
ENT.NormalSound = nil
ENT.ChatterSet = 1

ENT.ChatterRate = 1
ENT.HChatterRate = 1

-- Power --

ENT.UseUVX = true


ENT.Aiming = false
ENT.TPReady = false

ENT.AimReady = false
ENT.ABonus = 2
ENT.AimDur = 0
ENT.AIAimCancelCD = 0
ENT.AimCDTime = 5
ENT.ACharges = 0

ENT.AITPCD = 0
ENT.TPCD = 0

-- Husk --

ENT.CreateHusks = true
ENT.ShouldDeleteHusk = true
ENT.MaxHusks = 10

ENT.HuskCD = 0
ENT.HCharges = 0
ENT.HuskDur = 20
ENT.HBonus = 3

ENT.UseTeleport = true
ENT.TPCharges = 0
ENT.TPDur = 15
ENT.TPBonus = 4

-- UVX --

ENT.UVXModel = nil
ENT.MaxCharges = 1000
ENT.DrainRate = 3.1

ENT.UVXDamage = 50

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

ENT.TimerStartSound = nil
ENT.HTSCD = 0

ENT.SwingSound = nil
ENT.SwingSet = 1
ENT.SwingSndCD = 0


ENT.EyeBone = "joint_Head_02"

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionPrompt = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 15, 45),
    distance = 100,
	eyepos = false
  },
  {
    offset = Vector(8, -1, 4),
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


------- Basic Setup -------

------------------------------------------------  
function ENT:CustomInitialize_Personal()
	self.HuskDur = self.HuskDur*1000
	self.TPDur = self.TPDur*1000
	self.AimCDTime = self.AimCDTime*1000
	self.ACharges = self.AimCDTime*0.95
	self.TPCD = CurTime() + 0.5
	self.ACD = CurTime() + 1
	self.ChatterCharges = math.random(0,3500) 
	---------- Weapon ---------
	
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/unknown_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

	self.UVXModel = ents.Create("prop_dynamic")
	
	self.UVXModel:SetModel("models/dbd/wepmodels/unknown_swep1.mdl")
	self.UVXModel:SetParent(self)
	self.UVXModel:AddEffects(EF_BONEMERGE)
	self.UVXModel:SetPos(self:GetPos())
	self.UVXModel:SetNoDraw(true)

	timer.Simple(0.1,function() if IsValid(self) then end end)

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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_unknown_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_unknown_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_unknown_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_unknown_speed", 1 )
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

	
	if Creator:GetInfoNum( "dbd_unknown_useuvx", 1 ) == 0 then self.UseUVX = false end

	if Creator:GetInfoNum( "dbd_unknown_usetp", 1 ) == 0 then self.UseTeleport = false end

	if Creator:GetInfoNum( "dbd_unknown_deleteold", 1 ) == 0 then self.ShouldDeleteHusk = false end

	self.MaxHusks = Creator:GetInfoNum( "dbd_unknown_maxhusks", 1 )	

	self.HuskDur = Creator:GetInfoNum( "dbd_unknown_huskdur", 1 )	
	self.HBonus = Creator:GetInfoNum( "dbd_unknown_huskboost", 1 )	

	self.TPDur = Creator:GetInfoNum( "dbd_unknown_tpcd", 1 )	
	self.TPBonus = Creator:GetInfoNum( "dbd_unknown_tpboost", 1 )

	self.AimCDTime = Creator:GetInfoNum( "dbd_unknown_aimcd", 1 )*1000
	self.ACharges = self.AimCDTime*0.95
	self.ABonus = Creator:GetInfoNum( "dbd_unknown_aimboost", 1 )

	self.HuskDur = self.HuskDur*1000
	self.TPDur = self.TPDur*1000

	self.MaxCharges = Creator:GetInfoNum( "dbd_unknown_weakenedcharges", 1 )
	self.DrainRate = Creator:GetInfoNum( "dbd_unknown_drainrate", 1 )
	self.UVXDamage = Creator:GetInfoNum( "dbd_unknown_uvxdamage", 1 )

	self.ChatterRate = Creator:GetInfoNum( "dbd_unknown_chatterrate", 1 )
	self.HChatterRate = Creator:GetInfoNum( "dbd_unknown_huskchatterrate", 1 )

	self:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_unknown_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(70)
		
		self.StepSound:PlayEx(self.StepVolume,80)

		self:EmitSound("dbd/shared/add_medium_"..math.random(1,9)..".mp3",50,125)
    end
	
	if event == "DBD.TentacleEmerge" then
		if IsValid(self.MoriProp) then self.MoriProp:SetRenderMode(RENDERMODE_NORMAL) end

		if IsValid(self:GetNW2Entity('DBDUnknown_DustOrigin',nil)) then
		self:GetNW2Entity('DBDUnknown_DustOrigin',nil):EmitSound("dbd/unknown/sfx_k35_mori_tentacule_goingout_01.mp3",70,100)
		end
	end

	if event == "DBD.TentacleImpact" then
		self.MoriAngOffset = 30

		if IsValid(self:GetNW2Entity('DBDUnknown_DustOrigin',nil)) then
		self:GetNW2Entity('DBDUnknown_DustOrigin',nil):EmitSound("dbd/unknown/sfx_k35_mori_tentacule_impact_01.mp3",70,100)
		self:GetNW2Entity('DBDUnknown_DustOrigin',nil):EmitSound("dbd/unknown/sfx_k35_mori_tentacule_absorb_01.mp3",50,100)
	end
	end

	if event == "DBD.StartDustEmit" then
		self:SetNW2Bool('DBDUnknown_EmitDust',true)
	end

	if event == "DBD.TentacleEnd" then
		if IsValid(self.MoriBase) then
		self.MoriBase:SetRenderMode(RENDERMODE_TRANSALPHA)
		local col = self.MoriBase:GetColor()
		local alpha = 255
		 timer.Create("DBDUnknown_MoriSurvFadeaway"..self:EntIndex(),0.05,100,function() if IsValid(self.MoriBase) then
		alpha = math.max(0,alpha - 15)
		self.MoriBase:SetColor(Color(col.r,col.g,col.b,alpha))
		end end)
		end

	local dprp = self:GetNW2Entity('DBDUnknown_DustVictim',nil)
	if IsValid(dprp) then dprp:SetPos(self:GetPos() + self:GetForward()*200 + self:GetUp()*-5) end
	
	local dprp2 = self:GetNW2Entity('DBDUnknown_DustOrigin',nil)
	if IsValid(dprp2) then dprp2:SetPos(self:GetPos() + self:GetForward()*235 + self:GetUp()*32) end

	end

	if event == "DBD.HideTentacle" then
	if IsValid(self.MoriProp) then self.MoriProp:SetRenderMode(RENDERMODE_NONE) end

	end

	if event == "DBD.EndDustEmit" then
		self.MoriAngOffset = 0
		self:SetNW2Bool('DBDUnknown_EmitDust',false)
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

	------ Basic Sounds -----

local basiceventsounds = {
	["DBDLocker.Slam"]      = { "dbd/lockerent/closefast.mp3", 90, 100 },
	["DBDLocker.CloseSlow"] = { "dbd/lockerent/closeslow.mp3", 90, 100 },
	["DBDLocker.Stinger"]   = { "dbd/lockerent/stinger.mp3", 90, 100 },
	["DBD.Gallop"]          = { "dbd/unknown/sfx_k35_mori_footsteps_01.mp3", 70, 100 }
}

local randomeventsounds = {
	["DBDLocker.OpenFast"]  = { "dbd/lockerent/open", 2, 90, 100 },
	["DBDLocker.CloseFast"] = { "dbd/lockerent/squeak", 2, 90, 100 },
	["DBDLocker.Attack"]    = { "dbd/lockerent/wood", 4, 90, 100 },
	["DBD.DropGrunt"]       = { "dbd/unknown/grunt_extra_", 8, 70, 100 }
}

local randomSound = randomeventsounds[event]
if randomSound then
	self:EmitSound(
		randomSound[1] .. math.random(1, randomSound[2]) .. ".mp3",
		randomSound[3],
		randomSound[4]
	)
	return
end

local staticSound = basiceventsounds[event]
if staticSound then
	self:EmitSound(staticSound[1], staticSound[2], staticSound[3])
end

	----- Mori Extra Sounds -------

local events = {
	["DBD.BoneCrack"] = "dbd/unknown/sfx_k35_mori_legs_break_01.mp3",
	["DBD.BackOpen"] = "dbd/unknown/sfx_k35_mori_back_open_01.mp3",
	["DBD.TentacleEnd"] = "dbd/unknown/sfx_k35_mori_survivor_dissolve_01.mp3",
	["DBD.FinalCrack"] = "dbd/unknown/sfx_k35_mori_legs_break_01.mp3"
}

local dustog = self:GetNW2Entity("DBDUnknown_DustOrigin")

if not IsValid(dustog) then return end

if event == "DBD.MoriDialogue" then
	dustog:EmitSound("dbd/unknown/male/dialogue/mimic/mori_" .. math.random(1, 11) .. ".mp3", 75, 100)
	return
end

local soundPath = events[event]
if soundPath then
	dustog:EmitSound(soundPath, 70, 100)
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
				self.RandomPlayerCD = CurTime() + math.Round(self.RandomPlayerCD-CurTime(),0) + 2 
				self.MoriSearchCD = CurTime() + 0.1
			end
		end

	end
end
------------------------------------------------   
function ENT:PerformMori(moritarget)
	if !self.Aiming then
	---------- variables -----------------
	local moriname = "MoriK35"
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
	self.HuskCD = CurTime() + kdur + 1
	self.TPCD = CurTime() + kdur + 1

		-- Mori Prop --

	self.MoriProp = ents.Create("prop_dynamic")
	
	self.MoriProp:SetModel("models/dbd/wepmodels/unknown_moriprop.mdl")
	self.MoriProp:SetParent(self)
	self.MoriProp:SetPos(self:GetPos())
	self.MoriProp:SetAngles(self:GetAngles())
	self.MoriProp:SetRenderMode(RENDERMODE_NONE)
	
	self.MoriProp:ResetSequenceInfo()
	self.MoriProp:SetSequence(1)

	--- create dust particle origin ---

	local dprp = ents.Create("prop_dynamic")
	dprp:SetRenderMode(RENDERMODE_NONE)
	dprp:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	dprp:SetPos(self:GetPos() + self:GetForward()*200)
	dprp:DrawShadow(false)
	dprp:Spawn()
	self:SetNW2Entity('DBDUnknown_DustVictim',dprp)

	local dprp2 = ents.Create("prop_dynamic")
	dprp2:SetRenderMode(RENDERMODE_NONE)
	dprp2:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	dprp2:SetPos(self:GetPos() + self:GetForward()*250)
	dprp2:DrawShadow(false)
	dprp2:Spawn()
	self:SetNW2Entity('DBDUnknown_DustOrigin',dprp2)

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

				timer.Simple(kdur,function()
				if IsValid(moritarget) then
				moritarget:Remove()
				end 
				end)

				timer.Simple(kdur - 1,function()



				if IsValid(self) then

				self.PerformingMori = false 
				self:SetGodMode(false) 
				self:SetNWBool('DBD_Undetectable',false)
				self:SetNWBool('DBD_NoChase',false)	
				self:SetNWBool('DBD_NoChase',false)
				self:SetNWBool('DBD_NoStain',false)	
				self:SetNW2Entity('DBDUnknown_DustVictim',nil)


				if IsValid(self.MoriProp) then self.MoriProp:Remove() end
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
			moritarget:DoMori("MoriK35")
			end

		end end)
	end
end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.ACD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
	self.ChatterCD = CurTime() + num + 2
end
------------------------------------------------
function ENT:Custom_LockerOpen()
	self.HuskCD = CurTime() + 3
end
------------------------------------------------
function ENT:PowerCooldown()
	return 0
end
------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 3
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/unknown/status_breath_"..math.random(1,3)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end

	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 3
	self.BreathSet = 3
	self.BreathSound = CreateSound( self, "dbd/unknown/status_breath_"..math.random(4,6)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end

	if self.BreathSet == 3 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 3
	self.BreathSet = 3
	self.BreathSound = CreateSound( self, "dbd/unknown/status_breath_"..math.random(7,9)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end

	if self.BreathSet == 4 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + 3
	self.BreathSet = math.random(1,2)
	self.BreathSound = CreateSound( self, "dbd/unknown/status_breath_"..math.random(10,16)..".mp3" )
	self.BreathSound:PlayEx(1,100)
	self.BreathSound:SetSoundLevel(self.BreathSoundLevel)
	end
	
	end
end
------------------------------------------------    
function ENT:DBD_SwingSound()
	if CurTime() > self.SwingSndCD then
	
	if self.SwingSet == 1 and CurTime() > self.SwingSndCD then
	
	self.SwingSndCD = CurTime() + 2
	self.SwingSet = 2
	self.SwingSound = CreateSound( self, "dbd/unknown/grunt_attack_"..math.random(1,3)..".mp3" )
	self.SwingSound:PlayEx(1,100)
	self.SwingSound:SetSoundLevel(80)
	end

	if self.SwingSet == 2 and CurTime() > self.SwingSndCD then
	
	self.SwingSndCD = CurTime() + 2
	self.SwingSet = 3
	self.SwingSound = CreateSound( self, "dbd/unknown/grunt_attack_"..math.random(4,5)..".mp3" )
	self.SwingSound:PlayEx(1,100)
	self.SwingSound:SetSoundLevel(80)
	end

	if self.SwingSet == 3 and CurTime() > self.SwingSndCD then
	
	self.SwingSndCD = CurTime() + 2
	self.SwingSet = math.random(1,2)
	self.SwingSound = CreateSound( self, "dbd/unknown/grunt_attack_"..math.random(6,7)..".mp3" )
	self.SwingSound:PlayEx(1,100)
	self.SwingSound:SetSoundLevel(80)
	end

end
end
------------------------------------------------
function ENT:PlayHuskTimerStinger()
	if self:IsPossessed() and CurTime() > self.HTSCD then
	local ply = self:GetPossessor()
	local filter = RecipientFilter()
	filter:AddPlayer(ply)
	
	self.TimerStartSound = CreateSound( self, "dbd/unknown/power/husk_timer_start.mp3",filter )
	self.TimerStartSound:SetSoundLevel(0)
	timer.Simple(math.random(3,4),function() if IsValid(self) and self:IsPossessed() then self.TimerStartSound:PlayEx(1,math.random(90,100)) end end)
	end
end
------------------------------------------------   
function ENT:DBD_PersonalNV()
	self:SetNW2Bool('DBDUnknown_Aiming',self.Aiming)
	self:SetNW2Bool('DBDUnknown_AimReady',self.AimReady)
	self:SetNW2Bool('DBDUnknown_AimCDReady',CurTime() > self.ACD)
	self:SetNW2Int('DBDUnknown_AimCharges',self.ACharges)
	self:SetNW2Int('DBDUnknown_AimMaxCharges',self.AimCDTime)

	self:SetNW2Int('DBDUnknown_HuskCharges',self.HCharges)
	self:SetNW2Int('DBDUnknown_HuskMaxCharges',self.HuskDur)

	self:SetNW2Int('DBDUnknown_TPCharges',self.TPCharges)
	self:SetNW2Int('DBDUnknown_TPMaxCharges',self.TPDur)

	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)

	
end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	self:DrainAimCharges()
	self:TeleportCharges()
	self:HuskCharges()
	self:DoAimCharges()
	self:DoChatterCharges()
end
------------------------------------------------
function ENT:DoAimCharges()
	if self.UseUVX and self.ACharges == self.AimCDTime then self.AimReady = true else self.AimReady = false end

	if !self:IsAIDisabled() and CurTime() > self.ACD then
		
		local bonus = 0
		
		if self:GetWeakenedEntities() != 0 then bonus = math.min(self.ABonus*4,self.ABonus*self:GetWeakenedEntities()) end

		self.ACharges = math.min(self.AimCDTime,self.ACharges + 16 + bonus) 
		
	end	
end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then

	self:AIAimChecks()
	self:AITeleportChecks()
	self:PossessorControls()
	---------- PCam Positioning -------------
	if IsValid(self.PCam) and self.PerformingMori then
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetAngles(attachment.Ang + Angle(self.MoriAngOffset,-90,-90))
	self.PCam:SetParent(self,attachment)

	end


	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end
	end 
end
------------------------------------------------
function ENT:DoChatterCharges()
    if CurTime() > self.ChatterCD  then
    local num = math.random(0,30)
    local value = num*self.ChatterRate

    self.ChatterCharges = math.min(10000,self.ChatterCharges + value)
    if self.ChatterCharges == 10000 then 
    self.ChatterCharges = math.random(0,1000) 
    self:DoChatter() 
    self.ChatterCD = CurTime() + math.random(2,3) 
    end

    end
end
------------------------------------------------
function ENT:DoChatter()
    local mfilter = RecipientFilter()
    local nfilter = RecipientFilter()

    mfilter:AddAllPlayers()
    nfilter:AddAllPlayers()

    for k,v in pairs(player.GetAll()) do
        if v:GetNW2Bool('DBDPlayer_Weakened',false) == true then
            mfilter:RemovePlayer(v)
        else
            nfilter:RemovePlayer(v)
        end
    end

    if self.ChatterSound then
    self.ChatterSound:Stop()
    end

    if self.NormalSound then
      self.NormalSound:Stop()
    end

    local chattervalues = {
    [1] = { mimicMin = 1,  mimicMax = 2,  normalMin = 1,  normalMax = 2  },
    [2] = { mimicMin = 3,  mimicMax = 5,  normalMin = 3,  normalMax = 5  },
    [3] = { mimicMin = 6,  mimicMax = 7, normalMin = 6,  normalMax = 7 }, -- :O
    [4] = { mimicMin = 8, mimicMax = 9, normalMin = 8, normalMax = 9 },
    [5] = { mimicMin = 10, mimicMax = 11, normalMin = 10, normalMax = 11 },
    [6] = { mimicMin = 12, mimicMax = 13, normalMin = 12, normalMax = 13 },
    [7] = { mimicMin = 14, mimicMax = 16, normalMin = 14, normalMax = 16 },
    [8] = { mimicMin = 17, mimicMax = 19, normalMin = 17, normalMax = 19 },
    [9] = { mimicMin = 20, mimicMax = 22, normalMin = 20, normalMax = 22 },
    [10] = { mimicMin = 23, mimicMax = 26, normalMin = 23, normalMax = 25 }
    }

    local random = math.random

    local range = chattervalues[self.ChatterSet]

    if range then
    local basePath = "dbd/unknown/" .. self.Gender .. "/dialogue/"

    local mimicPath = basePath .. "mimic/callout_" .. random(range.mimicMin, range.mimicMax) .. ".mp3"
    local normalpath = basePath .. "normal/callout_" .. random(range.normalMin, range.normalMax) .. ".mp3"

    self.ChatterSound = CreateSound(self, mimicPath, mfilter)
    self.NormalSound = CreateSound(self, normalpath, nfilter)

    end 

    if self.ChatterSound then
	self.ChatterSound:SetSoundLevel(80)
	self.ChatterSound:PlayEx(1,100)
    end
    
    if self.NormalSound then
	self.NormalSound:SetSoundLevel(80)
	self.NormalSound:PlayEx(1,90)
    end

    self.ChatterSet = math.min(10,self.ChatterSet + math.random(1,2))

    if self.ChatterSet == 10 then
    self.ChatterSet = math.random(1,3)
    end

end

----- Possession Setup ------
------------------------------------------------   
function ENT:PossessorControls()
	if self:IsPossessed() then
		local ply = self:GetPossessor()

		local m1down = ply:KeyDown(IN_ATTACK)
		local m2down = ply:KeyDown(IN_ATTACK2)
		local rdown = ply:KeyDown(IN_RELOAD)
		local aiming = self.Aiming
		local aimcd = self.AimReady
		local acd = CurTime() > self.ACD 
		local hasuvx = self.UseUVX
		local hastp = self.UseTeleport

		if hasuvx == false then
		self.ACharges = 0
		self.AimReady = false
		end

		if hastp == false then
			self.TeleportReady = false
			self.TPCharges = 0
		end

		if self.MaxHusks == 0 then
			self.HCharges = 0
		end

		---- UVX Controls ----

		if hasuvx and acd and m2down and !aiming and aimcd and !self:IsMeleeBusy() then
			self:StartAim()
		end


		if hasuvx and acd and !m2down and aiming and aimcd then
			self:CancelAim()
		end

		if hasuvx and acd and m1down and aiming and aimcd then
			self:ShootUVX()
		end

	------------- Husk Detection --------------
	if self.TeleportReady then
		local startpos = self:GetPos() + self:GetUp()*33
		local endpos1 = startpos + ply:EyeAngles():Forward()*9999
		
			local dtrace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( ent:GetClass() == "dbd_unknownhusk" ) end,
				mins = Vector( -20, -20, -20 ),
				maxs = Vector( 20, 20, 20 )
				})
				
				if IsValid(dtrace.Entity) and dtrace.Entity.Active then
					if dtrace.Entity:GetPos():Distance(self:GetPos()) >= 100 then
					ply:SetNW2Entity('DBDPly_HuskTarget',dtrace.Entity)
					end
				else
					ply:SetNW2Entity('DBDPly_HuskTarget',nil)
				end	
		end

	---- Husk Teleport ----
	local huskt = ply:GetNW2Entity('DBDPly_HuskTarget',nil)

	if hastp and acd and IsValid(huskt) and ply:KeyDown(IN_DUCK) and self.TPCharges == self.TPDur then
		self:DoHuskTeleport(huskt)
	end

	end
end

----- Power Setup ------
------------------------------------------------   
function ENT:GetWeakenedEntities()
    local entities = {}
    -- ents.Iterator() is faster and memory-efficient
    for _, ent in ents.Iterator() do
        if IsValid(ent) and (ent:IsPlayer() or ent:IsNPC() or ent:IsNextBot()) and ent:GetNW2Bool('DBDPlayer_Weakened',false) == true then
            table.insert(entities, ent)
        end
    end
    return table.Count(entities)
end
------------------------------------------------   
function ENT:TeleportCharges()
	if !self:IsAIDisabled() and self.UseTeleport and CurTime() > self.TPCD then
		local bonus = 0
		if self:GetWeakenedEntities() != 0 then bonus = math.min(self.TPBonus*4,self.TPBonus*self:GetWeakenedEntities()) end

		self.TPCharges = math.min(self.TPDur,self.TPCharges + 16 + bonus)
		
	end
end
------------------------------------------------   
function ENT:TeleportReady()
	if self.TPCharges == self.TPDur then return true end
end
------------------------------------------------   
function ENT:HuskCharges()
	if self.MaxHusks != 0 and !self.PerformingMori and CurTime() > self.HuskCD and !self.Aiming and !self:IsAIDisabled() then
		if !self:IsOnGround() then return end 

		for k,v in pairs(ents.FindByClass("dbd_unknownhusk")) do
		if self:Visible(v) and self:GetPos():Distance(v:GetPos()) <= 800 then return end end
		
		local bonus = 0
		if self:GetWeakenedEntities() != 0 then bonus = math.min(self.HBonus*4,self.HBonus*self:GetWeakenedEntities()) end

		self.HCharges = math.min(self.HuskDur,self.HCharges + 15 + bonus)
		
		if self.HCharges == self.HuskDur then
		self.HuskCD = CurTime() + 5
		self.HCharges = 0
		self:CreateHusk()
		end
	end
end
------------------------------------------------
function ENT:GetOldestHusk()
    local instances = ents.FindByClass("dbd_unknownhusk")
    local oldest = nil
    local oldestTime = math.huge -- Start with infinity

    for _, ent in ipairs(instances) do
        -- Ensure the entity is valid and get its spawn time
        if IsValid(ent) then
            local spawnTime = ent:GetCreationTime()
            if spawnTime < oldestTime then
                oldestTime = spawnTime
                oldest = ent
            end
        end
    end

    return oldest
end
------------------------------------------------
function ENT:DeleteOldestHusk()
	local old = self:GetOldestHusk()
	if IsValid(old) then old:Remove() end

	local husk = ents.Create("dbd_unknownhusk")
	husk:SetPos(self:GetPos())
	husk:SetModel(self:GetModel())
	husk:SetOwner(self)
	husk:Spawn()
	self:DeleteOnRemove(husk)

	if IsValid(husk.WeaponEnt) and IsValid(self.WeaponEnt) then
		husk.WeaponEnt:SetModel(self.WeaponEnt:GetModel())
	end
end
-----------------------------------------------   
function ENT:CreateHusk()
	local count = table.Count(ents.FindByClass("dbd_unknownhusk"))

	if count <= (self.MaxHusks - 1) then
	local husk = ents.Create("dbd_unknownhusk")
	husk:SetPos(self:GetPos())
	husk:SetModel(self:GetModel())
	husk:SetOwner(self)
	husk:Spawn()
	husk.ChatterRate = self.HChatterRate
	self:DeleteOnRemove(husk)

	

	if IsValid(husk.WeaponEnt) and IsValid(self.WeaponEnt) then
		husk.WeaponEnt:SetModel(self.WeaponEnt:GetModel())
	end

	elseif self.ShouldDeleteHusk then self:DeleteOldestHusk() end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CancelAimAnim()
		self:CancelAim()
		self:AddGesture(ACT_SIGNAL1,true)
		
		timer.Simple(1,function() if IsValid(self) then self:RemoveGesture(ACT_SIGNAL1) end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AITeleportChecks()
	if self.UseTeleport and !self:IsMeleeBusy() and !self:IsPossessed() and CurTime() > self.AITPCD and !self.Aiming and CurTime() > self.TPCD and self:TeleportReady() then
		self.AITPCD = CurTime() + 0.5

		--- Patrol Teleports ---

		if !self:HasEnemy() and table.Count(ents.FindByClass("dbd_unknownhusk")) != 0 then
			local chance = math.random(0,1000)

			if chance <= 700 then self.AITPCD = CurTime() + math.random(6,9) else

			if IsValid(self:CheckFarthestHusks()[1]) then
				local husk = self:CheckFarthestHusks()[1]
				if husk.Active then self:DoHuskTeleport(husk) end
				debugoverlay.Sphere(husk:GetPos(),60,5,Color( 255, 255, 255 ),true )
			end

		end
		end

		--- Enemy Teleports ---

		if self:HasEnemy() then
			local Enemy = self:GetEnemy()
			local Dist = self:GetPos():Distance(Enemy:GetPos())

			if Dist > 250 then

				self:CheckNearbyHusks(Enemy)

			end
				
		end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckFarthestHusks()
	local husks = ents.FindByClass("dbd_unknownhusk")

    table.sort(husks, function(b, a)
        -- Use DistToSqr for better performance than :Distance()
        return a:GetPos():DistToSqr(self:GetPos()) < b:GetPos():DistToSqr(self:GetPos())
    end)

	return husks
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CheckNearbyHusks(Enemy)
	for k,v in pairs(ents.FindByClass("dbd_unknownhusk")) do
		if CurTime() > self.TPCD and Enemy:GetPos():Distance(v:GetPos()) < 250 and Enemy:Visible(v) and v.Active then
			debugoverlay.Sphere( v:GetPos(),60,5,Color( 255, 255, 255 ),true )
			self:DoHuskTeleport(v)
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoHuskTeleport(husk)
	self:Custom_PlaySequence("Husk_TP_Fast",5)
	self.TPCD = CurTime() + 3
	self.TPCharges = 0
	self.MeleeCD = CurTime() + 1
	self.ACD = CurTime() + 1
	self.ACharges = math.max(0,self.ACharges - 5)
	husk:Disableself()
    husk:ResetSequenceInfo()
    husk:ResetSequence("Husk_IN")
    husk:SetSequence("Husk_IN")

	if IsValid(husk.User) then
	husk:CancelDispel()
	end

	timer.Simple(0.05,function() if IsValid(self) then self:EmitSound("dbd/unknown/power/teleport_jumpscare.mp3",90,100) end end)

	self:SetPos(husk:GetPos())
	timer.Create("DBDUnknown_TPTimer_"..self:EntIndex(),0.01,15,function() if IsValid(self) and IsValid(husk) and self:GetPos() != husk:GetPos() then self:SetPos(husk:GetPos()) end end)

	local appear = EffectData()
	appear:SetEntity( self)
	appear:SetOrigin(self:GetPos())
   
	util.Effect( "dbdunknown_huskspawn", appear, true, true )

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	ply:SetNW2Entity('DBDPly_HuskTarget',nil)
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:AIAimChecks()
	if !self:IsPossessed() and self.UseUVX then

	if self.Aiming and CurTime() > self.AIAimCancelCD then
		self:CancelAimAnim()
	end

	if !self:HasEnemy() and self.Aiming and self.AimReady then
		self:CancelAimAnim()
	end

	if self.UseUVX and self:HasEnemy() and !self.Aiming and self.AimReady then
		local Enemy = self:GetEnemy()
		local Dist = self:GetPos():Distance(Enemy:GetPos())

		if Enemy:GetClass() != "dbd_pallet" and Enemy:Visible(self) and Dist > 250 and Dist <= 1200 then
		self:StartAim()
		end
	end

	if  self.Aiming == true and self:HasEnemy() then
		local Enemy = self:GetEnemy()
		local Dist = self:GetPos():Distance(Enemy:GetPos())
		
	local htrace = util.TraceLine( {
		start = self:GetPos() + self:GetUp()*80,
		endpos = Enemy:GetPos() + Enemy:GetUp()*20,
		filter = {self,Enemy}
	} )

	if self.Aiming and self.AimReady and !htrace.HitWorld and self.AimCharges > 61 then
		self:ShootUVX()
	end
	
		if self.AimReady and (self.AimCharges <= 12 || Dist >= 2500) then
			self:CancelAimAnim()
		end
	end

end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:StartAim()
	self.ACD = CurTime() + 1.65
	self.DisplayCD = CurTime() + 1.65
	self.ChatterCD = CurTime() + 2
	self.ACharges = math.max(0,self.ACharges - 3)
	self.AIAimCancelCD = CurTime() + math.random(6,8)
	self.MeleeCD = CurTime() + 1.5
	self.AimCharges = 40
	self.CanMelee = false
	self.Aiming = true
	self.RunAnimation = ACT_WALK
	self.WalkAnimation = ACT_WALK
	self.IdleAnimation = ACT_IDLE_STIMULATED
	self.RunAnimRate = 2
	self.WalkAnimRate = 2
	self:AddGesture(ACT_IDLE_AIM_RELAXED,false)
	self:AddGesture(ACT_ARM,true)

	self:EmitSound("dbd/unknown/power/charge_start_"..math.random(1,3)..".mp3",80,100)

	timer.Simple(1.3,function() if IsValid(self) and self.Aiming then
	self:EmitSound("dbd/unknown/power/charge_completed_"..math.random(1,8)..".mp3",80,100)
	end end)

	timer.Simple(1.8,function() if IsValid(self) and self.Aiming then
	self:EmitSound("dbdunknown_aimloop")
	end end)

	if IsValid(self.UVXModel) then
		self.UVXModel:SetNoDraw(false)
		self.UVXModel:ResetSequenceInfo()
		self.UVXModel:ResetSequence("Power_IN")
		self.UVXModel:SetSequence("Power_IN")

		timer.Simple(0.5,function() if IsValid(self) and IsValid(self.UVXModel) then
		self.UVXModel:ResetSequenceInfo()
		self.UVXModel:ResetSequence("Idle")
		self.UVXModel:SetSequence("Idle")
		end end)
	end

	timer.Simple(0.8,function() if IsValid(self) and self.Aiming then
	self:RemoveGesture(ACT_ARM)
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CancelAim()
	self.ACD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.ACharges = math.max(0,self.ACharges - 5)
	self.MeleeCD = CurTime() + 1.5
	self.ChatterCD = CurTime() + 1.5
	self.CanMelee = true
	self.Aiming = false
	self:StopSound("dbdunknown_aimloop")
	self:EmitSound("dbd/unknown/power/charge_cancel_"..math.random(1,2)..".mp3",80,100)
	self:ResetAimStats()

	self:CancelWipe()
	self:RemoveAllGestures()

	if IsValid(self.UVXModel) then
		
		self.UVXModel:ResetSequenceInfo()
		self.UVXModel:ResetSequence("Power_OUT")
		self.UVXModel:SetSequence("Power_OUT")

		timer.Simple(2,function() if IsValid(self) and IsValid(self.UVXModel) then
			self.UVXModel:SetNoDraw(true)
		end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ResetAimStats()
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.IdleAnimation = ACT_IDLE
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:ShootUVX()
	if CurTime() > self.ACD then

	self.TPCD = CurTime() + 1.65
	self.ACD = CurTime() + 1
	self.ChatterCD = CurTime() + 1.5
	self:EmitSound("dbd/unknown/power/charge_shoot_"..math.random(1,4)..".mp3",80,math.random(98,102))
	self:StopSound("dbdunknown_aimloop")
	self.ACharges = 0
	self.MeleeCD = CurTime() + 1.75
	self.Aiming = false
	self.CanMelee = true
	self.RunSpeed = self.DefaultRunSpeed*0.5
	self.WalkSpeed = self.DefaultRunSpeed*0.5
	self.RunAnimRate = 0.5
	self.WalkAnimRate = 0.5
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	timer.Simple(1.65,function() if IsValid(self) then self:CancelWipe() self:RemoveAllGestures() self:ResetAimStats() end end)
	
	if self:IsPossessed() then
		self:CreateUVXEntityPos()
	else
		self:CreateUVXEntity()
	end

	if IsValid(self.UVXModel) then
		self.UVXModel:ResetSequenceInfo()
		self.UVXModel:ResetSequence("Shoot")
		self.UVXModel:SetSequence("Shoot")

		timer.Simple(2,function() if IsValid(self) and IsValid(self.UVXModel) then
			self.UVXModel:SetNoDraw(true)
		end end)
	end

end
end
------------------------------------------------   
function ENT:CreateUVXEntity(Enemy) 

	if self:HasEnemy() and !self:IsPossessed() then
	local Enemy = self:GetEnemy()
	
	local uvx = ents.Create("obj_dbd_uvx")

	if IsValid(Enemy) then
	local vec1 = self:GetPos()
	local vec2 = Enemy:GetPos()

	uvx:SetAngles( ( vec1 - vec2 ):Angle() )

	end

	uvx:SetPos(self:GetPos() + self:GetUp()*65 + self:GetForward()*-10)

	uvx:SetOwner(self)
	uvx.Owner = self
	uvx:SetPhysicsAttacker(self)
	uvx:Spawn()
	uvx.Damage = self.UVXDamage
	uvx.MaxCharges = self.MaxCharges
	uvx.DrainRate = self.DrainRate
	self:DeleteOnRemove(uvx)
	uvx:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 
	uvx:Activate()
	
	uvx:DrG_AimAt(Enemy:GetPos(),1000)
	//constraint.NoCollide(self,uvx,0,0)
	
	local phys = uvx:GetPhysicsObject()
	if IsValid(phys) then
		phys:Wake()


	local DistanceAdd =  math.random(0,65) + self:GetPos():Distance(Enemy:GetPos())*math.random(3,3.5)
	local DistAddUp = math.random(0,125) + self:GetPos():Distance(Enemy:GetPos())*0.15
	local DirAim = self:GetAimVector():GetNormal()*(math.max(66,DistanceAdd))
	local Dir =  self:GetAimVector()
	local DirPlayerLeft  = self:GetAimVector() + self:GetRight()*0.042
	local DirPlayerRight  = self:GetAimVector() + self:GetRight()*-0.042
	local DirPlayerLeftSprint = self:GetAimVector() + self:GetRight()*math.random(0.088,0.092)
	local DirPlayerRightSprint  = self:GetAimVector() + self:GetRight()*math.random(-0.088,-0.092)
	
	if Enemy:IsNextBot() || Enemy:IsNPC() then
		
	phys:SetVelocity( DirAim*1.8 )
	phys:AddVelocity(  self:GetUp()*DistAddUp )
	phys:SetAngles(self:GetAngles())
	end
	
	if Enemy:IsPlayer() then
	local ply = Enemy
	
		if ply:Crouching() then
		uvx:SetPos(uvx:GetPos() + uvx:GetUp()*-5)
		end
	
	local dist = math.max(12,math.min(math.random(12,14),self:GetPos():Distance(ply:GetPos())*0.025))
	local multi = math.random(6,8)*0.01
	local vel = ply:GetVelocity()*multi
	local displacement = vel*dist
	phys:SetVelocity(Dir*DistanceAdd + Vector(0,0,55 + DistAddUp))
	phys:AddVelocity( self:GetUp()*DistAddUp + Vector(displacement.x,displacement.y,displacement.z*0.5))

	end


	end
	end
end
------------------------------------------------   
function ENT:CreateUVXEntityPos() 

	if self:IsPossessed() then
	local ply = self:GetPossessor()
	
	local uvx = ents.Create("obj_dbd_uvx")
	uvx:SetPos(self:GetPos() + self:GetUp()*65 + self:GetForward()*-2 + self:GetRight()*-2)
	uvx:SetOwner(self)
	uvx:Spawn()
	uvx:SetAngles((self:GetAimVector():GetNormal() + self:GetRight()*-5):Angle()) 	
	uvx:SetPhysicsAttacker(self)
	
	uvx.DownTraceAdd = 15
	uvx.DamageCD = 0.1
	uvx.Damage = self.UVXDamage
	uvx.MaxCharges = self.MaxCharges
	uvx.DrainRate = self.DrainRate
	uvx:Activate()
	//constraint.NoCollide(self,uvx,0,0)
	
	local phys = uvx:GetPhysicsObject()
	if IsValid(phys) then
	phys:Wake()
	local dist = self:PossessorTrace().HitPos
	local AxeSpeed = 2800 -- same value as above
	phys:SetVelocity(self:GetAimVector() * AxeSpeed + Vector(0,0,80))
	phys:AddVelocity(self:GetUp()*-55)
	end
	end
end
------------------------------------------------   
function ENT:DrainAimCharges()
	if self.Aiming == true and self:HasEnemy() and !self:IsPossessed() then
	
	local Enemy = self:GetEnemy()
	local Dist = self:GetPos():Distance(Enemy:GetPos())
	local DistSmall = self:GetPos():Distance(Enemy:GetPos())*0.1

	local trace = util.TraceLine( {
		start = self:GetPos() + self:GetUp()*65,
		endpos = Enemy:GetPos() + Enemy:GetUp()*5 + Enemy:GetUp()*DistSmall,
		filter = {self,Enemy}
	} )

	if trace.HitWorld then	
	self.AimCharges = math.max(1,self.AimCharges - .5)
	end
	
	if !trace.HitWorld then
	self.AimCharges = math.min(80,self.AimCharges + .45)

	
	end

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
	return self.Aiming
end
-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	self.MeleeCD = CurTime() + 3
	self:Custom_PlaySequence("Destroy",1)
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
	self:EmitSound("dbd/unknown/wpn/arm_"..math.random(1,5)..".mp3",80,100)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self:EndMeleeAttack()
	self:WeaponSwingEffect()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self.ACD = CurTime() + 2
	self.MeleeDamageCD = CurTime() + 2
	self.ChatterCD = CurTime() + 2
	self.ACharges = math.max(0,self.ACharges - 5)
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/unknown/wpn/attack_"..math.random(1,5)..".mp3",80,100)
	self:DBD_SwingSound()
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
	
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self:EndMeleeAttack()
	self.RunSpeed = self.CurrentRunSpeed
	self.WalkSpeed = self.CurrentWalkSpeed
	self:EmitSound("dbd/unknown/wpn/attack_"..math.random(1,5)..".mp3",80,100)
	self:DBD_SwingSound()
	self.MeleeCD = CurTime() + 1.5
	self.ACD = CurTime() + 2.25
	self.MeleeDamageCD = CurTime() + 2
	self.DisplayCD = CurTime() + 2
	self.ChatterCD = CurTime() + 1.5
	self.ACharges = math.max(0,self.ACharges - 5)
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
	self.ACD = CurTime() + cds
	self.ChatterCD = CurTime() + 1.2
	self.ACharges = math.max(0,self.ACharges*0.95)
	self:ResetBloodLust()
	self:EmitSound("dbd/unknown/wpn/attack_"..math.random(1,5)..".mp3",80,100)
	self:DBD_SwingSound()
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:DoImpactSound()
	
	
	timer.Simple(1.8,function() if IsValid(self) and self.IsWiping then
	self:EmitSound("dbd/unknown/wpn/cooldown_"..math.random(1,5)..".mp3",50,100)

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
	self:EmitSound("dbd/unknown/wpn/impact_"..math.random(1,6)..".mp3",80,100)
	timer.Simple(0.5,function() if IsValid(self) and self.IsWiping then self:EmitSound("dbd/unknown/wpn/clean_"..math.random(1,6)..".mp3",60,100) end end)
	end
end
------------------------------------------------  
function ENT:Custom_Stun() 
	self.ACD = CurTime() + 2
	self.TPCD = CurTime() + 2
	if self.Aiming then self:CancelAim() end
	self:StunSoundCode()
	self:StopSound("dbdunknown_aimloop")
end
------------------------------------------------ 
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 2
	self.StunSound = CreateSound( self, "dbd/unknown/grunt_stun_"..math.random(1,4)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end


	if self.StunSet == 2 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 3
	self.StunSound = CreateSound( self, "dbd/unknown/grunt_stun_"..math.random(5,9)..".mp3" )
	self.StunSound:SetSoundLevel(80)
	self.StunSound:PlayEx(1,100)
	
	end	

	if self.StunSet == 3 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/unknown/grunt_stun_"..math.random(10,17)..".mp3" )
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
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")
end

------------------------------------------------  
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopCustomSounds()
	self:StopSound("dbdunknown_aimloop")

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