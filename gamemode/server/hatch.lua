-- Hatch spawn / monitor logic
DBD_HATCH_ENT = DBD_HATCH_ENT or NULL
DBD_HATCH_CLOSED = DBD_HATCH_CLOSED or false

local HATCH_MODEL = "models/dbd/interactable_objects/hatch/hatch_ref.mdl"
local HATCH_RADIUS = 36
local HATCH_HEIGHT = 8
local HATCH_MIN_NAV_SIZE = 120
local HATCH_MAX_SLOPE = 0.995 -- ~6 degrees
local HATCH_HEIGHT_TOL = 2
local HATCH_SOUND_LEVEL = 65
local HATCH_ESCAPE_DIST = 80
local HATCH_CLOSE_DIST = 90
local HATCH_INTERACT_COOLDOWN = 1

-- Hardcoded hatch spawn positions per map.
-- Priority: these positions > automatic outdoor finder.
-- Add positions here as { pos = Vector(x, y, z), ang = Angle(0, yaw, 0) }.
DBD_MAP_HATCH_POSITIONS = DBD_MAP_HATCH_POSITIONS or {}

DBD_MAP_HATCH_POSITIONS["dbd_macmillanestates"] = {
	{ pos = Vector(-578.318604, 3839.994629, 8.031250),    ang = Angle(0, 0, 0) },
	{ pos = Vector(-3947.089600, 1541.165771, 8.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(-3953.656738, -314.306854, 8.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(-3141.033447, -2556.562500, 136.003098), ang = Angle(0, 0, 0) },
	{ pos = Vector(-2354.940186, -1776.620483, 8.031250),  ang = Angle(0, 0, 0) },
	{ pos = Vector(-480.493652, -1457.294678, 8.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(1376.516235, -970.618591, 8.031250),    ang = Angle(0, 0, 0) },
	{ pos = Vector(3770.756836, -1621.543579, 8.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(2643.448975, 420.827789, 8.031250),     ang = Angle(0, 0, 0) },
	{ pos = Vector(134.172592, 788.300720, 8.031250),      ang = Angle(0, 0, 0) },
}

DBD_MAP_HATCH_POSITIONS["dbd_autohavenwreckers"] = {
	{ pos = Vector(1523.016968, -4236.583496, 72.031250),  ang = Angle(0, 0, 0) },
	{ pos = Vector(-339.731781, -396.457550, 72.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(2327.853516, -617.813232, 72.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(4346.202637, 261.990051, 72.031250),    ang = Angle(0, 0, 0) },
	{ pos = Vector(2754.429199, 1777.739868, 72.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(0.371614, 836.839233, 72.031250),       ang = Angle(0, 0, 0) },
	{ pos = Vector(-704.874329, 2819.928711, 72.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(-290.232971, 5018.464355, 72.031250),   ang = Angle(0, 0, 0) },
	{ pos = Vector(-2252.218018, 3267.804199, 72.031250),  ang = Angle(0, 0, 0) },
}

local function snapToGround(pos)
	local tr = util.TraceLine({
		start = pos + Vector(0, 0, 64),
		endpos = pos - Vector(0, 0, 128),
		mask = MASK_NPCSOLID,
	})
	if not tr.Hit or tr.HitSky then return nil, nil end
	return tr.HitPos, tr.HitNormal
end

local SAMPLES = {
	Vector( HATCH_RADIUS,  0, 0),
	Vector(-HATCH_RADIUS,  0, 0),
	Vector( 0,  HATCH_RADIUS, 0),
	Vector( 0, -HATCH_RADIUS, 0),
	Vector( HATCH_RADIUS * 0.7,  HATCH_RADIUS * 0.7, 0),
	Vector(-HATCH_RADIUS * 0.7,  HATCH_RADIUS * 0.7, 0),
	Vector( HATCH_RADIUS * 0.7, -HATCH_RADIUS * 0.7, 0),
	Vector(-HATCH_RADIUS * 0.7, -HATCH_RADIUS * 0.7, 0),
}

local function isFlatEnough(ground, normal)
	if normal.z < HATCH_MAX_SLOPE then return false end

	for _, off in ipairs(SAMPLES) do
		local s = ground + off
		local tr = util.TraceLine({
			start = s + Vector(0, 0, 16),
			endpos = s - Vector(0, 0, 32),
			mask = MASK_NPCSOLID,
		})
		if not tr.Hit then return false end
		if tr.HitNormal.z < HATCH_MAX_SLOPE then return false end
		if math.abs(tr.HitPos.z - ground.z) > HATCH_HEIGHT_TOL then return false end
	end

	return true
end

local function hasClearance(ground)
	local center = ground + Vector(0, 0, HATCH_HEIGHT / 2 + 2)
	local mins = Vector(-HATCH_RADIUS, -HATCH_RADIUS, 0)
	local maxs = Vector( HATCH_RADIUS,  HATCH_RADIUS, HATCH_HEIGHT)

	local tr = util.TraceHull({
		start = center,
		endpos = center,
		mins = mins,
		maxs = maxs,
		mask = MASK_NPCSOLID,
	})
	if tr.Hit then return false end

	local boxMin = ground + Vector(-HATCH_RADIUS, -HATCH_RADIUS, 1)
	local boxMax = ground + Vector( HATCH_RADIUS,  HATCH_RADIUS, HATCH_HEIGHT + 2)

	for _, ent in ipairs(ents.FindInBox(boxMin, boxMax)) do
		if not IsValid(ent) then continue end
		if ent == game.GetWorld() then continue end
		if ent:GetClass() == "dbd_hatch" then continue end
		if ent:IsPlayer() then continue end
		if DBD_NPC_ROLE and DBD_NPC_ROLE[ent] then continue end
		if ent:GetSolid() == SOLID_NONE then continue end
		return false
	end

	return true
end

local OUTDOOR_SAMPLES = {
	Vector( 0,  0, 64),
	Vector( HATCH_RADIUS,  0, 64),
	Vector(-HATCH_RADIUS,  0, 64),
	Vector( 0,  HATCH_RADIUS, 64),
	Vector( 0, -HATCH_RADIUS, 64),
}

local function isOutdoors(ground)
	local skyHits = 0
	for _, off in ipairs(OUTDOOR_SAMPLES) do
		local s = ground + off
		local tr = util.TraceLine({
			start = s,
			endpos = s + Vector(0, 0, 16384),
			mask = MASK_SOLID_BRUSHONLY,
		})
		if tr.HitSky then skyHits = skyHits + 1 end
	end
	return skyHits >= 3
end

function DBD_ValidateHatchPos(pos)
	local ground, normal = snapToGround(pos)
	if not ground then return false end
	if not isFlatEnough(ground, normal) then return false end
	if not hasClearance(ground) then return false end
	if not isOutdoors(ground) then return false end
	return true, ground
end

function DBD_GetHatchCandidatePool()
	local candidates = {}
	local function add(pos)
		for _, c in ipairs(candidates) do
			if c:DistToSqr(pos) < 100 * 100 then return end
		end
		table.insert(candidates, pos)
	end

	if navmesh.IsLoaded() then
		for _, area in ipairs(navmesh.GetAllNavAreas()) do
			if area:GetSizeX() >= HATCH_MIN_NAV_SIZE and area:GetSizeY() >= HATCH_MIN_NAV_SIZE then
				add(area:GetCenter())
			end
		end
	end

	if #candidates < 50 then
		for _, sp in ipairs(DBD_GetSpawnPoints()) do
			add(sp)
		end
	end

	return candidates
end

function DBD_FindHatchSpawn()
	local pool = DBD_GetHatchCandidatePool()
	local valid = {}

	for _, pos in ipairs(pool) do
		local ok, ground = DBD_ValidateHatchPos(pos)
		if ok then
			table.insert(valid, ground)
		end
	end

	if #valid > 0 then
		return valid[math.random(#valid)]
	end

	-- Fallback: jitter around spawn points
	local spawns = DBD_GetSpawnPoints()
	for _ = 1, 200 do
		local base = spawns[math.random(#spawns)]
		local pos = base + Vector(math.random(-256, 256), math.random(-256, 256), 0)
		local ok, ground = DBD_ValidateHatchPos(pos)
		if ok then return ground end
	end

	return nil
end

-- Returns position and yaw for the hatch spawn.
-- Priority: hardcoded map positions > automatic outdoor finder.
function DBD_GetHatchSpawn()
	local hardcoded = DBD_MAP_HATCH_POSITIONS[game.GetMap()]
	if hardcoded and #hardcoded > 0 then
		local p = hardcoded[math.random(#hardcoded)]
		return p.pos, p.ang.y
	end

	local pos = DBD_FindHatchSpawn()
	if pos then
		return pos, math.random(0, 360)
	end

	return nil, 0
end

function DBD_SpawnHatch()
	if IsValid(DBD_HATCH_ENT) then return end
	if DBD_HATCH_CLOSED then return end

	local pos, yaw = DBD_GetHatchSpawn()
	if not pos then
		if DBD_BroadcastMsg then
			DBD_BroadcastMsg("Could not find an outdoor hatch spawn location.")
		end
		return
	end

	local ang = Angle(0, yaw, 0)

	local hatch = ents.Create("dbd_hatch")
	if not IsValid(hatch) then return end

	hatch:SetAngles(ang)
	hatch:Spawn()
	hatch:SetPos(pos)

	DBD_HATCH_ENT = hatch
end

function DBD_OpenHatch()
	if not IsValid(DBD_HATCH_ENT) then return end
	if DBD_HATCH_ENT:GetOpen() or DBD_HATCH_ENT:GetClosed() then return end
	DBD_HATCH_ENT:Open()
	if DBD_BroadcastMsg then
		DBD_BroadcastMsg("The hatch has opened!")
	end
end

function DBD_RemoveHatch()
	if IsValid(DBD_HATCH_ENT) then
		DBD_HATCH_ENT:Remove()
	end
	DBD_HATCH_ENT = NULL
	DBD_HATCH_CLOSED = false
end

function DBD_CountAliveSurvivors()
	local alive = 0
	if not DBD_NPCS or not DBD_NPCS.survivors then return 0 end
	for _, s in ipairs(DBD_NPCS.survivors) do
		if IsValid(s) and s:Health() > 0 and not s.DBD_Escaped then
			alive = alive + 1
		end
	end
	return alive
end

local FALL_SEQUENCE_NAMES = {"Fall", "Falling", "IdleFall", "Jump", "drop"}

local function findFallSequence(surv)
	for _, name in ipairs(FALL_SEQUENCE_NAMES) do
		local id = surv:LookupSequence(name)
		if id and id > 0 then return id, name end
	end
	return nil, nil
end

function DBD_HatchEscapeSequence(surv, hatch, msg)
	if not IsValid(surv) or not IsValid(hatch) or surv.DBD_EscapingHatch or surv.DBD_Escaped then return end
	surv.DBD_EscapingHatch = true
	surv:SetNWBool("DBD_EscapingHatch", true)

	if surv.SetAIDisabled then surv:SetAIDisabled(true) end
	surv:SetMoveType(MOVETYPE_NONE)
	surv:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
	if surv.EnableGodMode then surv:EnableGodMode() end
	surv:AddEffects(EF_NOINTERP)

	-- Pause the dying bleed-out timer so the survivor doesn't die mid-cutscene.
	if surv.HealthState == "dying" then
		surv.DyingCD = CurTime() + 10
	end

	-- Place the survivor at the top of the hatch model and drop them through it.
	local hatchTop = hatch:LocalToWorld(Vector(0, 0, hatch:OBBMaxs().z)) + Vector(0, 0, 8)
	local hatchBot = hatch:LocalToWorld(Vector(0, 0, hatch:OBBMins().z))
	local startPos = hatchTop
	local endPos = hatchBot - Vector(0, 0, 60)
	surv:SetPos(startPos)
	surv:SetAngles(Angle(0, hatch:GetAngles().y, 0))
	surv:SetLocalVelocity(Vector(0, 0, 0))

	-- Mark this as the final escape if this survivor is the last one alive.
	local wasLastSurvivor = DBD_CountAliveSurvivors() <= 1
	-- Spectate from above the hatch so the closing animation is visible.
	surv.DBD_EscapeSpectatePos = hatch:GetPos() + Vector(0, 0, 80)

	local seq, seqName = findFallSequence(surv)
	if seq then
		surv:ResetSequenceInfo()
		surv:SetSequence(seq)
		surv:SetCycle(0)
		surv.DBD_HatchFallSequence = seqName
		-- Override DrGBase movement animations so the fall animation isn't replaced.
		surv.GesturePrefix = nil
		surv.IdleAnimation = seqName
		surv.WalkAnimation = seqName
		surv.RunAnimation = seqName
		surv.JumpAnimation = seqName
	end

	local duration = 1.2
	local startTime = CurTime()
	local ply = DBD_NPC_PLAYER[surv]
	local thinkName = "DBD_HatchEscape_" .. surv:EntIndex()

	hook.Add("Think", thinkName, function()
		if not IsValid(surv) or not IsValid(hatch) then
			hook.Remove("Think", thinkName)
			return
		end

		local elapsed = CurTime() - startTime
		local t = math.min(elapsed / duration, 1)
		-- Ease-in so the drop accelerates instead of moving at constant speed.
		local eased = t * t
		surv:SetPos(LerpVector(eased, startPos, endPos))
		surv:SetAngles(Angle(0, hatch:GetAngles().y, 0))

		if t >= 1 then
			hook.Remove("Think", thinkName)
			surv:SetPos(endPos)
			surv:RemoveEffects(EF_NOINTERP)

			local function finish()
				if IsValid(surv) then
					surv.DBD_EscapingHatch = nil
					surv:SetNWBool("DBD_EscapingHatch", false)
					surv.DBD_HatchFallSequence = nil
					DBD_EscapeSurvivor(surv, msg)
				end
			end

		if IsValid(ply) then
			ply:ScreenFade(SCREENFADE.OUT + SCREENFADE.STAYOUT, Color(0, 0, 0), 0.3, 0.1)
			-- Wait until the screen is fully black, then cut to spectator mode.
			timer.Simple(0.3, function()
				if IsValid(surv) then finish() end
				-- Purge the black screen after a brief hold.
				timer.Simple(0.1, function()
					if IsValid(ply) then
						ply:ScreenFade(SCREENFADE.PURGE, Color(0, 0, 0), 0, 0)
					end
				end)
				-- Last survivor: slam the hatch shut and end the round.
				if wasLastSurvivor and IsValid(hatch) then
					hatch:Close()
					timer.Simple(1.5, function()
						if DBD_STATE == ROUND_ACTIVE then
							DBD_EndRound(WIN_SURVIVOR)
						end
					end)
				end
			end)
		else
			finish()
			if wasLastSurvivor and IsValid(hatch) then
				hatch:Close()
				if DBD_STATE == ROUND_ACTIVE then
					DBD_EndRound(WIN_SURVIVOR)
				end
			end
		end
		end
	end)
end

function DBD_MonitorHatch()
	if DBD_STATE ~= ROUND_ACTIVE then return end
	if not DBD_NPCS or not DBD_NPCS.survivors then return end

	if not IsValid(DBD_HATCH_ENT) then
		for _, s in ipairs(DBD_NPCS.survivors) do
			if IsValid(s) then s:SetNWBool("DBD_HatchInRange", false) end
		end
		if DBD_CountAliveSurvivors() == 1 then
			DBD_SpawnHatch()
		end
		return
	end

	local hatch = DBD_HATCH_ENT

	-- Auto-open the hatch once only one survivor remains.
	if not hatch:GetOpen() and not hatch:GetClosed() then
		if DBD_CountAliveSurvivors() <= 1 then
			DBD_OpenHatch()
		else
			for _, s in ipairs(DBD_NPCS.survivors) do
				if IsValid(s) then s:SetNWBool("DBD_HatchInRange", false) end
			end
			return
		end
	end

	local hatchOpen = hatch:GetOpen() and not hatch:GetClosed()
	local escapeSqr = HATCH_ESCAPE_DIST * HATCH_ESCAPE_DIST

	for _, s in ipairs(DBD_NPCS.survivors) do
		if not IsValid(s) then continue end

		local canUse = hatchOpen
			and s:Health() > 0
			and not s.DBD_Escaped
			and not s.DBD_EscapingHatch
			and s:IsOnGround()

		local inRange = canUse and s:GetPos():DistToSqr(hatch:GetPos()) <= escapeSqr
		s:SetNWBool("DBD_HatchInRange", inRange)

		if inRange then
			local ply = DBD_NPC_PLAYER[s]
			if not IsValid(ply) then
				DBD_HatchEscapeSequence(s, hatch, "A survivor escaped through the hatch!")
			elseif ply:KeyDown(IN_ATTACK) and (ply.DBD_HatchInteractCD or 0) < CurTime() then
				ply.DBD_HatchInteractCD = CurTime() + HATCH_INTERACT_COOLDOWN
				DBD_HatchEscapeSequence(s, hatch, ply:Nick() .. " escaped through the hatch!")
			end
		end
	end

	-- Possessed killer can close the hatch with +attack.
	local killer = DBD_NPCS.killer
	if IsValid(killer) then
		local closeInRange = hatchOpen and killer:GetPos():DistToSqr(hatch:GetPos()) <= HATCH_CLOSE_DIST * HATCH_CLOSE_DIST
		killer:SetNWBool("DBD_HatchCloseInRange", closeInRange)

		if closeInRange and killer:IsPossessed() then
			local kply = killer:GetPossessor()
			if IsValid(kply) and kply:KeyDown(IN_ATTACK) and (kply.DBD_HatchInteractCD or 0) < CurTime() then
				kply.DBD_HatchInteractCD = CurTime() + HATCH_INTERACT_COOLDOWN
				DBD_KillerCloseHatch(killer, hatch)
			end
		end
	end
end

local KILLER_HATCH_CLOSE_ANIM = {
	["npc_drg_dbdtrapper"] = "Destroy",
	["npc_drg_dbdwraith"] = "destroypallet",
	["npc_drg_dbdhillbilly"] = "Destroy",
}

function DBD_KillerCloseHatch(killer, hatch)
	if not IsValid(killer) or not IsValid(hatch) then return end
	if hatch:GetClosed() then return end
	if killer.DBD_ClosingHatch then return end
	killer.DBD_ClosingHatch = true

	killer:SetNWBool("DBD_HatchCloseInRange", false)
	local faceAng = (hatch:GetPos() - killer:GetPos()):Angle()
	faceAng.p = 0
	faceAng.r = 0
	killer:SetAngles(faceAng)

	if killer.SetAIDisabled then killer:SetAIDisabled(true) end

	local anim = KILLER_HATCH_CLOSE_ANIM[killer:GetClass()] or "Destroy"
	local seq = killer:LookupSequence(anim)
	local dur = 1
	if seq and seq > 0 then
		dur = killer:SequenceDuration(seq)
	end

	if killer.Custom_PlaySequence then
		killer:Custom_PlaySequence(anim, 1)
	end

	-- Force the FPV body model to play the matching sequence so the first-person view animates.
	if IsValid(killer.FPVBase) then
		local fpvSeq = killer.FPVBase:LookupSequence(anim)
		if fpvSeq and fpvSeq > 0 then
			killer.FPVBase:ResetSequence(fpvSeq)
			killer.FPVBase:SetCycle(0)
			killer.FPVBase:SetPlaybackRate(1)
		end
	end

	timer.Simple(0.5, function()
		if IsValid(hatch) and not hatch:GetClosed() then
			hatch:KillerClose()
			DBD_HATCH_CLOSED = true
		end
	end)

	timer.Simple(dur + 0.1, function()
		if IsValid(killer) then
			killer.DBD_ClosingHatch = nil
			if killer.SetAIDisabled then
				killer:SetAIDisabled(false)
			end
		end
	end)
end
