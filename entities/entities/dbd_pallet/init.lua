AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()

	self:AddRelationship("name D_HT 1")
	self:SetMaxHealth(self.SpawnHealth)
	self:SetHealth(self.SpawnHealth)
	self:AddFlags(FL_NOTARGET)
	self:SetSolid(SOLID_BBOX)
	self:SetModel("models/dbd/interactable_objects/pallet/pallet_ref.mdl")
	self:SetCollisionBounds(self.CollisionBounds.mins, self.CollisionBounds.maxs)
	self:SetSequence(self:LookupSequence("IdleStand"))

	hook.Add("PlayerUse", "dbd_pallet_"..self:EntIndex().."_use", function(ply, ent)
		if IsValid(ply) and ent == self then self:OnUse(ply) end
	end)

	timer.Simple(0.01, function() if self:IsValid() then
    	self:SetCustomSettings()
    end end)

end

function ENT:SetCustomSettings()
	
	local creator = self:GetCreator()
	local cvarServerSetup = GetConVar("dbd_survivor_server_setup")
	local cvarDamageable = GetConVar("dbd_pallet_damageable")
	local cvarHealth = GetConVar("dbd_pallet_health")
	local cvarDamage = GetConVar("dbd_pallet_damage")
	local cvarPullable = GetConVar("dbd_pallet_pullable")

	if not cvarServerSetup:GetBool() and IsValid(creator) then

		self.SpawnHealth = creator:GetInfoNum("dbd_pallet_health", cvarHealth:GetDefault())
		self:SetMaxHealth(self.SpawnHealth)
		self:SetHealth(self.SpawnHealth)

		self.Damage = creator:GetInfoNum("dbd_pallet_damage", cvarDamage:GetDefault())

		if creator:GetInfoNum("dbd_pallet_damageable", cvarDamageable:GetDefault()) == 0 then
            self.IsDamageable = false
        else
            self.IsDamageable = true
        end

		if creator:GetInfoNum("dbd_pallet_pullable", cvarPullable:GetDefault()) == 0 then
            self.IsPullable = false
        else
            self.IsPullable = true
        end

	else

		self.SpawnHealth = cvarHealth:GetInt()
		self:SetMaxHealth(self.SpawnHealth)
		self:SetHealth(self.SpawnHealth)

		self.Damage = cvarDamage:GetInt()

		self.IsDamageable = cvarDamageable:GetBool()
		self.IsPullable = cvarPullable:GetBool()

	end

end

function ENT:Think()

	-- Dynamic proper collision update
    if self.IsDropped then
        self:SetCollisionBounds(self:GetRotatedAABB(self.DroppedCollisionBounds.mins, self.DroppedCollisionBounds.maxs))
    else
        self:SetCollisionBounds(self.CollisionBounds.mins, self.CollisionBounds.maxs)
    end

end

function ENT:OnUse(ply)

	if not self.IsDropped then
		if not self.IsPullable then hook.Remove("PlayerUse", "dbd_pallet_"..self:EntIndex().."_use") end
		self:Drop(ply)
	elseif self.IsBreakable then
		self:PullUp()
	end

end

function ENT:OnRemove()
	hook.Remove("PlayerUse", "dbd_pallet_"..self:EntIndex().."_use")
end

