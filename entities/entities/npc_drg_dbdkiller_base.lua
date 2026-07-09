if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 0
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10
ENT.CollisionBounds = Vector(12, 12, 72)

----- Base Setup -------
ENT.BehaviourType = AI_BEHAV_BASE
ENT.ModelScale = 1
ENT.RagdollOnDeath = true
ENT.LimitedThinkCD = 0
ENT.DisplayCD = 0
ENT.AvoidCD = 0
ENT.PropBreakCharges = 0
ENT.GPowerCD = 0

ENT.StuckTokens = 0
ENT.StuckUpdateDelay = 0
ENT.StuckDrainCD = 0

-- Detection --
ENT.EyeBone = "joint_Head_01"
ENT.EyeOffset = Vector(0, 0, 0)
ENT.EyeAngle = Angle(0, 0, 0)
ENT.SightFOV = 150
ENT.SightRange = 15000
ENT.MinLuminosity = 0
ENT.MaxLuminosity = 1
ENT.HearingCoefficient = 1

-- Movements --
ENT.UseWalkframes = false
ENT.WalkSpeed = 322
ENT.RunSpeed = 322
ENT.DefaultRunSpeed = 322

-- Animations --
ENT.WalkAnimation = ACT_RUN
ENT.WalkAnimRate = 1
ENT.RunAnimation = ACT_RUN
ENT.RunAnimRate = 1
ENT.IdleAnimation = ACT_IDLE
ENT.IdleAnimRate = 1
ENT.JumpAnimation = ACT_GLIDE
ENT.JumpAnimRate = 1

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
ENT.StopWhileAttacking = false

-- Climbing --
ENT.ClimbLedges = true
ENT.ClimbLedgesMaxHeight = 600
ENT.ClimbLedgesMinHeight = 25
ENT.LedgeDetectionDistance = 1

ENT.ClimbOffset = Vector(0, 0, 0)
ENT.ClimbUpAnimation = ACT_IDLE
ENT.ClimbDownAnimation = ACT_IDLE

-- Locomotion --
ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.JumpHeight = 64
ENT.StepHeight = 16
ENT.MaxYawRate = 900

-- Relationships --
ENT.DefaultRelationship = D_HT
ENT.Frightening = true
ENT.Teamed = false
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Mori --
ENT.PerformingMori = false
ENT.MoriBase = nil
ENT.MoriSearchCD = 0
ENT.MoriTarget = nil
ENT.MoriCD = 0

ENT.PCam = nil

-- Stun --
ENT.StunCD = 0
ENT.StunAllowed = true
ENT.AllowBlastStun = true
ENT.AllowGeneral = true
ENT.GeneralDamageTres = 50
ENT.GeneralDamageChance = 50

-- AI --
ENT.SpotDuration = 10
ENT.WanderDist = 3000
ENT.DoorOpenCD = 0
ENT.DoorCheckCD = 0
ENT.GiveUpPatrolCD = 0
ENT.IsKicking = false
ENT.HasPower = true
ENT.CanKickDoors = true
ENT.CanBloodLust = true
ENT.BloodlustTime = 10
ENT.MaxBloodlustCharges = 3
ENT.BloodlustCharges = 0
ENT.BloodlustSpeedAdd = 14
ENT.WeaponModel = nil
ENT.WeaponEnt = nil
ENT.DeathDropHeight = 10000

ENT.MiniBloodLustCD = 0
ENT.BloodLustCD = 0
ENT.BloodLustLevel = 0

-- Locker --
ENT.LockerEnt = nil
ENT.UseLockers = true
ENT.SearchingLocker = false
ENT.SearchingHuntressLocker = false
ENT.GiveUpPlayerLockerCD = 0
ENT.CancelLockerSearchCD = 0
ENT.OpenCD = 0
ENT.LockerCD = 0
ENT.RandomPlayerCD = 0 ---- Pick random player to "Patrol" near every once in a while
ENT.FindCD = 0

-- Sounds --
ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.StepSoundLevel = 70
ENT.StepVolume = 1
ENT.StunSet = 1
ENT.StunSoundCD = 0
ENT.StunSound = nil
ENT.ImpactSoundCD = 0

if SERVER then
------------------------------------------------------------------------------------------------
  function ENT:BehaveUpdate() 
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
	self:DBDNetworkValues()
	self:DBDDoorPopup()
	self:DBD_PersonalNV()
	self:DBD_StuckDetection()
	self:CustomThinkFuncs()
	self:Custom_StuckDrainPassive()
end
------------------------------------------------
function ENT:DBDDoorPopup()
	-------------- Door Button Pop up ---------
	
	if self:IsPossessed() and !self:UsingPower() then
		local ply = self:GetPossessor()
		local door = self:GetNWEntity('DBDNB_DoorEntity',nil)
		local jumpDown = self.DBD_PossessorJumpDown or ply:KeyDown(IN_JUMP)
		
		if IsValid(door) then
			if  door:GetClass() != "prop_vehicle_prisoner_pod" and jumpDown and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and self.IsKicking == false then
				if self:IsDoorLocked(door) == false then
				self.DoorCheckCD = CurTime() + 1.5
				
				if !self:DoorIsOpen(door) then
					
				door:Fire("Use",self,0,self,self)
				else
				door:Fire("Close",self,0,self,self)
				end
				
				
				else
				self.OpenCD = CurTime() + 3
				self.DoorCheckCD = CurTime() + 1.5
				self:KickOpenDoor(door)
				end
			end
			
			if door:GetClass() == "prop_vehicle_prisoner_pod" and jumpDown and CurTime() > self.OpenCD and CurTime() > self.LockerCD and !self:IsMeleeBusy() then
			self:OpenLocker(door)
			
			end
			
			
		end
		
		local startpos = self:GetShootPos() + self:GetUp()*10
		local endpos2 = startpos + ply:GetAimVector()*80
		local doortbl = {
		prop_door_rotating = true,
		prop_door = true,
		func_door_rotating = true,
		func_door = true,
		prop_vehicle_prisoner_pod = true}
	
			local tr = util.TraceLine( {
				start = startpos,
				endpos = endpos2,
				filter = self,
				mask = MASK_PLAYERSOLID})
				
				local ent = tr.Entity
				if IsValid(ent) and self:IsViableDoor(ent,doortbl) then
				self:SetNWEntity('DBDNB_DoorEntity',ent)
				else
				self:SetNWEntity('DBDNB_DoorEntity',NULL)
				end
		end
		
