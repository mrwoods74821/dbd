CreateConVar( "dbd_knight_skin", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_knight_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_knight_psummon", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carnicount", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carniscale", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carnichasespeed", 375, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carnichasetime", 18, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carniptime", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carnipspeed", 250, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_carnibtime", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassincount", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinscale", 16, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinchasespeed", 415, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinchasetime", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinptime", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinpspeed", 275, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_assassinbtime", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailercount", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerscale", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerchasespeed", 375, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerchasetime", 24, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerptime", 40, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerpspeed", 275, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_jailerbtime", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_patroltokens", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_summoncharges", 400, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_summonmovemulti", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_bloodlust_time", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_bloodlust_add", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_bloodlust_max", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_stepsndlvl", 70, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knightt_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knightt_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_weapon", "models/dbd/wepmodels/knight_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_knight_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD knight",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsknight", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Knight", "The Knight", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_knight_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_knight_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_knight_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_knight_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:CheckBox( "Patrol Summon","dbd_knight_psummon")
		panel:ControlHelp("Toggles use of the bot summoning while patrolling")
		
		panel:Help(" ")
		panel:Help("			---------- General Power settings ----------			")
		
		panel:NumSlider( "Summon Move Multi", "dbd_knight_summonmovemulti", 1, 4,1 )
		panel:ControlHelp("The Knights default move speed is multiplied by this amount while summoning. (Default : 2.5)")
		
		panel:NumSlider( "Summon Charges", "dbd_knight_summoncharges", 50, 1200,0 )
		panel:ControlHelp("Maximum distance is based on the amount of charges The Knight can use while summoning. (Default : 400)")

		panel:NumSlider( "Summon Patrol Tokens", "dbd_knight_patroltokens", 0, 5,0 )
		panel:ControlHelp("Patrol tokens allow The Knight to mark extra spots for the guards to patrol (POSESSOR ONLY) (Default : 2)")

		panel:Help(" ")
		panel:Help("			---------- Carnifex settings ----------			")
		
		panel:NumSlider( "Carnifex Rotation Amnt", "dbd_knight_carnicount", 0, 6,0 )
		panel:ControlHelp("How many times The Carnifex appears in rotation (Default : 1)")
		
		panel:NumSlider( "Carnifex Patrol Scale", "dbd_knight_carniscale", 1, 50,0 )
		panel:ControlHelp("How big The Carnifex's patrol circle is (Default : 12)")
		
		panel:NumSlider( "Carnifex Patrol Duration", "dbd_knight_carniptime", 5, 60,0 )
		panel:ControlHelp("How long The Carnifex patrols before despawning (Default : 25)")
		
		panel:NumSlider( "Carnifex Patrol Speed", "dbd_knight_carnipspeed", 100, 300,0 )
		panel:ControlHelp("How fast The Carnifex is while patrolling (Default : 250)")
		
		panel:NumSlider( "Carnifex Chase Speed", "dbd_knight_carnichasespeed", 100, 600,0 )
		panel:ControlHelp("How fast The Carnifex runs while chasing an enemy (Default : 375)")
		
		panel:NumSlider( "Carnifex Chase Duration", "dbd_knight_carnichasetime", 5, 60,0 )
		panel:ControlHelp("How long The Carnifex chases an enemy in seconds after activating (Default : 18)")
		
		panel:NumSlider( "Carnifex Standard Duration", "dbd_knight_carnibtime", 5, 60,0 )
		panel:ControlHelp("How long the Standard takes to activate (Default : 12)")
		
		panel:Help(" ")
		panel:Help("			---------- Assassin settings ----------			")
		
		panel:NumSlider( "Assassin Rotation Amnt", "dbd_knight_assassincount", 0, 6,0 )
		panel:ControlHelp("How many times The Assassin appears in rotation (Default : 1)")
		
		panel:NumSlider( "Assassin Patrol Scale", "dbd_knight_assassinscale", 1, 50,0 )
		panel:ControlHelp("How big The Assassin's patrol circle is (Default : 16)")
		
		panel:NumSlider( "Assassin Patrol Duration", "dbd_knight_assassinptime", 5, 60,0 )
		panel:ControlHelp("How long The Assassin patrols before despawning (Default : 30)")
		
		panel:NumSlider( "Assassin Patrol Speed", "dbd_knight_assassinpspeed", 100, 300,0 )
		panel:ControlHelp("How fast The Assassin is while patrolling (Default : 275)")
		
		panel:NumSlider( "Assassin Chase Speed", "dbd_knight_assassinchasespeed", 100, 600,0 )
		panel:ControlHelp("How fast The Assassin runs while chasing an enemy (Default : 415)")
		
		panel:NumSlider( "Assassin Chase Duration", "dbd_knight_assassinchasetime", 5, 60,0 )
		panel:ControlHelp("How long The Assassin chases an enemy in seconds after activating (Default : 20)")
		
		panel:NumSlider( "Assassin Standard Duration", "dbd_knight_assassinbtime", 5, 60,0 )
		panel:ControlHelp("How long the Standard takes to activate (Default : 8)")
		
		panel:Help(" ")
		panel:Help("			---------- Jailer settings ----------			")
		
		panel:NumSlider( "Jailer Rotation Amnt", "dbd_knight_jailercount", 0, 6,0 )
		panel:ControlHelp("How many times The Jailer appears in rotation (Default : 1)")
		
		panel:NumSlider( "Jailer Patrol Scale", "dbd_knight_jailerscale", 1, 50,0 )
		panel:ControlHelp("How big The Jailer's patrol circle is (Default : 25)")
		
		panel:NumSlider( "Jailer Patrol Duration", "dbd_knight_jailerptime", 5, 60,0 )
		panel:ControlHelp("How long The Jailer patrols before despawning (Default : 40)")
		
		panel:NumSlider( "Jailer Patrol Speed", "dbd_knight_jailerpspeed", 100, 300,0 )
		panel:ControlHelp("How fast The Jailer is while patrolling (Default : 275)")
		
		panel:NumSlider( "Jailer Chase Speed", "dbd_knight_jailerchasespeed", 100, 600,0 )
		panel:ControlHelp("How fast The Jailer runs while chasing an enemy (Default : 375)")
		
		panel:NumSlider( "Jailer Chase Duration", "dbd_knight_jailerchasetime", 5, 60,0 )
		panel:ControlHelp("How long The Jailer chases an enemy in seconds after activating (Default : 24)")
		
		panel:NumSlider( "Jailer Standard Duration", "dbd_knight_jailerbtime", 5, 60,0 )
		panel:ControlHelp("How long the Standard takes to activate (Default : 12)")
 
		panel:CheckBox( "Random Cosmetics","dbd_knight_randomc")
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
		button1:SetImage( "customicons/dbdknight/knight_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_weapon models/dbd/wepmodels/knight_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdknight/knight_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_weapon models/dbd/wepmodels/knight_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdknight/knight_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_weapon models/dbd/wepmodels/knight_wep3.mdl")
		end
		
		panel:Help(" ")
		panel:Help("			---------- Skin ----------			")
		
		panel:Help(" NOTE: Due to some limitations, selecting the skin sets the whole default body to the selected skin! ")

	local DBDSkinMenu = vgui.Create("DFrame", panel)
	DBDSkinMenu:SetVisible(true)
	DBDSkinMenu:SetDraggable(false)
	DBDSkinMenu:ShowCloseButton(false)
	DBDSkinMenu:SetBackgroundBlur(false)
	DBDSkinMenu:SetDeleteOnClose(false)  
	DBDSkinMenu:SetPos(bottompos)
	DBDSkinMenu:SetSize(300,200) 
	DBDSkinMenu:SetTitle("Skin")
	
	local bottompos = panel:AddItem(DBDSkinMenu)
	
	local  DBDSkinMenuScroll = vgui.Create( "DScrollPanel", DBDSkinMenu )
	DBDSkinMenuScroll:Dock( FILL )
	 
	local  DBDSkinMenuScroll = vgui.Create( "DIconLayout", DBDSkinMenuScroll )
	DBDSkinMenuScroll:Dock( FILL ) 
	DBDSkinMenuScroll:SetSpaceY( 10 ) 
	DBDSkinMenuScroll:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDSkinMenuScroll )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbdknight/knight_skin1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_skin 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDSkinMenuScroll )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdknight/knight_skin2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_skin 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDSkinMenuScroll )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdknight/knight_skin3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_knight_skin 2")
		end
		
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
		button1:SetImage( "customicons/dbdknight/knight_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_knightt_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdknight/knight_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_knightt_head 1")
		end
		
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
		button1:SetImage( "customicons/dbdknight/knight_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_knightt_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdknight/knight_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_knightt_body 1")
		end

	end )
	

