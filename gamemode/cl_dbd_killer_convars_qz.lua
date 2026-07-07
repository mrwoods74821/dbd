CreateConVar( "dbd_shape_stalkrate", 0.15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_starttier", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_tier3dur", 45, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_tier3damage", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_tier1movemulti", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_tier2movemulti", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_tier3movemulti", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_stalkmovemulti", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_shape_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_shape_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_shape_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_shape_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_weapon", "models/dbd/wepmodels/shape_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_shape_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Shape",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsshape", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_Macklemore", "The Shape", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_shape_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_shape_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_shape_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_shape_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Stalk Rate ", "dbd_shape_stalkrate", 0.01, 0.5 )
		panel:ControlHelp("how fast the meter builds when stalking victims(Default : 0.15)")
		
		panel:NumSlider( "Start Tier", "dbd_shape_starttier", 1, 3,0 )
		panel:ControlHelp("Which tier he starts in. (Default : 1)")
		
		panel:NumSlider( "Tier 3 Duration", "dbd_shape_tier3dur", 5, 100,0 )
		panel:ControlHelp("How long does tier 3 last? (Default : 45)")
		
		panel:NumSlider( "Tier 3 Damage", "dbd_shape_tier3damage", 25, 200,0 )
		panel:ControlHelp("How much damage does he deal while in tier 3?(Default : 100)")
		
		panel:NumSlider( "Tier 1 Move Multi", "dbd_shape_tier1movemulti", 0.25, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while in tier 1 (Default : 0.75)")
		
		panel:NumSlider( "Tier 2 Move Multi", "dbd_shape_tier2movemulti", 0.5, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while in tier 2 (Default : 1)")
		
		panel:NumSlider( "Tier 3 Move Multi", "dbd_shape_tier3movemulti", 0.5, 2 )
		panel:ControlHelp("His default move speed is multiplied by this amount while in tier 3(Default : 1.25)")
		
		panel:NumSlider( "Stalk Move Multi", "dbd_shape_stalkmovemulti", 0.1, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while stalking (Default : 0.5)")



		panel:CheckBox( "Random Cosmetics","dbd_shape_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:NumSlider( "Body Cosmetic", "dbd_shape_body", 1, 2, 0 )		
		panel:ControlHelp("What body cosmetic should they have")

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
		button1:SetImage( "wepicons/shape/shape_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_shape_weapon models/dbd/wepmodels/shape_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/shape/shape_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_shape_weapon models/dbd/wepmodels/shape_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/shape/shape_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_shape_weapon models/dbd/wepmodels/shape_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/shape/shape_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_shape_weapon models/dbd/wepmodels/shape_wep4.mdl")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDShape_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdshape")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdshape = true, npc_drg_dbdshapeteam = true}
	if bottbl[bot:GetClass()] then
	local tier = bot:GetNWInt('DBDShape_CurTier',1)
	local stalking = bot:GetNWBool('DBDShape_Stalking',false)
	local charges = bot:GetNWBool('DBDShape_StalkCharges',false)
	local maxcharges = bot:GetNWInt('DBDShape_MaxTier'..tier..'StalkCharges',0)
	local value = DBD_SmoothedProgress("shape_stalk", charges/maxcharges)
	local dispcd = bot:GetNWInt('DBDShape_DispCD',0)
	local dur = bot:GetNWInt('DBDShape_Tier3Dur',0)
	local maxdur = bot:GetNWInt('DBDShape_MaxDur',60)
	local pathkeys = "overlays/dbdshared/keys/"
	dur = DBD_SmoothedProgress("shape_tier3", dur/maxdur)

	surface.SetFont( "HudSelectionText" ) 
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdshape/shape_tier"..tier)) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	------------------- Power Bar ----------------------------------------------

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )
	surface.SetDrawColor( Color(255,0,0,128) ) 
	if tier == 3 then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*dur, boxH*0.2 )	
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*value, boxH*0.2 )	
	end

	------------------- Stalk Text ----------------------------------------------

	if tier != 3 and CurTime() > dispcd then


		
			if stalking == false then
			
				surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
				surface.SetDrawColor( Color(255,0,0,128) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
				
			
			surface.SetTextColor( col.r, col.g, col.b )
			surface.SetTextPos( scrw / 2 + boxW *0.06, scrh / 1.175 - boxH / 2 ) 
			surface.DrawText( "Stalk",true)
			
			end
	
	end
	
	
	
	------------------- Stalk Information ------------------
	for k,v in pairs(ents.GetAll()) do
	if v:GetNWBool('DBDShape_Stalked'..bot:EntIndex(),false) == true then

		local pos = v:GetPos() + v:GetUp()*50
		pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdenemy_icon"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 16,pos.y -16,32,32)
		surface.SetTextPos(pos.x - 60,pos.y + 10)
	
		if v:IsPlayer() then
		surface.DrawText(v:GetName())
		else
		surface.DrawText(v:GetClass())
		end
	end	
	end

	end
	end
end )

CreateConVar( "dbd_singularity_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_singularity_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_singularity_pods", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_octime", 7, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_ocdmgadd", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_ocspeedadd", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_printer_chargerate", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_printer_chargeamnt", 0.4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_printer_accamnt", 18, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_printer_charges", 1000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_skin", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_weapon", "models/dbd/wepmodels/singularity_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_singularity_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 


-----------------------------------------
hook.Add("Initialize","DBD singularity",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingssingularity", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Singularity", "The Singularity", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_singularity_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_singularity_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_singularity_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")

		panel:CheckBox( "Use Power","dbd_singularity_power")
		panel:ControlHelp("Toggles use of his power")

		panel:NumSlider( "Pod Amount", "dbd_singularity_pods", 1, 20,0 )
		panel:ControlHelp("Maximum amount of pods it can store at a time (Default : 15)")

		panel:NumSlider( "Overclock Duration", "dbd_singularity_octime", 0, 20,0 )
		panel:ControlHelp("How long overclock mode stays active after teleporting (Default : 7)")

		panel:NumSlider( "Overclock Damage Add", "dbd_singularity_ocdmgadd", 0, 50,0 )
		panel:ControlHelp("Extra damage added to melee attacks while overclocked (Default : 10)")

		panel:NumSlider( "Overclock Speed Add", "dbd_singularity_ocspeedadd", 0, 150,0 )
		panel:ControlHelp("Extra move speed added while overclocked (Default : 100)")

		panel:NumSlider( "Printer Charge Rate", "dbd_singularity_printer_chargerate", 0, 1 )
		panel:ControlHelp("How fast the 3d printers gain passive charges (Default : 0.1)")

		panel:NumSlider( "Printer Charge Amount", "dbd_singularity_printer_chargeamnt", 0, 2 )
		panel:ControlHelp("How much progress is added to the 3d printer per rate (Default : 0.4)")

		panel:NumSlider( "Printer Accelerate Amount", "dbd_singularity_printer_accamnt", 1, 50,0 )
		panel:ControlHelp("How much progress is added to the 3d printer when a player interacts with the printer (Default : 18)")

		panel:NumSlider( "Printer Max charges", "dbd_singularity_printer_charges", 100, 3000,0 )
		panel:ControlHelp("How many charges the 3d printer needs to fully print an EMP (Default : 1000)")



		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Skin ----------			")

		panel:CheckBox( "Random Skin","dbd_singularity_randomc")
		panel:ControlHelp("Toggles random skin on spawn")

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
		button1:SetSize(150,150)
		button1:SetImage( "customicons/dbdsingularity/singularity_skin1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_singularity_skin models/dbd/singularity_ref.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(150,150)
		button2:SetImage( "customicons/dbdsingularity/singularity_skin2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_singularity_skin models/dbd/singularity_skin2.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDsingularity_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdsingularity")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)


	-------------- Detection Waypoints --------------
	if !ply:DrG_IsPossessing() then

		for k,v in pairs(ents.GetAll()) do
			if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
				if v:GetNWBool('DBD_DetectEffect',false) == true and v != ply then
					local pos = v:GetPos() + v:GetUp()*45
					pos = pos:ToScreen()
					
					if v:GetNWBool('DBDSingu_Infected',false) == true then
						surface.SetTexture(surface.GetTextureID("overlays/dbdsingularity/alert_teleport"))
					else
						surface.SetTexture(surface.GetTextureID("overlays/dbdsingularity/alert_infect"))
					end


					surface.SetDrawColor(0,0,0,200)
					surface.DrawTexturedRect(pos.x - 50,pos.y - 50,100,100)

				end
			end
		end
	end

	-------------------------------------------------
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdsingularity = true, npc_drg_dbdsingularityteam = true}
	
	local oclocked = bot:GetNWBool('DBDSing_Overclocked',false)
	local scouting = bot:GetNWBool('DBDSing_Scouting',false)
	local recovering = bot:GetNWBool('DBDPod_Recovering',false)
	local aiming = bot:GetNWBool('DBDSing_Aiming',false)
	local selpod = bot:GetNWEntity('DBDSingu_SelPod',nil)
	local curpod = bot:GetNWEntity('DBDSingu_CurPod',nil)
	local dispcd = bot:GetNWInt('DBDSing_DispCD',0)
	local pods = bot:GetNWInt('DBDSing_Pods',0)
	local maxvalue = 150
	local setvalue = bot:GetNWInt('DBDPod_InfectCharges',0)
	setvalue = setvalue/maxvalue
	if bottbl[bot:GetClass()] then
	
	if CurTime() > dispcd then
	surface.SetTexture(DBDIcon("overlays/dbdtrapper/dbdtrapper_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	end

	------- pod Count -------
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( pods,true)	
	surface.SetFont( "HudSelectionText" ) 
	
		-------------------- Aim/Shoot pods ---------------------------------------------
		

			if !scouting and !oclocked and CurTime() > dispcd then

				local num = 0.06
				local num2 = -0.1

				if IsValid(selpod) then
					num = 0.26
					num2 = 0.1
				end

			if !aiming then

			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
			surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
	
			surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.11 - boxH / 0.9 ) 
			surface.DrawText( "Charge",true)	
		
			surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.11 - boxH / 1.05 ) 
			surface.DrawText( "Pods",true)

			else

				surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
				surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
		
				surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.11 - boxH / 0.9 ) 
				surface.DrawText( "Shoot",true)	
			
				surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.11 - boxH / 1.05 ) 
				surface.DrawText( "Pod",true)

			end

		end

		-------------------- Select Pod ---------------------------------------------
		if IsValid(selpod) and curpod != selpod and !aiming and !oclocked and CurTime() > dispcd then
			local num = -0.1
			local num2 = -0.26
			surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
			surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
	
			surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.11 - boxH / 0.9 ) 
			surface.DrawText( "Select",true)	
		
			surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.11 - boxH / 1.05 ) 
			surface.DrawText( "Pod",true)
		end

		-------------------- Cancel Scout ---------------------------------------------
		if  scouting and CurTime() > dispcd then
			local num = 0.01
			local num2 = -0.15

			if IsValid(selpod) and curpod != selpod then
				 num = 0.15
				num2 = 0.01
			end

			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
			surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )		
	
			surface.SetTextPos( scrw / 2 + boxW *num - 0.1, scrh / 1.1 - boxH / 0.9 ) 
			surface.DrawText( "Cancel",true)
		end
	-------------------- Pod Progress Bar ---------------------------------------------
	
	if scouting == true and !recovering then

		if setvalue != 0 then
			surface.PlaySound( "dbd/singularity/pods/lock_loop.mp3" )
		end
		
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawRect( scrw / 2 + boxW *-0.49, scrh / 1.1 - boxH / 2, boxW*DBD_SmoothedProgress("singularity_pod", setvalue), boxH*0.18 )	
		end

	------------------- Pod Selection Arrow --------------------------------------------
	if !aiming then

		for k,v in pairs(ents.FindByClass("dbd_biopod")) do
			if selpod == v and curpod != v then
				local pos = v:GetPos() + v:GetUp()*20
				pos = pos:ToScreen()
				surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/selection_arrow"))
				surface.SetDrawColor(0,0,0,200)
				surface.DrawTexturedRect(pos.x - 4,pos.y -4,14,14)
			end
		end

	end
	
	end
	end
end )

hook.Add( "HUDPaint", "DBDSingu_CrateButtonPopUp", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_3dprinter")) == nil then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local eent = ply:GetEyeTrace().Entity
	local printerbarmat = Material( "models/wireframe" )
		if IsValid(eent) and ply:GetPos():Distance( eent:GetPos() + eent:GetUp()*20) <= 105 and eent:GetClass() == "dbd_3dprinter" and CurTime() > eent:GetNWInt('DBDCrate_ButtonCD') then
			local epos = eent:GetPos() + eent:GetUp()*20
			local activated = eent:GetNWBool('DBDCrate_Activated',false)
			epos = epos:ToScreen()

			if !activated then

			surface.SetTexture(DBDIcon(pathkeys..BindD("+use")))
			surface.SetDrawColor(0,0,0,200)
			surface.DrawTexturedRect(epos.x ,epos.y,40,40)

			local epos2 = eent:GetPos() + eent:GetUp()*40
			local ang = LocalPlayer():EyeAngles()
			
			end
		end
end )