end
------------------------------------------------   
function ENT:CustomThinkFuncs()
	
end
------------------------------------------------
function ENT:DBD_StuckDetection()
	if CurTime() > self.StuckUpdateDelay and !self:UsingPower() and !self:IsPossessed() then
		self.StuckUpdateDelay = CurTime() + 0.1

		if self.loco:IsStuck() then
			self.StuckDrainCD = CurTime() + 5
			self.StuckTokens = math.min(22,self.StuckTokens + 1)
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
function ENT:Custom_StuckDrainPassive()
	if CurTime() > self.StuckDrainCD then
		self.StuckDrainCD = CurTime() + 3
		self.StuckTokens = math.max(0,self.StuckTokens - 2)
	end
end
------------------------------------------------
function ENT:Custom_FaceNearestNav()
	if navmesh.IsLoaded() then
		local nav = navmesh.GetNearestNavArea( self:GetPos() + self:GetUp()*25,true,1250,false,true)	
		if nav and nav:IsValid() then
			self:CallInCoroutine(function() 
			self:FaceInstant(nav:GetCenter())
			end)

		end
	end
end
------------------------------------------------   
function ENT:DBDNetworkValues()
end
------------------------------------------------
function ENT:IsViableDoor(door,doortbl)
	if doortbl[door:GetClass()] then return true else return false end
end
------------------------------------------------
function ENT:JumpClimbRestrictions()
	if !self:IsOnGround() or self:IsMeleeBusy() then self.CanJump = false else self.CanJump = true end
	if !self:IsOnGround() or self:IsMeleeBusy() then self.ClimbLedges = false else self.ClimbLedges = true end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:MoriChecks()
	self:PossessorMeleeCode()
	self:PrepareMeleeAttack()
	self:DoMeleeDamage()
	self:DoMeleeEnvironmentHit()
	self:CancelMeleePossessor()
	self:OpenDoors()
	self:SearchForLockedDoor()
	self:MissMeleeAttack()
	self:DoEnemyPoseParameters() 
	self:OpenTargetedLocker()
	self:MeleeFaceEnemy()
	self:CustomAIEnabledFuncs()

	------- limited Think Cooldown for performance ------
	if CurTime() > self.LimitedThinkCD then
		self.LimitedThinkCD = CurTime() + 0.6
		self:JumpClimbRestrictions()
		self:BloodLust()
		self:FootstepSurfaceCode()
		self:CancelLockerSearchChecks()
	end

	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
	end

	if !self:IsPossessed() then

	local proptbl = {
	func_glass = true,
	prop_physics = true,
	prop_physics_multiplayer = true,
	prop_dynamic = true,
	func_breakable = true,
	func_breakable_surf = true
	}

			local ktrace = util.TraceHull({
				start = self:GetPos(),
				endpos = self:GetPos() + self:GetForward()*4,
				ignoreworld = true,
				filter = function( ent ) return ( proptbl[ent:GetClass()] ) end,
				mins = Vector( Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0) ),
				maxs = Vector( Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z) )
				})
				if IsValid(ktrace.Entity) then
					local ent = ktrace.Entity
					if self.PropBreakCharges == 100 then
					self.PropBreakCharges = 0
						if ent:GetModel() != "models/props_c17/oildrum001_explosive.mdl" then
						ent:TakeDamage(15)
						end

						local phys = ent:GetPhysicsObject()

						if IsValid(phys) then phys:SetVelocity(self:GetForward()*5) end
						 
					else
					self.PropBreakCharges = math.min(100,self.PropBreakCharges + 4)
					end
				end
	end

	end 
end

----------------------------------------
------------- Basic Setup -------------
----------------------------------------

------------------------------------------------  
function ENT:CustomInitialize()
	
	self:CustomInitialize_Personal()
	
	self:SetNWBool('DBD_IsNextbot',true)
	self:SetNWBool('DBDKiller_HasMori',true)
	self.MeleeCD = CurTime() + 1
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	
	self:SetCollisionGroup(COLLISION_GROUP_NPC)
	self:SetSolidFlags(FSOLID_CUSTOMRAYTEST)

	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)

	timer.Simple(0.01,function() if IsValid(self) then 
	self:SetCustomStats()
	end end)
