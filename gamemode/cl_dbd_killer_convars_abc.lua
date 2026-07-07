CreateConVar( "dbd_clown_bottles", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_reloadtime", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_aiaimtime", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_aimmovemulti", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_aibottlecd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_reloadmovemulti", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_bottledirectdamage", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gasdamagerate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gasdamage", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gasarea", 200, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gaslifetime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gaspenaltytime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_gasmulti", 0.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_givegaspenalty", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_hasblureffect", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_wanderdistance", 	3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_spotduration", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_clown_wipelimit", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_clown_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_clown_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_clown_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_clown_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_weapon", "models/dbd/wepmodels/clown_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_clown_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Clown",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsclown", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_Clown", "The Clown", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_clown_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_clown_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_clown_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_clown_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Bottles", "dbd_clown_bottles", 1, 20,0 )
		panel:ControlHelp("Maxmimum amount of bottles he can have. (Default : 4)")
		
		panel:NumSlider( "Reload Time", "dbd_clown_reloadtime", 1, 10 )
		panel:ControlHelp("How long does it take to reload bottles? (Default : 4)")
		
		panel:NumSlider( "Aim Move Speed Multi", "dbd_clown_aimmovemulti", 0.25, 1.25 )
		panel:ControlHelp("Multiplies his default move speed by this amount when aiming. (Default : 1)")
		
		panel:NumSlider( "Reload Move Speed Multi", "dbd_clown_reloadmovemulti", 0.25, 1.25 )
		panel:ControlHelp("Multiplies his default move speed by this amount when reloading. (Default : 0.5)")
		
		panel:NumSlider( "(AI) Bottle Aim Time", "dbd_clown_aiaimtime", 0.25, 5 )
		panel:ControlHelp("How long until he can throw his bottle after aiming? (Default : 1)")
		
		panel:NumSlider( "(AI) Bottle Cooldown", "dbd_clown_aibottlecd", 0.1, 10 )
		panel:ControlHelp("How long until he can throw bottles when spawned or after throwing a bottle. (Default : 2)")
		
		panel:Help(" ")
		panel:Help("			---------- Bottle settings ----------			")
		
		panel:NumSlider( "Direct Bottle Damage", "dbd_clown_bottledirectdamage", 0, 100,0 )
		panel:ControlHelp("How much damage does the bottle deal when directly hitting an enemy? (Default : 15)")
		
		panel:NumSlider( "Gas Damage Rate", "dbd_clown_gasdamagerate", 0.25, 10 )
		panel:ControlHelp("How frequent does the gas deal damage? (Default : 1)")
		
		panel:NumSlider( "Gas Damage", "dbd_clown_gasdamage", 1, 100,0 )
		panel:ControlHelp("How much damage does the gas deal? (Default : 8)")
		
		panel:NumSlider( "Gas Area", "dbd_clown_gasarea", 50, 600,0 )
		panel:ControlHelp("How big is the gas area? (Default : 200)")
		
		panel:NumSlider( "Gas Lifetime", "dbd_clown_gaslifetime", 2, 30,0 )
		panel:ControlHelp("How long does the gas last? (Default : 6)")
		
		panel:NumSlider( "Gas Slowdown Multi (Player Only)", "dbd_clown_gasmulti", 0.1, 1.25 )
		panel:ControlHelp("Players will have their move speed mutliplied by this amount. (Default : 0.25)")
		
		panel:NumSlider( "Gas Penalty Time", "dbd_clown_gaspenaltytime", 1, 10,0 )
		panel:ControlHelp("How long does an enemy get penalized for when getting hit with the gas? (Default : 3)")
		
		panel:CheckBox( "Has Gas Penalty","dbd_clown_givegaspenalty")
		panel:ControlHelp("Should the gas give a slowdown penalty?")
		
		panel:CheckBox( "Has Penalty Blur","dbd_clown_hasblureffect")
		panel:ControlHelp("Should the gas give the player a blur effect when getting penalized?")

		panel:CheckBox( "Random Cosmetics","dbd_clown_randomc")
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
		button1:SetImage( "customicons/dbdclown/clown_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdclown/clown_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdclown/clown_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdclown/clown_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdclown/clown_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 5")
		end

		
		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdclown/clown_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_head 6")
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
		button1:SetImage( "customicons/dbdclown/clown_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdclown/clown_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdclown/clown_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdclown/clown_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdclown/clown_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 5")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdclown/clown_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_body 6")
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
		button1:SetImage( "wepicons/clown/clown_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/clown/clown_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/clown/clown_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/clown/clown_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/clown/clown_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/clown/clown_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/clown/clown_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/clown/clown_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/clown/clown_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/clown/clown_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_clown_weapon models/dbd/wepmodels/clown_wep10.mdl")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDClown_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local colbot = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"

	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdclown = true, npc_drg_dbdclownteam = true}
	if bottbl[bot:GetClass()] then
	local bottles = bot:GetNWInt('DBDClown_Bottles',4)
	local maxbottles = bot:GetNWInt('DBDClown_MaxBottles',4)
	local powercd = bot:GetNWInt('DBDClown_PowerCD',0)
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	
	surface.SetFont( "HudSelectionText" ) 

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdclown/dbdclown_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	------- Bottle Count -------
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( colbot.r, colbot.g, colbot.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( bottles,true)	
	surface.SetFont( "HudSelectionText" ) 

			---- Range Attack ----
		local num = 0.06
		local num2 = -0.1
		
		if bottles != maxbottles then
			num = 0.26
			num2 = 0.1
		end
		
		
		if CurTime() > powercd then
		
	
		if bottles != 0 then
	
		if bot:GetNWBool('DBDClown_Aiming',false) == false then

				surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
				surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
		
				surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.11 - boxH / 0.9 ) 
				surface.DrawText( "Throw",true)	
			
				surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.11 - boxH / 1.05 ) 
				surface.DrawText( "Bottle",true)
		
		else
	

				surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
				surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
		
				surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.1 - boxH / 0.9 ) 
				surface.DrawText( "Cancel",true)	
		
	end
	
	end
	
	
	end
		---- Reload Bottles ----	
	
	local r1 = -0.15
	local r2 = -0.33
	
	if bottles == 0 then
		r1 = 0.05
		r2 = -0.14
	end

	if bot:GetNWBool('DBDClown_Reloading',false) == false then
	
	
		if bottles != maxbottles and CurTime() > powercd then
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Reload",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
		end

	else
	---------- Reload Bar ------------
	local maxvalue =  bot:GetNWInt('DBDClown_ReloadTime',0)*1000
	local rvalue = bot:GetNWInt('DBDClown_ReloadDur',0)*3
	rvalue = DBD_SmoothedProgress("clown_reload", rvalue/maxvalue)
	
	surface.SetTexture(DBDIcon("overlays/dbdclown/bottle")) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.3 - boxH / 2, boxW*0.1, boxH*0.4 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW-rvalue, boxH*0.2 )
	end
	

	
	end
	end
end )

