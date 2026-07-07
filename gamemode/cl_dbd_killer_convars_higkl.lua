CreateConVar( "dbd_hag_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_hag_trapcd", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_trapcdenem", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_traplife", 240, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_maxtpdist", 3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_disappeartime", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_triggerdist", 300, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_mintrapdist", 300, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_hag_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_hagg_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hagg_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_weapon", "models/dbd/wepmodels/hag_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hag_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD hag",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingshag", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Hag", "The Hag", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_hag_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_hag_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_hag_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_hag_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Trap Place Cooldown", "dbd_hag_trapcd", 1, 10 )
		panel:ControlHelp("How long is the trap place cooldown? (Default : 3)")
		
		panel:NumSlider( "(AI) Alert Trap Place Cooldown", "dbd_hag_trapcdenem", 1, 10 )
		panel:ControlHelp("How long is the trap place cooldown when she has an enemy? (Default : 6)")
		
		panel:NumSlider( "Trap Lifetime", "dbd_hag_traplife", 30, 420,0 )
		panel:ControlHelp("How long do the phantasm traps last? (Default : 240")
		
		panel:NumSlider( "Max Teleport Dist", "dbd_hag_maxtpdist", 600, 6000,0 )
		panel:ControlHelp("Maxmimum distance she can teleport. (Default : 3000)")
		
		panel:NumSlider( "Husk Disappear Time", "dbd_hag_disappeartime", 2, 15,0 )
		panel:ControlHelp("How long does the Husk last before being removed? (Default : 4)")
		
		panel:NumSlider( "Trap Trigger Dist", "dbd_hag_triggerdist", 150, 600,0 )
		panel:ControlHelp("How big is the trigger radius for her traps? (Default : 300)")
		
		panel:NumSlider( "Min Trap Dist", "dbd_hag_mintrapdist", 75, 750,0 )
		panel:ControlHelp("Minimum distance between trap placements. (Default : 200)")

		panel:CheckBox( "Random Cosmetics","dbd_hag_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Head model ----------			")

	local DBDHeadMenu = vgui.Create("DFrame", panel)
	DBDHeadMenu:SetVisible(true)
	DBDHeadMenu:SetDraggable(false)
	DBDHeadMenu:ShowCloseButton(false)
	DBDHeadMenu:SetBackgroundBlur(false)
	DBDHeadMenu:SetDeleteOnClose(false)  
	DBDHeadMenu:SetPos(bottompos)
	DBDHeadMenu:SetSize(300,200) 
	DBDHeadMenu:SetTitle("Head Model")
	
	local bottompos = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhag/hag_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhag/hag_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhag/hag_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhag/hag_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhag/hag_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdhag/hag_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_head 5")
		end
		
		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help("			---------- Body model ----------			")

	local DBDBodyMenu = vgui.Create("DFrame", panel)
	DBDBodyMenu:SetVisible(true)
	DBDBodyMenu:SetDraggable(false)
	DBDBodyMenu:ShowCloseButton(false)
	DBDBodyMenu:SetBackgroundBlur(false)
	DBDBodyMenu:SetDeleteOnClose(false)  
	DBDBodyMenu:SetPos(bottompos)
	DBDBodyMenu:SetSize(300,200) 
	DBDBodyMenu:SetTitle("Body Model")
	
	local bottompos = panel:AddItem(DBDBodyMenu)
	
	local  DBDBodyMenuScroll = vgui.Create( "DScrollPanel", DBDBodyMenu )
	DBDBodyMenuScroll:Dock( FILL )
	 
	local  DBDBodyMenuList = vgui.Create( "DIconLayout", DBDBodyMenuScroll )
	DBDBodyMenuList:Dock( FILL ) 
	DBDBodyMenuList:SetSpaceY( 10 ) 
	DBDBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhag/hag_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhag/hag_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhag/hag_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhag/hag_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhag/hag_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdhag/hag_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_hagg_body 5")
		end

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
	local DBDWeaponMenu = vgui.Create("DFrame", panel)
	DBDWeaponMenu:SetVisible(true)
	DBDWeaponMenu:SetDraggable(false)
	DBDWeaponMenu:ShowCloseButton(false)
	DBDWeaponMenu:SetBackgroundBlur(false)
	DBDWeaponMenu:SetDeleteOnClose(false)  
	DBDWeaponMenu:SetPos(bottompos)
	DBDWeaponMenu:SetSize(300,200) 
	DBDWeaponMenu:SetTitle("Weapon Model")
	
	local bottompos = panel:AddItem(DBDWeaponMenu)
	
	local  DBDWeaponMenuScroll = vgui.Create( "DScrollPanel", DBDWeaponMenu )
	DBDWeaponMenuScroll:Dock( FILL )
	 
	local  DBDWeaponMenuList = vgui.Create( "DIconLayout", DBDWeaponMenuScroll )
	DBDWeaponMenuList:Dock( FILL ) 
	DBDWeaponMenuList:SetSpaceY( 10 ) 
	DBDWeaponMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "wepicons/hag/hag_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/hag/hag_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/hag/hag_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/hag/hag_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/hag/hag_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/hag/hag_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/hag/hag_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/hag/hag_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_hag_weapon models/dbd/wepmodels/hag_wep8.mdl")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDHag_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdhag = true, npc_drg_dbdhagteam = true}
	if bottbl[bot:GetClass()] then
	local cd = bot:GetNWInt('DBDHag_TrapCD',0)
	local dispcd = bot:GetNWInt('DBDHag_DispCD',0)
	local tpviable = ply:GetNWBool('DBDHag_TPViable',false)
	
	------------------- Base ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdhag/dbdhag_icon")) 
	
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	surface.SetFont( "HudSelectionText" )

	------------------- Place Trap ----------------------------------------------
	if CurTime() > dispcd then
	
		local num = 0.06
		local num2 = -0.1
		
		if tpviable == true then
			num = 0.26
			num2 = 0.1
			
			
	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.18 - boxH / 2 )
	surface.DrawText( "Teleport") 
		end	
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 )
	surface.DrawText( "Set Trap") 	
	
	end
	------------------- Trap Waypoint ----------------------------------------------		
	for k,v in pairs(ents.FindByClass("dbd_hagtrap")) do
	
	if v:GetOwner() == bot and bot:GetPos():Distance(v:GetPos()) > 600 then
	local pos = v:GetPos()
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdhag/dbdhag_icon"))
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect(pos.x - 4,pos.y -4,12,12)
	end
	end		
	
	------------------- Trap Waypoint ----------------------------------------------		
	for k,v in pairs(ents.FindByClass("npc_drg_dbdhaghusk")) do
	
	if v:GetOwner() == bot and bot:GetPos():Distance(v:GetPos()) > 300 then
	local pos2 = v:GetPos() + v:GetUp()*50
	pos2 = pos2:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdenemy_icon"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos2.x - 4,pos2.y -4,18,18)
	end
	end	
	
	end
	end
