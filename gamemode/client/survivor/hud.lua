-- [[ Survivor Names ]] --
DBD_SurvivorNames = {
	["npc_drg_dbd_s01_dwight"] = "Dwight Fairfield",
	["npc_drg_dbd_s02_meg"] = "Meg Thomas",
	["npc_drg_dbd_s03_claudette"] = "Claudette Morel",
	["npc_drg_dbd_s04_jake"] = "Jake Park",
	["npc_drg_dbd_s05_nea"] = "Nea Karlsson",
	["npc_drg_dbd_s09_feng"] = "Feng Min",
}

-- [[ Texture Variables ]] --
local modelFolder = "models/dbd/survivornbs/"
local survivorIcons = {
	[modelFolder.."01dwight_fairfield/dwight_ref.mdl"] = "MI_DF_charSelect_portrait_HUD",
	[modelFolder.."02meg_thomas/meg_ref.mdl"] = "MI_MT_charSelect_portrait_HUD",
	[modelFolder.."03claudette_morel/claudette_ref.mdl"] = "MI_CM_charSelect_portrait_HUD",
	[modelFolder.."04jake_park/jake_ref.mdl"] = "MI_JP_charSelect_portrait_HUD",
	[modelFolder.."05nea_karlsson/nea_ref.mdl"] = "MI_NK_charSelect_portrait_HUD",
	[modelFolder.."06laurie_strode/laurie_ref.mdl"] = "MI_LS_charSelect_portrait_HUD",
	[modelFolder.."07ace_visconti/ace_ref.mdl"] = "MI_AV_charSelect_portrait_HUD",
	[modelFolder.."08bill_overbeck/bill_ref.mdl"] = "MI_BO_charSelect_portrait_HUD",
	[modelFolder.."09feng_min/feng_ref.mdl"] = "MI_FM_charSelect_portrait_HUD",
	[modelFolder.."10david_king/david_ref.mdl"] = "MI_DK_charSelect_portrait_HUD",
	[modelFolder.."11quentin_smith/quentin_ref.mdl"] = "MI_QS_charSelect_portrait_HUD",
	[modelFolder.."12detective_tapp/detective_ref.mdl"] = "MI_FS_charSelect_portrait_HUD",
	[modelFolder.."13kate_denson/kate_ref.mdl"] = "MI_GS_charSelect_portrait_HUD",
	[modelFolder.."14adam_francis/adam_ref.mdl"] = "MI_AF_charSelect_portrait_HUD",
	[modelFolder.."15jeff_johansen/jeff_ref.mdl"] = "MI_KS_charSelect_portrait_HUD",
	[modelFolder.."16jane_romero/jane_ref.mdl"] = "MI_MS_charSelect_portrait_HUD",
	[modelFolder.."17ash_williams/ash_ref.mdl"] = "MI_MS2_charSelect_portrait_HUD",
	[modelFolder.."18steve_harrington/steve_ref.mdl"] = "MI_QM_charSelect_portrait_HUD",
	[modelFolder.."18steve_harrington/jonathan_ref.mdl"] = "MI_QM_Outfit_010_charSelect_portrait_HUD",
	[modelFolder.."19nancy_wheeler/nancy_ref.mdl"] = "MI_QF_charSelect_portrait_HUD",
	[modelFolder.."19nancy_wheeler/nancy_9_4_0_ref.mdl"] = "MI_UI_S19_charSelect_portrait_HUD",
	[modelFolder.."19nancy_wheeler/nancy_9_4_2_ref.mdl"] = "MI_UI_S19_charSelect_portrait_HUD_942",
	[modelFolder.."20yui_kimura/yui_ref.mdl"] = "MI_SS_charSelect_portrait_HUD",
	[modelFolder.."21zarina_kassir/zarina_ref.mdl"] = "MI_US_charSelect_portrait_HUD",
	[modelFolder.."22cheryl_mason/cheryl_ref.mdl"] = "MI_S22_charSelect_portrait_HUD",
	[modelFolder.."22cheryl_mason/lisa_ref.mdl"] = "MI_S22_outfit_006_charSelect_portrait_HUD",
	[modelFolder.."22cheryl_mason/james_ref.mdl"] = "MI_S22_outfit_010_charSelect_portrait_HUD",
	[modelFolder.."22cheryl_mason/cybil_ref.mdl"] = "MI_S22_outfit_008_charSelect_portrait_HUD",
	[modelFolder.."22cheryl_mason/maria_ref.mdl"] = "MI_S22_outfit012_charSelect_portrait_HUD",
	[modelFolder.."23felix_richter/felix_ref.mdl"] = "MI_S23_charSelect_portrait_HUD",
	[modelFolder.."24elodie_rakoto/elodie_ref.mdl"] = "MI_S24_charSelect_portrait_HUD",
	[modelFolder.."25yun-jin_lee/yun-jin_ref.mdl"] = "MI_S25_charSelect_portrait_HUD",
	[modelFolder.."26jill_valentine/jill_ref.mdl"] = "MI_S26_charSelect_portrait_HUD",
	[modelFolder.."26jill_valentine/claire_ref.mdl"] = "MI_S26_outfit02_charSelect_portrait_HUD",
	[modelFolder.."26jill_valentine/sheva_ref.mdl"] = "MI_S26_outfit008_charSelect_portrait_HUD",
	[modelFolder.."27leon_kennedy/leon_ref.mdl"] = "MI_S27_charSelect_portrait_HUD",
	[modelFolder.."27leon_kennedy/chris_ref.mdl"] = "MI_S27_outfit02_charSelect_portrait_HUD",
	[modelFolder.."27leon_kennedy/carlos_ref.mdl"] = "MI_S27_outfit008_charSelect_portrait_HUD",
	[modelFolder.."28mikaela_reid/mikaela_ref.mdl"] = "MI_S28_charSelect_portrait_HUD",
	[modelFolder.."29jonah_vasquez/jonah_ref.mdl"] = "MI_S29_charSelect_portrait_HUD",
	[modelFolder.."30yoichi_asakawa/yoichi_ref.mdl"] = "MI_S30_charSelect_portrait_HUD",
	[modelFolder.."31haddie_kaur/haddie_ref.mdl"] = "MI_S31_charSelect_portrait_HUD",
	[modelFolder.."32ada_wong/ada_ref.mdl"] = "MI_S32_charSelect_portrait_HUD",
	[modelFolder.."33rebecca_chambers/rebecca_ref.mdl"] = "MI_S33_charSelect_portrait_HUD",
	[modelFolder.."34vittorio_toscano/vittorio_ref.mdl"] = "MI_S34_charSelect_portrait_HUD",
	[modelFolder.."35thalita_lyra/thalita_ref.mdl"] = "MI_S35_charSelect_portrait_HUD",
	[modelFolder.."36renato_lyra/renato_ref.mdl"] = "MI_S36_charSelect_portrait_HUD",
	[modelFolder.."36renato_lyra/tubarao_ref.mdl"] = "MI_S36_Outfit_013_charSelect_portrait_HUD",
	[modelFolder.."37gabriel_soma/gabriel_ref.mdl"] = "MI_S37_charSelect_portrait_HUD",
	[modelFolder.."38nicolas_cage/nicolas_ref.mdl"] = "MI_S38_charSelect_portrait_HUD",
	[modelFolder.."39ellen_ripley/ellen_ref.mdl"] = "MI_S39_charSelect_portrait_HUD",
	[modelFolder.."39ellen_ripley/rain_ref.mdl"] = "MI_S39_Outfit_charSelect_portrait_HUD",
	[modelFolder.."40alan_wake/alan_ref.mdl"] = "MI_S40_Outfit_001_charSelect_portrait_HUD",
	[modelFolder.."40alan_wake/saga_ref.mdl"] = "MI_S40_Outfit_006_charSelect_portrait_HUD",
	[modelFolder.."40alan_wake/rose_ref.mdl"] = "MI_S40_Outfit_007_charSelect_portrait_HUD",
	[modelFolder.."41sable_ward/sable_ref.mdl"] = "MI_S41_charSelect_portrait_HUD",
	["npc_drg_dbd_s42_aestri"] = "MI_S42_charSelect_portrait_HUD",
	["npc_drg_dbd_s42_baermar"] = "MI_S42_outfit_002_charSelect_portrait_HUD",
	[modelFolder.."43lara_croft/lara_ref.mdl"] = "MI_S43_charSelect_portrait_HUD",
	[modelFolder.."44trevor_belmont/trevor_ref.mdl"] = "MI_S44_charSelect_portrait_HUD",
	[modelFolder.."45taurie_cain/taurie_ref.mdl"] = "MI_S45_charSelect_portrait_HUD",
	[modelFolder.."46orela_rose/orela_ref.mdl"] = "MI_S46_charSelect_portrait_HUD",
	[modelFolder.."47rick_grimes/rick_ref.mdl"] = "MI_S47_charSelect_portrait_HUD",
	[modelFolder.."48michonne_grimes/michonne_ref.mdl"] = "MI_S48_charSelect_portrait_HUD",
	[modelFolder.."49vee_boonyasak/vee_ref.mdl"] = "MI_S49_charSelect_portrait_HUD",
	[modelFolder.."50dustin_henderson/dustin_ref.mdl"] = "MI_S50_charSelect_portrait_HUD",
	[modelFolder.."51eleven/eleven_ref.mdl"] = "MI_S51_charSelect_portrait_HUD",
	[modelFolder.."52kwon_tae-young/kwon_ref.mdl"] = "MI_S52_charSelect_portrait_HUD",
}

