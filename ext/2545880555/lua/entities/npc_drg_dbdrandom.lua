if not DrGBase then return end
ENT.Base = "drgbase_nextbot"

-- Misc --
ENT.PrintName = "Random Killer"
ENT.Category = "Dead by Daylight"
ENT.Models = {"models/dbd/trapper_ref.mdl"}
ENT.ModelScale = 1
ENT.BloodColor = BLOOD_COLOR_RED
ENT.RagdollOnDeath = true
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
ENT.Factions = {"FACTION_DBDTRAPPER"}
ENT.Frightening = true
ENT.Teamed = false
ENT.AllyDamageTolerance = 1
ENT.AfraidDamageTolerance = 1
ENT.NeutralDamageTolerance = 1

-- Locomotion --

ENT.Acceleration = 2500
ENT.Deceleration = 2500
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
ENT.PlacingTrap = false
ENT.TrapBarProg = 0
ENT.DisplayCD = 0


ENT.TrapPlaceCD = 0
ENT.TrapPlaceCDAdd = 8
ENT.TrapSearchCD = 0
ENT.MinTrapDistance = 100
ENT.TrapLifeTime = 120
ENT.TrapTime = 5
ENT.TrapDamage = 25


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

-- Wipe Options --
ENT.WipeLimit = true
ENT.WipeTime = 3.5
ENT.WipeGest = ACT_MELEE_ATTACK2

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
	if self.StuckCharges < 25 then
      self:Jump(50)
	  end
    end
  }},
  [IN_ATTACK] = {{
  }},
  [IN_ATTACK2] = {{
    coroutine = false,
    onkeydown = function(self)
	local ply = self:GetPossessor()
	if self.HasPower == true and CurTime() > self.TrapPlaceCD and !self:IsMeleeBusy() then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.MinTrapDistance)) do 
	self.TrapSearchCD = CurTime() + 1
	if v.IsDBDItem == true then ply:PrintMessage(4,"Another trap or DBD item is too close") return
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

if SERVER then
------------------------------------------------  
function ENT:CustomInitialize()

	self:SetNWBool('DBD_IsNextbot',true)
	self.MeleeCD = CurTime() + 1
	self.LockerCD = CurTime() + math.random(4,8)
	self.RandomPlayerCD = CurTime() + math.random(16,24)
	
	self.TrapPlaceCD = CurTime() + math.max(3,self.TrapPlaceCDAdd*0.5)
	self:AvoidObstacles(false)
	self.StunSet = math.random(1,2)
	self:ReactInCoroutine(function(self)
	self:AddPatrolPos(self:GetPos())
	self.BloodLustCD = CurTime() + 1
	end)
	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trapper_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())


	local randomclass = {
	"npc_drg_dbdtrapper",
	"npc_drg_dbdwraith", 
	"npc_drg_dbdhillbilly",
	"npc_drg_dbdnurse",
	"npc_drg_dbdshape", 
	"npc_drg_dbddoctor",
	"npc_drg_dbdhag",
	"npc_drg_dbdhuntress",
	"npc_drg_dbdcannibal", 
	"npc_drg_dbdnightmare", 
	"npc_drg_dbdpig",
	"npc_drg_dbdclown",  
	"npc_drg_dbdspirit",  
	"npc_drg_dbdlegionmale",  
	"npc_drg_dbdlegionfemale",  
	"npc_drg_dbdplague",
	"npc_drg_dbdghostface",  
	"npc_drg_dbddemogorgon",  
	"npc_drg_dbdoni",  
	"npc_drg_dbddeathslinger", 
	"npc_drg_dbdexecutioner",
	"npc_drg_dbdblight",
	"npc_drg_dbdtwins",
	"npc_drg_dbdtrickster",
	"npc_drg_dbdnemesis", 
	"npc_drg_dbdcenobite",
	"npc_drg_dbdonryo",
	"npc_drg_dbddredge",
	"npc_drg_dbdmastermind",
	"npc_drg_dbdknight",
	"npc_drg_dbdskullmerchant",
	"npc_drg_dbdchucky",
	"npc_drg_dbdsingularity",
	"npc_drg_dbdxenomorph",
	"npc_drg_dbdanimatronic",
	"npc_drg_dbdunknown"
	}

	
	local selected = table.Random(randomclass)
	timer.Simple(0.01,function() if IsValid(self) then
	
	self:CreateNextbotRandomDBD(selected)
	

	end end)