CreateConVar( "dbd_chucky_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_chucky_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_chucky_footfall", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_powercd", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_tiptoedur", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_dashdamage", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_dashspeedmulti", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_sneakmovemulti", 0.9, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_leapforceadd", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_chargerate", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_dashtime", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_ffallmin", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_ffalmax", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_skin", "models/dbd/chucky_skin1_ref.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_wep", "models/dbd/wepmodels/chucky_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_chucky_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_chucky_randomwep", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD Chucky",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsChucky", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheChuck", "The Good Guy", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_chucky_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_chucky_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_chucky_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_chucky_power")
		panel:ControlHelp("Toggles use of their power")	

		panel:CheckBox( "Enable Footfall","dbd_chucky_footfall")
		panel:ControlHelp("Toggles use of his footfalls")	

		panel:NumSlider( "Power Cooldown", "dbd_chucky_powercd", 1, 30,0 )
		panel:ControlHelp("Power goes on cooldown for this many seconds after exiting Hidey-Ho Mode (Default : 8)")

		panel:NumSlider( "Hidey-Ho Duration", "dbd_chucky_tiptoedur", 5, 60,0 )
		panel:ControlHelp("How long Hidey-Ho mode stays active for (Default : 20)")

		panel:NumSlider( "Hidey-Ho Speed Multi", "dbd_chucky_sneakmovemulti", 0.25, 1 )
		panel:ControlHelp("Move Speed is multiplied by this amount when in Hidey-Ho mode (Default : 0.9)")

		panel:NumSlider( "FootFall Spawnrate Min", "dbd_chucky_ffallmin", 1, 20,0 )
		panel:ControlHelp("Minimum time before random footfalls spawn around enemies (Default : 1)")

		panel:NumSlider( "FootFall Spawnrate Max", "dbd_chucky_ffalmax", 1, 20,0 )
		panel:ControlHelp("Maximum time before random footfalls spawn around enemies (Default : 3)")

		panel:NumSlider( "Leap Damage", "dbd_chucky_dashdamage", 5, 120,0 )
		panel:ControlHelp("How mch damage is dealt when landing a leap attack (Default : 60)")

		panel:NumSlider( "Leap Force Add", "dbd_chucky_leapforceadd", 50, 400,0 )
		panel:ControlHelp("How much extra force is added when leaping (Default : 100)")

		panel:NumSlider( "Dash Charge Rate", "dbd_chucky_chargerate", 0.5, 4.5 )
		panel:ControlHelp("How fast the charge builds up to start dashing (Default : 1.5)")

		panel:NumSlider( "Dash Duration", "dbd_chucky_dashtime", 0.5, 4.5 )
		panel:ControlHelp("How long a dash lasts before leaping (Default : 1.5)")

		panel:NumSlider( "Dash Speed Multi", "dbd_chucky_dashspeedmulti", 0.25, 3 )
		panel:ControlHelp("Move Speed is multiplied by this amount when dashing (Default : 2)")
 
		panel:CheckBox( "Random Skin","dbd_chucky_randomc")
		panel:ControlHelp("Toggles random skins on spawn")

		panel:CheckBox( "Random Weapon","dbd_chucky_randomwep")
		panel:ControlHelp("Toggles random weapon model on spawn")

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Skin ----------			")

	local DBDHeadMenu = vgui.Create("DFrame", panel)
	DBDHeadMenu:SetVisible(true)
	DBDHeadMenu:SetDraggable(false)
	DBDHeadMenu:ShowCloseButton(false)
	DBDHeadMenu:SetBackgroundBlur(false)
	DBDHeadMenu:SetDeleteOnClose(false)  
	DBDHeadMenu:SetPos(bottompos)
	DBDHeadMenu:SetSize(300,200) 
	DBDHeadMenu:SetTitle("Skin")
	
	local bottompos = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(140,140)
		button1:SetImage( "customicons/dbdgoodguy/chucky_skin1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_skin models/dbd/chucky_skin1_ref.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(140,140)
		button2:SetImage( "customicons/dbdgoodguy/chucky_skin2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_skin models/dbd/chucky_skin2_ref.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(140,140)
		button3:SetImage( "customicons/dbdgoodguy/tiffany_icon.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_skin models/dbd/chucky_skin3_ref.mdl")
		end
		
	------------------------------------------------------------------------------------------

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
		button1:SetSize(100,100)
		button1:SetImage( "customicons/dbdgoodguy/chucky_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(100,100)
		button2:SetImage( "customicons/dbdgoodguy/chucky_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(100,100)
		button3:SetImage( "customicons/dbdgoodguy/chucky_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep3.mdl")
		end

		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(100,100)
		button4:SetImage( "customicons/dbdgoodguy/chucky_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep4.mdl")
		end

		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(100,100)
		button5:SetImage( "customicons/dbdgoodguy/chucky_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep5.mdl")
		end

		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(100,100)
		button6:SetImage( "customicons/dbdgoodguy/chucky_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_chucky_wep models/dbd/wepmodels/chucky_wep6.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDChucky_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	


	if ply:DrG_IsPossessing() then
		
		local bot = ply:DrG_Possessing()
		local bottbl = {npc_drg_dbdchucky = true, npc_drg_dbdchuckyteam = true}

		if bottbl[bot:GetClass()] then		
		local tiptoe = bot:GetNWBool('DBDChuck_TipToe',false)
		local charging = bot:GetNWBool('DBDChuck_Charging',false)
		local dashing = bot:GetNWBool('DBDChuck_Dashing',false)
		local cooldown = bot:GetNWInt('DBDChuck_Cooldown',0)
		local cdtext = bot:GetNWInt('DBDChuck_CDText',0)
		local ttoetext = bot:GetNWInt('DBDChuck_TToeText',0)
		local charges = bot:GetNWInt('DBDChuck_Charges',0)
		local dispcd = bot:GetNWInt('DBDChuck_DispCD',0)

		local maxvalue =  100
		local setvalue = charges
		setvalue = DBD_SmoothedProgress("chucky_charge", setvalue/maxvalue)
		----- Power Icon -----
		if tiptoe then
			surface.SetTexture(DBDIcon("overlays/dbdgoodguy/goodguy_icon2")) 
		else
			surface.SetTexture(DBDIcon("overlays/dbdgoodguy/goodguy_icon1")) 
		end
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	-------------------- Charge Bar ---------------------------------------------
	
	if charging then
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2, boxW*1, boxH*0.2 )	
		
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.15 - boxH / 2, math.min(boxW*1,(boxW*setvalue)+25), boxH*0.18 )	
		end

	
		------ Tip Toe Duration ------
		if tiptoe and !dashing and !charging  then
			surface.SetFont( "HudNumbers" ) 
			surface.SetTextColor( col.r, col.g, col.b, 70 )
			surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
			surface.DrawText( ttoetext,true)
		
			end		


		------ Cooldown ------
	if !tiptoe and !dashing and !charging and CurTime() > dispcd then
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 

		if CurTime() < cooldown then
			surface.DrawText( cdtext,true)	
		end

	end



		------ Button Prompts ---

		if  !dashing and !charging and CurTime() > cooldown and CurTime() > dispcd then
	
			surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
			

			
			if tiptoe then
				surface.SetDrawColor( Color(255,0,0,128) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *-0.4, scrh / 1.197 - boxH / 2, boxW*0.18, boxH*0.45 )
				
				surface.SetFont( "HudSelectionText" ) 
				surface.SetTextColor( col.r, col.g, col.b )
				surface.SetTextPos( scrw / 2 + boxW *-0.2, scrh / 1.175 - boxH / 2 ) 				
				surface.DrawText( "Exit Hidey-Ho Mode") 
			else
				surface.SetDrawColor( Color(255,0,0,128) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.197 - boxH / 2, boxW*0.18, boxH*0.45 )
				
				surface.SetFont( "HudSelectionText" ) 
				surface.SetTextColor( col.r, col.g, col.b )
				surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.175 - boxH / 2 ) 
				surface.DrawText( "Enter Hidey-Ho Mode") 
			end
			
			end


			if tiptoe and !dashing and !charging and CurTime() > dispcd then
	
				surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
				
				surface.SetDrawColor( Color(255,0,0,128) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *0.12, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
				
				surface.SetFont( "HudSelectionText" ) 
				surface.SetTextColor( col.r, col.g, col.b )
				surface.SetTextPos( scrw / 2 + boxW *0.28, scrh / 1.175 - boxH / 2 ) 
				surface.DrawText( "Slice & Dice") 
		end			

	end

end
	
end )

hook.Add("HUDPaint", "DBDAuras_ChuckyFootfall", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	local aura_mat2 = Material("models/shadertest/predator")
	cam.Start3D()
		for k,v in pairs(ents.FindByClass("prop_dynamic")) do
			if v:GetModel() == "models/dbd/wepmodels/chucky_foot.mdl" and v:GetNWBool('DBDChucky_footfall',false) == true and ply:GetPos():Distance(v:GetPos()) <= 1500 then

			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0

			render.SetColorModulation(200,200,200)
			render.SetBlend(0.5)
				
				

				render.ModelMaterialOverride(aura_mat)
				
				if ply:DrG_IsPossessing() then
					v:SetNoDraw(true)
				else
					v:DrawModel()
				end
			end

		end
	cam.End3D()
end)

CreateConVar( "dbd_cannibal_maxcscharges", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_csgainrate", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_csgainamount", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_drainrate", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_drainamount", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_csdamage", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_csrevtime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_csspeedmulti", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_revspeedmulti", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_accelerate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_accelerateamount", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_wanderdistance", 	3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cannibal_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_cannibal_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_cannibal_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cannibal_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_weapon", "models/dbd/wepmodels/cannibal_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_cannibal_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD cannibal",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingscannibal", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_Cannibal", "The Cannibal", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_cannibal_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_cannibal_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_cannibal_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_cannibal_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Max ChainsawCharges", "dbd_cannibal_maxcscharges", 50, 300,0 )
		panel:ControlHelp("Maximum amount of chainsaw charges allowed. (Default : 100)")
		
		panel:NumSlider( "Passive Charge Gain Rate", "dbd_cannibal_csgainrate", 0.1, 1 )
		panel:ControlHelp("how fast does he regain chainsaw charges? (Default : 0.1)")
		
		panel:NumSlider( "Passive Charge Gain Amount", "dbd_cannibal_csgainamount", 0.1, 10 )
		panel:ControlHelp("how many charges does he gain? (Default : 2)")
		
		panel:NumSlider( "CS Drain Rate", "dbd_cannibal_drainrate",  0.1, 1 )
		panel:ControlHelp("how fast do his chainsaw charges drain while chainsaw sweeping? (Default : 0.1)")
		
		panel:NumSlider( "CS Drain Amount", "dbd_cannibal_drainamount", 0.1, 10 )
		panel:ControlHelp("How many charges does he drain when chainsaw sweeping? (Default : 1.25)")
		
		panel:NumSlider( "Chainsaw Damage", "dbd_cannibal_csdamage", 10,200,0  )
		panel:ControlHelp("Sets their HP to this amount (Default : 100)")
		
		panel:NumSlider( "Chainsaw Rev Time", "dbd_cannibal_csrevtime", 1,6,0  )
		panel:ControlHelp("How long does it take for the chainsaw to fully rev? (Default : 3)")
	
		panel:NumSlider( "Rev Speed Multi", "dbd_cannibal_revspeedmulti", 0.4, 2 )
		panel:ControlHelp("Multiplies his speed by this amount when revving (Default : 0.75)")	
		
		panel:NumSlider( "Chainsaw Speed Multi", "dbd_cannibal_csspeedmulti", 1, 2 )
		panel:ControlHelp("Multiplies his speed by this amount when chainsaw sweeping (Default : 1.25)")	
		
		panel:CheckBox("Allow Acceleration","dbd_cannibal_accelerate")
		panel:ControlHelp("Should he be allowed to accelerate when chainsaw sweeping?")
		
		panel:NumSlider( "Accelerate Amount", "dbd_cannibal_accelerateamount", 1,20,0  )
		panel:ControlHelp("How much does he accelerate per half second? (Default : 8)")

		panel:CheckBox("Random Cosmetics","dbd_cannibal_randomc")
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
		button1:SetImage( "customicons/dbdcannibal/cannibal_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdcannibal/cannibal_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdcannibal/cannibal_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_head 3")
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
		button1:SetImage( "customicons/dbdcannibal/cannibal_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdcannibal/cannibal_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdcannibal/cannibal_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_body 3")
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
		button1:SetImage( "wepicons/cannibal/cannibal_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_weapon models/dbd/wepmodels/cannibal_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/cannibal/cannibal_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_weapon models/dbd/wepmodels/cannibal_wep2.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/cannibal/cannibal_wep3.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cannibal_weapon models/dbd/wepmodels/cannibal_wep3.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDCannibal_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdcannibal = true, npc_drg_dbdcannibalteam = true}
	if bottbl[bot:GetClass()] then
	local dispcd = bot:GetNWInt('DBDCannibal_DispCD',0)
	local cscharges = bot:GetNWInt('DBDCannibal_Charges',100)
	local maxcscharges = bot:GetNWInt('DBDCannibal_MaxCharges',100)*5
	cscharges = DBD_SmoothedProgress("cannibal_charges", cscharges/maxcscharges)

	local chargetime = bot:GetNWInt('DBDCannibal_ChargeCD',0)*1000
	local maxcharges = bot:GetNWInt('DBDCannibal_MaxChargeCD',3)*3
	chargetime = DBD_SmoothedProgress("cannibal_rev", chargetime/maxcharges)
	
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdcannibal/dbdcannibal_icon")) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetFont( "HudSelectionText" ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	 
	 
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.165 + scrh * 0.04 - boxH / 2.6, boxW*0.2, boxH*0.15 )		
	

	if sweeping == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end

	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.165 + scrh * 0.04 - boxH / 2.6, boxW*cscharges, boxH*0.15 )
	------------------- Button Binding ----------------------------------------------

if CurTime() > dispcd then


	if bot:GetNWBool('DBDCannibal_Sweeping',false) == false then
	
		if bot:GetNWBool('DBDCannibal_Revving',false) == false then 
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.12, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetTextPos( scrw / 2 + boxW *0.05, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Use Chainsaw",true)
		end
		
		else

		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.12, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetTextPos( scrw / 2 + boxW *0.05, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Cancel Chainsaw",true)
	
		end
	


	
	-------------- Power Bar -------------------------------------------------------

	
	if bot:GetNWBool('DBDCannibal_Revving',false) == true then

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )

	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.25 - boxH / 2.6, boxW-chargetime/1, boxH*0.18 )
	end
	
	
	
	if bot:GetNWBool('DBDCannibal_Sweeping',false) == true then


	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )

	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.25 - boxH / 2.6, boxW*cscharges, boxH*0.18 )
	end
	
end

	
	end
	end
end )