hook.Add( "PreDrawEffects", "DBDSingu_BoxPrintBar", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_3dprinter")) == nil then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local eent = ply:GetEyeTrace().Entity
	local printerbarmat = Material( "models/wireframe" )
		if IsValid(eent) and eent:GetClass() == "dbd_3dprinter"  then
			local epos = eent:GetPos() + eent:GetUp()*20
			local activated = eent:GetNWBool('DBDCrate_Activated',false)
			epos = epos:ToScreen()

			if !activated then

			surface.SetTexture(DBDIcon(pathkeys..BindD("+use")))
			surface.SetDrawColor(0,0,0,200)
			surface.DrawTexturedRect(epos.x ,epos.y,40,40)

			local epos2 = eent:GetPos() + eent:GetUp()*35
			local ang = LocalPlayer():EyeAngles()

			cam.Start3D2D( epos2, Angle( 0, 90 + ang.y, 90 ), 0.15 )

				----- charge bar foundation ----
				surface.SetDrawColor( 255, 255, 255, 255 ) 
				surface.SetMaterial( printerbarmat )
				surface.DrawOutlinedRect( -56, -8, 112, 10 ) 

				---- charge bar overlay ----

				local charges = eent:GetNWInt('DBDCrate_Charges',0)
				local mcharges = eent:GetNWInt('DBDCrate_MaxCharges',0)
				mcharges = mcharges/112
				charges = charges/mcharges

				surface.SetDrawColor(0,160,160,255)
				surface.DrawRect(-56, -8, charges, 10)
		
			cam.End3D2D()	
			
			end
		end
end )

	hook.Add( "RenderScreenspaceEffects", "DBDSingularity_ScreenEffects", function() -------------- Render screen effects(blue lines + lifeline)
		local ply = LocalPlayer()

		if ply:GetNWBool('DBDSingu_Infected',false) == true then
			DrawMaterialOverlay("overlays/dbdsingularity/singu_infection",0)
		end

		if next(ents.FindByClass("npc_drg_dbdsingularity")) == nil then return end

		if ply:GetNWBool('DBD_DetectEffect',false) == true then
		DrawMaterialOverlay( "overlays/dbdsingularity/singu_detectview", 0 )
		end

		if ply:DrG_IsPossessing() then
			
		local bot = ply:DrG_Possessing()
		local scouting = bot:GetNWBool('DBDSing_Scouting',false)
		local oclocked = bot:GetNWBool('DBDSing_Overclocked',false)
		if oclocked == true then
			DrawMaterialOverlay("overlays/dbdsingularity/singu_possview",0)
		end

			if scouting == true then
				local recovering =  bot:GetNWBool('DBDPod_Recovering',false)
			
				if recovering then
				DrawMaterialOverlay("overlays/dbdsingularity/singu_detectviewdown",0)
				else
				DrawMaterialOverlay("overlays/dbdsingularity/singu_detectview",0)
				end
			end

			end
	end ) 
	
	hook.Add( "HUDPaint", "DBDSingu_HidePersonalPod", function()
			local ply = LocalPlayer()

			if next(ents.FindByClass("dbd_assimilation")) == nil then return end
			
		for k,v in pairs(ents.FindByClass("dbd_assimilation")) do if v:GetNWEntity('DBDAss_Target',nil) == ply then
			v:SetModelScale((0))
			else
			v:SetModelScale(1)
		end
		end
	end )

	hook.Add("HUDPaint", "DBDAuras_BioPODS", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdsingularity")) == nil then return end

	if !ply:DrG_Possessing() then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdsingularity" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aiming = bot:GetNWBool('DBDSing_Aiming',false)
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

		

			for k,v in pairs(ents.FindByClass("dbd_biopod")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				local activated = v:GetNWBool('DBDDrone_Activated',false)
				local selpod = bot:GetNWEntity('DBDSingu_SelPod',nil)
				local curpod = bot:GetNWEntity('DBDSingu_CurPod',nil)
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
					
				end
	
				if v == selpod and curpod !=v then
				
					render.SetColorModulation(255,255,0)
	
					
				else
	
						render.SetColorModulation(255,255,255)
				end
	
					if dist >= 75 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		cam.End3D()
	
		end
	end)

	hook.Add("HUDPaint", "DBDAuras_PodTarget", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdsingularity")) == nil then return end

	if !ply:DrG_Possessing() then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdsingularity" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aiming = bot:GetNWBool('DBDSing_Aiming',false)
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		local scouting = bot:GetNWBool('DBDSing_Scouting',false)

		
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local selpod = bot:GetNWEntity('DBDSingu_SelPod',nil)
				local target = bot:GetNWEntity('DBDPod_Target',selpod)
			
				if IsValid(target) and scouting then
				render.SetBlend(0.5)
				render.SetColorModulation(255,255,255)
				render.ModelMaterialOverride("")
				target:DrawModel()
				end
		cam.End3D()
	
		end
	end)


	hook.Add( "PreDrawOpaqueRenderables", "DBDSingularity_DrawTendrils", function()
		

		------------- Preview Effects --------------
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdsingularity")) == nil then return end

	if !ply:DrG_Possessing() then return end
	
		if ply:DrG_IsPossessing() then
			local bot = ply:DrG_Possessing()
			local bottbl = {npc_drg_dbdsingularity = true}
			
			if bottbl[bot:GetClass()] then
				local aiming = bot:GetNWBool('DBDSing_Aiming',false)
				local oclocked = bot:GetNWBool('DBDSing_Overclocked',false)
				local validtarget = bot:GetNWBool('DBDSingu_ValidTarget',true)
				if aiming and !oclocked then
				cam.Start3D()
				render.SetColorModulation(1,1,1)
				local ptrace = bot:GetNWVector('DBDSingu_PosTrace',Vector(0,0,0)) 
					if validtarget then 
					render.Model({model = "models/dbd/effect_podvalid.mdl", pos = ptrace,angle = ((ptrace - bot:GetPos())):Angle() + Angle(124,180,0) })
					else
						render.Model({model = "models/dbd/effect_podinvalid.mdl", pos = ptrace,angle = ((ptrace - bot:GetPos())):Angle() + Angle(124,180,0) })
					end	
				
				cam.End3D()
				end
			end
			
		end
	
		----------- Tendrils -------------
		local Mat = Material( "dbdrope/pod_tendrils" )
		local Mat2 = Material( "dbdrope/pod_tendrils2" )
		render.SetMaterial( Mat )
				for k,v in pairs(ents.FindByClass("dbd_biopod")) do
					local atup = v:GetAttachment(3)
					local atdown = v:GetAttachment(4)
					local atleft = v:GetAttachment(1)
					local atright = v:GetAttachment(2)
		
					local topstart = atup.Pos
					local topend = v:GetNWVector('DBDPOD_TopTendrilEnd',v:GetPos())
					render.DrawBeam( topstart, topend, 8, 0, 1,Color( 255, 255, 255 ) )				
	
					local upstart = atup.Pos
					local upend = v:GetNWVector('DBDPOD_UpTendrilEnd',v:GetPos())
					render.DrawBeam( upstart, upend, 8, 0, 1,Color( 255, 255, 255 ) )
	
					local downstart = atdown.Pos
					local downend = v:GetNWVector('DBDPOD_DownTendrilEnd',v:GetPos())
					render.DrawBeam( downstart, downend, 8, 0, 1,Color( 255, 255, 255 ) )
	
					local bottstart = atdown.Pos
					local bottend = v:GetNWVector('DBDPOD_BottomTendrilEnd',v:GetPos())
					render.DrawBeam( bottstart, bottend, 8, 0, 1,Color( 255, 255, 255 ) )
	
					render.SetMaterial( Mat2 )
	
					local leftstart = atleft.Pos
					local leftend = v:GetNWVector('DBDPOD_LeftTendrilEnd',v:GetPos())
					render.DrawBeam( leftstart, leftend, 5, 0, 1,Color( 255, 255, 255 ) )
					render.DrawBeam( leftstart, leftend + v:GetRight()*-10, 5, 0, 1,Color( 255, 255, 255 ) )
	
					local rightstart = atright.Pos
					local rightend = v:GetNWVector('DBDPOD_RightTendrilEnd',v:GetPos())
					render.DrawBeam( rightstart, rightend, 5, 0, 1,Color( 255, 255, 255 ) )
					render.DrawBeam( leftstart, leftend + v:GetRight()*15, 5, 0, 1,Color( 255, 255, 255 ) )
	
				end
		end )

		hook.Add("HUDPaint", "DBDAuras_EMPPrinters", function()
			local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_3dprinter")) == nil then return end

			local scrw,scrh = ScrW(), ScrH()
			local boxW,boxH = scrw * .25, scrh * .1	
		
			cam.Start3D()

			local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
			
	
			
	
				for k,v in pairs(ents.FindByClass("dbd_3dprinter")) do
					local ppos = ply:GetPos() + ply:GetForward()*-25
					local dist = ppos:Distance(v:GetPos())
					local dadd = 0
					dadd = math.max(0.0,math.min(1,(dist*0.0000705)))
					
		
						if dist >= 200 then 
						render.SetBlend(dadd)
						render.SetColorModulation(0,255,255)
						v:DrawModel()
						
					end
				end
			cam.End3D()
		end)

---------------- EMP Item ------------------------------------------
hook.Add( "HUDPaint", "DBDSingu_EMPItem", function()
	
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	
	if IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass() == "weapon_dbdemp" then

	local base = ply:GetNWInt('DBDEMP_MaxCharges',0)
	local charges = ply:GetNWInt('DBDEMP_Charges',0)
	local value = DBD_SmoothedProgress("emp_charge", charges/base)

	local charging = ply:GetNWBool('DBDEMP_Charging',false)

	local num = 0.06
	local num2 = -0.1
	------------------- Progress Bar ----------------------------------------------	
	surface.SetFont( "HudSelectionText" ) 
	if charging == true then
	

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.26 - boxH / 2.6, boxW*1, boxH*0.22 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.26 - boxH / 2.6, boxW*1*value, boxH*0.22 )	
	
	if charges == base then

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	

	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Blast EMP",true)

	end
	else

		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Charge EMP",true)	
		surface.SetFont( "HudSelectionText" ) 
	end


	end
	

end )

hook.Add( "PostDrawTranslucentRenderables", "DBDSingu_EMPSphere", function()

	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass() == "weapon_dbdemp" then

	local base = ply:GetNWInt('DBDEMP_MaxCharges',0)
	local charges = ply:GetNWInt('DBDEMP_Charges',0)
	local charging = ply:GetNWBool('DBDEMP_Charging',false)
	local pos = ply:GetPos()

	local radius = 750
	local wideSteps = 62
	local tallSteps = 62
	local spherered = Material("models/dbd/singularity/effects/empsphere_red")
	local spheregreen = Material("models/dbd/singularity/effects/empsphere_green")
	local rad = ply:GetNWInt('DBDEMP_Size',0)

		if charging then

			if charges != base then
				render.SetMaterial(spherered)
				render.DrawSphere( pos, rad, wideSteps, tallSteps, Color( 255, 0, 0, 1 ) )

			else
				render.SetMaterial(spheregreen)
				render.DrawSphere( pos, rad, wideSteps, tallSteps, Color( 0, 255, 0, 1 ) )

			end


		end


	end
end )

CreateConVar( "dbd_skullmerchant_trapcd", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_trapdamage", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_traplife", 120, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_traptime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_mintrapdist", 	100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_skullmerchant_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_skullmerchant_drones", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_detectscale", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_trackerdur", 45, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_exposedur", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_activedur", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_buildrate", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_exposedmgadd", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_radarslow", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_radarslowmulti", 0.70, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_droneslow", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_droneslowmulti", 0.70, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_weapon", "models/dbd/wepmodels/skullmerchant_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_skullmerchant_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })



-----------------------------------------
hook.Add("Initialize","DBD skullmerchant",function()
-----------------------------------------
end)