end
----------------------------------------
	function ENT:AvoidObstacles(forwardOnly)
		if IsValid(self:GetCreator()) and self:GetCreator():GetInfoNum("drgbase_avoid_obstacles", 1) == 0 then return end

		if !self:IsMoving() and !self:IsPossessed() then self:MoveForward() end

		if CurTime() > self.AvoidCD then

		self.AvoidCD = CurTime() + 0.8
		
		local hulls = self:CollisionHulls(nil, forwardOnly)
		local direction
		if forwardOnly then
			if hulls.NorthWest.Hit and hulls.NorthEast.Hit then
				direction = "N"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end ) 
			elseif hulls.NorthWest.Hit then
				direction = "NW"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
			elseif hulls.NorthEast.Hit then
				direction = "NE"
				self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
			else return false end
			return true, direction
		else
			local nbHit = 0
			for k, tr in pairs(hulls) do
				if tr.Hit then nbHit = nbHit+1 end
			end
			if nbHit == 3 then
				if not hulls.NorthWest.Hit then
					direction = "SE"
					self:MoveForward(math.random(5,15))
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.NorthEast.Hit then
					direction = "SW"
					self:MoveForward(math.random(5,15))
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.SouthEast.Hit then
					direction = "NW"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif not hulls.SouthWest.Hit then
					direction = "NE"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 2 then
				if hulls.NorthWest.Hit and hulls.NorthEast.Hit then
					direction = "N"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
				elseif hulls.NorthEast.Hit and hulls.SouthEast.Hit then
					direction = "E"
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.SouthEast.Hit and hulls.SouthWest.Hit then
					direction = "S"
					self:MoveForward(math.random(5,15))
				elseif hulls.SouthWest.Hit and hulls.NorthWest.Hit then
					direction = "W"
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 1 then
				if hulls.SouthEast.Hit then
					direction = "SE"
					self:MoveForward(math.random(5,15))
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.SouthEast.Hit then
					direction = "SW"
					self:MoveForward(math.random(5,15))
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.NorthWest.Hit then
					direction = "NW"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveRight(55,function() if CurTime() < self.AvoidCD then return false end end)
				elseif hulls.NorthEast.Hit then
					direction = "SE"
					self:MoveBackward(math.random(6,12),function() if CurTime() < self.AvoidCD then return false end end )
					self:MoveLeft(55,function() if CurTime() < self.AvoidCD then return false end end)
				end
			elseif nbHit == 0 then return false end
			return true, direction or "ALL"
		end

	end
	end
----------------------------------------
function ENT:PickRandomPatrolPlayer()
	if self.SearchingLocker == false then

		local tbl = {}
		for k,v in RandomPairs(player.GetAll()) do
			table.insert(tbl,v)
		end
		
		if table.Count(tbl) != 0 then
		local lockcd = math.Round(self.LockerCD-CurTime(),0)
		self.LockerCD = CurTime() + lockcd + 3
		self.RandomPlayerCD = CurTime() + math.random(12,24)
		self.GiveUpPatrolCD = CurTime() + math.random(8,14)
		local ppos = tbl[1]:DrG_RandomPos(350,650)
		self:AddPatrolPos(ppos)
		 debugoverlay.Sphere(ppos, 25, 8, Color( 255, 125, 255 ),true )
		else
		self:AddPatrolPos(self:RandomPos(self.WanderDist))
		self.GiveUpPatrolCD = CurTime() + math.random(6,10)
		end
	
	end
end
------------------------------------------------
function ENT:Custom_OnTookDamage()

end
------------------------------------------------
function ENT:AllowGenericDmgStun(dmg, hitgroup)
	if self.AllowGeneral == false then return false else
	local chance = math.random(self.GeneralDamageChance,100)
		if chance >= 90 and dmg:GetDamage() >= self.GeneralDamageTres and dmg:GetDamageType() != DMG_BLAST then return true end
	end
end
------------------------------------------------
function ENT:ShouldStun(dmg, hitgroup)
	if self.StunAllowed == false then return false else
	if dmg:GetDamageType() == DMG_CRUSH || (dmg:GetDamageType() == DMG_BLAST and self.AllowBlastStun) || self:AllowGenericDmgStun(dmg) == true then return true end
	end
end
------------------------------------------------
function ENT:CancelWipe()
	if self.IsWiping then
		self.IsWiping = false
		self.RunAnimRate = 1
		self.WalkAnimRate = 1
		if self.WipeGest then
			self:RemoveGesture(self.WipeGest)
		end
	end
end
------------------------------------------------  
function ENT:OnTookDamage(dmg, hitgroup) 
	if dmg:GetDamage() >= 10 and self:ShouldStun(dmg, hitgroup) and CurTime() > self.StunCD and self.IsKicking == false then
	
	self:Custom_OnTookDamage()
	self.StunCD = CurTime() + 6
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveAllGestures()
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:Custom_Stun()
	end
end
----------------------------------------
function ENT:OnNewEnemy()
	self.BloodLustCD = CurTime() + self.BloodlustTime
end
------------------------------------------------    
function ENT:OnReachedPatrol()
    self:Wait(math.random(0,1))
end
------------------------------------------------    
function ENT:OnSpawn()
	self.CurrentWalkSpeed = self.WalkSpeed
	self.CurrentRunSpeed = self.RunSpeed
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*72
	local trace = self:DrG_TraceLine(self:GetAimVector()*72,{start = pos})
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
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end

----------------------------------------
-------------- Mori Setup --------------
----------------------------------------

------------------------------------------------
function ENT:IsViableMori(ent)
	if ent:IsMoriable() then return true end
end

------------------------------------------------   
function ENT:MoriChecks()

	-------- Player -----------
	if self:IsPossessed() and !self:IsMeleeBusy() and !self:UsingPower() then 
	local ply = self:GetPossessor()

	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if self:GetPos():Distance(v:GetPos()) <= 75 and self:IsViableMori(v) then self.MoriTarget = v v:SetNWEntity('DBDMori_Inflictor',self) else self.MoriTarget = nil v:SetNWEntity('DBDMori_Inflictor',nil) end end

	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if v:GetNWEntity('DBDMori_Inflictor',nil) == self and ply:KeyDown(IN_ATTACK) then 
	if v:IsValid() and self:IsViableMori(v) and CurTime() > self.MeleeCD and self:GetPos():Distance(v:GetPos()) <= 75 then
		self:PerformMori(v)
	end

	end

	end end


	--------- bot -------------
	if !self:IsPossessed() and !self:IsMeleeBusy() and !self.PerformingMori then
	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do if self:GetPos():Distance(v:GetPos()) <= 75 then self:SetNWEntity('DBDMori_Target',v) end end
	local moritarget = self:GetNWEntity('DBDMori_Target',nil)
	if moritarget:IsValid() and self:IsViableMori(moritarget) and CurTime() > self.MeleeCD and self:GetPos():Distance(moritarget:GetPos()) <= 75 then
		self:FaceInstant(moritarget)
		self:PerformMori(moritarget)
		
	end
