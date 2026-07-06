if not DrGBase then return end
ENT.Base = "npc_drg_dbdkiller_base"

-- Basic Setup --
ENT.PrintName = "The Blight"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/blight_ref.mdl"}
ENT.BloodColor = BLOOD_COLOR_RED
ENT.Factions = {"FACTION_DBDBLIGHT"}

-- Power --
ENT.DashState = false
ENT.Dashing = false
ENT.LethalDashing = false
ENT.Collided = false

ENT.DisplayCD = 0
ENT.DashCD = 0
ENT.CollideCD = 0
ENT.PowerCD = 0
ENT.PowerCDAdd = 8
ENT.GraceCD = 0
ENT.GraceTime = 1.25

ENT.MaxDashes = 6
ENT.Dashes = 0
ENT.DashMoveMulti = 3
ENT.DashDrainCD = 0
ENT.DashDrainTime = 4
ENT.WallSearchDist = 300
ENT.PickedRunLocation = nil
ENT.MoveForwardCD = 0
ENT.CloseRangeCD = 0

ENT.CanFatigue = false
ENT.Fatigued = false
ENT.LoopingFatigue = false
ENT.DoFatigueCD = 0
ENT.StartFatigueCD = 0
ENT.FatigueLoopCD = 0
ENT.FatigueLoopCDAdd = 3
ENT.FatigueMoveMulti = 0.25

ENT.SyringeProp = nil

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionPrompt = true
ENT.PossessionCrosshair = false
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 25),
    distance = 100
  },
  {
    offset = Vector(7.5, 0, 0),
    distance = 0,
    eyepos = true
  }
}

-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}
ENT.StepSoundLevel = 90

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil
ENT.BSCD = 0

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.GruntSet = 1
ENT.GruntSoundCD = 0
ENT.GruntSound = nil

ENT.InitSet = 1
ENT.InitSoundCD = 0
ENT.InitSound = nil

ENT.LethalSet = 1
ENT.LethalSoundCD = 0
ENT.LethalSound = nil

ENT.ImpactCD = 0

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
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	self.MeleeCD = CurTime() + 1
	self.PowerCD = CurTime() + 1
	self.CloseRangeCD = CurTime() + math.random(6,12)
	self.Dashes = self.MaxDashes
	self.DashCD = CurTime() + 1
	self.StunSet = math.random(1,2)
	self.BloodLustCD = CurTime() + 1	

	local attn = self:LookupAttachment("MoriEffect")
	local attach = self:GetAttachment(attn)



	---------- Weapon ---------
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/blight_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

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

	self.MeleeDamage = Creator:GetInfoNum( "dbd_blight_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_killer_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_blight_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_blight_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_blight_speed", 1 )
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

	--- Stun Settings ---

	if Creator:GetInfoNum( "dbd_killer_stunenabled", 1 ) == 0 then self.StunAllowed = false end
	if Creator:GetInfoNum( "dbd_killer_allowblast", 1 ) == 0 then self.AllowBlastStun = false end
	if Creator:GetInfoNum( "dbd_killer_allowgeneral", 1 ) == 0 then self.AllowGeneral = false end

	self.GeneralDamageTres = Creator:GetInfoNum( "dbd_killer_generaldmgtres", 1 )
	self.GeneralDamageChance = Creator:GetInfoNum( "dbd_killer_generaldmgchance", 1 )

	---------------

	self.MaxDashes = Creator:GetInfoNum( "dbd_blight_dashes", 1 )
	self.DashMoveMulti = Creator:GetInfoNum( "dbd_blight_dashmovemulti", 1 )
	self.DashDrainTime = Creator:GetInfoNum( "dbd_blight_dashduration", 1 )
	self.PowerCDAdd = Creator:GetInfoNum( "dbd_blight_dashcd", 1 )
	self.FatigueLoopCDAdd = Creator:GetInfoNum( "dbd_blight_fatiguetime", 1 )
	self.GraceTime = Creator:GetInfoNum( "dbd_blight_gracetime", 1 )
	
	self:SetCosmeticsCreator(Creator)
	if Creator:GetInfoNum( "dbd_blight_power", 1 ) == 0 then self.HasPower = false else self.HasPower = true  end

	if Creator:GetInfoNum( "dbd_blight_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_blight_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_blight_head", 1 ) - 1)
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_blight_body", 1 ) - 1)
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_blight_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,3))
	self:SetBodygroup(1,math.random(0,3))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/blight_wep"..math.random(1,4)..".mdl")
	end