hook.Add( "PopulateToolMenu", "CustomMenuSettingsSkullMerchant", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Skully", "The Skull Merchant", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_skullmerchant_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_skullmerchant_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_skullmerchant_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")


		panel:NumSlider( "Max Drones", "dbd_skullmerchant_drones", 1, 12,0 )
		panel:ControlHelp("Maximum amount of drones that can be held at at time (Default : 6)")

		panel:NumSlider( "Detection Scale", "dbd_skullmerchant_detectscale", 0.5, 3, 1 )
		panel:ControlHelp("Scale of the detection range from the drones (Default : 1)")

		panel:NumSlider( "Tracker Duration", "dbd_skullmerchant_trackerdur", 5, 180, 0 )
		panel:ControlHelp("How long the tracker stays active on a player after they hack a drone (Default : 45)")

		panel:NumSlider( "Exposed Duration", "dbd_skullmerchant_exposedur", 5, 180, 0 )
		panel:ControlHelp("How long players get exposed for when the detection meter fills up on the enemy (Default : 60)")		

		panel:NumSlider( "Active Duration", "dbd_skullmerchant_activedur", 5, 240, 0 )
		panel:ControlHelp("How long the drones stay active for when triggered (Default : 20)")

		panel:NumSlider( "Exposed Build Rate", "dbd_skullmerchant_buildrate", 3, 6, 0 )
		panel:ControlHelp("The build up rate for enemies in the drones active area (Default : 4)")

		panel:NumSlider( "Exposed Damage Add", "dbd_skullmerchant_exposedmgadd", 5, 250, 0 )
		panel:ControlHelp("How much extra damage is dealt to exposed enemies (Default : 50)")

		panel:CheckBox("Radar Slow", "dbd_skullmerchant_radarslow")
		panel:ControlHelp("Should Skull Merchant slow down while looking at her radar?")

		panel:NumSlider( "Radar Slow Multiplier", "dbd_skullmerchant_radarslowmulti", 0.1, 1, 2 )
		panel:ControlHelp("Sets Skull Merchant's movement speed to this amount while she's looking at her drone. (Default : 0.7)")

		panel:CheckBox("Drone Slow", "dbd_skullmerchant_droneslow")
		panel:ControlHelp("Should Skull Merchant slow down while placing a drone?")

		panel:NumSlider( "DroneSlow Multilier", "dbd_skullmerchant_droneslowmulti", 0.1, 1, 2 )
		panel:ControlHelp("Sets Skull Merchant's movement speed to this amount while she places a drone. (Default : 0.7)")


 
		panel:CheckBox( "Random Cosmetics","dbd_skullmerchant_randomc")
		panel:ControlHelp("Toggles random cosmetics on spawn")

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
		button1:SetSize(125,125)
		button1:SetImage( "customicons/dbdskullmerchant/skullmerchant_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_head models/dbd/heads/skullmerchant/skullmerchant_head1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(125,125)
		button2:SetImage( "customicons/dbdskullmerchant/skullmerchant_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_head models/dbd/heads/skullmerchant/skullmerchant_head2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(125,125)
		button3:SetImage( "customicons/dbdskullmerchant/skullmerchant_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_head models/dbd/heads/skullmerchant/skullmerchant_head3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(125,125)
		button4:SetImage( "customicons/dbdskullmerchant/skullmerchant_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_head models/dbd/heads/skullmerchant/skullmerchant_head4.mdl")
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
		button1:SetSize(125,125)
		button1:SetImage( "customicons/dbdskullmerchant/skullmerchant_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_body models/dbd/skullmerchant_ref.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(125,125)
		button2:SetImage( "customicons/dbdskullmerchant/skullmerchant_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_body models/dbd/skullmerchant_body2.mdl")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(125,125)
		button3:SetImage( "customicons/dbdskullmerchant/skullmerchant_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_body models/dbd/skullmerchant_body3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(125,125)
		button4:SetImage( "customicons/dbdskullmerchant/skullmerchant_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_body models/dbd/skullmerchant_body4.mdl")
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
		button1:SetSize(125,125)
		button1:SetImage( "customicons/dbdskullmerchant/skullmerchant_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_weapon models/dbd/wepmodels/skullmerchant_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(125,125)
		button2:SetImage( "customicons/dbdskullmerchant/skullmerchant_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_weapon models/dbd/wepmodels/skullmerchant_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(125,125)
		button3:SetImage( "customicons/dbdskullmerchant/skullmerchant_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_weapon models/dbd/wepmodels/skullmerchant_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(125,125)
		button4:SetImage( "customicons/dbdskullmerchant/skullmerchant_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_skullmerchant_weapon models/dbd/wepmodels/skullmerchant_wep4.mdl")
		end


	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDskullmerchant_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdskullmerchant")) == nil then return end

	if !ply:DrG_Possessing() then return end
	
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)

	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdskullmerchant = true, npc_drg_dbdskullmerchantteam = true}

	local canplacedrone = bot:GetNWBool('DBDSM_CanPlaceDrone',false)
	local radar = bot:GetNWBool('DBDSM_Radar',false)
	local seldrone = bot:GetNWEntity('DBDSM_SelDrone',nil)
	local activatecd = bot:GetNWInt('DBDSM_ActivateCD',0)
	local drones = bot:GetNWInt('DBDSM_Drones',6)
	local viewing = bot:GetNWBool('DBDSM_Viewing',false)
	if bottbl[bot:GetClass()] then
	
	surface.SetTexture(DBDIcon("overlays/dbdskullmerchant/dbdskullmerchant_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	------------------- Button Binding ----------------------------------------------

	if canplacedrone and drones != 0 and !radar then
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.03, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Place Drone" )
	
	end

	if !radar then
		local rvalue = 0

		if !canplacedrone then
			rvalue = 0.3
		else

			rvalue = 0
		end

	

		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
		
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *(0.2  - rvalue), scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
		
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *(0.37 - rvalue), scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Check Radar" )

	elseif IsValid(seldrone) then

		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
		
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.03, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Recall" )
		
		if seldrone:GetNWBool('DBDDrone_Activated',false) == false then

			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
		
			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *0.2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
			
			surface.SetFont( "HudSelectionText" ) 
			surface.SetTextColor( col.r, col.g, col.b )
			surface.SetTextPos( scrw / 2 + boxW *0.37, scrh / 1.17 - boxH / 2 ) 
			
				if activatecd <= 0 then
					surface.DrawText( "Activate" )
				end

		end
		
	end

	------- Drone Count -------
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( drones,true)	
	surface.SetFont( "HudSelectionText" ) 


	------------------- Drone Selection Arrow --------------------------------------------
	if radar then

		for k,v in pairs(ents.FindByClass("dbd_smdrone")) do
			if seldrone == v then
				local pos = v:GetPos() + v:GetUp()*60
				pos = pos:ToScreen()
				surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/selection_arrow"))
				surface.SetDrawColor(0,0,0,200)
				surface.DrawTexturedRect(pos.x - 4,pos.y -4,14,14)
			end
		end

	end
	------------------- Inwwwwwstinct Waypoints ----------------------------------------------

	for k,v in pairs(ents.GetAll()) do  
	
	if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
	if v:GetNWInt('DBDNB_ExposeMeter') >= 97  then
	local pos = v:GetPos() + v:GetUp()*50
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/killer_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 50,pos.y -22,96,96) 
	surface.SetTextPos(pos.x - 15,pos.y)
	 
		if v:IsPlayer() then
		surface.DrawText(v:Name()) 
		else
		surface.DrawText(v:GetClass().."["..v:EntIndex().."]") 
		end
		

		
	end
	end
	end 


	------------------- Radar Waypoints ----------------------------------------------

	if radar then

	for k,v in pairs(ents.GetAll()) do

			if  v:GetNWBool('DBDSM_Detected',false) == true || v:GetNWBool('DBD_BeingTracked',false) == true  then
			local pos = v:GetPos()
			pos = pos:ToScreen() 
			surface.SetDrawColor(200,200,0,255) 
			surface.DrawRect(pos.x - 5,pos.y -50,25,25)

			end
		end
	
	end

	end
	end
end )

------- Drone Hack UI 

hook.Add( "HUDPaint", "DBDskullmerchant_DroneHackUI", function()
	local ply = LocalPlayer()

	if ply:GetNWBool('DBDNB_HackingDrone',false) == false then return end

	if ply:GetNWBool('DBDNB_HackingDrone',false) == true then
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(15,15,15,255) 
	local col2 = Color(0,150,0,255)

	local dir1 = ply:GetNWInt('DBDNB_HackOrder1',8)
	local dir2 = ply:GetNWInt('DBDNB_HackOrder2',8)
	local dir3 = ply:GetNWInt('DBDNB_HackOrder3',8)
	local dir4 = ply:GetNWInt('DBDNB_HackOrder4',8)
	local count = ply:GetNWInt('DBDNB_Count',1)
	--surface.SetTexture(DBDIcon(pathkeys..BindD("+forward"))) 
	
	surface.SetDrawColor( col ) 
	if count > 0 then surface.SetDrawColor( col2 ) else surface.SetDrawColor( col ) end
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.4, scrh / 1.5 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetDrawColor( col ) 
	if count > 1 then surface.SetDrawColor( col2 ) else surface.SetDrawColor( col ) end
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.2, scrh / 1.5 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetDrawColor( col ) 
	if count > 2 then surface.SetDrawColor( col2 ) else surface.SetDrawColor( col ) end
	surface.DrawTexturedRect( scrw / 2 + boxW *0, scrh / 1.5 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetDrawColor( col ) 
	if count > 3 then surface.SetDrawColor( col2 ) else surface.SetDrawColor( col ) end
	surface.DrawTexturedRect( scrw / 2 + boxW *0.2, scrh / 1.5 - boxH / 2, boxW*0.15, boxH*0.5 )


	-------------- Key Binds ---------------
	surface.SetFont( "ContentHeader" ) 
	surface.SetTextColor( 255,255,255 )
	surface.SetTextPos( scrw / 2 + boxW *-0.37, scrh / 1.5 - boxH / 2 )
	surface.DrawText(BindD(dir1):upper())

	surface.SetFont( "ContentHeader" ) 
	surface.SetTextColor( 255,255,255 )
	surface.SetTextPos( scrw / 2 + boxW *-0.16, scrh / 1.5 - boxH / 2 )
	surface.DrawText(BindD(dir2):upper())

	surface.SetFont( "ContentHeader" ) 
	surface.SetTextColor( 255,255,255 )
	surface.SetTextPos( scrw / 2 + boxW *0.04, scrh / 1.5 - boxH / 2 )
	surface.DrawText(BindD(dir3):upper())

	surface.SetFont( "ContentHeader" ) 
	surface.SetTextColor( 255,255,255 )
	surface.SetTextPos( scrw / 2 + boxW *0.23, scrh / 1.5 - boxH / 2 )
	surface.DrawText(BindD(dir4):upper())
end

end)

-------------------- Exposed icon ----------------------------
hook.Add( "HUDPaint", "DBDEffect_Exposed", function() 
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

-------------------- Tracker icon ----------------------------
hook.Add( "HUDPaint", "DBDEffect_Tracker", function() 
	local ply = LocalPlayer()
	if ply:GetNWBool('DBD_BeingTracked',false) == false then return end
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,190,100)
	local tracked = ply:GetNWBool('DBD_BeingTracked',false) 
	local exposebar = ply:GetNWInt('DBDNB_ExposeMeter',0)
	local exposed = ply:GetNWBool('DBDGhostface_Exposed',false)
	local meter = DBD_SmoothedProgress("skullmerchant_tracker", exposebar/100)
	if tracked == true then

		surface.SetTexture(surface.GetTextureID("overlays/dbdskullmerchant/dbd_tracker"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *1.60, scrh / 1.105 - boxH / 2, boxW*0.15, boxH*0.45 )

	surface.SetFont( "GModWorldtip" )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.77, scrh / 1.092 - boxH / 2 ) 
	surface.DrawText( math.max(0,ply:GetNWInt('DBD_BeingTrackedDur',0)),true) 
	
	end

	if exposebar != 0 and exposed == false then 
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/exposed_icon"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *1.60, scrh / 1.17 - boxH / 2, boxW*0.15, boxH*0.45 )

		surface.SetDrawColor(190,45,45,255)
		surface.DrawRect(scrw / 2 + boxW *1.78, scrh / 1.160 - boxH / 2, 5, meter*25)

	end




end )

hook.Add("HUDPaint", "DBDAuras_Drones", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdskullmerchant")) == nil then return end

	if table.Count(ents.FindByClass("dbd_smdrone")) == 0 then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdskullmerchant" then

    cam.Start3D()
	local bot = ply:DrG_Possessing()
	local radar = bot:GetNWBool('DBDSM_Radar',false)
	local seldrone = bot:GetNWEntity('DBDSM_SelDrone',nil)
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	
		
        for k,v in pairs(ents.FindByClass("dbd_smdrone")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			local activated = v:GetNWBool('DBDDrone_Activated',false)

			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
			
			elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end

			if v == seldrone and radar then
			
				render.SetColorModulation(255,0,0)

				
			else

				if activated then
				
					render.SetColorModulation(255,255,0)
			
				else

					render.SetColorModulation(255,255,255)
			
				end
			end

				if dist >= 75 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
            end
        end
    cam.End3D()

	end
end)

CreateConVar( "dbd_spirit_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_spirit_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_speed", 308, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_spirit_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_spirit_startphasedist", 10000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_phasetomeleedist", 400, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_wanderphasecd", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_phasetime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_phasespeedmulti", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_phasecd", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_hideplayers", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_revealdist", 250, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_phasefindenemiesthroughwalls", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_weapon", "models/dbd/wepmodels/spirit_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_spirit_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} ) 

-----------------------------------------
hook.Add("Initialize","DBD Spirit",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsspirit", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Traversal Killers", "DBDKillerSettings_TheSpirit", "The Spirit", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_spirit_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_spirit_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_spirit_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_spirit_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "(AI) Start Phase Distance", "dbd_spirit_startphasedist", 2000, 10000,0 )
		panel:ControlHelp("How close until she is allowed to phase? (Default : 10000)")
		
		panel:NumSlider( "(AI) Phase To Melee Distance", "dbd_spirit_phasetomeleedist", 300, 750,0 )
		panel:ControlHelp("How close until she prefers to not phase? (Default : 400)")
		
		panel:NumSlider( "(AI) Wander Phase Cooldown", "dbd_spirit_wanderphasecd", 3, 15,0 )
		panel:ControlHelp("How long until she can phase while wandering? (Default : 8)")
		
		panel:NumSlider( "Phase Cooldown", "dbd_spirit_phasecd", 2, 30,0 )
		panel:ControlHelp("How long is the phase cooldown (Default : 6)")
		
		panel:NumSlider( "Phase Speed Multi", "dbd_spirit_phasespeedmulti", 1,4,0 )
		panel:ControlHelp("Multiplies the movespeed by this amount when phasing. (Default : 2.5)")
		
		panel:NumSlider( "Phase Duration", "dbd_spirit_phasetime", 2,10,0 )
		panel:ControlHelp("How long can the phase last for? (Default : 6)")
		
		panel:NumSlider( "Player Reveal Dist", "dbd_spirit_revealdist", 150,1000,0 )
		panel:ControlHelp("Players get revealed to possessors when within this distance if the hide players option is enabled. (Default : 250)")
	
		panel:Help(" ")
		
		panel:CheckBox( "Hide players until close","dbd_spirit_hideplayers")
		panel:ControlHelp("(POSSESSOR ONLY) Hides players during phase if they are not within the reveal distance.")
		
		panel:CheckBox( "See through walls while phasing","dbd_spirit_phasefindenemiesthroughwalls")
		panel:ControlHelp("Can she see enemies through walls while phasing?")



		panel:CheckBox( "Random Cosmetics","dbd_spirit_randomc")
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
		button1:SetImage( "customicons/dbdspirit/spirit_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdspirit/spirit_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdspirit/spirit_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdspirit/spirit_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdspirit/spirit_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 5")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdspirit/spirit_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_head 6")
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
		button1:SetImage( "customicons/dbdspirit/spirit_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdspirit/spirit_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdspirit/spirit_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdspirit/spirit_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdspirit/spirit_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 5")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdspirit/spirit_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_body 6")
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
		button1:SetImage( "wepicons/spirit/spirit_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/spirit/spirit_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/spirit/spirit_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/spirit/spirit_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/spirit/spirit_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/spirit/spirit_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/spirit/spirit_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/spirit/spirit_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_spirit_weapon models/dbd/wepmodels/spirit_wep8.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDSpirit_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdspirit")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdspirit = true, npc_drg_dbdspiritteam = true}
	if bottbl[bot:GetClass()] then
	
	local dispcd = bot:GetNWInt('DBDSpirit_DispCD',0)
	local phasecd = bot:GetNWInt('DBDSpirit_PhaseCD',0)
	
	local phasing = bot:GetNWBool('DBDSpirit_Phasing',false)
	local charging = bot:GetNWBool('DBDSpirit_Charging',false)
	local hideplayers = bot:GetNWBool('DBDSpirit_HidePlayers',false)
	
	---------- Charge Meter ------------
	local chargeMax = bot:GetNWInt('DBDSpirit_MaxChargeTime',0)
	local chargeDur = bot:GetNWInt('DBDSpirit_ChargeDur',0)
	local chargeFraction = math.Clamp((chargeMax > 0) and (1 - chargeDur / chargeMax) or 0, 0, 1)
	
	----------- Phase Meter --------------
	local phaseMax = bot:GetNWInt('DBDSpirit_PhaseTime',0)
	local phaseDur = bot:GetNWInt('DBDSpirit_PhaseDuration',0)
	local phaseFraction = math.Clamp((phaseMax > 0) and (phaseDur / phaseMax) or 0, 0, 1)

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdspirit/dbdspirit_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2, boxW*1, boxH*0.2 )
	
	if charging == true then
	local thervalue = DBD_SmoothedProgress("spirit_charge", chargeFraction)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.25 - boxH / 2, boxW*thervalue, boxH*0.18 )
	end
	
	if phasing == true then
	local setvalue = DBD_SmoothedProgress("spirit_phase", phaseFraction, true)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.25 - boxH / 2, boxW*setvalue, boxH*0.18 )
	end
	
	------------------- Button Binding ----------------------------------------------
	
	if phasecd != 0 then
	end
	
	
	
	if phasecd == 0 and charging == false and phasing == false and CurTime() > dispcd then
	surface.SetFont( "HudSelectionText" )
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2")))
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	
	surface.SetTextPos( scrw / 2 + boxW *0.075, scrh / 1.18 - boxH / 2 )
	surface.DrawText( "Phase") 
	
	end
	
	end
	end
end )

	------------------- Hide Players ----------------------------------------------
hook.Add( "PrePlayerDraw", "DBDSpirit_HidePlayers", function(player)
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdspirit")) == nil then return end

	if !ply:DrG_Possessing() then return end
	
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdspirit = true, npc_drg_dbdspirit = true}
	if ply:DrG_IsPossessing() then
	if bottbl[bot:GetClass()] and hideplayers == true and phasing == true  and bot:GetPos():Distance(player:GetPos()) > bot:GetNWInt('DBDSpirit_RevealDist',0) then
	
	return true
	
	end
	end
end)

CreateConVar( "dbd_trapper_trapcd", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_trapdamage", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_traplife", 120, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_traptime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_mintrapdist", 	100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_trapper_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_trapper_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_bloodlust_time", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_bloodlust_add", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_bloodlust_max", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_stepsndlvl", 70, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapperr_head", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapperr_body", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_weapon", "models/dbd/wepmodels/trapper_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_trapper_selftrap", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_selftrap_cd", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_trapinventory", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_trap_despawn", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_ai_trapmanage", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_ai_trapmanage_min", 40, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_ai_trapmanage_max", 75, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_ai_trap_chance_time", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_ai_trap_chance_max", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_trap_placehaste_speed", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_trap_placehaste_duration", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trapper_m1stop", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD Trapper",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsTrapper", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Trapper", "The Trapper", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_trapper_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_trapper_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_trapper_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_trapper_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Trap Inventory", "dbd_trapper_trapinventory", 1, 50, 0 )
		panel:ControlHelp("How many traps the Trapper spawns with (Default : 10)")
		
		panel:NumSlider( "Trap Set Cooldown", "dbd_trapper_trapcd", 1, 20,0 )
		panel:ControlHelp("How long until he can place another trap. (Default : 4)")

		panel:NumSlider( "AI Trap Place Cooldown", "dbd_trapper_ai_trap_chance_time", 1, 60,0 )
		panel:ControlHelp("The time before the AI can attempt to place another trap. (Default : 5)")

		panel:NumSlider( "AI Trap Place Chance", "dbd_trapper_ai_trap_chance_max", 1, 10,0 )
		panel:ControlHelp("The chance (1 in X) that the AI will place a trap after it's AI Cooldown. (Default : 3) (For instance, setting this at 1 garentees the AI always sets a trap after it's AI Cooldown)")

		panel:NumSlider( "Trap Place Distance", "dbd_trapper_mintrapdist", 25, 500,0 )
		panel:ControlHelp("The trapper is only allowed to place trapps farther than this distance from other traps. (Default : 100)")

		panel:NumSlider( "Trap Place Haste Speed", "dbd_trapper_trap_placehaste_speed", 0, 300,0 )
		panel:ControlHelp("How much speed is gained for a short duration after placing a trap. (Default : 100)")

		panel:NumSlider( "Trap Place Haste Duration", "dbd_trapper_trap_placehaste_duration", 1, 10,0 )
		panel:ControlHelp("How long(in seconds) does the speed boost last after placing a trap. (Default : 3)")
		
		panel:NumSlider( "Victim Trap time", "dbd_trapper_traptime", 1, 12,0 )
		panel:ControlHelp("How long(in seconds) does the victim stay trapped for. (Default : 5)")	
		
		panel:NumSlider( "Trap Damage", "dbd_trapper_trapdamage", 0, 100,0 )
		panel:ControlHelp("How much damage is dealt to the trap victim. (Default : 25)")	

		panel:CheckBox("Can Get Self-Trapped", "dbd_trapper_selftrap")
		panel:ControlHelp("Enables/Disables Trapper getting caught by his own traps.")
		
		panel:NumSlider( "Self-Trap Cooldown", "dbd_trapper_selftrap_cd", 5, 60, 0 )
		panel:ControlHelp("Cooldown time before Trapper can be caught again. (Default : 5)")

		panel:CheckBox("Despawn Traps on Trigger", "dbd_trapper_trap_despawn")
		panel:ControlHelp("If enabled, triggered traps are removed and instantly readded to the Trapper's inventory.")

		panel:NumSlider( "Trap Lifetime", "dbd_trapper_traplife", 25, 500,0 )
		panel:ControlHelp("How long(in seconds) does the trap stay active before expiring. ONLY WORKS IF DESPAWN TRAPS IS TOGGLED ON (Default : 120)")

		panel:CheckBox("AI Trap Management", "dbd_trapper_ai_trapmanage")
		panel:ControlHelp("AI periodically manages traps (picks up or resets).")

		panel:NumSlider( "AI Trap Check Min Time", "dbd_trapper_ai_trapmanage_min", 5, 120, 0 )
		panel:ControlHelp("Minimum seconds before AI checks a trap (Default : 40)")

		panel:NumSlider( "AI Trap Check Max Time", "dbd_trapper_ai_trapmanage_max", 5, 180, 0 )
		panel:ControlHelp("Maximum seconds before AI checks a trap (Default : 75)")


 
		panel:CheckBox( "Random Cosmetics","dbd_trapper_randomc")
		panel:ControlHelp("Toggles random cosmetics on spawn")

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
		button1:SetImage( "customicons/dbdtrapper/trapper_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_head 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtrapper/trapper_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_head 1")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtrapper/trapper_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_head 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdtrapper/trapper_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_head 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdtrapper/trapper_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_head 4")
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
		button1:SetImage( "customicons/dbdtrapper/trapper_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_body 0")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtrapper/trapper_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_body 1")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtrapper/trapper_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_body 2")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdtrapper/trapper_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_body 3")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdtrapper/trapper_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapperr_body 4")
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
		button1:SetImage( "wepicons/trapper/trapper_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/trapper/trapper_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/trapper/trapper_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/trapper/trapper_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/trapper/trapper_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/trapper/trapper_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/trapper/trapper_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/trapper/trapper_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/trapper/trapper_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/trapper/trapper_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/trapper/trapper_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_trapper_weapon models/dbd/wepmodels/trapper_wep11.mdl")
		end


	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDTrapper_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	
	if next(ents.FindByClass("npc_drg_dbdtrapper")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdtrapper = true, npc_drg_dbdtrapperteam = true}
	
	local placingtrap = bot:GetNWBool('DBDTrapper_PlacingTrap',false)
	local validtargetrap = bot:GetNWBool('DBDTrapper_HasTargetTrap',false)
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)
	if bottbl[bot:GetClass()] then
	
	surface.SetTexture(DBDIcon("overlays/dbdtrapper/dbdtrapper_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )




	-------------------- Cloak Bar ---------------------------------------------
	
	if placingtrap == true then
	local setvalue = DBD_SmoothedProgress("trapper_set", bot:GetNWFloat('DBDTrapper_SetFraction',0))
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15  - boxH / 2, boxW*1, boxH*0.2 )	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.15  - boxH / 2, boxW*setvalue, boxH*0.18 )
	end



	-- Inventory count
	local inv = bot:GetNWInt('DBDTrapper_Inventory', 0)
	surface.SetFont( "HudNumbers" )
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 )
	surface.DrawText( inv, true )
	surface.SetFont( "HudSelectionText" )

	-- Possession prompts for nearest owned trap
	local nearestTrap = nil
	local ppos = bot:GetPos()
	for k,v in pairs(ents.FindByClass("dbd_trappertrap")) do
		if IsValid(v) and v:GetOwner() == bot and ppos:DistToSqr(v:GetPos()) <= (75 * 75) then
			nearestTrap = v
			break
		end
	end

	if CurTime() > dispcd then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )
	end

	if IsValid(nearestTrap) and CurTime() > dispcd then
		surface.SetFont( "HudSelectionText" )
		surface.SetTextColor( col.r, col.g, col.b )
		local promptX = scrw / 2 + boxW * -0.1
		local promptY = scrh / 1.15  - boxH / 2 + 22
		if nearestTrap.Triggered then
			local reloadKey = string.upper( BindD("+reload") or "RELOAD" )
			surface.SetTextPos( promptX, promptY)
			surface.DrawText( "Reset Trap" )
			local inv = bot:GetNWInt('DBDTrapper_Inventory', 0)
			local max = bot.MaxTraps or GetConVarNumber("dbd_trapper_trapinventory")

			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )

			if inv < max then
				local atkKey = string.upper( BindD("+attack2") or "ATTACK2" )
				surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 
				surface.DrawText( "Pick Up Trap" )
			end
		else
			local atkKey = string.upper( BindD("+attack2") or "ATTACK2" )
			surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 
			surface.DrawText( "Pick Up Trap" )
		end
	end

	------------------- Button Binding ----------------------------------------------

	if placingtrap == false and !IsValid(nearestTrap) and  CurTime() > dispcd then
	

	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 
	if bot:GetNWInt('DBDTrapper_TrapCD',0) == 0 then
	surface.DrawText( "Set Trap") 
	end
	
	end

	
	end
	end