end )

CreateConVar( "dbd_legion_chargegainamount", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_chargedrainrate", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzymissdrainamount", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzyhitgainamount", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzyspeedmulti", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_maxfrenzycharges", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzybleeddamage", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzybleedreps", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzybleedtime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_frenzyd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_instinctdist", 3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_legion_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_legion_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_legion_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_weapon", "models/dbd/wepmodels/legion_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_fhead", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_fbody", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} ) 

CreateConVar( "dbd_legion_allowalt", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_legion_fallowalt", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD legion",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingslegion", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheLegion", "The Legion", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_legion_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_legion_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_legion_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_legion_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Passive Charge Gain Rate", "dbd_legion_chargegainamount", 1, 8,0 )
		panel:ControlHelp("How many charges are gained passively? (Default : 2)")
		
		panel:NumSlider( "Frenzy Damage", "dbd_legion_frenzyd", 0, 50,0 )
		panel:ControlHelp("How much damage their attacks deal while in a frenzy. (Default : 25)")
		
		panel:NumSlider( "Frenzy Charge Drain Rate", "dbd_legion_chargedrainrate", 0.5, 4 )
		panel:ControlHelp("How fast do they drain charges while in a frenzy? (Default : 0.5)")
		
		panel:NumSlider( "Frenzy Miss Drain Amount", "dbd_legion_frenzymissdrainamount", 0, 50,0 )
		panel:ControlHelp("How many Charges are drained after missing? (Default : 25)")
		
		panel:NumSlider( "Frenzy Hit Gain Amount", "dbd_legion_frenzyhitgainamount", 0, 50,0 )
		panel:ControlHelp("How many Charges are gained after a successful frenzy hit? (Default : 15)")
		
		panel:NumSlider( "Frenzy Speed Multiplier", "dbd_legion_frenzyspeedmulti", 1, 3 )
		panel:ControlHelp("How much is their default speed multiplied by when entering a frenzy? (Default : 2)")
		
		panel:NumSlider( "Max Frenzy Charges", "dbd_legion_maxfrenzycharges", 50, 200,0 )
		panel:ControlHelp("Maximum amount of charges. (Default : 100)")
		
		panel:NumSlider( "Frenzy Bleed Damage", "dbd_legion_frenzybleeddamage", 0, 25,0 )
		panel:ControlHelp("How much bleed damage do they deal when landing a frenzy hit (can be disabled by setting this to 0) (Default : 5)")
		
		panel:NumSlider( "Frenzy Bleed Reps", "dbd_legion_frenzybleedreps", 1, 15,0 )
		panel:ControlHelp("How many times does the bleed damage repeat? (Default : 5)")
		
		panel:NumSlider( "Frenzy Bleed Time Between Reps", "dbd_legion_frenzybleedtime", 0, 30,0 )
		panel:ControlHelp("How much time until the bleed timer repeats itself? (Default : 3)")
		
		panel:NumSlider( "Frenzy Instinct Distance", "dbd_legion_instinctdist", 0, 6000,0 )
		panel:ControlHelp("reveals enemies with over 50% of their hp within this distance after landing a successfull freny hit. (Default : 3000)")
		
		panel:CheckBox( "(Male)Only Pick First and Second Outfit","dbd_legion_allowalt")
		panel:ControlHelp("Should they only spawn with first or second outfits?(Frank or Joey)")
		
		panel:CheckBox( "(Female)Only Pick First and Second Outfit","dbd_legion_fallowalt")	
		panel:ControlHelp("Should they only spawn with first or second outfits?(Julie or Susie)")
		
		panel:CheckBox( "Random Cosmetics","dbd_legion_randomc")
		panel:ControlHelp("Should they have random cosmetics")

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
	local DBDWeaponMenu = vgui.Create("DFrame", panel)
	DBDWeaponMenu:SetVisible(true)
	DBDWeaponMenu:SetDraggable(false)
	DBDWeaponMenu:ShowCloseButton(false)
	DBDWeaponMenu:SetBackgroundBlur(false)
	DBDWeaponMenu:SetDeleteOnClose(false)  
	DBDWeaponMenu:SetPos(bottompos)
	DBDWeaponMenu:SetSize(300,200)
	DBDWeaponMenu:SetTitle("Weapon Model")
	
	local bottompos = panel:AddItem(DBDWeaponMenu)
	
	local  DBDWeaponMenuScroll = vgui.Create( "DScrollPanel", DBDWeaponMenu )
	DBDWeaponMenuScroll:Dock( FILL )
	 
	local  DBDWeaponMenuList = vgui.Create( "DIconLayout", DBDWeaponMenuScroll )
	DBDWeaponMenuList:Dock( FILL ) 
	DBDWeaponMenuList:SetSpaceY( 10 ) 
	DBDWeaponMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "wepicons/legion/legion_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/legion/legion_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/legion/legion_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/legion/legion_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/legion/legion_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/legion/legion_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/legion/legion_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/legion/legion_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/legion/legion_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/legion/legion_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/legion/legion_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_weapon models/dbd/wepmodels/legion_wep11.mdl")
		end

		panel:Help(" ")
		panel:Help("Note : the '(Male)Only Pick First and Second Outfit' option has to be disabled to pick different cosmetics")
		panel:Help(" ")
		panel:Help("			---------- Male Mask model ----------			")

	local DBDHeadMenu = vgui.Create("DFrame", panel)
	DBDHeadMenu:SetVisible(true)
	DBDHeadMenu:SetDraggable(false)
	DBDHeadMenu:ShowCloseButton(false)
	DBDHeadMenu:SetBackgroundBlur(false)
	DBDHeadMenu:SetDeleteOnClose(false)  
	DBDHeadMenu:SetPos(bottompos)
	DBDHeadMenu:SetSize(300,200) 
	DBDHeadMenu:SetTitle("Head Model")
	
	local bottompos = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdlegion/legion_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdlegion/legion_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdlegion/legion_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdlegion/legion_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdlegion/legion_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdlegion/legion_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 5")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbdlegion/legion_head7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 6")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "customicons/dbdlegion/legion_head8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 7")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "customicons/dbdlegion/legion_head9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 8")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "customicons/dbdlegion/legion_head10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 9")
		end

		local button11 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "customicons/dbdlegion/legion_head11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_head 10")
		end

		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Male Body model ----------			")

	local DBDBodyMenu = vgui.Create("DFrame", panel)
	DBDBodyMenu:SetVisible(true)
	DBDBodyMenu:SetDraggable(false)
	DBDBodyMenu:ShowCloseButton(false)
	DBDBodyMenu:SetBackgroundBlur(false)
	DBDBodyMenu:SetDeleteOnClose(false)  
	DBDBodyMenu:SetPos(bottompos)
	DBDBodyMenu:SetSize(300,200) 
	DBDBodyMenu:SetTitle("Body Model")
	
	local bottompos = panel:AddItem(DBDBodyMenu)
	
	local  DBDBodyMenuScroll = vgui.Create( "DScrollPanel", DBDBodyMenu )
	DBDBodyMenuScroll:Dock( FILL )
	 
	local  DBDBodyMenuList = vgui.Create( "DIconLayout", DBDBodyMenuScroll )
	DBDBodyMenuList:Dock( FILL ) 
	DBDBodyMenuList:SetSpaceY( 10 ) 
	DBDBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdlegion/legion_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdlegion/legion_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdlegion/legion_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdlegion/legion_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdlegion/legion_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdlegion/legion_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 5")
		end

		local button7 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbdlegion/legion_Body7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_body 6")
		end

		panel:Help(" ")
		panel:Help("Note : the '(Female)Only Pick First and Second Outfit' option has to be disabled to pick different cosmetics")
		panel:Help(" ")
		panel:Help("			---------- Female Mask model ----------			")

	local DBDFHeadMenu = vgui.Create("DFrame", panel)
	DBDFHeadMenu:SetVisible(true)
	DBDFHeadMenu:SetDraggable(false)
	DBDFHeadMenu:ShowCloseButton(false)
	DBDFHeadMenu:SetBackgroundBlur(false)
	DBDFHeadMenu:SetDeleteOnClose(false)  
	DBDFHeadMenu:SetPos(bottompos)
	DBDFHeadMenu:SetSize(300,200) 
	DBDFHeadMenu:SetTitle("Female Head Model")
	
	local bottompos = panel:AddItem(DBDFHeadMenu)
	
	local  DBDFHeadMenuScroll = vgui.Create( "DScrollPanel", DBDFHeadMenu )
	DBDFHeadMenuScroll:Dock( FILL )
	 
	local  DBDFHeadMenuList = vgui.Create( "DIconLayout", DBDFHeadMenuScroll )
	DBDFHeadMenuList:Dock( FILL ) 
	DBDFHeadMenuList:SetSpaceY( 10 ) 
	DBDFHeadMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdlegion/legion_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdlegion/legion_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdlegion/legion_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdlegion/legion_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdlegion/legion_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdlegion/legion_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 5")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbdlegion/legion_head7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 6")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "customicons/dbdlegion/legion_head8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 7")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "customicons/dbdlegion/legion_head9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 8")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "customicons/dbdlegion/legion_head10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 9")
		end

		local button11 = vgui.Create( "DImageButton", DBDFHeadMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "customicons/dbdlegion/legion_head11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fhead 10")
		end

		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Female Body model ----------			")

	local DBDFBodyMenu = vgui.Create("DFrame", panel)
	DBDFBodyMenu:SetVisible(true)
	DBDFBodyMenu:SetDraggable(false)
	DBDFBodyMenu:ShowCloseButton(false)
	DBDFBodyMenu:SetBackgroundBlur(false)
	DBDFBodyMenu:SetDeleteOnClose(false)  
	DBDFBodyMenu:SetPos(bottompos)
	DBDFBodyMenu:SetSize(300,200) 
	DBDFBodyMenu:SetTitle("Female Body Model")
	
	local bottompos = panel:AddItem(DBDFBodyMenu)
	
	local  DBDFBodyMenuScroll = vgui.Create( "DScrollPanel", DBDFBodyMenu )
	DBDFBodyMenuScroll:Dock( FILL )
	 
	local  DBDFBodyMenuList = vgui.Create( "DIconLayout", DBDFBodyMenuScroll )
	DBDFBodyMenuList:Dock( FILL ) 
	DBDFBodyMenuList:SetSpaceY( 10 ) 
	DBDFBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdlegion/legion_FBody1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdlegion/legion_FBody2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdlegion/legion_FBody3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdlegion/legion_FBody4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdlegion/legion_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDFBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdlegion/legion_FBody6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_legion_fbody 5")
		end



	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDLegion_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdlegionmale = true, npc_drg_dbdlegionmaleteam = true,npc_drg_dbdlegionfemale = true, npc_drg_dbdlegionfemaleteam = true}
	if bottbl[bot:GetClass()] then
	local maxcharges = bot:GetNWInt('DBDLegion_MaxFrenzyCharges',0)
	local charges = bot:GetNWInt('DBDLegion_FrenzyCharges',0)/maxcharges
	local frenzy = bot:GetNWBool('DBDLegion_Frenzy',false)
	local dispcd = bot:GetNWInt('DBDLegion_DispCD',0)
	------------------- Base ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdlegion/legion_icon")) 
	
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2, boxW*1, boxH*0.2 )	


	if frenzy == true then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	
	else
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	
	end

	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2, boxW*DBD_SmoothedProgress("legion_frenzy", charges), boxH*0.2 )	


	------------------- Bind ----------------------------------------------
	if CurTime() > dispcd then
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
		if frenzy == false then
		
			if charges == 1 then

			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )

			surface.SetFont( "HudSelectionText" ) 
			surface.SetTextColor( col.r, col.g, col.b )
			surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18 - boxH / 2 ) 
			surface.DrawText( "Start Frenzy") 
			end
				
		else
		
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "End Frenzy") 
	
		end
		
	end
	
	------------------- Instinct Waypoints ----------------------------------------------		
	for k,v in pairs(ents.FindInSphere(bot:GetPos(),bot:GetNWInt('DBDLegion_InstinctSearchDist',3000))) do  
	
	if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
	if bot:GetNWBool('DBDLegion_Instinct',false) == true and v:GetNWBool('DBDLegion_FrenzyDetectDisabled',false,false) == false and bot:GetPos():Distance(v:GetPos()) > 400 then
	local pos = v:GetPos() + v:GetUp()*50
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/killer_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 4,pos.y -20,96,96) 
	surface.SetTextPos(pos.x - 15,pos.y)
	
		if v:IsPlayer() then
		surface.DrawText(v:Name()) 
		else
		surface.DrawText(v:GetClass().."["..v:EntIndex().."]") 
		end
		
	end
	end
	end 	
	
	
	end
	end