end
--------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
 		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,tostring(table.Random(self.SoundTbl_FootStep)),filter)
		self.StepSound:SetSoundLevel(self.StepSoundLevel)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
    end
	
    if event == "DBD.Wipe" then
       self:EmitSound("dbd/blight/clean"..math.random(1,3)..".mp3",90,100)
    end
	
    if event == "DBD.Grunt" then
       self:DoGruntSound()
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

	if event == "DBDMori.Pin" then
	self:EmitSound("dbd/blight/mori_grab_"..math.random(1,3)..".mp3",90,100)
	end

	if event == "DBDMori.SyringeAppear" then
	self:EmitSound("dbd/blight/syringenoise"..math.random(1,2)..".mp3",90,math.random(90,100))

	self.SyringeProp = ents.Create( "prop_physics" )
	local Syringe = self.SyringeProp
	Syringe:SetModel( "models/dbd/blight_syringe.mdl" )
	Syringe:SetParent(self)
	Syringe:AddEffects(EF_BONEMERGE)
	Syringe:SetPos(self:GetPos())
	end

	if event == "DBDMori.Inject" then
	self:EmitSound("dbd/blight/syringeinject"..math.random(1,2)..".mp3",90,math.random(90,100))

	end

	if event == "DBDMori.Pullout" then
		self:ImpactSound()

		if CurTime() > self.BSCD then
		self.BSCD = CurTime() + 8
		timer.Simple(0.96,function() if IsValid(self) and self.PerformingMori then 
		ParticleEffect( "dbdblight_moribubbles_01_main", self:GetPos() + self:GetForward()*55 + self:GetUp()*5 + self:GetRight()*10,Angle(0,0,0),self )
		self:EmitSound("dbd/blight/mori_bubblestart.mp3",70,math.random(90,100)) end end)
		end
	end

	if event == "DBDMori.Swing" then
	self:EmitSound("dbd/blight/arm"..math.random(1,2)..".mp3",80,100)
	end

	if event == "DBDMori.StartPullout" then
		self:EmitSound("dbd/blight/syringenoise"..math.random(1,2)..".mp3",90,math.random(90,100))
		timer.Simple(0.5,function() if IsValid(self) then self:RemoveSyringe() end end)
	end

	if event == "DBDMori.Impact" then
	self:ImpactSound()
	self:EmitSound("dbd/blight/mori_bubblestop.mp3",90,math.random(90,100))

	local attn = self:LookupAttachment("MoriEffect")
	local attach = self:GetAttachment(attn)

	local effectdata = EffectData()
	effectdata:SetOrigin( attach.Pos )
	effectdata:SetStart( attach.Pos )
	effectdata:SetEntity( self )
	effectdata:SetScale(16)
	util.Effect( "BloodImpact", effectdata )
	 ParticleEffect( "blood_impact_red_01_blight", self:GetPos() + self:GetForward()*60 + self:GetUp()*20 + self:GetRight()*15,Angle(0,0,0),self )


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
	if CurTime() > self.MoriCD then
	---------- variables -----------------
	local moriname = "MoriK21"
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
			moritarget:DoMori("MoriK21")
			end

		end end)
	end
end
------------------------------------------------   
function ENT:MoriCDS(num)
	self.PowerCD = CurTime() + num
	self.DisplayCD = CurTime() + num
	self.MeleeCD = CurTime() + num
end
------------------------------------------------
function ENT:Custom_LockerOpen()
end
------------------------------------------------
function ENT:PowerCooldown()
	return self.PowerCD
end
------------------------------------------------   
function ENT:DBD_PersonalNV()

	self:SetNWInt('DBDBlightCharges',self.Dashes)
	self:SetNWInt('DBDBlight_DispCD',self.DisplayCD)
	self:SetNWBool('DBDBlight_Fatigued',self.Fatigued)
	self:SetNWBool('DBDBlight_LethalRushing',self.LethalDashing)
	self:SetNWInt('DBDKiller_DispCD',self.DisplayCD)

	---------------- Power CD Bar ---------------
	self:SetNWInt('DBDBlight_MaxCD',self.PowerCDAdd)
	if CurTime() < self.PowerCD then
	self:SetNWInt('DBDBlight_PowerCD',self.PowerCD-CurTime())
	else
	self:SetNWInt('DBDBlight_PowerCD',0)
	end
	