CreateConVar( "dbd_blight_dashes", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_dashmovemulti", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_dashduration", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_dashcd", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_fatiguetime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_gracetime", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_blight_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_blight_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_blight_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_weapon", "models/dbd/wepmodels/blight_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_blight_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD blight",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsblight", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Traversal Killers", "DBDKillerSettings_Blight", "The Blight", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_blight_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_blight_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_blight_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_blight_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Dash Amount", "dbd_blight_dashes", 1, 12,0 )
		panel:ControlHelp("Maxmimum amount of dashes he can have. (Default : 6)")
		
		panel:NumSlider( "Dash Move Multi", "dbd_blight_dashmovemulti", 2, 4 )
		panel:ControlHelp("His default move speed is multiplied by this amount when dashing (Default : 3)")
		
		panel:NumSlider( "Dash Duration", "dbd_blight_dashduration", 1, 12,0 )
		panel:ControlHelp("How long can he dash without crashing into a wall before being forced into fatigue (Default : 4)")
		
		panel:NumSlider( "Dash Cooldown", "dbd_blight_dashcd", 0, 24,0 )
		panel:ControlHelp("His power cooldown after exiting fatigue. (Default : 8)")
		
		panel:NumSlider( "Fatigue Time", "dbd_blight_fatiguetime", 1, 10,0 )
		panel:ControlHelp("How long his fatigue time is. (Default : 3)")
		
		panel:NumSlider( "Collide Dash Period", "dbd_blight_gracetime", 0.5, 2 )
		panel:ControlHelp("Gets forced into fatigue if he doesnt dash within this time period after colliding with a wall. (Default : 1.25)")
		
		panel:CheckBox( "Random Cosmetics","dbd_blight_randomc")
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
		button1:SetImage( "customicons/dbdblight/blight_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdblight/blight_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdblight/blight_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdblight/blight_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_head 4")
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
		button1:SetImage( "customicons/dbdblight/blight_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdblight/blight_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdblight/blight_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdblight/blight_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_body 4")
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
		button1:SetImage( "wepicons/blight/blight_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_weapon models/dbd/wepmodels/blight_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/blight/blight_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_weapon models/dbd/wepmodels/blight_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/blight/blight_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_weapon models/dbd/wepmodels/blight_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/blight/blight_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_blight_weapon models/dbd/wepmodels/blight_wep4.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDBlight_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdblight = true, npc_drg_dbdblightteam = true}
	if bottbl[bot:GetClass()] then 
	
	local charges = bot:GetNWInt('DBDBlightCharges')
	local lethal = bot:GetNWBool('DBDBlight_LethalRushing',false)
	local fatigued = bot:GetNWBool('DBDBlight_Fatigued',false)
	local dispcd = bot:GetNWInt('DBDBlight_DispCD',0)
	local powerCD = bot:GetNWInt('DBDBlight_PowerCD',0)
	local maxCD = bot:GetNWInt('DBDBlight_MaxCD',0)
	local regencd = math.Clamp((maxCD > 0) and (powerCD / maxCD) or 0, 0, 1)
	
	
	----------------------- Base ---------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	
	surface.SetFont( "HudSelectionText" ) 	
	
	surface.SetTexture(DBDIcon("overlays/blight/blight_powericon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )	
	
	------- Charge Count -------
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	
	if fatigued == false then
	surface.DrawText( charges,true)
	else
	surface.DrawText( "0",true)
	end
	
	surface.SetFont( "HudSelectionText" ) 


	----------------------- Button Bindings ---------------------------------------
	if regencd <= 0 and CurTime() > dispcd then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.18 - boxH / 2 )
	surface.DrawText( "Rush")

	end
	
	----------------------- Cooldown Bar ---------------------------------------
	
	if regencd > 0 then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("blight_cooldown", regencd, true), boxH*0.18 )
	end
	
	
	end
	end
end )