end

function ENT:CreateNextbotRandomDBD(picked)
	local ent = ents.Create(picked)
	ent:SetPos(self:GetPos())
	ent:SetAngles(self:GetAngles())
	
	if IsValid(self:GetCreator()) then
	local Ply = self:GetCreator()
		ent:SetCreator(Ply)

		undo.Create("The Killer")
		undo.AddEntity(ent)
		undo.SetPlayer(Ply)
	  	 undo.Finish()

	end
	self:Remove()
	ent:Spawn()

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

	self.MeleeDamage = Creator:GetInfoNum( "dbd_trapper_damage", 1 )
	self:SetMaxHealth(Creator:GetInfoNum( "dbd_trapper_health", 1 ))
	self:SetHealth(Creator:GetInfoNum( "dbd_trapper_health", 1 ))

	self.WalkSpeed = Creator:GetInfoNum( "dbd_trapper_speed", 1 )
	self.RunSpeed = Creator:GetInfoNum( "dbd_trapper_speed", 1 )
	self.DefaultRunSpeed = Creator:GetInfoNum( "dbd_trapper_speed", 1 )
	self.MeleeHitSpeedDecrease = Creator:GetInfoNum( "dbd_trapper_wipespeed_decrease", 1 )
	self.LungeSpeedAdd = Creator:GetInfoNum( "dbd_trapper_lungespeedadd", 1 )
	self.LungeTime = Creator:GetInfoNum( "dbd_trapper_lungetime", 1 )
	
	self.MaxBloodlustCharges = Creator:GetInfoNum( "dbd_trapper_bloodlust_max", 1 )
	self.BloodlustSpeedAdd = Creator:GetInfoNum( "dbd_trapper_bloodlust_add", 1 )
	self.BloodlustTime = Creator:GetInfoNum( "dbd_trapper_bloodlust_time", 1 )
	self.BloodLustCD = CurTime() + self.BloodlustTime
	
	self.TrapPlaceCDAdd = Creator:GetInfoNum( "dbd_trapper_trapcd", 1 )
	self.MinTrapDistance = Creator:GetInfoNum( "dbd_trapper_mintrapdist", 1 )
	self.TrapLifeTime = Creator:GetInfoNum( "dbd_trapper_traplife", 1 )
	self.TrapTime = Creator:GetInfoNum( "dbd_trapper_traptime", 1 )
	self.TrapDamage = Creator:GetInfoNum( "dbd_trapper_trapdamage", 1 )
	
	self.StepSoundLevel = Creator:GetInfoNum( "dbd_trapper_stepsndlvl", 1 )
	self.BreathSoundLevel = Creator:GetInfoNum( "dbd_trapper_breathsndlvl", 1 )
	self.SpotDuration = Creator:GetInfoNum( "dbd_trapper_spotduration", 1 )	
	
	self.WanderDist = Creator:GetInfoNum( "dbd_trapper_wanderdistance", 1 )
	self:SetCosmeticsCreator(Creator) 
	
	if Creator:GetInfoNum( "dbd_trapper_wipelimit", 1 ) == 0 then self.WipeLimit = false else self.WipeLimit = true  end

	if Creator:GetInfoNum( "dbd_trapper_team", 1 ) == 1 then self:JoinFaction("FACTION_DBD") end

	if Creator:GetInfoNum( "dbd_trapper_cankickdoors", 1 ) == 0 then self.CanKickDoors = true else self.CanKickDoors = false end
	
	if Creator:GetInfoNum( "dbd_trapper_bloodlust", 1 ) == 0 then self.CanBloodLust = false else self.CanBloodLust = true end

	if Creator:GetInfoNum( "dbd_trapper_climb", 1 ) == 0 then self.ClimbLedges = false else self.ClimbLedges = true end
	
	if Creator:GetInfoNum( "dbd_trapper_checklockers", 1 ) == 0 then self.UseLockers = false else self.UseLockers = true end
	
	
	local lungespeed = self.LungeSpeedAdd*0.5
	local meleedist = math.min(350,100+lungespeed)
	meleedist = math.max(100,meleedist*self.LungeTime)
	self.MeleeDist = math.min(350,meleedist)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCosmeticsCreator(Creator)

	if Creator:GetInfoNum( "dbd_trapper_randomc", 1 ) == 0 then

	self:SetBodygroup(0,Creator:GetInfoNum( "dbd_trapper_head", 1 ))
	self:SetBodygroup(1,Creator:GetInfoNum( "dbd_trapper_body", 1 ))
	self.WeaponEnt:SetModel(Creator:GetInfo( "dbd_trapper_weapon", 1 ))
	else 

	self:SetBodygroup(0,math.random(0,4))
	self:SetBodygroup(1,math.random(0,4))
	self.WeaponEnt:SetModel("models/dbd/wepmodels/trapper_wep"..math.random(1,11)..".mdl")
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
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetWeaponModel()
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
end
------------------------------------------------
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
		
		if self.Locker:GetPos():Distance(self:GetPos()) < 80 and self.Locker:Visible(self) then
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
------------------------------------------------------------------------------------------------
function ENT:OpenLocker(lock)
		if lock:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
		self.IsKicking = true
		self.MeleeCD = CurTime() + 3
		self.StunCD = CurTime() + 3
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
		else
		self:Custom_PlaySequence("Search")
		lock:SearchEmpty(self)
		end
		
		timer.Simple(3,function() if IsValid(self) then
		self.IsKicking = false
		end end)

		end
