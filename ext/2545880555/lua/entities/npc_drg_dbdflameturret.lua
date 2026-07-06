if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "The Turret"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/xeno_turret.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_MECH
ENT.RagdollOnDeath = false
ENT.CollisionBounds = Vector(6, 6, 55)
ENT.BehaviourType = AI_BEHAV_CUSTOM
-- Stats --
ENT.SpawnHealth = 50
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
ENT.SpotDuration = 1
ENT.StunCD = 0
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
ENT.GiveUpPatrolCD = 0
ENT.IsKicking = false
ENT.HasPower = true
ENT.CanKickDoors = true
ENT.CanBloodLust = true
ENT.Omniscient = false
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
ENT.Factions = {"FACTION_REBELS","FACTION_HL2_REBELS","FACTION_ANIMALS"}
ENT.Frightening = false
ENT.Teamed = false
ENT.AllyDamageTolerance = 0.33
ENT.AfraidDamageTolerance = 0.33
ENT.NeutralDamageTolerance = 0.33

-- Locomotion --

ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 50
ENT.StepHeight = 20
ENT.MaxYawRate = 150


-- Climbing --
ENT.ClimbLedges = false
-- Movements --
ENT.WalkSpeed = 5
ENT.RunSpeed = 5

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.SightFOV = 360
ENT.SightRange = 375
ENT.HearingCoefficient = 0

-- Power --
ENT.Firing = false
ENT.Disabled = false

ENT.AttackCD = 0

ENT.MalfDur = 0
ENT.MalfTime = 6
ENT.DisableTime = 5

ENT.FireCD = 0
ENT.DamageCD = 0

ENT.Charges = 100
ENT.MaxCharges = 100

ENT.FlameDamage = 1

ENT.DrainCD = 0
ENT.GainCD = 0
ENT.DrainRate = 0.25
ENT.GainRate = 0.1


ENT.DrainRate = 0.25
ENT.GainRate = 0.1
ENT.FlameDamage = 2

-- Sounds --


ENT.ActiveSound = nil
ENT.FlameSound = nil

ENT.AlarmSndCD = 0

ENT.PossessionEnabled = false

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()
	self.AttackCD = CurTime() + 1
	self:SetNWBool('DBD_IsNextbot',true)
	self:SetPlayersRelationship(D_NU,99)
	self:SetNWInt('DBDFlame_Damage',self.FlameDamage)
	self:Custom_PlaySequence("Deploy")
	timer.Simple(0.1,function() if IsValid(self) then self:SetCustomStats() end end)
	self:EmitSound("dbd/xenomorph/turret/turret_deployed_"..math.random(1,3)..".mp3",80,math.random(90,110))
	timer.Simple(0.1,function() if IsValid(self) then self:EmitSound("dbd/xenomorph/turret/prepare_l"..math.random(1,3).."_"..math.random(1,2)..".mp3",80,math.random(90,110)) end end)
	timer.Simple(0.5,function() if IsValid(self) then self:EmitSound("dbd/xenomorph/turret/prepare_l4_"..math.random(1,2)..".mp3",80,math.random(90,110)) end end)
	timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/xenomorph/turret/turret_ready_"..math.random(1,2)..".mp3",80,math.random(95,105)) end end)

 
	local afilter = RecipientFilter()
	afilter:AddAllPlayers()
	self.ActiveSound = CreateSound( self,"dbd/xenomorph/turret/active_loop.wav",afilter )
	self.ActiveSound:SetSoundLevel(80)
	self.ActiveSound:PlayEx(0.15,100)

	self.FlameSound = CreateSound( self,"dbd/xenomorph/turret/turret_flame_loop"..math.random(1,2)..".wav",afilter )
	self.FlameSound:SetSoundLevel(80)
	self.FlameSound:PlayEx(0.1,100)
	self.FlameSound:ChangeVolume(0,0)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

	self.DrainRate = Creator:GetInfoNum( "dbd_xenomorph_turretdrainrate", 1 )
	self.GainRate = Creator:GetInfoNum( "dbd_xenomorph_turretgainrate", 1 )
	self.FlameDamage = Creator:GetInfoNum( "dbd_xenomorph_turretdamage", 1 )
	self.Charges = Creator:GetInfoNum( "dbd_xenomorph_turretmaxcharges", 1 )
	self.MaxCharges = Creator:GetInfoNum( "dbd_xenomorph_turretmaxcharges", 1 )

	self:SetNWInt('DBDFlame_Damage',self.FlameDamage)
	
	self:SetNWInt('DBDTurret_SlowMulti',Creator:GetInfoNum( "dbd_xenomorph_turretslowmulti", 1 ))
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnNewEnemy()
	
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------   
function ENT:CustomThink()
	if !self:IsAIDisabled() then 
		self:GainCharges()
		self:MalfunctionChecks()
		self:CheckNearestXeno()
		
		----- Flame effect and damage -----

		if !self.Disabled and !self:HasEnemy() then
			self.Firing = false
			self.FlameSound:ChangeVolume(0,0)
			self:StopParticles()
		
		end

		if self:HasEnemy() and !self.Disabled and CurTime() > self.AttackCD  then

			local En = self:GetEnemy()

			if self:GetPos():Distance(En:GetPos()) <= 450 then
			self:AimAt(En:GetPos())
			end

			if !self.Disabled and self:GetPos():Distance(En:GetPos()) > 375 then
				self.Firing = false
				self.FlameSound:ChangeVolume(0,0)
				self:StopParticles()	
				
			end

			if self:GetPos():Distance(En:GetPos()) <= 375 then
				self.Firing = true
				self.FlameSound:ChangeVolume(0.5,0)

				self:SetSkin(2)
				----- drain charges -----

				if  CurTime() > self.DrainCD then
					if self.Charges == 0 then
						self:Malfunction(self.MalfTime)
					else
					self.DrainCD = CurTime() + self.DrainRate
					self.Charges = math.max(0,self.Charges - 8 )
					end
				end



					---- damage ----
				if CurTime() > self.DamageCD then
					
					self.DamageCD = CurTime() + 0.2

					local fire = ents.Create("prop_dynamic")
					local attach = self:GetAttachment(1)
					local pos = attach.Pos
					local velpos = attach.Pos + self:GetForward()*2
					local ang = attach.Ang
				

						--- enemy direction offset ---

						if self:HasEnemy() then
							local En = self:GetEnemy()

							if En:IsNextBot() then
								local vel = En:GetVelocity()
								local velpos = pos + (Vector(vel.x*0.2,vel.y*0.2,vel.z*0.2))

							end
						end



					fire:SetModel("models/hunter/blocks/cube025x025x025.mdl")
					fire:SetPos(velpos)
					fire:SetAngles(ang)
					fire:SetNWInt('DBDFlame_Lifespan',CurTime() + 0.7)
					fire:Spawn()
					fire:SetOwner(self)
					fire:SetNoDraw(true)
					fire:SetNWBool('DBDNB_Flame',true)

				end

					---- effects ----
				if CurTime() > self.FireCD then
				self.FireCD = CurTime() + 1.5
				ParticleEffectAttach( "dbdxeno_flame", 4, self, 3 )
				end

			end


	end

	end