end ) 

	hook.Add("HUDPaint", "DBDAuras_DBDTrapperTraps", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdtrapper")) == nil then return end

	if !ply:DrG_Possessing() then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdtrapper" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("dbd_trappertrap")) do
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

CreateConVar( "dbd_trickster_aimmovemulti", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_knifeamount", 	45, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_knifedamage", 	6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_knifegainamount", 	3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_knifehiteventadd", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_knifericochetamount", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_ricochetdamageadd", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_maxeventcharges", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_eventduration", 12, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_eventdrainrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_eventdrainamount", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_fatiguetime", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_trickster_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_trickster_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_trickster_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_skin", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_weapon", "models/dbd/wepmodels/trickster_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_trickster_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD trickster",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingstrickster", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_TheTrickster", "The Trickster", "", "", function( panel )
		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_trickster_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_trickster_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_twins_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_trickster_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Aim Move Multi", "dbd_trickster_aimmovemulti", 0.5, 1 )
		panel:ControlHelp("Multiplies his move speed by this amount when aiming. (Default : 0.8)")

		panel:NumSlider( "Knife amount", "dbd_trickster_knifeamount", 10, 100,0 )
		panel:ControlHelp("Maximum amount of knives he can have. (Default : 45)")

		panel:NumSlider( "Knife Damage", "dbd_trickster_knifedamage", 1, 100,0 )
		panel:ControlHelp("Base damage the knives deal. (Default : 6)")
		
		panel:NumSlider( "Knife Gain Amount", "dbd_trickster_knifegainamount", 1, 50,0 ) 
		panel:ControlHelp("How many knives does he regain when not aiming? (Default : 3)")

		panel:NumSlider( "Knife Hit Event Charge Add", "dbd_trickster_knifehiteventadd", 1, 100 ) 
		panel:ControlHelp("How many charges do the knives give when hitting an enemy? (Default : 8)")

		panel:NumSlider( "Knife Ricochet Amount", "dbd_trickster_knifericochetamount", 0, 25,0 ) 
		panel:ControlHelp("How many times do the knives ricochet when hitting objects? (Default : 3)")

		panel:NumSlider( "Knife Ricochet Damage Add", "dbd_trickster_ricochetdamageadd", 1, 25,0 ) 
		panel:ControlHelp("How much damage is added to knives when they ricochet? (Default : 8)")

		panel:NumSlider( "Max Event Charges", "dbd_trickster_maxeventcharges", 25, 200,0 ) 
		panel:ControlHelp("Maximum amount of event charges allowed (Default : 100)")

		panel:NumSlider( "Event Duration", "dbd_trickster_eventduration", 5, 45,0 ) 
		panel:ControlHelp("How long is Main Event active? (Default : 12)")

		panel:NumSlider( "Passive Event Drain Rate", "dbd_trickster_eventdrainrate", 0.5, 20 ) 
		panel:ControlHelp("How fast does his event charges drain while not actively throwing knives? (Default : 1)")

		panel:NumSlider( "Passive Event Drain Amount", "dbd_trickster_eventdrainamount", 1, 25,0 ) 
		panel:ControlHelp("How fast does his event charges drain while not actively throwing knives? (Default : 2)")

		panel:NumSlider( "Fatigue Time", "dbd_trickster_fatiguetime", 5, 45,0 ) 
		panel:ControlHelp("How long until he can throw knives again after ending Main Event?(Default : 10)")



		panel:CheckBox( "Random Cosmetics","dbd_trickster_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:NumSlider( "Head Cosmetic", "dbd_trickster_head", 1, 4, 0 )
		panel:ControlHelp("What head cosmetic should they have")
		
		panel:NumSlider( "Body Cosmetic", "dbd_trickster_body", 1, 4, 0 )		
		panel:ControlHelp("What body cosmetic should they have")
		
		panel:NumSlider( "Model Skin", "dbd_trickster_skin", 1, 2, 0 )		
		panel:ControlHelp("What skin does he have? (first outfit only)")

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
		button1:SetImage( "customicons/dbdtrickster/trickster_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtrickster/trickster_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtrickster/trickster_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdtrickster/trickster_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_head 4")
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
		button1:SetImage( "customicons/dbdtrickster/trickster_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtrickster/trickster_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtrickster/trickster_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdtrickster/trickster_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_body 4")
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
		button1:SetImage( "wepicons/trickster/trickster_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_weapon models/dbd/wepmodels/trickster_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/trickster/trickster_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_weapon models/dbd/wepmodels/trickster_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/trickster/trickster_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_trickster_weapon models/dbd/wepmodels/trickster_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/trickster/trickster_wep4.png" ) 
		button4.DoClick = function() 
			LocalPlayer():ConCommand("dbd_trickster_weapon models/dbd/wepmodels/trickster_wep4.mdl")
		end

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDTrickster_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdtrickster")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdtrickster = true, npc_drg_dbdtricksterteam = true}
	if bottbl[bot:GetClass()] then
	
	local charges = bot:GetNWInt('DBDTrickster_Charges',0)
	local maxcharges = bot:GetNWInt('DBDTrickster_MaxCharges',0)*1
	local value = DBD_SmoothedProgress("trickster_laceration", charges/maxcharges)
	
	local throwing = bot:GetNWBool('DBDTrick_Throwing',false)
	local fatigued = bot:GetNWBool('DBDTrickster_Fatigued',false)
	local fatiguedur =  bot:GetNWInt('DBDTrickster_FatigueTime')
	local mainevent = bot:GetNWBool('DBDTrickster_MainEvent',false)
	local eventdur = bot:GetNWInt('DBDTrickster_EventDuration')
	local aiming = bot:GetNWBool('DBDTrickster_Aiming',false)
	local knives = bot:GetNWInt('DBDTrickster_Knives',0)
	local dispcd = bot:GetNWInt('DBDTrick_DispCD',0)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdtrickster/trickster_icon1"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( knives,true)	
	surface.SetFont( "HudSelectionText" ) 

	-------------- Power Bar -------------------------------------------------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )

	if bot:GetNWBool('DBDTrickster_Fatigued',false) == true || bot:GetNWBool('DBDTrickster_MainEvent',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )	
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*value, boxH*0.2 )	
	end

	local text = "Aim Knives"
	local bind = "+attack2"
	local textpos = 0.06
	local bindpos = -0.1
	
	-------------- Binds -------------------------------------------------------	
	
	if mainevent == true || fatigued == true then
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.025, scrh / 1.18 - boxH / 2 ) 

		if fatigued == true then
			surface.DrawText(fatiguedur) 
			else
			surface.DrawText(eventdur)
		end
	
	
	else
	

		if charges == maxcharges and aiming == true and CurTime() > dispcd then
	
		textpos = 0.26
		bindpos = 0.1
	
		local r1 = -0.15
		local r2 = -0.33
	
			if throwing == true then
			r1 = 0.05
			r2 = -0.14
			end
	
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText("Main Event") 
	
		end
	
	
		if CurTime() > dispcd and throwing == false then
	
		if aiming == true then
		bind = "+attack"
		text = "Throw"
		end

		surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *bindpos, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *textpos, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText(text) 
	
	
	
		end
	
	end
	

	
	
	end
	end
