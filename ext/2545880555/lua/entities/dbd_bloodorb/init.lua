AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.Printname = "Blood Orb"
ENT.IsDBDItem = true

-- Properties --
ENT.FloatingHeight = 32 -- How high above ground to float
ENT.FloatingSpeed = 0.05 -- Speed of bob animation
ENT.IdleAnimation = ACT_IDLE
ENT.RenderRange = 500
ENT.SourceEntity = nil -- The entity that spawned this orb

-- Tracking table for spawn cooldowns (Server-side)
if SERVER then
	BloodOrbSpawnCooldowns = BloodOrbSpawnCooldowns or {}
	BloodOrbPassiveSpawnNextCheck = 0
	
	---
	-- Passive spawning: Periodically check for injured entities and spawn orbs from them
	---
	function BloodOrbPassiveSpawn()
		-- Only spawn if an Oni exists
		local oniExists = false
		for _, ent in ipairs(ents.FindByClass("npc_drg_dbdoni")) do
			if IsValid(ent) then
				oniExists = true
				break
			end
		end
		
		if not oniExists then return end
		
		if CurTime() < BloodOrbPassiveSpawnNextCheck then return end
		BloodOrbPassiveSpawnNextCheck = CurTime() + 1 -- Check every 1 second
		
		local spawnThreshold = GetConVar("dbd_bloodorb_hpthreshold"):GetFloat()
		local maxOrbs = GetConVar("dbd_bloodorb_maxactive"):GetInt()
		
		-- Check current orb count
		local currentOrbs = 0
		for _, ent in ipairs(ents.FindByClass("dbd_bloodorb")) do
			if IsValid(ent) then
				currentOrbs = currentOrbs + 1
			end
		end
		
		-- Don't spawn if at max capacity
		if currentOrbs >= maxOrbs then return end
		
		-- Find injured entities and spawn orbs from them (only players/NPCs/NextBots, exclude Oni)
		for _, entity in ipairs(ents.GetAll()) do
			if IsValid(entity) and
			   entity:GetMaxHealth() > 0 and
			   entity:GetClass() ~= "npc_drg_dbdoni" and
			   (entity:IsPlayer() or entity:IsNPC() or entity:IsNextBot()) and
			   entity:Health() > 0 then
			
			-- Check if below health threshold
			local healthPercent = entity:Health() / entity:GetMaxHealth()
			if healthPercent < spawnThreshold then
				-- Check cooldown for this entity
				local entityID = entity:EntIndex()
				if not BloodOrbSpawnCooldowns[entityID] or CurTime() >= BloodOrbSpawnCooldowns[entityID] then
					-- Spawn 2 orbs from this injured entity (passive spawn)
					for i = 1, 2 do
						local offset = Vector(math.random(-80, 80), math.random(-80, 80), 30)
						local spawnPos = entity:GetPos() + offset
						
						local orb = ents.Create("dbd_bloodorb")
						if IsValid(orb) then
							orb:SetPos(spawnPos)
							orb:Spawn()
							orb.SourceEntity = entity
							
							-- Recheck capacity
							currentOrbs = currentOrbs + 1
							if currentOrbs >= maxOrbs then break end
						end
					end
					
					-- Set cooldown after spawning both orbs
					BloodOrbSpawnCooldowns[entityID] = CurTime() + GetConVar("dbd_bloodorb_spawnrate"):GetInt()
					
					if currentOrbs >= maxOrbs then break end
				end
			end
		end
	end