end )




local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDKnight_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdknight")) == nil then return end

	if !ply:DrG_Possessing() then return end
	
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdknight = true, npc_drg_dbdknightteam = true}
	if bottbl[bot:GetClass()] then
	local curguard = bot:GetNWInt('DBDKnight_CurGuard',"Assassin")
	local summoning = bot:GetNWBool('DBDKnight_Summoning',false)
	local stype = bot:GetNWInt('DBDKnight_SummonType',"Default")
	local guard = bot:GetNWEntity('DBDKnight_Guard',nil)
	local dispcd = bot:GetNWInt('DBDKnight_DisplayCD',0)
	local summoncd = bot:GetNWInt('DBDKnight_SummonCD',0)
	local ppoint = bot:GetNWBool('DBDKnight_PPoint',false) 
	local gexpiretime = bot:GetNWInt('DBDKnight_GPatrolTime',0)
	local gghosted = bot:GetNWBool('DBDKnight_GuardGhost',false)
	local charges = bot:GetNWInt('DBDKnight_Charges',0)
	local maxcharges = bot:GetNWInt('DBDKnight_MaxCharges',250)
	local ptokens = bot:GetNWInt('DBDKnight_PTokens',6)
	charges = charges/maxcharges
	surface.SetTexture(DBDIcon("overlays/dbdknight/"..curguard.."_icon"))
	surface.SetDrawColor( col.r, col.g, col.b ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	-------------- Power Bar -------------------------------------------------------
	if summoning then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("knight_charges", charges), boxH*0.2 )
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText(  ptokens ,true)		
	
	end

	------------------- Button Binding ----------------------------------------------

	if CurTime() > dispcd and !IsValid(guard) then


	if !summoning then
	
		if summoncd <= 0 then
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.025, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Summon Guard")
	
	else

	end
	
		
	
	else
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.05, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.12, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Start Patrol")
	
		if ppoint and ptokens != 0 then
		
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.41, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.25, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Place Mark")	
		
		end
	
	end

	end


	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	surface.SetTextColor( col.r, col.g, col.b ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.55, scrh / 1.11 + scrh * 0.04 - boxH / 2, boxW*0.15, boxH*0.6 )
	
	
	surface.SetTextPos( scrw * 0.475 + boxW *-1.59, scrh / 1.14 + scrh * 0.04 - boxH / 2 ) 
	surface.SetFont( "HudSelectionText" )
	surface.DrawText( "Summon Type : "..stype) 
	
	surface.SetTextPos( scrw * 0.475 + boxW *-1.39, scrh / 1.08 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( "Change")
	
	if IsValid(guard) then
	
	surface.SetTextPos( scrw / 2 + boxW *-0.99, scrh / 1.1 - boxH / 2 ) 
	surface.DrawText( "Recall")
	
	surface.SetTextPos( scrw / 2 + boxW *-0.99, scrh / 1.08 - boxH / 2 ) 
	surface.DrawText( "Guard")
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	surface.SetDrawColor( Color(255,255,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-1, scrh / 1  - boxH / 1, boxW*0.12, boxH*0.5 )
	
	------------------- Timers ----------------------------------------------	
	if !gghosted then
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText(  gexpiretime ,true)	
	
	end
	
	end
	
	
	
	
	
	end
	end
end )

-------------- guard outlines -------------------------------------------------------


	hook.Add("HUDPaint", "DBDAuras_DBDStandard", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("knight_standard*")) == nil then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if !ply:DrG_IsPossessing() then
	
		cam.Start3D()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("knight_standard*")) do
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
					
					render.SetBlend(0.01 + dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		cam.End3D()
	
		end
	end)

	hook.Add("HUDPaint", "DBDAuras_DBDGuards", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdknight")) == nil then return end

	if !ply:DrG_Possessing() then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdknight" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("npc_drg_dbdguard")) do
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

CreateConVar( "dbd_deathslinger_reloadrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_chainbreakstunrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_pullforce", 600, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_aimmovemulti", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )
 
CreateConVar( "dbd_deathslinger_reelmovemulti", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_deathslinger_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_deathslinger_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_deathslingerr_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslingerr_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_weapon", "models/dbd/wepmodels/deathslinger_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_deathslinger_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD deathslinger",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsdeathslinger", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_TheDeathslinger", "The Deathslinger", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_deathslinger_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_deathslinger_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_deathslinger_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_deathslinger_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Reload Rate", "dbd_deathslinger_reloadrate", 0.5, 2 )
		panel:ControlHelp("How fast does he reload? (Default : 1)")
		
		panel:NumSlider( "Chain Break Stun Rate", "dbd_deathslinger_chainbreakstunrate", 0.5, 2 )
		panel:ControlHelp("The rate his stun animation plays after his chain breaks. (Default : 1)")
		
		panel:NumSlider( "Pull Force", "dbd_deathslinger_pullforce", 300, 900 )
		panel:ControlHelp("How much do enemies get pulled when being reeled? (Default : 600)")

		panel:NumSlider( "Aim Move Multi", "dbd_deathslinger_aimmovemulti", 0.5, 1.5 )
		panel:ControlHelp("How much is his default move speed multiplied by when aiming? (Default : 0.8)")
		
		panel:NumSlider( "Reel Move Multi", "dbd_deathslinger_reelmovemulti", 0.5, 1 )
		panel:ControlHelp("How much is his default move speed multiplied by when reeling? (Default : 0.75)")

		panel:CheckBox( "Random Cosmetics","dbd_deathslinger_randomc")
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
		button1:SetImage( "customicons/dbddeathslinger/deathslinger_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddeathslinger/deathslinger_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddeathslinger/deathslinger_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbddeathslinger/deathslinger_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbddeathslinger/deathslinger_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_head 4")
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
		button1:SetImage( "customicons/dbddeathslinger/deathslinger_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddeathslinger/deathslinger_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddeathslinger/deathslinger_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbddeathslinger/deathslinger_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbddeathslinger/deathslinger_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslingerr_body 4")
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
		button1:SetImage( "wepicons/deathslinger/deathslinger_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/deathslinger/deathslinger_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/deathslinger/deathslinger_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/deathslinger/deathslinger_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/deathslinger/deathslinger_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_deathslinger_weapon models/dbd/wepmodels/deathslinger_wep5.mdl")
		end
	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDDeathslinger_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddeathslinger = true, npc_drg_dbddeathslingerteam = true}
	if bottbl[bot:GetClass()] then
	local loaded = bot:GetNWBool('DBDDeathslinger_Loaded',false)
	local aiming = bot:GetNWBool('DBDDeathslinger_Aiming',false)
	local reeling = bot:GetNWBool('DBDDeathslinger_Reeling',false)
	local reloading = bot:GetNWBool('DBDDeathslinger_Reloading',false)
	local dispcd = bot:GetNWInt('DBDSlinger_DispCD',0)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbddeathslinger/harpoon_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )

	---------------- Aim/Reel/Reload --------------
	surface.SetFont( "HudSelectionText" ) 
	
	if CurTime() > dispcd then
	
	if loaded == true then

		if aiming == false then

		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Aim") 
		
		else
		
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Shoot") 

		end
		
	elseif reeling == false then
	
	
		if reloading == false then
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
		
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Reload") 
		else

		local reloadMax = bot:GetNWInt('DBDDeathslinger_ReloadTime',0)
		local reloadCD = bot:GetNWInt('DBDDeathslinger_ReloadCD',0)
		local rvalue = math.Clamp((reloadMax > 0) and (1 - reloadCD / reloadMax) or 0, 0, 1)
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("deathslinger_reload", rvalue), boxH*0.2 )

		end
	end
	
	end
	


	if reeling != false then
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
		
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Reel") 

		local maxccharges = bot:GetNWInt('DBDDeathslinger_MaxReelCharges',0)
		local ccharges = bot:GetNWInt('DBDDeathslinger_ReelCharges',0)
		local cvalue = ccharges/maxccharges
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("deathslinger_reel", cvalue), boxH*0.2 )	

	end


	---------------- Power Bar --------------





	end
	end