end
------------------------------------------------   
function ENT:CheckNearestXeno() --- for the warning beeps
	if self:NearestXeno() != "none" and !self.Firing and !self.Disabled then
		local dist = self:GetPos():Distance(self:NearestXeno())*0.0015

			if dist <= 20 and CurTime() > self.AlarmSndCD then
				local cd = math.max(0.8,math.min(3,dist))
				local snd = "dbd/xenomorph/turret/alarm_1.mp3"
				if dist <= 1.1 then snd = "dbd/xenomorph/turret/alarm_2.mp3" end
				self:EmitSound(snd,80,100 + (dist*0.00075))
				self.AlarmSndCD = CurTime() + cd
				self:SetSkin(1)
				timer.Simple(math.min(cd*0.85,0.5),function() if IsValid(self) and !self.Firing then self:SetSkin(0) end end)
			end
	end
end
------------------------------------------------   
function ENT:NearestXeno() --- return the nearest xenomorph
	local tbl = {}
	local classtbl = ents.FindByClass("npc_drg_dbdxenomorph")

	for k,v in pairs(ents.FindByClass("prop_dynamic")) do
		if v:GetNWBool('DBDXeno_IsThreatToTurret',false) == true then
			table.insert(classtbl,v)
		end
	end

	for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
		if v:GetNWBool('DBDXeno_IsThreatToTurret',false) == true then
			table.insert(classtbl,v)
		end
	end

	for k,v in pairs(classtbl) do
		if !v.Traveling then
		table.insert(tbl,{Pos = v:GetPos(), Distance = self:GetPos():Distance(v:GetPos())})
		end
	end
	table.SortByMember( tbl, "Distance",true)
	if table.Count(tbl) != 0 then
	local pickedxeno = tbl[1]
	return pickedxeno.Pos
	else
	return "none"
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GainCharges()
	if !self.Firing and CurTime() > self.GainCD then
		self.GainCD = CurTime() + self.GainRate

		self.Charges = math.min(self.MaxCharges,self.Charges + 2)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:MalfunctionChecks()
	if self.Disabled then


	if CurTime() > self.MalfDur then
		self:Repair()
	end

	---- effects ----
	if CurTime() > self.FireCD then
	self.FireCD = CurTime() + 1
	ParticleEffectAttach( "dbdxeno_smoke", 4, self, 2 )
	end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Repair()
	self.FireCD = CurTime() + 0.1
	self.AttackCD = CurTime() + 1
	self.IdleAnimation = ACT_IDLE
	self.Charges = self.MaxCharges
	self.Disabled = false
	self:StopParticles()
	self:SetSkin(0)
	self:StopSound("dbdturret_overheat_1")
	self:StopSound("dbdturret_overheat_2")
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Malfunction(time)
	self:StopParticles()
	self.FireCD = CurTime() + 0.1
	self.MalfDur = CurTime() + time
	self.Disabled = true
	self.Firing = false
	self.IdleAnimation = ACT_SIGNAL1
	self.FlameSound:ChangeVolume(0,0)

	self:EmitSound("dbdturret_overheat_"..math.random(1,2))
	
	self:SetSkin(2)
end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:AimAt(pos)
    self:DirectPoseParametersAt(pos, "aim", self:GetPos())
  end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.ActiveSound)
	
	self.BreathCD = CurTime() + math.random(3,4)
	self.BreathSet = 1
end
------------------------------------------------  
function ENT:Custom_StopSound(sound) 
	if sound then sound:Stop()
	end 
end
------------------------------------------------
function ENT:OnTakeDamage(dmg)
	if dmg:GetDamage() >= self:Health() then self:EmitSound("dbd/xenomorph/turret/turret_destroyed_"..math.random(1,3)..".mp3",80,100) ParticleEffect("dbdxeno_explosion",self:GetPos() + self:GetUp()*25,Angle(0,0,0),nil) end

end
------------------------------------------------  
function ENT:OnRemove()
	self:Custom_StopSound(self.ActiveSound)
	self:Custom_StopSound(self.FlameSound)

	self:StopSound("dbdturret_overheat_1")
	self:StopSound("dbdturret_overheat_2")
end
------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)