CreateConVar( "dbd_artist_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_artist_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_artist_maxcrows", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowregentime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowregenamount", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_allowpatrolcrow", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_allowpierce", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowscale", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crownonlethaldmg", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowlethaldmg", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowbonusdmg", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_crowbonusdmgdist", 150, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_weapon", "models/dbd/wepmodels/artist_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_artist_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD artist",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsartist", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_Artist", "The Artist", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_artist_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_artist_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_artist_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_artist_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Max Crows", "dbd_artist_maxcrows", 1, 25,0 )
		panel:ControlHelp("Maximum amount of crows that can be held/active at a time. (Default : 4)")
		
		panel:NumSlider( "Regen Time", "dbd_artist_crowregentime", 0.45,10 )
		panel:ControlHelp("How long it takes to regenerate more crows (Default : 3)")
		
		panel:NumSlider( "Regen Amount", "dbd_artist_crowregenamount", 0, 25,0 )
		panel:ControlHelp("Amount of crows gained when regenerating crows. (Default : 2)")
		
		panel:CheckBox( "Allow Patrol Crows","dbd_artist_allowpatrolcrow")
		panel:ControlHelp("Determines if she should summon/shoot crows while patrolling.")

		panel:Help(" ")
		panel:Help("			---------- Crow settings ----------			")

		panel:NumSlider( "Crow Scale", "dbd_artist_crowscale", 0.25, 2 )
		panel:ControlHelp("How big the crow is. (Default : 1.25)")
		
		panel:NumSlider( "Non Lethal Damage", "dbd_artist_crownonlethaldmg", 0,50,0 )
		panel:ControlHelp("How much damage is dealt to non swarmed enemies. (Default : 5)")
		
		panel:NumSlider( "Lethal Damage", "dbd_artist_crowlethaldmg", 0, 100,0 )
		panel:ControlHelp("How much damage is dealt to swarmed enemies. (Default : 25)")
		
		panel:NumSlider( "Bonus Damage", "dbd_artist_crowbonusdmg", 0, 50,0 )
		panel:ControlHelp("Extra damage dealt if the enemy is within a certain distance from the crows firing position. (Default : 15)")
		
		panel:NumSlider( "Bonus Damage Distance", "dbd_artist_crowbonusdmgdist", 0, 500,0 )
		panel:ControlHelp("Sets how far the enemy needs to be for the bonus damage to be applied. (Default : 150)")
		
		panel:CheckBox( "Allow Pierce","dbd_artist_allowpierce")
		panel:ControlHelp("If Enabled, instead of exploding on contact, will pass through the enemy to potentially hit other victims.")
		
		panel:CheckBox( "Random Cosmetics","dbd_artist_randomc")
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
		button1:SetImage( "customicons/dbdartist/artist_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdartist/artist_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdartist/artist_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_head 3")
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
		button1:SetImage( "customicons/dbdartist/artist_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdartist/artist_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdartist/artist_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_body 3")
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
		button1:SetImage( "wepicons/artist/artist_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_weapon models/dbd/wepmodels/artist_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/artist/artist_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_weapon models/dbd/wepmodels/artist_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/artist/artist_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_artist_weapon models/dbd/wepmodels/artist_wep3.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDArtist_PossessorPowerStuff", function()
	local pathkeys = "overlays/dbdshared/keys/"
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1

	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdartist = true, npc_drg_dbdartistteam = true}
	if bottbl[bot:GetClass()] then

	local aiming = bot:GetNWBool('DBDArtist_Aiming',false)
	local aimcd = bot:GetNWInt('DBDArtist_AimCD',0)
	local crows = bot:GetNWInt('DBDArtist_Crows',0)
	local maxcrows = bot:GetNWInt('DBDArtist_MaxCrows',0)
	local activecrows = bot:GetNWInt('DBDArtist_ActiveCrows',0)
	local regencd = bot:GetNWInt('DBDArtist_CrowRegenCD',0)*1000
	local maxcharges = bot:GetNWInt('DBDArtist_MaxChargeCD',3)*3
	local aimtype = bot:GetNWString('DBDArtist_AimType',"Free")
	local dispcd = bot:GetNWInt('DBDArtist_DisplayCD',0) 
	regencd = DBD_SmoothedProgress("artist_regen", regencd/maxcharges)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdartist/artist_powericon")) 
	surface.SetFont( "HudSelectionText" ) 
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )



	-------------- Keys ----------------------
		local num = 0.08
		local num2 = -0.1

		local r1 = -0.15
		local r2 = -0.33
		
		
	if CurTime() > dispcd then
		
		if crows == 0 then
		r1 = 0.1
		r2 = -0.1
		
		end

		if activecrows != 0 then
		num = 0.26
		num2 = 0.1
			
	if aiming == false then		
	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Shoot Crows") 
	end
	
		end

			---- Range Attack ----

	if aiming == false then
	
	
		if crows != 0 then
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Aim Crows") 
		end
	
	else

		num = 0.08
		num2 = -0.1
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Summon Crow") 
	
	end
	
	
	end

	------------- Crow Count ----------------
	
	local reloadkey = input.LookupBinding( "+reload" )
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText(  crows ,true)
	

	-------------- Power Bar -------------------------------------------------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	
	if crows != maxcrows then


	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.25 - boxH / 2.6, boxW-regencd/1, boxH*0.18 )
	
	end
	
	
	
	----------- Aim Type ---------------
	if aiming == true then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.55, scrh / 1.11 + scrh * 0.04 - boxH / 2, boxW*0.15, boxH*0.6 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextPos( scrw * 0.475 + boxW *-1.55, scrh / 1.14 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( "Aim Type : "..aimtype) 
	
	surface.SetTextPos( scrw * 0.475 + boxW *-1.39, scrh / 1.08 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( "Change ") 
	end
	
	
	end
	end 
end )

hook.Add( "HUDPaint", "DBDArtist_RepelBar", function()
	local ply = LocalPlayer()
	local nwvalue = DBD_SmoothedProgress("artist_repel", ply:GetNWInt('DBDCrowLatchCharges',0)*0.01)

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	
	if ply:GetNWBool('DBDArtist_Swarmed',false) == true then

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.2 - boxH / 2, boxW*1, boxH*0.2 )	

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.2 - boxH / 2, boxW*nwvalue, boxH*0.18 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdartist/artist_baricon"))
	
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.6, scrh / 1.26 - boxH / 2, boxW*0.12, boxH*0.6 )
	
	end
end )




-------------- Get crow outlines -------------------------------------------------------
local function GetCrowEntsDBD(bot)
local tbl = {}
        for k,v in pairs( ents.FindByClass("artist*") ) do
                if v:GetNWEntity('DBDArtist_Owner',nil) == bot then
					table.insert(tbl,v)
                end
			
        end
	return tbl
end

local function GetCrowEntsDBDGlobal()
local tbl = {}
        for k,v in pairs( ents.FindByClass("artist_crowdbd") ) do
                if v:GetNWBool('DBDCrow_Enabled',false) == true then
					table.insert(tbl,v)
                end
			
        end
	return tbl