end )

hook.Add( "PreDrawOpaqueRenderables", "DBDDeathSlinger_DrawChain", function()
		
local Mat = Material( "dbdrope/shared_chain" )
render.SetMaterial( Mat )
		for k,v in pairs(ents.FindByClass("npc_drg_dbddeathslinger*")) do
			if IsValid(v:GetNWEntity("DBDSlinger_HarpoonEnt",nil)) then
			local ent = v:GetNWEntity("DBDSlinger_HarpoonEnt",nil)
			local attachpos = v:LookupAttachment( "ChainSpawn" )
			local attachment = v:GetAttachment(attachpos)
			render.DrawBeam( attachment.Pos, ent:GetPos(), 5, 0, 1,Color( 255, 255, 255 ) )
			end
		end
end )

CreateConVar( "dbd_demogorgon_pouncedamageadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_pouncechargetime", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_pouncecooldown", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_pouncemovemulti", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_portalmindist", 500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_portalhp", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_portaldecay", 240, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_teleportcd", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_teleportrevealdist", 4500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_pounce", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_portals", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_demogorgon_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_demogorgon_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_demogorgonn_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgonn_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgonn_arms", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_chain", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_weapon", "models/dbd/wepmodels/demogorgon_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_demogorgon_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD demogorgon",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsdemogorgon", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Traversal Killers", "DBDKillerSettings_TheDemogorgon", "The Demogorgon", "", "", function( panel )

		panel:ClearControls()
	
		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_demogorgon_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_demogorgon_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_demogorgon_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")

		panel:CheckBox( "Use Pounce","dbd_demogorgon_pounce")
		panel:ControlHelp("Should it be allowed to use pounce?")
		
		panel:CheckBox( "Use Portals","dbd_demogorgon_portals")
		panel:ControlHelp("Should it be allowed to set and use portals?")
		
		panel:NumSlider( "Pounce Damage Add", "dbd_demogorgon_pouncedamageadd", 0, 50,0 )
		panel:ControlHelp("How much extra damage does it deal when landing a pounce hit? (Default : 25)")
		
		panel:NumSlider( "Pounce Charge Time", "dbd_demogorgon_pouncechargetime", 0.5, 2 )
		panel:ControlHelp("(AI Only) How long does it take to charge its pounce? (Default : 1.5)")
		
		panel:NumSlider( "Pounce Cooldown", "dbd_demogorgon_pouncecooldown", 1, 10,0 )
		panel:ControlHelp("(AI Only) How long is the cooldown after pouncing? (Default : 5)")
		
		panel:NumSlider( "Pounce Move Multi", "dbd_demogorgon_pouncemovemulti", 0.25, 1.25 )
		panel:ControlHelp("Its default move speed is multiplied by this amount when aiming its pounce (Default : 0.8)")
		
		panel:NumSlider( "Min Portal Place Dist", "dbd_demogorgon_portalmindist", 500, 2000,0 )
		panel:ControlHelp("It has to be atleast this far from a portal in order to place another one. (Default : 1500)")
		
		panel:NumSlider( "Portal Health", "dbd_demogorgon_portalhp", 1, 1500,0 )
		panel:ControlHelp("How much health do portals have? (Default : 100)")
		
		panel:NumSlider( "Portal Lifespan", "dbd_demogorgon_portaldecay", 60,320,0 )
		panel:ControlHelp("How long does a portal stay active for when spawned? (Default : 240)")
		
		panel:NumSlider( "Teleport Cooldown", "dbd_demogorgon_teleportcd", 15, 120,0 )
		panel:ControlHelp("How long is the teleport cooldown? (Default : 30)")
		
		panel:NumSlider( "Teleport Enemy Reveal Dist", "dbd_demogorgon_teleportrevealdist", 0, 8000,0 )
		panel:ControlHelp("After teleporting, enemies within this range are revealed to The Demogorgon.(Default : 4500)")
		
		panel:CheckBox( "Random Cosmetics","dbd_demogorgon_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:NumSlider( "Chain Cosmetic", "dbd_demogorgon_chain", 0, 1, 0 )		
		panel:ControlHelp("Should it have the chain cosmetic?")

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
		button1:SetImage( "customicons/dbddemogorgon/demogorgon_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddemogorgon/demogorgon_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddemogorgon/demogorgon_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_head 2")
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
		button1:SetImage( "customicons/dbddemogorgon/demogorgon_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddemogorgon/demogorgon_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddemogorgon/demogorgon_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_body 2")
		end

		------------------------------------------------------------------------------------------
		
		panel:Help(" ")
		panel:Help("			---------- Arm model ----------			")

	local DBDArmMenu = vgui.Create("DFrame", panel)
	DBDArmMenu:SetVisible(true)
	DBDArmMenu:SetDraggable(false)
	DBDArmMenu:ShowCloseButton(false)
	DBDArmMenu:SetBackgroundBlur(false)
	DBDArmMenu:SetDeleteOnClose(false)  
	DBDArmMenu:SetPos(bottompos)
	DBDArmMenu:SetSize(300,200) 
	DBDArmMenu:SetTitle("Arm Model")
	
	local bottompos = panel:AddItem(DBDArmMenu)
	
	local  DBDArmMenuScroll = vgui.Create( "DScrollPanel", DBDArmMenu )
	DBDArmMenuScroll:Dock( FILL )
	 
	local  DBDArmMenuList = vgui.Create( "DIconLayout", DBDArmMenuScroll )
	DBDArmMenuList:Dock( FILL ) 
	DBDArmMenuList:SetSpaceY( 10 ) 
	DBDArmMenuList:SetSpaceX( 10 )

		local button1 = vgui.Create( "DImageButton", DBDArmMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dbddemogorgon/demogorgon_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_arms 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDArmMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddemogorgon/demogorgon_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_arms 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDArmMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddemogorgon/demogorgon_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_demogorgonn_arms 2")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDDemo_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddemogorgon = true, npc_drg_dbddemogorgonteam = true}
	if bottbl[bot:GetClass()] then
	
	local charging = bot:GetNWBool('DBDDemo_Charging')
	local pouncing = bot:GetNWBool('DBDDemo_Pouncing') 
	local canportal = bot:GetNWBool('DBDDemo_CanPlacePortal',true)
	local onportal = bot:GetNWBool('DBDDemo_OnPortal',false)
	local pouncecd = bot:GetNWInt('DBDDemo_PounceCD',0)
	local tpcd = bot:GetNWInt('DBDDemo_TeleportCD',0)
	local portalcd = bot:GetNWInt('DBDDemo_PortalPlaceCD',0)
	local selent = bot:GetNWEntity('DBDDemo_SelectedPortal',nil)
	local mindist = bot:GetNWInt('DBDDemo_MinPlaceDist',0)*0.5
	local dispcd = bot:GetNWInt('DBDDemo_DispCD',0)
	
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbddemogorgon/demogorgon_icon"))
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	
	------------------- Binds ----------------------------------------------
	
	if tpcd != 0 then
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( tpcd,true)	
	surface.SetFont( "HudSelectionText" ) 
	end
	
	if CurTime() > dispcd and pouncing == false then
	
	local bind = "+attack2"
	local text = "Charge Pounce"
	local textplace = 0.065
	local bindplace = -0.1
	local r1 = -0.15
	local r2 = -0.33
	surface.SetFont( "HudSelectionText" ) 
	
	if charging == true then
	bind = "+attack"
	text = "Pounce"
	end
	
	if IsValid(selent) and onportal == true and tpcd == 0 then
			textplace = 0.26
			bindplace = 0.1
	local pos = selent:GetPos() + selent:GetUp()*25
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbddemogorgon/dbdportal_icon"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 8,pos.y -20,24,24) 
	
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Teleport",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
		
	end

	if CurTime() > portalcd and canportal == true and onportal == false then
			textplace = 0.26
			bindplace = 0.1
			
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Place Portal",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
	end
	
	
	surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *bindplace, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *textplace, scrh / 1.18 - boxH / 2 )
	surface.DrawText(text)
	
	end


	end 
	end
end )

-------------- Get Portal outlines -------------------------------------------------------
local function GetPortalOutlinesDBD(bot)
local tbl = {}
        for k,v in pairs( ents.FindByClass("demogorgon_portaldbd") ) do
					table.insert(tbl,v)
        end
	return tbl
end
-------------- Do Portal outlines -------------------------------------------------------
hook.Add( "PreDrawHalos", "DBDDemo_PortalHalos", function()
	local ply = LocalPlayer()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddemogorgon = true, npc_drg_dbddemogorgonteam = true}
	if bottbl[bot:GetClass()] then 	
	halo.Add(  GetPortalOutlinesDBD(bot) , Color( 255, 255, 255 ), 0.0, 0.0, 1,true,true )
	end
	end
	
	
end )