local defaultIcons = {
	["healthy"] = "status/MI_statusIcon_default",
	["injured"] = "status/MI_statusIcon_injured",
	["dying"] = "status/MI_statusIcon_crawling",
	["hooked"] = "status/MI_statusIcon_hook",
	["trapped"] = "status/MI_statusIcon_trap",
	["dead"] = "status/MI_statusIcon_dead",
	["escaped"] = "dbd/interactables/Exit Gates",
}

-- [[ Drawing the custom HUD ]] --
local cvarHUDHookStrikes = DBD_SVR_CVAR_HUD_DISPLAYHOOKSTRIKES
local cvarHUDDownCount = DBD_SVR_CVAR_HUD_DISPLAYDOWNCOUNT
local cvarHUDBotTag = DBD_SVR_CVAR_HUD_DISPLAYBOTTAG
local cvarHUDHealthBar = DBD_SVR_CVAR_HUD_DISPLAYHEALTHBAR
local survivorsHUDs = {}
local nearestSurvivors = {}
surface.CreateFont("DBD_HUDGenCounter", { font = "Roboto Condensed", size = 64, weight = 800, antialias = true })
surface.CreateFont("DBD_HUDHatchOr", { font = "Roboto Condensed", size = 24, weight = 600, antialias = true })
local generatorIconMat = Material("dbd/interactables/Generators.png")
local hatchIconMat = Material("dbd/interactables/Hatches.png")

-- Smoothly animated progress values per-bar. Each entry lerps its displayed
-- value toward the latest target every frame, and resets to a session start
-- value when the bar hasn't been drawn for a moment — so a new session
-- visibly fills up from empty (or winds down from full for cooldowns)
-- instead of snapping in part-full.
local smoothedProgress = {}
local chargeProgress = {}
local PROGRESS_SMOOTH_RATE = 8    -- higher = snappier catch-up
local PROGRESS_SESSION_GAP = 0.2  -- seconds a bar can be hidden before the
                                  -- next draw is treated as a new session
local CHARGE_FALLBACK_RATE = 1

-- Returns a smoothed progress value for `key`, animating toward `target`.
-- Must be called every frame the bar is drawn.
-- Pass `startFull = true` for depletion/cooldown bars so a new session begins
-- at the current target (full) and winds down, rather than filling up from 0.
local function SmoothedProgress(key, target, startFull)
	local now = CurTime()
	local entry = smoothedProgress[key]
	if not entry then
		entry = {}
		smoothedProgress[key] = entry
	end
	-- New session: bar wasn't drawn recently -> start from empty for fill bars,
	-- or from the current target for depletion bars.
	if not entry.lastSeen or (now - entry.lastSeen) > PROGRESS_SESSION_GAP then
		entry.displayed = startFull and target or 0
	-- Target dropped sharply (heal failed / cancelled / restarted) -> snap down
	-- so we don't slowly wind down through a chunk of dead progress.
	elseif target < (entry.displayed or 0) - 2 then
		entry.displayed = target
	end
	entry.target = target
	entry.lastSeen = now
	-- Frame-rate independent exponential approach toward target.
	local t = math.Clamp(FrameTime() * PROGRESS_SMOOTH_RATE, 0, 1)
	entry.displayed = Lerp(t, entry.displayed, target)
	return entry.displayed
end

-- Expose globally so the per-killer HUD files (cl_dbd_killer_convars_*.lua)
-- can smooth their own continuous-fill power/charge bars the same way.
DBD_SmoothedProgress = SmoothedProgress

-- Ability charge bars smooth toward their actual networked charge value. The
-- entity owns real fill/drain rates; the HUD only smooths presentation.
local function ChargeProgress(key, active, targetFraction, committed, fallbackRate)
	local now = CurTime()
	local entry = chargeProgress[key]
	if not entry then
		entry = { displayed = 0, active = false, fillRate = CHARGE_FALLBACK_RATE }
		chargeProgress[key] = entry
	end

	targetFraction = math.Clamp(targetFraction or 0, 0, 1)
	if isnumber(committed) and fallbackRate == nil then
		fallbackRate = committed
		committed = false
	end
	committed = committed == true
	fallbackRate = fallbackRate or CHARGE_FALLBACK_RATE
	local hideNow = committed or (not active and entry.wasFull)

	if active then
		if entry.lastFraction and entry.lastActiveSeen and now > entry.lastActiveSeen then
			local rate = (targetFraction - entry.lastFraction) / (now - entry.lastActiveSeen)
			if rate > 0 then entry.fillRate = Lerp(0.25, entry.fillRate or rate, rate) end
		end
		entry.lastFraction = targetFraction
		entry.lastActiveSeen = now
		local t = math.Clamp(FrameTime() * PROGRESS_SMOOTH_RATE, 0, 1)
		entry.displayed = Lerp(t, entry.displayed or 0, targetFraction)
		if entry.displayed > targetFraction then entry.displayed = targetFraction end
		entry.wasFull = targetFraction >= 0.995
		entry.active = true
	else
		if hideNow then
			entry.displayed = 0
			entry.wasFull = false
		end
		entry.active = false
		entry.lastFraction = nil
		entry.lastActiveSeen = nil
	end

	if hideNow then targetFraction = 0 end

	local t = math.Clamp(FrameTime() * PROGRESS_SMOOTH_RATE, 0, 1)
	entry.displayed = Lerp(t, entry.displayed or 0, targetFraction)
	if active and entry.displayed > targetFraction then entry.displayed = targetFraction end
	if entry.displayed <= 0.001 then entry.displayed = 0 end
	entry.lastSeen = now
	return entry.displayed, (not hideNow) and (active or targetFraction > 0 or entry.displayed > 0)