end
------------------------------------------------   
function ENT:CustomAIEnabledFuncs() 
	if !self:IsAIDisabled() then
	self:PrepareInitDash()
	self:PrepareLethalDash()
	self:CheckCollide()
	self:StartFatigue()
	self:StartFatigueLoop()
	self:EndFatigue()
	self:DrainRunSpeedDash()
	self:DashPossessor()
	self:PosDashMovement() 	
	self:DoDashMovements()
	self:CollidedFatigue()

	-- yaw rate --
	-- Maintain limited yaw rate while charging/dashing
	if self.IsDashing == true or self.LethalDashing == true then
		self:SetMaxYawRate(200)
	else
		self:SetMaxYawRate(900)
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

----- Power Setup ------

------------------------------------------------   
function ENT:PosDashMovement()

	if self:IsDashing() and self:IsPossessed() then
	local ply = self:GetPossessor()

	self:PossessionMoveForward()
	self:PossessionFaceForward()
	
	if ply:KeyDown(IN_BACK) || self:IsMeleeBusy() then
	self:ReactInCoroutine(function()
	self:MoveForward(10)
	end)
	end
	
	end
	
	if self.DashState == true and self:IsPossessed() and self.IsMeleeAttacking == true then
	self:PossessionMoveForward()
	self:PossessionFaceForward()	
	end


end
------------------------------------------------  
function ENT:DashPossessor()
	if self:IsPossessed() then
	local ply = self:GetPossessor()

	if !self:IsMeleeBusy() and self.DashState == false and self.Dashing == false and self.Fatigued == false and self.CanFatigue == false and self.LethalDashing == false and CurTime() > self.PowerCD and CurTime() > self.DashCD and ply:KeyDown(IN_ATTACK2) then

	self:DoInitDash()
	
	end

	if !self:IsMeleeBusy() and self.DashState == true and self.Dashing == false and self.LethalDashing == false and self.Fatigued == false and self.CanFatigue == false and CurTime() > self.PowerCD and CurTime() > self.DashCD and ply:KeyDown(IN_ATTACK2) then

	self:DoLethalDash()
	
	end

	end
end
------------------------------------------------
function ENT:DrainRunSpeedDash() 
	if self:IsDashing() and CurTime() > self.DashDrainCD and self.Collided == false and !self:IsMeleeBusy() then
	self.DashDrainCD = CurTime() + 1
	self.CollideCD = CurTime() + 1
	self:ResetDash()
	self:CauseFatigue(0.1)
	end
end
------------------------------------------------
function ENT:CauseFatigue(dur)
	self.CanFatigue = true
	self.DoFatigueCD = CurTime() + dur
	timer.Simple(dur*1.25,function() if IsValid(self) then self.CanFatigue = false end end)
end
------------------------------------------------ 
function ENT:StartFatigue()
	if self.CanFatigue == true and CurTime() > self.DoFatigueCD and self.Fatigued == false then
	self.DashCD = CurTime() + 1
	self.OpenCD = CurTime() + self.FatigueLoopCDAdd
	self.DisplayCD = CurTime() + self.FatigueLoopCDAdd + 1
	self.MoriCD = CurTime() + self.FatigueLoopCDAdd + 1
	self:ResetDash()
	self:RemoveGesture(self.WipeGest)
	self.StartFatigueCD = CurTime() + 0.45
	self.FatigueLoopCD = CurTime() + self.FatigueLoopCDAdd + 0.1
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK1,false)
	self.Fatigued = true
	self.CanMelee = false
	self.Collided = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.RunAnimRate = 1*self.FatigueMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.FatigueMoveMulti
	self.WalkAnimRate = 1*self.FatigueMoveMulti
	self:EmitSound("dbd/blight/syringenoise"..math.random(1,2)..".mp3",75,100)
	
	self.SyringeProp = ents.Create( "prop_physics" )
	local Syringe = self.SyringeProp
	Syringe:SetModel( "models/dbd/blight_syringe.mdl" )
	Syringe:SetParent(self)
	Syringe:AddEffects(EF_BONEMERGE)
	Syringe:SetPos(self:GetPos())
	end