function ENT:Drop(inflictor)

	local filter = RecipientFilter()
	filter:AddAllPlayers()

	if self.SoundMove ~= NULL then
		self:StopSound(self.SoundMove)
		self.SoundMove = NULL
	end

	self.SoundMove = self.SoundsLand[math.random(#self.SoundsLand)]
	timer.Simple(0.33, function()
		if not IsValid(self) then return end
		self:EmitSound(self.SoundMove, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)
	end)

	local seqid, duration = self:LookupSequence("FallOnGround")
	self.IsDropped = true
	self.Dropper = inflictor
	self:ResetSequenceInfo()
	self:SetSequence(seqid)
	self:SetCycle(0)
	self:InfluenceEntities(inflictor)
	timer.Simple(duration, function()
		if IsValid(self) then
			self.IsBreakable = true
			if self.IsDamageable then self:RemoveFlags(FL_NOTARGET) end
			self:SetSequence(self:LookupSequence("IdleOnGround"))
		end
	end)

end

function ENT:InfluenceEntities(inflictor)

	-- Find Entities
	local pos = self:GetPos()
	local mins, maxs = self:GetRotatedAABB(self.DropHitBox.mins, self.DropHitBox.maxs)
	mins:Add(pos)
	maxs:Add(pos)
	
	local sideRT = pos + self:GetRight() * 20
	local sideLT = pos + self:GetRight() * -20
	local victims = ents.FindInBox(mins, maxs)

	debugoverlay.Text(sideRT, "Right Side!", 5, false)
	debugoverlay.Text(sideLT, "Left Side!", 5, false)
	debugoverlay.Text(mins, "mins", 5, false)
	debugoverlay.Text(maxs, "maxs", 5, false)
	debugoverlay.Box(vector_origin, mins, maxs, 3, Color(255, 128, 0, 128))

	local hit = false
	local dispositions = {
		[D_LI] = true,
		[D_NU] = true,
	}

	for k, victim in ipairs(victims) do
		
		if victim == self then continue end

		local victimPos = victim:GetPos()
		if victim:IsPlayer() or victim:IsNPC() or victim:IsNextBot() or victim:GetClass() == "prop_physics" then

			-- Check if victim is friend
			local isFriend = false
			if victim:IsNPC() or victim:IsNextBot() and victim.IsDrGNextbot then isFriend = dispositions[victim:Disposition(inflictor)] end

			-- Push Entities
			local mins, maxs = self:GetRotatedAABB(self.DroppedCollisionBounds.mins, self.DroppedCollisionBounds.maxs)

			-- Local normal, push direction
			local pushDir = (victimPos:DistToSqr(sideRT) <= victimPos:DistToSqr(sideLT)) and self:GetRight() or -self:GetRight()
			pushDir:Normalize()

			-- Pallet's AABB thickness
			local verts = {
				Vector(mins.x, mins.y, mins.z),
				Vector(mins.x, mins.y, maxs.z),
				Vector(mins.x, maxs.y, mins.z),
				Vector(mins.x, maxs.y, maxs.z),
				Vector(maxs.x, mins.y, mins.z),
				Vector(maxs.x, mins.y, maxs.z),
				Vector(maxs.x, maxs.y, mins.z),
				Vector(maxs.x, maxs.y, maxs.z),
			}

			local minProj, maxProj
			for i, v in ipairs(verts) do
				local proj = v:Dot(pushDir)
				if i == 1 or proj < minProj then minProj = proj end
				if i == 1 or proj > maxProj then maxProj = proj end
			end

			local boardHalfThickness = (maxProj - minProj) * 0.5

			local margin = 26
			local basePush  = DBD_RANGE_METER

			local neededPush = boardHalfThickness + margin
			local pushDist = math.max(basePush, neededPush)


			-- Getting the victims bounds
			local hullMins, hullMaxs = victim:GetCollisionBounds()
			local mask = MASK_SOLID
			if victim:IsPlayer() then mask = MASK_PLAYERSOLID end
			if victim:IsNPC() or victim:IsNextBot() then mask = MASK_NPCSOLID end

			local traceData = {}
			traceData.start  = victimPos
			traceData.endpos = victimPos + pushDir * pushDist
			traceData.mins   = hullMins
			traceData.maxs   = hullMaxs
			traceData.mask   = mask
			traceData.collisiongroup = victim:GetCollisionGroup()
			traceData.filter = { self, victim } -- Checking the obstacles

			local tr = util.TraceHull(traceData)

			-- If there's a wall, place victim near it, not inside
			local safePos = tr.HitPos - pushDir * 1

			-- Margin from the wall
			safePos = safePos - pushDir * 5

			-- Share the height pos
			safePos.z = victimPos.z

			victim:SetVelocity(pushDir * DBD_RANGE_METER)
			victim:SetPos(safePos)

			if victim == inflictor or isFriend then continue end -- Damage only enemies!

			-- Damage Entities
			hit = true
			local dmg = DamageInfo()

			dmg:SetDamage(self.Damage)
			dmg:SetDamageType(DMG_CRUSH)

			if IsValid(self.Dropper) then dmg:SetAttacker(self.Dropper)
			else dmg:SetAttacker(game.GetWorld()) end

			dmg:SetInflictor(self)

			if victimPos:DistToSqr(sideRT) <= victimPos:DistToSqr(sideLT) then dmg:SetDamageForce(self:GetRight() * DBD_RANGE_METER + self:GetUp())
			else dmg:SetDamageForce(self:GetRight() * -DBD_RANGE_METER + self:GetUp()) end

			victim:TakeDamageInfo(dmg)

		end

	end

	if hit then

		if self.SoundHit ~= NULL then
			self:StopSound(self.SoundHit)
			self.SoundHit = NULL
		end

		self.SoundHit = self.SoundsHit[math.random(#self.SoundsHit)]
		self:EmitSound(self.SoundHit, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)

	end

end

function ENT:PullUp()

	local filter = RecipientFilter()
	filter:AddAllPlayers()

	if self.SoundMove ~= NULL then
		self:StopSound(self.SoundMove)
		self.SoundMove = NULL
	end

	self.SoundMove = self.SoundsPullUp[math.random(#self.SoundsPullUp)]
	self:EmitSound(self.SoundMove, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)

	local seqid, duration = self:LookupSequence("PullUp")
	self.IsBreakable = false
	self:AddFlags(FL_NOTARGET)
	self:ResetSequenceInfo()
	self:SetSequence(seqid)
	self:SetCycle(0)
	timer.Simple(duration, function()
		if IsValid(self) then
			self.IsDropped = false
			self:SetSequence(self:LookupSequence("IdleStand"))
		end
	end)

end

function ENT:OnTakeDamage(dmg)

	if not self.IsDamageable or not self.IsBreakable then return end

	if self:Health() - dmg:GetDamage() <= 0 then self:Destroy(dmg:IsDamageType(DMG_DISSOLVE)) return end

	if self.SoundHit ~= NULL then
		self:StopSound(self.SoundHit)
		self.SoundHit = NULL
	end

	self.SoundHit = self.SoundsKick[math.random(#self.SoundsKick)]
	self:EmitSound(self.SoundHit, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)

	self:ResetSequenceInfo()
	self:SetSequence(self:LookupSequence("Destroy"))
	self:SetCycle(0.7)

	self:SetHealth(self:Health() - dmg:GetDamage())

	ParticleEffect("impact_wood_cheap", self:GetPos() + self:GetUp() * 30 + self:GetForward() * 50, Angle(0, 0, 0), nil)

end

function ENT:DoBreak(anim)
	if not anim then anim = "Destroy" end
end

function ENT:Destroy(dissolve)
	local filter = RecipientFilter()
	filter:AddAllPlayers()

	if self.SoundHit ~= NULL then
		self:StopSound(self.SoundHit)
		self.SoundHit = NULL
	end

	self.SoundHit = self.SoundsBreak[math.random(#self.SoundsBreak)]
	self:EmitSound(self.SoundHit, 75, 100, 1, CHAN_BODY, SND_SHOULDPAUSE, 0, filter)

	ParticleEffect("impact_wood_cheap", self:GetPos() + self:GetUp() * 30 + self:GetForward() * 50, Angle(0, 0, 0), nil)
	ParticleEffect("impact_wood", self:GetPos() + self:GetUp() * 15 + self:GetForward() * 50, Angle(0, 0, 0), nil)

	if dissolve then self:Dissolve()  else self:Remove() end
end

function ENT:AABBMinMax()
	return
end