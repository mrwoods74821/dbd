AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Beartrap"


ENT.IsArmed = false
ENT.Triggered = false
ENT.IsDBDItem = true
ENT.TrapCD = 0
ENT.TrapTime = 5
ENT.TrapDistance = 50
ENT.TrapLifeTime = 120
ENT.TrapLifeTimeAdd = 60
ENT.TrapDamage = 25
ENT.TrapVictim = nil
ENT.InactivePickup = false

ENT.GroundCD = 0

function ENT:Initialize()
	self:SetModel("models/dbd/trapper_trap.mdl")
	self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	self:SetHealth(1)
	self:AddFlags(FL_NOTARGET)
	self:SetNWBool('DBDTrapper_InactivePickup', self.InactivePickup == true)
	if self.InactivePickup then
		self:SetSolid(SOLID_BBOX)
		self:SetCollisionBounds(Vector(-18,-18,0),Vector(18,18,8))
		self:SetSequence(0)
		self.IsArmed = false
	else
		self:SetSolid(0)
		self:SetCollisionBounds(Vector(0,0,0),Vector(0,0,0))
		timer.Simple(1,function() if IsValid(self) then 
		self:SetSequence(1)
		self.IsArmed = true end end)
	end
	self:DoTrapTimer()
end
-----------------------------------------------------------
function ENT:Think()
	self:DetectTargetNoOwner()
	self:DetectPlayerNoOwner()
	self:DetectPlayerOwner()
	self:SetRelationshipsNoOwner()
	self:DetectTargetOwner()
	self:TrapVictimCode()
	self:DetectOwnerTrapper()
	self:DetectOwnerPickup()



	if CurTime() > self.GroundCD then
	self.GroundCD = CurTime() + 1

	local trace = util.QuickTrace(self:GetPos() + self:GetUp()*5,self:GetUp()*-50)
		if trace.HitWorld then self:SetPos(trace.HitPos) end
	end
end
-----------------------------------------------------------
function ENT:TrapVictimCode()
	if IsValid(self.TrapVictim) and self.TrapVictim:IsNPC() and self.Triggered == true then
		self.TrapVictim:StopMoving()
	end
	
	-- Continuously lock regular NextBot movement (only while trapped flag is active)
	if IsValid(self.TrapVictim) and self.TrapVictim:IsNextBot() and not self.TrapVictim.IsLambdaPlayer and self.TrapVictim:GetNWBool('dbdtrapper_trapped') then
		if self.TrapVictim.loco then
			self.TrapVictim.loco:SetDesiredSpeed(0)
			self.TrapVictim.loco:SetVelocity(Vector(0, 0, 0))
		end
	end
end
-----------------------------------------------------------
function ENT:TrapPlayerCode(v)
	if v:IsPlayer() then
	local ply = v
	ply:SetNWBool('dbdtrapper_trapped',true)
	timer.Simple(self.TrapTime,function() if IsValid(ply) then
	ply:SetNWBool('dbdtrapper_trapped',false)
	end end)
	end
end
-----------------------------------------------------------
function ENT:TrapNextBotCode(v)
	-- Check for Lambda Players first
	if v:IsNextBot() and v.IsLambdaPlayer then
		local bot = v
		bot:SetNWBool('dbdtrapper_trapped',true)
		bot:NextThink(CurTime() + self.TrapTime)
		timer.Simple(self.TrapTime,function() if IsValid(bot) then 
			bot:SetNWBool('dbdtrapper_trapped',false)
		end end)
	end
	-- Then handle normal NextBots
	if v:IsNextBot() and not v.IsLambdaPlayer then
		local bot = v
		bot:SetNWBool('dbdtrapper_trapped',true)
		
		if bot.loco then
			local originalSpeed = bot.loco:GetDesiredSpeed()
			local originalAccel = bot.loco:GetAcceleration()
			bot.loco:SetDesiredSpeed(0)
			bot.loco:SetVelocity(Vector(0, 0, 0))
			bot.loco:SetAcceleration(0)
			bot.loco:ClearStuck()
			
			timer.Simple(self.TrapTime,function() if IsValid(bot) and bot.loco then 
				bot:SetNWBool('dbdtrapper_trapped',false)
				bot.loco:SetDesiredSpeed(originalSpeed)
				bot.loco:SetAcceleration(originalAccel)
			end end)
		end
	end