end
------------------------------------------------------------------------------------------------
function ENT:StartFatigueLoop()
	if self.Fatigued == true and self.LoopingFatigue == false and CurTime() > self.StartFatigueCD then
	self.LoopingFatigue = true
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:RemoveGesture(ACT_SIGNAL1)
	self:AddGesture(ACT_IDLE_AGITATED,false)
	self:EmitSound("dbd/blight/syringeinject"..math.random(1,2)..".mp3",75,100)
	end
end
------------------------------------------------------------------------------------------------
function ENT:EndFatigue()
	if self.Fatigued == true and CurTime() > self.FatigueLoopCD then
	self.CloseRangeCD = CurTime() + self.PowerCDAdd + math.random(6,12)
	self:RemoveSyringe()
	self.Dashes = self.MaxDashes
	self.FatigueLoopCD = CurTime() + 1
	self.MeleeCD = CurTime() + 1
	self.PowerCD = CurTime() + (math.max(0,self.PowerCDAdd - 1))
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:RemoveGesture(ACT_IDLE_AGITATED)
	self:AddGesture(ACT_GESTURE_RANGE_ATTACK2,false)
	self.Fatigued = false
	self.DashState = false
	self.IsWiping = false
	self.LoopingFatigue = false
	self.CanMelee = true
	self.IsKicking = false
	self.PickedRunLocation = nil
	self.RunAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimation = ACT_RUN
	self.WalkSpeed = self.DefaultRunSpeed
	self.WalkAnimRate = 1
	self.BloodLustLevel = 0
	self.BloodLustCD = CurTime() + 10
	self:SetMaxYawRate(900)
	timer.Simple(0.5,function() if IsValid(self) then self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2) end end)
	end
end
------------------------------------------------------------------------------------------------
function ENT:RemoveSyringe()
	local Syringe = self.SyringeProp

	Syringe:SetParent(nil)
	Syringe:RemoveEffects(EF_BONEMERGE)
	Syringe:Spawn()
	Syringe:Activate()
	Syringe:SetBodygroup(1,1)
	Syringe:SetCollisionGroup(1)
	
	Syringe:SetPos(self:GetAttachment(1).Pos)
	Syringe:SetModelScale(0,5)
	
	
	local phys = Syringe:GetPhysicsObject()
	if IsValid(phys) then
	phys:AddVelocity(self:GetRight()*-math.random(100,150) + self:GetForward()*math.random(25,50) + self:GetUp()*math.random(25,50))
	end
	
	
	timer.Simple(5,function() if IsValid(Syringe) then Syringe:Remove() end end)
end
------------------------------------------------------------------------------------------------
function ENT:DoDashMovements() 
	if !self:IsPossessed() and self.Dashing == true and self.LethalDashing == false and CurTime() > self.StunCD and CurTime() > self.DashCD then
	
	self:ReactInCoroutine(function() 
	
	self:MoveForward(1) 
	

	end)
	
	
	end
	
	if self.LethalDashing == true and CurTime() > self.MoveForwardCD and self:HasEnemy() then
	self.MoveForwardCD = CurTime() + 0.01
	self:ReactInCoroutine(function() 
	self:MoveForward(25)
	end)
	
	end



end
------------------------------------------------------------------------------------------------
function ENT:IsDashing()
	if self.Dashing == true || self.LethalDashing == true then
	return true
	else
	return false
	end
end
------------------------------------------------------------------------------------------------
function ENT:IsInRangeBlight(ent)
	if self:GetPos():Distance(ent:GetPos()) > 450 then return true end
	if CurTime() > self.CloseRangeCD and self:GetPos():Distance(ent:GetPos()) < 450 then return true end