end
------------------------------------------------    
function ENT:OnReachedPatrol()
    self:Wait(math.random(1, 2))
end  
------------------------------------------------    
function ENT:OnChaseEnemy(enemy)
end
------------------------------------------------    
function ENT:OnSpawn()
 	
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
function ENT:Custom_PlaySequence(anim,playback)
	self:ReactInCoroutine(function(self)
	self:PlaySequenceAndWait( anim, playback ) end)
end
------------------------------------------------ 
function ENT:StuckDetection()
	if navmesh.IsLoaded() then
	local stucktrace = util.TraceHull( {
	start = self:GetPos(),
	endpos = self:GetPos() + self:GetUp()*50,
	filter = self,
	mins = Vector( -2, -2, 3 ),
	maxs = Vector( 2, 2, 47 ),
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
	
	if self.StuckCharges == 100 || self:IsStuck() then
	local nav = navmesh.GetNearestNavArea( self:GetPos(), true,99999999,false,false,TEAM_ANY)
	if nav:IsValid() then
	self.StuckCharges = 0
	
	local dir = math.random(-44,44)
	self:SetPos(nav:GetClosestPointOnArea(self:GetPos()) + self:GetRight()*dir )
	self:ClearStuck()
	else return
	end
	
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
end
------------------------------------------------   
function ENT:DBDNetworkValues()
	
	----------- Trap Cooldown --------------
	if CurTime() < self.TrapPlaceCD then
	local cd = math.Round(self.TrapPlaceCD-CurTime(),0)
	self:SetNWInt('DBDTrapper_TrapCD',cd)
	else
	self:SetNWInt('DBDTrapper_TrapCD',0)
	end
	
	self:SetNWBool('DBDTrapper_PlacingTrap',self.PlacingTrap)
	self:SetNWBool('DBDNB_Kicking',self.IsKicking)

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

	local trapFraction = 0
	if self.PlacingTrap then
		local trapRemaining = math.max(0, self.TrapBarProg - CurTime())
		trapFraction = (self.TrapBarProg > 0) and math.Clamp(1 - trapRemaining / 2.8, 0, 1) or 0
	end
	self:SetNWFloat('DBDTrapper_SetFraction',trapFraction)
	
	
	-------------- Door Button Pop up ---------
	
	if self:IsPossessed() then
	local ply = self:GetPossessor()
	local door = self:GetNWEntity('DBDNB_DoorEntity',nil)
	
	if IsValid(door) then
		if  door:GetClass() != "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_ZOOM) and CurTime() > self.OpenCD and CurTime() > self.DoorCheckCD and self.IsKicking == false then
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
		
		if door:GetClass() == "prop_vehicle_prisoner_pod" and ply:KeyDown(IN_ZOOM) and CurTime() > self.OpenCD and CurTime() > self.LockerCD and !self:IsMeleeBusy() then
		self:OpenLocker(door)
		
		end
		
		
	end
	
	local startpos = self:GetShootPos() + self:GetUp()*10
	local endpos2 = startpos + ply:GetAimVector()*75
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
			self:SetNWBool('DBDNB_DoorEntity',ent)
			else
			self:SetNWBool('DBDNB_DoorEntity',"NONE")
			end
	end
	
end
------------------------------------------------
function ENT:IsViableDoor(door,doortbl)
	if doortbl[door:GetClass()] then return true else return false end
end
------------------------------------------------   
function ENT:CustomThink_AIEnabled() 
	if !self:IsAIDisabled() then
	self:PossessorMeleeCode()
	self:PrepareMeleeAttack()
	self:DoMeleeDamage()
	self:CancelMeleePossessor()
	self:OpenDoors()
	self:SearchForLockedDoor()
	self:MissMeleeAttack()
	self:BloodLust()
	self:FootstepSurfaceCode()
	self:SearchNearbyTraps()
	self:DoEnemyPoseParameters()
	self:OpenTargetedLocker()
	self:CancelLockerSearchChecks()
	self:StuckDetection()
	self:MeleeFaceEnemy()
	if self.SearchingLocker == false and CurTime() > self.GiveUpPatrolCD and !self:HasEnemy() then
	self.GiveUpPatrolCD = CurTime() + 3
	self:ClearPatrols()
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
function ENT:PossessorMeleeCode()
	if self:IsPossessed() then
	
	local ply = self:GetPossessor()

      if !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD and ply:KeyDown(IN_ATTACK) then
	  self:StartMeleeAttack()
	  self.MeleeDamageCD = CurTime() + 0.15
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
	self:PlaceBearTrapCode()
	end

	end
end
------------------------------------------------   
function ENT:PlaceBearTrapCode()
	if CurTime() > self.TrapPlaceCD then
	self.PlacingTrap = true
	self.TrapBarProg = CurTime() + 2
	self.MeleeCD = CurTime() + 2.5
	self.DoorCheckCD = CurTime() + 2
	self:Custom_PlaySequence("Settrap",1)	
	
	timer.Simple(2,function() if IsValid(self) then self.PlacingTrap = false end end)
	
	timer.Simple(0.25,function() if IsValid(self) then
	self.TrapPlaceCD = CurTime() + self.TrapPlaceCDAdd + 3
	local beartrap = ents.Create("dbd_trappertrap")
	
	beartrap:SetPos(self:GetPos() + self:GetUp()*10 + self:GetForward()*25 + self:GetRight()*-10)
	beartrap:SetAngles(self:GetAngles() + Angle(0,100,0))
	beartrap:SetOwner(self)
	self:AddEntityRelationship( beartrap, D_LI, 99 )
	beartrap:AddEntityRelationship( self, D_LI, 99 )
	beartrap:Spawn()
	beartrap:DropToFloor()
	beartrap.TrapDamage = self.TrapDamage
	beartrap.TrapLifeTime = self.TrapLifeTime
	beartrap.TrapTime = self.TrapTime
	self:EmitSound("dbd/trapper/traparm.mp3",70,math.random(95,105))
	end end)
	end
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*75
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
	self.BloodLustCD = CurTime() + self.BloodlustTime
end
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
------------------------------------------------   
function ENT:IsMeleeBusy()
	if self.IsMeleeAttacking == true || self.IsWiping == true || self.IsKicking == true || self:IsClimbing() then
	return true
	else
	return false
	end
end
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
------------------------------------------------   
function ENT:OpenDoors() 
	local doortbl = {
	prop_door_rotating = true,
	prop_door = true }
	
	local doortbl2 = {
	func_door = true,
	func_door_rotating = true }
	
	if !self.PlacingTrap and CurTime() > self.DoorCheckCD and self.IsKicking == false and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,65))
	
	do
	
	---- func doors ----
	
	if doortbl2[v:GetClass()] and !self:IsPossessed() then
	self.DoorCheckCD = CurTime() + 0.1
	
	v:SetCollisionGroup(1)
	timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
	
	if self:IsDoorLocked(v) then
	self:KickOpenDoor(v)
	elseif !self:DoorIsOpen(v) then
	v:Fire("Use")
	end
	
	end
	
	
	---- prop doors ----
	if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v) then

	for k,v in pairs(ents.FindInSphere(v:GetPos(),65))
	
	do if doortbl[v:GetClass()] and self:IsDoorLocked(v) == false and !self:DoorIsOpen(v)then
	

	

		if !self:IsPossessed() then
		v:SetCollisionGroup(1)
		timer.Simple(0.5,function() if IsValid(v) then v:SetCollisionGroup(0) end end)
		
		self.DoorCheckCD = CurTime() + 1
		v:Fire("Use",self,0,self,self)
		end
	
	end end end
	
	
	end
	
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:CanUseLockedDoor()
	if !self:IsPossessed() then
	return true
	end

	if self:IsPossessed() then
	if self:GetPossessor():KeyDown(IN_ZOOM) then
	return true
	end end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SearchForLockedDoor()
	local doortbl = {prop_door_rotating = true,prop_door = true,func_door = true, func_door_rotating = true}
	if CurTime() > self.DoorCheckCD  and self.CanKickDoors and !self.IsKicking and !self:IsMeleeBusy() and CurTime() > self.MeleeCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*12,30))
	
	do 
	if CurTime() > self.DoorCheckCD and  doortbl[v:GetClass()] and self:IsDoorLocked(v) == true and !self:DoorIsOpen(v) and self:CanUseLockedDoor() then
	self:KickOpenDoor(v)
	end
	
	end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:KickOpenDoor(v)  
	local drprp = ents.Create("prop_physics")
	local cb = v:GetCollisionBounds()*0.5
	self.MeleeCD = CurTime() + 3
	self.TrapPlaceCD = CurTime() + self.TrapPlaceCDAdd + 3
	v:Fire("Use") 
	self:Custom_PlaySequence("Destroy",1)
	self.DoorCheckCD = CurTime() + 0.5
	self.IsKicking = true
	timer.Simple(0.85,function() if IsValid(self) then self:EmitSound( "SolidMetal.ImpactHard" ) end end)
	timer.Simple(2,function() if IsValid(v) and IsValid(self) then 
	self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 ) 
	self.IsKicking = false 
				drprp:SetModel(v:GetModel())
				drprp:SetCollisionGroup(1)
				drprp:SetPos(v:GetInternalVariable("m_vecOrigin"))
				drprp:SetAngles(v:GetAngles())
				drprp:SetCollisionBounds(Vector(cb.x*-0.5,cb.y*-0.5,cb.z*-0.44),Vector(cb.x*0.5,cb.y*0.5,cb.z*0.44))
				drprp:Spawn()
				local phys = drprp:GetPhysicsObject()
				if IsValid(phys) then
				phys:SetVelocity(self:GetForward()*450)
				end
				timer.Simple(1,function() if IsValid(drprp) then drprp:Remove() end end)
				self:EmitSound( "physics/metal/metal_box_break1.wav", 80, 100, 1 )
				v:Remove()
	end end)