end )

CreateConVar( "dbd_twins_mintrapdist", 	100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_twins_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_twins_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_twins_vichealth", 500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_vicspeed", 500, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_vicpdamage", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_vicldamage", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_vicpouncecd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_vicpouncechargetime", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_npcstruggleamount", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_playermovestruggleamount", 0.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_playerjumpstruggleamount", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_npcdormanttime", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_weapon", "models/dbd/wepmodels/twins_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_twins_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD twins",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingstwins", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_Twinsies", "The Twins", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_twins_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_twins_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_twins_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_twins_power")
		panel:ControlHelp("Toggles use of their power")
		
		
		panel:NumSlider( "Dormant Time", "dbd_twins_npcdormanttime", 5, 120,0 )
		panel:ControlHelp("(NPC ONLY) How long does Charlotte stay dormant for after releasing Victor? (Default : 20)")
		
		panel:NumSlider( "Victor Health", "dbd_twins_vichealth", 10, 1000,0 )
		panel:ControlHelp("How much health he has. (Default : 500)")
		
		panel:NumSlider( "Victor Speed", "dbd_twins_vicspeed", 150, 800,0 )
		panel:ControlHelp("How fast he runs. (Default : 500)")
		
		panel:NumSlider( "Pounce Damage", "dbd_twins_vicpdamage", 1, 50,0 )
		panel:ControlHelp("Victors pounce damage (Default : 25)")
		
		panel:NumSlider( "Latch Damage Overtime", "dbd_twins_vicldamage", 1, 10,0 )
		panel:ControlHelp("How much damage Victor deals overtime while attached to an enemy (Default : 3)")
		
		panel:NumSlider( "Pounce cooldown", "dbd_twins_vicpouncecd", 1, 6 )
		panel:ControlHelp("How long his pounce cooldown is. (Default : 2)")
		
		panel:NumSlider( "Pounce Charge Time", "dbd_twins_vicpouncechargetime", 1, 3 )
		panel:ControlHelp("How long he charges his pounce for. (Default : 1.5)")
		
		panel:NumSlider( "NPC Move Struggle", "dbd_twins_npcstruggleamount", 0.1, 5 )
		panel:ControlHelp("The amount of charges that rapidly build up while an NPC is moving while latched by Victor. (Default : 1)")
		
		panel:NumSlider( "Player Move Struggle Amount", "dbd_twins_playermovestruggleamount", 0, 1 )
		panel:ControlHelp("How many charges get added when a player moves while latched by Victor. (Default : 0.25)")
		
		panel:NumSlider( "Click Struggle Amount", "dbd_twins_playerjumpstruggleamount", 0.1, 10 )
		panel:ControlHelp("How many charges get added when a player clicks while latched by Victor. (Default : 0.75)")



		panel:CheckBox( "Random Cosmetics","dbd_twins_randomc")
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
		button1:SetImage( "customicons/dbdtwins/twins_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtwins/twins_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtwins/twins_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_head 3")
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
		button1:SetImage( "customicons/dbdtwins/twins_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdtwins/twins_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdtwins/twins_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_body 3")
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
		button1:SetImage( "wepicons/twins/twins_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_weapon models/dbd/wepmodels/twins_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/twins/twins_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_weapon models/dbd/wepmodels/twins_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/twins/twins_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_twins_weapon models/dbd/wepmodels/twins_wep3.mdl")
		end

	end )
end )

hook.Add( "HUDPaint", "DBDTwins_VictorPlayerLatchbar", function()
	local ply = LocalPlayer()

	if ply:GetNWBool('VictorLatchedDBD',false) == false then return end

	local nwvalue = DBD_SmoothedProgress("twins_victor_latch", ply:GetNWInt('VictorLatchCharges',0)*0.01)

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	
	if ply:GetNWBool('VictorLatchedDBD',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/click_animated"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.1 - boxH / 2, boxW*0.3, boxH*0.66 )	

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2, boxW*1, boxH*0.2 )	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.15 - boxH / 2, boxW*nwvalue, boxH*0.18 )	
	end
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

----------------- Charlotte ---------------------------------------
hook.Add( "HUDPaint", "DBDTwins_PossessorPowerStuffs", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdtwins")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdtwins = true, npc_drg_dbdtwinsteam = true}
	if bottbl[bot:GetClass()] then
	local switchcd = bot:GetNWInt('DBDTwinsSwitchCD',0)
	local unleashed = bot:GetNWBool('VictorUnleashed',false)
	local respawning = bot:GetNWBool('VictorRespawning',false)
	local dispcd = bot:GetNWInt('DBDTwins_DisplayCD',0)
	local hasactive = bot:GetNWEntity('DBDTwins_ActiveVic',nil)
	surface.SetTexture(surface.GetTextureID("overlays/dbdtwins/twins_powericon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	-------------- Binds ----------------- 

	if CurTime() > dispcd then
	
	
		if unleashed == false and respawning == false then
		
		local text = "Unleash Victor"
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18 - boxH / 2 )
		surface.DrawText(text) 
		
		end
		
		
		if unleashed == true then
		
		local swptxt = "Swap"
		
		if switchcd != 0 then
		swptxt = switchcd
		end

		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.08, scrh / 1.175 - boxH / 2 )
		surface.DrawText(swptxt) 
		
		end
	
	
	
	
	end


	-------------- Respawn Timer ----------------- 

	if respawning == true and !IsValid(hasactive) then
	surface.SetFont( "HudSelectionText" ) 
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.025, scrh / 1.2 - boxH / 2 )	
	surface.DrawText( "Respawning",true)
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.012, scrh / 1.18 - boxH / 2 )
	
	end

	
	-------------- kill victor button (in case they wanna respawn him were they are at, or if they are sadistic.) --------------
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58, scrh / 1.08 + scrh * 0.04 - boxH / 2, boxW*0.1, boxH*0.4 )
	
	surface.SetFont( "DebugFixedSmall" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.458, scrh / 1.065 + scrh * 0.04 - boxH / 2 )	
	surface.DrawText("Destroy Victor",true)
	
	end
	end
	
	
end )

----------------- Victor ---------------------------------------
hook.Add( "HUDPaint", "DBDTwinsVic_PossessorPowerStuffs", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdvictor")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()

	if bot:GetClass() == "npc_drg_dbdvictor" then
	

	surface.SetTexture(surface.GetTextureID("overlays/dbdtwins/victor_powericon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.25 - boxH / 2, boxW*0.185, boxH*0.75 )
	

	
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdtwins/twins_powericon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *0.08, scrh / 1.21 - boxH / 2, boxW*0.14, boxH*0.49 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdshared_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *0.08, scrh / 1.21 - boxH / 2, boxW*0.14, boxH*0.49 )
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdshared_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.24, scrh / 1.21 - boxH / 2, boxW*0.14, boxH*0.49 )
	
 	-------------- Switch Cooldown -----------------
	if  bot:GetNWInt('DBDTwinsSwitchCD',0) != 0 then
	else
	surface.SetFont( "GModWorldtip" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.135, scrh / 1.19 - boxH / 2 )	
	if input.LookupBinding( "+reload" ) == "r" then
	surface.DrawText("R",true)
	else
	surface.DrawText( input.LookupBinding( "+reload" ),true)

	end
	end

	-------------- Pounce -----------------
	if bot:GetNWBool('DBDVicAiming',false) == false then
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.22, scrh / 1.185 - boxH / 2 )	
	surface.DrawText( input.LookupBinding( "+attack2" ),true)

	end
	
	if bot:GetNWBool('DBDVicAiming',false) == true then

	
	if bot:GetNWInt('DBDVicPounceCD') != "Ready" then
	else
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.22, scrh / 1.18 - boxH / 2 )	
	surface.DrawText( input.LookupBinding( "+attack" ),true)
	end

	end
	

	
	end
	end