end
------------------------------------------------------------------------------------------------  
function ENT:PrepareInitDash()
	if self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self.Dashing == false and self.DashState == false and CurTime() > self.PowerCD and CurTime() > self.DashCD and self.Fatigued == false and self.PickedRunLocation == nil then
	local Enemy = self:GetEnemy()
	if self:IsInRangeBlight(Enemy) then

	local radraceline = self:TraceLineRadial(500,300,{startpos = self:GetPos() + self:GetUp()*65})
	
	for i,x in SortedPairs(radraceline,true) do
	
	if radraceline[i].Hit and !radraceline.HitSky and radraceline[i].HitNormal:Length() >= 1 and radraceline[i].HitTexture != "**displacement**" then
	self.PowerCD = CurTime() + 0.5
	self.PickedRunLocation = radraceline[i].HitPos
	self:DoInitDash()
			if isvector(radraceline[i].HitPos) then
		self:FaceInstant(radraceline[i].HitPos)
		end
	end
	end
	end

	 
	end
end

------------------------------------------------------------------------------------------------  
function ENT:CanLethalDash()
	if self.DashState == true and self.Dashing == false and self.LethalDashing == false then
	return true
	end
end
------------------------------------------------------------------------------------------------  
function ENT:PrepareLethalDash()
	if self:HasEnemy() and !self:IsPossessed() and !self:IsMeleeBusy() and self:CanLethalDash() and self.CanFatigue == false and self.Fatigued == false and CurTime() > self.DashCD then
	
	self:DoLethalDash()

	end
end
------------------------------------------------------------------------------------------------  
function ENT:CheckCollide()
	if self:IsDashing() and CurTime() > self.CollideCD and !self:IsMeleeBusy() then
 
	local trace1 = self:DrG_TraceLine(self:GetPos() + self:GetUp()*55 + self:GetForward()*-5, {startpos = self:GetPos() + self:GetUp()*33, endpos = self:GetPos() + self:GetUp()*66 + self:GetForward()*85})
	local trace2 = self:DrG_TraceLine(self:GetPos() + self:GetUp()*55 + self:GetForward()*-5, {startpos = self:GetPos() + self:GetUp()*33, endpos = self:GetPos() + self:GetUp()*66 + self:GetForward()*85 + self:GetRight()*-15})
	local trace3 = self:DrG_TraceLine(self:GetPos() + self:GetUp()*55 + self:GetForward()*-5, {startpos = self:GetPos() + self:GetUp()*33, endpos = self:GetPos() + self:GetUp()*66 + self:GetForward()*85 + self:GetRight()*15})

	local tracetbl = {trace1, trace2, trace3}
	local proptbl = { prop_dynamic = true, prop_physics = true, prop_door_rotaing = true}
	for i,x in ipairs(tracetbl) do
	debugoverlay.Line( self:GetPos() + self:GetUp()*33, tracetbl[i].HitPos, 1, Color( 255, 255, 255 ),true)
	if tracetbl[i].Hit then
	
	self:DoCollide()
	
	end
	end	
	end
end
------------------------------------------------------------------------------------------------  
function ENT:DoCollide()
	self.OpenCD = CurTime() + 4
	self:ResetDash()
	self.DashDrainCD = CurTime() + 1.25
	self.DisplayCD = CurTime() + 0.8
	self.DashCD = CurTime() + 0.33
	self.MeleeCD = CurTime() + 0.65
	self.Collided = true
	self.GraceCD = CurTime() + self.GraceTime
	self.Dashing = false
	self.LethalDashing = false
	self.RunSpeed = 15
	self.RunAnimation = ACT_RUN
	self.WalkSpeed = 15
	self.WalkSpeed = ACT_RUN 
	self.PickedRunLocation = nil
	self.RunAnimRate = 0.1
	self.WalkAnimRate = 0.1
	self.loco:Jump(16)
	self:SetVelocity(self:GetForward()*-500 + self:GetUp()*55)
	self:EmitSound("dbd/blight/dashimpact"..math.random(1,3)..".mp3",90,math.random(95,110))
	if self.Dashes == 0 then
	self:CauseFatigue(0.5)
	end

end
------------------------------------------------------------------------------------------------  
function ENT:CollidedFatigue()
	if CurTime() > self.GraceCD and !self:IsDashing() and self.Collided == true and !self:IsMeleeBusy() then
	self.GraceCD = CurTime() + 1
	self:CauseFatigue(0.1)
	self.Collided = false
	end