CreateConVar( "dbd_doctor_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_doctor_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_doctor_therapydamage", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapylength", 400, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapywidth", 170, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapyheight", 150, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapychargetime", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapymadnessadd", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_therapymovemulti", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastcd", 45, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastdamage", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastradius", 3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastchargetime", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastrevealtime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastmadnessadd", 200, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_blastmovemulti", 0.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_madnessdecayrate", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_madnessdrainamount", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_illusionenableduration", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_statillusionspawncd", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_moveillusionspawncd", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_statillusionlifetime", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_moveillusionlifetime", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctorr_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctorr_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_weapon", "models/dbd/wepmodels/doctor_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_doctor_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Doctor",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsdoctor", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Doctor", "The Doctor", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_doctor_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_doctor_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_doctor_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_doctor_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Shock Therapy Damage", "dbd_doctor_therapydamage", 0, 25,0 )
		panel:ControlHelp("Damage shock therapy deals when it hits. (Default : 15)")
		
		panel:NumSlider( "Shock Therapy Length", "dbd_doctor_therapylength", 200, 600,0 )
		panel:ControlHelp("How far the damage rectangle is. (Default : 400)")
		
		panel:NumSlider( "Shock Therapy Width", "dbd_doctor_therapywidth", 100, 220,0 )
		panel:ControlHelp("How fat the damage rectangle is. (Default : 170)")

		panel:NumSlider( "Shock Therapy Height", "dbd_doctor_therapyheight", 50, 200,0 )
		panel:ControlHelp("How tall the damage rectangle is. (Default : 150)")
		
		panel:NumSlider( "Shock Therapy Charge Time", "dbd_doctor_therapychargetime", 0.5, 3 )
		panel:ControlHelp("How long it takes to charge shock therapy. (Default : 1.5)")
		
		panel:NumSlider( "Shock Therapy Madness Add", "dbd_doctor_therapymadnessadd", 0, 200,0 )
		panel:ControlHelp("How much madness gets added to an enemy when hit with shock therapy. (Default : 100)")
		
		panel:NumSlider( "Shock Therapy Move Multi", "dbd_doctor_therapymovemulti", 0.5, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount when charging shock therapy. (Default : 1)")

		panel:Help(" ")

		panel:NumSlider( "Static Blast Cooldown", "dbd_doctor_blastcd", 15, 90,0 )
		panel:ControlHelp("How long the static blast cooldown is. (Default : 45)")		
		
		panel:NumSlider( "Static Blast Damage", "dbd_doctor_blastdamage", 0, 60,0 )
		panel:ControlHelp("How much damage static blast deals when enemies are in range. (Default : 30)")		
		
		panel:NumSlider( "Static Blast Radius", "dbd_doctor_blastradius", 1000, 6000,0 )
		panel:ControlHelp("Enemies within this range are affected by static blast. (Default : 3000)")		
		
		panel:NumSlider( "Static Blast Charge Time", "dbd_doctor_blastchargetime", 0.5, 4 )
		panel:ControlHelp("How long it takes to fully charge static blast. (Default : 2.5)")		
		
		panel:NumSlider( "Static Blast Reveal Time", "dbd_doctor_blastrevealtime", 1, 15,0 )
		panel:ControlHelp("(POSSESSOR ONLY) Enemies are revealed for this long to the possessor when hit by static blast. (Default : 6)")		
		
		panel:NumSlider( "Static Blast Madness Add", "dbd_doctor_blastmadnessadd", 0, 300,0 )
		panel:ControlHelp("How much madness gets added to an enemy when hit with static blast. (Default : 200)")		
		
		panel:NumSlider( "Static blast Move Multi", "dbd_doctor_blastmovemulti", 0.1, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while charging static blast. (Default : 0.25)")	

		panel:Help(" ")		
		
		panel:NumSlider( "Madness Decay Rate", "dbd_doctor_madnessdecayrate", 0.1, 1 )
		panel:ControlHelp("How fast the victims madness decays. (Default : 0.5)")	
		
		panel:NumSlider( "Madness Decay Amount", "dbd_doctor_madnessdrainamount", 1, 10,0 )
		panel:ControlHelp("The amount of madness that gets decayed per rep. (Default : 2)")	
		
		panel:NumSlider( "Illusion Enable Duration", "dbd_doctor_illusionenableduration", 10, 120,0 )
		panel:ControlHelp("After landing a shock attack (blast or therapy) illusions get allowed to spawn while this duration is active. (Default : 60)")	
		
		panel:NumSlider( "Stationary Illusion CD", "dbd_doctor_statillusionspawncd", 5, 30,0 )
		panel:ControlHelp("Stationary illusion spawn cooldown. (Default : 10)")	
		
		panel:NumSlider( "Stationary Illusion Lifetime", "dbd_doctor_statillusionlifetime", 5, 45,0 )
		panel:ControlHelp("How long the stationary illusion stays active for. (Default : 15)")	
		
		panel:NumSlider( "Moving Illusion CD", "dbd_doctor_moveillusionspawncd", 5, 60,0 )
		panel:ControlHelp("Moving illusion spawn cooldown. (Default : 20)")	
		
		panel:NumSlider( "Moving Illusion Lifetime", "dbd_doctor_moveillusionlifetime", 5, 60,0 )
		panel:ControlHelp("How long the moving illusion stays active for. (Default : 30)")	


		panel:Help(" ")
		panel:Help("			---------- Main settings ----------			")

		panel:NumSlider( "Health", "dbd_doctor_health", 1, 10000 )
		panel:ControlHelp("Sets their HP to this amount (Default : 1500)")
		
		panel:NumSlider( "Damage", "dbd_doctor_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_doctor_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:NumSlider( "Wipe Speed Decrease", "dbd_doctor_wipespeed_decrease", 0, 300 )
		panel:ControlHelp("Decreases this amount of move speed while playing their wipe animation (Default : 250)")

		panel:NumSlider( "Lunge Speed Add", "dbd_doctor_lungespeedadd", 0, 600,0 )
		panel:ControlHelp("Sets how much speed is added when lunging (Default : 250)")
		
		panel:NumSlider( "Lunge Time", "dbd_doctor_lungetime", 1, 5 )
		panel:ControlHelp("Coup de grace (Default : 1)")
		
		panel:NumSlider( "Bloodlust Time", "dbd_doctor_bloodlust_time", 5, 60,0 )
		panel:ControlHelp("how long until a new bloodlust level is added (Default : 8)")
		
		panel:NumSlider( "Bloodlust Speed Add", "dbd_doctor_bloodlust_add", 0, 100,0 )
		panel:ControlHelp("How much speed does each level add (Default : 50)")
		
		panel:NumSlider( "Max bloodlust levels", "dbd_doctor_bloodlust_max", 1, 20,0 )
		panel:ControlHelp("Maxmimum amount of levels allowed for bloodlust (Default : 3)")

		panel:NumSlider( "Wander Distance", "dbd_doctor_wanderdistance", 1, 5000 )
		panel:ControlHelp("Sets how far they can wander (Default : 3000)")
		
		panel:NumSlider(  "Lose Duration", "dbd_doctor_spotdur", 5, 60,0 )
		panel:ControlHelp("how long until they lose an enemy when not visible (Default : 8)")
		
		panel:NumSlider( "Footstep Sound Level", "dbd_doctor_stepsndlvl", 40, 100,0 )
		panel:ControlHelp("How far can the footstep sound be heard (Default : 70)")
		
		panel:CheckBox( "Climb Ledges","dbd_doctor_climb")
		panel:ControlHelp("Should they be able to climb ledges?")
		
		panel:CheckBox("Only Wipe On Kill", "dbd_doctor_wipelimit")
		panel:ControlHelp("Toggles whether they should wipe their weapon on kill only, making them more lethal to stronger enemies.")

		panel:CheckBox("Destroy Doors", "dbd_doctor_cankickdoors")
		panel:ControlHelp("Should they kick open locked doors?")
		
		panel:CheckBox("Check Lockers", "dbd_doctor_checklockers")
		panel:ControlHelp("Enables/Disables locker interactions.")

		panel:CheckBox( "Random Cosmetics","dbd_doctor_randomc")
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
		button1:SetImage( "customicons/dbddoctor/doctor_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddoctor/doctor_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddoctor/doctor_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbddoctor/doctor_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbddoctor/doctor_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbddoctor/doctor_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 5")
		end

		local button7 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbddoctor/doctor_head7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_head 6")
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
		button1:SetImage( "customicons/dbddoctor/doctor_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbddoctor/doctor_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbddoctor/doctor_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbddoctor/doctor_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbddoctor/doctor_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbddoctor/doctor_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 5")
		end

		local button7 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "customicons/dbddoctor/doctor_Body7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctorr_body 6")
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
		button1:SetImage( "wepicons/doctor/doctor_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/doctor/doctor_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/doctor/doctor_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/doctor/doctor_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep4.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/doctor/doctor_wep12.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep12.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/doctor/doctor_wep13.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep13.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/doctor/doctor_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/doctor/doctor_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/doctor/doctor_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/doctor/doctor_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/doctor/doctor_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/doctor/doctor_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/doctor/doctor_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_doctor_weapon models/dbd/wepmodels/doctor_wep11.mdl")
		end
		



	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDDoctor_PossessorPowerStuff", function() ---- also thanks to DanFMN's Waypoint tutorial lol
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	local classtbl = { npc_drg_dbddoctor = true, npc_drg_dbddoctorteam = true}
	if ply:DrG_IsPossessing() then
	if classtbl[ply:DrG_Possessing():GetClass()] then
	local bot = ply:DrG_Possessing()
	local illusiontbl = { npc_drg_dbdillusionmove = true, npc_drg_dbdillusionstat = true}
	local dispcd = bot:GetNWInt('DBDDoc_DisplayCD',0)
	local blastcd = bot:GetNWInt('DBDDoctor_BlastCD',0)

		---- Base ----
		
	surface.SetTexture(DBDIcon("overlays/doctor/dbddoctor_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	if bot:GetNWBool('DBDDoctor_ChargingTherapy',false) == true or bot:GetNWBool('DBDDoctor_ChargingBlast',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25  - boxH / 2.6, boxW*1, boxH*0.2 )
	end

	--------------------------- Therapy Bar ---------------------------
	if bot:GetNWBool('DBDDoctor_ChargingTherapy',false) == true then
	local thervalue = bot:GetNWFloat('DBDDoctor_TherapyFraction',0)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25  - boxH / 2.6, boxW*DBD_SmoothedProgress("doctor_therapy", thervalue), boxH*0.2 )
	end
	--------------------------- Blast Bar ---------------------------
	if bot:GetNWBool('DBDDoctor_ChargingBlast',false) == true then
	local blastvalue = bot:GetNWFloat('DBDDoctor_BlastFraction',0)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25  - boxH / 2.6, boxW*DBD_SmoothedProgress("doctor_blast", blastvalue), boxH*0.2 )
	end
	---------------------------------------------------------------------------------

	if blastcd != 0 then
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( blastcd,true)	
	surface.SetFont( "HudSelectionText" ) 
	
	end

	-------------- Buttons ----------------
	
	if CurTime() > dispcd and bot:GetNWBool('DBDDoctor_ChargingTherapy',false) == false and bot:GetNWBool('DBDDoctor_ChargingBlast',false) == false then
	

	--------- Therapy
	local tcd = bot:GetNWInt('DBDDoctor_TherapyCD',0)
	local bcd = bot:GetNWInt('DBDDoctor_BlastCD',0)
	
	
	--------- Set Therapy Button Positions ---------
	local therpos1 = 0.06
	local therpos2 = -0.1
	
		if bcd == 0 then
		
		therpos1 = 0.21
		therpos2 = 0.05
		
		
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetFont( "HudSelectionText" ) 
		
	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.3, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetTextPos( scrw / 2 + boxW *-0.125, scrh / 1.185  - boxH / 2 ) 
		surface.DrawText( "Static",true)
		surface.SetTextPos( scrw / 2 + boxW *-0.12, scrh / 1.17  - boxH / 2 )  
		surface.DrawText( "Blast",true)
	
		end
	---------------------------------------------
	
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetFont( "HudSelectionText" ) 
		
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *therpos2, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )
	
	if tcd == 0 then

		
		surface.SetTextPos( scrw / 2 + boxW *therpos1, scrh / 1.185  - boxH / 2 ) 
		surface.DrawText( "Shock",true)
		surface.SetTextPos( scrw / 2 + boxW *therpos1, scrh / 1.17  - boxH / 2 )  
		surface.DrawText( "Therapy",true)
		else
		
		end
	
	
	end

	end
	end
end )

hook.Add( "HUDPaint", "DBDEffect_Madness", function() --- thanks to DanFMN's Hud painting tutorial
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:GetNWBool('hasmadnessicon',false) == true then
	
	
	if ply:GetNWBool('docinsane',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/doctor/madness_iconinsane"))
	else
	surface.SetTexture(surface.GetTextureID("overlays/doctor/madness_icon"))
	end
	surface.SetFont( "Default" ) 
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *1.80, scrh / 1.19 - boxH / 2, boxW*0.125, boxH*0.45 ) 

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.8, scrh / 1.15 - boxH / 2 ) 
	surface.DrawText( ply:GetNWInt('docmadness',0).." / 300",true) 
	
	end
end )