end
end

------------------------------------------------
function ENT:CreatePCam()
	------ Player Cam -----------
	local attachn = self:LookupAttachment("cam")
	local attachment = self:GetAttachment(attachn)

	self.PCam = ents.Create("prop_dynamic")
	self.PCam:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self.PCam:SetPos(attachment.Pos)
	self.PCam:SetParent(self,attachment)
	self.PCam:SetRenderMode(RENDERMODE_NONE)
	self.PCam:DrawShadow(false)
end


----------------------------------------
------------- Basic Attack -------------
----------------------------------------

------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if self.CanMelee == true and !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	if !IsValid(self.MoriTarget) then
	self:Custom_StartMeleeAttack()
	self.IsMeleeAttacking = true
	
	self.MeleeDamageCD = CurTime() + 0.4
	
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.CurrentWalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.CurrentRunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
	self.DisplayCD = CurTime() + self.LungeTime + 0.1
	end
end
------------------------------------------------  
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if self.CanMelee == true and !self:UsingPower() and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
	  end
	end
end
------------------------------------------------   
function ENT:MeleeFaceEnemy() 
	self:ReactInCoroutine(function(self)
	if self.IsMeleeAttacking == true and self:HasEnemy() then
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	self:FaceInstant(self:GetEnemy())
	end end
	end)
end
------------------------------------------------
-- Surface material helpers for melee/hatchet impact sounds.
local MELEE_SURFACE_MATERIALS = {
    dirt = {"dirt", "grass", "sand", "mud", "snow", "foliage", "leaves",
            "gravel", "pebbles"},
    wood = {"wood", "tree", "plank", "board", "timber"},
    metal = {"metal", "metalgrate", "metalbox", "chainlink", "barrel",
             "solidmetal", "canister", "vent"},
    rock = {"rock", "stone", "concrete", "boulder", "brick", "tile",
            "ceramic", "cinderblock", "plaster", "drywall"},
    glass = {"glass", "plastic", "rubber", "cardboard", "paper", "carpet",
             "upholstery", "plexiglass"}
}