end
------------------------------------------------------------------------------------------------  
function ENT:DoInitDash()
	self.CollideCD = CurTime() + 0.25
	self:SetMaxYawRate(200)
	self.Dashes = self.MaxDashes 
	self.MoriCD = CurTime() + 15
	self.DisplayCD = CurTime() + self.DashDrainTime
	self.DashDrainCD = CurTime() + self.DashDrainTime
	self.CanMelee = false
	self.Dashing = true
	self.DashState = true
	self.RunAnimation = ACT_RUN_PROTECTED
	self.WalkAnimation = ACT_RUN_PROTECTED
	self.IdleAnimation = ACT_RUN_PROTECTED
	self.RunSpeed = self.DefaultRunSpeed*self.DashMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DashMoveMulti
	self.Dashes = math.max(0,self.Dashes - 1)
	self:DoInitSound()
end
------------------------------------------------------------------------------------------------  
function ENT:DoLethalDash()
	self.MoriCD = CurTime() + 15
	self.DashDrainCD = CurTime() + self.DashDrainTime
	self.DisplayCD = CurTime() + self.DashDrainTime
	self:RemoveGesture(ACT_SIGNAL1)
	self.MoveForwardCD = CurTime() + 1
	self.CollideCD = CurTime() + 0.6
	self.DashCD = CurTime() + 2
	self.StunCD = CurTime() + 0.1
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.CanMelee = true
	self.Dashing = false
	self.LethalDashing = true
	self.Collided = false 
	self.MeleeAttackRange = 145
	self.RunAnimation = ACT_RUN_AIM
	self.WalkAnimation = ACT_RUN_AIM
	self.IdleAnimation = ACT_RUN_AIM
	self.RunSpeed = self.DefaultRunSpeed*self.DashMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DashMoveMulti
	self.Dashes = math.max(0,self.Dashes - 1)
	self:DoLethalSound()
end
------------------------------------------------  
function ENT:ResetDash()
	self:RemoveGesture(ACT_SIGNAL1)
	self.DashCD = CurTime() + 1
	self.CollideCD = CurTime() + 1
	self.Dashing = false
	self.LethalDashing = false
	self.LoopingFatigue = false 
	self.PickedRunLocation = nil

	self.MeleeAttackRange = 70
	self.IdleAnimation = ACT_IDLE
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.BloodLustLevel = 0
	self.BloodlustCD = CurTime() + 3
end
------------------------------------------------
function ENT:StartMeleeAttack()
	self:RemoveGesture(ACT_SIGNAL1)
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/blight/arm"..math.random(1,2)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.DisplayCD = CurTime() + self.LungeTime + 0.5
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self.LethalDashing = false
	self.RunAnimation = ACT_RUN
	self.WalkAnimation = ACT_RUN
	
	if self.DashState == true then
	self.EndMeleeCD = CurTime() + 1
	self.RunSpeed = self.DefaultRunSpeed*self.DashMoveMulti
	self.WalkSpeed = self.DefaultRunSpeed*self.DashMoveMulti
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


---- Sounds ----

