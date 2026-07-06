if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Knight"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/knight_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_MECH
ENT.RagdollOnDeath = true
ENT.Spawnable = false
ENT.CollisionBounds = Vector(10, 10, 72)
ENT.BehaviourType = AI_BEHAV_BASE
-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10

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

-- Wipe Options --

ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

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
ENT.SpotDuration = 8
ENT.StunCD = 0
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
ENT.WeaponModel = nil
ENT.WeaponEnt = nil

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

ENT.StuckCharges = 0
ENT.StuckDrainCD = 0
ENT.StuckMaxDist = 1

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDKNIGHT"}
ENT.Frightening = true
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Climbing --
ENT.ClimbLedges = false

-- Movements --
ENT.UseWalkframes = false
ENT.WalkSpeed = 1
ENT.RunSpeed = 1
ENT.DefaultRunSpeed = 1

ENT.Idling = false
ENT.PlayIdle = 0

ENT.StartAnimCD = 0


-- Sounds --

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StepSound = nil
ENT.BreathSet = 1
ENT.BreathCD = 0
ENT.BreathSoundLevel = 40
ENT.BreathSound = nil

ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil

ENT.ImpactSoundCD = 0

ENT.WepMdl = "models/dbd/wepmodels/knight_wep1.mdl"

-- Possession --


ENT.PossessionEnabled = true
ENT.PossessionCrosshair = true
ENT.PossessionMovement = POSSESSION_MOVE_8DIR
ENT.PossessionViews = {
  {
    offset = Vector(0, 5, 25),
    distance = 100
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

      self:Jump(50)

    end
  }}
}

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.PlayIdle = CurTime() + 0.5
	

	self:SetNWBool('DBD_IsNextbot',true)
	self.WeaponEnt = ents.Create("prop_physics")
	self.WeaponEnt:SetModel(self.WepMdl)
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())
end
------------------------------------------------    
function ENT:DBDBreathSound()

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
	self:DisableAI()
	

end
------------------------------------------------
function ENT:SetDBDFaction()
	local owner = self:GetOwner()
	
	if owner:IsInFaction("FACTION_DBD") then
	self:JoinFaction("FACTION_DBD")
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 

	if CurTime() > self.StartAnimCD and !self.Idling then
	self.StartAnimCD = CurTime() + 1
	self:AddGesture(ACT_SIGNAL1,false)
	end


	if !self.Idling and CurTime() > self.PlayIdle then
	self.Idling = true
	self.PlayIdle = CurTime() + 1
	self:RemoveGesture(ACT_SIGNAL1)
	self:AddGesture(ACT_IDLE_ANGRY,false)
	else
	
	end
	
end



end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)