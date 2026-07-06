if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.Spawnable = false
ENT.PrintName = "The Guard"
ENT.Models = {"models/dbd/guards/jailer_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
ENT.CollisionBounds = Vector(6, 6, 25)
ENT.BehaviourType = AI_BEHAV_BASE
ENT.SpotDur = 1000

ENT.DefaultRelationship = D_HT
ENT.Factions = {"FACTION_DBDKNIGHT"}
ENT.Frightening = true

-- Stats --
ENT.SpawnHealth = 1500
ENT.HealthRegen = 1
ENT.MinPhysDamage = 10
ENT.MinFallDamage = 10
ENT.Acceleration = 2500
ENT.Deceleration = 2500
ENT.WalkSpeed = 250
ENT.RunSpeed = 325
ENT.MaxYawRate = 500
ENT.DefaultRelationship = D_HT
ENT.EyeBone = "joint_Char"
ENT.SightFOV = 1
ENT.SightRange = 1
ENT.HearingCoefficient = 0
ENT.ClimbLadders = true
ENT.LaddersUpDistance = 250
ENT.ClimbLaddersUpMaxHeight = math.huge
ENT.ClimbLaddersUpMinHeight = 0
-- Power --

ENT.Activated = false
ENT.Chasing = false
ENT.Pursuing = false


ENT.TargetPos = Vector(0,0,0)
ENT.Target = nil
ENT.PatrolMode = 1
ENT.GhostSpeed = 450
ENT.GhostDur = 0
ENT.GhostTime = 1.5
ENT.LocateCD = 0
ENT.PatrolCD = 0
ENT.FaceCD = 0
ENT.EffectCD = 0
ENT.BRemoveCD = 0

ENT.Ghosted = false
ENT.Expirable = false
ENT.ExpireTime = 0
ENT.SearchScale = 15
ENT.ChaseSpeed = 425
ENT.ChaseTime = 16
ENT.ChaseDur = 0
ENT.PatrolTime = 10
ENT.BannerTime = 10
ENT.WepModel = "models/dbd/wepmodels/guards/assassin_wep1.mdl"

-- Locker --
ENT.LockerEnt = nil
ENT.Door = nil
ENT.UseLockers = true
ENT.SearchingLocker = false
ENT.Destroying = false
ENT.GiveUpPlayerLockerCD = 0
ENT.CancelLockerSearchCD = 0
ENT.OpenCD = 0
ENT.LockerCD = 0
ENT.FindCD = 0
-- Damage --

ENT.MDamage = 50
ENT.MCD = 0

ENT.Circle = nil

ENT.PLoop = nil

ENT.AscendingPatrol = true
ENT.SPatrolP = Vector(0,0,0)
ENT.EPatrolP = Vector(0,0,0)
 
ENT.CurPatrolPoint = 1
ENT.PatrolPositions = {}


ENT.PatrolSCD = 0
ENT.PatrolSTbl = {}
ENT.PatrolSound = nil

ENT.ChaseSCD = 0
ENT.ChaseSTbl = {}
ENT.ChaseSound = nil

ENT.AlertSCD = 0
ENT.AlertSTbl = {}
ENT.AlertSound = nil

ENT.AlertSound2 = nil
ENT.AlertStinger = nil
ENT.AlertStinger2 = nil

ENT.StepVolume = 1
ENT.StepSound = nil
ENT.DSCD = 0

ENT.CarniDespawnS = 0

if SERVER then

	sound.Add({
		name = "DBD_GuardSpawn",
		sound = "dbd/knight/objects/guard_spawn.mp3",
		channel = CHAN_VOICE,
		level = 70
	})

	local EnablePatrol = 1
------------------------------------------------  
function ENT:CustomInitialize()
	self:EnableGodMode()
	self.MCD = CurTime() + 1.5
	self.LocateCD = CurTime() + 1.5
	self.PatrolCD = CurTime() + 1.6
	self.PatrolSCD = CurTime() + math.random(2,2.5)
	
	if !self.Destroying then
	self:Custom_PlaySequence("Spawn")
	end
	
	self:SetSolidMask(MASK_NPCWORLDSTATIC)
	self:SetCollisionGroup(1)
	
	self:SetNWBool('DBD_IsNextbot',true)
	
	self.Circle = ents.Create("prop_physics")
	
	self.Circle:SetModel("models/dbd/guards/guard_sightline.mdl")
	self.Circle:SetParent(self)
	self.Circle:AddEffects(EF_BONEMERGE)
	self.Circle:SetPos(self:GetPos())
	self.Circle:SetPoseParameter("height",55)
	self.Circle:DrawShadow(false)
	
	timer.Simple(0.05,function() if IsValid(self) then 
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel(self.WepModel)
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())	
	
	self.ExpireTime = CurTime() + self.PatrolTime
	
	end end)
	timer.Simple(0.01,function() if IsValid(self) then
	self:EmitSound("DBD_GuardSpawn")
	
	self:DBD_StartPatrolLoopSounds()
	end end)
	
	timer.Simple(0.5,function() if IsValid(self) and IsValid(self.Circle) then self.Expirable = true self.ReversedPPositions = table.Reverse(self.PatrolPositions) self.Circle:SetModelScale(self.SearchScale,2)  end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetWeaponModel()
end
------------------------------------------------    
function ENT:OnIdle()
	if CurTime() > self.PatrolCD then
	
	if self.SummonType == "Wander" then
	self:AddPatrolPos(self:RandomPos(1000))
	else
	
	
	local ptbl = self.PatrolPositions
	local rtbl = self.ReversedPPositions
	local count = table.Count(ptbl)
	if count >= 1 and self.PatrolMode == 1 then
	
		if self.AscendingPatrol then
		
		self:AddPatrolPos(ptbl[math.min(count,self.CurPatrolPoint)])
		self.CurPatrolPoint = self.CurPatrolPoint + 1
		
		else
		
		self:AddPatrolPos(rtbl[math.min(count,self.CurPatrolPoint)])
		self.CurPatrolPoint = self.CurPatrolPoint + 1
		
		end
		
		if self.CurPatrolPoint > count then
		
			self.CurPatrolPoint = 1
			
			if self.AscendingPatrol then
			self.AscendingPatrol = false
			else
			self.AscendingPatrol = true
			end
		
		end
	
	
	end
	
	end
	
	end
end
------------------------------------------------    
function ENT:OnReachedPatrol()

end  
------------------------------------------------    
function ENT:OnChaseEnemy(enemy)
end
------------------------------------------------    
function ENT:OnSpawn()
end
------------------------------------------------   
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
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
function ENT:GetGuardType()
	local mdl = self:GetModel()
	
	if mdl == "models/dbd/guards/assassin_ref.mdl" then return "Assassin" end
	if mdl == "models/dbd/guards/carnifex_ref.mdl" then return "Carnifex" end
	if mdl == "models/dbd/guards/jailer_ref.mdl" then return "Jailer" end
end
------------------------------------------------   
function ENT:CustomThink()
	self:DBDEffects()
	self:DoGhostMovements()
	self:FootstepSurfaceCode()
	self:DBD_PatrolNoise()
	self:DBD_ChaseSound()
	self:EnemyLockerChecks()
	self:OpenTargetedLocker()
	self:SetOwnerStats()
	
	if !self:IsAIDisabled() then
	self:ActivateChaseMode()
	self:DoDamage()
	
	self:DoRemoveChecks()
	
	if CurTime () > self.LocateCD and !self.Activated then for k,v in pairs(ents.FindInSphere(self:GetPos(),43*self.Circle:GetModelScale())) do
	
		if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
			if self:Disposition(v) == D_HT and CurTime () > self.LocateCD and !self.Ghosted and !self.Destroying then
			self:ActivateGhostForm(v)
			end
		end
	end
	end
	
	if self.Activated and !self.Chasing then
	self:ForceMove(self.TargetPos)
	end	
	
	end
	

end

------------------------------------------------
function ENT:IsOmniscient()
	return false
end

------------------------------------------------   
function ENT:SetOwnerStats()
	local Owner = self:GetOwner()
	
	if IsValid(Owner) then
	local expiretime = math.Round(self.ExpireTime-CurTime(),0)
	local chasetime = math.Round(self.ChaseDur-CurTime(),0)
	
	Owner:SetNWBool('DBDKnight_GuardGhost',self.Ghosted)
	
	
	
	
	if self.Chasing then
	Owner:SetNWInt('DBDKnight_GPatrolTime',chasetime)
	else
	Owner:SetNWInt('DBDKnight_GPatrolTime',expiretime)
	end
	
	end

end
------------------------------------------------
function ENT:DestroyDoor(door,pos)
	if IsValid(door) then
	self.Destroying = true
	self.Door = door
	door:Fire("Close")
	door:Fire("Lock")
	self:Custom_PlaySequence("Destroy")
	
	timer.Simple(0.5,function() if IsValid(self) and IsValid(door) then self:FaceInstant(door) end end)
	
	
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
--------------------------------------------------------------------
function ENT:OnAnimEvent(event, data, cycle)
    if event == "DBD.Step" then
		self:Custom_StopSound(self.StepSound)
		local filter = RecipientFilter()
		filter:AddAllPlayers()
		self.StepSound = CreateSound(self,table.Random(self.SoundTbl_FootStep),filter)
		self.StepSound:SetSoundLevel(75)
		
		self.StepSound:PlayEx(self.StepVolume,math.random(95,105))
    end
	
	if event == "DBD.Spin" then
	self:EmitSound("dbd/knight/assassin/wpn_spin0"..math.random(1,3)..".mp3",80,100)
	end
	
	if event == "DBD.Destroy" then
	
		if self:GetGuardType() == "Assassin" then
		self:EmitSound("dbd/knight/assassin/wpn_impact0"..math.random(1,5)..".mp3",75,math.random(80,110))
		end
	
		if self:GetGuardType() == "Jailer" then
		self:EmitSound("dbd/knight/jailer/wpn_impact0"..math.random(1,5)..".mp3",75,math.random(80,110))
		end
		
	end
	
	if event == "DBD.Scrape" then
	self:EmitSound("dbd/knight/assassin/scrape_0"..math.random(1,2)..".mp3",75,math.random(80,110))
	end
	
	if event == "DBD.TriggerDoor" then 
				local dr = self.Door
				local drprp = ents.Create("prop_physics")
				local cb = dr:GetCollisionBounds()*0.5
				drprp:SetModel(dr:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(dr:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(dr:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()	
				ParticleEffectAttach("dbdknight_sizzle",1,self,0)
				
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				self:EmitSound( "dbd/knight/objects/guard_despawn.mp3", 80, 100, 1 )
				dr:Remove()	
				timer.Simple(0.75,function() if IsValid(self) then self:Remove() end end)
				timer.Simple(3,function() if IsValid(drprp) then drprp:Remove() end end)
	
	end
	
	if event == "DBD.Swing" then
	self:EmitSound("dbd/knight/jailer/wpn_swing_"..math.random(1,5)..".mp3",80,100)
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
end
------------------------------------------------
function ENT:CreatePatrolSTbl()
	local guard = self:GetGuardType()
	self.PatrolSTbl = {}
	
	if guard == "Assassin" then
	for count = 1, 10, 1 do
	table.insert(self.PatrolSTbl, "dbd/knight/assassin/patrol_"..count..".mp3")
	end
	table.Shuffle(self.PatrolSTbl)
	end
	
	if guard == "Carnifex" then
	for count = 1, 10, 1 do
	table.insert(self.PatrolSTbl, "dbd/knight/carnifex/patrol_"..count..".mp3")
	end
	table.Shuffle(self.PatrolSTbl)
	end
	
	if guard == "Jailer" then
	for count = 1, 21, 1 do
	table.insert(self.PatrolSTbl, "dbd/knight/jailer/patrol_"..count..".mp3")
	end
	table.Shuffle(self.PatrolSTbl)
	end
	
end
------------------------------------------------   
function ENT:DBD_PatrolNoise()

	local guard = self:GetGuardType()
	
	if CurTime() > self.PatrolSCD and !self.Chasing then
	
	------------ handle table ------------------
		local count = table.Count(self.PatrolSTbl)
		if count == 0 then
		self:CreatePatrolSTbl()
		end
	
		local picked = table.maxn(self.PatrolSTbl)
		local sound = self.PatrolSTbl[picked]
		table.remove( self.PatrolSTbl )
	
		------------- play sound --------------------
		self.PatrolSCD = CurTime() + 1.5
		self.PatrolSound = CreateSound( self, sound )
		self.PatrolSound:SetSoundLevel(65) 
		self.PatrolSound:PlayEx(0.55,100)
	
	end
	
end
------------------------------------------------
function ENT:CreateChaseSTbl()
	local guard = self:GetGuardType()
	self.ChaseSTbl = {}
	
	if guard == "Assassin" then
	for count = 1, 9, 1 do
	table.insert(self.ChaseSTbl, "dbd/knight/assassin/chase_"..count..".mp3")
	end
	
	table.Shuffle(self.ChaseSTbl)
	end
	
	if guard == "Carnifex" then
	
	for count = 1, 12, 1 do
	table.insert(self.ChaseSTbl, "dbd/knight/carnifex/chase_"..count..".mp3")
	end
	
	table.Shuffle(self.ChaseSTbl)
	end
	
	if guard == "Jailer" then
	
	for count = 1, 12, 1 do
	table.insert(self.ChaseSTbl, "dbd/knight/jailer/chase_"..count..".mp3")
	end
	
	table.Shuffle(self.ChaseSTbl)
	end
	
end
------------------------------------------------   
function ENT:DBD_ChaseSound()

	local guard = self:GetGuardType()
	
	if CurTime() > self.ChaseSCD and self.Chasing then
	
	------------ handle table ------------------
		local count = table.Count(self.ChaseSTbl)
		if count == 0 then
		self:CreateChaseSTbl()
		end
	
		local picked = table.maxn(self.ChaseSTbl)
		local sound = self.ChaseSTbl[picked]
		table.remove( self.ChaseSTbl )
	
		------------- play sound --------------------
		self.ChaseSCD = CurTime() + 1.9
		
		if guard == "Carnifex" || guard == "Jailer" then
		self.ChaseSCD = CurTime() + 1.25 
		end
		
		
		self.ChaseSound = CreateSound( self, sound )
		self.ChaseSound:PlayEx(0.8,100)
		self.ChaseSound:SetSoundLevel(85) 
		
	end
	
end
------------------------------------------------
function ENT:DBD_AlertSound(v)
	local guard = self:GetGuardType()
	local Owner = self:GetOwner()
	if CurTime() > self.AlertSCD   then
	local sound = Sound("dbd/knight/assassin/activate_"..math.random(1,11)..".mp3")
	
	
		if guard == "Assassin" then
		sound = Sound("dbd/knight/assassin/activate_"..math.random(1,11)..".mp3")
	
		end
	
		if guard == "Carnifex" then
		sound = Sound("dbd/knight/carnifex/activate_"..math.random(1,11)..".mp3")
		end
	
		if guard == "Jailer" then
		sound = Sound("dbd/knight/jailer/activate_"..math.random(1,10)..".mp3")
		end
		
	---------------------------- Sound part --------------------------------------------
		local globalf = RecipientFilter()
		local privatef = RecipientFilter()
		local stinger = Sound("dbd/knight/objects/guard_detect.mp3")
		
		--------- play two individual sounds, one normal scream that everyone but the targets hear, and one that plays 2D only for the target ------------
		
		globalf:AddAllPlayers()

			if IsValid(Owner) and Owner:IsPossessed() then
			privatef:AddPlayer(Owner:GetPossessor())
			globalf:RemovePlayer(Owner:GetPossessor())
			end


		if v:IsPlayer() then
		globalf:RemovePlayer(v)
		privatef:AddPlayer(v)
		

		
		end
		
		------------- play sound --------------------
		self.AlertSCD = CurTime() + 1.5
		self.AlertSound = CreateSound( self, sound, globalf )
		self.AlertSound:SetSoundLevel(100) 
		self.AlertSound:PlayEx(0.6,100)
		
		self.AlertSound2 = CreateSound( self, sound, privatef )
		self.AlertSound2:SetSoundLevel(0) 
		self.AlertSound2:PlayEx(0.1,100)
		self.AlertSound2:ChangeVolume(0.25,2)
		
		self.AlertStinger = CreateSound( self, stinger, globalf )
		self.AlertStinger:SetSoundLevel(100) 
		self.AlertStinger:PlayEx(0.6,100)
		
		self.AlertStinger2 = CreateSound( self, stinger, privatef )
		self.AlertStinger2:SetSoundLevel(0) 
		self.AlertStinger2:PlayEx(0.45,100)
	
	end
end
------------------------------------------------
function ENT:DBD_StartPatrolLoopSounds()
	local guard = self:GetGuardType()
	local psnd = Sound("")
	
	if guard == "Assassin" then
	psnd = Sound("dbd/knight/assassin/proximity_loop.wav")
	end
	
	if guard == "Carnifex" then
	psnd = Sound("dbd/knight/carnifex/proximity_loop.wav")
	end
	
	if guard == "Jailer" then
	psnd = Sound("dbd/knight/jailer/proximity_loop.wav")
	end
	
	local pathlocalfilterg = RecipientFilter()
	pathlocalfilterg:AddAllPlayers()
	self.PLoop = CreateSound( self, psnd,pathlocalfilterg)
	
	self.PLoop:PlayEx(0.1,100)
	self.PLoop:ChangeVolume(0.45,3)
	self.PLoop:SetSoundLevel(70)
end
------------------------------------------------
function ENT:DBD_DamageSound()
	local guard = self:GetGuardType()

	if CurTime() > self.DSCD  then
	self.DSCD = CurTime() + 1
	
		if guard == "Assassin" then
		self:EmitSound("dbd/knight/assassin/attack0"..math.random(1,5)..".mp3",75,100)
		self:EmitSound("dbd/knight/weapon/impact"..math.random(1,3)..".mp3",75,100)
		
		timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/knight/assassin/despawn_patrol0"..math.random(1,8)..".mp3",75,100) end end)

		end
		
		if guard == "Carnifex" then
		self:EmitSound("dbd/knight/carnifex/attack_0"..math.random(1,5)..".mp3",75,100)
		self:EmitSound("dbd/knight/weapon/impact"..math.random(1,3)..".mp3",75,100)
		self:EmitSound("dbd/knight/carnifex/grunt_attack_"..math.random(1,15)..".mp3",75,100)
		timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/knight/carnifex/despawn_hit0"..math.random(1,6)..".mp3",75,100) end end)

		end
		
		if guard == "Jailer" then
		self:EmitSound("dbd/knight/jailer/wpn_impact0"..math.random(1,5)..".mp3",80,100)
		self:EmitSound("dbd/knight/weapon/impact"..math.random(1,3)..".mp3",75,100)
		self:EmitSound("dbd/knight/jailer/attack_"..math.random(1,5)..".mp3",75,100)
		self:EmitSound("dbd/knight/jailer/wpn_swing_"..math.random(1,5)..".mp3",80,100)
		timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/knight/jailer/despawn_hit_0"..math.random(1,9)..".mp3",80,100) end end)
		end
		
	end
end
------------------------------------------------
function ENT:DoGhostMovements()
	if self.Pursuing  then
	local pos = self.TargetPos
	local vel = self.TargetPos - self:GetPos() 
	
	self:FaceInstant(self.TargetPos)
	
	if game.SinglePlayer() then
	self:SetVelocity(vel + Vector(0,0,45) + self:GetForward()*33)
	else
	self:SetVelocity(vel + Vector(0,0,125) + self:GetForward()*33)
	end
	
	end
end
function ENT:TargetNotInVeh(target)
	
	if !target:IsPlayer() then return true end
	
	if target:IsPlayer() and !target:InVehicle() then return true end

end
------------------------------------------------   
function ENT:DoDamage()
	if self.Chasing and CurTime() > self.MCD  and self.RunAnimation == ACT_RUN and self:TargetNotInVeh(self.Target) then
	
	if IsValid(self.Target) then
	local target = self.Target
	local guard = self:GetGuardType()
		if self.Chasing and self:GetPos():Distance(target:GetPos()) < 85  then
		self.MCD = CurTime() + 10
		self.BRemoveCD = CurTime() + 6
		self.ChaseSCD = CurTime() + 3
		self.PatrolSCD = CurTime() + 3
		self.PatrolCD = CurTime() + 3
		local dmg = DamageInfo()
		
		dmg:SetDamage(self.MDamage)
		dmg:SetAttacker(self)
		dmg:SetDamageType(DMG_SLASH)
		dmg:SetInflictor(self)
		target:TakeDamageInfo(dmg)
		self.Ghosted = true
		self:DBD_DamageSound()
		ParticleEffectAttach("dbdknight_sizzle",1,self,0)
		
		self:Custom_PlaySequence("Attack")
		timer.Simple(2.3,function() if IsValid(self) then self:EmitSound("dbd/knight/objects/guard_despawn.mp3",80,100) self:SetModelScale(0.5,1) end end)
		timer.Simple(2.9,function() if IsValid(self) then self:Remove() end end)
		
		if guard == "Carnifex" then
		timer.Simple(1.5,function() if IsValid(self) then self:EmitSound("dbd/knight/carnifex/despawn_hit0"..math.random(1,6)..".mp3",80,100) end end)
		end
		
		
		end
		
	end
	
	end
end
------------------------------------------------
function ENT:RemoveTargets()
	local Owner = self:GetOwner()
	
	
	if IsValid(Owner) then
			
		for k,v in pairs(ents.FindByClass("info_target")) do
		if v:GetName() == "DBDKNIGHT_CHARGE"..Owner:EntIndex() then
		v:Remove()
		end
		end
	end

end
------------------------------------------------
function ENT:DoExpire()
	local guard = self:GetGuardType()
		self:StopCustomSounds()
		self.MCD = CurTime() + 4
		self.ChaseSCD = CurTime() + 3
		self.PatrolSCD = CurTime() + 3
		self.BRemoveCD = CurTime() + 6
		self.Ghosted = true
		self:RemoveTargets()
		ParticleEffectAttach("dbdknight_sizzle",1,self,0)
		
		if self.Chasing then
		self:Custom_PlaySequence("Despawn_Hunt")
		else
		self:Custom_PlaySequence("Despawn_Patrol")
		end
		
		if self.PLoop then self.PLoop:FadeOut(1) end
		
		timer.Simple(1.9,function() if IsValid(self) then self:EmitSound("dbd/knight/objects/guard_despawn.mp3",80,100) end end)
		timer.Simple(2.25,function() if IsValid(self) then  self:Remove() end end)
		
		
		if guard == "Carnifex" then

		self:EmitSound("dbd/knight/carnifex/grunt_extra0"..math.random(1,8)..".mp3",80,100)
		
		timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/knight/carnifex/despawn_patrol0"..math.random(1,8)..".mp3",80,100)  end end)
		
		end
		
		if guard == "Jailer" then
		self:EmitSound("dbd/knight/jailer/despawn_patrol_0"..math.random(1,9)..".mp3",80,100)
		timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/knight/jailer/wpn_swing_"..math.random(1,5)..".mp3",80,100)  end end)
		end
		
		
end
------------------------------------------------
function ENT:DoRemoveChecks()

	if !self.Activated and !self.Chasing and self.Expirable and CurTime() > self.ExpireTime then
	self:DoExpire()
	self.ExpireTime = CurTime() + 3
	end
	
	
	if self.Chasing and CurTime() > self.ChaseDur then
	self:DoExpire()
	self.ChaseDur = CurTime() + 3
		
	end
	
	
	if self.Chasing and !IsValid(self.Target) and CurTime() > self.PatrolCD then
	self:DoExpire()
	self.PatrolCD = CurTime() + 1
	end
	
	if self.Pursuing and !IsValid(self.Target) then self:Remove() end

end
------------------------------------------------
function ENT:ActivateChaseMode()
	if self.Activated and !self.Chasing then
	
		if CurTime() > self.GhostDur or self:GetPos():Distance(self.TargetPos) < 65 then
			self:ForceMove(self.Target:GetPos())
			self:Custom_PlaySequence("Hunt_OUT")
			self.Pursuing = false
			self.Ghosted = false
			self.ChaseSCD = CurTime() + 2.5
			self.MCD = CurTime() + 1.25
			self.PatrolCD = CurTime() + 1
			self.ChaseDur = CurTime() + self.ChaseTime
			self:SetMoveSpeed(self.ChaseSpeed,self.ChaseSpeed)
			self:SetMoveAnims(ACT_RUN,ACT_RUN)
			self.IdleAnimation = ACT_IDLE_ANGRY
			self.Chasing = true
			
	local tpos = self.TargetPos
	local nav = navmesh.GetNearestNavArea( tpos, true,9999999,false,false,TEAM_ANY)
	if nav then
	self.FaceCD = CurTime() + 1
	self:SetPos(nav:GetClosestPointOnArea(tpos))
	self:FaceInstant(self.Target:GetPos() - self:GetPos())
	end
	self:SetSolidMask(MASK_NPCWORLDSTATIC)
			if IsValid(self.Target) then
			
			self:SpotEntity(self.Target)
			self:Approach(self.Target:GetPos())
			self:FaceInstant(self.Target)
			end
			
			local stand = ents.Create("knight_standard")
			local vic = self:GetNWEntity('DBDKnight_Target',nil)
			stand:SetCollisionGroup(1)
			stand:SetPos(self:GetPos())
			stand:SetOwner(self)
			stand.BannerTime = self.BannerTime
			self.Target:SetNWEntity('DBDKnight_Standard',stand)
			
			self:DeleteOnRemove(stand)
			stand:Spawn()
			stand:SetNWEntity('DBDKnight_Target',vic)
			
			local guard = self:GetGuardType()
			
			if guard == "Carnifex" then
			stand:SetModel("models/dbd/guards/carnifex_banner.mdl")
			end
			
			if guard == "Jailer" then
			stand:SetModel("models/dbd/guards/jailer_banner.mdl")
			end
			
		end
	end
end
------------------------------------------------
function ENT:ActivateGhostForm(v)
			v:SetNWBool('DBDKnight_Hunted',true)
			self:SetNWEntity('DBDKnight_Target',v)
			self:ClearPatrols() 
			self.Target = v
			self.TargetPos = v:GetPos()
			self.Ghosted = true
			if self.PLoop then self.PLoop:FadeOut(0.5) end

			self.MCD = CurTime() + 5
			self.PatrolCD = CurTime() + 1
			self:ForceMove(v:GetPos())
			self.LocateCD  = CurTime() + 5
			self.LocateCD = CurTime() + 1 
			self.GhostDur = CurTime() + 4
			self.Pursuing = true 
			self.Activated = true
			self:RemoveTargets()
			
			self:DBD_AlertSound(v)
			self:SetSolidMask(MASK_ALL)
			self.IdleAnimation = ACT_RUN_PROTECTED
			self:SetMoveSpeed(self.GhostSpeed,self.GhostSpeed)
			self:SetMoveAnims(ACT_RUN_PROTECTED,ACT_RUN_PROTECTED)
			self:Custom_PlaySequence("Hunt_IN")
			self:Approach(v:GetPos())
			
			
			local Owner = self:GetOwner()
			if IsValid(Owner) then
			
			if !Owner:HasEnemy() and !Owner:IsPossessed() then
			Owner:SpotEntity(v)
			end
			
			end
end
------------------------------------------------
function ENT:ForceMove(pos)
	local nextbot = self
		nextbot._DrGBaseMoverTool = true
		nextbot:CallInCoroutine(function(nextbot, delay)
			nextbot._DrGBaseMoverTool = false
			self:ClearPatrols()
			self:RemovePatrol(self:GetPatrol())
			nextbot:GoTo(pos, nil, function() if self.Chasing then return false end end)
			nextbot:MoveTowards(pos)
		end)
	return true 
end
function ENT:WhilePatrolling() end
------------------------------------------------
function ENT:SetMoveAnims(wanim,ranim)
	self.RunAnimation = ranim
	self.WalkAnimation = wanim
end
------------------------------------------------
function ENT:SetMoveSpeed(wspeed,rspeed)
	self.WalkSpeed = wspeed
	self.RunSpeed = rspeed
end
------------------------------------------------   
function ENT:DBDEffects()
	if CurTime() > self.EffectCD then
	self.EffectCD = CurTime() + 0.25
	
	
	
	if self.Activated || self.Chasing then
	ParticleEffectAttach("dbdknight_fire",1,self,0)
	end
	
	if self.Chasing and IsValid(self.Target) then
	
	local vic = self.Target
	
	ParticleEffectAttach("dbdknight_targetring",1,vic,0)
	
		if self:GetModel() == "models/dbd/guards/carnifex_ref.mdl" then ParticleEffectAttach("dbdknight_carni",1,vic,1)  end
		if self:GetModel() == "models/dbd/guards/assassin_ref.mdl" then ParticleEffectAttach("dbdknight_assassin",1,vic,1) end
		if self:GetModel() == "models/dbd/guards/jailer_ref.mdl" then ParticleEffectAttach("dbdknight_jailer",1,vic,1) end
	end
	
	end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	
	end
end
------------------------------------------------ 
function ENT:StuckDetection()

	local stucktrace = util.TraceHull( {
	start = self:GetPos(),
	endpos = self:GetPos() + self:GetUp()*50,
	filter = self,
	mins = Vector( -5, -5, 1 ),
	maxs = Vector( 5, 5, 50 ),
	mask = MASK_SHOT_HULL
} ) 
	local stucktbl = {
	prop_dynamic = true,
	prop_physics = true
	}

	if stucktrace.HitWorld || stucktbl[stucktrace.HitEntity]  then 
	self.StuckCharges = math.min(100,self.StuckCharges + 3)
	end

	if self:IsStuckInEnemy() then 
	self.StuckCharges = math.min(100,self.StuckCharges + 3)
	end

	
	if !stucktrace.HitWorld and !stucktbl[stucktrace.HitEntity] and CurTime() > self.StuckDrainCD then 
	self.StuckDrainCD = CurTime() + 0.5
	self.StuckCharges = math.max(0,self.StuckCharges - 10)
	end
	
	if self.StuckCharges == 250 || self:IsStuck() then
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then
	self.StuckCharges = 0
	
	local dir = math.random(-33,33)
	self:SetPos(nav:GetRandomPoint() + self:GetRight()*dir )
	self:ClearStuck()
	else return
	end
	
	end


end
------------------------------------------------
function ENT:IsStuckInEnemy()
	local trace = self:DrG_TraceHull(Vector(0,0,0),{start = self:GetPos()})
	if trace.Entity:IsPlayer() || trace.Entity:IsNextBot() || trace.Entity:IsNPC() then
	return true
	else
	return false
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:AimAt(pos)
    self:DirectPoseParametersAt(pos, "aim", self:EyePos())
  end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FootstepSurfaceCode() 
	local pos = self:GetPos() + self:GetUp()*4
	local ang = self:GetUp()*-30
	local tracedata = {}
	tracedata.start = pos 
	tracedata.endpos = pos + (ang*50)
	tracedata.filter = self
	local trace = util.TraceLine(tracedata)
	if trace.MatType == 85 || 68 and trace.HitWorld then
self.SoundTbl_FootStep = { "dbd/shared/boots/dirtstep1.wav","dbd/shared/boots/dirtstep2.wav", "dbd/shared/boots/dirtstep3.wav", "dbd/shared/boots/dirtstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 67 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.15
	if trace.MatType == 84 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.15
	if trace.MatType == 77 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/metalstep1.wav","dbd/shared/boots/metalstep2.wav", "dbd/shared/boots/metalstep3.wav", "dbd/shared/boots/metalstep4.wav" } end
self.StepVolume = 0.45
	if trace.MatType == 87 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/woodstep1.wav","dbd/shared/boots/woodstep2.wav", "dbd/shared/boots/woodstep3.wav", "dbd/shared/boots/woodstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 89 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/glasstep1.wav","dbd/shared/boots/glasstep2.wav", "dbd/shared/boots/glasstep3.wav", "dbd/shared/boots/glasstep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 75 then 
self.SoundTbl_FootStep = { "dbd/shared/boots/snowstep1.wav","dbd/shared/boots/snowstep2.wav", "dbd/shared/boots/snowstep3.wav", "dbd/shared/boots/snowstep4.wav" } end
self.StepVolume = 0.25
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnNewEnemy()
end
------------------------------------------------  
function ENT:Custom_StopSound(sound) 
	if sound then sound:Stop()
	end
end
------------------------------------------------
 function ENT:EnemyLockerChecks()
	if self.Chasing and IsValid(self.Target) then
	local target = self.Target
	if !self:TargetNotInVeh(target) then
	local veh = target:GetVehicle()
	self:HuntPlayerLockerVisible(target,veh)
	else
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = CurTime() + 0.1
	end
	
	end
end
------------------------------------------------
 function ENT:HuntPlayerLockerVisible(ent,veh)
	if veh:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		local cancelcd = math.random(7,10)
			self.CancelLockerSearchCD = CurTime() + cancelcd
			self.GiveUpPlayerLockerCD = CurTime() + cancelcd
			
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
			debugoverlay.Sphere(attach.Pos, 25, 3, Color( 125, 255, 255 ),true )
	end
end
------------------------------------------------------------------------------------------------
function ENT:OpenTargetedLocker()
	if self.SearchingLocker == true and IsValid(self.Locker) and CurTime() > self.MCD then
		
		if self.Locker:GetPos():Distance(self:GetPos()) < 80 and self.Locker:Visible(self) then
			self:CancelLockerSearch()
			self:OpenLocker(self.Locker)
			self.Locker = nil
		end
	
	end
end
------------------------------------------------------------------------------------------------
function ENT:IsViableLockerVictim(lock)
	
	if IsValid(lock:GetDriver()) and GetConVarNumber("ai_ignoreplayers") == 0 then
	return true
	else
	return false
	end
end
------------------------------------------------------------------------------------------------
function ENT:OpenLocker(lock)
		if lock:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		local guard = self:GetGuardType()
		self.IsKicking = true
		self.MCD = CurTime() + 3
		self.ExpireTime = CurTime() + 3
		self.ChaseDur = CurTime() + 3
		self.OpenCD = CurTime() + 3
		self:FaceInstant(lock)
		local attach = lock:GetAttachment(6)
		
		timer.Simple(0.25,function() if IsValid(self) then
		self:SetPos(attach.Pos)
		self:SetAngles(attach.Ang)
		end end)


		if self:IsViableLockerVictim(lock) then 
		self:Custom_PlaySequence("SearchAttack")
		lock:SearchFound(self)
		end

		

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
------------------------------------------------  
function ENT:OnRemove()
	if IsValid(self.Locker) then
	self.Locker:SetNWBool('DBDLocker_Targeted',false)
	end
	
	self:StopCustomSounds()
	
	local Owner = self:GetOwner()
	if IsValid(Owner) then
	Owner.SummonCD = CurTime() + 3
	Owner.PatrolSummonCD = CurTime() + math.random(3,3)
	
	end
	
	
	local vic = self:GetNWEntity('DBDKnight_Target',nil)
	if IsValid(vic) then
	vic:SetNWBool('DBDKnight_Hunted',false)
	end
			
end
------------------------------------------------  
function ENT:StopCustomSounds() 
	self:Custom_StopSound(self.BreathSound)
	self:Custom_StopSound(self.PLoop)
	self:Custom_StopSound(self.PatrolSound)
	self:Custom_StopSound(self.ChaseSound)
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