end
-----------------------------------------------------------
function ENT:SetRelationshipsNoOwner()
	if !IsValid(self:GetOwner()) then
	
	for k,v in pairs(ents.GetAll()) do 
	local include = { npc_drg_dbdtrapper = true, npc_drg_dbdtrapperteam = true}
	if include[v:GetClass()] then 
	self:AddEntityRelationship( v, D_LI, 99 )
	v:AddEntityRelationship( self, D_LI, 99 )
	end
	end
	end
end
-----------------------------------------------------------
function ENT:TrapNPC(npc)
	if npc:IsNPC() then
	local oldstate = npc:GetNPCState()
	npc:SetNPCState(NPC_STATE_IDLE)
	timer.Simple(self.TrapTime,function() if IsValid(npc) then 
	npc:SetNPCState(oldstate)
	end end)	
	end
end
-----------------------------------------------------------
function ENT:DetectTargetNoOwner()

	if !IsValid(self:GetOwner()) and self.IsArmed == true and self.Triggered == false and CurTime() > self.TrapCD then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TrapDistance)) do 
	
	if v:IsNPC() || v:IsNextBot() then
	
	local disinclude = { npc_drg_dbdtrapper = true, npc_drg_dbdtrapperteam = true, dbd_trappertrap = true}
	
	if !disinclude[v:GetClass()] and v:GetNWInt( "dbd_trapped") == 0 and v.IsDBDItem != true then 
	
	self.TrapCD = CurTime() + 1
	self:TriggerCode(v)
	self:SafeDamage(v, self.TrapDamage)
	self.TrapVictim = v
	self:TrapNextBotCode(v)
	end end
	
	end end

end
-----------------------------------------------------------
function ENT:DetectTargetOwner()

	if IsValid(self:GetOwner()) and self.IsArmed == true and self.Triggered == false and CurTime() > self.TrapCD then

	local Owner = self:GetOwner()
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TrapDistance)) do 
	
	if v:IsNPC() || v:IsNextBot() then
	local disinclude = { npc_drg_dbdtrapper = true, npc_drg_dbdtrapperteam = true, dbd_trappertrap = true}	

	if Owner:IsHostile(v) and v:GetNWInt( "dbd_trapped") == 0 then

	if !disinclude[v:GetClass()] and v.IsDBDItem != true then
	
	self.TrapCD = CurTime() + 1
	self:TriggerCode(v)
	self:SafeDamage(v, self.TrapDamage)
	self.TrapVictim = v
	self:TrapNextBotCode(v)
	self:TrapNPC(v)
	end end
	end
	end end

end
-----------------------------------------------------------
function ENT:DetectPlayerNoOwner()

	if !IsValid(self:GetOwner()) and self.IsArmed == true and self.Triggered == false and CurTime() > self.TrapCD and GetConVarNumber("ai_ignoreplayers") == 0 then

	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TrapDistance)) do 
	
	if v:IsPlayer() and v:GetNWInt( "dbd_trapped") == 0 then
	
	self.TrapCD = CurTime() + 1
	self:TriggerCode(v)
	self:SafeDamage(v, self.TrapDamage)
	self:TrapPlayerCode(v)
	self.TrapVictim = v
	end end
	
	end

end
-----------------------------------------------------------
function ENT:DoTrapTimer()
	if self.InactivePickup == true then return end
	if IsValid(self:GetOwner()) then return end
	-- Only start lifetime expiry if owner allows despawn
	timer.Simple(1,function() if IsValid(self) then
		local owner = self:GetOwner()
		if not IsValid(owner) or (IsValid(owner) and owner.TrapDespawn) then
			timer.Simple(self.TrapLifeTime,function() if IsValid(self) and self.Triggered == false then self:TriggerCode() end end)
		end
	end end)
end