local dist = 200^2

	hook.Add("HUDPaint", "DBDAuras_DBDDoctor_Illusions", function()
		local ply = LocalPlayer()
		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbddoctor" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("npc_drg_dbdillusion*")) do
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

CreateConVar( "dbd_dredge_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_dredge_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_dredge_maxnfcharges", 1000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_nfchargerate", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_nfchargeamnt", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_nflockeradd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_nfhitadd", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_nfdur", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_maxpcharges", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_hasteleport", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_spawnlockers", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_hasnf", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_arm", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_weapon", "models/dbd/wepmodels/dredge_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_dredge_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })



-----------------------------------------
hook.Add("Initialize","DBD dredge",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsdredge", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_TheDredge", "The Dredge", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_dredge_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_dredge_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_dredge_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")

		panel:CheckBox( "Auto Spawn Lockers","dbd_dredge_spawnlockers")
		panel:ControlHelp("Enable or Disable Lockers automatically being created on spawn")
		
		panel:CheckBox( "Enable Nightfall","dbd_dredge_hasnf")
		panel:ControlHelp("Toggles usage of Nightfall")
		
		panel:CheckBox( "Enable Teleportation","dbd_dredge_hasteleport")
		panel:ControlHelp("Toggles usage of Teleporting")
		
		panel:NumSlider( "Teleport Charges", "dbd_dredge_maxpcharges", 1, 10,0 )
		panel:ControlHelp("How many times it can chain teleports at a time. (Default : 4)")
		
		panel:NumSlider( "Nightfall Duration", "dbd_dredge_nfdur", 5, 240,0 )
		panel:ControlHelp("How long Nightfall lasts. (Default : 60)")
		
		panel:NumSlider( "Max Nightfall Charges", "dbd_dredge_maxnfcharges", 500, 3000,0 )
		panel:ControlHelp("How many charges it takes to activate Night Fall. (Default : 1000)")
		
		panel:NumSlider( "Nightfall Build Rate", "dbd_dredge_nfchargerate", 0, 1 )
		panel:ControlHelp("Passive Nightfall Charge Rate. (Default : 0.1)")
		
		panel:NumSlider( "Nightfall Build Amount", "dbd_dredge_nfchargeamnt", 0, 10 )
		panel:ControlHelp("How many charges are added per build rate. (Default : 1)")
		
		panel:NumSlider( "Nightfall Locker Add", "dbd_dredge_nflockeradd", 0, 10 )
		panel:ControlHelp("Extra charges added with passive build rate when in a locker. (Default : 2)")
		
		panel:NumSlider( "Attack Charge Amount", "dbd_dredge_nfhitadd", 0, 100,0 )
		panel:ControlHelp("This amount of charges will be added on a successfull attack. (Default : 50)")
 
		panel:CheckBox( "Random Cosmetics","dbd_dredge_randomc")
		panel:ControlHelp("Should they have random cosmetics")

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")

	------------------------- Body Menu ----------------------------------


	local DBDBodyMenu = vgui.Create("DFrame", panel)
	DBDBodyMenu:SetVisible(true)
	DBDBodyMenu:SetDraggable(false)
	DBDBodyMenu:ShowCloseButton(false)
	DBDBodyMenu:SetBackgroundBlur(false)
	DBDBodyMenu:SetDeleteOnClose(false)  
	DBDBodyMenu:SetPos(bottomposbody)
	DBDBodyMenu:SetSize(300,200) 
	DBDBodyMenu:SetTitle("Body Model")
	
	local bottomposbody = panel:AddItem(DBDBodyMenu)
	
	local  DBDBodyMenuScroll = vgui.Create( "DScrollPanel", DBDBodyMenu )
	DBDBodyMenuScroll:Dock( FILL )
	 
	local  DBDBodyMenuList = vgui.Create( "DIconLayout", DBDBodyMenuScroll )
	DBDBodyMenuList:Dock( FILL ) 
	DBDBodyMenuList:SetSpaceY( 10 ) 
	DBDBodyMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dredge/dredge_body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dredge/dredge_body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_body 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dredge/dredge_body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dredge/dredge_body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_body 4")
		end

	------------------------- Arm Menu ----------------------------------


	local DBDArmMenu = vgui.Create("DFrame", panel)
	DBDArmMenu:SetVisible(true)
	DBDArmMenu:SetDraggable(false)
	DBDArmMenu:ShowCloseButton(false)
	DBDArmMenu:SetBackgroundBlur(false)
	DBDArmMenu:SetDeleteOnClose(false)  
	DBDArmMenu:SetPos(bottomposarm)
	DBDArmMenu:SetSize(300,200) 
	DBDArmMenu:SetTitle("Arm Model")
	
	local bottomposarm = panel:AddItem(DBDArmMenu)
	
	local  DBDArmMenuScroll = vgui.Create( "DScrollPanel", DBDArmMenu )
	DBDArmMenuScroll:Dock( FILL )
	 
	local  DBDArmMenuList = vgui.Create( "DIconLayout", DBDArmMenuScroll )
	DBDArmMenuList:Dock( FILL ) 
	DBDArmMenuList:SetSpaceY( 10 ) 
	DBDArmMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDArmMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/dredge/dredge_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_arm 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDArmMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dredge/dredge_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_arm 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDArmMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dredge/dredge_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_arm 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDArmMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dredge/dredge_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_arm 4")
		end

	--------------- Weapon Menu --------------------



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
		button1:SetImage( "customicons/dredge/dredge_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_weapon models/dbd/wepmodels/dredge_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dredge/dredge_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_weapon models/dbd/wepmodels/dredge_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dredge/dredge_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_weapon models/dbd/wepmodels/dredge_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dredge/dredge_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_dredge_weapon models/dbd/wepmodels/dredge_wep4.mdl")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDDredge_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddredge = true, npc_drg_dbddredgeteam = true}
	local plocker = bot:GetNWEntity('DBDDredge_Locker',nil)
	local aiming = bot:GetNWBool('DBDDredge_Aiming',false) 
	local teleporting = bot:GetNWBool('DBDDredge_Teleporting',false)
	local inlocker = bot:GetNWBool('DBDDredge_InLocker',false)
	local nightfall = bot:GetNWBool('DBDDredge_NightFall',false)
	local nfdur = math.max(0,bot:GetNWInt('Dredge_NFDur',60))
	local charges = bot:GetNWInt('DBDDredge_PCharges',4)
	local dispcd = bot:GetNWInt('Dredge_DispCD',0)
	if bottbl[bot:GetClass()] then
	
	surface.SetTexture(DBDIcon("overlays/dbddredge/dredge_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( charges,true)	
	surface.SetFont( "HudSelectionText" ) 
	
	---------------- NF Bar ------------------------
	if !nightfall then
	
	local maxvalue =  bot:GetNWInt('DBDDredge_Charges',0)
	local rvalue = bot:GetNWInt('DBDDredge_MaxCharges',0)
	rvalue = maxvalue/rvalue
	rvalue = rvalue*0.33
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58, scrh / 1.07 + scrh * 0.04 - boxH / 2.6, boxW*0.33, boxH*0.15 )
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58 + boxW * 0.009, scrh / 1.07 + scrh * 0.04 - boxH / 2.6, boxW*DBD_SmoothedProgress("dredge_nightfall", rvalue), boxH*0.15 )
	
	end
	
	---------------- NF Duration ------------------------
	
	if nightfall == true then
	
	surface.SetTexture(DBDIcon("overlays/dbddredge/night_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.6, scrh / 1.1 + scrh * 0.04 - boxH / 2, boxW*0.15, boxH*0.6 )
	
		surface.SetFont( "HudNumbers" )
		surface.SetTextColor( col.r, col.g, col.b, 70 )
		surface.SetTextPos( scrw * 0.475 + boxW *-1.45, scrh / 1.08 + scrh * 0.04 - boxH / 2 )
		surface.DrawText( nfdur,true)
		surface.SetFont( "HudSelectionText" )
	end
	
	------------------- Button Binding ----------------------------------------------
	if CurTime() > dispcd then
	
	
	if !aiming and !inlocker then

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Charge Teleport")
	end
	
	if aiming and !inlocker then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.21, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.05, scrh / 1.175 - boxH / 2 ) 
	surface.DrawText( "Return To Remnant")
	end
	
	
	local bindp = 0.3
	local textp = 0.45
	
	if inlocker and !teleporting then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+jump"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.2, scrh / 1.225 - boxH / 2, boxW*0.2, boxH*0.8 )
	

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.03, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Exit Locker")	
	end
	
	
	if IsValid(plocker) and charges != 0 then
	
	if aiming || inlocker then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *bindp, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *textp, scrh / 1.175 - boxH / 2 ) 
	surface.DrawText( "Teleport")	
	end
	end
	
	end
	
	------------------- Instinct Waypoints ----------------------------------------------		
	local kicd = bot:GetNWInt('DBD_KICD',0)
	for k,v in pairs(ents.GetAll()) do  
	
	if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
	if nightfall and inlocker and !teleporting and bot:GetPos():Distance(v:GetPos()) < 2000 and bot:GetPos():Distance(v:GetPos()) > 100 then
	local pos = v:GetPos() + v:GetUp()*50
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/killer_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 50,pos.y -22,96,96) 
	surface.SetTextPos(pos.x - 15,pos.y)
	
	if CurTime() > kicd and bot:GetPos():Distance(v:GetPos()) < 2000 then
	surface.PlaySound("dbd/dredge/sfx/killer_instinct.mp3")
	end
	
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

local LightingModeChanged = false
hook.Add( "PreRender", "dbddredge_fullbright", function()
	local ply = LocalPlayer()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddredge = true, npc_drg_dbddredgeteam = true}

		if bottbl[bot:GetClass()] and bot:GetNWBool('DBDDredge_NightFall',false) == true then
		
	render.SetLightingMode( 2 )
	LightingModeChanged = true 
	
	
	end
	end
end )