local MELEE_MATERIAL_SOUNDS = {
    dirt = {
        "dbd/shared/projdirt1.mp3",
        "dbd/shared/projdirt2.mp3",
        "dbd/shared/projdirt3.mp3",
        "dbd/impact/imp_sur_dirt_bounce_01.ogg",
        "dbd/impact/imp_sur_dirt_bounce_02.ogg",
        "dbd/impact/imp_sur_dirt_bounce_03.ogg",
        "dbd/impact/imp_sur_dirt_bounce_04.ogg",
        "dbd/impact/imp_sur_dirt_bounce_05.ogg",
        "dbd/impact/imp_sur_dirt_bounce_06.ogg",
        "dbd/impact/imp_sur_dirt_bounce_07.ogg",
        "dbd/impact/imp_sur_mud_bounce_01.ogg",
        "dbd/impact/imp_sur_mud_bounce_02.ogg",
        "dbd/impact/imp_sur_mud_bounce_03.ogg",
        "dbd/impact/imp_sur_mud_bounce_04.ogg",
        "dbd/impact/imp_sur_mud_bounce_05.ogg",
        "dbd/impact/imp_sur_mud_bounce_07.ogg",
        "dbd/impact/imp_sur_sand_01.ogg",
        "dbd/impact/imp_sur_sand_02.ogg",
        "dbd/impact/imp_sur_sand_03.ogg",
        "dbd/impact/imp_sur_sand_04.ogg",
        "dbd/impact/imp_sur_sand_05.ogg",
        "dbd/impact/imp_sur_sand_06.ogg",
        "dbd/impact/imp_sur_sand_07.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_snow_01.ogg",
        "dbd/impact/sfx_weapon_impact_snow_02.ogg",
        "dbd/impact/sfx_weapon_impact_snow_03.ogg"
    },
    rock = {
        "dbd/shared/projrock1.mp3",
        "dbd/shared/projrock2.mp3",
        "dbd/shared/projrock3.mp3",
        "dbd/impact/imp_sur_brick_bounce_01.ogg",
        "dbd/impact/imp_sur_brick_bounce_02.ogg",
        "dbd/impact/imp_sur_brick_bounce_03.ogg",
        "dbd/impact/imp_sur_brick_bounce_04.ogg",
        "dbd/impact/imp_sur_brick_bounce_05.ogg",
        "dbd/impact/imp_sur_concrete_bounce_01.ogg",
        "dbd/impact/imp_sur_concrete_bounce_02.ogg",
        "dbd/impact/imp_sur_concrete_bounce_03.ogg",
        "dbd/impact/imp_sur_concrete_bounce_04.ogg",
        "dbd/impact/imp_sur_rock_bounce_01.ogg",
        "dbd/impact/imp_sur_rock_bounce_02.ogg",
        "dbd/impact/imp_sur_rock_bounce_03.ogg",
        "dbd/impact/imp_sur_rock_bounce_04.ogg",
        "dbd/impact/imp_sur_rock_bounce_05.ogg",
        "dbd/impact/imp_sur_rock_bounce_08.ogg",
        "dbd/impact/imp_sur_rock_bounce_09.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_01.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_02.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_03.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_04.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_05.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_01.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_02.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_03.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_05.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_06.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_07.ogg"
    },
    metal = {
        "dbd/shared/projmetal1.mp3",
        "dbd/shared/projmetal2.mp3",
        "dbd/shared/projmetal3.mp3",
        "dbd/impact/imp_sur_chainlinkfence_bounce_01.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_02.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_03.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_04.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_05.ogg",
        "dbd/impact/sfx_impact_barrel_metal_07.ogg",
        "dbd/impact/sfx_impact_barrel_metal_08.ogg",
        "dbd/impact/sfx_impact_barrel_metal_09.ogg",
        "dbd/impact/sfx_impact_barrel_metal_10.ogg",
        "dbd/impact/sfx_impact_barrel_metal_11.ogg",
        "dbd/impact/sfx_impact_barrel_metal_12.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_04.ogg"
    },
    wood = {
        "dbd/shared/projwood1.mp3",
        "dbd/shared/projwood2.mp3",
        "dbd/shared/projwood3.mp3",
        "dbd/impact/imp_sur_tree_bounce_01.ogg",
        "dbd/impact/imp_sur_tree_bounce_02.ogg",
        "dbd/impact/imp_sur_tree_bounce_03.ogg",
        "dbd/impact/imp_sur_tree_bounce_04.ogg",
        "dbd/impact/imp_sur_tree_bounce_05.ogg",
        "dbd/impact/imp_sur_tree_bounce_06.ogg",
        "dbd/impact/imp_sur_tree_bounce_07.ogg",
        "dbd/impact/imp_sur_tree_bounce_09.ogg",
        "dbd/impact/imp_sur_tree_bounce_10.ogg",
        "dbd/impact/imp_sur_wood_bounce_01.ogg",
        "dbd/impact/imp_sur_wood_bounce_02.ogg",
        "dbd/impact/imp_sur_wood_bounce_03.ogg",
        "dbd/impact/imp_sur_wood_bounce_04.ogg",
        "dbd/impact/imp_sur_wood_bounce_05.ogg",
        "dbd/impact/imp_sur_wood_bounce_06.ogg",
        "dbd/impact/imp_sur_wood_bounce_07.ogg",
        "dbd/impact/imp_sur_wood_bounce_09.ogg"
    },
    glass = {
        "dbd/shared/projglass1.mp3",
        "dbd/shared/projglass2.mp3",
        "dbd/shared/projglass3.mp3",
        "dbd/impact/imp_sur_glass_bounce_01.ogg",
        "dbd/impact/imp_sur_glass_bounce_04.ogg",
        "dbd/impact/imp_sur_glass_bounce_05.ogg",
        "dbd/impact/imp_sur_glass_bounce_06.ogg",
        "dbd/impact/sfx_impact_plexiglass_01.ogg",
        "dbd/impact/sfx_impact_plexiglass_02.ogg",
        "dbd/impact/sfx_impact_plexiglass_03.ogg",
        "dbd/impact/sfx_impact_plexiglass_04.ogg",
        "dbd/impact/sfx_impact_plexiglass_05.ogg",
        "dbd/impact/sfx_impact_plexiglass_06.ogg",
        "dbd/impact/sfx_impact_ceramic_01.ogg",
        "dbd/impact/sfx_impact_ceramic_02.ogg",
        "dbd/impact/sfx_impact_ceramic_03.ogg",
        "dbd/impact/sfx_impact_ceramic_04.ogg",
        "dbd/impact/sfx_impact_ceramic_05.ogg",
        "dbd/impact/sfx_impact_ceramic_06.ogg",
        "dbd/impact/sfx_impact_cardboard_07.ogg",
        "dbd/impact/sfx_impact_cardboard_08.ogg",
        "dbd/impact/sfx_impact_cardboard_09.ogg"
    }
}

local MELEE_SURFACE_ID_FALLBACK = {
    [12] = "dirt",
    [19] = "wood",
    [3]  = "metal",
    [28] = "glass",
    [30] = "rock",
    [35] = "rock",
    [47] = "rock"
}

local function MeleeSurfacePropToMaterial(surfaceProp)
    surfaceProp = surfaceProp or 0
    if surfaceProp == 0 then return "rock" end

    if util.GetSurfacePropName then
        local name = util.GetSurfacePropName(surfaceProp)
        if name then
            name = string.lower(name)
            for mat, patterns in pairs(MELEE_SURFACE_MATERIALS) do
                for _, pat in ipairs(patterns) do
                    if string.find(name, pat, 1, true) then
                        return mat
                    end
                end
            end
        end
    end

    return MELEE_SURFACE_ID_FALLBACK[surfaceProp] or "rock"
end