end
	
	-- Hook into game tick to run passive spawning
	hook.Add("Think", "BloodOrbPassiveSpawn", BloodOrbPassiveSpawn)
	
	function ENT:Initialize()
		self:SetModel( "models/dbd/wepmodels/oni_bloodorb.mdl" ) -- You may need to adjust this path
		self:SetSolid( SOLID_NONE ) -- No collisions
		self:SetMoveType( MOVETYPE_NOCLIP )
		self:SetCollisionGroup( COLLISION_GROUP_WORLD )
		
		self:AddEFlags(EFL_NO_DAMAGE_FORCES)
		self:DrawShadow(false)
		self:AddFlags(FL_NOTARGET)
		
		self:SetNWBool("IsBloodOrb", true)
		
		-- Store original position for floating effect
		self.OriginalPos = self:GetPos()
		self.FloatOffset = 0
		
		-- Start at spawn height
		local spawnPos = self:GetPos()
		self:SetPos( spawnPos + Vector(0, 0, self.FloatingHeight) )
		self.OriginalPos = self:GetPos()
		
		-- Send initial network values
		self:SetNetworkedBool("IsActive", true)
	end
	
	function ENT:Think()
		-- Check if associated Oni entity is still valid
		if self.OniEntity and not IsValid(self.OniEntity) then
			self:Remove()
			return
		end
		
		-- Safety check for OriginalPos
		if not self.OriginalPos then
			self.OriginalPos = self:GetPos()
		end
		
		-- Floating animation
		self.FloatOffset = math.sin(CurTime() * 2) * 8
		local newPos = self.OriginalPos + Vector(0, 0, self.FloatOffset)
		self:SetPos(newPos)
		
		-- Check if we should still exist (max 50 orbs rule handled by spawner)
		
		self:NextThink(CurTime() + 0.01)
		return true
	end
	
	---
	-- Static function to spawn blood orbs from a source entity
	-- @param sourceEntity The entity spawning the orb (player, npc, etc)
	-- @param spawnPos The position to spawn at
	-- @return The created orb entity, or nil if spawn failed
	---
	function ENT.SpawnBloodOrb(sourceEntity, spawnPos)
		-- Check if we're at max capacity
		local currentOrbs = 0
		for _, ent in ipairs(ents.FindByClass("dbd_bloodorb")) do
			if IsValid(ent) then
				currentOrbs = currentOrbs + 1
			end
		end
		
		if currentOrbs >= GetConVar("dbd_bloodorb_maxactive"):GetInt() then
			return nil -- Max orbs reached
		end
		
		-- Check spawn cooldown for this entity
		local entityID = sourceEntity:EntIndex()
		if BloodOrbSpawnCooldowns[entityID] and CurTime() < BloodOrbSpawnCooldowns[entityID] then
			return nil -- Still on cooldown
		end
		
		-- Create the orb
		local orb = ents.Create("dbd_bloodorb")
		if IsValid(orb) then
			orb:SetPos(spawnPos)
			orb:Spawn()
			orb.SourceEntity = sourceEntity
			
			-- Set cooldown for this source entity
			BloodOrbSpawnCooldowns[entityID] = CurTime() + GetConVar("dbd_bloodorb_spawnrate"):GetInt()
			
			return orb
		end
		
		return nil
	end
	
	---
	-- Check if an entity should spawn blood orbs (is below health threshold)
	---
	function ENT:ShouldSpawnOrbs(entity)
		if not IsValid(entity) then return false end
		
		local healthPercent = entity:Health() / entity:GetMaxHealth()
		return healthPercent < GetConVar("dbd_bloodorb_hpthreshold"):GetFloat()
	end
	
	function ENT:OnRemove()
		-- Cleanup
	end
	
	-- Cleanup hook when map changes
	hook.Add("ShutDown", "BloodOrbCleanup", function()
		hook.Remove("Think", "BloodOrbPassiveSpawn")
	end)
end

-- Client-side rendering optimization
if CLIENT then
	function ENT:Think()
		self:NextThink(CurTime() + 0.1)
		return true
	end
	
	function ENT:Draw()
		-- Check distance to local player for render range
		local localPlayer = LocalPlayer()
		if not IsValid(localPlayer) then return end
		
		local distance = localPlayer:GetPos():Distance(self:GetPos())
		if distance > GetConVar("dbd_bloodorb_renderrange"):GetInt() then
			return -- Don't render if too far
		end
		
		-- Draw the entity normally
		self:DrawModel()
	end
end