local function EndOfLightingMod()
	local ply = LocalPlayer()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddredge = true, npc_drg_dbddredgeteam = true}

		if bottbl[bot:GetClass()] and bot:GetNWBool('DBDDredge_NightFall',false) == true then
		
		
	if LightingModeChanged then
		render.SetLightingMode( 0 )
		LightingModeChanged = false
	end
	
	
	
	end
	end 
end
hook.Add( "PostRender", "fullbright", EndOfLightingMod )
hook.Add( "PreDrawHUD", "fullbright", EndOfLightingMod )

local pattern = Material("overlays/dbddredge/plain.png")

hook.Add( "RenderScreenspaceEffects", "TexturizeShader", function()
	local ply = LocalPlayer()
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbddredge = true, npc_drg_dbddredgeteam = true}

		if bottbl[bot:GetClass()] and bot:GetNWBool('DBDDredge_NightFall',false) == true then
		DrawTexturize( 1, pattern ) 
		end
	
	end
end )


	hook.Add("HUDPaint", "DBDAuras_DBDDredgeLockers", function()
		local ply = LocalPlayer()
		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbddredge" then
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		local plocker = bot:GetNWEntity('DBDDredge_Locker',nil)
		local aiming = bot:GetNWBool('DBDDredge_Aiming',false) 		
		local inlocker = bot:GetNWBool('DBDDredge_InLocker',false)
		if aiming || inlocker then

		cam.Start3D()


			for k,v in pairs(ents.FindByClass("prop_vehicle_prisoner_pod")) do
				if v:GetModel() == "models/dbd/dbdnb_entities/dbd_locker.mdl" then
				
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
					
				end
	
				if v == plocker then
				render.SetColorModulation(255,0,0)
				else
				render.SetColorModulation(255,255,255)
				end
	
					if dist >= 75 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end

		end
		cam.End3D()

	end
	
		end
	end)



