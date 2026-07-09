CreateConVar( "dbd_killer_health", 1500, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_damage", 	50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }, "Killer base movement speed in units/sec (322 = 4.6 m/s, matches DBD 115% killer tier)" )

CreateConVar( "dbd_killer_wipespeed_decrease", 250, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_lungespeedadd", 300, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_lungetime", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_wanderdistance", 	3000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_spotduration", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_wipelimit", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_climb", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_bloodlust_time", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_bloodlust_add", 14, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_bloodlust_max", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_cankickdoors", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_checklockers", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_useserver", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_hasfpv", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_fov", 75, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_stunenabled", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_allowblast", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_allowgeneral", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_generaldmgtres", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_killer_generaldmgchance", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })


hook.Add("Initialize","DBDNextbot_PackOptions",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsDBDKillerGeneral", function()

	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Killers - General", "Custom_MenuDBDKillerGeneral", "#Settings", "", "", function( panel )

		panel:ClearControls()

		panel:CheckBox("Use Server Settings", "dbd_killer_useserver")
		panel:ControlHelp("Toggled by server/host only. Only allow settings to be changed by Server/Host only ")

		panel:Help(" ")
		panel:Help("			---------- First person settings ----------			")
		panel:Help(" ")

		panel:CheckBox("Has First Person Model", "dbd_killer_hasfpv")
		panel:ControlHelp("(BETA) Allows eligible killer nextbots to have a proper first person model when possessed")
		panel:ControlHelp("More killers will be eligible over time")

		panel:NumSlider( "First Person FOV", "dbd_killer_fov", 60, 150,0 )
		panel:ControlHelp("Players FOV while in first person mode (ONLY ON THE ELIGIBLE KILLERS!!!!) (Default : 75)")

		panel:Help(" ")
		panel:Help("			---------- Main settings ----------			")
		panel:Help(" ")

		panel:NumSlider( "Health", "dbd_killer_health", 1, 10000,0 )
		panel:ControlHelp("Sets their HP to this amount (Default : 1500)")

		panel:NumSlider( "Lunge Speed Add", "dbd_killer_lungespeedadd", 0, 600,0 )
		panel:ControlHelp("Sets how much speed is added when lunging (Default : 300)")

		panel:NumSlider( "Wipe Speed Decrease", "dbd_killer_wipespeed_decrease", 0, 300 )
		panel:ControlHelp("Decreases this amount of move speed while playing their wipe animation (Default : 250)")
		
		panel:NumSlider( "Lunge Time", "dbd_killer_lungetime", 0.3, 2 )
		panel:ControlHelp("Duration of the lunge attack in seconds (Default : 0.8, matches DBD)")
		
		panel:NumSlider( "Bloodlust Time", "dbd_killer_bloodlust_time", 5, 60,0 )
		panel:ControlHelp("how long until a new bloodlust level is added (Default : 10)")
		
		panel:NumSlider( "Bloodlust Speed Add", "dbd_killer_bloodlust_add", 0, 100,0 )
		panel:ControlHelp("How much speed does each level add (Default : 14)")
		
		panel:NumSlider( "Max bloodlust levels", "dbd_killer_bloodlust_max", 1, 20,0 )
		panel:ControlHelp("Maxmimum amount of levels allowed for bloodlust (Default : 3)")

		panel:NumSlider( "Wander Distance", "dbd_killer_wanderdistance", 1, 5000 )
		panel:ControlHelp("Sets how far they can wander (Default : 3000)")
		
		panel:NumSlider(  "Lose Duration", "dbd_killer_spotduration", 5, 60,0 )
		panel:ControlHelp("how long until they lose an enemy when not visible (Default : 20)")
		
		panel:CheckBox( "Climb Ledges","dbd_killer_climb")
		panel:ControlHelp("Should they be able to climb ledges?")
		
		panel:CheckBox("Only Wipe On Kill", "dbd_killer_wipelimit")
		panel:ControlHelp("Toggles whether they should wipe their weapon on kill only, making them more lethal to stronger enemies.")

		panel:CheckBox("Destroy Doors", "dbd_killer_cankickdoors")
		panel:ControlHelp("Should they kick open locked doors?")

		panel:CheckBox("Check Lockers", "dbd_killer_checklockers")
		panel:ControlHelp("Enables/Disables locker interactions.")


		panel:Help(" ")
		panel:Help("			---------- Stun settings ----------			")
		panel:Help(" ")

		panel:CheckBox("Stun Enabled", "dbd_killer_stunenabled")
		panel:ControlHelp("Enables/Disables killers being stunned")

		panel:CheckBox("Blast Damage Stuns", "dbd_killer_allowblast")
		panel:ControlHelp("Enables/Disables Blast damage being able to stun killers")

		panel:CheckBox("General Damage Stuns", "dbd_killer_allowgeneral")
		panel:ControlHelp("Enables/Disables any kind of damage being able to stun killers")

		panel:NumSlider( "G Damage Treshold", "dbd_killer_generaldmgtres", 33, 200,0 )
		panel:ControlHelp("Minimum amount of General damage to trigger a stun with any other damage type (Default : 60)")

		panel:NumSlider( "G Damage Chance", "dbd_killer_generaldmgchance", 10,100,0 )
		panel:ControlHelp("Chance of General damage triggering a stun (Default : 50%)")

	end )
end )

---------------- Generator Auras (all killers) ----------------

hook.Add("HUDPaint", "DBDAuras_DBDGenerators", function()
	local ply = LocalPlayer()
	if not isfunction(ply.DrG_Possessing) then return end
	local bot = ply:DrG_Possessing()
	if not IsValid(bot) then return end

	local class = bot:GetClass()
	if not string.find(class, "npc_drg_dbd") then return end
	if string.StartWith(class, "npc_drg_dbd_s") then return end

	cam.Start3D()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

	for _, v in ipairs(ents.FindByClass("sent_dbd_generator")) do
		if v:GetVisible() and v:GetProgress() < 100 then
			local dist = bot:GetPos():Distance(v:GetPos())
			local dadd = math.Clamp((dist - 450) / 450, 0, 1)

			if dadd > 0 then
				render.SetColorModulation(1, 0, 0)
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	end

	render.SetBlend(1)
	render.SetColorModulation(1, 1, 1)
	render.ModelMaterialOverride(nil)
	cam.End3D()
end)


---------------- Extra Settings ------------

hook.Add( "PopulateToolMenu", "CustomMenuSettingsDBDPackHelper", function()
	spawnmenu.AddToolMenuOption( "Utilities", "DBD PACK SETTINGS", "Custom_MenuDBDPACK", "#Settings", "", "", function( panel )

		panel:ClearControls()
		
		panel:Help(" ---------- Toggle Team of all DBD Nextbots ----------")

		local TeamButton = vgui.Create( "DButton", panel ) 
		local bottompos = panel:AddItem(TeamButton)
		TeamButton:SetText( "Enable Team" )
		TeamButton:SetSize( 75, 75 ) 
		TeamButton:SetPos(bottompos)
		TeamButton:SetMouseInputEnabled( true )
		function TeamButton:DoClick() 
			LocalPlayer():ConCommand("dbd_trapper_team 1")
			LocalPlayer():ConCommand("dbd_wraith_team 1")
			LocalPlayer():ConCommand("dbd_hillbilly_team 1")
			LocalPlayer():ConCommand("dbd_nurse_team 1")
			LocalPlayer():ConCommand("dbd_shape_team 1")
			LocalPlayer():ConCommand("dbd_hag_team 1")
			LocalPlayer():ConCommand("dbd_doctor_team 1")
			LocalPlayer():ConCommand("dbd_huntress_team 1")
			LocalPlayer():ConCommand("dbd_cannibal_team 1")
			LocalPlayer():ConCommand("dbd_nightmare_team 1")
			LocalPlayer():ConCommand("dbd_pig_team 1")
			LocalPlayer():ConCommand("dbd_clown_team 1")
			LocalPlayer():ConCommand("dbd_spirit_team 1")
			LocalPlayer():ConCommand("dbd_legion_team 1")
			LocalPlayer():ConCommand("dbd_plague_team 1")
			LocalPlayer():ConCommand("dbd_ghostface_team 1")
			LocalPlayer():ConCommand("dbd_demogorgon_team 1")
			LocalPlayer():ConCommand("dbd_oni_team 1")
			LocalPlayer():ConCommand("dbd_deathslinger_team 1")
			LocalPlayer():ConCommand("dbd_executioner_team 1")
			LocalPlayer():ConCommand("dbd_blight_team 1")
			LocalPlayer():ConCommand("dbd_twins_team 1")
			LocalPlayer():ConCommand("dbd_trickster_team 1")
			LocalPlayer():ConCommand("dbd_nemesis_team 1")
			LocalPlayer():ConCommand("dbd_cenobite_team 1")
			LocalPlayer():ConCommand("dbd_artist_team 1")
			LocalPlayer():ConCommand("dbd_onryo_team 1")
			LocalPlayer():ConCommand("dbd_dredge_team 1")
			LocalPlayer():ConCommand("dbd_mastermind_team 1")
			LocalPlayer():ConCommand("dbd_knight_team 1")
			LocalPlayer():ConCommand("dbd_skullmerchant_team 1")
			LocalPlayer():ConCommand("dbd_chucky_team 1")
			LocalPlayer():ConCommand("dbd_singularity_team 1")
			LocalPlayer():ConCommand("dbd_xenomorph_team 1")
			LocalPlayer():ConCommand("dbd_animatronic_team 1")
			LocalPlayer():ConCommand("dbd_unknown_team 1")
--			LocalPlayer():ConCommand("dbd_darklord_team 1")
--			LocalPlayer():ConCommand("dbd_houndmaster_team 1")
--			LocalPlayer():ConCommand("dbd_ghoul_team 1")
--			LocalPlayer():ConCommand("dbd_lich_team 1")
--			LocalPlayer():ConCommand("dbd_krasue_team 1")
		end

		local UnteamButton = vgui.Create( "DButton", panel ) 
		local bottompos = panel:AddItem(UnteamButton)
		UnteamButton:SetText( "Disable Team" )
		UnteamButton:SetSize( 75, 75 ) 
		UnteamButton:SetPos(bottompos)
		UnteamButton:SetMouseInputEnabled( true ) 
		function UnteamButton:DoClick() 
			LocalPlayer():ConCommand("dbd_trapper_team 0")
			LocalPlayer():ConCommand("dbd_wraith_team 0")
			LocalPlayer():ConCommand("dbd_hillbilly_team 0")
			LocalPlayer():ConCommand("dbd_nurse_team 0")
			LocalPlayer():ConCommand("dbd_shape_team 0")
			LocalPlayer():ConCommand("dbd_hag_team 0")
			LocalPlayer():ConCommand("dbd_doctor_team 0")
			LocalPlayer():ConCommand("dbd_huntress_team 0")
			LocalPlayer():ConCommand("dbd_cannibal_team 0")
			LocalPlayer():ConCommand("dbd_nightmare_team 0")
			LocalPlayer():ConCommand("dbd_pig_team 0")
			LocalPlayer():ConCommand("dbd_clown_team 0")
			LocalPlayer():ConCommand("dbd_spirit_team 0")
			LocalPlayer():ConCommand("dbd_legion_team 0")
			LocalPlayer():ConCommand("dbd_plague_team 0")
			LocalPlayer():ConCommand("dbd_ghostface_team 0")
			LocalPlayer():ConCommand("dbd_demogorgon_team 0")
			LocalPlayer():ConCommand("dbd_oni_team 0")
			LocalPlayer():ConCommand("dbd_deathslinger_team 0")
			LocalPlayer():ConCommand("dbd_executioner_team 0")
			LocalPlayer():ConCommand("dbd_blight_team 0")
			LocalPlayer():ConCommand("dbd_twins_team 0")
			LocalPlayer():ConCommand("dbd_trickster_team 0")
			LocalPlayer():ConCommand("dbd_nemesis_team 0")
			LocalPlayer():ConCommand("dbd_cenobite_team 0")
			LocalPlayer():ConCommand("dbd_artist_team 0")
			LocalPlayer():ConCommand("dbd_onryo_team 0")
			LocalPlayer():ConCommand("dbd_dredge_team 0")
			LocalPlayer():ConCommand("dbd_mastermind_team 0")
			LocalPlayer():ConCommand("dbd_knight_team 0")
			LocalPlayer():ConCommand("dbd_skullmerchant_team 0")
			LocalPlayer():ConCommand("dbd_chucky_team 0")
			LocalPlayer():ConCommand("dbd_singularity_team 0")
			LocalPlayer():ConCommand("dbd_xenomorph_team 0")
			LocalPlayer():ConCommand("dbd_animatronic_team 0")
			LocalPlayer():ConCommand("dbd_unknown_team 0")
--			LocalPlayer():ConCommand("dbd_darklord_team 0")
--			LocalPlayer():ConCommand("dbd_houndmaster_team 0")
--			LocalPlayer():ConCommand("dbd_ghoul_team 0")
--			LocalPlayer():ConCommand("dbd_lich_team 0")
--			LocalPlayer():ConCommand("dbd_krasue_team 0")
		end

		panel:Help(" 			---------- Reset cosmetics ----------			")

		local TeamButton = vgui.Create( "DButton", panel ) 
		local bottompos = panel:AddItem(TeamButton)
		TeamButton:SetText( "Reset" )
		TeamButton:SetSize( 75, 75 ) 
		TeamButton:SetPos(bottompos)
		TeamButton:SetMouseInputEnabled( true )
		function TeamButton:DoClick()  
			LocalPlayer():ConCommand("dbd_trapper_body 0")
			LocalPlayer():ConCommand("dbd_trapper_head 0")
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep1.mdl")

			LocalPlayer():ConCommand("dbd_wraith_body 0")
			LocalPlayer():ConCommand("dbd_wraith_head 0")
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep1.mdl")

			LocalPlayer():ConCommand("dbd_hillbilly_body 0")
			LocalPlayer():ConCommand("dbd_hillbilly_head 0")
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep1.mdl")

			LocalPlayer():ConCommand("dbd_nurse_body 0")
			LocalPlayer():ConCommand("dbd_nurse_head 0")
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep1.mdl")

			LocalPlayer():ConCommand("dbd_shape_body 0")
			LocalPlayer():ConCommand("dbd_shape_head 0")
			LocalPlayer():ConCommand("dbd_shape_weapon models/dbd/wepmodels/shape_wep1.mdl")

			LocalPlayer():ConCommand("dbd_hag_body 0")
			LocalPlayer():ConCommand("dbd_hag_head 0")
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep1.mdl")

			LocalPlayer():ConCommand("dbd_doctor_body 0")
			LocalPlayer():ConCommand("dbd_doctor_head 0")
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep1.mdl")

			LocalPlayer():ConCommand("dbd_huntress_body 0")
			LocalPlayer():ConCommand("dbd_huntress_head 0")
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep1.mdl")

			LocalPlayer():ConCommand("dbd_cannibal_body 0")
			LocalPlayer():ConCommand("dbd_cannibal_head 0")
			LocalPlayer():ConCommand("dbd_cannibal_weapon models/dbd/wepmodels/cannibal_wep1.mdl")

			LocalPlayer():ConCommand("dbd_nightmare_skin 0")
			LocalPlayer():ConCommand("dbd_nightmare_weapon models/dbd/wepmodels/nightmare_wep1.mdl")

			LocalPlayer():ConCommand("dbd_pig_body 0")
			LocalPlayer():ConCommand("dbd_pig_head 0")
			LocalPlayer():ConCommand("dbd_pig_weapon models/dbd/wepmodels/pig_wep1.mdl")

			LocalPlayer():ConCommand("dbd_clown_body 0")
			LocalPlayer():ConCommand("dbd_clown_head 0")
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep1.mdl")

			LocalPlayer():ConCommand("dbd_spirit_body 0")
			LocalPlayer():ConCommand("dbd_spirit_head 0")
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep1.mdl")

			LocalPlayer():ConCommand("dbd_legion_body 0")
			LocalPlayer():ConCommand("dbd_legion_head 0")
			LocalPlayer():ConCommand("dbd_legion_allowalt 1")
			LocalPlayer():ConCommand("dbd_legion_fallowalt 1")
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep1.mdl")

			LocalPlayer():ConCommand("dbd_plague_body 0")
			LocalPlayer():ConCommand("dbd_plague_head 0")
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep1.mdl")

			LocalPlayer():ConCommand("dbd_ghostface_body 0")
			LocalPlayer():ConCommand("dbd_ghostface_head 0")
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep1.mdl")

			LocalPlayer():ConCommand("dbd_demogorgon_body 0")
			LocalPlayer():ConCommand("dbd_demogorgon_head 0")
			LocalPlayer():ConCommand("dbd_demogorgon_arms 0")
			LocalPlayer():ConCommand("dbd_demogorgon_weapon models/dbd/wepmodels/demogorgon_wep1.mdl")

			LocalPlayer():ConCommand("dbd_oni_body 0")
			LocalPlayer():ConCommand("dbd_oni_head 0")
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep1.mdl")

			LocalPlayer():ConCommand("dbd_deathslinger_body 0")
			LocalPlayer():ConCommand("dbd_deathslinger_head 0")
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep1.mdl")

			LocalPlayer():ConCommand("dbd_executioner_body 0")
			LocalPlayer():ConCommand("dbd_executioner_head 0")
			LocalPlayer():ConCommand("dbd_executioner_weapon models/dbd/wepmodels/executioner_wep1.mdl")

			LocalPlayer():ConCommand("dbd_blight_body 0")
			LocalPlayer():ConCommand("dbd_blight_head 0")
			LocalPlayer():ConCommand("dbd_blight_weapon models/dbd/wepmodels/blight_wep1.mdl")
	
			LocalPlayer():ConCommand("dbd_twins_body 0")
			LocalPlayer():ConCommand("dbd_twins_head 0")
			LocalPlayer():ConCommand("dbd_twins_weapon models/dbd/wepmodels/twins_wep1.mdl")

			LocalPlayer():ConCommand("dbd_trickster_body 0")
			LocalPlayer():ConCommand("dbd_trickster_head 0")
			LocalPlayer():ConCommand("dbd_trickster_skin 0")
			LocalPlayer():ConCommand("dbd_trickster_weapon models/dbd/wepmodels/trickster_wep1.mdl")

			LocalPlayer():ConCommand("dbd_cenobite_body 0")
			LocalPlayer():ConCommand("dbd_cenobite_head 0")
			LocalPlayer():ConCommand("dbd_cenobite_weapon models/dbd/wepmodels/pinhead_wep1.mdl")

			LocalPlayer():ConCommand("dbd_artist_body 0")
			LocalPlayer():ConCommand("dbd_artist_head 0")
			LocalPlayer():ConCommand("dbd_artist_weapon models/dbd/wepmodels/artist_wep1.mdl")

			LocalPlayer():ConCommand("dbd_onryo_body 0")
			LocalPlayer():ConCommand("dbd_onryo_head 0")
			LocalPlayer():ConCommand("dbd_onryo_wepcolor_r 255")
			LocalPlayer():ConCommand("dbd_onryo_wepcolor_g 255")
			LocalPlayer():ConCommand("dbd_onryo_wepcolor_b 255")

			LocalPlayer():ConCommand("dbd_dredge_body 0")
			LocalPlayer():ConCommand("dbd_dredge_arm 1")
			LocalPlayer():ConCommand("dbd_dredge_weapon models/dbd/wepmodels/dredge_wep1.mdl")

			LocalPlayer():ConCommand("dbd_mastermind_body 0")
			LocalPlayer():ConCommand("dbd_mastermind_head 0")
			LocalPlayer():ConCommand("dbd_mastermind_weapon models/dbd/wepmodels/mastermind_wep1.mdl")

			LocalPlayer():ConCommand("dbd_knight_body 0")
			LocalPlayer():ConCommand("dbd_knight_head 0")
			LocalPlayer():ConCommand("dbd_knight_skin 0")
			LocalPlayer():ConCommand("dbd_knight_weapon models/dbd/wepmodels/knight_wep1.mdl")

			LocalPlayer():ConCommand("dbd_skullmerchant_body 0")
			LocalPlayer():ConCommand("dbd_skullmerchant_head 0")
			LocalPlayer():ConCommand("dbd_skullmerchant_weapon models/dbd/wepmodels/skullmerchant_wep1.mdl")

			LocalPlayer():ConCommand("dbd_chucky_skin models/dbd/chucky_skin1_ref.mdl")
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep1.mdl")

			LocalPlayer():ConCommand("dbd_singularity_skin models/dbd/singularity_ref.mdl")
			LocalPlayer():ConCommand("dbd_singularity_weapon models/dbd/wepmodels/singularity_wep1.mdl")

			LocalPlayer():ConCommand("dbd_xenomorph_skin models/dbd/xenomorph_skin1.mdl")
			LocalPlayer():ConCommand("dbd_xenomorph_weapon models/dbd/wepmodels/xenomorph_wep1.mdl")

		end

		local TeamButton = vgui.Create( "DButton", panel ) 
		local bottompos = panel:AddItem(TeamButton)
		TeamButton:SetText( "Enable Random Cosmetics" )
		TeamButton:SetSize( 75, 75 ) 
		TeamButton:SetPos(bottompos)
		TeamButton:SetMouseInputEnabled( true )
		function TeamButton:DoClick() 
			LocalPlayer():ConCommand("dbd_trapper_randomc 1")
			LocalPlayer():ConCommand("dbd_wraith_randomc 1")
			LocalPlayer():ConCommand("dbd_hillbilly_randomc 1")
			LocalPlayer():ConCommand("dbd_nurse_randomc 1")
			LocalPlayer():ConCommand("dbd_shape_randomc 1")
			LocalPlayer():ConCommand("dbd_hag_randomc 1")
			LocalPlayer():ConCommand("dbd_doctor_randomc 1")
			LocalPlayer():ConCommand("dbd_huntress_randomc 1")
			LocalPlayer():ConCommand("dbd_cannibal_randomc 1")
			LocalPlayer():ConCommand("dbd_nightmare_randomc 1")
			LocalPlayer():ConCommand("dbd_pig_randomc 1")
			LocalPlayer():ConCommand("dbd_clown_randomc 1")
			LocalPlayer():ConCommand("dbd_spirit_randomc 1")
			LocalPlayer():ConCommand("dbd_legion_randomc 1")
			LocalPlayer():ConCommand("dbd_plague_randomc 1")
			LocalPlayer():ConCommand("dbd_ghostface_randomc 1")
			LocalPlayer():ConCommand("dbd_demogorgon_randomc 1")
			LocalPlayer():ConCommand("dbd_oni_randomc 1")
			LocalPlayer():ConCommand("dbd_deathslinger_randomc 1")
			LocalPlayer():ConCommand("dbd_executioner_randomc 1")
			LocalPlayer():ConCommand("dbd_blight_randomc 1")
			LocalPlayer():ConCommand("dbd_twins_randomc 1")
			LocalPlayer():ConCommand("dbd_trickster_randomc 1")
			LocalPlayer():ConCommand("dbd_nemesis_randomc 1")
			LocalPlayer():ConCommand("dbd_cenobite_randomc 1")
			LocalPlayer():ConCommand("dbd_artist_randomc 1")
			LocalPlayer():ConCommand("dbd_onryo_randomc 1")
			LocalPlayer():ConCommand("dbd_dredge_randomc 1")
			LocalPlayer():ConCommand("dbd_mastermind_randomc 1")
			LocalPlayer():ConCommand("dbd_knight_randomc 1")
			LocalPlayer():ConCommand("dbd_skullmerchant_randomc 1")
			LocalPlayer():ConCommand("dbd_chucky_randomc 1")
			LocalPlayer():ConCommand("dbd_singularity_randomc 1")
			LocalPlayer():ConCommand("dbd_xenomorph_randomc 1")
--			LocalPlayer():ConCommand("dbd_animatronic_randomc 1")
--			LocalPlayer():ConCommand("dbd_unknown_randomc 1")
--			LocalPlayer():ConCommand("dbd_darklord_randomc 1")
--			LocalPlayer():ConCommand("dbd_houndmaster_randomc 1")
--			LocalPlayer():ConCommand("dbd_ghoul_randomc 1")
--			LocalPlayer():ConCommand("dbd_lich_randomc 1")
--			LocalPlayer():ConCommand("dbd_krasue_randomc 1")
		end

		local TeamButton = vgui.Create( "DButton", panel ) 
		local bottompos = panel:AddItem(TeamButton)
		TeamButton:SetText( "Disable Random Cosmetics" )
		TeamButton:SetSize( 75, 75 ) 
		TeamButton:SetPos(bottompos)
		TeamButton:SetMouseInputEnabled( true )
		function TeamButton:DoClick() 
			LocalPlayer():ConCommand("dbd_trapper_randomc 0")
			LocalPlayer():ConCommand("dbd_wraith_randomc 0")
			LocalPlayer():ConCommand("dbd_hillbilly_randomc 0")
			LocalPlayer():ConCommand("dbd_nurse_randomc 0")
			LocalPlayer():ConCommand("dbd_shape_randomc 0")
			LocalPlayer():ConCommand("dbd_hag_randomc 0")
			LocalPlayer():ConCommand("dbd_doctor_randomc 0")
			LocalPlayer():ConCommand("dbd_huntress_randomc 0")
			LocalPlayer():ConCommand("dbd_cannibal_randomc 0")
			LocalPlayer():ConCommand("dbd_nightmare_randomc 0")
			LocalPlayer():ConCommand("dbd_pig_randomc 0")
			LocalPlayer():ConCommand("dbd_clown_randomc 0")
			LocalPlayer():ConCommand("dbd_spirit_randomc 0")
			LocalPlayer():ConCommand("dbd_legion_randomc 0")
			LocalPlayer():ConCommand("dbd_plague_randomc 0")
			LocalPlayer():ConCommand("dbd_ghostface_randomc 0")
			LocalPlayer():ConCommand("dbd_demogorgon_randomc 0")
			LocalPlayer():ConCommand("dbd_oni_randomc 0")
			LocalPlayer():ConCommand("dbd_deathslinger_randomc 0")
			LocalPlayer():ConCommand("dbd_executioner_randomc 0")
			LocalPlayer():ConCommand("dbd_blight_randomc 0")
			LocalPlayer():ConCommand("dbd_twins_randomc 0")
			LocalPlayer():ConCommand("dbd_trickster_randomc 0")
			LocalPlayer():ConCommand("dbd_nemesis_randomc 0")
			LocalPlayer():ConCommand("dbd_cenobite_randomc 0")
			LocalPlayer():ConCommand("dbd_artist_randomc 0")
			LocalPlayer():ConCommand("dbd_onryo_randomc 0")
			LocalPlayer():ConCommand("dbd_dredge_randomc 0")
			LocalPlayer():ConCommand("dbd_mastermind_randomc 0")
			LocalPlayer():ConCommand("dbd_knight_randomc 0")
			LocalPlayer():ConCommand("dbd_skullmerchant_randomc 0")
			LocalPlayer():ConCommand("dbd_chucky_randomc 0")
			LocalPlayer():ConCommand("dbd_singularity_randomc 0")
			LocalPlayer():ConCommand("dbd_xenomorph_randomc 0")
--			LocalPlayer():ConCommand("dbd_animatronic_randomc 0")
--			LocalPlayer():ConCommand("dbd_unknown_randomc 0")
--			LocalPlayer():ConCommand("dbd_darklord_randomc 0")
--			LocalPlayer():ConCommand("dbd_houndmaster_randomc 0")
--			LocalPlayer():ConCommand("dbd_ghoul_randomc 0")
--			LocalPlayer():ConCommand("dbd_lich_randomc 0")
--			LocalPlayer():ConCommand("dbd_krasue_randomc 0")
		end
		
	end )
end )