-- Custom font for survivor names (bold italic)
surface.CreateFont("DBD_SurvivorName", {
	font = "Trebuchet MS",
	size = 18,
	weight = 700,
	italic = true,
	antialias = true,
})

-- Font for generator/objective count
surface.CreateFont("DBD_GenNumber", {
	font = "Roboto",
	size = 80,
	weight = 300,
	antialias = true,
})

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
}

-- [[ Drawing the custom HUD ]] --
local cvarHUDHookStrikes = DBD_SVR_CVAR_HUD_DISPLAYHOOKSTRIKES
local cvarHUDDownCount = DBD_SVR_CVAR_HUD_DISPLAYDOWNCOUNT
local cvarHUDBotTag = DBD_SVR_CVAR_HUD_DISPLAYBOTTAG
local cvarHUDHealthBar = DBD_SVR_CVAR_HUD_DISPLAYHEALTHBAR
local survivorsHUDs = {}
local nearestSurvivors = {}

local function CheckSurvivorState(surv)
	if !surv:IsValid() then survivorsHUDs[surv] = nil end
	local state = surv:GetNWString("DBD_SurvivorState", "healthy")
	if !survivorsHUDs[surv]["state"] then survivorsHUDs[surv]["state"] = state end
	if survivorsHUDs[surv]["state"] ~= state then survivorsHUDs[surv]["state"] = state return true end
	return false
end

local function GetNearestSurvivors(count)

	if !DrGBase or count <= 0 then return end

	-- Getting player's survivor
	local ply = LocalPlayer()
	if !(ply:DrG_IsPossessing() and ply:DrG_Possessing():GetNWBool("DBD_IsNextbot", false)) then return end
	local plySurvivor = ply:DrG_Possessing()

	if !survivorsHUDs[plySurvivor] and plySurvivor:GetNWBool("DBD_IsSurvivor", false) then survivorsHUDs[plySurvivor] = {effectOpacity = 0} end

	-- Add new survivors
	for i, surv in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do

		if surv == plySurvivor then continue end
		if !survivorsHUDs[surv] then survivorsHUDs[surv] = {effectOpacity = 0} end

	end

	-- Remove non-valid and get nearest survivors
	nearestSurvivors = {}
	for surv, hud in pairs(survivorsHUDs) do
		if !IsValid(surv) then survivorsHUDs[surv] = nil continue end
		if #nearestSurvivors ~= count then
			table.insert(nearestSurvivors, surv)
		else
			for i, nearSurvivor in ipairs(nearestSurvivors) do
				if plySurvivor:GetPos():DistToSqr(nearSurvivor:GetPos()) > plySurvivor:GetPos():DistToSqr(surv:GetPos()) then
					nearestSurvivors[i] = surv
					break
				end
			end
		end
	end

end

-- Grouped function to draw killer specific effects
local function DrawSurvivorEffects(survivor, xPos, yPos, size)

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