------------------- Gateway View -------------------

hook.Add("CalcView", "DBDCen_GateViewFunc", function(ply, origin, angles, fov, znear, zfar)

end)


local DBDCen_GatewayViewFunc = function(ply, origin, angles)
	local gate = LocalPlayer():GetNWEntity('DBDCen_GatePos',nil)
	if IsValid(gate) then
    local view = {}
		if gate:GetClass() == "cenobite_chainprojectile" then
		view.origin = gate:GetPos() + gate:GetForward()*15
		elseif gate:GetClass() == "mastermind_grabtarget" then
		view.origin = gate:GetPos() + gate:GetUp()*65 + gate:GetForward()*-20
		else
		view.origin = gate:GetPos()
		end
    view.angles = angles
    view.fov = fov
	return view
	end
end
hook.Add("CalcView", "DBDCen_GatewayView", DBDCen_GatewayViewFunc)


hook.Add("HUDPaint", "draw_viewmodeldbdcenobite", function()
	local gate = LocalPlayer():GetNWEntity('DBDCen_GatePos',nil)
	if IsValid(gate) then
	LocalPlayer():DrawViewModel( false ) 
	end
end)

CreateConVar( "dbd_executioner_powermovemulti", 0.85, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_trailregenrate", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_trailregenamount", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_traildamage", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_traildamagerate", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_traildecaytime", 120, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_maxtrailcharges", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_spikedamage", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_spikereps", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_tormentmeleedamageadd", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_tormentspikedamageadd", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_tormentmeleehealthregain", 150, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_tormentspikehealthregain", 75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_tormentduration", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_executioner_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_executioner_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_executionerr_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executionerr_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_weapon", "models/dbd/wepmodels/executioner_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_executioner_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )



-----------------------------------------
hook.Add("Initialize","DBD Executioner",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsexecutioner", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_PyramidHead", "The Executioner", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_executioner_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_executioner_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_executioner_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_executioner_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Power Move Speed Multi", "dbd_executioner_powermovemulti", 0.5, 1.25 )
		panel:ControlHelp("His default move speed is multiplied by this amount when using his power.(Default : 0.85)")
		
		panel:NumSlider( "Trail Regen Rate", "dbd_executioner_trailregenrate", 0.1, 1 )
		panel:ControlHelp("How fast does he regain trail charges? (Default : 0.5)")
		
		panel:NumSlider( "Trail Regen Amount", "dbd_executioner_trailregenamount", 1, 100, 0 )
		panel:ControlHelp("How many charges does he gain per regen? (Default : 4)")
		
		panel:NumSlider( "Trail Damage", "dbd_executioner_traildamage", 0, 25,0 )
		panel:ControlHelp("How much damage does the trail deal? (Default : 1)")
		
		panel:NumSlider( "Trail Damage Rate", "dbd_executioner_traildamagerate", 0.1, 1.5 )
		panel:ControlHelp("How fast does the trail deal damage? (Default : 0.5)")
		
		panel:NumSlider( "Trail Lifetime", "dbd_executioner_traildecaytime", 30, 240,0 )
		panel:ControlHelp("How long do the trails stay active before being removed? (Default : 120)")
		
		panel:NumSlider( "Max Trail Charges", "dbd_executioner_maxtrailcharges", 10, 250,0 )
		panel:ControlHelp("Maxmimum amount of trail charges he can have at a time. (Default : 50)")
		
		panel:NumSlider( "Spike damage", "dbd_executioner_spikedamage", 10, 50,0 )
		panel:ControlHelp("How much damage does getting hit by the spikes deal? (doesnt matter if multiple hit you.) (Default : 25)")
		
		panel:NumSlider( "Spike Reps", "dbd_executioner_spikereps", 5, 50,0 )
		panel:ControlHelp("How many rows of spikes are shot out by the Executioner? (Default : 12)")
		
		panel:NumSlider( "Torment Duration", "dbd_executioner_tormentduration", 5, 120,0 )
		panel:ControlHelp("How long does a victim stay tormented for? (Default : 30)")

		panel:NumSlider( "Torment Melee Damage Add", "dbd_executioner_tormentmeleedamageadd", 0, 200,0 )
		panel:ControlHelp("How much extra melee damage should he deal when attacking a tormented victim? (Default : 15)")
		
		panel:NumSlider( "Torment Spike Damage Add", "dbd_executioner_tormentspikedamageadd", 0, 200,0 )
		panel:ControlHelp("How much extra spike damage does he deal when hitting a tormented victim? (Default : 15)")
	
		panel:NumSlider( "Torment Melee Health Regain", "dbd_executioner_tormentmeleehealthregain", 0, 500,0 )
		panel:ControlHelp("How much HP does he regain when hitting a tormented victim with a melee attack? (Default : 150)")
		
		panel:NumSlider( "Torment Spike Health Regain", "dbd_executioner_tormentspikehealthregain", 0,500,0 )
		panel:ControlHelp("How much HP does he regain when hitting a tormented victim with a ranged attack? (Default : 75)")

		panel:CheckBox( "Random Cosmetics","dbd_executioner_randomc")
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
		button1:SetImage( "customicons/dbdexecutioner/executioner_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdexecutioner/executioner_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdexecutioner/executioner_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_head 2")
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
		button1:SetImage( "customicons/dbdexecutioner/executioner_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdexecutioner/executioner_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdexecutioner/executioner_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_executionerr_body 2")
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
		button1:SetImage( "wepicons/executioner/executioner_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_executioner_weapon models/dbd/wepmodels/executioner_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/executioner/executioner_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_executioner_weapon models/dbd/wepmodels/executioner_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/executioner/executioner_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_executioner_weapon models/dbd/wepmodels/executioner_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/executioner/executioner_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_executioner_weapon models/dbd/wepmodels/executioner_wep4.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDExecutioner_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdexecutioner = true, npc_drg_dbdexecutionerteam = true}
	if bottbl[bot:GetClass()] then
	
	
	local sworddown = bot:GetNWBool('DBDExecutioner_SwordDown',false)
	local maxcharges = bot:GetNWInt('DBDExecutioner_MaxCharges',0)
	local charges = bot:GetNWInt('DBDExecutioner_Charges',0)
	local value = charges/maxcharges
	local dispcd = bot:GetNWInt('DBDExec_DispCD',0)
	
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdexecutioner/executioner_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )



	-------------- Power Bar -------------------------------------------------------

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )
	

	if sworddown == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end

	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("executioner_charges", value), boxH*0.2 )


	-------------- Binds -------------------------------------------------------
	if CurTime() > dispcd then
	
	local bind = "+attack2"
	local text = "Rites Of Judgement"
	if sworddown == true then
	bind = "+attack"
	text = "Punishment Of The Damned"	
	end
	
	surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.025, scrh / 1.18 - boxH / 2 )
	surface.DrawText(text) 
	end
	
	end
	end