function ENT:PlayMeleeMaterialSound(material)
    material = material or "rock"
    local sounds = MELEE_MATERIAL_SOUNDS[material]

    if sounds and #sounds > 0 then
        self:EmitSound(sounds[math.random(1, #sounds)], 80, math.random(95, 105))
    end
end
------------------------------------------------
function ENT:DoPropDamage()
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

	dmgprop:SetDamage(self.MeleeDamage)
	dmgprop:SetAttacker(self)
	dmgprop:SetDamageType(DMG_SLASH)
	dmgprop:SetInflictor(self)
	v:TakeDamageInfo(dmgprop)
	
	end
	end
end
------------------------------------------------
function ENT:DoMeleeEnvironmentHit()
    if not self.IsMeleeAttacking then return false end
    if CurTime() <= self.MeleeDamageCD then return false end
    if self.IsWiping then return false end

    local startPos = self:GetPos() + self:GetUp() * 25
    local endPos = startPos + self:GetAimVector() * (self.MeleeAttackRange * 1.5)

    local trace = util.TraceHull({
        start = startPos,
        endpos = endPos,
        filter = self,
        mins = Vector(-8, -8, -8),
        maxs = Vector(8, 8, 8),
        mask = MASK_SOLID
    })

    if not trace.Hit then return false end

    local ent = trace.Entity
    local isWorld = not IsValid(ent)
    local class = IsValid(ent) and ent:GetClass() or ""
    local model = IsValid(ent) and ent:GetModel() or ""

    local propClasses = {
        prop_physics = true,
        prop_physics_multiplayer = true,
        prop_dynamic = true,
        func_breakable = true,
        func_breakable_surf = true,
        func_glass = true
    }

    local isProp = propClasses[class] or false
    local isLocker = class == "prop_vehicle_prisoner_pod"
        and model == "models/dbd/dbdnb_entities/dbd_locker.mdl"

    if not (isWorld or isProp or isLocker) then return false end

    local material = "rock"
    if isLocker then
        material = "wood"
    else
        material = MeleeSurfacePropToMaterial(trace.SurfaceProps)
    end

    self:PlayMeleeMaterialSound(material)

    if isProp and IsValid(ent) and ent:Health() > 0 then
        local dmg = DamageInfo()
        dmg:SetDamage(self.MeleeDamage)
        dmg:SetAttacker(self)
        dmg:SetDamageType(DMG_SLASH)
        dmg:SetInflictor(self)
        ent:TakeDamageInfo(dmg)
    end

    -- End the attack cleanly without playing the hit/miss wipe animation.
    -- The existing swing gesture is left to finish.
    self.IsMeleeAttacking = false
    self.RunSpeed = self.CurrentRunSpeed or self.DefaultRunSpeed
    self.WalkSpeed = self.CurrentWalkSpeed or self.DefaultWalkSpeed
    self.MeleeCD = CurTime() + 1.0
    self.MeleeDamageCD = CurTime() + 1.0
    self.EndMeleeCD = CurTime()

    return true
end
------------------------------------------------
function ENT:NoWipeLimit(v)
	if self.WipeLimit and  v:Health() > self.MeleeDamage then return true
	else return false
	end
end

----------------------------------------
------------- Blood Lust   -------------
----------------------------------------

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BloodLust()
	if  self.BloodLustLevel >= self.MaxBloodlustCharges and !self:IsPossessed() then return elseif 

	self:HasEnemy() and CurTime() > self.BloodLustCD then
	self.BloodLustCD = CurTime() + self.BloodlustTime
	self.RunSpeed = self.RunSpeed + self.BloodlustSpeedAdd
	self.WalkSpeed = self.WalkSpeed + self.BloodlustSpeedAdd
	self.BloodLustLevel = math.min(self.MaxBloodlustCharges, self.BloodLustLevel + 1)
	
	end
end
------------------------------------------------
function ENT:ResetBloodLust()
	self.BloodLustCD = CurTime() + self.BloodlustTime + 3
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self.BloodLustLevel = 0
end


----------------------------------------
-------------  Door Setup  -------------
----------------------------------------

------------------------------------------------
function ENT:IsDoorLocked( entity )

	return ( entity:GetInternalVariable( "m_bLocked" ) )

end
------------------------------------------------
function ENT:DoorIsOpen( door )
	
	local doorClass = door:GetClass()

	if ( doorClass == "func_door" or doorClass == "func_door_rotating" ) then

		return door:GetInternalVariable( "m_toggle_state" ) == 0

	elseif ( doorClass == "prop_door_rotating" ) then

		return door:GetInternalVariable( "m_eDoorState" ) ~= 0

	else

		return false

	end 

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SearchForLockedDoor()
	local doortbl = {prop_door_rotating = true,prop_door = true,func_door = true, func_door_rotating = true}
	if CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,30))
	
	do 
	if CurTime() > self.DoorCheckCD and  doortbl[v:GetClass()] and self:IsDoorLocked(v) == true and !self:DoorIsOpen(v) and self:CanUseLockedDoor() then
	self.CanJump = false
	for k,v in pairs(ents.FindInSphere(self:GetPos(),111)) do
	if doortbl[v:GetClass()] || doortbl[v:GetClass()] then
	
	if !self.CanKickDoors then return end
    self:KickOpenDoor(v)
	end end

	else

	self.CanJump = true

	end

	end
	end
end
------------------------------------------------   
function ENT:OpenDoors() 
    local doortbl = {
        prop_door_rotating = true,
        prop_door = true
    }
    local doortbl2 = {
        func_door = true,
        func_door_rotating = true 
    }
    
    if !self:UsingPower() and CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then
        for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*6,65)) do
    
            ---- func doors ----
            if doortbl2[v:GetClass()] then
                self.DoorCheckCD = CurTime() + 0.1
                
                v:SetCollisionGroup(1)
                timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
                
                if self:IsDoorLocked(v) then
                    if !self.CanKickDoors then return end
    				self:KickOpenDoor(v)
                elseif !self:DoorIsOpen(v) then
                    v:Fire("Use")
                end
            end
    
            ---- prop doors ----
            if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v) then
                for k,v in pairs(ents.FindInSphere(v:GetPos(),65)) do 
                    if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v) then
                        v:SetCollisionGroup(1)
                        timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
                            
                        self.DoorCheckCD = CurTime() + 1
                        v:Fire("Use",self,0,self,self)
                    end 
                end 
            end
        end
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CanUseLockedDoor()
	if !self:IsPossessed() then
	return true
	end

	if self:IsPossessed() then
	if self:GetPossessor():KeyDown(IN_JUMP) then
	return true
	end end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:KickOpenDoor(v)  
	self:Custom_KickOpenDoor(v)
	local drprp = ents.Create("prop_physics")
	local cb = v:GetCollisionBounds()*0.5
	local skin = v:GetSkin()
	self.MeleeCD = CurTime() + 3
	v:Fire("Use") 
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then
	self.IsKicking = false 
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
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
	end end)