local FootstepMaterials = {
    [85] = { sounds = "dirt",     volume = 0.33 },
    [68] = { sounds = "dirt",     volume = 0.33 },
    [67] = { sounds = "Concrete", volume = 0.25 },
    [84] = { sounds = "Concrete", volume = 0.25 },
    [77] = { sounds = "Metal",    volume = 0.65 },
    [87] = { sounds = "Wood",     volume = 0.33 },
    [89] = { sounds = "Glass",    volume = 0.33 },
    [75] = { sounds = "Snow",     volume = 0.33 }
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
        if self.LethalDashing || self.IsDashing then
		self.StepVolume = footstep.volume*3
		else
		self.StepVolume = footstep.volume
		end
    end
end

------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	
	self.BreathCD = CurTime() + math.random(1,1.5)
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/blight/breatha"..math.random(1,4)..".mp3" )
	self.BreathSound:SetSoundLevel(75)
	self.BreathSound:PlayEx(0.9,math.random(95,110))

	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/blight/breathb"..math.random(1,4)..".mp3" )
	self.BreathSound:SetSoundLevel(75)
	self.BreathSound:PlayEx(0.9,math.random(95,110)) 
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 1
	
	end
	
	end
end

------------------------------------------------    
function ENT:DoGruntSound()
	if CurTime() > self.GruntSoundCD then
	
	if self.GruntSet == 1 and CurTime() > self.GruntSoundCD then
	
	self.GruntSoundCD = CurTime() + math.random(1,1.5)
	self.GruntSet = 2
	self.GruntSound = CreateSound( self, "dbd/blight/grunt"..math.random(1,2)..".mp3" )
	self.GruntSound:SetSoundLevel(95)
	self.GruntSound:PlayEx(1,100)

	end
	
	if self.GruntSet == 2 and CurTime() > self.GruntSoundCD then
	
	self.GruntSoundCD = CurTime() + math.random(1,1.5)
	self.GruntSet = 1
	self.GruntSound = CreateSound( self, "dbd/blight/grunt"..math.random(3,4)..".mp3" )
	self.GruntSound:SetSoundLevel(95)
	self.GruntSound:PlayEx(1,100)

	end

	
	end
end
------------------------------------------------    
function ENT:DoInitSound()
	if CurTime() > self.InitSoundCD then
	
	if self.InitSet == 1 and CurTime() > self.InitSoundCD then
	
	self.InitSoundCD = CurTime() + 1
	self.InitSet = 2
	self.InitSound = CreateSound( self, "dbd/blight/grunt"..math.random(1,2)..".mp3" )
	self.InitSound:SetSoundLevel(96)
	self.InitSound:PlayEx(1,100)

	end
	
	if self.InitSet == 2 and CurTime() > self.InitSoundCD then
	
	self.InitSoundCD = CurTime() + 1
	self.InitSet = 1
	self.InitSound = CreateSound( self, "dbd/blight/grunt"..math.random(3,4)..".mp3" )
	self.InitSound:SetSoundLevel(96)
	self.InitSound:PlayEx(1,100)

	end
	
	end
end
------------------------------------------------    
function ENT:DoLethalSound()
	if CurTime() > self.LethalSoundCD then
	
	if self.LethalSet == 1 and CurTime() > self.LethalSoundCD then
	
	self.LethalSoundCD = CurTime() + 1
	self.LethalSet = 2
	self.LethalSound = CreateSound( self, "dbd/blight/lethaldash"..math.random(1,2)..".mp3" )
	self.LethalSound:SetSoundLevel(96)
	self.LethalSound:PlayEx(1,100)

	end
	
	if self.LethalSet == 2 and CurTime() > self.LethalSoundCD then
	
	self.LethalSoundCD = CurTime() + 1
	self.LethalSet = 3
	self.LethalSound = CreateSound( self, "dbd/blight/lethaldash"..math.random(3,4)..".mp3" )
	self.LethalSound:SetSoundLevel(96)
	self.LethalSound:PlayEx(1,100)

	end
	
	if self.LethalSet == 3 and CurTime() > self.LethalSoundCD then
	
	self.LethalSoundCD = CurTime() + 1
	self.LethalSet = 4
	self.LethalSound = CreateSound( self, "dbd/blight/lethaldash"..math.random(5,6)..".mp3" )
	self.LethalSound:SetSoundLevel(96)
	self.LethalSound:PlayEx(1,100)

	end
	
	if self.LethalSet == 4 and CurTime() > self.LethalSoundCD then
	
	self.LethalSoundCD = CurTime() + 1
	self.LethalSet = math.random(1,2)
	self.LethalSound = CreateSound( self, "dbd/blight/lethaldash"..math.random(7,8)..".mp3" )
	self.LethalSound:SetSoundLevel(96)
	self.LethalSound:PlayEx(1,100)

	end

	
	end
end

-------- Door Setup -------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Custom_KickOpenDoor(v)
	if self.Dashing or self.LethalDashing then
		self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
		
		self:CauseFatigue(0.25)
		self:ResetDash()
		
		local drprp = ents.Create("prop_physics")
		local cb = v:GetCollisionBounds()*0.5
		local skin = v:GetSkin()
		self.MeleeCD = CurTime() + 3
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
				v:Remove()
	else
	self.MeleeCD = CurTime() + 3
	self.PowerCD = CurTime() + 4
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
	end end)
end
end

-------- Melee Setup ---------

------------------------------------------------   
function ENT:Custom_StartMeleeAttack()
	self:EmitSound("dbd/blight/arm"..math.random(1,2)..".mp3",80,100)
end
------------------------------------------------   
function ENT:EndMeleeAttack()
	self:RemoveGesture(ACT_MELEE_ATTACK1)
	self.IsMeleeAttacking = false