end )

-------------------- Tormented icon ----------------------------
hook.Add( "HUDPaint", "DBDEffect_Tormented", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	
	if ply:GetNWBool('DBDTrail_Tormented',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdexecutioner/tormented_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *1.80, scrh / 1.35 - boxH / 2, boxW*0.125, boxH*0.45 )
	
	surface.SetFont( "Default" )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.85, scrh / 1.285 - boxH / 2 ) 	
	surface.DrawText( math.max(0,ply:GetNWInt('DBDTorment_Duration',0)),true) 
	
	
	end
end )

CreateConVar( "dbd_ghostface_stalkrate", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_drainrate", 0.65, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_exposeduration", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_exposedamageadd", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_shroudgainamount", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_ghostface_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_ghostface_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_ghostfacee_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostfacee_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_weapon", "models/dbd/wepmodels/ghostface_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_ghostface_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Ghostface",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsGhostface", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_Ghostie", "The Ghostface", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_ghostface_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_ghostface_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_ghostface_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_ghostface_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Stalk Rate", "dbd_ghostface_stalkrate", 0.25, 1 )
		panel:ControlHelp("How fast can a target get exposed when stalked? (Default : 0.8)")
		
		panel:NumSlider( "Drain Rate", "dbd_ghostface_drainrate", 0.1, 5 )
		panel:ControlHelp("How fast does his power drain when detected? (Default : 0.65)")
		
		panel:NumSlider( "Recharge rate", "dbd_ghostface_shroudgainamount", 1, 25 )
		panel:ControlHelp("How fast does his power recharge? (Default : 5)")
		
		panel:NumSlider( "Exposed Duration", "dbd_ghostface_exposeduration", 5, 80 )
		panel:ControlHelp("How long does a target stay exposed for? (Default : 30)")
		
		panel:NumSlider( "Exposed Damage Add", "dbd_ghostface_exposedamageadd", 15, 100 )
		panel:ControlHelp("How much extra damage does an exposed target take? (Default : 50)")

		panel:CheckBox( "Random Cosmetics","dbd_ghostface_randomc")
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
		button1:SetImage( "customicons/dbdghostface/ghostface_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdghostface/ghostface_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdghostface/ghostface_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdghostface/ghostface_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdghostface/ghostface_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdghostface/ghostface_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_head 5")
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
		button1:SetImage( "customicons/dbdghostface/ghostface_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdghostface/ghostface_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdghostface/ghostface_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdghostface/ghostface_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdghostface/ghostface_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 4")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdghostface/ghostface_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostfacee_body 5")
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
		button1:SetImage( "wepicons/ghostface/ghostface_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/ghostface/ghostface_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/ghostface/ghostface_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/ghostface/ghostface_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/ghostface/ghostface_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/ghostface/ghostface_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_ghostface_weapon models/dbd/wepmodels/ghostface_wep6.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDGhostface_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdghostface = true, npc_drg_dbdghostfaceteam = true}
	if bottbl[bot:GetClass()] then
	
	local charges = bot:GetNWInt('DBDGhostface_ShroudCharges',0)
	local maxcharges = bot:GetNWInt('DBDGhostface_MaxShroudCharges',0)
	local chargevalue = charges/maxcharges
	local shrouded = bot:GetNWBool('DBDGhostface_Shrouded',false)
	local stalking = bot:GetNWBool('DBDGhostface_Stalking',false)
	local dispcd = bot:GetNWInt('DBDGhostFace_DisplayCD',0)
	------------------- Power Icon ----------------------------------------------

		if shrouded == true then
		surface.SetTexture(surface.GetTextureID("overlays/dbdghostface/ghostface_icon2"))
		else
		surface.SetTexture(surface.GetTextureID("overlays/dbdghostface/ghostface_icon1"))
		end
		surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	------------------- Power Bar ----------------------------------------------

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )


	if shrouded == false then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("ghostface_shroud", chargevalue), boxH*0.2 )

	------------------- Shroud Cooldown/Button ----------------------------------------------
	if CurTime() > dispcd and stalking == false then
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.065, scrh / 1.175 - boxH / 2 )
	
		if shrouded == false then
		surface.DrawText( "Enter Night Shroud")
		else
		surface.DrawText( "Stalk")
		end

	end
	------------------- Stalk Information ------------------
	for k,v in pairs(ents.GetAll()) do
	if v:GetNWBool('DBDGhostface_Stalked'..bot:EntIndex(),false) == true then
surface.SetFont( "Default" ) 
		if v:GetNWBool('DBDGhostface_Exposed',false) == false then
			local pos = v:GetPos() + v:GetUp()*50
			pos = pos:ToScreen()
			surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdenemy_icon"))
			surface.SetDrawColor(0,0,0,200)
			surface.DrawTexturedRect(pos.x - 16,pos.y -16,32,32)
			surface.SetTextPos(pos.x - 60,pos.y + 10)
	
			if v:IsPlayer() then
			surface.DrawText( v:GetName().." - "..math.Round(v:GetNWInt( 'DBDExposeMeter' ),1).." / 100")
			else
			surface.DrawText( v:GetClass().." - "..math.Round(v:GetNWInt( 'DBDExposeMeter' ),1).." / 100")
			end	
		else
			local pos = v:GetPos() + v:GetUp()*50
			pos = pos:ToScreen()
			surface.SetTexture(surface.GetTextureID("overlays/dbdshared/exposed_icon"))
			surface.SetDrawColor(0,0,0,200)
			surface.DrawTexturedRect(pos.x - 16,pos.y -16,32,32)
			surface.SetTextPos(pos.x - 60,pos.y + 10)
	
			if v:IsPlayer() then
			surface.DrawText( v:GetName().." - "..v:GetNWInt('DBDGhostface_ExposedDur',0))
			else
			surface.DrawText( v:GetClass().." - "..v:GetNWInt('DBDGhostface_ExposedDur',0))
			end
		end
	end	
	end



	end
	end
end )

-------------------- Exposed icon ----------------------------
hook.Add( "HUDPaint", "DBDEffect_Exposed", function() --- thanks to DanFMN's Hud painting tutorial
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)

	if ply:GetNWBool('DBDGhostface_Exposed',false) == true then

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/exposed_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *1.80, scrh / 1.265 - boxH / 2, boxW*0.125, boxH*0.45 )

	surface.SetFont( "Default" )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.85, scrh / 1.215 - boxH / 2 ) 
	surface.DrawText( math.max(0,ply:GetNWInt('DBDGhostface_ExposedDur',0)),true) 
	
	end
end )