-----------------------------------------------------------
function ENT:DetectOwnerPickup()
	local owner = self:GetOwner()
	if not IsValid(owner) then return end
	-- If owner is possessed by a player, require that player to press IN_ATTACK2 to pick up/reset
	local requireButton = false
	local poss = nil
	if owner.IsPossessed and owner:IsPossessed() then
		poss = owner:GetPossessor()
		if IsValid(poss) then
			requireButton = true
		end
	end

	-- Round-spawned pickup traps are closed/inactive and only add to inventory.
	if self.InactivePickup == true then
		if owner.Inventory and owner.Inventory < owner.MaxTraps and owner:GetPos():Distance(self:GetPos()) <= 75 then
			local aiCanPickup = not requireButton and IsValid(owner.TargetedTrap) and owner.TargetedTrap == self
			local playerCanPickup = requireButton and IsValid(poss) and poss:KeyDown(IN_ATTACK2)
			if aiCanPickup or playerCanPickup then
				owner.Inventory = math.min(owner.MaxTraps, owner.Inventory + 1)
				self:EmitSound("dbd/trapper/pickup.mp3", 75, 100, 1, CHAN_AUTO, 0, 0, 75)
				owner:Custom_PlaySequence("pickup_beartrap")
				if playerCanPickup and owner.DBDFPV_ForcePlayerLook then owner:DBDFPV_ForcePlayerLook(1,true,true) end
				owner.TrapPlaceCD = CurTime() + 1
				if IsValid(owner.TargetedTrap) and owner.TargetedTrap == self then
					owner.TargetedTrap = nil
				end
				self:Remove()
				return
			end
		end
		return
	end

	-- owner can pick up untriggered or disarmed (triggered) traps to re-add to inventory (requires button when possessed)
	if owner.Inventory and owner.Inventory < owner.MaxTraps and owner.PickUpCD <= CurTime() then
		if owner:GetPos():Distance(self:GetPos()) <= 75 then
			-- If trap is armed/untriggered
			if self.Triggered == false and self.IsArmed == true then
				-- AI must be specifically targeting this trap, or player must press button
				local aiCanPickup = not requireButton and IsValid(owner.TargetedTrap) and owner.TargetedTrap == self
				local playerCanPickup = requireButton and IsValid(poss) and poss:KeyDown(IN_ATTACK2)
				
				if aiCanPickup or playerCanPickup then
					owner.Inventory = math.min(owner.MaxTraps, owner.Inventory + 1)
					self:EmitSound("dbd/trapper/pickup.mp3", 75, 100, 1, CHAN_AUTO, 0, 0, 75)
					owner:Custom_PlaySequence("pickup_beartrap")
					if playerCanPickup and owner.DBDFPV_ForcePlayerLook then owner:DBDFPV_ForcePlayerLook(1,true,true) end
					-- short cooldown to prevent immediate re-placement after pickup
					owner.TrapPlaceCD = CurTime() + 1
					-- clear targeted trap reference
					if IsValid(owner.TargetedTrap) and owner.TargetedTrap == self then
						owner.TargetedTrap = nil
					end
					self:Remove()
					return
				end
			end
			-- If trap is disarmed (triggered and not armed) allow pickup as well
			if self.Triggered == true and not self.IsArmed then
				-- AI must be specifically targeting this trap, or player must press button
				local aiCanPickup = not requireButton and IsValid(owner.TargetedTrap) and owner.TargetedTrap == self
				local playerCanPickup = requireButton and IsValid(poss) and poss:KeyDown(IN_ATTACK2)
				
				if aiCanPickup or playerCanPickup then
					owner.Inventory = math.min(owner.MaxTraps, owner.Inventory + 1)
					self:EmitSound("dbd/trapper/pickup.mp3", 75, 100, 1, CHAN_AUTO, 0, 0, 75)
					owner:Custom_PlaySequence("pickup_beartrap")
					if playerCanPickup and owner.DBDFPV_ForcePlayerLook then owner:DBDFPV_ForcePlayerLook(1,true,true) end
					owner.TrapPlaceCD = CurTime() + 1
					-- clear targeted trap reference
					if IsValid(owner.TargetedTrap) and owner.TargetedTrap == self then
						owner.TargetedTrap = nil
					end
					self:Remove()
					return
				end
			end
		end
	end

	-- owner can reset triggered traps (requires RELOAD when possessed)
	if self.Triggered == true then
		if owner:GetPos():Distance(self:GetPos()) <= 75 then
			if not requireButton or (IsValid(poss) and poss:KeyDown(IN_RELOAD)) then
				-- reset trap to armed state
				self.Triggered = false
				self.IsArmed = true
				self:SetNWBool('DBDTrapper_TrapTriggered',false)
				self:SetSequence(1)
				self.TrapCD = CurTime() + owner.SelfTrapCDTime
				owner.SelfTrapCD = CurTime() + owner.SelfTrapCDTime
				-- prevent immediate place after reset
				owner.TrapPlaceCD = CurTime() + 1
				self:EmitSound("dbd/trapper/traparm.mp3", 75, 100, 1, CHAN_AUTO, 0, 0, 75)
				-- play the Trapper's set animation when resetting
				if IsValid(owner) and owner.Custom_PlaySequence then
					owner:Custom_PlaySequence("Settrap", 0.7)
				end
			end
		end
	end
