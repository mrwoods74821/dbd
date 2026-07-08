-- Easy access to proper boolean translation
local function GetBooleanPhrase(value)
	local num = tonumber(value)
	if isnumber(num) and num > 0 then return language.GetPhrase("#utilities.dbd_survivors.enabled") end
	return language.GetPhrase("#utilities.dbd_survivors.disabled")
end

-- Spawnmenu Settings
hook.Add("AddToolMenuCategories", "SurvivorsMenuCategory", function()
	spawnmenu.AddToolCategory("DBD Nextbots", "DBDSurvivors", "#spawnmenu.utilities.dbd_survivors")
end)

hook.Add("PopulateToolMenu", "SurvivorsMenuSettings", function()

	spawnmenu.AddToolMenuOption("DBD Nextbots", "DBDSurvivors", "DBDSurvivors_GeneralOptions", "#utilities.dbd_survivors.options", "", "", function(panel)
		panel:Clear()
		panel:SetHeaderHeight(30)

		-- [[ General Settings ]]
		local optionsGeneral = vgui.Create("DForm", panel)
		optionsGeneral:SetLabel("#utilities.dbd_survivors.options_general")
		optionsGeneral:Dock(TOP)

		optionsGeneral:CheckBox("#utilities.dbd_survivors.options.serversetup", "dbd_survivor_server_setup")
		optionsGeneral:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.serversetup_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_SERVERSETUP:GetDefault())
			)
		)

		optionsGeneral:NumSlider("#utilities.dbd_survivors.options.health", "dbd_survivor_health", 1, 10000, 0)
		optionsGeneral:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.health_help"),
				DBD_SVR_CVAR_HEALTH:GetDefault()
			)
		)
		
		optionsGeneral:NumSlider("#utilities.dbd_survivors.options.dyingtime", "dbd_survivor_dying_time", 0, 300, 0)
		optionsGeneral:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.dyingtime_help"),
				DBD_SVR_CVAR_DYINGTIME:GetDefault()
			)
		)

		optionsGeneral:CheckBox("#utilities.dbd_survivors.options.dyingtimereset", "dbd_survivor_dying_time_reset")
		optionsGeneral:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.dyingtimereset_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_DYINGTIMERESET:GetDefault())
			)
		)

		optionsGeneral:Help("")

		-- [[ Speed Settings ]]
		local optionsSpeed = vgui.Create("DForm", panel)
		optionsSpeed:SetLabel("#utilities.dbd_survivors.options_speed")
		optionsSpeed:Dock(TOP)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.speed_run", "dbd_survivor_speed_run", 0, 1000, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.speed_run_help"),
				DBD_SVR_CVAR_SPEEDRUN:GetDefault()
			)
		)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.speed_walk", "dbd_survivor_speed_walk", 0, 1000, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.speed_walk_help"),
				DBD_SVR_CVAR_SPEEDWALK:GetDefault()
			)
		)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.speed_crouch", "dbd_survivor_speed_crouch", 0, 1000, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.speed_crouch_help"),
				DBD_SVR_CVAR_SPEEDCROUCH:GetDefault()
			)
		)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.speed_crawl", "dbd_survivor_speed_crawl", 0, 1000, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.speed_crawl_help"),
				DBD_SVR_CVAR_SPEEDCRAWL:GetDefault()
			)
		)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.speed_acceleration", "dbd_survivor_speed_acceleration", 0, 5000, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.speed_acceleration_help"),
				DBD_SVR_CVAR_SPEEDACCELERATION:GetDefault()
			)
		)

		-- [[ Hit Boost Settings ]]
		optionsSpeed:Help("#utilities.dbd_survivors.options_hitboost")

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.hit_boost_time", "dbd_survivor_hit_boost_time", 0, 30, 2)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hit_boost_time_help"),
				DBD_SVR_CVAR_HITBOOSTTIME:GetDefault()
			)
		)

		optionsSpeed:NumSlider("#utilities.dbd_survivors.options.hit_boost_multiplier", "dbd_survivor_hit_boost_multiplier", 0, 10)
		optionsSpeed:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hit_boost_multiplier_help"),
				DBD_SVR_CVAR_HITBOOSTMULT:GetDefault()
			)
		)

		optionsSpeed:Help("")

		-- [[ Fall Stagger Settings ]]
		local optionsFallStagger = vgui.Create("DForm", panel)
		optionsFallStagger:SetLabel("#utilities.dbd_survivors.options_fallstagger")
		optionsFallStagger:Dock(TOP)

		optionsFallStagger:NumSlider("#utilities.dbd_survivors.options.fall_stagger_min_height", "dbd_survivor_fall_stagger_min_height", 0, 1000, 2)
		optionsFallStagger:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.fall_stagger_min_height_help"),
				DBD_SVR_CVAR_FALLSTAGGERMINHEIGHT:GetDefault()
			)
		)

		optionsFallStagger:NumSlider("#utilities.dbd_survivors.options.fall_stagger_max_height", "dbd_survivor_fall_stagger_max_height", 0, 1000, 2)
		optionsFallStagger:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.fall_stagger_max_height_help"),
				DBD_SVR_CVAR_FALLSTAGGERMAXHEIGHT:GetDefault()
			)
		)
		
		optionsFallStagger:NumSlider("#utilities.dbd_survivors.options.fall_stagger_min_time", "dbd_survivor_fall_stagger_min_time", 0, 10, 2)
		optionsFallStagger:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.fall_stagger_min_time_help"),
				DBD_SVR_CVAR_FALLSTAGGERMINTIME:GetDefault()
			)
		)

		optionsFallStagger:NumSlider("#utilities.dbd_survivors.options.fall_stagger_max_time", "dbd_survivor_fall_stagger_max_time", 0, 10, 2)
		optionsFallStagger:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.fall_stagger_max_time_help"),
				DBD_SVR_CVAR_FALLSTAGGERMAXTIME:GetDefault()
			)
		)

		optionsFallStagger:Help("")

		-- [[ Healing Settings ]]
		local optionsHealing = vgui.Create("DForm", panel)
		optionsHealing:SetLabel("#utilities.dbd_survivors.options_healing")
		optionsHealing:Dock(TOP)

		optionsHealing:CheckBox("#utilities.dbd_survivors.options.healing", "dbd_survivor_healing")
		optionsHealing:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.healing_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_HEALING:GetDefault())
			)
		)

		optionsHealing:NumSlider("#utilities.dbd_survivors.options.healing_rate", "dbd_survivor_healing_rate", 0, 60, 0)
		optionsHealing:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.healing_rate_help"),
				DBD_SVR_CVAR_HEALINGRATE:GetDefault()
			)
		)

		optionsHealing:NumSlider("#utilities.dbd_survivors.options.healers_cap", "dbd_survivor_healers_cap", 0, 4, 0)
		optionsHealing:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.healers_cap_help"),
				DBD_SVR_CVAR_HEALERSCAP:GetDefault()
			)
		)

		optionsHealing:NumSlider("#utilities.dbd_survivors.options.recover_rate", "dbd_survivor_dying_recover_rate", 0, 60, 0)
		optionsHealing:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.recover_rate_help"),
				DBD_SVR_CVAR_DYINGRECOVERRATE:GetDefault()
			)
		)

		optionsHealing:NumSlider("#utilities.dbd_survivors.options.recover_cap", "dbd_survivor_dying_recover_cap", 0, 100, 0)
		optionsHealing:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.recover_cap_help"),
				DBD_SVR_CVAR_DYINGRECOVERCAP:GetDefault()
			)
		)
		
		-- panel:CheckBox("#utilities.dbd_survivors.options.selfcare", "dbd_survivor_selfcare")
		-- panel:ControlHelp("#utilities.dbd_survivors.options.selfcare_help")

		optionsHealing:Help("")

		-- [[ Door Interaction Settings ]]
		local optionsDoors = vgui.Create("DForm", panel)
		optionsDoors:SetLabel("#utilities.dbd_survivors.options_doorinteraction")
		optionsDoors:Dock(TOP)

		optionsDoors:CheckBox("#utilities.dbd_survivors.options.lockdoors", "dbd_survivor_door_lock")
		optionsDoors:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.lockdoors_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_DOORLOCK:GetDefault())
			)
		)

		optionsDoors:CheckBox("#utilities.dbd_survivors.options.unlockdoors", "dbd_survivor_door_unlock")
		optionsDoors:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.unlockdoors_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_DOORUNLOCK:GetDefault())
			)
		)

		optionsDoors:Help("")

		-- [[ Misc Settings ]]
		local optionsMisc = vgui.Create("DForm", panel)
		optionsMisc:SetLabel("#utilities.dbd_survivors.options_misc")
		optionsMisc:Dock(TOP)

		optionsMisc:CheckBox("#utilities.dbd_survivors.options.climbeverything", "dbd_survivor_climb_everything")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.climbeverything_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_CLIMBEVERYTHING:GetDefault())
			)
		)

		optionsMisc:CheckBox("#utilities.dbd_survivors.options.climbladders", "dbd_survivor_climb_ladders")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.climbladders_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_CLIMBLADDERS:GetDefault())
			)
		)

		optionsMisc:CheckBox("#utilities.dbd_survivors.options.canjump", "dbd_survivor_jump_ability")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.canjump_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_JUMPABILITY:GetDefault())
			)
		)

		optionsMisc:NumSlider("#utilities.dbd_survivors.options.jumpheight", "dbd_survivor_jump_height", 1, 525, 0)
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.jumpheight_help"),
				DBD_SVR_CVAR_JUMPHEIGHT:GetDefault()
			)
		)

		optionsMisc:CheckBox("#utilities.dbd_survivors.options.bloodtrail", "dbd_survivor_blood_trail")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.bloodtrail_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_BLOODTRAIL:GetDefault())
			)
		)

		optionsMisc:CheckBox("#utilities.dbd_survivors.options.mori", "dbd_survivor_mori")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.mori_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_MORI:GetDefault())
			)
		)

		optionsMisc:NumSlider("#utilities.dbd_survivors.options.mori_treshold", "dbd_survivor_mori_treshold", 1, 10, 0)
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.mori_treshold_help"),
				DBD_SVR_CVAR_MORITRESHOLD:GetDefault()
			)
		)
		
		optionsMisc:CheckBox("#utilities.dbd_survivors.options.chase_scream", "dbd_survivor_chase_scream")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.chase_scream_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_CHASESCREAM:GetDefault())
			)
		)
		
		optionsMisc:CheckBox("#utilities.dbd_survivors.options.chase_scream_gesture", "dbd_survivor_chase_scream_gesture")
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.chase_scream_gesture_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_CHASESCREAMGESTURE:GetDefault())
			)
		)

		optionsMisc:NumSlider("#utilities.dbd_survivors.options.ai_speak_chance", "dbd_survivor_ai_speak_chance", 0, 100, 0)
		optionsMisc:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.ai_speak_chance_help"),
				DBD_SVR_CVAR_AI_SPEAKCHANCE:GetDefault()
			)
		)

		optionsMisc:Help("")

		-- [[ HUD Settings ]]
		local optionsHUD = vgui.Create("DForm", panel)
		optionsHUD:SetLabel("#utilities.dbd_survivors.options_hud")
		optionsHUD:Dock(TOP)

		optionsHUD:NumSlider("#utilities.dbd_survivors.options.hud_displaycount", "dbd_survivor_hud_displaycount", 0, 8, 0)
		optionsHUD:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hud_displaycount_help"),
				DBD_SVR_CVAR_HUD_DISPLAYCOUNT:GetDefault()
			)
		)

		optionsHUD:CheckBox("#utilities.dbd_survivors.options.hud_display_hookstrikes", "dbd_survivor_hud_display_hookstrikes")
		optionsHUD:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hud_display_hookstrikes_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_HUD_DISPLAYHOOKSTRIKES:GetDefault())
			)
		)

		optionsHUD:CheckBox("#utilities.dbd_survivors.options.hud_display_downcount", "dbd_survivor_hud_display_downcount")
		optionsHUD:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hud_display_downcount_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_HUD_DISPLAYDOWNCOUNT:GetDefault())
			)
		)
		
		optionsHUD:CheckBox("#utilities.dbd_survivors.options.hud_display_healthbar", "dbd_survivor_hud_display_healthbar")
		optionsHUD:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hud_display_healthbar_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_HUD_DISPLAYHEALTHBAR:GetDefault())
			)
		)

		optionsHUD:CheckBox("#utilities.dbd_survivors.options.hud_display_bottag", "dbd_survivor_hud_display_bottag")
		optionsHUD:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.hud_display_bottag_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_HUD_DISPLAYBOTTAG:GetDefault())
			)
		)

		optionsHUD:Help("")

		-- [[ Aura Settings ]]
		local optionsAura = vgui.Create("DForm", panel)
		optionsAura:SetLabel("#utilities.dbd_survivors.options_aura")
		optionsAura:Dock(TOP)

		local auraModeChoice = optionsAura:ComboBox("#utilities.dbd_survivors.options.aura_mode", "dbd_survivor_aura_mode")
		auraModeChoice:AddChoice("#utilities.dbd_survivors.options.aura_mode.0", 0, false)
		auraModeChoice:AddChoice("#utilities.dbd_survivors.options.aura_mode.1", 1, false)
		auraModeChoice:AddChoice("#utilities.dbd_survivors.options.aura_mode.2", 2, false)
		auraModeChoice:AddChoice("#utilities.dbd_survivors.options.aura_mode.3", 3, false)
		optionsAura:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.aura_mode_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_AURA_MODE:GetDefault())
			)
		)

		optionsAura:CheckBox("#utilities.dbd_survivors.options.aura_transmit", "dbd_survivor_aura_transmit")
		optionsAura:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.aura_transmit_help"),
				GetBooleanPhrase(DBD_SVR_CVAR_AURA_TRANSMIT:GetDefault())
			)
		)

		local dbd_aura_colors = {}
		table.Add(dbd_aura_colors, DBD_COLORS_AURA)
		table.Add(dbd_aura_colors, DBD_COLORS_SCRATCHMARKS)
		
		optionsAura:Help("#utilities.dbd_survivors.options.aura_color_healthy")
		local auraColorHealthyBtn = vgui.Create("DColorButton", optionsAura)
		auraColorHealthyBtn:Dock(TOP)
		auraColorHealthyBtn:DockMargin(10, 10, 10, 10)
		auraColorHealthyBtn:SetSize(25, 25)
		auraColorHealthyBtn:SetColor(string.ToColor(DBD_SVR_CVAR_AURA_COLOR_HEALTHY:GetString().." 255"))
		local auraColorHealthyPalette = vgui.Create("DColorPalette", optionsAura)
		auraColorHealthyPalette:Dock(TOP)
		auraColorHealthyPalette:DockMargin(10, 10, 10, 10)
		auraColorHealthyPalette:SetPaintBackground(false)
		auraColorHealthyPalette:SetButtonSize(25)
		auraColorHealthyPalette:SetColorButtons(dbd_aura_colors)

		auraColorHealthyPalette.OnValueChanged = function(s, value)
			auraColorHealthyBtn:SetColor(value)
			DBD_SVR_CVAR_AURA_COLOR_HEALTHY:SetString(value.r.." "..value.g.." "..value.b)
		end

		optionsAura:Help("#utilities.dbd_survivors.options.aura_color_injured")
		local auraColorInjuredBtn = vgui.Create("DColorButton", optionsAura)
		auraColorInjuredBtn:Dock(TOP)
		auraColorInjuredBtn:DockMargin(10, 10, 10, 10)
		auraColorInjuredBtn:SetSize(25, 25)
		auraColorInjuredBtn:SetColor(string.ToColor(DBD_SVR_CVAR_AURA_COLOR_INJURED:GetString().." 255"))
		local auraColorInjuredPalette = vgui.Create("DColorPalette", optionsAura)
		auraColorInjuredPalette:Dock(TOP)
		auraColorInjuredPalette:DockMargin(10, 10, 10, 10)
		auraColorInjuredPalette:SetPaintBackground(false)
		auraColorInjuredPalette:SetButtonSize(25)
		auraColorInjuredPalette:SetColorButtons(dbd_aura_colors)

		auraColorInjuredPalette.OnValueChanged = function(s, value)
			auraColorInjuredBtn:SetColor(value)
			DBD_SVR_CVAR_AURA_COLOR_INJURED:SetString(value.r.." "..value.g.." "..value.b)
		end

		optionsAura:Help("#utilities.dbd_survivors.options.aura_color_downed")
		local auraColorDownedBtn = vgui.Create("DColorButton", optionsAura)
		auraColorDownedBtn:Dock(TOP)
		auraColorDownedBtn:DockMargin(10, 10, 10, 10)
		auraColorDownedBtn:SetSize(25, 25)
		auraColorDownedBtn:SetColor(string.ToColor(DBD_SVR_CVAR_AURA_COLOR_DOWNED:GetString().." 255"))
		local auraColorDownedPalette = vgui.Create("DColorPalette", optionsAura)
		auraColorDownedPalette:Dock(TOP)
		auraColorDownedPalette:DockMargin(10, 10, 10, 10)
		auraColorDownedPalette:SetPaintBackground(false)
		auraColorDownedPalette:SetButtonSize(25)
		auraColorDownedPalette:SetColorButtons(dbd_aura_colors)

		auraColorDownedPalette.OnValueChanged = function(s, value)
			auraColorDownedBtn:SetColor(value)
			DBD_SVR_CVAR_AURA_COLOR_DOWNED:SetString(value.r.." "..value.g.." "..value.b)
		end

		-- optionsAura:Help("#utilities.dbd_survivors.options.aura_color_help")
		optionsAura:Help("")

	end)

	--[[
	spawnmenu.AddToolMenuOption("DBD Nextbots", "DBDSurvivors", "DBDSurvivors_AIOptions", "#utilities.dbd_survivors.ai", "", "", function(panel)
		panel:Clear()
	end)

	spawnmenu.AddToolMenuOption("DBD Nextbots", "DBDSurvivors", "DBDSurvivors_MusicOptions", "#utilities.dbd_survivors.music", "", "", function(panel)
		panel:Clear()
	end)
	]]

	spawnmenu.AddToolMenuOption("DBD Nextbots", "DBDSurvivors", "DBDSurvivors_VersionControl", "#utilities.dbd_survivors.version_control", "", "", function(panel)
		panel:Clear()

		panel:Help("#utilities.dbd_survivors.version_control_help")

		panel:Help("#npc_drg_dbd_s19_nancy")
		local ComboBox_S19_Model = panel:ComboBox("#utilities.dbd_survivors.version_control.survivor_model","dbd_survivor_s19_model")
		ComboBox_S19_Model:AddChoice("#utilities.dbd_survivors.version_control.original", 0, false)
		ComboBox_S19_Model:AddChoice("9.4.0", 1, false)
		ComboBox_S19_Model:AddChoice("9.4.1", 2, false)
		ComboBox_S19_Model:AddChoice("9.4.2", 3, true)
		
		panel:Help("#npc_drg_dbd_s29_jonah")
		local ComboBox_S29_Voice = panel:ComboBox("#utilities.dbd_survivors.version_control.survivor_voice","dbd_survivor_s29_voice")
		ComboBox_S29_Voice:AddChoice("#utilities.dbd_survivors.version_control.original", 0, false)
		ComboBox_S29_Voice:AddChoice("7.2.0", 1, true)

		panel:Help("")

	end)

	spawnmenu.AddToolMenuOption("DBD Nextbots", "DBDSurvivors", "DBDSurvivors_InteractableObjects", "#utilities.dbd_survivors.objects", "", "", function(panel)
		panel:Clear()

		-- [[ Pallet Settings ]]
		panel:Help("#utilities.dbd_survivors.options.pallets")

		panel:CheckBox("#utilities.dbd_survivors.options.pallet_damageable", "dbd_pallet_damageable")
		panel:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.pallet_damageable_help"),
				GetBooleanPhrase(DBD_PALLET_CVAR_DAMAGEABLE:GetDefault())
			)
		)

		panel:NumSlider("#utilities.dbd_survivors.options.pallet_health", "dbd_pallet_health", 1, 100, 0)
		panel:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.pallet_health_help"),
				DBD_PALLET_CVAR_HEALTH:GetDefault()
			)
		)

		panel:NumSlider("#utilities.dbd_survivors.options.pallet_damage", "dbd_pallet_damage", 0, 100, 0)
		panel:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.pallet_damage_help"),
				DBD_PALLET_CVAR_DAMAGE:GetDefault()
			)
		)

		panel:CheckBox("#utilities.dbd_survivors.options.pallet_pullable", "dbd_pallet_pullable")
		panel:ControlHelp(
			string.format(
				language.GetPhrase("#utilities.dbd_survivors.options.pallet_pullable_help"),
				GetBooleanPhrase(DBD_PALLET_CVAR_PULLABLE:GetDefault())
			)
		)

		panel:Help("")

	end)

end)

local icon = "hud/dbd_icon.png"
list.Set("ContentCategoryIcons", "Dead by Daylight", icon)
list.Set("ContentCategoryIcons", "Dead by Daylight - Survivors", icon)