end
------------------------------------------------   
function ENT:CancelMeleePossessor()
	if IsValid(self:GetPossessor()) then
	
	local ply = self:GetPossessor()
	
	if self.IsMeleeAttacking == true and !ply:KeyDown(IN_ATTACK) and CurTime() > self.MeleeDamageCD then
	
	self:Custom_PlaySequence("Miss",1)
	self:EndMeleeAttack()
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
	self:EmitSound("dbd/trapper/swing"..math.random(1,3)..".mp3",80,100)
	self.MeleeCD = CurTime() + 1.5
	self:DoPropDamage()
	self.IsWiping = true
	timer.Simple(2,function() if IsValid(self) then self.IsWiping = false end end)
	end
	
	end

end
------------------------------------------------   
function ENT:PrepareMeleeAttack()
	if !self:IsMeleeBusy() and self.IsKicking == false and CurTime() > self.MeleeCD and self:HasEnemy() then
	local Enemy = self:GetEnemy()
	
	if Enemy:GetPos():Distance(self:GetPos()) < self.MeleeDist and self:Visible(Enemy) then
	
	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*25, self:GetAimVector()*100,self)
	
	if !trace.HitWorld then
	
	self:StartMeleeAttack()
	
	end end end
end
------------------------------------------------ 
function ENT:StartMeleeAttack()
	self.IsMeleeAttacking = true
	self:EmitSound("dbd/trapper/arm"..math.random(1,3)..".mp3",80,100)
	self.MeleeDamageCD = CurTime() + 0.4
	self.RunSpeed = self.DefaultRunSpeed  + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.DefaultRunSpeed + self.BloodlustSpeedAdd*self.BloodLustLevel
	self.WalkSpeed = self.WalkSpeed + self.LungeSpeedAdd
	self.RunSpeed = self.RunSpeed + self.LungeSpeedAdd
	self:AddGesture(ACT_MELEE_ATTACK1,false)
	self.EndMeleeCD = CurTime() + self.LungeTime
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
	self.OpenCD = CurTime() + 3
	self.MeleeCD = CurTime() + 1.5
	self:Custom_PlaySequence("Miss",1)
	self.RunSpeed = self.DefaultRunSpeed 
	self.WalkSpeed = self.DefaultRunSpeed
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
function ENT:NoWipeLimit(v) 
	if self.WipeLimit and  v:Health() > self.MeleeDamage then return true
	else return false
	end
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
	
	timer.Simple(self.WipeTime,function() if IsValid(self) then
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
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
function ENT:OnTookDamage(dmg, hitgroup) 

	if dmg:GetDamageType() == DMG_CRUSH and CurTime() > self.StunCD and self.IsKicking == false then
	self.PlacingTrap = false
	self.StunCD = CurTime() + 5
	self:Custom_PlaySequence("Stun",1)
	self:EndMeleeAttack()
	self:CancelWipe()
	self:RemoveAllGestures()
	self.RunAnimRate = 1
	self.WalkAnimRate = 1
	self.RunSpeed = self.DefaultRunSpeed
	self.WalkSpeed = self.DefaultRunSpeed
	self:ResetBloodLust()
	self.TrapPlaceCD = CurTime() + self.TrapPlaceCDAdd + 3
	self.MeleeCD = CurTime() + 2.8
	self:StopCustomSounds()
	self:StunSoundCode()


	
	end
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
	
	self:CancelLockerSearch()
	self.CancelLockerSearchCD = 0
	self.Locker = nil
	
	local ply = self:GetPossessor()
	ply:SetCanZoom(false)
	ply:PrintMessage(3,"[JUMP (Default : Spacebar)] to jump")
	ply:PrintMessage(3,"[ATTACK1 (Default : Left click)] to Melee Attack")
end
------------------------------------------------  
function ENT:OnDispossessed(old)
	old:SetCanZoom(true)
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