end )

CreateConVar( "dbd_hillbilly_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_hillbilly_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_hillbilly_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_hillbilly_csdamage", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_botrevcd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_revtime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_revdist", 2500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_sprintmulti", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_revmulti", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_tempincrease", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_tempdecrease", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_sprintyawrate", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_weapon", "models/dbd/wepmodels/hillbilly_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_hillbilly_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} ) 

CreateConVar( "dbd_hillbilly_sprintpatrol", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Hillbilly",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingshillbilly", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheHillbilly", "The Hillbilly", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_hillbilly_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_hillbilly_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_hillbilly_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_hillbilly_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Chainsaw Damage", "dbd_hillbilly_csdamage", 1, 500,0 )
		panel:ControlHelp("How much damage the chainsaw deals (Default : 100)")		
		
		panel:NumSlider( "Nextbot Rev CD", "dbd_hillbilly_botrevcd", 1, 5,0 )
		panel:ControlHelp("Cooldown for the nextbot after finishing a chainsaw sprint. (Default : 2)")		
		
		panel:NumSlider( "Chainsaw Rev Time", "dbd_hillbilly_revtime", 1, 4,0 )
		panel:ControlHelp("How long does it take for him to rev. (Default : 3)")	

		panel:NumSlider( "Start Chainsaw Distance", "dbd_hillbilly_revdist", 600, 4000,0 )
		panel:ControlHelp("How close until he is able to start revving (Default : 2500)")	

		panel:NumSlider( "Sprint Move speed Multiplier", "dbd_hillbilly_sprintmulti", 1.25, 4 )
		panel:ControlHelp("His move speed is multiplied by this amount while sprinting (Default : 2.5)")	

		panel:NumSlider( "Rev Move speed Multiplier", "dbd_hillbilly_revmulti", 0.5, 1.5 )
		panel:ControlHelp("His move speed is multiplied by this amount while revving (Default : 1)")					

		panel:NumSlider( "Temperature increase amount", "dbd_hillbilly_tempincrease", 0, 5 )
		panel:ControlHelp("The temperature increases by this amount per half sec while the chainsaw is active (Default : 2)")
		
		panel:NumSlider( "Temperature decrease amount", "dbd_hillbilly_tempdecrease", 1, 10, 0 )
		panel:ControlHelp("The temperature decreases by this amount per half sec while the chainsaw is inactive (Default : 5)")		

		panel:NumSlider( "Chainsaw Sprint Yaw Rate", "dbd_hillbilly_sprintyawrate", 1, 900 )
		panel:ControlHelp("The rate of which Hillbilly can turn during a Chainsaw Sprint (Default : 100)")
		
		panel:CheckBox("Sprint while patrolling","dbd_hillbilly_sprintpatrol")
		panel:ControlHelp("Should he use his chainsaw while patrolling?")

		panel:CheckBox("Random Cosmetics","dbd_hillbilly_randomc")
		panel:ControlHelp("Should they have random cosmetics")

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Legs model ----------			")

	local DBDHeadMenu = vgui.Create("DFrame", panel)
	DBDHeadMenu:SetVisible(true)
	DBDHeadMenu:SetDraggable(false)
	DBDHeadMenu:ShowCloseButton(false)
	DBDHeadMenu:SetBackgroundBlur(false)
	DBDHeadMenu:SetDeleteOnClose(false)  
	DBDHeadMenu:SetPos(bottompos)
	DBDHeadMenu:SetSize(300,200) 
	DBDHeadMenu:SetTitle("Head Model")
	
	local bottompos = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )

		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhillbilly/hillbilly_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhillbilly/hillbilly_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhillbilly/hillbilly_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhillbilly/hillbilly_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhillbilly/hillbilly_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 5")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdhillbilly/hillbilly_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 6")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbdhillbilly/hillbilly_head7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_head 7")
		end
			
		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help("			---------- Body model ----------			")

	local DBDBodyMenu = vgui.Create("DFrame", panel)
	DBDBodyMenu:SetVisible(true)
	DBDBodyMenu:SetDraggable(false)
	DBDBodyMenu:ShowCloseButton(false)
	DBDBodyMenu:SetBackgroundBlur(false)
	DBDBodyMenu:SetDeleteOnClose(false)  
	DBDBodyMenu:SetPos(bottompos)
	DBDBodyMenu:SetSize(300,200) 
	DBDBodyMenu:SetTitle("Body Model")
	
	local bottompos = panel:AddItem(DBDBodyMenu)
	
	local  DBDBodyMenuScroll = vgui.Create( "DScrollPanel", DBDBodyMenu )
	DBDBodyMenuScroll:Dock( FILL )
	 
	local  DBDBodyMenuList = vgui.Create( "DIconLayout", DBDBodyMenuScroll )
	DBDBodyMenuList:Dock( FILL ) 
	DBDBodyMenuList:SetSpaceY( 10 ) 
	DBDBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhillbilly/hillbilly_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhillbilly/hillbilly_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhillbilly/hillbilly_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhillbilly/hillbilly_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_body 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhillbilly/hillbilly_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_body 5")
		end


		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
	local DBDWeaponMenu = vgui.Create("DFrame", panel)
	DBDWeaponMenu:SetVisible(true)
	DBDWeaponMenu:SetDraggable(false)
	DBDWeaponMenu:ShowCloseButton(false)
	DBDWeaponMenu:SetBackgroundBlur(false)
	DBDWeaponMenu:SetDeleteOnClose(false)  
	DBDWeaponMenu:SetPos(bottompos)
	DBDWeaponMenu:SetSize(300,200)
	DBDWeaponMenu:SetTitle("Weapon Model")
	
	local bottompos = panel:AddItem(DBDWeaponMenu)
	
	local  DBDWeaponMenuScroll = vgui.Create( "DScrollPanel", DBDWeaponMenu )
	DBDWeaponMenuScroll:Dock( FILL )
	 
	local  DBDWeaponMenuList = vgui.Create( "DIconLayout", DBDWeaponMenuScroll )
	DBDWeaponMenuList:Dock( FILL ) 
	DBDWeaponMenuList:SetSpaceY( 10 ) 
	DBDWeaponMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "wepicons/hillbilly/hillbilly_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/hillbilly/hillbilly_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/hillbilly/hillbilly_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/hillbilly/hillbilly_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/hillbilly/hillbilly_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/hillbilly/hillbilly_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/hillbilly/hillbilly_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/hillbilly/hillbilly_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/hillbilly/hillbilly_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/hillbilly/hillbilly_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/hillbilly/hillbilly_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep11.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/hillbilly/hillbilly_wep12.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_hillbilly_weapon models/dbd/wepmodels/hillbilly_wep12.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDHillbilly_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local revcd = bot:GetNWInt('DBDHillbilly_PowerCD',0)
	local sprinting = bot:GetNWBool('DBDHillbilly_Sprinting',false)
	local revving = bot:GetNWBool('DBDHillbilly_Revving',false)
	local overheated = bot:GetNWBool('DBDHillbilly_OverHeated',false)
	local bottbl = {npc_drg_dbdhillbilly = true, npc_drg_dbdhillbillyteam = true}
	if bottbl[bot:GetClass()] then
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)
	
	surface.SetFont( "HudSelectionText" ) 
	

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdhillbilly/dbdhillbilly_icon")) 
	
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	-- Temperature count
	local temp = bot:GetNWInt('DBDHillbilly_Temp', 0)
	surface.SetFont( "HudNumbers" )
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 )
	surface.DrawText( temp, true )
	surface.SetFont( "HudSelectionText" )
 
	
	------------------- Button Binding ----------------------------------------------


	------------------- Chainsaw Bar ----------------------------------------------	
	if CurTime() > dispcd then

	local chargevalue = bot:GetNWFloat('DBDHillbilly_RevFraction',0)

	if revving == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25  - boxH / 2, boxW*1, boxH*0.2 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.25  - boxH / 2, boxW*DBD_SmoothedProgress("hillbilly_chainsaw", chargevalue), boxH*0.18 )
	end
	
	--------------- CS cooldown ----------------------------
	if revving == false and sprinting == false and CurTime() > revcd and overheated == false then
	
	surface.SetTextColor( col.r, col.g, col.b )
	if bot:GetNWInt('DBDHillbilly_CSCD',0) == 0 then
	

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2")))
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )

	surface.SetTextPos( scrw / 2 + boxW *0.12, scrh / 1.11  - boxH / 0.9 ) 
	surface.DrawText( "Rev",true)	
	

	surface.SetTextPos( scrw / 2 + boxW *0.09, scrh / 1.11  - boxH / 1.05 ) 
	surface.DrawText( "Chainsaw",true)
	else
	end
	end
	
	if revving == true then
	surface.SetTexture(DBDIcon("overlays/dbdhillbilly/chainsaw")) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.54, scrh / 1.37  - boxH / 2, boxW*0.15, boxH*0.6 )	
	end
	
	end
	end