end )

----------------------- Non Hud Effects ---------------------------
hook.Add( "CalcView", "VictorAttachView", function( ply, pos, angles, fov )
	local view = {
		origin = pos - ( angles:Forward() * 80 ),
		angles = angles,
		fov = 100,
		drawviewer = true
	}
	if ply:GetNWBool('VictorLatchedDBD',false) == true then
	return view
	end
end )
---------------------------------------------------------------------
hook.Add( "CalcMainActivity", "VictorLatchChangeAnims", function( Player, Velocity )
	if Player:GetNWBool('VictorLatchedDBD',false) == true then
	return ACT_HL2MP_RUN_KNIFE,-1
	end
end)

	hook.Add("HUDPaint", "DBDAuras_DBDTwins_Victor", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdtwins")) == nil then return end

	if !ply:DrG_Possessing() then return end

		local scrw,scrh = ScrW(), ScrH() 
		local boxW,boxH = scrw * .25, scrh * .1 
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdtwins" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("npc_drg_dbdvictor")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0001050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0001550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0000225)))
					
				end
	
				render.SetColorModulation(255,255,255)
	
					if dist >= 99 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		cam.End3D()
	
		end
	end)

	hook.Add("HUDPaint", "DBDAuras_DBDTwins_Charlotte", function()
		local ply = LocalPlayer()
		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdvictor" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		

			for k,v in pairs(ents.FindByClass("npc_drg_dbdtwins")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0001050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0001550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0000225)))
					
				end
	
				render.SetColorModulation(255,255,255)
	
					if dist >= 99 then 
					
					render.SetBlend(dadd)
					render.ModelMaterialOverride(aura_mat)
					v:DrawModel()
				end
			end
		cam.End3D()
	
		end
	end)

CreateConVar( "dbd_unknown_useuvx", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_usetp", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_maxhusks", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_huskdur", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_huskboost", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_tpcd", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_tpboost", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_aimboost", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_aimcd", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_deleteold", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_weakenedcharges", 1000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_drainrate", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_uvxdamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_chatterrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_huskchatterrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_unknown_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_unknown_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_weapon", "models/dbd/wepmodels/unknown_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_unknown_m1stop", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD Unknown",function()
-----------------------------------------
end)

hook.Add("Think", "DBDUnknown_MoriDustTrail", function() 
local ent = nil

for k,v in pairs(ents.FindByClass("npc_drg_dbdunknown")) do
	if v:GetNW2Bool('DBDUnknown_EmitDust',false) == true then
	ent = v
	end
end

if IsValid(ent) and IsValid(ent:GetNW2Entity('DBDUnknown_DustOrigin',nil))  and  IsValid(ent:GetNW2Entity('DBDUnknown_DustVictim',nil)) then

local CPoint0 = {
	["entity"] = ent:GetNW2Entity('DBDUnknown_DustVictim',nil),
	["attachtype"] = PATTACH_ABSORIGIN_FOLLOW,
	} 
local CPoint1 = {
	["entity"] = ent:GetNW2Entity('DBDUnknown_DustOrigin',nil),
	["attachtype"] = PATTACH_ABSORIGIN_FOLLOW,
	}
  
	ent:GetNW2Entity('DBDUnknown_DustVictim',nil):CreateParticleEffect("unknown_dust_mori",{CPoint0,CPoint1})
end

end)


local function DBDUnknownPlaceHeadEffect(ent)
	if string.find(tostring(ent:GetModel()),"survivornbs") then
	local survpos = ent:GetPos() + ent:GetUp()*60
    for i = 0, ent:GetBoneCount() - 1 do
        if ent:GetBoneName( i ) == "joint_Head_01" then
		survpos = ent:GetBonePosition(i)
		
    end
	end
	
	return survpos

	else

    local attachments = ent:GetAttachments()
	local pos = ent:GetPos() + ent:GetUp()*55
    for _, att in pairs( attachments ) do
		if string.find(att.name,"head") then
		local attPos = ent:GetAttachment( att.id )
		pos = attPos.Pos
		end
    end
	return pos

end

end


hook.Add("PostDrawTranslucentRenderables", "DBDUnknown_WeakenedEffectFacePlayer", function() 
	local ply = LocalPlayer()
    local camPos = ply:EyePos()
	
	if IsValid(ply:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
		ply:GetNW2Entity('DBDEnt_WeakenedMdl',nil):SetNoDraw(true)
	end

	for k,v in ents.Iterator() do
		if (v:IsNPC() || v:IsNextBot() || v:IsPlayer()) then
		if v:GetNW2Bool('DBDPlayer_Weakened') == true and v:Health() != 0 and IsValid(v:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
		local mdl = v:GetNW2Entity('DBDEnt_WeakenedMdl',nil)
		local ang = (DBDUnknownPlaceHeadEffect(v) - camPos):Angle()
		local ppos = DBDUnknownPlaceHeadEffect(v)

		mdl:SetAngles(ang)
		mdl:SetPos(ppos)
		
		
	
	end
   
	end
	end
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsDBDUnknown", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_TheUnknown", "The Unknown", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_unknown_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_unknown_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_unknown_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use UVX","dbd_unknown_useuvx")
		panel:ControlHelp("Toggles use of their UVX ranged attack")

		panel:CheckBox( "Use Teleport","dbd_unknown_usetp")
		panel:ControlHelp("Toggles use of their husk teleport")

		panel:CheckBox( "Delete Old Husks","dbd_unknown_deleteold")
		panel:ControlHelp("If Max Husks are reached, delete the oldest husk")

		panel:NumSlider( "Aim Cooldown", "dbd_unknown_aimcd", 3, 10,0 )
		panel:ControlHelp("Cooldown after firing UVX (Default : 5)")

		panel:NumSlider( "Aim Boost", "dbd_unknown_aimboost", 0, 8,0 )
		panel:ControlHelp("Accelerates the Aim Cooldown by this amount for every weakened enemy (max of 4 instances) (Default : 2)")

		panel:NumSlider( "UVX Damage", "dbd_unknown_uvxdamage", 0, 200,0 )
		panel:ControlHelp("How much UVX damage is applied to weakened enemies (Default : 50)")

		panel:NumSlider( "Max Husks", "dbd_unknown_maxhusks", 0, 20,0 )
		panel:ControlHelp("Maximum amount of husks allowed before disabling husk spawning (Default : 8)")

		panel:NumSlider( "Husk Cooldown", "dbd_unknown_huskdur", 10, 60,0 )
		panel:ControlHelp("Delay before a husk is spawned (Default : 30)")

		panel:NumSlider( "Husk CD Boost", "dbd_unknown_huskboost", 0, 10,0 )
		panel:ControlHelp("Accelerates the Husk Cooldown by this amount for every weakened enemy (max of 4 instances) (Default : 3)")

		panel:NumSlider( "Teleport Cooldown", "dbd_unknown_tpcd", 5, 60,0 )
		panel:ControlHelp("Delay before a husk is spawned (Default : 15)")

		panel:NumSlider( "Teleport CD Boost", "dbd_unknown_tpboost", 0, 10,0 )
		panel:ControlHelp("Accelerates the Teleport Cooldown by this amount for every weakened enemy (max of 4 instances) (Default : 4)")
		
		panel:NumSlider( "Weakened Charges", "dbd_unknown_weakenedcharges", 0, 2000,0 )
		panel:ControlHelp("How many weakened charges are applied, higher number = longer to drain (Default : 1000)")

		panel:NumSlider( "Weakened Drain Rate", "dbd_unknown_drainrate", 0, 6,1 )
		panel:ControlHelp("How fast weakened charges drain when staring down The Unknown (Default : 4)")

		panel:NumSlider( "Chatter Rate", "dbd_unknown_chatterrate", 0, 2.5,1 )
		panel:ControlHelp("How often The Unknown Chatters (Default : 1)")

		panel:NumSlider( "Husk Chatter Rate", "dbd_unknown_huskchatterrate", 0, 2.5,1 )
		panel:ControlHelp("How often The Husks Chatter (Default : 1)")



	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDunknown_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdunknown")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdunknown = true, npc_drg_dbdunknownteam = true}
	
	local aiming = bot:GetNW2Bool('DBDUnknown_Aiming',false)
	local aimready = bot:GetNW2Bool('DBDUnknown_AimReady',false)
	local aimcdready = bot:GetNW2Bool('DBDUnknown_AimCDReady',false)
	local aimcharges = bot:GetNW2Int('DBDUnknown_AimCharges',0)
	local maxaimcharges = bot:GetNW2Int('DBDUnknown_AimMaxCharges',5000)
	local maxaimvalue =  aimcharges/maxaimcharges
	local finalaimvalue = (boxH*0.85)*maxaimvalue

	local huskcharges = bot:GetNW2Int('DBDUnknown_HuskCharges',0)
	local maxhuskcharges = bot:GetNW2Int('DBDUnknown_HuskMaxCharges',15000)
	local maxhuskvalue =  huskcharges/maxhuskcharges
	local finalhuskvalue = (boxH*0.92)*maxhuskvalue

	local tpcharges = bot:GetNW2Int('DBDUnknown_TPCharges',0)
	local maxtpcharges = bot:GetNW2Int('DBDUnknown_TPMaxCharges',15000)
	local maxtpvalue =  tpcharges/maxtpcharges
	local finaltpvalue = (boxH*0.92)*maxtpvalue

	local huskt = ply:GetNW2Entity('DBDPly_HuskTarget',nil)

	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)


	if bottbl[bot:GetClass()] then


	--------- Aim Charges ---------

	render.SetScissorRect( scrw,scrh,0,scrh / 1.12  - (finalaimvalue*1.4) + boxH / 2, true ) -- Enable the rect

    surface.SetDrawColor(255,0,0,255) 
    surface.DrawRect(scrw * 0.475 + boxW *-1.8, scrh / 1.1354 - boxH / 2, boxW*0.212, boxH*0.81)
	surface.SetDrawColor(255,255,255,255)

	render.SetScissorRect( 0, 0, 0, 0, false ) -- Disable after you are done

	surface.SetDrawColor(0,0,0,255)
    surface.DrawRect(scrw * 0.475 + boxW *-1.79, scrh / 1.133 + scrh * 0.04 - boxH / 2, boxW*0.19, boxH*0.77)
	surface.SetDrawColor(255,255,255,255)

	if aiming then
	surface.SetTexture(DBDIcon("overlays/dbdunknown/shoot_icon")) 
	else
	surface.SetTexture(DBDIcon("overlays/dbdunknown/aim_icon")) 
	end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.135 + scrh * 0.04 - boxH / 2, boxW*0.21, boxH*0.8 )

	------ Husk Icon --------

	render.SetScissorRect( scrw,scrh,0,scrh / 1.085  - (finalhuskvalue*1) + boxH / 2, true ) -- Enable Husk clip
    surface.SetDrawColor(255,0,0,255) 
    surface.DrawRect(scrw * 0.475 + boxW *-1.002, scrh / 1.073 + scrh * 0.04 - boxH / 2, boxW*0.214, boxH*0.79)
	surface.SetDrawColor(255,255,255,255)

	render.SetScissorRect( 0, 0, 0, 0, false ) -- Disable husk clip

	surface.SetDrawColor(0,0,0,255)
    surface.DrawRect(scrw / 2 + boxW *-0.995, scrh / 1.073  - boxH / 2, boxW*0.2, boxH*0.77)
	surface.SetDrawColor(255,255,255,255)

	surface.SetDrawColor(255,255,255,255)
	surface.SetTexture(DBDIcon("overlays/dbdunknown/husk_icon")) 
   	surface.DrawTexturedRect( scrw / 2 + boxW *-1, scrh / 1.075  - boxH / 2, boxW*0.21, boxH*0.8 )
	
	------ TP Icon --------

	render.SetScissorRect( scrw,scrh,0,scrh / 1.085  - (finaltpvalue*1) + boxH / 2, true ) -- Enable Husk clip
    surface.SetDrawColor(255,0,0,255)
    surface.DrawRect(scrw / 2 + boxW *-0.759, scrh / 1.075  - boxH / 2, boxW*0.222, boxH*0.8)
	surface.SetDrawColor(255,255,255,255)

	render.SetScissorRect( 0, 0, 0, 0, false ) -- Disable husk clip

	surface.SetDrawColor(0,0,0,255)
    surface.DrawRect(scrw / 2 + boxW *-0.75, scrh / 1.073  - boxH / 2, boxW*0.2, boxH*0.77)
	surface.SetDrawColor(255,255,255,255)

	surface.SetDrawColor(255,255,255,255)
	surface.SetTexture(DBDIcon("overlays/dbdunknown/teleport_icon")) 
   	surface.DrawTexturedRect( scrw / 2 + boxW *-0.76, scrh / 1.075  - boxH / 2, boxW*0.22, boxH*0.8 )

	if CurTime() > dispcd then

	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( 255,255,255 )

	------- Binds -------

	local offset = 0

	----------- Husk Teleport Button ------------
	if IsValid(huskt) and !aiming and tpcharges == maxtpcharges then
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.26, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )

	surface.SetTextPos( scrw / 2 + boxW *-0.1, scrh / 1.176 - boxH / 2 ) 
	surface.DrawText( "Teleport") 


	local pos = huskt:GetPos() + huskt:GetUp()*90 + huskt:GetRight()*8
	pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/selection_arrow"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 4,pos.y -4,14,14)

		
	end

	--- Aim ---

	if aimready then

		local offset = 0

		if IsValid(huskt) and !aiming and tpcharges == maxtpcharges then offset = -60 end
	
		if aiming then
			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
			surface.SetTextPos( scrw / 2 + boxW *0.065, scrh / 1.176 - boxH / 2 ) 
			surface.DrawText( "Shoot UVX") 
		else
			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
			surface.SetTextPos( scrw / 2 + boxW *0.065 - offset, scrh / 1.176 - boxH / 2 ) 
			surface.DrawText( "Aim UVX") 
		end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1 - offset, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	end

	end
	
	end
	end