end

local ourMat = Material( "vgui/white" )

hook.Add("HUDPaint", "DBDAuras_DBDArtistCrows", function()
		local ply = LocalPlayer()
		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdartist" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("artist_crow*")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0001050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0001550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
					
				end
	
				render.SetColorModulation(200,200,200)
	
					if dist >= 150 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end

		cam.End3D()

		else

		cam.Start3D()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

        	for k,v in pairs( ents.FindByClass("artist_crowdbd") ) do
                if v:IsValid() and v:GetNWBool('DBDCrow_Enabled',false) == true then
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0

	
				render.SetColorModulation(150,150,150)
	
					if dist >= 75 then 
					
					render.SetBlend(0.1)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		end
		cam.End3D()
		
	
		end
	end)

hook.Add("HUDPaint", "DBDAuras_DBDArtistCrowswarm", function()
		local ply = LocalPlayer()
		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdartist" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("artist_crowswarm")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
					
				end
	
				render.SetColorModulation(255,255,255)
	
					if dist >= 75 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		cam.End3D()
	
		end
	end)



-------------- Render the fog in front while aiming-------------------------------------------------------
hook.Add( "PreDrawOpaqueRenderables", "Artist_DrawArrow", function()
	local ply = LocalPlayer()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdartist = true, npc_drg_dbdartistteam = true}
	if bottbl[bot:GetClass()] then



	local aiming = bot:GetNWBool('DBDArtist_Aiming',false)
		if aiming == true then
		local dist = bot:PossessorTrace().HitPos
		local ang = (dist - bot:LocalToWorld(Vector(0,0,33)))

					render.Model( {
						model	= "models/dbd/artist_arrowdbd.mdl",
						pos		= bot:GetPos() + bot:GetForward()*25 + bot:GetUp()*15,
						angle	= bot:GetAngles(),
					})

		end
	end
	end
end )