end 
----------------------------------------
------------- Locker Setup -------------
----------------------------------------

------------------------------------------------    
function ENT:FindLocker()
	if !self:HasEnemy() and self.UseLockers == true then
		if table.Count(ents.FindByClass("prop_vehicle_prisoner_pod")) != 0 then
		for k,v in RandomPairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
			if CurTime() > self.FindCD and v:GetPos():Distance(self:GetPos()) < 800 and v:GetNWBool('DBDLocker_Targeted',false) != true and v:GetNWBool('DBDLocker_RecentlySearched',false) != true then
			local randomcd = math.random(10,15)
			self.FindCD = CurTime() + 1
			self.LockerCD = CurTime() + randomcd + 2
			self.Locker = v
			
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())
			self.CancelLockerSearchCD = CurTime() + randomcd
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			end
		end
		else
		self.LockerCD = CurTime() + 6
	end
	end
end
------------------------------------------------
function ENT:LockerSearchExpired()
	if self:HasEnemy() || CurTime() > self.CancelLockerSearchCD || !IsValid(self.Locker) then
	return true
	else
	return false
	end
end
------------------------------------------------    
function ENT:CancelLockerSearchChecks()
	if self:LockerSearchExpired() and self.SearchingLocker == true  then
	self:CancelLockerSearch()
	self.Locker = nil
	end
end
------------------------------------------------ 
function ENT:CancelLockerSearch()
	self.LockerCD = CurTime() + math.random(4,6)
	self.SearchingLocker = false
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
end
------------------------------------------------------------------------------------------------
function ENT:OpenTargetedLocker()
	if self.IsKicking == false and self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.OpenCD then
		
		if self.Locker:GetPos():Distance(self:GetPos()) < 60 and self.Locker:Visible(self) then
			self:CancelLockerSearch()
			self:OpenLocker(self.Locker)
			self.Locker = nil
		end
	
	end
end
function ENT:IsViableLockerVictim(lock)
	
	if IsValid(lock:GetDriver()) and GetConVarNumber("ai_ignoreplayers") == 0 then
	return true
	else
	return false
	end

end
function ENT:MoveToLockerUsePosition(lock)
	if self:IsPossessed() then return end
	local pos = lock:GetPos() - lock:GetForward() * 65

	self:SetPos(pos)
end
------------------------------------------------------------------------------------------------
function ENT:OpenLocker(lock)
		if lock:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		self:SetNWBool("DBD_LockerSearching", true)
		if self:IsPossessed() then
			local ply = self:GetPossessor()
			if IsValid(ply) then self.DBD_LockerFreezeAng = ply:EyeAngles() end
		end
		if self:GetClass() == "npc_drg_dbdhuntress" then
			if self.HatchetCount < self.MaxHatchetCount then
				self:OpenHuntressLocker(lock)
				return
			end
			self:SpawnHuntressLockerHatchets(lock)
		end

		self:Custom_LockerOpen()
		self.IsKicking = true
		self.MeleeCD = CurTime() + 3
		self.StunCD = CurTime() + 3
		self.OpenCD = CurTime() + 3
		
		self:MoveToLockerUsePosition(lock)

		self:Custom_PlaySequence("search")

		if self:IsViableLockerVictim(lock) then 
		lock:SearchFound(self)		
		else
		lock:SearchEmpty(self)
		end

		-- Release the camera freeze as soon as the search animation finishes
		-- so the possessor's view unlocks in sync with the visual interaction.
		local searchDur = self:SequenceDuration(self:LookupSequence("search"))
		if not searchDur or searchDur <= 0 then searchDur = 1.5 end
		timer.Simple(searchDur, function() if IsValid(self) then
			self.DBD_LockerFreezeAng = nil
		end end)

		timer.Simple(3,function() if IsValid(self) then
		self.IsKicking = false
		self:SetNWBool("DBD_LockerSearching", false)
		self.DBD_LockerFreezeAng = nil
		if self:GetClass() == "npc_drg_dbdhuntress" then
			self:ClearHuntressLockerHatchets(lock)
		end
		end end)

		end
end

function ENT:ClearHuntressLockerHatchets(lock)
	if not istable(lock.DBD_HuntressHatchets) then return end

	for _, hatchet in ipairs(lock.DBD_HuntressHatchets) do
		if IsValid(hatchet) then hatchet:Remove() end
	end
	lock.DBD_HuntressHatchets = nil
end

function ENT:SpawnHuntressLockerHatchets(lock)
	self:ClearHuntressLockerHatchets(lock)
	lock.DBD_HuntressHatchets = {}

	for i = 1, 3 do
		local hatchet = ents.Create("prop_dynamic")
		if not IsValid(hatchet) then continue end

		hatchet:SetModel("models/dbd/wepmodels/huntress_hatchet1.mdl")
		hatchet:SetParent(lock)
		hatchet:SetLocalPos(Vector(-10, -14 + (i - 1) * 14, 52))
		hatchet:SetLocalAngles(Angle(0, 0, 0))
		hatchet:SetSolid(SOLID_NONE)
		hatchet:SetNWBool("DBD_HuntressLockerHatchet", true)
		hatchet:Spawn()
		hatchet:Activate()
		lock:DeleteOnRemove(hatchet)
		table.insert(lock.DBD_HuntressHatchets, hatchet)
	end