end
-----------------------------------------------------------
function ENT:DetectPlayerOwner()

	if IsValid(self:GetOwner()) and self.IsArmed == true and self.Triggered == false and CurTime() > self.TrapCD and GetConVarNumber("ai_ignoreplayers") == 0 then
	local Owner = self:GetOwner()
	for k,v in pairs(ents.FindInSphere(self:GetPos(),self.TrapDistance)) do 
	
	if v:IsPlayer() and !Owner:IsPossessor(v) and v:GetNWInt( "dbd_trapped") == 0 then
	
	self.TrapCD = CurTime() + 1
	self:TriggerCode(v)
	self:SafeDamage(v, self.TrapDamage)
	self:TrapPlayerCode(v)
	self.TrapVictim = v
	end end
	
	end

end
-----------------------------------------------------------
function ENT:DetectOwnerTrapper()
	if IsValid(self:GetOwner()) and self.IsArmed == true and self.Triggered == false and CurTime() > self.TrapCD then
		local Owner = self:GetOwner()
		
		if Owner:GetClass() == "npc_drg_dbdtrapper" or Owner:GetClass() == "npc_drg_dbdtrapperteam" then
			if Owner.CanSelfTrap and Owner:GetPos():Distance(self:GetPos()) <= self.TrapDistance then
				if !Owner.IsCaughtInTrap and CurTime() > Owner.SelfTrapCD then
					self.TrapCD = CurTime() + Owner.SelfTrapCDTime + 5
					Owner:GetCaughtInTrap(self)
				end
			end
		end
	end
end
-----------------------------------------------------------
function ENT:OnTakeDamage()
	self:TriggerCode()
end
-----------------------------------------------------------
function ENT:AlertOwner(v)
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	Owner:SpotEntity(v)
	end
end
-----------------------------------------------------------
function ENT:TriggerCode(v)
	if self.IsArmed == true then
	self:AlertOwner(v)
	self.TrapCD = CurTime() + 1
	self.Triggered = true
	self:SetNWBool('DBDTrapper_TrapTriggered',true)
	self.IsArmed = false
	self:EmitSound("dbd/trapper/disarm"..math.random(1,2)..".mp3")
	self:EmitSound("dbd/trapper/impact"..math.random(1,3)..".mp3")
	self:SetSequence(2)

	local owner = self:GetOwner()
	-- If owner exists and has despawn enabled, return trap to owner's inventory
	if IsValid(owner) and owner.TrapDespawn then
		if owner.Inventory and owner.Inventory < owner.MaxTraps then
			owner.Inventory = math.min(owner.MaxTraps, owner.Inventory + 1)
		end
		self:Remove()
	else
		-- keep disarmed in world; do not auto-remove
		self.TrapCD = CurTime() + 2
	end
end end
----------------------------------------------------------
function ENT:SafeDamage(target, damage)
	if not IsValid(target) then return end

	local currentHP = target:Health()
	local finalDamage = damage

	if currentHP <= damage then
		finalDamage = math.max(currentHP - 1, 0)
	end

	if finalDamage <= 0 then return end

	if target:IsPlayer() then
		local dmg = DamageInfo()
		dmg:SetDamage(finalDamage*2)
		dmg:SetAttacker(self)
		dmg:SetDamageType(DMG_DIRECT)
		dmg:SetInflictor(self)
		target:TakeDamageInfo(dmg)
	else
		-- Let NPCs / NextBots take real damage
		local dmg = DamageInfo()
		dmg:SetDamage(finalDamage)
		dmg:SetAttacker(self)
		dmg:SetInflictor(self)
		dmg:SetDamageType(DMG_DIRECT)
		dmg:SetDamageForce(Vector(0, 0, 100))
		dmg:SetDamagePosition(target:GetPos() + Vector(0, 0, 40))
		target:TakeDamageInfo(dmg)
	end
end