end

DBD_ChargeProgress = ChargeProgress

local function CheckSurvivorState(hud)
	local surv = hud.entity
	if !IsValid(surv) then
		-- Entity was removed (mori / ragdoll / disconnect). Trigger the same
		-- death transition as a normal bleed-out unless they already escaped.
		if hud["escaped"] then return false end
		if hud["state"] ~= "dead" then
			hud["state"] = "dead"
			return true
		end
		return false
	end
	local state = surv:GetNWString("DBD_SurvivorState", "healthy")
	if !hud["state"] then hud["state"] = state end
	if hud["state"] ~= state then hud["state"] = state return true end
	return false
end

local function CacheSurvivorData(hud)
	local surv = hud.entity
	if !IsValid(surv) then return end
	hud["class"] = surv:GetClass()
	hud["model"] = surv:GetModel()
	hud["portraitIcon"] = surv.PortraitIcon
	hud["health"] = surv:GetNWInt("DBD_SurvivorHealth", surv:GetMaxHealth())
	hud["maxHealth"] = surv:GetNWInt("DBD_SurvivorMaxHealth", surv:GetMaxHealth())
	hud["downs"] = surv:GetNWInt("DBD_SurvivorDownCount", 0)
	hud["moriTreshold"] = surv:GetNW2Int("DBD_SurvivorMoriTreshold", 2)
	hud["dyingTime"] = surv:GetNW2Int("DBD_SurvivorDyingTimeDefault", 240)
	hud["escaped"] = surv:GetNWBool("DBD_Escaped", false)
	local possessed = surv:IsPossessed()
	hud["possessed"] = possessed
	if possessed then hud["possessorName"] = surv:GetPossessor():Nick() end
end

local function GetNearestSurvivors(count)

	if !DrGBase or count <= 0 then return end

	-- Getting player's survivor (nil when spectating)
	local ply = LocalPlayer()
	local plySurvivor = NULL
	if isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
		local possessing = ply:DrG_Possessing()
		if IsValid(possessing) and possessing:GetNWBool("DBD_IsNextbot", false) then
			plySurvivor = possessing
		end
	end

	-- Register player's own survivor
	if IsValid(plySurvivor) and plySurvivor:GetNWBool("DBD_IsSurvivor", false) then
		local key = plySurvivor:GetClass()
		if !survivorsHUDs[key] then survivorsHUDs[key] = {entity = plySurvivor, effectOpacity = 0} end
		survivorsHUDs[key].entity = plySurvivor
		CacheSurvivorData(survivorsHUDs[key])
	end

	-- Add new survivors and cache their data
	for i, surv in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do

		if surv == plySurvivor then continue end
		local key = surv:GetClass()
		if !survivorsHUDs[key] then survivorsHUDs[key] = {entity = surv, effectOpacity = 0} end
		survivorsHUDs[key].entity = surv
		CacheSurvivorData(survivorsHUDs[key])

	end

	-- Build a single stable list of every known survivor (excluding the player's
	-- own, which is drawn separately). Dead/escaped survivors are NOT filtered out
	-- -- they remain in their original slot using their cached portrait/name so the
	-- HUD list never rearranges and dead survivors never disappear.
	local allSurvivors = {}
	for key, hud in pairs(survivorsHUDs) do
		local surv = hud.entity

		-- Skip player's own survivor (drawn separately at the top)
		if IsValid(surv) and surv == plySurvivor then continue end

		if !IsValid(surv) then
			-- Entity removed (bled out / mori / ragdolled). Final state is set
			-- by CheckSurvivorState when the portrait is drawn so the death
			-- transition effect/sound can trigger.
		else
			-- Refresh escape flag.
			hud["escaped"] = surv:GetNWBool("DBD_Escaped", false)
		end

		table.insert(allSurvivors, hud)
	end

	-- Sort once by a stable, unique key (class name). Because class names never
	-- change during a round, every survivor -- alive, dead or escaped -- keeps
	-- the same slot for the entire round regardless of state transitions.
	table.sort(allSurvivors, function(a, b)
		return (a["class"] or "") < (b["class"] or "")
	end)

	-- Cap the list at 'count'. The same survivors are always shown in the same
	-- order; a survivor dying or escaping never bumps another one off the HUD.
	nearestSurvivors = {}
	for i = 1, math.min(count, #allSurvivors) do
		table.insert(nearestSurvivors, allSurvivors[i])
	end

end

-- Grouped function to draw killer specific effects
local function DrawSurvivorEffects(survivor, xPos, yPos, size)
	if !IsValid(survivor) then return end

	-- Full effects
	if survivor:GetNWBool("DBDKnight_Hunted", false) then
		-- Knight's Guard Hunt
		local guardHuntBG = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_UI_KillerEffect_K30_RGB"),
			color   = color_white,
			x = xPos - (size * 1.125 - size),
			y = yPos - (size * 1.125 - size),
			w = size * 1.25,
			h = size * 1.25
		}
		draw.TexturedQuad(guardHuntBG)
	elseif survivor:GetNWBool("DBDNem_Contaminated", false) then
		-- Nemesis' Contamination
		local contaminatedBG = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_status_contaminated_bg"),
			color   = Color(0, 128, 255, 255),
			x = xPos - (size * 1.125 - size),
			y = yPos - (size * 1.125 - size),
			w = size * 1.25,
			h = size * 1.25
		}
		draw.TexturedQuad(contaminatedBG)
	end

	-- Inner effects
	if survivor:GetNWBool("DBDDreamWorld", false) then
		-- Nightmare's Dreamworld
		local dreamworldBG = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_status_sleep_iconpng"),
			color   = color_white,
			x = xPos - (size * 1.125 - size),
			y = yPos - (size * 1.125 - size),
			w = size * 1.25,
			h = size * 1.25
		}
		draw.TexturedQuad(dreamworldBG)
	end

	if survivor:GetNWBool("DBDAxe_Attached", false) then
		-- Animatronic's Axe Blood Splatter
		local fireaxeBlood = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_UI_K40_BloodSplatter"),
			color   = color_white,
			x = xPos - (size * 1.125 - size),
			y = yPos - (size * 1.125 - size),
			w = size * 1.25,
			h = size * 1.25
		}
		draw.TexturedQuad(fireaxeBlood)
	end

	-- Outer effects
	if survivor:GetNWBool("DBDTrail_Tormented", false) then
		-- Executioner's Torment
		local agonyBG = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_statusIcon_agony"),
			color   = color_white,
			x = xPos - (size * 1.125 - size),
			y = yPos - (size * 1.125 - size),
			w = size * 1.25,
			h = size * 1.25
		}
		draw.TexturedQuad(agonyBG)
	end

	if survivor:GetNWBool("DBDAxe_Attached", false) then
		-- Animatronic's Axe
		local fireaxe = {
			texture = surface.GetTextureID("hud/survivornbs/status/MI_UI_K40_Axe"),
			color   = color_white,
			x = xPos - (size * 1.125 - size) - 15,
			y = yPos - (size * 1.125 - size) + 25,
			w = size * 0.75,
			h = size * 0.75
		}
		draw.TexturedQuad(fireaxe)
	end