end

function ENT:SetLockerSequence(lock, name, playback, cycle)
	local seq = lock:LookupSequence(name)
	if not seq or seq < 0 then return 0 end

	local _, duration = lock:LookupSequence(name)
	lock:ResetSequenceInfo()
	lock:SetSequence(seq)
	lock:SetCycle(cycle or 0)
	lock:SetPlaybackRate(playback or 1)
	return duration or 0
end

function ENT:OpenHuntressLocker(lock)
	if self.SearchingHuntressLocker then return end

	self.SearchingHuntressLocker = true
	self.IsKicking = true
	self.MeleeCD = CurTime() + 5
	self.StunCD = CurTime() + 5
	self.OpenCD = CurTime() + 5
	self.LockerCD = CurTime() + 5
	self.CancelLockerSearchCD = CurTime() - 1
	self:ClearPatrols()
	self:MoveToLockerUsePosition(lock)
	self:SpawnHuntressLockerHatchets(lock)

	-- Mirror the normal locker-search camera lock.
	-- The generic OpenLocker path calls Custom_LockerOpen() and freezes the
	-- possessor's camera/movement; this specialized hatchet-refill path
	-- skipped both, leaving the camera free while the FPV body animated.
	self:SetNWBool("DBD_LockerSearching", true)
	if self:IsPossessed() then
		local ply = self:GetPossessor()
		if IsValid(ply) then self.DBD_LockerFreezeAng = ply:EyeAngles() end
	end
	self:DBDFPV_ForcePlayerLook(5, true, true)

	self:Custom_PlaySequence("search")

	lock:EmitSound("dbd/lockerent/openfast.mp3", 90, 100)
	lock:EmitSound("dbd/lockerent/open" .. math.random(1, 2) .. ".mp3", 90, 100)
	local enterDuration = self:SetLockerSequence(lock, "closet_k28_locker_enter", 1)
	local pausedCycle = 0
	if enterDuration > 0 then pausedCycle = math.Clamp(1 / enterDuration, 0, 0.95) end

	timer.Simple(1,function() if IsValid(self) and IsValid(lock) then
		lock:SetPlaybackRate(0)
		lock:SetCycle(pausedCycle)
		self:SetLockerSequence(lock, "idle_open", 1)
		self.HatchetCount = self.MaxHatchetCount or self.HatchetCount
		lock:EmitSound("dbd/huntress/cancel.mp3", 80, math.random(85, 115))
		if istable(lock.DBD_HuntressHatchets) then
			local hatchet = table.remove(lock.DBD_HuntressHatchets, 3)
			if IsValid(hatchet) then hatchet:Remove() end
		end
	end end)

	timer.Simple(2.5,function() if IsValid(self) and IsValid(lock) then
		self:SetLockerSequence(lock, "closet_k28_locker_enter", 1, pausedCycle)
	end end)

	timer.Simple(3.5,function() if IsValid(self) and IsValid(lock) then
		lock:EmitSound("dbd/lockerent/squeak" .. math.random(1, 2) .. ".mp3", 90, 100)
		lock:EmitSound("dbd/lockerent/closefast.mp3", 90, 100)
	end end)

	timer.Simple(3.5,function() if IsValid(self) then
		self.IsKicking = false
		self.SearchingHuntressLocker = false
		self:SetNWBool("DBD_LockerSearching", false)
		self.DBD_LockerFreezeAng = nil
	end end)

	timer.Simple(5,function() if IsValid(self) and IsValid(lock) then
		self:ClearHuntressLockerHatchets(lock)
		local seq = lock:LookupSequence("idle")
		if not seq or seq < 0 then seq = 0 end
		lock:ResetSequenceInfo()
		lock:SetSequence(seq)
		lock:SetPlaybackRate(1)
	end end)
end

------------------------------------------------
 function ENT:HuntPlayerLockerVisible(ent,veh)
	if veh:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		local cancelcd = math.random(7,10)
			self.CancelLockerSearchCD = CurTime() + cancelcd
			self.GiveUpPlayerLockerCD = CurTime() + cancelcd
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			
			self.OpenCD = CurTime() + 2
			self.FindCD = CurTime() + 1
			self.LockerCD = CurTime() + 6
			
			self.Locker = veh
			self.SearchingLocker = true
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())

			
			local attach = veh:GetAttachment(6)
			self:RemovePatrol(self:GetPatrol())
			self:CallInCoroutine(function() self:GoTo(attach.Pos,1,function() if CurTime() > self.CancelLockerSearchCD  then return false end end) end)
			debugoverlay.Sphere(attach.Pos, 25, 8, Color( 125, 255, 255 ),true )
	end
end
 ------------------------------------------------
 function ENT:HuntPlayerLockerGuess(ent,veh)
	if veh:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		if table.Count(ents.FindByClass("prop_vehicle_prisoner_pod")) != 0 then
		for k,v in RandomPairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
			if v:GetPos():Distance(ent:GetPos()) < 600 and v:GetNWBool('DBDLocker_Targeted',false) != true then
			self.FindCD = CurTime() + 1
			self.Locker = v
			
			self.OpenCD = CurTime() + 2
			self.Locker:SetNWBool('DBDLocker_Targeted',true)
			self:RemovePatrol(self:GetPatrol())
			self.CancelLockerSearchCD = CurTime() + 10
			local plycd = math.Round(self.RandomPlayerCD-CurTime(),0)
			self.RandomPlayerCD = CurTime() + plycd + 6
			end
		end
	
		else
		self.LockerCD = CurTime() + 6
	end
	end
end

------------------------------------------------
end
-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)