CreateConVar( "dbd_animatronic_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_skin", "models/dbd/animatronic_skin1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_weapon", "models/dbd/wepmodels/animatronic_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_animatronic_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_animatronic_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_animatronic_dialogue", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_spawnvl", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_spawndoors", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_useaxe", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_usedoors", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_grabkill", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_grabdamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_hastespeeddur", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_hastespeedadd", 65, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_axespeedadd", 75, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_maxbubblescale", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_bubblescaletime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_mindoortime", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_maxdoortime", 35, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_axeinstakill", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_axedamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_axerespawnt", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_camsreveal", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_animatronic_camrevealtime", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD Animatronic",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsanimatronic", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_Animatronic", "The Animatronic", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_animatronic_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_animatronic_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")		

		panel:CheckBox("Teamed", "dbd_animatronic_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:CheckBox( "Spawn Doors","dbd_animatronic_spawndoors")
		panel:ControlHelp("Toggles creating security doors when spawned in")

		panel:CheckBox( "Enable Dialogue","dbd_animatronic_dialogue")
		panel:ControlHelp("Toggles use of voice lines")

		panel:CheckBox( "Spawn Voice lines","dbd_animatronic_spawnvl")
		panel:ControlHelp("Toggles voice lines when spawning (Requires 'Enable Dialogue' to be toggled on to work)")

		panel:CheckBox("Only Wipe On Kill", "dbd_animatronic_wipelimit")
		panel:ControlHelp("Toggles whether they should wipe their weapon on kill only, making them more lethal to stronger enemies.")

		panel:CheckBox("Destroy Doors", "dbd_animatronic_cankickdoors")
		panel:ControlHelp("Should they kick open locked doors?")

		panel:CheckBox("Check Lockers", "dbd_animatronic_checklockers")
		panel:ControlHelp("Enables/Disables locker interactions.")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Axe","dbd_animatronic_useaxe")
		panel:ControlHelp("Toggles using the fire axe")

		panel:CheckBox( "Use Doors","dbd_animatronic_usedoors")
		panel:ControlHelp("Toggles using security doors")

		panel:NumSlider( "(AI) Door Patrol Min", "dbd_animatronic_mindoortime", 5,60,0 )
		panel:ControlHelp("Minimum time for the bot to start looking for a door (Default : 15)")

		panel:NumSlider( "(AI) Door Patrol Max", "dbd_animatronic_maxdoortime", 6,60,0 )
		panel:ControlHelp("Maximum time for the bot to start looking for a door (Default : 35)")

		panel:Help(" ")
		panel:Help("			---------- Axe settings ----------			")	

		panel:CheckBox( "Insta kill","dbd_animatronic_axeinstakill")
		panel:ControlHelp("Toggles axe instantly killing targets")

		panel:NumSlider( "Axe Damage", "dbd_animatronic_axedamage", 5,500,0 )
		panel:ControlHelp("How much damage the axe deals (Default : 50)")

		panel:NumSlider( "Bubble Max Scale", "dbd_animatronic_maxbubblescale", 0.1,3 )
		panel:ControlHelp("How big the Axe Bubble can scale up to (Default : 1.5)")

		panel:NumSlider( "Bubble Scale Dur", "dbd_animatronic_bubblescaletime", 0.1,10 )
		panel:ControlHelp("How long it takes for the Axe Bubble to reach max size (Default : 3)")

		panel:Help(" ")
		panel:Help("			---------- Grab settings ----------			")

		panel:CheckBox( "Grab Kill","dbd_animatronic_grabkill")
		panel:ControlHelp("Toggles whether the grab kills the victim instead of dealing damage")

		panel:NumSlider( "Grab Damage", "dbd_animatronic_grabdamage", 10,1000,0 )
		panel:ControlHelp("If 'Grab Kill' is disabled, deal this amount of damage instead (Default : 50)")

		panel:Help(" ")
		panel:Help("			---------- Haste settings ----------			")

		panel:NumSlider( "Axe Speed Add", "dbd_animatronic_axespeedadd", 0,200,0 )
		panel:ControlHelp("While he doesnt have his axe, add this amount to his move speed (Default : 75)")

		panel:NumSlider( "Axe Respawn Time", "dbd_animatronic_axerespawnt", 2,80,0 )
		panel:ControlHelp("How long it takes until hes allowed to recall his axe (Default : 6)")

		panel:NumSlider( "Bubble Haste Speed Add", "dbd_animatronic_hastespeedadd", 0,200,0 )
		panel:ControlHelp("When entering the Axes bubble radius, Gain this amount of move speed for a duration (Default : 65)")

		panel:NumSlider( "Bubble Haste Dur", "dbd_animatronic_hastespeeddur", 0,60,0 )
		panel:ControlHelp("How long the Haste speed boost lasts (Default : 5)")

		panel:Help(" ")
		panel:Help("		---------- Security Cam settings ----------			")	

		panel:CheckBox( "Cams Reveal","dbd_animatronic_camsreveal")
		panel:ControlHelp("Toggles whether the cameras can reveal The Animatronic through walls")

		panel:NumSlider( "Cam Reveal Time", "dbd_animatronic_camrevealtime", 1,60,0 )
		panel:ControlHelp("How long he gets revealed for when marked by the camera (Default : 12)")
 
		panel:CheckBox( "Random Cosmetics","dbd_animatronic_randomc")
		panel:ControlHelp("Toggles random cosmetics on spawn")
		
		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help("			---------- Skin (Scroll down) ----------			")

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
	DBDBodyMenuList:SetSpaceY( 50 ) 
	DBDBodyMenuList:SetSpaceX( 50 )

	local buttonsize = 250

		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(buttonsize,buttonsize)
		button1:SetImage( "customicons/dbdanimatronic/animatronic_skin_1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(buttonsize,buttonsize)
		button2:SetImage( "customicons/dbdanimatronic/animatronic_skin_5.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin2.mdl")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(buttonsize,buttonsize)
		button3:SetImage( "customicons/dbdanimatronic/animatronic_skin_6.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(buttonsize,buttonsize)
		button4:SetImage( "customicons/dbdanimatronic/animatronic_skin_4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(buttonsize,buttonsize)
		button5:SetImage( "customicons/dbdanimatronic/animatronic_skin_3.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin5.mdl")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(buttonsize,buttonsize)
		button6:SetImage( "customicons/dbdanimatronic/animatronic_skin_7.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_skin models/dbd/animatronic_skin6.mdl")
		end

	------------------------------------------------------------------------------------------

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
		button1:SetImage( "customicons/dbdanimatronic/animatronic_wep_1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdanimatronic/animatronic_wep_4.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdanimatronic/animatronic_wep_5.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdanimatronic/animatronic_wep_3.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep4.mdl")
		end

		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdanimatronic/animatronic_wep_2.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep5.mdl")
		end

		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdanimatronic/animatronic_wep_6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/animatronic_wep6.mdl")
		end

		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/trapper/trapper_wep2.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/trapper_wep2_edit.mdl")
		end

		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/shape/shape_wep4.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_animatronic_weapon models/dbd/wepmodels/shape_wep4_edit.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDAnimatronic_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdanimatronic")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdanimatronic = true, npc_drg_dbdanimatronicteam = true}
	
	local aiming = bot:GetNWBool('DBDAnimatronic_Aiming',false)
	local hasaxe = bot:GetNWBool('DBDAnimatronic_HasAxe',false)
	local traveling = bot:GetNWBool('DBDAnimatronic_Traveling',false)
	local usingcam = bot:GetNWBool('DBDAnimatronic_UsingCam',false)
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)
	local axerespawncd = bot:GetNWInt('DBDAnimatronic_RespawnCD',0)
	local axerespawntime = bot:GetNWInt('DBDAnimatronic_RespawnTime',0)
	local axetarget = bot:GetNW2Entity('DBDAnimatronic_AxeTarget',nil)
	local useaxe = bot:GetNWBool('DBDNB_UseAxe',false)

	if bottbl[bot:GetClass()] then

	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18 - boxH / 2 ) 
	surface.SetDrawColor( Color(255,0,0,128) ) 

	surface.SetTexture(DBDIcon("overlays/dbdanimatronic/animatronic_icon1")) 
	
	if !hasaxe then
	surface.SetTexture(DBDIcon("overlays/dbdanimatronic/animatronic_icon2")) 
	end

	if IsValid(axetarget) then
	surface.SetTexture(DBDIcon("overlays/dbdanimatronic/animatronic_icon3")) 
	end



	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	for k,v in pairs(ents.GetAll()) do

	if v:GetNWBool('DBDPly_Instinct',false) == true and v != ply then

	

	----------- Killer Instinct ------------
	local pos = v:GetPos()
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/killer_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 60,pos.y -100,125,125)
		
	end
	end

	------------------- Button Binding ----------------------------------------------
	if CurTime() > dispcd then
	
	----------- Security Door Button ------------
	
	local door = ply:GetNW2Entity('DBDPly_DoorTarget',nil)
	local offset = 0.1
	if IsValid(door) and !usingcam then
	offset = 0.2
	surface.SetTexture(DBDIcon(pathkeys..BindD("+jump"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.32) , scrh / 1.22 - boxH / 2, boxW*0.2, boxH*0.75 )
	surface.SetTextPos( scrw / 2 + boxW *-0.1, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Enter")
	end



	if IsValid(axetarget) then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + offset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *offset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Grab Axe")
	else

	if hasaxe and !usingcam then
	---------- Aim/cancel Axe -------------
	if aiming == false then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + offset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *offset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Aim Axe")
	else
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + offset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *offset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Cancel Aim")		
	end

	else
	---------- Retreive Axe -------------
	if CurTime() > axerespawncd then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + offset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *offset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Retreive axe")
	else
	------- Axe Regain Count -------
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( axerespawntime,true)	
	surface.SetFont( "HudSelectionText" ) 
	
	end

	end
	
	

	end	
end

	
	end
	end
end )




hook.Add( "CalcView", "DBDAnimatronic_PlayerThirdPersonAxeRemove", function( ply, pos, angles, fov )

	if !ply:DrG_IsPossessing() and  ply:GetNWBool('DBDPly_RemovingAxe',false) == true then

	local view = {
		origin = pos - ( angles:Forward() * 66 ),
		angles = angles,
		fov = fov,
		drawviewer = true
	}

	return view
end
end )

	------------------- Draw Axe ----------------------------------------------


local model = ClientsideModel( "models/dbd/wepmodels/animatronic_fireaxe_survivor.mdl" )
model:SetNoDraw( true )

hook.Add( "PostPlayerDraw" , "DBDAnimatronic_DrawFireAxePlayer" , function( ply )
	if !IsValid(ply) || !ply:Alive() || ply:GetNWBool('DBDAxe_Attached',false) == false || ply:GetNWBool('DBDPly_RemovingAxe',false) == true then return end

	local backb = ply:LookupBone("ValveBiped.Bip01_Spine4")

	if ply:LookupBone("ValveBiped.Bip01_Spine1") == nil then return end
	
		local pos = ply:GetBonePosition( backb )
		local matrix = ply:GetBoneMatrix(backb)

		local pos = ply:GetBonePosition(backb)
		if pos == ply:GetPos() then
			pos = matrix:GetTranslation()
		end

		pos = pos + Vector(0,0,-2,5)
	local nw2ang = ply:GetNW2Angle('DBDTarget_Angles',Angle(0,0,0))
	local ang = nw2ang + Angle(-95,260,0)
		
	model:SetModelScale(1, 0)
		
	model:SetPos(pos)
	model:SetAngles(ang)

	model:SetRenderAngles(ang)
	model:SetupBones()
	model:SetBodygroup(0,1)
	model:DrawModel()
	model:SetRenderOrigin()
	model:SetRenderAngles()

end )


hook.Add( "UpdateAnimation", "DBDAnimatronic_PlayerThirdPersonAxeMove", function( ply, mv )
	for k,v in pairs(ents.FindByClass("dbd_axetarget")) do
	local ang = v:GetNW2Angle('DBDTarget_Angles',Angle(0,0,0))
	v:SetRenderAngles(Angle(0,ang.y,ang.z))
	end
end )


hook.Add( "RenderScene", "DBDAnimatronic_TeleportHideWorld", function(  )
	local ply = LocalPlayer()
	local plypos = LocalPlayer():GetPos()
	local ang = LocalPlayer():GetAngles()
	local csentity = LocalPlayer():GetNW2Entity('DBDAnimatronic_Office',nil)
	local buttoncd = ply:GetNWInt('DBDPly_ButtonCD',0)
	if IsValid(csentity) and ply:GetNWBool('DBDPlayer_TravelingOffice',false) == true then

	local viewent = ply:GetNW2Entity('DBDOffice_ViewEnt',nil)

	if IsValid(viewent) then 
	
	if viewent:GetModel() != "models/dbd/animatronic_playergestures.mdl" then
	local attachn = viewent:LookupAttachment("anim_attachment_head")
	local attachment = viewent:GetAttachment(attachn)
	local finalpos = attachment.Pos + viewent:GetForward()*-10 + Vector(0,0,-10)
	local finalang = attachment.Ang + Angle(0,-90,0)
	if viewent:GetSequence() == 24 then
	finalpos = attachment.Pos + viewent:GetForward()*-10 + Vector(20,6,-10)
	finalang = attachment.Ang + Angle(0,-90,-30)
	end
	plypos = finalpos
	ang = finalang
	else
	local attachn = viewent:LookupAttachment("anim_attachment_head")
	local attachment = viewent:GetAttachment(attachn)		
		
	plypos = attachment.Pos + viewent:GetForward()*-10
	ang = attachment.Ang + Angle(0,90,-75)
	end
	
	end


	
	cam.Start({origin = plypos,angles = ang,fov = 90})
	local cd = 0
	local bool = true
	local nwpos = ply:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
	
	render.SetBlend(1)
    render.SuppressEngineLighting( true )
        render.ResetModelLighting(0, 0, 0)
        render.SetColorModulation(1, 1, 1)
        render.SetLocalModelLights(
            {
                {
                    type = MATERIAL_LIGHT_POINT,
                    color = Vector(.2, .2, .15),
                    pos = nwpos + Vector(-50,20,60),
                    fiftyPercentDistance = 145,
                    zeroPercentDistance  = 250,
                },
                {
                    type = MATERIAL_LIGHT_POINT,
                    color = Vector(1,1, 255),
                    pos = nwpos + Vector(-50,80,60),
                    fiftyPercentDistance = 3,
                    zeroPercentDistance  = 5,
                },
                {
                    type = 3,
                    color = Vector(.05, .05, .033),
                    pos = nwpos + Vector(250,-4,80),
                    fiftyPercentDistance = 150,
                    zeroPercentDistance  = 250,
					dir = Vector(0,300,0)
					
                }
            }
        )

	for k,v in pairs(ents.FindByClass("prop_*")) do
		if v:GetNWBool('DBD_IsOfficeSetPlyBase',false) == false and v:GetNWBool('DBD_IsOfficeSet',false) == true and v:GetNW2Entity('DBDOffice_Owner',nil) == ply then
			v:SetNoDraw(false)
			v:DrawModel()
		end
	end


	render.SuppressEngineLighting( false )
	cam.End3D()



	return true
	end

end ) 



hook.Add( "Think", "DBDAnimatronic_HideOffice", function( ply )
	local ply = LocalPlayer()
	for k,v in pairs(ents.FindByClass("prop_*")) do
		if v:GetNWBool('DBD_IsOfficeSet',false) == true and v:GetNW2Entity('DBDOffice_Owner',nil) != ply then
			v:SetNoDraw(true)
		end
	end
end)

	local dbdhud_hide = {
		["CHudWeaponSelection"] = true,
		["CHudAmmo"] = true,
		["CHudSecondaryAmmo"] = true,
		["CHudZoom"] = true,
		["CHudHealth"] = true,
		["CHudBattery"] = true,
		["CHudMessage"] = true,
		["CHudHistoryResource"] = true,
		["CHudGameMessage"] = true

	}

hook.Add( "HUDShouldDraw", "DBDPlayer_HideHudCams", function( name )
	local ply = LocalPlayer()

	if IsValid(ply) and ply:GetNWBool('DBDPlayer_UsingCam',false) == true and CurTime() > ply:GetNWInt('DBDCam_ButtonCD',0) then

	if ( dbdhud_hide[ name ] ) then
		return false
	end

end

hook.Add( "HUDWeaponPickedUp", "DBDPlayer_HideWeaponUI", function( wep )
	local ply = LocalPlayer()
	if CurTime() < ply:GetNWInt('DBDCam_ButtonCD',0) then
	return true
	end
end)

hook.Add( "HUDItemPickedUp", "DBDPlayer_HideItemUI", function( wep )
	local ply = LocalPlayer()
	if CurTime() < ply:GetNWInt('DBDCam_ButtonCD',0) then
	return true
	end
end)

hook.Add( "HUDAmmoPickedUp", "DBDPlayer_HideAmmoUI", function( wep )
	local ply = LocalPlayer()
	if CurTime() < ply:GetNWInt('DBDCam_ButtonCD',0) then
	return true
	end
end)

hook.Add( "PlayerBindPress", "DBDPly_CamButtonCDLimit", function( ply, bind, pressed )
	if ( string.find( bind, "+attack" ) ) and CurTime() < ply:GetNWInt('DBDCam_ButtonCD',0) then
		return true
	end
end )
	
end )

hook.Add("HUDPaint", "DBDPly_AxeRemoveHud", function()
	local ply = LocalPlayer()
	local axer = ply:GetActiveWeapon()
	local removing = ply:GetNWBool('DBDPly_RemovingAxe',false)
	local axecharges = ply:GetNW2Int('DBDPly_AxeCharges',0)
	local maxcharges = ply:GetNW2Int('DBDPly_AxeMaxCharges',0)
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)

	if IsValid(axer) and axer:GetClass() == "weapon_dbdremoveaxe" then
	surface.SetDrawColor( Color(255,0,0,128) )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetFont( "HudSelectionText" )

	local exitoffset = 0
	if !removing then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + exitoffset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *exitoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Remove Axe (Hold)")

	else

	-------------------- Cloak Bar ---------------------------------------------
	local setvalue = DBD_SmoothedProgress("animatronic_axeremove", axecharges/maxcharges)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2, boxW*1, boxH*0.2 )	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.SetDrawColor( Color(255,0,0,255) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49, scrh / 1.15 - boxH / 2, boxW*setvalue, boxH*0.18 )

	end
	
	end
end)

hook.Add( "RenderScene", "DBDAnimatronic_HideWorldAnimatronicDoor", function(  )
	local ply = LocalPlayer()
	local plypos = LocalPlayer():GetPos()
	local ang = LocalPlayer():GetAngles()
	local csentity = LocalPlayer():GetNW2Entity('DBDAnimatronic_Office',nil)
	local buttoncd = ply:GetNWInt('DBDPly_ButtonCD',0)
	local usingdoor = ply:GetNWBool('DBDPly_AnimatronicCams',false)

	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	local viewent = ply:GetNW2Entity('DBDOffice_ViewEnt',nil)
	if usingdoor and  !IsValid(viewent) and ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local initdoor = ply:GetNWEntity('DBDPly_InitDoor',nil)
	local seldoor = ply:GetNW2Entity('DBDPly_DoorSel',nil)
	local aiming = bot:GetNWBool('DBDAnimatronic_Aiming',false)
	local hasaxe = bot:GetNWBool('DBDAnimatronic_HasAxe',false)
	local traveling = bot:GetNWBool('DBDAnimatronic_Traveling',false) 
	local usingcam = bot:GetNWBool('DBDAnimatronic_UsingCam',false)
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)
	local axerespawncd = bot:GetNWInt('DBDAnimatronic_RespawnCD',0)
	local axerespawntime = bot:GetNWInt('DBDAnimatronic_RespawnTime',0)
	local blend = 0.5


	cam.Start({origin = initdoor:GetPos() + initdoor:GetUp()*50,angles = ply:EyeAngles(),fov = 80})

	local switchoffset = -0.255
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	surface.SetDrawColor( Color(255,0,0,128) )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetFont( "HudSelectionText" )
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + switchoffset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *switchoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Switch Camera")	

		for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
			if v != initdoor then
			local tptarget = v:GetNW2Entity('DBDDoor_TPTarget',nil)
			
			if IsValid(tptarget) then
			render.SetColorModulation(1,.2,.2)
			else
			render.SetColorModulation(255,255,255)
			end
			
			if seldoor == v then
			render.SetColorModulation(255,255,0)
			end
			render.SetBlend(blend)
			render.ModelMaterialOverride(aura_mat)
			v:DrawModel()
			if IsValid(v:GetNW2Entity('DBDDoor_Body',nil)) then
				v:GetNW2Entity('DBDDoor_Body',nil):DrawModel()
			end
			render.ModelMaterialOverride()

		end
		end

	cam.End3D()
    local oldW, oldH = ScrW(), ScrH()
	render.SetViewPort( 0, 100, oldW, oldH )
	cam.Start2D()
	if CurTime() > dispcd then

	local exitoffset = 0
	if IsValid(seldoor) then 
	exitoffset = 0.25

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.36) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *-0.2, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Access Door")	
	
	
	end
	surface.SetTexture(DBDIcon(pathkeys..BindD("+jump"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.22 + exitoffset) , scrh / 1.22 - boxH / 2, boxW*0.2, boxH*0.75 )
	surface.SetTextPos( scrw / 2 + boxW *exitoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Exit Security Door")
	
	end

	cam.End2D()
	render.SetViewPort( 0, 0, oldW, oldH )

	return true




	end

end ) 

hook.Add("HUDPaint", "DBDAuras_DBDAnimatronicPlayer_Doors", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_securitydoor")) == nil then return end
	
	local usingcam = ply:GetNWBool('DBDPlayer_UsingCam',false)
	local traveling = ply:GetNWBool('DBDPlayer_TravelingOffice',false)
	-------------------- Player Cam Controls ----------------------------

	if usingcam then
		local selent = ply:GetNW2Entity('DBDPlayer_SelCam',nil)
		local buttoncd = ply:GetNWInt('DBDCam_ButtonCD',0)

	if CurTime() > buttoncd then
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	surface.SetDrawColor( Color(255,0,0,128) )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetFont( "HudSelectionText" )
	-------- Exit Camera --------
	local exitoffset = 0
	if IsValid(selent) then exitoffset = 0.15 end
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + exitoffset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *exitoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Exit Camera")

	-------- Access Door --------
		local curcam = ply:GetNW2Entity('DBDPlayer_CurCamTP')
		local ogcam = ply:GetNW2Entity('DBDPlayer_OGCam',nil)
	if IsValid(curcam) and curcam != ogcam then
	local useoffset = 0.36
	if IsValid(selent) then useoffset = 0.5 end
	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + useoffset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *useoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Access Door")
	end
	-------- Switch Camera --------
	local switchoffset = -0.255
	if IsValid(selent) then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.16 + switchoffset) , scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetTextPos( scrw / 2 + boxW *switchoffset, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Switch Camera")
	end
		end	

	end

	-------------------- Door Auras ----------------------------

	

	if ((!ply:DrG_IsPossessing() || ply:DrG_Possessing():GetClass() == "npc_drg_dbdanimatronic") and !usingcam) and !traveling then

	cam.Start3D()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do

			local ppos = ply:GetPos()
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0

			if dist <= 2000 then

			if dist >= 165 then
			
			dadd = math.max(0.0,math.min(0.75,(dist*0.0005550)))
			
			elseif dist >= 400 then dadd = math.max(0.0,math.min(1,(dist*0.00002050)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.00008)))
				
			end

			render.SetColorModulation(255,255,255)
			render.SetBlend(dadd)
			render.ModelMaterialOverride(aura_mat)
			v:DrawModel()
	end

end 

		for k,v in pairs(ents.FindByClass("prop_dynamic")) do
			if v:GetModel() == "models/dbd/structures/securitydoor_body.mdl" then

			local ppos = ply:GetPos()
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0

			if dist >= 100 and dist <= 2000 then

			if dist <= 2000 then

			if dist >= 75 then
			
			dadd = math.max(0.0,math.min(0.5,(dist*0.0000250)))
			
			elseif dist >= 800 then dadd = math.max(0.0,math.min(1,(dist*0.00000050)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.00058)))
				
			end
		end
			v:DrawModel()
				
		end	
	end