end

local function DrawSurvivorIcon(hud, offsetX, offsetY)

	if !istable(hud) then return end

	local survivor = hud.entity
	local isValid = IsValid(survivor)

	-- Detect health-state changes (including entity removal from a mori) before
	-- we read the state for the portrait/effects so the transition is immediate.
	if CheckSurvivorState(hud) then
		hud["effectOpacity"] = 255
		-- Start the name red flash (bright red hold + fade), only for damage states
		local newState = hud["state"]
		if newState == "injured" or newState == "dying" or newState == "trapped" then
			hud["nameRedStart"] = CurTime()
		end
	end

	-- Drawing survivor's HUD icon background
	local xPos = ScrW() * 0.025 + offsetX
	local yPos = ScrH() * 0.65 - offsetY
	local size = ScrH() * 0.075

	local survivorIconBG = {
		texture = surface.GetTextureID("hud/survivornbs/MI_UI_statusBg"),
		color   = Color(255, 255, 255, 200),
		x = xPos - size * 0.45,
		y = yPos - size * 0.5,
		w = size * 2,
		h = size * 2
	}

	draw.TexturedQuad(survivorIconBG)

	-- Drawing survivor's HUD icon (use cached data if entity is gone)
	local survClass = isValid and survivor:GetClass() or hud["class"]
	local survModel = isValid and survivor:GetModel() or hud["model"]
	local portraitIcon = isValid and survivor.PortraitIcon or hud["portraitIcon"]
	local portraitMaterial = survivorIcons[survClass] or survivorIcons[survModel]
	local survivorHealth = isValid and survivor:GetNWInt("DBD_SurvivorHealth", survivor:GetMaxHealth()) or (hud["health"] or 0)
	local survivorMaxHealth = isValid and survivor:GetNWInt("DBD_SurvivorMaxHealth", survivor:GetMaxHealth()) or (hud["maxHealth"] or 100)
	local survivorState = isValid and (hud["state"] or survivor:GetNWString("DBD_SurvivorState", "healthy")) or (hud["state"] or "dead")
	local survivorDowns = isValid and survivor:GetNWInt("DBD_SurvivorDownCount", 0) or (hud["downs"] or 0)
	local survivorDyingTimeDefault = isValid and survivor:GetNW2Int("DBD_SurvivorDyingTimeDefault", 240) or (hud["dyingTime"] or 240)
	local survivorMoriTreshold = isValid and survivor:GetNW2Int("DBD_SurvivorMoriTreshold", 2) or (hud["moriTreshold"] or 2)

	-- Choose, if we should use the existing portrait of survivor or the legacy icons
	if portraitIcon and (survivorState == "healthy" or survivorState == "injured") then
		portraitMaterial = "portraits/"  ..  portraitIcon -- Custom survivor portrait
	elseif portraitMaterial == nil or survivorState ~= "healthy" and survivorState ~= "injured" then
		portraitMaterial = defaultIcons[survivorState] -- Default icon
	else
		portraitMaterial = "portraits/"  ..  portraitMaterial -- Survivor portrait
	end

	-- Setup the main used materials
	local healthyEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_healthy"),
		color   = Color(255, 255, 255, hud["effectOpacity"]),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local injuredEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_blood_splatter_00"),
		color   = Color(hud["effectOpacity"], hud["effectOpacity"], hud["effectOpacity"], hud["effectOpacity"]),
		x = xPos - size * 0.4,
		y = yPos - size * 0.6,
		w = size * 2,
		h = size * 2
	}

	local downedEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_blood_splatter_01"),
		color   = Color(hud["effectOpacity"], hud["effectOpacity"], hud["effectOpacity"], hud["effectOpacity"]),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local iconPath = "hud/survivornbs/"  ..  portraitMaterial
	-- Full material paths (e.g. addon content) are used as-is.
	if string.sub(portraitMaterial, 1, 4) == "dbd/" then
		iconPath = portraitMaterial
	end
	local survivorIcon = {
		texture = surface.GetTextureID(iconPath),
		color   = color_white,
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local injuredOverlay = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_statusIcon_injuredScratch"),
		color   = color_white,
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	-- Killer specific effects
	DrawSurvivorEffects(survivor, xPos, yPos, size)

	if hud["effectOpacity"] > 0 and survivorState == "healthy" then
		draw.TexturedQuad(healthyEffect)
	end

	if hud["effectOpacity"] > 0 and (survivorState == "injured" or survivorState == "trapped") then
		draw.TexturedQuad(injuredEffect)
	end

	-- Draw the injured splash effect on healthstate change
	if hud["effectOpacity"] > 0 and (survivorState == "dying" or survivorState == "dead") then
		if survivorState == "dead" and !hud["deathSound"] then
			hud["deathSound"] = true
			surface.PlaySound("dbd/sfx_hud_survivor_get_killed_01.ogg")
		end
		draw.TexturedQuad(injuredEffect)
		draw.TexturedQuad(downedEffect)
	end

	-- Fade out of the injured splash effect
	if hud["effectOpacity"] > 0 then
		if survivorState == "healthy" then
			hud["effectOpacity"] = hud["effectOpacity"] - 15
		else
			hud["effectOpacity"] = hud["effectOpacity"] - 5
		end
	end

	-- Setting the blood texture for background
	local bloodBGMaterial = ""
	if survivorState == "injured" then bloodBGMaterial = "MI_statusIcon_injuredBlood"
	elseif survivorState == "dying" then bloodBGMaterial = "MI_statusIcon_crawlingBlood"
	elseif survivorState == "trapped" then bloodBGMaterial = "MI_statusIcon_trapBlood"
	elseif survivorState == "dead" then bloodBGMaterial = "MI_statusIcon_deadBlood"
	end
	
	if bloodBGMaterial ~= "" then

		local bloodBG = {
			texture = surface.GetTextureID("hud/survivornbs/status/" .. bloodBGMaterial),
			color   = color_white,
			x = xPos,
			y = yPos,
			w = size,
			h = size
		}

		draw.TexturedQuad(bloodBG)

	end

	-- Drawing the survivor's portrait and the injured overlay
	draw.TexturedQuad(survivorIcon)
	if survivorState == "injured" and not (
		portraitMaterial == "status/MI_statusIcon_injured" or
		portraitMaterial == "status/MI_statusIcon_trap"
	) then
		draw.TexturedQuad(injuredOverlay)
	end

	-- [[ Drawing Survivor Stats ]]
	local possessed = isValid and survivor:IsPossessed() or hud["possessed"]
	local possessorName = isValid and possessed and survivor:GetPossessor():Nick() or hud["possessorName"]
	local name
	if possessed and possessorName then
		name = possessorName
	else
		name = DBD_SurvivorNames[survClass] or survClass
	end
	local hookStrikeOffTexture = surface.GetTextureID("hud/survivornbs/MI_hookStrikes_icon_off")
	local hookStrikeOnTexture = surface.GetTextureID("hud/survivornbs/MI_hookStrikes_icon_on")

	-- Draw hook strikes
	if cvarHUDHookStrikes:GetBool() then
		local hookStrike1 = {
			texture = hookStrikeOffTexture,
			color = Color(255, 255, 255, 70),
			x = xPos + size * 1.15,
			y = yPos,
			w = size / 2,
			h = size / 2
		}

		local hookStrike2 = {
			texture = hookStrikeOffTexture,
			color = Color(255, 255, 255, 70),
			x = xPos + size * 1.275,
			y = yPos,
			w = size / 2,
			h = size / 2
		}

		if survivorMoriTreshold ~= 0 then
			if survivorDowns > 0 then hookStrike1.texture = hookStrikeOnTexture end
			if survivorDowns >= survivorMoriTreshold then hookStrike2.texture = hookStrikeOnTexture end
		end

		draw.TexturedQuad(hookStrike1)
		draw.TexturedQuad(hookStrike2)
	end

	-- Draw a bot tag
	if isValid and cvarHUDBotTag:GetBool() and not possessed then
		local botTag = {
			texture = surface.GetTextureID("hud/survivornbs/MI_hud_tagBot"),
			color = color_white,
			x = xPos + size * 2.15,
			y = yPos,
			w = size,
			h = size / 2
		}

		draw.TexturedQuad(botTag)
	end
	
	-- Draw name
	-- Bright red flash on damage state change: hold 1.5s, fade to white over 1s
	local nameAlpha = 70
	local nameColor = Color(255, 255, 255, nameAlpha)
	local redStart = hud["nameRedStart"]
	if redStart then
		local elapsed = CurTime() - redStart
		local holdDur, fadeDur = 1.5, 1.0
		if elapsed < holdDur then
			nameColor = Color(255, 0, 0, nameAlpha)
		elseif elapsed < holdDur + fadeDur then
			local t = (elapsed - holdDur) / fadeDur
			nameColor = Color(255, math.Round(255 * t), math.Round(255 * t), nameAlpha)
		else
			hud["nameRedStart"] = nil
		end
	end
	if ScrW() > 800 and ScrH() > 600 then
		draw.DrawText(name, "TargetID", xPos + size * 1.25, yPos + size * 0.45, nameColor)
	else
		draw.DrawText(name, "TargetIDSmall", xPos + size * 1.25, yPos + size * 0.45, nameColor)
	end

	
	-- Draw bleed out timer
	if cvarHUDHealthBar:GetBool() then
		local bleedColor = Color(255, 0, 0, 255)
		local deepWoundColor = Color(255, 200, 0)
		local bleedTimerBGTexture = surface.GetTextureID("hud/survivornbs/MI_timerBG")
		local bleedTimerBGWidth, bleedTimerBGHeight = surface.GetTextureSize(bleedTimerBGTexture)
		local bleedTimerBG = {
			texture = bleedTimerBGTexture,
			color = color_white,
			x = xPos + size * 1.25,
			y = yPos + size * 0.7,
			w = bleedTimerBGWidth * size / 160,
			h = bleedTimerBGHeight * size / 160
		}
	
		local bleedTimerFillTexture = surface.GetTextureID("hud/survivornbs/MI_timerFill")
		local bleedTimerFillWidth, bleedTimerFillHeight = surface.GetTextureSize(bleedTimerFillTexture)
		local bleedTimerFill = {
			texture = bleedTimerFillTexture,
			color = color_white,
			x = xPos + size * 1.335,
			y = yPos + size * 0.7,
			w = (bleedTimerFillWidth * size / 160) * 0.90,
			h = bleedTimerFillHeight * size / 160
		}

		if survivorState == "dying" then
			-- Bleed out bar
			bleedTimerBG.color = bleedColor
			bleedTimerFill.color = bleedColor
			bleedTimerFill.w = bleedTimerFill.w * (survivorHealth / survivorDyingTimeDefault)
			draw.TexturedQuad(bleedTimerBG)
			draw.TexturedQuad(bleedTimerFill)
		end
	end

end

-- [[ HUD Draw Sections ]]
function DBD_GetButtonTexture(binding)

	local bind = input.LookupBinding(binding)
	local specialBtns = {
		["MOUSE1"] = "MI_inputPromptPC_mouseButtonLeft",
		["MOUSE2"] = "MI_inputPromptPC_mouseButtonRight",
		["MOUSE3"] = "MI_inputPromptPC_mouseButtonWheelDn",
		["MOUSE4"] = "MI_inputPromptPC_mouseButtonWheelUp",
		["MOUSE5"] = "MI_inputPromptPC_mouseButtonWheelUpDown",
		["ESCAPE"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["TAB"] = "MI_inputPromptPC_keyboardRectangle",
		["CAPSLOCK"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["SHIFT"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["CTRL"] = "MI_inputPromptPC_keyboardRectangle",
		["LWIN"] = "MI_inputPromptPC_keyboardRectangle",
		["ALT"] = "MI_inputPromptPC_keyboardRectangle",
		["SPACE"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["RWIN"] = "MI_inputPromptPC_keyboardRectangle",
		["ENTER"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["BACKSPACE"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["INS"] = "MI_inputPromptPC_keyboardRectangle",
		["DEL"] = "MI_inputPromptPC_keyboardRectangle",
		["HOME"] = "MI_inputPromptPC_keyboardRectangle",
		["END"] = "MI_inputPromptPC_keyboardRectangle",
		["PGUP"] = "MI_inputPromptPC_keyboardRectangle",
		["PGDN"] = "MI_inputPromptPC_keyboardRectangle",
		["NUMLOCK"] = "MI_inputPromptPC_keyboardRectangle_Lg",
		["SCROLLLOCK"] = "MI_inputPromptPC_keyboardRectangle_Lg",
	}

	return specialBtns[bind] or "MI_inputPromptPC_keyboardSquare"
end

function DBD_DrawButton(binding, xPos, yPos, width, height, btnColor)

	local texture = DBD_GetButtonTexture(binding)
	local x = xPos or 0
	local y = yPos or 0
	local w = width or 64
	local h = height or 64

	local btn = {
		texture = surface.GetTextureID("hud/survivornbs/controls/"..texture),
		color = btnColor or color_white,
		x = x,
		y = y,
		w = w,
		h = h,
	}

	local btnsWithText = {
		["MI_inputPromptPC_keyboardRectangle_Lg"] = true,
		["MI_inputPromptPC_keyboardRectangle"] = true,
		["MI_inputPromptPC_keyboardSquare"] = true,
	}

	if texture == "MI_inputPromptPC_keyboardRectangle_Lg" then
		btn.w = btn.w * 1.25
		btn.x = btn.x - btn.w * 0.25
	elseif texture == "MI_inputPromptPC_keyboardRectangle" then
		btn.w = btn.w * 1.05 
		btn.x = btn.x - btn.w * 0.05
	end

	draw.TexturedQuad(btn)
	if btnsWithText[texture] then
		local keyName = string.upper(language.GetPhrase(input.LookupBinding(binding)))
		draw.DrawText(keyName, "TargetIDSmall", btn.x + btn.w / 2.1, y + h / 2.8, color_white, TEXT_ALIGN_CENTER)
	end

end

local DBD_InputPromptQueue = {}
local DBD_InputPromptFrame = -1

local function DBD_DrawInputPromptNow(prompt, x, y)
	local halfBtn = prompt.btnSize / 2
	local btnY = y - halfBtn
	if prompt.keyTexture then
		surface.SetTexture(prompt.keyTexture)
		surface.SetDrawColor(prompt.btnColor)
		surface.DrawTexturedRect(x, btnY, prompt.btnSize, prompt.btnSize)
	else
		DBD_DrawButton(prompt.binding, x, btnY, prompt.btnSize, prompt.btnSize, prompt.btnColor)
	end
	draw.DrawText(prompt.text, prompt.font, x + prompt.btnSize + prompt.gap, y - prompt.textH / 2, prompt.textColor, TEXT_ALIGN_LEFT)
end

function DBD_DrawInputPrompt(binding, text, x, y, textColor, font, btnColor, keyTexture, btnSize)
	local frame = FrameNumber()
	if DBD_InputPromptFrame ~= frame then
		DBD_InputPromptFrame = frame
		DBD_InputPromptQueue = {}
	end

	text = string.upper(text)
	textColor = textColor or color_white
	font = font or "TargetID"
	btnColor = btnColor or color_white
	btnSize = btnSize or 64
	local gap = 8
	surface.SetFont(font)
	local textW, textH = surface.GetTextSize(text)
	local totalW = btnSize + gap + textW

	DBD_InputPromptQueue[#DBD_InputPromptQueue + 1] = {
		binding = binding,
		text = text,
		x = x,
		y = y,
		textColor = textColor,
		font = font,
		btnColor = btnColor,
		keyTexture = keyTexture,
		btnSize = btnSize,
		gap = gap,
		textH = textH,
		w = totalW,
	}

	return totalW
end

hook.Add("PostDrawHUD", "DBD_DrawInputPromptRows", function()
	if DBD_InputPromptFrame ~= FrameNumber() or #DBD_InputPromptQueue == 0 then return end

	local rows = {}
	-- Only group prompts that are essentially on the same horizontal line.
	-- The old threshold (~60 px) grouped prompts that were meant to sit on
	-- different rows and averaged their Y, yanking them up/down when other
	-- prompts appeared or disappeared.
	local rowThreshold = 5
	for _, prompt in ipairs(DBD_InputPromptQueue) do
		local row
		for _, candidate in ipairs(rows) do
			if math.abs(candidate.y - prompt.y) <= rowThreshold then
				row = candidate
				break
			end
		end

		if not row then
			row = { y = prompt.y, x = prompt.x, prompts = {} }
			rows[#rows + 1] = row
		end

		row.prompts[#row.prompts + 1] = prompt
		row.y = (row.y * (#row.prompts - 1) + prompt.y) / #row.prompts
		row.x = (row.x * (#row.prompts - 1) + prompt.x) / #row.prompts
	end

	table.sort(rows, function(a, b) return a.y < b.y end)
	for _, row in ipairs(rows) do
		table.sort(row.prompts, function(a, b)
			if a.x == b.x then return a.text < b.text end
			return a.x < b.x
		end)

		local spacing = 28
		local rowW = -spacing
		for _, prompt in ipairs(row.prompts) do
			rowW = rowW + prompt.w + spacing
		end

		local drawX = 24
		if rowW <= ScrW() - 48 then
			drawX = math.Clamp(row.x - rowW / 2, 24, ScrW() - rowW - 24)
		end
		for _, prompt in ipairs(row.prompts) do
			-- Draw each prompt at its own intended Y so adding/removing other
			-- prompts in the same row group cannot pull it up or down.
			-- The row still handles horizontal centering/spacing.
			DBD_DrawInputPromptNow(prompt, drawX, prompt.y)
			drawX = drawX + prompt.w + spacing
		end
	end

	DBD_InputPromptQueue = {}
end)

local function GetPromptText(key, fallback)
	local text = language.GetPhrase(key)
	if text == key then return string.upper(fallback) end
	return string.upper(text)
end

local function DrawHealPrompt(yPosActionKey)
	local actionText = GetPromptText("hud.prompt.action.heal", "HEAL")
	DBD_DrawInputPrompt("+attack", actionText, ScrW() / 2, yPosActionKey)
end

local function DrawCancelPrompt(yPosActionKey)
	local actionText = GetPromptText("hud.prompt.action.cancel", "CANCEL")
	DBD_DrawInputPrompt("+attack", actionText, ScrW() / 2, yPosActionKey)
end

local function DrawGeneratorPrompt(survivor)
	local nearest, ndist
	for _, g in ipairs(ents.FindByClass("sent_dbd_generator")) do
		local d = g:GetPos():DistToSqr(survivor:GetPos())
		if not ndist or d < ndist then ndist = d nearest = g end
	end
	if not nearest or not ndist or ndist >= (110 * 110) then return end

	local yPos = ScrH() / 1.25 + 30
	if nearest.Completed then
		draw.SimpleText("Generator complete", "DBD_HUDSmall", ScrW() / 2, ScrH() * 0.62,
			Color(120, 230, 120), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
		return
	end

	local actionText = GetPromptText("hud.prompt.action.repair", "REPAIR")
	DBD_DrawInputPrompt("+attack", actionText, ScrW() / 2, yPos)
end

local function DrawHatchPrompt(survivor)
	local state = survivor:GetNWString("DBD_SurvivorState", "healthy")
	if state == "dead" or survivor:GetNWBool("DBD_Escaped", false) or survivor:GetNWBool("DBD_EscapingHatch", false) then
		return false
	end

	if not survivor:GetNWBool("DBD_HatchInRange", false) then return false end

	local actionText = GetPromptText("hud.prompt.action.escape_hatch", "ESCAPE THROUGH HATCH")
	-- Draw below the recovery progress bar / help text.
	DBD_DrawInputPrompt("+attack", actionText, ScrW() / 2, ScrH() / 1.25 + 55)
	return true
end

local function DrawKillerHatchPrompt(killer)
	if not killer:GetNWBool("DBD_HatchCloseInRange", false) then return false end

	local actionText = GetPromptText("hud.prompt.action.close_hatch", "CLOSE HATCH")
	DBD_DrawInputPrompt("+attack", actionText, ScrW() / 2, ScrH() / 1.25 + 55)
	return true
end

local function DrawActionPrompts(survivor)

	-- Network Variables
	local survivorAction = survivor:GetNWString("DBD_SurvivorAction", "idle")
	local survivorObjective = survivor:GetNW2Entity("DBD_SurvivorObjective", NULL)

	local survivorHealer = survivor:GetNW2Entity("DBD_SurvivorHealer", NULL)
	local survivorHealprogress = survivor:GetNW2Int("DBD_SurvivorHealProgress", 0)
	local survivorRecoverCap = survivor:GetNW2Int("DBD_SurvivorRecoverCap", 95)

	if survivorAction == "mori" or survivorAction == "dead" then return end

	-- Texture Variables
	local defaultColor = color_white
	local semiTransparentColor = Color(255, 255, 255, 128)
	local multiHealerColor = Color(255, 220, 0, 255)
	local multiHealerColorSemi = Color(255, 220, 0, 128)
	local scale = 0.675
	local width = 512 * scale
	local height = 32 * scale
	local xPos = ScrW() / 2 - width / 2
	local yPos = ScrH() / 1.25
	local yPosBarText = yPos - 20
	local xPosActionText = xPos + 70
	local yPosActionText = yPos + 52
	local yPosActionKey = yPos + 30

	local widthFill = width * 0.865
	local fillXOffset = width * 0.012  -- nudge fill right so its left padding doesn't overlap the empty bar

	local actionIconPaths = {
		["healing"] = "dbd/overlay/Healing.png",
		["beinghealed"] = "dbd/overlay/Healing.png",
		["repairing"] = "dbd/overlay/Repairing.png",
		["chest"] = "dbd/overlay/Skills.png",
		["unhooking"] = "dbd/overlay/Skills.png",
		["sabotaging"] = "dbd/overlay/Sabotaging.png",
		["default"] = "dbd/overlay/Skills.png",
	}
	local cachedMaterials = {}
	local function GetActionIconMaterial(action)
		local path = actionIconPaths[action] or actionIconPaths["default"]
		if not cachedMaterials[path] then
			cachedMaterials[path] = Material(path, "smooth")
		end
		return cachedMaterials[path]
	end
	local function DrawActionIcon(action)
		local iconSize = height * 2.4
		surface.SetMaterial(GetActionIconMaterial(action))
		surface.SetDrawColor(color_white)
		surface.DrawTexturedRect(xPos - iconSize - 12, yPos + (height - iconSize) / 2, iconSize, iconSize)
	end

	local progBarTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_empty"),
		color = defaultColor,
		x = xPos,
		y = yPos,
		w = width,
		h = height,
	}

	local progBarFillTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_fillDefault"),
		color = defaultColor,
		x = xPos + fillXOffset,
		y = yPos,
		w = widthFill,
		h = height,
	}

	local progBarFillDebuffTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_fillDebuff"),
		color = defaultColor,
		x = xPos + fillXOffset,
		y = yPos,
		w = widthFill,
		h = height,
	}

	local progBarFillBuffTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_fillItem"),
		color = defaultColor,
		x = xPos + fillXOffset,
		y = yPos,
		w = widthFill,
		h = height,
	}
	
	-- Action is happening to us
	if survivorAction ~= "idle" then
		if survivorAction == "crawling" then
			-- Show the recovery progress of yourself
			progBarTexture.color = semiTransparentColor
			progBarFillTexture.color = semiTransparentColor
			progBarFillTexture.w = widthFill / 100 * SmoothedProgress("recover:"..survivor:EntIndex(), survivorHealprogress)
			DrawActionIcon("default")
			draw.TexturedQuad(progBarTexture)
			draw.TexturedQuad(progBarFillTexture)
			draw.DrawText(GetPromptText("hud.prompt.action.recover", "RECOVER"), "TargetIDSmall", xPos, yPosBarText)
			if survivorHealprogress >= survivorRecoverCap then
				draw.DrawText(GetPromptText("hud.prompt.action.survivor_help_required", "FIND HELP"), "TargetIDSmall", xPos + width - 24, yPos + height + 4, color_white, TEXT_ALIGN_RIGHT)
			end
			return
		elseif survivorAction == "beinghealed" then
			
			if IsValid(survivorHealer) then
				-- Show the heal progress of yourself
				progBarTexture.color = semiTransparentColor
				progBarFillTexture.color = (survivor:GetNW2Int("DBD_SurvivorHealerCount", 0) > 1) and multiHealerColorSemi or semiTransparentColor
				progBarFillTexture.w = widthFill / 100 * SmoothedProgress("beinghealed:"..survivor:EntIndex(), survivorHealprogress)
			local healerBaseName = DBD_SurvivorNames[survivorHealer:GetClass()] or survivorHealer:GetClass()
			local healerName = string.upper(survivorHealer:IsPossessed() and survivorHealer:GetPossessor():Nick() or healerBaseName)
				DrawActionIcon("beinghealed")
				draw.TexturedQuad(progBarTexture)
				draw.TexturedQuad(progBarFillTexture)
				draw.DrawText(GetPromptText("hud.prompt.action.being_healed", "BEING HEALED BY").." "..healerName, "TargetIDSmall", xPos, yPosBarText)
				return
			end

		end
	end

	-- Healing teammate prompts
	local healRange = DBD_RANGE_METER * 0.75
	local healRangeSqr = healRange * healRange
	local nearestTeammate = nil
	local nearestDist = math.huge
	for _, teammate in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do
		if teammate == survivor then continue end
		if not teammate:GetNWBool("DBD_IsSurvivor", false) then continue end
		local state = teammate:GetNWString("DBD_SurvivorState", "healthy")
		if state ~= "injured" and state ~= "dying" then continue end
		local d = survivor:GetPos():DistToSqr(teammate:GetPos())
		if d < nearestDist and d <= healRangeSqr then
			nearestDist = d
			nearestTeammate = teammate
		end
	end

	-- Active healing: show progress bar + cancel prompt
	if survivorAction == "healing" and IsValid(survivorObjective) and survivorObjective:GetNWBool("DBD_IsSurvivor", false) then
		local teammate = survivorObjective
		progBarFillTexture.color = (teammate:GetNW2Int("DBD_SurvivorHealerCount", 0) > 1) and multiHealerColor or defaultColor
		progBarFillTexture.w = widthFill / 100 * SmoothedProgress("healing:"..teammate:EntIndex(), teammate:GetNW2Int("DBD_SurvivorHealProgress", 0))
		DrawActionIcon("healing")
		draw.TexturedQuad(progBarTexture)
		draw.TexturedQuad(progBarFillTexture)
		DrawCancelPrompt(yPosActionKey)
		return
	end

	-- Idle near injured teammate: show preview bar + heal prompt
	if survivorAction == "idle" and IsValid(nearestTeammate) then
		local teammate = nearestTeammate
		progBarTexture.color = semiTransparentColor
		progBarFillTexture.color = (teammate:GetNW2Int("DBD_SurvivorHealerCount", 0) > 1) and multiHealerColorSemi or semiTransparentColor
		progBarFillTexture.w = widthFill / 100 * SmoothedProgress("healing:"..teammate:EntIndex(), teammate:GetNW2Int("DBD_SurvivorHealProgress", 0))
		DrawActionIcon("healing")
		draw.TexturedQuad(progBarTexture)
		draw.TexturedQuad(progBarFillTexture)
		DrawHealPrompt(yPosActionKey)
	end

	-- Cancellable survivor actions (healing returns early above)
	local cancellableActions = {
		["repairing"] = true,
		["sabotaging"] = true,
		["chest"] = true,
		["unhooking"] = true,
	}
	if cancellableActions[survivorAction] then
		DrawCancelPrompt(yPosActionKey)
	end

end

local cvarHUDShowCount = DBD_SVR_CVAR_HUD_DISPLAYCOUNT

-- [[ Hiding the default HUD ]] --
local hide = {
	["CHudHealth"] = true,
	["CHudBattery"] = true,
	["CHudCrosshair"] = true
}

timer.Simple(0.25, function()

	-- Adding some killicons for the DBD entities
    local killiconColor = Color(255, 80, 0, 255)
    killicon.Add("dbd_pallet", "hud/killicons/dbd/MI_DBD_pallet_icon", killiconColor)

	hook.Add("Tick", "DBDNB_Survivor_HUDCalculate", function()
	
		if !DrGBase then return end
		if DBD_CL_STATE == ROUND_WAITING and next(survivorsHUDs) ~= nil then
			survivorsHUDs = {}
			nearestSurvivors = {}
			smoothedProgress = {}
			chargeProgress = {}
		end
		GetNearestSurvivors(cvarHUDShowCount:GetInt())
	
	end)
	
	hook.Add("PreDrawTranslucentRenderables", "DBD_Survivor_DrawAuras", function(bDrawingDepth, bDrawingSkybox)
		
		local ply = LocalPlayer()
		if not IsValid(ply) then return end
		if not DrGBase then return end
		
		if not ply:DrG_IsPossessing() then return end
		local bot = ply:DrG_Possessing()
		if not IsValid(bot) or not bot:GetNWBool("DBD_IsNextbot", false) then return end
		local isSurvivor = bot:GetNWBool("DBD_IsSurvivor", false)
	
		local botPos = bot:GetPos()
		local aura_mat = Material("models/dbd/shared/MI_AuraSurvivor")
	
		render.SuppressEngineLighting(true)
		render.ModelMaterialOverride(aura_mat)

		if not isSurvivor or DBD_SVR_CVAR_AURA_MODE:GetInt() == 0 then
			render.SetLightingMode(0)
			render.SetColorModulation(1, 1, 1)
			render.ModelMaterialOverride(nil)
			render.SuppressEngineLighting(false)
			return
		end
	
		for _, teammate in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do
			if teammate == bot then continue end

			local teammateState = teammate:GetNWString("DBD_SurvivorState", "healthy")
			local teammateAction = teammate:GetNWString("DBD_SurvivorAction", "idle")

			if teammateAction == "mori" or teammateAction == "killer" then continue end

			local dist = botPos:DistToSqr(teammate:GetPos())

			local minDist = 150 * 150
			local fadeStart = (DBD_RANGE_METER * 4) ^ 2
			local fadeEnd = (DBD_RANGE_METER * 16) ^ 2

			local alpha = 0
			alpha = Lerp((dist - fadeStart) / (fadeEnd - fadeStart), 0, 0.999)
			render.SetLightingMode(2)
			render.SetBlend(alpha)
			
			if teammateState == "dying" or teammateState == "trapped" then
				if dist >= minDist and alpha > 0 then
					local color = string.ToColor(DBD_SVR_CVAR_AURA_COLOR_DOWNED:GetString().." 255")
					render.SetColorModulation(color.r / 255, color.g / 255, color.b / 255)
					teammate:DrawModel()
				end
			elseif DBD_SVR_CVAR_AURA_MODE:GetInt() > 1 and teammateState == "injured" then
				if dist >= minDist and alpha > 0 then
					local color = string.ToColor(DBD_SVR_CVAR_AURA_COLOR_INJURED:GetString().." 255")
					render.SetColorModulation(color.r / 255, color.g / 255, color.b / 255)
					teammate:DrawModel()
				end
			elseif DBD_SVR_CVAR_AURA_MODE:GetInt() > 2 and teammateState == "healthy" then
				if dist >= minDist and alpha > 0 then
					local color = string.ToColor(DBD_SVR_CVAR_AURA_COLOR_HEALTHY:GetString().." 255")
					render.SetColorModulation(color.r / 255, color.g / 255, color.b / 255)
					teammate:DrawModel()
				end
			end

		end

		render.SetLightingMode(0)
		render.SetColorModulation(1, 1, 1)
		render.ModelMaterialOverride(nil)
		render.SuppressEngineLighting(false)
	
	end)

	hook.Add("HUDShouldDraw", "DBDNB_Survivor_HideHUDPos", function(name)

		local ply = LocalPlayer()

		if !DrGBase then return end

		local surv = ply:DrG_Possessing()

		if (
			hide[name] and
			DrGBase and
			ply:DrG_IsPossessing() and
			surv:GetNWBool("DBD_IsNextbot", false) and
			surv:GetNWBool("DBD_IsSurvivor", false)
		) then
			return false
		end

	end)

	hook.Add("HUDPaint", "DBDNB_Survivor_HUDDrawPortraits", function()
		local ply = LocalPlayer()
		if !DrGBase or cvarHUDShowCount:GetInt() <= 0 then return end

		-- dbdent is nil when spectating (dead/escaped) — still draw the list
		local dbdent = NULL
		if isfunction(ply.DrG_IsPossessing) and ply:DrG_IsPossessing() then
			dbdent = ply:DrG_Possessing()
		end

		local isSurvivor = IsValid(dbdent) and dbdent:GetNWBool("DBD_IsNextbot", false) and dbdent:GetNWBool("DBD_IsSurvivor", false)

		-- Don't draw HUD during mori or killer view-cam
		if IsValid(dbdent) and dbdent:GetNWBool("DBD_IsNextbot", false) then
			local noHUDActions = { ["mori"] = true }
			if noHUDActions[dbdent:GetNWString("DBD_SurvivorAction", "idle")] or
			   IsValid(dbdent:GetNWEntity("DBDKiller_ViewCam", nil)) then return end
		end

		-- Draw player's own portrait (only when possessing a survivor)
		if isSurvivor then
			local plyHud = survivorsHUDs[dbdent:GetClass()]
			if plyHud then DrawSurvivorIcon(plyHud, 0, 0) end
		end

		local offsetY = ScrH() * 0.09
		if not isSurvivor then offsetY = 0 end

		for i, hud in ipairs(nearestSurvivors) do
			if IsValid(hud.entity) and hud.entity == dbdent then continue end

			DrawSurvivorIcon(hud, 0, offsetY)
			offsetY = offsetY + ScrH() * 0.09
		end

		-- Thin white divider line under the survivor list
		if isSurvivor or #nearestSurvivors > 0 then
			local divX = ScrW() * 0.025
			local divY = ScrH() * 0.65 + ScrH() * 0.075 + ScrH() * 0.11
			local divW = ScrH() * 0.3

			-- Generator counter icon + remaining count (above the divider)
			local genIconSize = ScrH() * 0.075
			local genGap = ScrH() * 0.01
			local genIconY = divY - genGap - genIconSize
			local gensRemaining = 5
			local hudAlpha = 70

			draw.SimpleText(gensRemaining, "DBD_HUDGenCounter",
				divX + genIconSize * 0.7 - ScrH() * 0.008, genIconY + genIconSize / 2,
				Color(255, 255, 255, hudAlpha), TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

			surface.SetDrawColor(255, 255, 255, hudAlpha)
			surface.SetMaterial(generatorIconMat)
			surface.DrawTexturedRect(divX + genIconSize * 0.7, genIconY, genIconSize, genIconSize)

			-- If the hatch is open, show "OR <hatch icon>" next to the generator counter.
			local hatchAvailable = false
			for _, h in ipairs(ents.FindByClass("dbd_hatch")) do
				if IsValid(h) and h:GetOpen() and not h:GetClosed() then
					hatchAvailable = true
					break
				end
			end

			if hatchAvailable then
				local orFont = "DBD_HUDHatchOr"
				local rightX = divX + genIconSize * 0.7 + genIconSize + genGap
				local orY = genIconY + genIconSize / 2 + 4
				draw.SimpleText("OR", orFont,
					rightX, orY,
					Color(255, 255, 255, hudAlpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

				surface.SetFont(orFont)
				local orW = surface.GetTextSize("OR")
				surface.SetDrawColor(255, 255, 255, hudAlpha)
				surface.SetMaterial(hatchIconMat)
				surface.DrawTexturedRect(rightX + orW + genGap, genIconY, genIconSize, genIconSize)
			end

			surface.SetDrawColor(255, 255, 255, hudAlpha)
			surface.DrawRect(divX, divY, divW, 1)
		end
	end)
	
	hook.Add("HUDPaint", "DBDNB_Survivor_HUDDrawActionPrompts", function()
		local ply = LocalPlayer()
		if !DrGBase or not ply:DrG_IsPossessing() then return end
	
		local bot = ply:DrG_Possessing()
		if not bot:GetNWBool("DBD_IsNextbot", false) then return end

		if bot:GetNWBool("DBD_IsSurvivor", false) then
			DrawActionPrompts(bot)
			if not DrawHatchPrompt(bot) then
				DrawGeneratorPrompt(bot)
			end
		else
			DrawKillerHatchPrompt(bot)
		end
	end)

end)
