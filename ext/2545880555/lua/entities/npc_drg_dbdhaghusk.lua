if not DrGBase then return end
ENT.Base = "drgbase_nextbot" 

-- Misc --
ENT.Models = {"models/dbd/hag_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED

-- AI --
ENT.SpotDuration = 999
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
ENT.WeaponModel = nil
ENT.WeaponEnt = nil

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1


ENT.Armed = false
ENT.Teleported = false
ENT.TeleportCD = 0
ENT.DisappearTime = 4
ENT.MaxTPDist = 3000

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDHAG"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 1
ENT.Deceleration = 2
ENT.JumpHeight = 25
ENT.StepHeight = 25
ENT.MaxYawRate = 360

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
ENT.WalkSpeed = 0
ENT.RunSpeed = 0
ENT.DefaultRunSpeed = 0

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.EyeOffset = Vector(0, 0, 0)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 360
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 25
ENT.Omniscient = true
ENT.HearingCoefficient = 1


-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.StepSoundLevel = 70

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil


-- Possession --


ENT.PossessionEnabled = false

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:SetNoDraw(true)
	
	self:AddGesture(ACT_RANGE_ATTACK1,false)
	self.StunSet = math.random(1,2)
	timer.Simple(0.12,function() if IsValid(self) then self:SetNoDraw(false) end end)
	timer.Simple(0.5,function() if IsValid(self) then self.Armed = true end end)
	timer.Simple(self.DisappearTime,function() if IsValid(self) then self:DisappearHusk() end end)
end
------------------------------------------------  
function ENT:SetDBDFaction()
	local owner = self:GetOwner()
	
	if IsValid(owner) then
	print(owner)
	self:JoinFactions(owner.Factions)
	end

end
------------------------------------------------  
function ENT:SetWeaponOwner(model)
	self.WeaponEnt = ents.Create("prop_physics")

	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
	
	if model then
	self.WeaponEnt:SetModel(model)
	else
	self.WeaponEnt:SetModel("models/dbd/wepmodels/hag_wep1.mdl")
	end
end

------------------------------------------------    
function ENT:DBDBreathSound()
	if CurTime() > self.BreathCD then
	
	if self.BreathSet == 1 and CurTime() > self.BreathCD then
	self.BreathCD = CurTime() + 2
	self.BreathSet = 2
	self.BreathSound = CreateSound( self, "dbd/hag/breatha"..math.random(1,4)..".mp3" )
	self.BreathSound:SetSoundLevel(80)
	self.BreathSound:PlayEx(0.15,100)
	end
	
	if self.BreathSet == 2 and CurTime() > self.BreathCD then
	self.BreathSound = CreateSound( self, "dbd/hag/breathb"..math.random(1,4)..".mp3" )
	self.BreathSound:SetSoundLevel(80)
	self.BreathSound:PlayEx(0.15,100)
	self.BreathCD = CurTime() + math.random(4,6)
	self.BreathSet = 1
	
	end
	
	
	
	end
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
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
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:DoEnemyPoseParameters()
	self:TeleportOwner()
	self:TeleportOwnerPossesed()
	end 
end
------------------------------------------------   
function ENT:TeleportOwner()
	if IsValid(self:GetOwner()) and self:HasNemesis() and !self:GetOwner():IsMeleeBusy() and !self:GetOwner():IsPossessed() and self.Armed == true and self.Teleported == false and CurTime() > self.TeleportCD then
	local Owner = self:GetOwner()
	local Enemy = Owner:GetEnemy()
	local Nem = self:GetNemesis()
	if Owner:GetPos():Distance(self:GetPos()) > 100 and Owner:GetPos():Distance(self:GetPos()) < self.MaxTPDist and Nem:GetPos():Distance(self:GetPos()) < 300 and CurTime() > Owner.TeleportCD then
	self:RemoveGesture(ACT_RANGE_ATTACK1)
	self:AddGesture(ACT_RANGE_ATTACK2,false)

	
	self.TeleportCD = CurTime() + 1
	self.Teleported = true
	Owner:HuskTeleport(self,self:GetNemesis())

	local seq = self:LookupSequence("TrapActionOut")
	local duration = self:SequenceDuration(seq)/1
	
	
	timer.Simple(duration,function() if IsValid(self) then
	self:Remove()
	end end)
	
	else
	
	Owner:SetNWBool('DBDHag_TPViable',false)
	
	end
	end
end
------------------------------------------------   
function ENT:TeleportOwnerPossesed()

	if IsValid(self:GetOwner()) and !self:GetOwner():IsMeleeBusy() and self:GetOwner():IsPossessed() and self.Armed == true and self.Teleported == false and CurTime() > self.TeleportCD then
	local Owner = self:GetOwner()
	local Enemy = Owner:GetEnemy()
	local Nem = self:GetNemesis()
	local ply = Owner:GetPossessor()
	if Owner:GetPos():Distance(self:GetPos()) > 25 and Owner:GetPos():Distance(self:GetPos()) < self.MaxTPDist and CurTime() > Owner.TeleportCD then

	if !ply:KeyDown(IN_RELOAD) then
	ply:SetNWBool('DBDHag_TPViable',true)
	else
	
	
	self:RemoveGesture(ACT_RANGE_ATTACK1)
	self:AddGesture(ACT_RANGE_ATTACK2,false)

	
	self.TeleportCD = CurTime() + 1
	self.Teleported = true
	Owner:HuskTeleport(self,self:GetNemesis())

	local seq = self:LookupSequence("TrapActionOut")
	local duration = self:SequenceDuration(seq)/1
	
	
	timer.Simple(duration,function() if IsValid(self) then
	self:Remove()
	end end)
	
	end 
	end
	if Owner:GetPos():Distance(self:GetPos()) > self.MaxTPDist then
	ply:SetNWBool('DBDHag_TPViable',false)
	end
	end
end
------------------------------------------------  
function ENT:DisappearHusk()
	local seq = self:LookupSequence("TrapActionOut")
	local duration = self:SequenceDuration(seq)
	self:RemoveGesture(ACT_RANGE_ATTACK1)
	self:RemoveGesture(ACT_RANGE_ATTACK2)
	self:AddGesture(ACT_RANGE_ATTACK2,false)
	self:EmitSound("dbd/hag/trapend"..math.random(1,4)..".mp3",75,100)
	timer.Simple(duration,function() if IsValid(self) then self:Remove() end end)
	
	
	
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local bone = self:DrG_SearchBone("joint_Head_01")
	local pos = self:GetBonePosition(bone)
	if pos == self:GetPos() then
	pos = self:GetBoneMatrix(bone):GetTranslation()
	end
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
------------------------------------------------  
function ENT:OnTakeDamage(dmg) 
	return 0
end
------------------------------------------------  
function ENT:OnRemove()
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


end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)