end 
	render.ModelMaterialOverride()	
	cam.End3D()

	end
end)


hook.Add("HUDPaint", "DBDAuras_DBDAnimatronicSurvivorCams", function()
		local ply = LocalPlayer()

		if next(ents.FindByClass("dbd_securitydoor")) == nil then return end
		
		local usingcam = ply:GetNWBool('DBDPlayer_UsingCam',false)
		local traveling = ply:GetNWBool('DBDPlayer_TravelingOffice',false)
		local inittp = ply:GetNWBool('DBDPlayer_InitiatingTP',false)
		local selent = ply:GetNW2Entity('DBDPlayer_SelCam',nil)

		--------------- Cam Auras -----------------------------

		if !ply:DrG_IsPossessing() and usingcam == true and inittp == false and traveling == false then
	
		cam.Start3D()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		local col = 255

			for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
				
				if v == selent then
				render.SetColorModulation(255,255,0)
				else 
				render.SetColorModulation(255,255,255)
				end
					local oldblend = render.GetBlend()
					render.SetBlend(0.9)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
					
			end

			for k,v in pairs(ents.FindByClass("prop_dynamic")) do
				if (v:GetModel() == "models/dbd/structures/securitydoor_body.mdl" || v:GetModel() == "models/dbd/structures/securitydoor_cam.mdl")  then
	
				if IsValid(selent) and selent:GetNW2Entity('DBDDoor_Body',nil) == v then
				render.SetColorModulation(255,255,0)
				else
				render.SetColorModulation(255,255,255)
				end
					
					render.SetBlend(0.9)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
					render.ModelMaterialOverride()
				end
			end
			
		cam.End3D()
	
		end
	end)

	local pattern = Material("overlays/dbdanimatronic/plain.png")

	hook.Add( "RenderScreenspaceEffects", "DBDCamera_Drawoverlay", function()
	local ply = LocalPlayer()
	if ply:GetNWBool('DBDPlayer_UsingCam',false) == true and ply:GetNWBool('DBDPlayer_InitiatingTP',false) == false then
	
	DrawTexturize( 1, pattern ) 
	DrawMaterialOverlay( "effects/dbd/security_overlay", -0.06 )
	end
end )