end
end )

CreateConVar( "dbd_huntress_aiminthrowdist", 2500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_aihatchetcd", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_hatchetdamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_aimspeedmulti", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_instakillhatchets", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_haslullabye", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_lullabyevol", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_wanderdistance", 	3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_huntress_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_huntress_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_huntresss_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntresss_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_weapon", "models/dbd/wepmodels/huntress_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_huntress_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Huntress",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingshuntress", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_TheHuntress", "The Huntress", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_huntress_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_huntress_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_huntress_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_huntress_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "(AI) Min Aim Dist", "dbd_huntress_aiminthrowdist", 600, 5000 )
		panel:ControlHelp("How close until she starts aiming? (Default : 2500)")
		
		panel:NumSlider( "(AI) Throw Cooldown", "dbd_huntress_aihatchetcd", 2, 6,0 )
		panel:ControlHelp("How long until she can start aiming again after throwing a hatchet? (Default : 4)")
		
		panel:NumSlider( "Hatchet Damage", "dbd_huntress_hatchetdamage", 1, 100,0 )
		panel:ControlHelp("How much damage does the hatchet deal?(Default : 50)")
		
		panel:NumSlider( "Aim Move Speed Multi", "dbd_huntress_aimspeedmulti", 0.25, 1.25 )
		panel:ControlHelp("How much is the default speed multiplied when aiming? (Default : 1)")
		
		panel:NumSlider( "Lullaye Volume", "dbd_huntress_lullabyevol", 0.25, 1 )
		panel:ControlHelp("How loud is the lullabye?(Default : 0.8)")
		
		panel:CheckBox( "Insta kill Hatchets","dbd_huntress_instakillhatchets")
		panel:ControlHelp("ent:TakeDamage(ent:GetMaxHealth()) (Iridescent head code)")
		
		panel:CheckBox( "Random Cosmetics","dbd_huntress_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Head model ----------			")

	local DBDHeadMenu = vgui.Create("DFrame", panel)
	DBDHeadMenu:SetVisible(true)
	DBDHeadMenu:SetDraggable(false)
	DBDHeadMenu:ShowCloseButton(false)
	DBDHeadMenu:SetBackgroundBlur(false)
	DBDHeadMenu:SetDeleteOnClose(false)  
	DBDHeadMenu:SetPos(bottompos)
	DBDHeadMenu:SetSize(300,200) 
	DBDHeadMenu:SetTitle("Head Model")
	
	local bottompos = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhuntress/huntress_mask1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhuntress/huntress_mask2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhuntress/huntress_mask3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhuntress/huntress_mask4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhuntress/huntress_mask6.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdhuntress/huntress_mask5.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_head 5")
		end
		
		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help("			---------- Body model ----------			")

	local DBDBodyMenu = vgui.Create("DFrame", panel)
	DBDBodyMenu:SetVisible(true)
	DBDBodyMenu:SetDraggable(false)
	DBDBodyMenu:ShowCloseButton(false)
	DBDBodyMenu:SetBackgroundBlur(false)
	DBDBodyMenu:SetDeleteOnClose(false)  
	DBDBodyMenu:SetPos(bottompos)
	DBDBodyMenu:SetSize(300,200) 
	DBDBodyMenu:SetTitle("Body Model")
	
	local bottompos = panel:AddItem(DBDBodyMenu)
	
	local  DBDBodyMenuScroll = vgui.Create( "DScrollPanel", DBDBodyMenu )
	DBDBodyMenuScroll:Dock( FILL )
	 
	local  DBDBodyMenuList = vgui.Create( "DIconLayout", DBDBodyMenuScroll )
	DBDBodyMenuList:Dock( FILL ) 
	DBDBodyMenuList:SetSpaceY( 10 ) 
	DBDBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdhuntress/huntress_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdhuntress/huntress_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdhuntress/huntress_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdhuntress/huntress_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdhuntress/huntress_Body6.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdhuntress/huntress_Body5.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntresss_body 5")
		end

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
	local DBDWeaponMenu = vgui.Create("DFrame", panel)
	DBDWeaponMenu:SetVisible(true)
	DBDWeaponMenu:SetDraggable(false)
	DBDWeaponMenu:ShowCloseButton(false)
	DBDWeaponMenu:SetBackgroundBlur(false)
	DBDWeaponMenu:SetDeleteOnClose(false)  
	DBDWeaponMenu:SetPos(bottompos)
	DBDWeaponMenu:SetSize(300,200) 
	DBDWeaponMenu:SetTitle("Weapon Model")
	
	local bottompos = panel:AddItem(DBDWeaponMenu)
	
	local  DBDWeaponMenuScroll = vgui.Create( "DScrollPanel", DBDWeaponMenu )
	DBDWeaponMenuScroll:Dock( FILL )
	 
	local  DBDWeaponMenuList = vgui.Create( "DIconLayout", DBDWeaponMenuScroll )
	DBDWeaponMenuList:Dock( FILL ) 
	DBDWeaponMenuList:SetSpaceY( 10 ) 
	DBDWeaponMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "wepicons/huntress/huntress_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/huntress/huntress_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/huntress/huntress_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/huntress/huntress_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/huntress/huntress_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/huntress/huntress_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/huntress/huntress_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/huntress/huntress_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/huntress/huntress_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_huntress_weapon models/dbd/wepmodels/huntress_wep9.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDHuntress_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdhuntress = true, npc_drg_dbdhuntressteam = true}
	if bottbl[bot:GetClass()] then
	
	local dispcd = bot:GetNWInt('DBDHuntr_DispCD',0)
	local aiming = bot:GetNWBool('DBDHuntress_Aiming',false)

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdhuntress/dbdhuntress_icon"))
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	-- Hatchet count
	local hatchets = bot:GetNWInt('DBDHuntress_HatchetCount', 0)
	surface.SetFont( "HudNumbers" )
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 )
	surface.DrawText( hatchets, true )
	surface.SetFont( "HudSelectionText" )

	if CurTime() > dispcd and (hatchets > 0 or aiming == true) then
	
	local bind = "+attack2"
	local text = "Aim Hatchet"
	
	if aiming == true then
	bind = "+attack"
	text = "Cancel"
	end

	surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.065, scrh / 1.18  - boxH / 2 ) 
	surface.DrawText(text) 
	
	end




	end
	end
 end )