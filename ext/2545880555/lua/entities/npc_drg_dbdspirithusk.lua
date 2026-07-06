if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Husk"
ENT.Models = {"models/dbd/spirit_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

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

-- AI --
ENT.SpotDuration = 20
ENT.StunCD = 0
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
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

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDSPIRIT"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 1000
ENT.Deceleration = 2000
ENT.JumpHeight = 50
ENT.StepHeight = 20
ENT.MaxYawRate = 300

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

ENT.HasIdleGesture = false
ENT.ReaddIdleGestureCD = 0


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



-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/barefoot/concretestep1.wav","dbd/shared/barefoot/concretestep2.wav", "dbd/shared/barefoot/concretestep3.wav", "dbd/shared/barefoot/concretestep4.wav"}

ENT.StepSoundLevel = 70

ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.NLoopSound = nil

ENT.NSound = nil
ENT.NSoundSet = 1
ENT.NSoundCD = 0

ENT.RSound = nil
ENT.RSoundSet = 1
ENT.RSoundCD = 0

ENT.ScreamSound = nil
ENT.ScreamSoundSet = 1
ENT.ScreamSoundCD = 0


-- Possession --


ENT.PossessionEnabled = false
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
ENT.PossessionBinds = {
  [IN_JUMP] = {{
    coroutine = false,
    onkeydown = function(self) 
      self:Jump(50)
    end
  }},
  [IN_ATTACK] = {{
    onkeydown = function(self) 
      if self.IsMeleeAttacking == false and CurTime() > self.MeleeCD then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
    end
  }},
  [IN_ATTACK2] = {{
  }}

 
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self:AddGesture(ACT_IDLE,false)
	self:DisableAI()
	self.NLoopSound = CreateSound(self,"dbd/spirit/normalloop.wav")
	self.NLoopSound:SetSoundLevel(70)
	self.NLoopSound:PlayEx(0.8,100)
	self.RSoundCD = CurTime() + math.random(6,12)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self.NSoundSet = math.random(1,3)
	self.RSoundSet = math.random(1,3)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)

end
function ENT:SetDBDFaction()
	local owner = self:GetOwner()
	
	if owner:IsInFaction("FACTION_DBD") then
	self:JoinFaction("FACTION_DBD")
	end
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------   
function ENT:CustomThink()
	self:CustomThink_AIEnabled()
	self:DoNormalSound()
	self:DoRandomSound()
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoNormalSound() ---- not normal as in normal

	if !self:IsMeleeBusy() and self.NSoundSet == 1 and CurTime() > self.NSoundCD then
	self.NSound = CreateSound(self,"dbd/spirit/normal"..math.random(1,2)..".mp3")
	self.NSoundCD = CurTime() + math.random(3,5)
	self.NSound:SetSoundLevel(62)
	self.NSound:PlayEx(0.45,100)
	self.NSoundSet = 2
	end
	
	if !self:IsMeleeBusy() and self.NSoundSet == 2 and CurTime() > self.NSoundCD then
	self.NSoundCD = CurTime() + math.random(3,5)
	self.NSound = CreateSound(self,"dbd/spirit/normal"..math.random(3,4)..".mp3")
	self.NSound:SetSoundLevel(62)
	self.NSound:PlayEx(0.45,100)
	self.NSoundSet = 3
	end
	
	if !self:IsMeleeBusy() and self.NSoundSet == 3 and CurTime() > self.NSoundCD then
	self.NSoundCD = CurTime() + math.random(3,5)
	self.NSound = CreateSound(self,"dbd/spirit/normal"..math.random(5,6)..".mp3")
	self.NSound:SetSoundLevel(62)
	self.NSound:PlayEx(0.45,100)
	self.NSoundSet = 1
	end
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoRandomSound() ---- not normal as in normal

	if !self:IsMeleeBusy() and self.RSoundSet == 1 and CurTime() > self.RSoundCD and CurTime() < self.NSoundCD then
	self:Custom_StopSound(self.NSound)
	self.NSoundCD = CurTime() + math.random(4,5)
	self.RSound = CreateSound(self,"dbd/spirit/jerky"..math.random(1,4)..".mp3")
	self.RSoundCD = CurTime() + math.random(6,12)
	self.RSound:SetSoundLevel(70)
	self.RSound:PlayEx(0.6,100)
	self.RSoundSet = 2
	end

	if !self:IsMeleeBusy() and self.RSoundSet == 2 and CurTime() > self.RSoundCD and CurTime() < self.NSoundCD then
	self:Custom_StopSound(self.NSound)
	self.NSoundCD = CurTime() + math.random(4,5)
	self.RSound = CreateSound(self,"dbd/spirit/wince"..math.random(1,4)..".mp3")
	self.RSoundCD = CurTime() + math.random(6,12)
	self.RSound:SetSoundLevel(70)
	self.RSound:PlayEx(0.6,100)
	self.RSoundSet = 3
	end	
	
	if !self:IsMeleeBusy() and self.RSoundSet == 3 and CurTime() > self.RSoundCD and CurTime() < self.NSoundCD then
	self:Custom_StopSound(self.NSound)
	self.NSoundCD = CurTime() + math.random(4,5)
	self.RSound = CreateSound(self,"dbd/spirit/sad"..math.random(1,3)..".mp3")
	self.RSoundCD = CurTime() + math.random(6,12)
	self.RSound:SetSoundLevel(70)
	self.RSound:PlayEx(0.6,100)
	self.RSoundSet = 1
	end	


	
end
------------------------------------------------   
function ENT:RemoveIdleGestureTemp(dur)
	self:RemoveGesture(ACT_IDLE_ANGRY)
	self.HasIdleGesture = false  
	self.ReaddIdleGestureCD = CurTime() + dur
end
------------------------------------------------   
function ENT:ReaddIdleGesture() 
	if self.HasIdleGesture == false and CurTime() > self.ReaddIdleGestureCD then
	
	self.HasIdleGesture = true
	self:AddGesture(ACT_IDLE_ANGRY,false)
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:IsMeleeBusy()
    if self.IsMeleeAttacking == true || self.IsWiping == true then
	return true else
	return false
	end
end
------------------------------------------------  
 function ENT:OnTakeDamage(dmg)
  self:SpotEntity(dmg:GetAttacker())
  return 0
end
------------------------------------------------  
function ENT:OnRemove()
	self:StopCustomSounds()
	self:Custom_StopSound(self.NLoopSound)
	self:Custom_StopSound(self.ScreamSound)
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
	self:Custom_StopSound(self.NSound)
	self.NSoundCD = CurTime() + math.random(3,5)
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