local LightingModeChanged = false
hook.Add( "PostRender", "DBDPly_CamFullBright", function()
	local ply = LocalPlayer()
	local bot = ply:DrG_Possessing()
	local usingcam = ply:GetNWBool('DBDPlayer_UsingCam',false)

	if usingcam == false then return end
	------------ Night vision ---------

	if usingcam == true and !gui.IsGameUIVisible() and ply:GetNWBool('DBDPlayer_InitiatingTP',false) == false then
		
	render.SetLightingMode( 2 )
	LightingModeChanged = true
	
	end
end )

local function EndOfLightingMod()
	local ply = LocalPlayer()
	local usingcam = ply:GetNWBool('DBDPlayer_UsingCam',false)
	if !usingcam || gui.IsGameUIVisible() ||  ply:GetNWBool('DBDPlayer_InitiatingTP',false) == true then
		if LightingModeChanged then
		render.SetLightingMode( 0 )
		
		LightingModeChanged = false
		end
	end
end
hook.Add( "PostRender", "DBDCams_EndFullBright", EndOfLightingMod )
hook.Add( "PostDrawHUD", "DBDCams_EndFullBright", EndOfLightingMod )

hook.Add("HUDPaint", "DBDAuras_DBDAnimatronic_Reveal", function()
	local ply = LocalPlayer() 

	if next(ents.FindByClass("npc_drg_dbdanimatronic")) == nil then return end

	local usingcam = ply:GetNWBool('DBDPlayer_UsingCam',false)
	local traveling = ply:GetNWBool('DBDPlayer_TravelingOffice',false)
	local ent = ply:GetNW2Entity('DBDPlayer_RevealEnt',nil)
	local charges = ply:GetNWInt('DBDPlayer_AnimRevealCharges',0)*0.001
	if !ply:DrG_IsPossessing() and usingcam and ply:GetNWBool('DBDPlayer_InitiatingTP',false) == false and !traveling and IsValid(ent) then

	cam.Start3D()
	local dbdmat = Material("effects/dbd/dbdanimatronic_static")
			local ppos = ply:GetPos()

			render.ModelMaterialOverride(dbdmat)
			render.SetColorModulation(255,255,255)
			render.SetBlend(charges)
			render.SetLightingMode(0)
			ent:DrawModel()
			render.SetBlend(1)
	cam.End3D()
	end
end)

local matOutline = CreateMaterial( "BlackOutline", "UnlitGeneric", { [ "$basetexture" ] = "vgui/black" } )
hook.Add("PostDrawOpaqueRenderables", "DBDAuras_DBDAnimatronic_Revealed", function()
	local ply = LocalPlayer()
	local traveling = ply:GetNWBool('DBDPlayer_TravelingOffice',false)
	if !ply:DrG_IsPossessing() and  !traveling then
		
	cam.Start3D()

	
	render.SetStencilWriteMask( 255 )
	render.SetStencilTestMask( 255 )
	render.SetStencilReferenceValue( 0 )
	render.SetStencilCompareFunction( STENCIL_ALWAYS )
	render.SetStencilPassOperation( STENCIL_KEEP )
	render.SetStencilFailOperation( STENCIL_KEEP )
	render.SetStencilZFailOperation( STENCIL_KEEP )
	render.ClearStencil()

	
	render.SetStencilEnable( true )
	render.SetStencilReferenceValue( 1 )
	render.SetStencilCompareFunction( STENCIL_ALWAYS )
	render.SetStencilZFailOperation( STENCIL_REPLACE )
	
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	
	for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do
			if v:GetNWBool('DBDAnimatronic_Revealed',false) == true and v:GetNWBool('DBD_NoChase',false) != true then
			
			v:DrawModel()
			
			end
	end

	render.SetStencilCompareFunction( STENCIL_EQUAL )

	render.ClearBuffersObeyStencil( 175, 175, 175, 5, false )
	
	render.SetStencilEnable( false )
	cam.End3D()


	end
	
end)