end ) 

	hook.Add("HUDPaint", "DBDAuras_DBDUnknown_Husks", function()
		local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_unknownhusk")) == nil then return end

		local scrw,scrh = ScrW(), ScrH()
		local boxW,boxH = scrw * .25, scrh * .1
		if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdunknown" then
	
		cam.Start3D()
		local bot = ply:DrG_Possessing()
		local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
		local huskt = ply:GetNW2Entity('DBDPly_HuskTarget',nil)
		local aiming = bot:GetNW2Bool('DBDUnknown_Aiming',false)
		local tpcharges = bot:GetNW2Int('DBDUnknown_TPCharges',0)
		local maxtpcharges = bot:GetNW2Int('DBDUnknown_TPMaxCharges',15000)

			for k,v in pairs(ents.FindByClass("dbd_unknownhusk")) do
				local ppos = ply:GetPos() + ply:GetForward()*-25
				local dist = ppos:Distance(v:GetPos())
				local dadd = 0
				if dist >= 400 then
				
				dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
				
				elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
				
				else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
					
				end
				if v == huskt and !aiming and tpcharges == maxtpcharges then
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
		cam.End3D()
	
		end
	end)

local DBDUVXMat = Material( "effects/dbd/unknown/dbdunknown_overlay" )

hook.Add("RenderScreenspaceEffects", "DBDUnknown_PlayerVictimAfflictedUVX", function()
	local ply = LocalPlayer()

	if ply:GetNW2Bool('DBDPlayer_Weakened',false) == false then return end
	
	if ply:GetNW2Bool('DBDPlayer_Weakened',false) == true then
	local charges = ply:GetNW2Int('DBDPlayer_UVXCharges',0)
	local maxcharges = ply:GetNW2Int('DBDPlayer_MaxUVXCharges',1000)
	local value = charges/maxcharges
	-- Reset everything to known good
	render.SetStencilWriteMask( 0xFF )
	render.SetStencilTestMask( 0xFF )
	render.SetStencilReferenceValue( 0 )
	-- render.SetStencilCompareFunction( STENCIL_ALWAYS )
	render.SetStencilPassOperation( STENCIL_KEEP )
	-- render.SetStencilFailOperation( STENCIL_KEEP )
	render.SetStencilZFailOperation( STENCIL_KEEP )
	render.ClearStencil()

	-- Enable stencils
	render.SetStencilEnable( true )
	-- Set everything up everything draws to the stencil buffer instead of the screen
	render.SetStencilReferenceValue( 1 )
	render.SetStencilCompareFunction( STENCIL_NEVER )
	render.SetStencilFailOperation( STENCIL_REPLACE )

	-- Draw a weird shape to the stencil buffer
	draw.NoTexture()
	surface.SetDrawColor( color_white )
	draw.RoundedBox( 6, 0, 0, ScrW(), ScrH()*value, Color( 255, 255, 255 ) )

	-- Only draw things that are in the stencil buffer
	render.SetStencilCompareFunction( STENCIL_NOTEQUAL )
	
	render.SetStencilFailOperation( STENCIL_KEEP )

	-- Draw our clipped text
	surface.SetMaterial( DBDUVXMat )
	
	DrawMaterialOverlay( "effects/dbd/unknown/dbdunknown_overlay", -0.06 )

	-- Let everything render normally again
	render.SetStencilEnable( false )
	end
end)

    hook.Add("HUDPaint", "DBDPlayer_UnknownHuskDetection", function()
			local ply = LocalPlayer()
            local tr = ply:GetEyeTrace()
			local pathkeys = "overlays/dbdshared/keys/"
			local scrw,scrh = ScrW(), ScrH()
			local boxW,boxH = scrw * .25, scrh * .1
			local target = ply:GetNW2Entity('DBDPlayer_DispelTarget',nil)

	
			if !ply:DrG_IsPossessing() and !IsValid(target) and tr.Hit and tr.Entity and tr.Entity:GetClass() == "dbd_unknownhusk" and tr.Entity:GetPos():Distance(ply:GetPos()) <= 80 then
			surface.SetTexture(DBDIcon(pathkeys..BindD("+use"))) 
	
			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.1 - boxH / 2, boxW*0.15, boxH*0.5 )

			surface.SetFont( "HudSelectionText" ) 
			surface.SetTextColor( 255,255,255 )
			surface.SetTextPos( scrw / 2 + boxW *0.04, scrh / 1.085 - boxH / 2 ) 
	
			surface.DrawText( "Dispel") 

			end

			if IsValid(target) then
				local maxvalue =  target:GetNW2Int('DBDHusk_MaxCharges',0)+25
				local setvalue = target:GetNW2Int('DBDHusk_CurCharges',0)
				local finalvalue = DBD_SmoothedProgress("unknown_husk", setvalue/maxvalue)

				local usecd = target:GetNW2Bool('DBDHusk_CDReady',false)
				surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
				surface.SetDrawColor( Color(255,0,0,128) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2, boxW*1, boxH*0.2 )	
	
				surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.SetDrawColor( Color(255, 255, 255, 255) )
				surface.SetDrawColor( Color(255,0,0,255) ) 
				surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.15 - boxH / 2, boxW*finalvalue, boxH*0.18 )	

				if usecd then
					surface.SetTexture(DBDIcon(pathkeys..BindD("+use"))) 
			
					surface.SetDrawColor( Color(255,0,0,128) ) 
					surface.DrawTexturedRect( scrw / 2 + boxW *-0.15, scrh / 1.1 - boxH / 2, boxW*0.15, boxH*0.5 )

					surface.SetFont( "HudSelectionText" ) 
					surface.SetTextColor( 255,255,255 )
					surface.SetTextPos( scrw / 2 + boxW *0.04, scrh / 1.085 - boxH / 2 ) 
			
					surface.DrawText( "Cancel") 
				end
			end
    end)

CreateConVar( "dbd_wraith_cloakspeedmulti", 	2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_uncloakspeedmulti", 	2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_cloakdistance", 	1250, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_uncloakdistance", 	125, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_uncloakboosttime", 	3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_totalinvisibility", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_silentbell", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO })  

CreateConVar( "dbd_wraith_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_wraith_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_wraith_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_weapon", "models/dbd/wepmodels/wraith_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_wraith_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Wraith",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsWraith", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Traversal Killers", "DBDKillerSettings_TheWraith", "The Wraith", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_wraith_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_wraith_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_wraith_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_wraith_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Cloak Move Speed Multiplier", "dbd_wraith_cloakspeedmulti", 1, 4 )
		panel:ControlHelp("Multiplies the movement speed while cloaked (Default : 2)")
		
		panel:NumSlider( "Uncloak Speed Boost Multiplier", "dbd_wraith_uncloakspeedmulti", 1, 4 )
		panel:ControlHelp("Multiplies the movement speed while boosted (Default : 2)")	

		panel:NumSlider( "Uncloak Distance", "dbd_wraith_uncloakdistance", 80, 300,0 )
		panel:ControlHelp("Uncloaks when within this distance of his enemy (Default : 125)")	

		panel:NumSlider( "Cloak Distance", "dbd_wraith_cloakdistance", 500, 2000,0 )
		panel:ControlHelp("Cloaks when this far from his enemy (Default : 1000)")	

		panel:NumSlider( "Uncloak Boost Time", "dbd_wraith_uncloakboosttime", 0, 6,0 )
		panel:ControlHelp("How long is his speed boosted after uncloaking (Default : 3)")		
		
		panel:CheckBox( "Full Invisibility when still","dbd_wraith_totalinvisibility")
		panel:ControlHelp("Should he be fully invisible while standing still?")
		
		panel:CheckBox( "Silent Bell","dbd_wraith_silentbell")
		panel:ControlHelp("Should the bell be silent when cloaking/uncloaking?")
		


		panel:CheckBox( "Random Cosmetics","dbd_wraith_randomc")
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
		button1:SetImage( "customicons/dbdwraith/wraith_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdwraith/wraith_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdwraith/wraith_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdwraith/wraith_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_head 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdwraith/wraith_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_head 5")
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
		button1:SetImage( "customicons/dbdwraith/wraith_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdwraith/wraith_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdwraith/wraith_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdwraith/wraith_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_body 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdwraith/wraith_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_body 5")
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
		button1:SetImage( "wepicons/wraith/wraith_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/wraith/wraith_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/wraith/wraith_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/wraith/wraith_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/wraith/wraith_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/wraith/wraith_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/wraith/wraith_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/wraith/wraith_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/wraith/wraith_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/wraith/wraith_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/wraith/wraith_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_wraith_weapon models/dbd/wepmodels/wraith_wep11.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDWraith_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdwraith")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdwraith = true, npc_drg_dbdwraithteam = true}
	if bottbl[bot:GetClass()] then
	
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)

	----------------- set values -------------
	local cloakFraction = bot:GetNWFloat('DBDWraith_CloakFraction',0)
	local uncloakFraction = bot:GetNWFloat('DBDWraith_UncloakFraction',0)
	
	surface.SetFont( "HudSelectionText" ) 

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdwraith/dbdwraith_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	
	------------------- Button Binding ----------------------------------------------	
	
	if CurTime() > dispcd then
	
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 

	if bot:GetNWInt('DBDWraith_CloakCD',0) == 0 then
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2  - boxH / 2, boxW*0.15, boxH*0.5 )
	
		if bot:GetNWBool('DBDWraith_Cloaked',false) == true then
		surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 
		surface.DrawText( "Uncloak",true)
		else
		surface.SetTextPos( scrw / 2 + boxW *0.1, scrh / 1.18  - boxH / 2 ) 
		surface.DrawText( "Cloak",true)
		end
	end

	end

	-------------------- Cloak Bar ---------------------------------------------



	if bot:GetNWBool('DBDWraith_Cloaking',false) == true or bot:GetNWBool('DBDWraith_UnCloaking',false) == true then

		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25  - boxH / 2, boxW*1, boxH*0.2 )	

	end

	if bot:GetNWBool('DBDWraith_Cloaking',false) == true then
	local cloakvalue = DBD_SmoothedProgress("wraith_cloak", cloakFraction)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.25  - boxH / 2, boxW*cloakvalue, boxH*0.18 )	
	
	surface.SetTexture(DBDIcon("overlays/dbdwraith/dbdwraith_cloakicon")) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.35  - boxH / 2, boxW*0.15, boxH*0.6 )
	end
	
	if bot:GetNWBool('DBDWraith_UnCloaking',false) == true then
	local uncloakvalue = DBD_SmoothedProgress("wraith_uncloak", uncloakFraction)
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.25  - boxH / 2, boxW*uncloakvalue, boxH*0.18 )

	surface.SetTexture(DBDIcon("overlays/dbdwraith/dbdwraith_cloakicon")) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.35  - boxH / 2, boxW*0.15, boxH*0.6 )	
	end

	
	end
	end
end )

CreateConVar( "dbd_xenomorph_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_damage", 	50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_speed", 322, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_runner", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_maxcharges", 10000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_minpatrolstation", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_maxpatrolstation", 16, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_travelspeed", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_cdrainrate", 500, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_travelchargemulti", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_taildamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_runnerspeedmulti", 1.25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_turretdrainrate", 0.25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_turretgainrate", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_turretdamage", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_stationmaxcharges", 5000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_stationchargeamnt", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_stationchargetime", 0.1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_turretslowmulti", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO})