end
------------------------------------------------   
function ENT:MissMeleeAttack()
	if CurTime() > self.EndMeleeCD and self.IsMeleeAttacking == true then
	self.IsWiping = true
	self:EndMeleeAttack()
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self.DisplayCD = CurTime() + 2
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/blight/swing"..math.random(1,4)..".mp3",80,100)
	self:DoPropDamage()

	
	timer.Simple(0.5,function() if IsValid(self) then
	self.IsWiping = false
	end end)	
	
	
	if self.DashState == true then
	self:ResetDash()
	self:CauseFatigue(0.25)
	end
	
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
	self.IsWiping = true
	self:EndMeleeAttack()
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self:WeaponSwingEffect()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self:EmitSound("dbd/blight/swing"..math.random(1,4)..".mp3",80,100)
	self:DoPropDamage()

	
	timer.Simple(0.5,function() if IsValid(self) then
	self.IsWiping = false
	end end)	
	
	
	if self.DashState == true then
	self:ResetDash()
	self:CauseFatigue(0.25)
	end
	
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
	self.PowerCD = CurTime() + cds
	
	self:ResetBloodLust()
	self:EmitSound("dbd/blight/swing"..math.random(1,4)..".mp3",80,100)
	self.RunSpeed =  self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self.WalkSpeed = self.DefaultRunSpeed - self.MeleeHitSpeedDecrease
	self:EndMeleeAttack()
	self:Custom_PlaySequence("Hit",1)
	self.RunAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.WalkAnimRate = math.min(0.15,self.MeleeHitSpeedDecrease*0.0012)
	self.MeleeCD = CurTime() + cds
	self:ImpactSound()

	local dmg = DamageInfo()

	dmg:SetDamage(self.MeleeDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	v:TakeDamageInfo(dmg)

	if self.DashState == true then
		self:ResetDash()
		self:CauseFatigue(0.5)
	end
	
	timer.Simple(self.WipeTime,function() if IsValid(self) and !self.Fatigued then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self:RemoveGesture(self.WipeGest)
	self.IsWiping = false
	end end) 
end
------------------------------------------------   
function ENT:ImpactSound()
	if CurTime() > self.ImpactCD then
	
	self:EmitSound("dbd/blight/impact"..math.random(1,2)..".mp3",90,100)
	
	end
end
------------------------------------------------   
function ENT:Custom_PlayForcedSequence(anim,playback)
	self:CallInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------  
function ENT:Custom_Stun() 
	timer.Simple(0.5,function() if IsValid(self) then self:Custom_PlayForcedSequence("Stun",1) end end)
	self.StunCD = CurTime() + 6
	self.DisplayCD = CurTime() + 3
	self.PowerCD = CurTime() + (self.PowerCDAdd*0.5)
	self.DashCD = CurTime() + 1
	self:StopCustomSounds()
	self:StunSoundCode()

	self.Collided = false
	self.LoopingFatigue = false

	if self.Fatigued == true || self.CanFatigue == true then
	self:ResetDash()
	self.CanFatigue = false
	self.Fatigued = false
	self.CanMelee = true
	self:RemoveSyringe()
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK1)
	self:RemoveGesture(ACT_GESTURE_RANGE_ATTACK2)
	self:RemoveGesture(ACT_IDLE_AGITATED)
	self:RemoveGesture(ACT_SIGNAL1)
	end
	
	if self.DashState == true then

	self.DashState = false
	self:ResetDash()
	self.CanMelee = true
	self.Fatigued = false
	self.CanFatigue = false
	
	end
end
------------------------------------------------
function ENT:StunSoundCode()
	if self.StunSet == 1 and CurTime() > self.StunSoundCD then
	
	self.StunSoundCD = CurTime() + 1
	self.StunSet = 1
	self.StunSound = CreateSound( self, "dbd/blight/fatiguegrunt"..math.random(1,3)..".mp3" )
	self.StunSound:SetSoundLevel(70)
	self.StunSound:PlayEx(1,100)
	
	end

end
------------------------------------------------  
function ENT:OnPossessed() 
	self.PowerCD = CurTime() + 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
	ply:PrintMessage(3,"If you are having issues opening doors, manually bind your Suit zoom key to something else Preferrably Middle mouse button")

	if !self:IsDashing() and self.Fatigued == false then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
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