local function DrawSurvivorIcon(survivor, offsetX, offsetY)

	if !IsValid(survivor) or !istable(survivorsHUDs[survivor]) then return end

	-- Card opacity system: semi-transparent at rest, fades to full on state change
	survivorsHUDs[survivor]["cardOpacity"] = survivorsHUDs[survivor]["cardOpacity"] or 150
	survivorsHUDs[survivor]["cardOpacityTarget"] = survivorsHUDs[survivor]["cardOpacityTarget"] or 150

	-- Check for state change and flash to full opacity
	if CheckSurvivorState(survivor) then
		survivorsHUDs[survivor]["cardOpacityTarget"] = 255
		-- Reset timer so it stays at full for a few seconds
		survivorsHUDs[survivor]["cardOpacityHoldEnd"] = CurTime() + 3
	end

	-- After hold period, return to semi-transparent
	if survivorsHUDs[survivor]["cardOpacityHoldEnd"] and CurTime() > survivorsHUDs[survivor]["cardOpacityHoldEnd"] then
		survivorsHUDs[survivor]["cardOpacityTarget"] = 150
	end

	-- Smooth lerp toward target
	survivorsHUDs[survivor]["cardOpacity"] = math.Approach(survivorsHUDs[survivor]["cardOpacity"], survivorsHUDs[survivor]["cardOpacityTarget"], 120 * FrameTime())
	local cardAlpha = survivorsHUDs[survivor]["cardOpacity"]
	local faceAlpha = math.min(cardAlpha, 50)
	local barAlpha = 255

	-- Drawing survivor's HUD icon background
	local xPos = ScrW() * 0.01 + offsetX
	local yPos = ScrH() * 0.87 - offsetY
	local size = ScrH() * 0.075

	-- Gradient line above the card (fades at both ends)
	local lineX = ScrW() * 0.025 + offsetX - size * 0.45
	local lineY = yPos - size * 0.35
	local lineW = size * 2
	local segments = math.max(60, math.floor(lineW))
	for i = 0, segments - 1 do
		local segW = lineW / segments
		local t = (i + 0.5) / segments
		local alpha = math.sin(t * math.pi) * (cardAlpha * 0.18)
		surface.SetDrawColor(255, 255, 255, alpha)
		surface.DrawRect(lineX + i * segW, lineY, segW + 1, 3)
	end

	local survivorIconBG = {
		texture = surface.GetTextureID("hud/survivornbs/MI_UI_statusBg"),
		color   = Color(255, 255, 255, cardAlpha * 0.78),
		x = xPos - size * 0.45,
		y = yPos - size * 0.5,
		w = size * 2,
		h = size * 2
	}

	draw.TexturedQuad(survivorIconBG)

	-- Drawing survivor's HUD icon
	local portraitMaterial = survivorIcons[survivor:GetClass()] or survivorIcons[survivor:GetModel()]
	local survivorHealth = survivor:GetNWInt("DBD_SurvivorHealth", survivor:GetMaxHealth())
	local survivorMaxHealth = survivor:GetNWInt("DBD_SurvivorMaxHealth", survivor:GetMaxHealth())
	local survivorState = survivorsHUDs[survivor]["state"] or survivor:GetNWString("DBD_SurvivorState", "healthy")
	local survivorDowns = survivor:GetNWInt("DBD_SurvivorDownCount", 0)
	local survivorDyingTimeDefault = survivor:GetNW2Int("DBD_SurvivorDyingTimeDefault", 240)
	local survivorMoriTreshold = survivor:GetNW2Int("DBD_SurvivorMoriTreshold", 2)

	-- Choose, if we should use the existing portrait of survivor or the legacy icons
	if survivor.PortraitIcon and (survivorState == "healthy" or survivorState == "injured") then
		portraitMaterial = "portraits/"  ..  survivor.PortraitIcon -- Custom survivor portrait
	elseif portraitMaterial == nil or survivorState ~= "healthy" and survivorState ~= "injured" then
		portraitMaterial = defaultIcons[survivorState] -- Default icon
	else
		portraitMaterial = "portraits/"  ..  portraitMaterial -- Survivor portrait
	end

	-- Setup the main used materials
	local healthyEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_healthy"),
		color   = Color(255, 255, 255, survivorsHUDs[survivor]["effectOpacity"]),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local injuredEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_blood_splatter_00"),
		color   = Color(survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"]),
		x = xPos - size * 0.4,
		y = yPos - size * 0.6,
		w = size * 2,
		h = size * 2
	}

	local downedEffect = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_status_change_blood_splatter_01"),
		color   = Color(survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"], survivorsHUDs[survivor]["effectOpacity"]),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local survivorIcon = {
		texture = surface.GetTextureID("hud/survivornbs/"  ..  portraitMaterial),
		color   = Color(255, 255, 255, faceAlpha),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	local injuredOverlay = {
		texture = surface.GetTextureID("hud/survivornbs/status/MI_statusIcon_injuredScratch"),
		color   = Color(255, 255, 255, faceAlpha),
		x = xPos,
		y = yPos,
		w = size,
		h = size
	}

	-- Check if the survvivor's health state has been changed, if so enable splash effect
	if CheckSurvivorState(survivor) then
		survivorsHUDs[survivor]["effectOpacity"] = 255
	end

	-- Killer specific effects
	DrawSurvivorEffects(survivor, xPos, yPos, size)

	if survivorsHUDs[survivor]["effectOpacity"] > 0 and survivorState == "healthy" then
		draw.TexturedQuad(healthyEffect)
	end

	if survivorsHUDs[survivor]["effectOpacity"] > 0 and (survivorState == "injured" or survivorState == "trapped") then
		draw.TexturedQuad(injuredEffect)
	end

	-- Draw the injured splash effect on healthstate change
	if survivorsHUDs[survivor]["effectOpacity"] > 0 and (survivorState == "dying" or survivorState == "dead") then
		if survivorState == "dead" and !survivorsHUDs[survivor]["deathSound"] then
			survivorsHUDs[survivor]["deathSound"] = true
			surface.PlaySound("dbd/sfx_hud_survivor_get_killed_01.ogg")
		end
		draw.TexturedQuad(injuredEffect)
		draw.TexturedQuad(downedEffect)
	end

	-- Fade out of the injured splash effect
	if survivorsHUDs[survivor]["effectOpacity"] > 0 then
		if survivorState == "healthy" then
			survivorsHUDs[survivor]["effectOpacity"] = survivorsHUDs[survivor]["effectOpacity"] - 15
		else
			survivorsHUDs[survivor]["effectOpacity"] = survivorsHUDs[survivor]["effectOpacity"] - 5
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
			color   = Color(255, 255, 255, faceAlpha),
			x = xPos,
			y = yPos,
			w = size,
			h = size
		}

		draw.TexturedQuad(bloodBG)

	end

	-- Drawing the survivor's portrait and the injured overlay
	local portraitAlphaMul = faceAlpha / 255
	surface.SetTexture(surface.GetTextureID("hud/survivornbs/"  ..  portraitMaterial))
	surface.SetDrawColor(255, 255, 255, 255)
	surface.SetAlphaMultiplier(portraitAlphaMul)
	surface.DrawTexturedRect(xPos, yPos, size, size)
	surface.SetAlphaMultiplier(1)
	if survivorState == "injured" and not (
		portraitMaterial == "status/MI_statusIcon_injured" or
		portraitMaterial == "status/MI_statusIcon_trap"
	) then
		surface.SetTexture(surface.GetTextureID("hud/survivornbs/status/MI_statusIcon_injuredScratch"))
		surface.SetDrawColor(255, 255, 255, 255)
		surface.SetAlphaMultiplier(portraitAlphaMul)
		surface.DrawTexturedRect(xPos, yPos, size, size)
		surface.SetAlphaMultiplier(1)
	end

	-- [[ Drawing Survivor Stats ]]
	local name = language.GetPhrase(survivor:GetClass())
	local hookStrikeOffTexture = surface.GetTextureID("hud/survivornbs/MI_hookStrikes_icon_off")
	local hookStrikeOnTexture = surface.GetTextureID("hud/survivornbs/MI_hookStrikes_icon_on")

	if survivor:IsPossessed() then name = survivor:GetPossessor():Nick() end

	-- Draw hook strikes
	if cvarHUDHookStrikes:GetBool() then
		local hookStrike1 = {
			texture = hookStrikeOffTexture,
			color = Color(255, 255, 255, 255),
			x = xPos + size * 0.75,
			y = yPos,
			w = size / 2,
			h = size / 2
		}

		local hookStrike2 = {
			texture = hookStrikeOffTexture,
			color = Color(255, 255, 255, 255),
			x = xPos + size * 0.875,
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
	if cvarHUDBotTag:GetBool() and not survivor:IsPossessed() then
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
	
	-- Draw down count
	local downCountXPos = xPos + size * 0.95
	if cvarHUDHookStrikes:GetBool() then downCountXPos = xPos + size * 1.5 end
	if cvarHUDDownCount:GetBool() and survivorDowns > 0 then
		if ScrW() > 800 and ScrH() > 600 then
			draw.DrawText(survivorDowns, "TargetIDSmall", downCountXPos, yPos + size * 0.15)
		else
			draw.DrawText(survivorDowns, "DefaultFixedDropShadow", downCountXPos, yPos + size * 0.15)
		end
	end

	-- Draw name under portrait, centered on the card
	if ScrW() > 800 and ScrH() > 600 then
		draw.DrawText(name, "DBD_SurvivorName", xPos + size * 0.55, yPos + size * 1.15, Color(255, 255, 255, faceAlpha), TEXT_ALIGN_CENTER)
	else
		draw.DrawText(name, "DBD_SurvivorName", xPos + size * 0.55, yPos + size * 1.15, Color(255, 255, 255, faceAlpha), TEXT_ALIGN_CENTER)
	end

	
	-- Draw bleed out timer
	if cvarHUDHealthBar:GetBool() then
		local bleedColor = Color(255, 0, 0, 255)
		local deepWoundColor = Color(255, 200, 0)
		local bleedTimerBGTexture = surface.GetTextureID("hud/survivornbs/MI_timerBG")
		local bleedTimerBGWidth, bleedTimerBGHeight = surface.GetTextureSize(bleedTimerBGTexture)
		local barWidth = bleedTimerBGWidth * size / 160
		local centerX = xPos + size * 0.55 - barWidth * 0.5
		local bleedTimerBG = {
			texture = bleedTimerBGTexture,
			color = color_white,
			x = centerX,
			y = yPos + size * 1.6,
			w = barWidth,
			h = bleedTimerBGHeight * size / 160
		}

		local bleedTimerFillTexture = surface.GetTextureID("hud/survivornbs/MI_timerFill")
		local bleedTimerFillWidth, bleedTimerFillHeight = surface.GetTextureSize(bleedTimerFillTexture)
		local bleedTimerFill = {
			texture = bleedTimerFillTexture,
			color = color_white,
			x = centerX + barWidth * 0.05,
			y = yPos + size * 1.6,
			w = (bleedTimerFillWidth * size / 160) * 0.90,
			h = bleedTimerFillHeight * size / 160
		}

		if survivorState == "healthy" and survivorHealth < survivorMaxHealth and survivorHealth > math.Round(survivorMaxHealth / 2, 0) then
			-- Health bar
			bleedTimerFill.w = bleedTimerFill.w * ((survivorHealth - math.Round(survivorMaxHealth / 2, 0)) / math.Round(survivorMaxHealth / 2, 0) )
			draw.TexturedQuad(bleedTimerBG)
			draw.TexturedQuad(bleedTimerFill)
		elseif survivorState == "injured" and survivorHealth < math.Round(survivorMaxHealth / 2, 0) then
			-- Deep wound bar
			bleedTimerBG.color = deepWoundColor
			bleedTimerFill.color = deepWoundColor
			bleedTimerFill.w = bleedTimerFill.w * (survivorHealth / math.Round(survivorMaxHealth / 2, 0))
			draw.TexturedQuad(bleedTimerBG)
			draw.TexturedQuad(bleedTimerFill)
		elseif survivorState == "dying" then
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
local function GetButtonTexture(binding)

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

local function DrawButton(binding, xPos, yPos, width, height)

	local texture = GetButtonTexture(binding)
	local x = xPos or 0
	local y = yPos or 0
	local w = width or 64
	local h = height or 64

	local btn = {
		texture = surface.GetTextureID("hud/survivornbs/controls/"..texture),
		color = color_white,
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
		x = xPos,
		y = yPos,
		w = widthFill,
		h = height,
	}

	local progBarFillDebuffTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_fillDebuff"),
		color = defaultColor,
		x = xPos,
		y = yPos,
		w = widthFill,
		h = height,
	}

	local progBarFillBuffTexture = {
		texture = surface.GetTextureID("hud/survivornbs/MI_hud_promptProgressBar_fillItem"),
		color = defaultColor,
		x = xPos,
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
			progBarFillTexture.w = widthFill / 100 * survivorHealprogress
			draw.TexturedQuad(progBarTexture)
			draw.TexturedQuad(progBarFillTexture)
			if survivorHealprogress < survivorRecoverCap then
				draw.DrawText(language.GetPhrase("hud.prompt.action.recover"), "TargetIDSmall", xPos, yPosBarText)
			else
				draw.DrawText(language.GetPhrase("hud.prompt.action.survivor_help_required"), "TargetIDSmall", xPos, yPosBarText)
			end
			return
		elseif survivorAction == "beinghealed" then
			
			if IsValid(survivorHealer) then
				-- Show the heal progress of yourself
				progBarTexture.color = semiTransparentColor
				progBarFillTexture.color = semiTransparentColor
				progBarFillTexture.w = widthFill / 100 * survivorHealprogress
				local healerName = string.upper(language.GetPhrase(survivorHealer:GetClass()))
				if survivorHealer:IsPossessed() then healerName = string.upper(survivorHealer:GetPossessor():Nick()) end
				draw.TexturedQuad(progBarTexture)
				draw.TexturedQuad(progBarFillTexture)
				draw.DrawText(language.GetPhrase("hud.prompt.action.being_healed").." "..healerName, "TargetIDSmall", xPos, yPosBarText)
				return
			end

		end
	end

	-- Action is happening on our objective
	if IsValid(survivorObjective) then
		-- Our objective is survivor
		if survivorObjective:GetNWBool("DBD_IsSurvivor") then
			local teammate = survivorObjective
			local teammateState = teammate:GetNWString("DBD_SurvivorState", "healthy")
			local actions = {
				["idle"] = true,
				["healing"] = true,
				["beinghealed"] = true,
			}

			-- If our teammate is injured
			if actions[teammate:GetNWString("DBD_SurvivorAction", "idle")] and (teammateState == "injured" or teammateState == "dying") then
				-- If we are healing our teammate
				if survivorAction == "healing" then
					-- Show the active heal progress of our teammate
					progBarFillTexture.w = widthFill / 100 * teammate:GetNW2Int("DBD_SurvivorHealProgress", 0)
					draw.TexturedQuad(progBarTexture)
					draw.TexturedQuad(progBarFillTexture)
					DrawButton("+attack", xPos, yPosActionKey)
					draw.DrawText(language.GetPhrase("hud.prompt.action.heal"), "TargetIDSmall", xPos, yPosBarText)
					draw.DrawText(language.GetPhrase("hud.prompt.action.heal"), "TargetID", xPosActionText, yPosActionText)
					return
				elseif survivorAction == "idle" then
					progBarTexture.color = semiTransparentColor
					progBarFillTexture.color = semiTransparentColor
					progBarFillTexture.w = widthFill / 100 * teammate:GetNW2Int("DBD_SurvivorHealProgress", 0)
					draw.TexturedQuad(progBarTexture)
					draw.TexturedQuad(progBarFillTexture)
					DrawButton("+attack", xPos, yPosActionKey)
					draw.DrawText(language.GetPhrase("hud.prompt.action.heal"), "TargetIDSmall", xPos, yPosBarText)
					draw.DrawText(language.GetPhrase("hud.prompt.action.heal"), "TargetID", xPosActionText, yPosActionText)
				end
			end
		end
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
		GetNearestSurvivors(cvarHUDShowCount:GetInt())
	
	end)
	
	hook.Add("PreDrawTranslucentRenderables", "DBD_Survivor_DrawAuras", function(bDrawingDepth, bDrawingSkybox)
		
		local ply = LocalPlayer()
		if not IsValid(ply) then return end
		if not DrGBase then return end
		if DBD_SVR_CVAR_AURA_MODE:GetInt() == 0 then return end
		
		if not ply:DrG_IsPossessing() then return end
		local surv = ply:DrG_Possessing()
		if not IsValid(surv) or not surv:GetNWBool("DBD_IsSurvivor", false) then return end
	
		local survPos = surv:GetPos()
		local aura_mat = Material("models/dbd/shared/MI_AuraSurvivor")
	
		render.SuppressEngineLighting(true)
		render.ModelMaterialOverride(aura_mat)
	
		for _, teammate in ipairs(ents.FindByClass("npc_drg_dbd_s*")) do
			if teammate == surv then continue end
	
			local teammateState = teammate:GetNWString("DBD_SurvivorState", "healthy")
			local teammateAction = teammate:GetNWString("DBD_SurvivorAction", "idle")
	
			if teammateAction == "mori" or teammateAction == "killer" then continue end
	
			local dist = survPos:DistToSqr(teammate:GetPos())
	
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
		if !DrGBase or not ply:DrG_IsPossessing() or cvarHUDShowCount:GetInt() <= 0 then return end
	
		local dbdent = ply:DrG_Possessing()
		if dbdent:GetNWBool("DBD_IsNextbot", false) then
	
			local noHUDActions = {
				["mori"] = true,
			}
	
			-- Don't draw HUD in specific actions
			if (
				noHUDActions[dbdent:GetNWString("DBD_SurvivorAction", "idle")] or
				IsValid(dbdent:GetNWEntity("DBDKiller_ViewCam", nil))
			) then return end
	
			if ply:DrG_Possessing():GetNWBool("DBD_IsSurvivor", false) then
				DrawSurvivorIcon(dbdent, 0, 0)

				-- Generator count indicator (above the line, far left side)
				local sizeLocal = ScrH() * 0.075
				local genSize = sizeLocal
				local lineYLocal = ScrH() * 0.87 - sizeLocal * 0.35
				local genX = ScrW() * 0.03

				-- Generator icon
				local genMat = Material("hud/generator.png")
				surface.SetDrawColor(255, 255, 255, 30)
				surface.SetMaterial(genMat)
				surface.DrawTexturedRect(genX, lineYLocal - genSize * 1.1, genSize, genSize)

				-- Number "5" to the left of the generator icon
				draw.DrawText("5", "DBD_GenNumber", genX, lineYLocal - genSize * 1.05, Color(255, 255, 255, 50), TEXT_ALIGN_RIGHT)
			end
	
			local offsetX = ScrW() * 0.072
			if !dbdent:GetNWBool("DBD_IsSurvivor", false) then offsetX = 0 end

			for i, nearSurvivor in ipairs(nearestSurvivors) do
				if nearSurvivor == dbdent then continue end

				DrawSurvivorIcon(nearSurvivor, offsetX, 0)
				offsetX = offsetX + ScrW() * 0.072

			end
	
		end
	end)
	
	hook.Add("HUDPaint", "DBDNB_Survivor_HUDDrawActionPrompts", function()
		local ply = LocalPlayer()
		if !DrGBase or not ply:DrG_IsPossessing() then return end
	
		local survivor = ply:DrG_Possessing()
		if survivor:GetNWBool("DBD_IsNextbot", false) and survivor:GetNWBool("DBD_IsSurvivor", false) then
			DrawActionPrompts(survivor)
		end
	end)

end)