CreateConVar( "dbd_xenomorph_turretmaxcharges", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xeno_stationpopulatoramnt", 7, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_populateonspawn", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_skin", "models/dbd/xenomorph_skin1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_weapon", "models/dbd/wepmodels/xenomorph_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_xenomorph_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD xenomorph",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsxenomorph", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheAlien", "The Xenomorph", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_xenomorph_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_xenomorph_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		
		panel:CheckBox("Teamed", "dbd_xenomorph_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:CheckBox( "Populate Stations on spawn","dbd_xenomorph_populateonspawn")
		panel:ControlHelp("Toggles whether The Xenomorph should populate the map with stations when spawned")

		panel:NumSlider( "Populator Spawn Amount", "dbd_xeno_stationpopulatoramnt", 1, 15,0 )
		panel:ControlHelp("How many stations get spawned while using the populator (Default : 7)")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Tunnels","dbd_xenomorph_power")
		panel:ControlHelp("Toggles use of the Tunnel Traveling")

		panel:CheckBox( "Use Runner Mode","dbd_xenomorph_runner")
		panel:ControlHelp("Toggles use of Runner Mode")

		panel:NumSlider( "Tail Attack Damage", "dbd_xenomorph_taildamage", 25, 150,0 )
		panel:ControlHelp("The amount of damage the tail attack deals while in runner mode (Default : 50)")

		panel:NumSlider( "Runner Move Speed Multiplier", "dbd_xenomorph_runnerspeedmulti", 0.5, 3 )
		panel:ControlHelp("The Xenomorphs movement speed is multiplied by this amount while in runner mode (Default : 1.25)")		

		panel:NumSlider( "Runner Mode Charges", "dbd_xenomorph_maxcharges", 2500, 20000,0 )
		panel:ControlHelp("Max charges required to enter runner mode (Default : 10000)")

		panel:NumSlider( "(Bot) Min station patrol time", "dbd_xenomorph_minpatrolstation", 4, 16,0 )
		panel:ControlHelp("Picks a random time between the min amount and max amount to search for a station to enter (Default : 8)")

		panel:NumSlider( "(Bot) Max station patrol time", "dbd_xenomorph_maxpatrolstation", 4, 32,0 )
		panel:ControlHelp("Picks a random time between the min amount and max amount to search for a station to enter (Default : 16)")
	
		panel:NumSlider( "(Possession) Tunnel Travel Speed", "dbd_xenomorph_travelspeed", 5, 100,0 )
		panel:ControlHelp("the possessors movement speed while inside a tunnel (Default : 15)")
	
		panel:NumSlider( "Burn Charge Drain Rate", "dbd_xenomorph_cdrainrate", 0, 1000,0 )
		panel:ControlHelp("how many charges The Xenomorph loses while taking burn damage (pretty much higher numbers kick it out of its power faster) (Default : 500)")
		
		panel:NumSlider( "Tunnel Charge Multiplier", "dbd_xenomorph_travelchargemulti", 0, 10,0 )
		panel:ControlHelp("The charge gain rate is multiplied by this amount while inside a tunnel (Default : 5)")
		
		panel:Help(" ")
		panel:Help("			---------- Turret settings ----------			")

		panel:NumSlider( "Turret Damage", "dbd_xenomorph_turretdamage", 1, 15,0 )
		panel:ControlHelp("How much damage the Flame Turret deals per hit (Default : 2)")

		panel:NumSlider( "Max Charges", "dbd_xenomorph_turretmaxcharges", 50, 500,0 )
		panel:ControlHelp("How many charges the flame turret has (Default : 100)")

		panel:NumSlider( "Turret Charge Drain Rate", "dbd_xenomorph_turretdrainrate", 0, 1 )
		panel:ControlHelp("How much charges the turret drains per tick while firing, when its charges are fully depleted it will go into cooldown mode (Default : 0.25)")

		panel:NumSlider( "Turret Charge Gain Rate", "dbd_xenomorph_turretgainrate", 0, 1 )
		panel:ControlHelp("How much charges the turret regains per tick while not firing (Default : 0.1)")

		panel:NumSlider( "Flame Nextbot Speed multi", "dbd_xenomorph_turretslowmulti", 0.1, 1 )
		panel:ControlHelp("Nextbots speeds get reduced to this amount when taking damage from the flame turret (Default : 0.5)")

		

		panel:Help(" ")
		panel:Help("			---------- Station settings ----------			")

		panel:NumSlider( "Max Charges", "dbd_xenomorph_stationmaxcharges", 1000, 30000,0 )
		panel:ControlHelp("How many charges needed for the turret station to recharge (Default : 5000)")

		panel:NumSlider( "Charge amount", "dbd_xenomorph_stationchargeamnt", 1, 100,0 )
		panel:ControlHelp("The amount of charges gained per charge rate (Default : 15)")

		panel:NumSlider( "Charge Rate ", "dbd_xenomorph_stationchargetime", 0, 15 )
		panel:ControlHelp("the charge regain cooldown (Default : 0.1)")


 
		panel:CheckBox( "Random Cosmetics","dbd_xenomorph_randomc")
		panel:ControlHelp("Toggles random cosmetics on spawn")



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
		button1:SetSize(200,200)
		button1:SetImage( "customicons/dbdxenomorph/xeno_skin1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_xenomorph_skin models/dbd/xenomorph_skin1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(200,200)
		button2:SetImage( "customicons/dbdxenomorph/xeno_skin2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_xenomorph_skin models/dbd/xenomorph_skin2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(200,200)
		button3:SetImage( "customicons/dbdxenomorph/xeno_skin3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_xenomorph_skin models/dbd/xenomorph_skin3.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDxenomorph_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdxenomorph")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdxenomorph = true, npc_drg_dbdxenomorphteam = true}
	local selstation = bot:GetNWEntity('DBDXen_SelStation',nil)
	local runner = bot:GetNWBool('DBDXeno_Runner',false)
	local traveling = bot:GetNWBool('DBDXeno_Traveling',false)
	local tailattacking = bot:GetNWBool('DBDXeno_TailAttacking',false)
	local dispcd = bot:GetNWInt('DBDXeno_DispCD',0)
	

	if bottbl[bot:GetClass()] then
	
	if !runner then
		surface.SetTexture(DBDIcon("overlays/dbdxenomorph/dbdxeno_default")) 
	else
		surface.SetTexture(DBDIcon("overlays/dbdxenomorph/dbdxeno_runner")) 
	end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )

	---------------- Runner Bar ------------------------

		local maxvalue =  bot:GetNWInt('DBDXeno_Charges',0)
		local rvalue = bot:GetNWInt('DBDXeno_MaxCharges',0)
		rvalue = maxvalue/rvalue
		rvalue = rvalue*0.33
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58, scrh / 1.07 + scrh * 0.04 - boxH / 2.6, boxW*0.33, boxH*0.15 )
		
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58 + boxW * 0.009, scrh / 1.07 + scrh * 0.04 - boxH / 2.6, boxW*rvalue, boxH*0.15 )

	------------------- Button Binding ----------------------------------------------
	if CurTime() > dispcd then

	if IsValid(selstation) then
	local offset = 0

	if runner and !traveling then offset = 0.25 end

	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.1 - offset), scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *(0.1  - offset), scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Enter Tunnel")
	
	end

	if runner and !traveling then

	local tailboffset = 0

	if IsValid(selstation) then tailboffset = 0.2 end

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *(-0.1 + tailboffset), scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *(0.1  + tailboffset), scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Tail Attack")

	end
end
	
	end
	end
end )

hook.Add( "HUDPaint", "DBDXeno_TurretPlaceButtonInput", function()
	local ply = LocalPlayer()
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:Alive() and IsValid(ply) and IsValid(ply:GetActiveWeapon()) then
	local weapon = ply:GetActiveWeapon():GetClass()
	local placing = ply:GetNWBool('DBDTurret_Placing',false)
	local turretmodel = ply:GetNWBool('DBDTurret_Model',"models/dbd/xeno_turret_invalid.mdl") 
	if weapon == "weapon_dbdturretplace" then

		if turretmodel == "models/dbd/xeno_turret_valid.mdl" and !placing then

			surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *(-0.1), scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
			surface.SetFont( "HudSelectionText" ) 
			surface.SetTextColor( col.r, col.g, col.b )
			surface.SetTextPos( scrw / 2 + boxW *(0.1), scrh / 1.18 - boxH / 2 ) 
			surface.DrawText( "Place Turret")

		end

		if placing then

		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *(-0.1), scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *(0.1), scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Cancel Placement")

		end

	end

end
end)

local ourMat = Material( "models/props_c17/metalladder002" )

hook.Add("HUDPaint", "DBDAuras_PossessorTurretStation", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdxenomorph")) == nil then return end

	if next(ents.FindByClass("dbd_turretstation")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1

	if ply:DrG_IsPossessing() then
		local bot = ply:DrG_Possessing()
		local bottbl = {npc_drg_dbdxenomorph = true}
		local selstation = bot:GetNWEntity('DBDXen_SelStation',nil)
	
	if bottbl[bot:GetClass()] then

	cam.Start3D()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(0.5,(dist*0.0002050)))
			
			elseif dist >= 400 then dadd = math.max(0.0,math.min(1,(dist*0.00001550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end



			if v != selstation then

			render.SetColorModulation(255,255,255)
			render.SetBlend(dadd)
			render.ModelMaterialOverride(aura_mat)
			v:DrawModel()

			else

			render.SetColorModulation(255,255,0)
			render.SetBlend(dadd)
			render.ModelMaterialOverride(aura_mat)
			v:DrawModel()

			end
		end
	cam.End3D()
end
end
end)

hook.Add("HUDPaint", "DBDAuras_PlayerTurretStation", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("dbd_turretstation")) == nil then return end


	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if !ply:DrG_IsPossessing() then

	cam.Start3D()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("dbd_turretstation")) do
			if v:GetNWBool('DBDXeno_StationActive',false) == true then

			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0

			if dist >= 150 then

			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(0.5,(dist*0.0002050)))
			
			elseif dist >= 400 then dadd = math.max(0.0,math.min(1,(dist*0.00001050)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0000825)))
				
			end

			render.SetColorModulation(255,255,255)
			render.SetBlend(dadd)
			render.ModelMaterialOverride(aura_mat)
			v:DrawModel()
		end

	end

	end
	cam.End3D()

	end
end)


local XT = Material( "xenomorphtravel/xeno_tunnels" )
hook.Add("RenderScene", "DBDAuras_PossessorXenoTravelRenderBlack", function()
	local ply = LocalPlayer() 

	if next(ents.FindByClass("npc_drg_dbdxenomorph")) == nil then return end

	if !ply:DrG_Possessing() then return end

	if ply:Alive() and ply:DrG_IsPossessing() then
		local bot = ply:DrG_Possessing()
		local bottbl = {npc_drg_dbdxenomorph = true}
		local selstation = bot:GetNWEntity('DBDXen_SelStation',nil)
		local traveling = bot:GetNWBool('DBDXeno_Traveling',false)
	if bottbl[bot:GetClass()] and traveling then
		render.WorldMaterialOverride( XT )
		
	end
end
end)

hook.Add("PreDrawSkyBox","DBDRender_XenoTravelViewSkybox", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdxenomorph")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if ply:DrG_IsPossessing() then
		local bot = ply:DrG_Possessing()
		local bottbl = {npc_drg_dbdxenomorph = true}
		local selstation = bot:GetNWEntity('DBDXen_SelStation',nil)
		local traveling = bot:GetNWBool('DBDXeno_Traveling',false)
	if bottbl[bot:GetClass()] and traveling then
		return true
	end
end
end)

hook.Add("PreDrawOpaqueRenderables","DBDRender_XenoTravelViewTransRend", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdxenomorph")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if ply:DrG_IsPossessing() then
		local bot = ply:DrG_Possessing()
		local bottbl = {npc_drg_dbdxenomorph = true}
		local selstation = bot:GetNWEntity('DBDXen_SelStation',nil)
		local traveling = bot:GetNWBool('DBDXeno_Traveling',false)
	if bottbl[bot:GetClass()] and traveling then
		return true
	end
end
end)



hook.Add("PreDrawTranslucentRenderables", "DBDTurret_DrawPlaceVisual", function()
	local ply = LocalPlayer()

	if !ply:Alive() || !IsValid(ply) || !IsValid(ply:GetActiveWeapon()) || !ply:GetActiveWeapon():GetClass() == "weapon_dbdturretplace" then return end

	if ply:Alive() and IsValid(ply) and IsValid(ply:GetActiveWeapon()) then
		if ply:GetActiveWeapon():GetClass() == "weapon_dbdturretplace" then
		local plyang = ply:GetNWVector('DBDTurret_VisAng',Angle(0,0,0))
		local vecpos = ply:GetNWVector('DBDTurret_VisPos',Vector(0,0,0))
		local plymdl = ply:GetNWInt('DBDTurret_Model',"models/error.mdl")
		render.Model({model = plymdl,pos = vecpos,angle = Angle(0,plyang.y,plyang.z)})
		end
	end
end)

hook.Add( "PreDrawEffects", "DBDXeno_StationBar", function()

	if next(ents.FindByClass("dbd_turretstation")) == nil then return end

	local ply = LocalPlayer()
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local eent = ply:GetEyeTrace().Entity
		if IsValid(eent) and eent:GetClass() == "dbd_turretstation" and CurTime() > eent:GetNWInt('DBDStation_DispCD',0)  then
			local activated = eent:GetNWBool('DBDXeno_StationActive',false)
			local printerbarmat = Material( "models/wireframe" )
			if !activated then

			local epos = eent:GetPos() + eent:GetUp()*20
			epos = epos:ToScreen()

			surface.SetTexture(DBDIcon(pathkeys..BindD("+use")))
			surface.SetDrawColor(0,0,0,200)
			surface.DrawTexturedRect(epos.x ,epos.y,40,40)

			local epos2 = eent:GetPos() + eent:GetUp()*35 + eent:GetForward()*10
			local ang = LocalPlayer():EyeAngles()

			cam.Start3D2D( epos2, Angle( 0, 90 + ang.y, 90 ), 0.15 )

				----- charge bar foundation ----
				surface.SetDrawColor( 255, 255, 255, 255 ) 
				surface.SetMaterial( printerbarmat )
				surface.DrawOutlinedRect( -125, -125, 200, 20 ) 

				---- charge bar overlay ----

				local charges = eent:GetNWInt('DBDCrate_Charges',0)
				local mcharges = eent:GetNWInt('DBDCrate_MaxCharges',1)*10
				mcharges = mcharges/2000
				charges = charges/mcharges

				surface.SetDrawColor(55,55,55,255)
				surface.DrawRect(75, -125, charges*-1, 20)
		
			cam.End3D2D()
		end

	end
end )