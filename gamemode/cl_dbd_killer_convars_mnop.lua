CreateConVar( "dbd_mastermind_maxdashes", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_dashdur", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_dashspeed", 2000, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_regainrate", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_throwspeed", 1650, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_throwdmg", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_smashdamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_slapdamage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_coldamage", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_chargerate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_cdrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_sevmins", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_st", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_mastermind_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_mastermind_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_weapon", "models/dbd/wepmodels/mastermind_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_mastermind_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD mastermind",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsmastermind", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheMastermind", "The Mastermind", "", "", function( panel )

		panel:ClearControls()
		
		panel:Help(" ")
		panel:Help("			---------- Joke settings ----------			")
		
		panel:CheckBox("7 Minute Wesker", "dbd_mastermind_sevmins")
		panel:ControlHelp("7 minutes is all he can spare to play")

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_mastermind_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_mastermind_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")
		 
		panel:CheckBox("Teamed", "dbd_mastermind_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_mastermind_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Charge Anim Rate", "dbd_mastermind_chargerate", 0.25, 5 )
		panel:ControlHelp("how fast his charge animation plays (affects gameplay).(Default : 1)")
		
		panel:NumSlider( "Cooldown Anim Rate", "dbd_mastermind_cdrate", 0.25, 5 )
		panel:ControlHelp("how fast his cooldown animation plays (affects gameplay).(Default : 1)")

		panel:NumSlider( "Max Dashes", "dbd_mastermind_maxdashes", 1, 10,0 )
		panel:ControlHelp("Maximum amount of Dashes he can use at a time.(Default : 2)")
		
		panel:NumSlider( "Dash Duration", "dbd_mastermind_dashdur", 0.33, 2 )
		panel:ControlHelp("How long each dash lasts. (Default : 0.75)")
		
		panel:NumSlider( "Dash Speed", "dbd_mastermind_dashspeed", 500, 5000,0 )
		panel:ControlHelp("Speed while dashing. (Default : 2000)")
		
		panel:NumSlider( "Charge Regain Rate", "dbd_mastermind_regainrate", 0.1, 10 )
		panel:ControlHelp("How long it takes in seconds to gain a dash charge back. (Default : 3)")
		
		panel:NumSlider( "Throw Force", "dbd_mastermind_throwspeed", 1, 5000,0 )
		panel:ControlHelp("Force of the victim when thrown. (Default : 1650)")
		
		panel:NumSlider( "Smash Damage", "dbd_mastermind_smashdamage", 1, 500,0 )
		panel:ControlHelp("How much damage the victim takes when slammed against a wall. (Default : 50)")
		
		panel:NumSlider( "Throw Impact Damage", "dbd_mastermind_throwdmg", 1, 500,0 )
		panel:ControlHelp("How much damage the victim takes when thrown and hitting an object (Default : 50)")

		panel:NumSlider( "Slap Damage", "dbd_mastermind_slapdamage", 1, 500,0 )
		panel:ControlHelp("How much damage Nextbots take by the tentacle when slapped. (Default : 50)")
		
		panel:NumSlider( "Collateral Damage", "dbd_mastermind_coldamage", 1, 500,0 )
		panel:ControlHelp("How much damage victims take when hit by a smashes/thrown victim. (Default : 50)")
		
		panel:CheckBox("Destroy Doors On Dash Collide", "dbd_mastermind_destroydoors")
		panel:ControlHelp("Enables/Disables doors being destroyed when hitting them with his power.")

		panel:CheckBox( "Random Cosmetics","dbd_mastermind_randomc")
		panel:ControlHelp("Should they have random cosmetics")


		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
	------------------------- Head Menu ----------------------------------


	local DBDTopMenu = vgui.Create("DFrame", panel)
	DBDTopMenu:SetVisible(true)
	DBDTopMenu:SetDraggable(false)
	DBDTopMenu:ShowCloseButton(false)
	DBDTopMenu:SetBackgroundBlur(false)
	DBDTopMenu:SetDeleteOnClose(false)  
	DBDTopMenu:SetPos(bottomposarm)
	DBDTopMenu:SetSize(300,200) 
	DBDTopMenu:SetTitle("Head Model")
	
	local bottomposarm = panel:AddItem(DBDTopMenu)
	
	local  DBDTopMenuScroll = vgui.Create( "DScrollPanel", DBDTopMenu )
	DBDTopMenuScroll:Dock( FILL )
	 
	local  DBDTopMenuList = vgui.Create( "DIconLayout", DBDTopMenuScroll )
	DBDTopMenuList:Dock( FILL ) 
	DBDTopMenuList:SetSpaceY( 10 ) 
	DBDTopMenuList:SetSpaceX( 10 )



		local button1 = vgui.Create( "DImageButton", DBDTopMenuList )
		button1:SetSize(70,70)
		button1:SetImage( "customicons/mastermind/mastermind_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDTopMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/mastermind/mastermind_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_head 2")
		end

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
		button1:SetImage( "customicons/mastermind/mastermind_body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/mastermind/mastermind_body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_body 2")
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
		button1:SetImage( "customicons/mastermind/mastermind_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_weapon models/dbd/wepmodels/mastermind_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/mastermind/mastermind_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_mastermind_weapon models/dbd/wepmodels/mastermind_wep2.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDmastermind_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdmastermind")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdmastermind = true, npc_drg_dbdmastermindteam = true}
	
	local aiming = bot:GetNWBool('DBDMM_Aiming',false)
	local dashing = bot:GetNWBool('DBDMM_Dashing',false)
	local sev = bot:GetNWBool('DBDMM_SevMins',false)
	local sevdur = math.Round(bot:GetNWInt('DBDMM_SevDur',0),0)
	local dispcd = bot:GetNWInt('DBDMM_DispCD',0)
	local dashes = bot:GetNWInt('DBDMM_Dashes',2)
	local maxdashes = bot:GetNWInt('DBDMM_MaxDashes',2)

	if bottbl[bot:GetClass()] then
	
	surface.SetTexture(DBDIcon("overlays/dbd_mastermind/mm_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	
	------------------- Prog Bar ----------------------------------------------------
	

		
	local maxvalue =  bot:GetNWInt('DBDMM_ReloadTime',3)*10000
	local rvalue = bot:GetNWInt('DBDMM_ReloadDur',0)*3000
	local rvalue2 = rvalue/maxvalue
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58, scrh / 1.069 + scrh * 0.04 - boxH / 2.6, boxW*0.29, boxH*0.15 )	
		
		if CurTime() > dispcd and dashes != maxdashes  then
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.58 + boxW * 0.009, scrh / 1.069 + scrh * 0.04 - boxH / 2.6, boxW*math.Round(DBD_SmoothedProgress("mastermind_reload", rvalue2),10),boxH*0.15 )
		end


	if sev then
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.57, scrh / 1.1 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( sevdur,true)	
	surface.SetFont( "HudSelectionText" )
	end
	
	------------------- Button Binding ----------------------------------------------

	local bind = "+attack2"
	local text = "Charge Bound"
	
	if dashes != 0 then
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( dashes,true)	
	surface.SetFont( "HudSelectionText" ) 
	
	if CurTime() > dispcd then
	

	
		if aiming and !dashing then
	
		bind = "+attack"
		text = "Trigger Bound"
	
		end
	

	
	surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.25, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.08, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText(text)
	
	
	end
	end
	
	
	end
	end
end )


---------------------- Custom View ------------------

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
	else
	LocalPlayer():DrawViewModel( true ) 
	end
end)


hook.Add("CreateMove","DBD_MMPreventMovement",function(cmd)
	local ply = LocalPlayer()
	local gbent = ply:GetNWEntity('DBDMM_GrabTGT',nil)
	if IsValid(gbent) then
	cmd:ClearButtons()

	cmd:ClearMovement()

	end
end)

CreateConVar( "dbd_nemesis_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nemesis_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nemesis_cratepopulatoramnt", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_aimcd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nemesis_aimmovemulti", 0.8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_recovermovemulti", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentaclerate1", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nemesis_tentaclerate2", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentaclerate3", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentnoncontadd", 33, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentcontadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_zombiecontadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentnoncontdmg", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tentcontdmg", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_meleecontadd", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tenttier2multi", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tenttier3multi", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tier3chargedrainrate", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_zombiespawncd", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_maxzombies", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_zombiehealth", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_zombiedamage", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_zombiedecaytime", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nemesis_tier1zombies", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tier2zombies", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nemesis_tier3zombies", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })


-----------------------------------------
hook.Add("Initialize","DBD nemesis",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsnemesis", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_TheNemesis", "The Nemesis", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_nemesis_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_nemesis_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_nemesis_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:NumSlider( "Vaccine Crate Populator Amount", "dbd_nemesis_cratepopulatoramnt", 1, 20,0 )
		panel:ControlHelp("How many Vaccine Crates get spawned when using the populator (Default : 5)")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_nemesis_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Range Attack Cooldown", "dbd_nemesis_aimcd", 0.5, 6 )
		panel:ControlHelp("Cooldown after using range attack (Default : 2)")		
		
		panel:NumSlider( "Aim Move Multi", "dbd_nemesis_aimmovemulti", 0.5, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while aiming. (Default : 0.8)")	

		panel:NumSlider( "Recover Move Multi", "dbd_nemesis_recovermovemulti", 0.25, 1 )
		panel:ControlHelp("His default move speed is multiplied by this amount while recovering from tentacle attack. (Default : 0.5)")	


		panel:Help("			---------- Tentacle settings ----------			")
		
		panel:NumSlider( "Tier 1 Anim Rate", "dbd_nemesis_tentaclerate1", 0.5, 2 )
		panel:ControlHelp("Animation rate for the tentacle attack while in tier 1 [Affects cooldowns](Default : 0.75)")	

		panel:NumSlider( "Tier 2 Anim Rate", "dbd_nemesis_tentaclerate2", 0.5, 2 )
		panel:ControlHelp("Animation rate for the tentacle attack while in tier 2 [Affects cooldowns](Default : 1)")	

		panel:NumSlider( "Tier 2 Damage Multi", "dbd_nemesis_tenttier2multi", 1, 2 )
		panel:ControlHelp("Tentacle Damage is multiplied by this amount when in tier 2 (Default : 1)")	

		panel:NumSlider( "Tier 3 Anim Rate", "dbd_nemesis_tentaclerate3", 0.5, 2 )
		panel:ControlHelp("Animation rate for the tentacle attack while in tier 3 [Affects cooldowns](Default : 1.5)")	

		panel:NumSlider( "Tier 3 Damage Multi", "dbd_nemesis_tenttier3multi", 1, 2 )
		panel:ControlHelp("Tentacle Damage is multiplied by this amount when in tier 3 (Default : 1.5)")	

		panel:NumSlider( "Non Cont Damage", "dbd_nemesis_tentnoncontdmg", 0, 30 )
		panel:ControlHelp("Deal this amount of damage to non contaminated enemies. (Default : 15)")	

		panel:NumSlider( "Cont Damage", "dbd_nemesis_tentcontdmg", 0, 60 )
		panel:ControlHelp("Deal this amount of damage to contaminated enemies. (Default : 25)")


		panel:Help("			---------- Mutation settings ----------			")

		panel:NumSlider( "Non Cont Mutation Add", "dbd_nemesis_tentnoncontadd", 0, 100,0 )
		panel:ControlHelp("Tentacle attacks give this amount of charges when hitting non contaminated enemies. (Default : 33)")	

		panel:NumSlider( "Cont Mutation Add", "dbd_nemesis_tentcontadd", 0, 100,0 )
		panel:ControlHelp("Tentacle attacks give this amount of charges when hitting contaminated enemies. (Default : 25)")	

		panel:NumSlider( "Zombie Mutation Add", "dbd_nemesis_zombiecontadd", 0, 100,0 )
		panel:ControlHelp("Killing a zombie gives this amount of charges. (Default : 25)")	

		panel:NumSlider( "Cont Extra Melee Damage", "dbd_nemesis_meleecontadd", 0, 50,0 )
		panel:ControlHelp("Melee attacks deal this amount of extra damage to contaminated enemies. (Default : 15)")

		panel:NumSlider( "Tier 3 Drain Rate", "dbd_nemesis_tier3chargedrainrate", 0.1, 5 )
		panel:ControlHelp("how fast his charges drain while in tier 3. (Default : 0.5)")

		panel:Help("			---------- Zombie settings ----------			")
		
		panel:NumSlider( "Zombie Spawn CD", "dbd_nemesis_zombiespawncd", 1, 60,0 )
		panel:ControlHelp("Zombie spawn cooldown. (Default : 30)")
		
		panel:NumSlider( "Maximum zombie count", "dbd_nemesis_maxzombies", 1, 30,0 )
		panel:ControlHelp("He will not spawn zombies if there are at or more than this amount. (Default : 10)")
		
		panel:NumSlider( "Zombie Health", "dbd_nemesis_zombiehealth", 1, 500,0 )
		panel:ControlHelp("Zombies spawn with this amount of health (Default : 100)")
		
		panel:NumSlider( "Zombie Attack Damage", "dbd_nemesis_zombiedamage", 1, 50,0 )
		panel:ControlHelp("Zombies melee damage is set to this amount (Default : 15)")
		
		panel:NumSlider( "Tier 1 Zombie spawn amount", "dbd_nemesis_tier1zombies", 1, 15,0 )
		panel:ControlHelp("Spawn this amount of zombies while in tier 1 (Default : 1)")
		
		panel:NumSlider( "Tier 2 Zombie spawn amount", "dbd_nemesis_tier2zombies", 1, 20,0 )
		panel:ControlHelp("Spawn this amount of zombies while in tier 2(Default : 2)")
		
		panel:NumSlider( "Tier 3 Zombie spawn amount", "dbd_nemesis_tier3zombies", 1, 25,0 )
		panel:ControlHelp("Spawn this amount of zombies while in tier 3(Default : 3)")
		
		panel:NumSlider( "Zombie Decay Time", "dbd_nemesis_zombiedecaytime", 1, 120,0 )
		panel:ControlHelp("How long zombies last for (they cant decay when chasing an enemy). (Default : 60)")



	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDNemesis_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdnemesis = true, npc_drg_dbdnemesisteam = true}
	if bottbl[bot:GetClass()] then
	local charges = bot:GetNWInt('DBDNemesis_Charges',0)/100
	local tier = bot:GetNWInt('DBDNemesis_CurTier',1)
	local aimcd = bot:GetNWInt('DBDNemesis_AimCD',0)
	local zspawncd = bot:GetNWInt('DBDNemesis_ZombieSpawnCD',0)
	local aiming = bot:GetNWBool('DBDNemesis_Aiming',false)
	local recovering = bot:GetNWBool('DBDNemesis_Recovering',false)
	local dispcd = bot:GetNWInt('DBDNem_DispCD',0)
	local maxzombies = bot:GetNWInt('DBDNem_MaxZombies',10)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdnemesis/nemesis_tier"..tier))
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	------- Zombie Spawn CD  -------
	
	if zspawncd != 0 then
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( zspawncd,true)
	surface.SetFont( "HudSelectionText" ) 
	end
	
	-------------- Power Bar -------------------------------------------------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )
	
	
	if tier == 3 then 
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1*DBD_SmoothedProgress("nemesis_charges", charges), boxH*0.2 )		
	
	-------------- Keys ----------------------
	if CurTime() > dispcd then
	surface.SetFont( "HudSelectionText" ) 	
	surface.SetTextColor( col.r, col.g, col.b )	
		local num = 0.06
		local num2 = -0.1
		
		local text = "Tentacle Strike"
		local bind = "+attack2"
		local tbl = ents.FindByClass("npc_drg_dbdzombie") 
		
		if zspawncd == 0 and table.Count(tbl) < maxzombies then
			num = 0.26
			num2 = 0.1
			

		surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Spawn",true)
		
		surface.SetTextPos( scrw / 2 + boxW *-0.154, scrh / 1.162 - boxH / 2 ) 
		surface.DrawText( "Zombies",true)
		
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
		end
		
		
		if aiming == true then
		text = "Attack"
		bind = "+attack"
		end
		
		

	surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )

	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	
	if aimcd == 0 then
	surface.DrawText(text) 
	end

	------------------- Crate Icons ----------------------------------------------		
	for k,v in pairs(ents.FindByClass("nemesis_vaccinecratedbd")) do
	
	if v:GetNWBool('DBDCrate_Opened',false) == true then
	local pos = v:GetPos() + v:GetUp()*25
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdnemesis/nemesis_tier1"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 4,pos.y -4,24,24)
	end
	end
	
	end
	
	------------------- Reveal Contaminated Players who interacted with a crate or got spotted by zombie ----------------------------------------------		
	for k,v in pairs(player.GetAll()) do
	
	if v:GetNWBool('DBDNem_CrateRevealed',false) == true || v:GetNWBool('DBDNem_Injecting',false) == true then
	if bot:GetPos():Distance(v:GetPos()) > 500  then
	local pos = v:GetPos() + v:GetUp()*50
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdenemy_icon"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 4,pos.y -20,24,24) 

	surface.SetTextPos(pos.x - 15,pos.y)
	
	if v:IsPlayer() then
	surface.DrawText( v:GetClass().." - "..v:GetName())
	else
	surface.DrawText( v:GetClass().." - "..v:EntIndex())
	end
	end 
	end 
		
	end
	
 
	end
	
	------------------- Reveal Contaminated Players who got spotted by a zombie ----------------------------------------------		
	for k,v in pairs(ents.GetAll()) do
	
	if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
	if v:GetNWBool('DBDNem_ZomRevealed',false) == true and bot:GetPos():Distance(v:GetPos()) > 500  then
	local pos = v:GetPos() + v:GetUp()*50
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdenemy_icon"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 4,pos.y -20,24,24) 

	surface.SetTextPos(pos.x - 15,pos.y)
	
	if v:IsPlayer() then
	surface.DrawText( v:GetClass().." - "..v:GetName())
	else
	surface.DrawText( v:GetClass().." - "..v:EntIndex())
	end
	end 
	end
	end	
	
	end
end )

---------------- Vaccine Item ------------------------------------------
hook.Add( "HUDPaint", "DBDNemesis_VaccineItem", function()
	
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)

	if IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass() == "weapon_dbdnemvaccine" then

	local base = ply:GetNWInt('DBDNem_MaxVacCharges',0)
	local charges = ply:GetNWInt('DBDNem_VacCharges',0)
	local value = DBD_SmoothedProgress("nemesis_vaccine", charges/base)

	------------------- Progress Bar ----------------------------------------------	
	
	if ply:GetNWBool('DBDNem_Injecting',false) == true then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2.6, boxW*1, boxH*0.2 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.15 - boxH / 2.6, boxW*1*value, boxH*0.2 )	
	
	end
	end
	

end )

hook.Add( "RenderScreenspaceEffects", "DBDNemesis_ScreenEffects", function() -------------- Render screen effects(blue lines + lifeline)
	local ply = LocalPlayer()
	if ply:GetNWBool('DBDNem_Contaminated',false) == true then
	DrawMaterialOverlay( "overlays/dbdnemesis/nemesis_lifeline", 0 )
	DrawMaterialOverlay( "overlays/dbdnemesis/nemesis_contamination", 0 )
	end
end )


hook.Add("HUDPaint", "DBDAuras_NemesisCrates", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1

	cam.Start3D()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("nemesis_vaccinecratedbd")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
			
			elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end
					render.SetColorModulation(255,255,255)

				if dist >= 150 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()
end)

hook.Add("HUDPaint", "DBDAuras_NemesisZombies", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1

	

	if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdnemesis" then
	local bot = ply:DrG_Possessing()
	
	cam.Start3D()
		for k,v in pairs(ents.FindByClass("npc_drg_dbdzombie")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
			
			elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end
					render.SetColorModulation(255,255,255)

				if dist >= 150 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()
	end
end)

CreateConVar( "dbd_nightmare_snarelifetime", 140, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snaredamage", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snaredamageadd", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snareslowtime", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snareslowtimedream", 3.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snaredreamduration", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snarecd", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_dreamduration", 160, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_alarmclocktime", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_teleportcd", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_teleportchargetime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_teleportclimbrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_snares", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_teleport", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_dreamworld", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nightmare_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nightmare_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nightmare_clockpopulatoramnt", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nightmare_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_haslullabye", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} ) 

CreateConVar( "dbd_nightmare_skin", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nightmare_weapon", "models/dbd/wepmodels/nightmare_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nightmare_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Nightmare",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsnightmare", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_FreddyKrueger", "The Nightmare", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_nightmare_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_nightmare_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_nightmare_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")


		panel:NumSlider( "Cursed TV Populator Amount", "dbd_nightmare_clockpopulatoramnt", 1, 20,0 )
		panel:ControlHelp("How many tvs get spawned when using the populator (Default : 8)")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")

		panel:NumSlider( "Hit Dream Duration", "dbd_nightmare_dreamduration", 30, 400,0 )
		panel:ControlHelp("How long are victims put in the dream world for when hit by his melee attack? (Default : 160)")
		
		panel:NumSlider( "Snare Dream Duration", "dbd_nightmare_snaredreamduration", 0, 120,0 )
		panel:ControlHelp("How long is the victim thrown into the dream world for when triggered? (Default : 60)")
		
		panel:NumSlider( "Snare Place Cooldown", "dbd_nightmare_snarecd", 1.5, 6 )
		panel:ControlHelp("How long is his snare spawn cooldown? (Default : 2)")

		panel:NumSlider( "Snare Lifetime", "dbd_nightmare_snarelifetime", 25, 400,0 )
		panel:ControlHelp("How long do snares stay active for? (Default : 140)")
		
		panel:NumSlider( "Snare Trigger Damage", "dbd_nightmare_snaredamage", 0, 25,0 )
		panel:ControlHelp("How much damage does the snare deal when triggered? (Default : 15)")		

		panel:NumSlider( "Snare Extra Damage", "dbd_nightmare_snaredamageadd", 0, 25,0 )
		panel:ControlHelp("How much extra damage does the snare deal to sleeping victims when triggered? (Default : 10)")

		panel:NumSlider( "Snare Slowdown Time", "dbd_nightmare_snareslowtime", 0, 3 )
		panel:ControlHelp("How long is the victim slowed down for? (Default : 2.5)")
	
		panel:NumSlider( "Snare Extra Slowdown Time", "dbd_nightmare_snareslowtimedream", 0, 6 )
		panel:ControlHelp("How long is the victim slowed down for when sleeping? (Default : 3.5)")
		
		panel:NumSlider( "Alarm clock activation time", "dbd_nightmare_alarmclocktime", 0, 45,0 )
		panel:ControlHelp("How long until the alarm clock activates after spawning/being used? (Default : 20)")
		
		panel:NumSlider( "Teleport Cooldown", "dbd_nightmare_teleportcd", 15, 60,0 )
		panel:ControlHelp("How long is his teleport cooldown? (Default : 20)")
		
		panel:NumSlider( "Teleport Charge time", "dbd_nightmare_teleportchargetime", 1, 6,0 )
		panel:ControlHelp("How long does he charge his teleport? (Default : 3)")
		
		panel:NumSlider( "Teleport Husk Climb Rate", "dbd_nightmare_teleportclimbrate", 0.5, 3 )
		panel:ControlHelp("How long does the climb animation play after teleporting? (Default : 1)")
		
		panel:CheckBox( "Has Lullabye","dbd_nightmare_haslullabye")
		panel:ControlHelp("Should he emit a lullabye sound?")

		panel:CheckBox( "Use Snares","dbd_nightmare_snares")
		panel:ControlHelp("Should he create dream snares?")
		
		panel:CheckBox( "Use Teleport","dbd_nightmare_teleport")
		panel:ControlHelp("Should he teleport while wandering or chasing a sleeping enemy?")
		
		panel:CheckBox( "Use Dreamworld","dbd_nightmare_dreamworld")
		panel:ControlHelp("Should he be able to put people to sleep?")



		panel:CheckBox( "Random Skin","dbd_nightmare_randomc")
		panel:ControlHelp("Should it pick a random skin?")
		
		panel:NumSlider( "Skin", "dbd_nightmare_skin", 0, 1, 0 )
		panel:ControlHelp("What skin should he have? (non-prestige or prestige?)")

	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDNightmare_PossessorPowerStuff", function()
	local ply = LocalPlayer()
	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdnightmare = true, npc_drg_dbdnightmareteam = true}
	if bottbl[bot:GetClass()] then
	local teleporting = bot:GetNWBool('DBDNightmare_Teleporting',false)
	local crouch = bot:GetNWBool('DBDNightmare_Crouch',false)
	local snarecd = bot:GetNWInt('DBDNightmare_SnareCD',0)
	local dispcd = bot:GetNWInt('DBDNightmare_DispCD',0)
	------- teleport duration
	local tpDurMax = bot:GetNWInt('DBDNightmare_MaxTPDur',0)
	local tpDur = bot:GetNWInt('DBDNightmare_TeleportDur',0)
	local blastvalue = math.Clamp((tpDurMax > 0) and (tpDur / tpDurMax) or 0, 0, 1)
	
	---------- teleport cooldown
	local tpCDMax = bot:GetNWInt('DBDNightmare_MaxTPCD',0)
	local tpCD = bot:GetNWInt('DBDNightmare_TeleportCD',0)
	local tpcd = math.Clamp((tpCDMax > 0) and (tpCD / tpCDMax) or 0, 0, 1)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(DBDIcon("overlays/dbdnightmare/dbdnightmare_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )


		------------ Progress Bar ----------------
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )
		
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.165 + scrh * 0.04 - boxH / 2.6, boxW*0.2, boxH*0.15 )	
	
		if tpcd > 0 then
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8 + boxW * 0.009, scrh / 1.165 + scrh * 0.04 - boxH / 2.6, 0.2*boxW*DBD_SmoothedProgress("nightmare_tp_cd", tpcd, true), boxH*0.15 )	
		end
		
		if teleporting == true then
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*DBD_SmoothedProgress("nightmare_tp_dur", blastvalue, true), boxH*0.2 )
		end
	surface.SetFont( "HudSelectionText" ) 	
		
	------------------- Buttons  ----------------------------------------------		
	
	if teleporting == false and CurTime() > dispcd then
	
	
			local num = 0.06
			local num2 = -0.1
		
		if tpc == 0  then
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
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Set Snare") 


	end
	----------------- Waypoints --------------------------
		for k,v in pairs(ents.GetAll()) do	
		if v:GetNWBool('DBDDreamWorld',false) == true and bot:GetPos():Distance(v:GetPos()) > 1200 then
		local pos = v:GetPos() + v:GetUp()*50
		pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdnightmare/dbdnightmare_icon"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 16,pos.y -16,32,32)
		surface.SetTextPos(pos.x,pos.y)
	
		if v:IsPlayer() then
		surface.DrawText( v:GetClass().." - "..v:GetName())
		else
		surface.DrawText( v:GetClass().." - "..v:EntIndex())
		end	
		end	
	
	end 
	
	
	end
	end
end )

-------------------- Sleep penalty icon ----------------------------
hook.Add( "HUDPaint", "DBDEffect_Sleeping", function() --- thanks to DanFMN's Hud painting tutorial
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:GetNWBool('DBDDreamWorld',false) == true then

	surface.SetTexture(surface.GetTextureID("overlays/dbdnightmare/nightmare_sleepicon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *1.80, scrh / 1.125 - boxH / 2, boxW*0.125, boxH*0.45 ) 

	surface.SetFont( "Default" )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.85, scrh / 1.09 - boxH / 2 ) 
	surface.DrawText( math.max(0,ply:GetNWInt('DBDPlayer_DreamDuration',0)),true) 
	
	end
end )

hook.Add("HUDPaint", "DBDAuras_AlarmClocks", function()
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local bot = ply:DrG_Possessing()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	cam.Start3D()

		for k,v in pairs(ents.FindByClass("nightmare_alarmclockdbd")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			local activated = v:GetNWBool('DBDDrone_Activated',false)

			if dist >= 450 then
			
			dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
			
			elseif dist >= 250 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end
					render.SetColorModulation(255,255,255)

				if dist >= 225 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()
end)

CreateConVar( "dbd_nurse_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_nurse_wanderdistance", 3000, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_speed", 308,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nurse_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_nurse_blinks", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_chargemovemulti", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_fatiguemovemulti", 0.25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_fatigueanimrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_botblinkspeed", 350, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_posblinkspeed", 900, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_powercd", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_allowpatrolblink", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_bloodlust", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_bloodlust_time", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_bloodlust_add", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_bloodlust_max", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_weapon", "models/dbd/wepmodels/nurse_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_nurse_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD nurse",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsnurse", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Traversal Killers", "DBDKillerSettings_TheNurse", "The Nurse", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_nurse_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_nurse_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_nurse_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_nurse_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "Blink Amount", "dbd_nurse_blinks", 1, 12,0 )
		panel:ControlHelp("How many blinks she can use at a time. (Default : 3)")
		
		panel:NumSlider( "Power CD", "dbd_nurse_powercd", 1, 20,0 )
		panel:ControlHelp("How long her blink goes on cooldown for after entering fatigue. (Default : 4)")

		panel:NumSlider( "Charge Move Multi", "dbd_nurse_chargemovemulti", 0.1, 1 )
		panel:ControlHelp("Her default move speed is multiplied by this amount when charging (Default : 0.5)")
		
		panel:NumSlider( "Fatigue Move Multi", "dbd_nurse_fatiguemovemulti", 0.1,1 )
		panel:ControlHelp("Her default move speed is multiplied by this amount when in fatigue (Default : 0.25)")
		
		panel:NumSlider( "Fatigue Anim Rate", "dbd_nurse_fatigueanimrate", 0.25, 2 )
		panel:ControlHelp("How fast the fatigue animation plays(affects cooldowns).(Default : 1)")
		
		panel:NumSlider( "Bot Blink Speed", "dbd_nurse_botblinkspeed", 150, 600,0 )
		panel:ControlHelp("How fast the bot moves while blinking(distance affects this) (Default : 350)")
		
		panel:NumSlider( "Player Blink Speed", "dbd_nurse_posblinkspeed", 450, 1250,0 )
		panel:ControlHelp("How fast the bot moves when blinking while possessed. (Default : 900)")
		
		panel:AddControl("Checkbox", {Label = "Allow Patrol Blinks", Command = "dbd_nurse_allowpatrolblink"})
		panel:ControlHelp("Should she be allowed to blink while patrolling?")


		panel:AddControl("Checkbox", {Label = "Random Cosmetics", Command = "dbd_nurse_randomc"})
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
		button1:SetImage( "customicons/dbdnurse/nurse_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdnurse/nurse_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdnurse/nurse_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdnurse/nurse_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdnurse/nurse_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 5")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdnurse/nurse_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_head 6")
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
		button1:SetImage( "customicons/dbdnurse/nurse_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdnurse/nurse_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdnurse/nurse_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdnurse/nurse_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 4")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "customicons/dbdnurse/nurse_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 5")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "customicons/dbdnurse/nurse_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_body 6")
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
		button1:SetImage( "wepicons/nurse/nurse_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/nurse/nurse_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/nurse/nurse_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/nurse/nurse_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/nurse/nurse_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/nurse/nurse_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/nurse/nurse_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep7.mdl")
		end
		
		local button8 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button8:SetSize(70,70)
		button8:SetImage( "wepicons/nurse/nurse_wep8.png" ) 
		button8.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep8.mdl")
		end
		
		local button9 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button9:SetSize(70,70)
		button9:SetImage( "wepicons/nurse/nurse_wep9.png" ) 
		button9.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep9.mdl")
		end
		
		local button10 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button10:SetSize(70,70)
		button10:SetImage( "wepicons/nurse/nurse_wep10.png" ) 
		button10.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep10.mdl")
		end
		
		local button11 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button11:SetSize(70,70)
		button11:SetImage( "wepicons/nurse/nurse_wep11.png" ) 
		button11.DoClick = function()
			LocalPlayer():ConCommand("dbd_nurse_weapon models/dbd/wepmodels/nurse_wep11.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

hook.Add( "HUDPaint", "DBDnurse_PossessorPowerStuffs", function()
	local ply = LocalPlayer()
	
	if next(ents.FindByClass("npc_drg_dbdnurse")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdnurse = true, npc_drg_dbdnurseteam = true}
	if bottbl[bot:GetClass()] then
	
	local blinks = bot:GetNWInt('DBDNurseBlinks')
	local charging = bot:GetNWBool('DBDNurseCharging',false)
	local blinking = bot:GetNWBool('DBDNurseBlinking',false)
	local powercd = bot:GetNWInt('DBDnursePowerCD')
	local dispcd = bot:GetNWInt('DBDNurse_DispCD',0)
	local blinktime = math.Round(bot:GetNWInt('DBDNurseBlinkTime'),1)
	local chargetime = math.Round(bot:GetNWInt('DBDNurseChargeTime'),2)
	local blinkdisp = bot:GetNWBool('DBDNurse_BlinkDisp',false)
	----------- Base --------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdnurse/nurse_powericon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( blinks,true)	
	surface.SetFont( "HudSelectionText" ) 
	
	
	----------- Buttons --------------
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.09, scrh / 1.19 - boxH / 2 )
	
	if CurTime() > dispcd then
	
	local text = "Blink"
	local bind = "+attack2"
	
		if charging == false and blinks != 0 then
		
			if powercd == 0 then

			surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
			surface.SetDrawColor( Color(255,0,0,128) ) 
			surface.DrawTexturedRect( scrw / 2 + boxW *-0.1, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
			surface.SetTextColor( col.r, col.g, col.b )
			surface.SetTextPos( scrw / 2 + boxW *0.075, scrh / 1.18 - boxH / 2 ) 
			surface.DrawText( text)
		
			else
		
		end
	
		end
		
		
		if charging == true then
		
		
		end
		
	
	end
	
	end
	end
end )


CreateConVar( "dbd_oni_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_oni_bloodregenrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_bloodregenamount", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_maxbloodchargesnew", 200, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_bloodmeleeadd", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_demonduration", 60, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_kanabodamageadd", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO} )
 
CreateConVar( "dbd_oni_demonmovemulti", 1.1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_demonmeleemovemulti", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_dashmovemulti", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_transformrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_untransformrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_demonmeleechargerate", 1.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_demondashchargerate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_oni_tmovespeed", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_oni_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_oni_mask", "models/dbd/dbd_oni_mask1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_skin", "models/dbd/oni_skin1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_weapon", "models/dbd/wepmodels/oni_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_spawnorbs", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_aiabsorb_chance", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_aiabsorb_duration", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_aiabsorb_cooldown", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_aiabsorb_range", 300, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_bloodorb_charges", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_dash_yawrate", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_bloodabsorbslow", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_oni_animtoggle", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD oni",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsoni", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_TheOni", "The Oni", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_oni_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_oni_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_oni_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_oni_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Max Blood Orbs", "dbd_bloodorb_maxactive", 0, 600,0 )
		panel:ControlHelp("Max Blood Orbs allowed to exist at the same time, set to 0 to disable blood orb spawning (Default : 300)")
		
		panel:NumSlider( "Blood Gain Rate", "dbd_oni_bloodregenrate", 1, 30,0 )
		panel:ControlHelp("How many seconds until he gains blood passively? (Default : 1)")
		
		panel:NumSlider( "Blood Gain Amount", "dbd_oni_bloodregenamount", 0, 100,0 )
		panel:ControlHelp("How much blood does he gain per gain rate? (Default : 5)")
		
		panel:NumSlider( "Melee Blood Gain", "dbd_oni_bloodmeleeadd", 0, 100,0 )
		panel:ControlHelp("How many blood charges does he gain from attacking enemies? [enemies that are over 50% HP] (Default : 50)")
		
		panel:NumSlider( "Maximum Blood Charges", "dbd_oni_maxbloodchargesnew", 25, 1000,0 )
		panel:ControlHelp("Maximum amount of blood charges until he can activate his power. (Default : 200)")
		
		panel:NumSlider( "Demon Duration", "dbd_oni_demonduration", 20, 120,0 )
		panel:ControlHelp("How long does his power last? (Default : 60)")

		panel:NumSlider( "Transform Move Speed", "dbd_oni_tmovespeed", 5, 100,0 )
		panel:ControlHelp("How fast he moves while transforming (Default : 30)")
		
		
		panel:NumSlider( "Kanabo Damage Add", "dbd_oni_kanabodamageadd", 0, 100,0 )
		panel:ControlHelp("Deals this much extra damage while attacking with his power. (Default : 50)")
		
		panel:NumSlider( "Demon Move Multi", "dbd_oni_demonmovemulti", 1, 1.5 )
		panel:ControlHelp("His default move speed is multiplied by this amount while his power is active. (Default : 1.1)")
		
		panel:NumSlider( "Demon Lunge Move Multi", "dbd_oni_demonmeleemovemulti", 1, 2,0 )
		panel:ControlHelp("His default move speed is multiplied by this amount while doing a melee attack with his power active. (Default : 1.5)")
		
		panel:NumSlider( "Dash Move Multi", "dbd_oni_dashmovemulti", 1, 3,0 )
		panel:ControlHelp("His default move speed is multiplied by this amount while dashing. (Default : 2)")

		panel:NumSlider( "Demon Dash Turn Rate", "dbd_oni_dash_yawrate", 10, 300, 0 )
		panel:ControlHelp("Maximum turn rate during demon dash. (Default : 30)")
		
		panel:NumSlider( "Activate Anim Rate", "dbd_oni_transformrate", 0.5, 2 )
		panel:ControlHelp("How fast does the power activate animation play? [Affects cooldowns] (Default : 1)")
		
		panel:NumSlider( "Deactivate Anim Rate", "dbd_oni_untransformrate", 0.5, 2 )
		panel:ControlHelp("How fast does the power deactivate animation play? [Affects cooldowns] (Default : 1)")
		
		panel:NumSlider( "Demon Melee Charge Anim Rate", "dbd_oni_demonmeleechargerate", 0.5, 2 )
		panel:ControlHelp("How fast does the demon melee charge animation play? [Affects attack rate]  (Default : 1.5)")
		
		panel:NumSlider( "Demon Dash Charge Anim Rate", "dbd_oni_demondashchargerate", 0.5,2 )
		panel:ControlHelp("How fast does the dash charge animation play? [Affects attack rate] (Default : 1)")
		
		panel:NumSlider( "AI Absorb Chance", "dbd_oni_aiabsorb_chance", 0, 10, 0 )
		panel:ControlHelp("Chance for AI to absorb blood orbs when nearby. 2 = 50% chance (Default : 2)")
		
		panel:NumSlider( "AI Absorb Duration", "dbd_oni_aiabsorb_duration", 1, 30, 0 )
		panel:ControlHelp("How long (in seconds) the AI absorbs blood orbs when activated (Default : 5)")
		
		panel:NumSlider( "AI Absorb Cooldown", "dbd_oni_aiabsorb_cooldown", 1, 60, 0 )
		panel:ControlHelp("Cooldown (in seconds) after AI blood orb absorption attempts (Default : 5)")
		
		panel:NumSlider( "AI Absorb Range", "dbd_oni_aiabsorb_range", 100, 1000, 0 )
		panel:ControlHelp("Detection range for AI to find blood orbs (Default : 300)")
		
		panel:NumSlider( "Blood Orb Charges Gain", "dbd_oni_bloodorb_charges", 1, 100, 0 )
		panel:ControlHelp("How many blood charges each blood orb gives when absorbed (Default : 10)")

		panel:NumSlider( "Blood Absorb Speed Reduction", "dbd_oni_bloodabsorbslow", 0, 300, 0 )
		panel:ControlHelp("How much speed is reduced while using Blood Absorb (Default : 100)")

		panel:CheckBox( "Blood Rage Animation", "dbd_oni_animtoggle" )
		panel:ControlHelp("Toggles wether or not Oni uses a Gesture or the whole animaiton for entering and exiting Blood Rage")



		panel:CheckBox( "Random Cosmetics","dbd_oni_randomc")
		panel:ControlHelp("Should they have random cosmetics")

		panel:Help(" ")
		panel:Help("			---------- Mask model ----------			")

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
	DBDHeadMenuList:SetSpaceY( 20 ) 
	DBDHeadMenuList:SetSpaceX( 20 )



		local button1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button1:SetSize(100,100)
		button1:SetImage( "customicons/dbdoni/oni_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdoni/oni_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(100,100)
		button3:SetImage( "customicons/dbdoni/oni_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(100,100)
		button4:SetImage( "customicons/dbdoni/oni_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button5:SetSize(100,100)
		button5:SetImage( "customicons/dbdoni/oni_head5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask5.mdl")
		end

		local button6 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button6:SetSize(100,100)
		button6:SetImage( "customicons/dbdoni/oni_head6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask6.mdl")
		end

		local button7 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button7:SetSize(100,100)
		button7:SetImage( "customicons/dbdoni/oni_head7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_mask models/dbd/dbd_oni_mask7.mdl")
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
	DBDBodyMenuList:SetSpaceY( 20 ) 
	DBDBodyMenuList:SetSpaceX( 20 )



		local button1 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button1:SetSize(100,100)
		button1:SetImage( "customicons/dbdoni/oni_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(100,100)
		button2:SetImage( "customicons/dbdoni/oni_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin2.mdl")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(100,100)
		button3:SetImage( "customicons/dbdoni/oni_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(100,100)
		button4:SetImage( "customicons/dbdoni/oni_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button5:SetSize(100,100)
		button5:SetImage( "customicons/dbdoni/oni_Body5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin5.mdl")
		end

		local button6 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button6:SetSize(100,100)
		button6:SetImage( "customicons/dbdoni/oni_Body6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin6.mdl")
		end

		local button7 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button7:SetSize(100,100)
		button7:SetImage( "customicons/dbdoni/oni_Body7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_skin models/dbd/oni_skin7.mdl")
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
	DBDWeaponMenuList:SetSpaceY( 20 ) 
	DBDWeaponMenuList:SetSpaceX( 20 )



		local button1 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button1:SetSize(100,100)
		button1:SetImage( "wepicons/oni/oni_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(100,100)
		button2:SetImage( "wepicons/oni/oni_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(100,100)
		button3:SetImage( "wepicons/oni/oni_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(100,100)
		button4:SetImage( "wepicons/oni/oni_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(100,100)
		button5:SetImage( "wepicons/oni/oni_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(100,100)
		button6:SetImage( "wepicons/oni/oni_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(100,100)
		button7:SetImage( "wepicons/oni/oni_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep7.mdl")
		end

		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(100,100)
		button7:SetImage( "wepicons/oni/oni_wep8.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_oni_weapon models/dbd/wepmodels/oni_wep8.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end

local dbdoni_bloodorbpartcd = 0

hook.Add("Think","DBDOni_FPVBloodParticles", function()
	local ply = LocalPlayer()

	if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdoni" then
		local bot = ply:DrG_Possessing()
		local fpvbase = bot:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)
		local infp = bot:GetNWBool('DBDNB_InFirstPerson',false)
		local doingmori = bot:GetNW2Bool('DBDNB_PerformingMori',false)
		if !IsValid(fpvbase) then return end  

		if IsValid(fpvbase) then
	
		if infp and !doingmori and CurTime() > dbdoni_bloodorbpartcd then
		
		local dopart = bot:GetNW2Bool('DBDOni_DoFPVBloodParticles',false)
		
		local charges = bot:GetNWInt('DBDOni_Charges',0)
		local maxcharges = bot:GetNWInt('DBDOni_MaxCharges',0)
		local demon = bot:GetNWBool('DBDOni_Demon',false)
		if (dopart and demon == false) or (charges == maxcharges and demon == false)  then
			dbdoni_bloodorbpartcd = CurTime() + 0.2
			local attn = fpvbase:LookupAttachment("BloodBone")
			local att = fpvbase:GetAttachment(attn)
			ParticleEffectAttach( "oni_bloodparticle", 4, fpvbase, 3 )
		end




		end
		end
	end


end)

hook.Add( "HUDPaint", "DBDOni_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdoni")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdoni = true, npc_drg_dbdoniteam = true}
	if bottbl[bot:GetClass()] then
	local charges = bot:GetNWInt('DBDOni_Charges',0)
	local maxcharges = bot:GetNWInt('DBDOni_MaxCharges',0)
	local value = DBD_SmoothedProgress("oni_bloodfury", charges/maxcharges)
	local demon = bot:GetNWBool('DBDOni_Demon',false)
	local dmeleeready = bot:GetNWBool('DBDOni_DMeleeReady',false)
	local duration = math.max(0,bot:GetNWInt('DBDOni_DemonDur',0))
	local dmeleecharging = bot:GetNWBool('DBDOni_DMeleeCharging',false)
	local dashing = bot:GetNWBool('DBDOni_Dashing',false)
	local dashcharging = bot:GetNWBool('DBDOni_DashCharging',false) 
	local dispcd = bot:GetNWInt('DBDOni_DispCD',0)
	------------------- Power Icon ----------------------------------------------
	if demon == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdoni/dbdoni_state2"))
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdoni/dbdoni_state1"))
	end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	-------------- Power Bar -------------------------------------------------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )

	if demon == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end

	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*value, boxH*0.2 )


	if demon == true then
		surface.SetFont( "HudNumbers" )
		surface.SetTextColor( col.r, col.g, col.b, 70 )
		surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 )
		surface.DrawText( duration,true)
	end


	---------- Binds  -------------------
	if CurTime() > dispcd then
	
	if charges == maxcharges and demon == false then

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.11, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *0.047, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Blood Fury") 
	
	end
	
	if demon == true and dashing == false then
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.11, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.047, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText( "Demon Dash")
		
	end
	
	end
	
	
	
	
	end	
	end
end )

CreateConVar( "dbd_onryo_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_onryo_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_onryo_tvpopulatoramnt", 8, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_manifest", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })
CreateConVar( "dbd_onryo_teleport", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_manifestrate", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_tpcondradius", 1200, {FCVAR_ARCHIVE, FCVAR_USERINFO })
CreateConVar( "dbd_onryo_tpcondadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_wepcolor_r", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_wepcolor_g", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_wepcolor_b", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_lightcolor_r", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_lightcolor_g", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_lightcolor_b", 255, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_tvtakeadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_tvtakeremove", 75, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_onryo_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_onryo_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

-----------------------------------------
hook.Add("Initialize","DBD Onryo",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsonryo", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_TheOreo", "The Onryo", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_onryo_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_onryo_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_onryo_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:NumSlider( "Cursed TV Populator Amount", "dbd_onryo_tvpopulatoramnt", 1, 20,0 )
		panel:ControlHelp("How many tvs get spawned when using the populator (Default : 8)")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Allow manifest","dbd_onryo_manifest")
		panel:ControlHelp("Enables/Disables use of manifest/demanifest power.")
		
		panel:CheckBox( "Allow Teleport","dbd_onryo_teleport")
		panel:ControlHelp("Enables/Disables use of teleporting to tv's.")
		
		panel:NumSlider( "Manifest animation rate", "dbd_onryo_manifestrate", 0.5, 2,0 )
		panel:ControlHelp("How fast the manifest animation plays (affects time to manifest/demanifest) (Default : 1)")

		panel:NumSlider( "TP Condemned Add", "dbd_onryo_tpcondadd", 0, 100,0 )
		panel:ControlHelp("Enemies near a tv thats been teleported to get this amount of progress to condemned. (Default : 25)")

		panel:NumSlider( "TP Condemned Radius", "dbd_onryo_tpcondradius", 200, 5000,0 )
		panel:ControlHelp("Enemies within this radius (in units) of a TV when its teleported to recieve condemned progress. (Default : 1200)")

		panel:NumSlider( "TV Cond Add", "dbd_onryo_tvtakeadd", 0, 100,0 )
		panel:ControlHelp("How much condemned a player gets after retreiving a tape from a tv. (Default : 25)")

		panel:NumSlider( "TV Cond Remove", "dbd_onryo_tvtakeremove", 0, 100,0 )
		panel:ControlHelp("How much condemned a player loses after inserting a tape into a tv. (Default : 75)")


 
		panel:CheckBox( "Random Cosmetics","dbd_onryo_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:NumSlider( "Head Cosmetic", "dbd_onryo_head", 1, 2, 0 )
		panel:ControlHelp("What head cosmetic should they have")
		
		panel:NumSlider( "Body Cosmetic", "dbd_onryo_body", 1, 2, 0 )		
		panel:ControlHelp("What body cosmetic should they have")

		panel:Help(" ")		

		panel:ColorPicker( "Inexplorable Stare Light Color", "dbd_onryo_lightcolor_r","dbd_onryo_lightcolor_g", "dbd_onryo_lightcolor_b" )

		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Weapon model ----------			")
		
		panel:ColorPicker( "Onryo Weapon Color", "dbd_onryo_wepcolor_r","dbd_onryo_wepcolor_g", "dbd_onryo_wepcolor_b" )

	local DBDWeaponMenu = vgui.Create("DFrame", panel)
	DBDWeaponMenu:SetVisible(true)
	DBDWeaponMenu:SetDraggable(false)
	DBDWeaponMenu:ShowCloseButton(false)
	DBDWeaponMenu:SetBackgroundBlur(false)
	DBDWeaponMenu:SetDeleteOnClose(false)  
	DBDWeaponMenu:SetPos(bottompos)
	DBDWeaponMenu:SetSize(250,250) 
	DBDWeaponMenu:SetTitle("Weapon Preview")
	
	local bottompos = panel:AddItem(DBDWeaponMenu)
	
	local  DBDWeaponMenuScroll = vgui.Create( "DScrollPanel", DBDWeaponMenu )
	DBDWeaponMenuScroll:Dock( FILL )
	 
	local  DBDWeaponMenuList = vgui.Create( "DIconLayout", DBDWeaponMenuScroll )
	DBDWeaponMenuList:Dock( FILL ) 

		local mdl = vgui.Create( "DModelPanel", DBDWeaponMenuList )

		mdl:SetSize(250,250)
		mdl:SetModel("models/dbd/wepmodels/onryo_wep.mdl")
		
		local headpos = mdl.Entity:GetPos()
		mdl:SetLookAt(headpos)
		mdl:SetCamPos(headpos-Vector(-12, 0, 0))
		
function mdl:LayoutEntity(ent)
		local colr = LocalPlayer():GetInfo( "dbd_onryo_wepcolor_r" )
		local colg = LocalPlayer():GetInfo( "dbd_onryo_wepcolor_g" )
		local colb = LocalPlayer():GetInfo( "dbd_onryo_wepcolor_b" )
	mdl:SetColor(Color(colr,colg,colb,255))		
	return
end
	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



hook.Add( "HUDPaint", "DBDOnryo_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdonryo")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdonryo = true, npc_drg_dbdonryoteam = true}
	if bottbl[bot:GetClass()] then
	
	local mouse2 = input.LookupBinding( "+attack2" )	
	
	local demanifested = bot:GetNWBool('DBDOnryo_Demanifested',false)
	local charging = bot:GetNWBool('DBDOnryo_Charging',false)
	local manifestcd = bot:GetNWInt('DBDOnryo_ManifestCD',0)
	local chargetime = bot:GetNWInt('DBDOnryo_ChargeTime',0)
	local dispcd = bot:GetNWInt('DBDOnryo_DispCD',0)
	local tv = bot:GetNWEntity('DBDOnryo_TargettedTV',nil)
	local chargeMax = bot:GetNWInt('DBDOnryo_ChargeDur',0)
	local chargevalue = math.Clamp((chargeMax > 0) and (chargetime / chargeMax) or 0, 0, 1)

	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/power_icon"))
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	------------------- Button Binding ----------------------------------------------	

	if CurTime() > dispcd then
	
		local num = 0.06
		local num2 = -0.1
		
		if IsValid(tv) then
			num = 0.26
			num2 = 0.1
		end
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	
		if demanifested == true then
		surface.DrawText( "Manifest") 
		else
		surface.DrawText( "Demanifest") 
		end
	
	
	end
	

	
	------------------- Progress Bar ----------------------------------------------		

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2, boxW*1, boxH*0.2 )	

	if charging == true then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.49 + boxW * 0.009, scrh / 1.25 - boxH / 2, boxW*DBD_SmoothedProgress("onryo_manifest_charge", chargevalue), boxH*0.18 )	
	end
	
	------------------- Enemy Condemned Status ----------------------------------------------	
	local enemy = bot:GetNWEntity('DBDOnryo_TargettedEnemy',nil)
	if IsValid(enemy) and bot:GetNWInt('DBDOnryo_PosEnemRel',4) == 1 then
			local pos = enemy:GetPos() + enemy:GetUp()*45
			pos = pos:ToScreen()
	
			if enemy:IsPlayer() then
			surface.SetTextPos(pos.x - 15,pos.y)
			surface.DrawText( enemy:Name())
			surface.SetTextPos(pos.x - 50,pos.y + 10)
			surface.DrawText( "Condemned Progress".." - "..enemy:GetNWInt('DBDOnryo_CondemnedProgress',0))
			else
			surface.SetTextPos(pos.x - 25,pos.y)
			surface.DrawText( enemy:GetClass().." - "..enemy:EntIndex())
			surface.SetTextPos(pos.x - 50,pos.y + 10)
			surface.DrawText( "Condemned Progress".." - "..enemy:GetNWInt('DBDOnryo_CondemnedProgress',0))
			end
	
		if enemy:GetNWInt('DBDOnryo_CondemnedProgress',0) == 100 then
					---=== Button ===---
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdshared_icon"))
	
	
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.25, scrh / 1.205 - boxH / 1, boxW*0.1, boxH*0.45 )
	
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.25, scrh / 1.139 - boxH / 1, boxW*0.1, boxH*0.45 )
	
		surface.SetTextPos(scrw / 2.27, scrh / 1.35, boxW*0.12, boxH*0.5  ) 
		surface.DrawText( "Stare",true) 

		surface.SetTextPos( scrw / 2 + boxW *-0.21, scrh / 1.12 - boxH / 1, boxW*0.12, boxH*0.5 ) 
		surface.DrawText( input.LookupBinding( "+reload" ):upper(),true) 
		end
	
	end	
	
	------------------- TV Select Icon ----------------------------------------------	
	
	if demanifested == true and IsValid(tv) and tv:GetNWBool('DBDTV_TurnedOn',false) == true then
		
		local pos = tv:GetPos() + tv:GetUp()*45 + tv:GetForward()*5
		pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/selection_arrow"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 4,pos.y -4,12,12)
	
	
				---=== Button ===---
	local r1 = -0.15
	local r2 = -0.33
	
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *r1, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Teleport",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *r2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
	
	end
	
	end
	end
end )

hook.Add( "HUDPaint", "DBDOnryo_CondemnedStatusIcon", function()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local ply = LocalPlayer()
	local prog = ply:GetNWInt('DBDOnryo_CondemnedProgress',0)
	local hastape = ply:GetNWBool('DBDOnryo_HasTape',false)
	if prog != 0 then

	surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/condemned_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *1.80, scrh / 1.45 - boxH / 2, boxW*0.125, boxH*0.45 )

	surface.SetFont( "Default" )
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *1.84, scrh / 1.42 - boxH / 2 ) 	
	surface.DrawText( prog,true)

	end

	if hastape == true then
	
		for k,v in pairs(ents.FindByClass("dbdonryo_tv")) do
			
		if v:GetNWBool('DBDTV_TurnedOn',false) == false and CurTime() > v:GetNWInt('DBDTV_TapeCD',0) then
		local pos = v:GetPos() + v:GetUp()*45 + v:GetForward()*5
		pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdonryo/vhs_icon"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 25,pos.y -12,45,45)
	
			end
		
		end 
	end
	
end)

local function GetTVEntsDBD(bot)
	
local tbl = {}
        for k,v in pairs( ents.FindByClass("dbdonryo_tvoutline") ) do
                if v:GetNWBool('DBDTV_TurnedOn',false) == true  then
					table.insert(tbl,v)
                end
			
        end
		table.RemoveByValue(tbl,bot:GetNWEntity('DBDOnryo_TargettedTV',nil))
	return tbl
end

local function GetSelectedTV(bot)
	
local tbl = {}
	table.insert(tbl,bot:GetNWEntity('DBDOnryo_TargettedTV',nil))
	return tbl
end


hook.Add("HUDPaint", "DBDAuras_OnryoTVS", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("dbdonryo_tv")) == nil then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if ply:DrG_IsPossessing()  and ply:DrG_Possessing():GetClass() == "npc_drg_dbdonryo" then

	cam.Start3D()
	local bot = ply:DrG_Possessing()
	local aiming = bot:GetNWBool('DBDSing_Aiming',false)
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")
	local tv = bot:GetNWEntity('DBDOnryo_TargettedTV',nil)
	local demanifested = bot:GetNWBool('DBDOnryo_Demanifested',false)
	

		for k,v in pairs(ents.FindByClass("dbdonryo_tv")) do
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

			if IsValid(tv) and tv == v and demanifested and tv:GetNWBool('DBDTV_TurnedOn',false) == true  then
			
				render.SetColorModulation(255,255,0)

				
			elseif v:GetNWBool('DBDTV_TurnedOn',false) == false then 

				render.SetColorModulation(125,0,0)

			else

					render.SetColorModulation(255,255,255)
			end

				if dist >= 150 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()

	end
end)

CreateConVar( "dbd_pig_aicrouchcd", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_docrouchdistance", 400, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_douncrouchdistance", 800, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_doambushdistance", 350, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_crouchspeedmulti", 0.75, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushspeedmulti", 2.5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushdamageadd", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushtime", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushnoise", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushbleedenemy", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushbleedreps", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushbleedtimeperrep", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_ambushbleeddamage", 5, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_pig_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_pig_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_pig_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_weapon", "models/dbd/wepmodels/pig_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_pig_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD Pig",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingspig", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DPS Killers", "DBDKillerSettings_ThePiggy", "The Pig", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_pig_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_pig_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_pig_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_pig_power")
		panel:ControlHelp("Toggles use of their power")
		
		panel:NumSlider( "(AI) Do Crouch Distance", "dbd_pig_docrouchdistance", 400, 800 )
		panel:ControlHelp("when closer than this distance from her enemy, will crouch. (Default : 400)")
		
		panel:NumSlider( "(AI) Do Uncrouch Distance", "dbd_pig_douncrouchdistance", 600, 1500 )
		panel:ControlHelp("When farther than this distance from her enemy, will uncrouch (Default : 800)")
		
		panel:NumSlider( "(AI) Do Ambush Distance", "dbd_pig_doambushdistance", 250, 400 )
		panel:ControlHelp("When closer than this distance from her enemy, will start the ambush. (Default : 350)")
		
		panel:NumSlider( "(AI) Crouch Cooldown", "dbd_pig_aicrouchcd", 1, 10,0 )
		panel:ControlHelp("She has to wait until this additional cooldown ends before she can crouch (Default : 5)")
		
		panel:NumSlider( "Crouch Speed Multiplier", "dbd_pig_crouchspeedmulti", 0.25, 1 )
		panel:ControlHelp("Multiplies the movement speed by this amount when crouched. (Default : 0.75)")
		
		panel:NumSlider( "Ambush Speed Multiplier", "dbd_pig_ambushspeedmulti", 1, 3 )
		panel:ControlHelp("Multiplies the movement speed by this amount when ambushing. (Default : 2.5)")
		
		panel:NumSlider( "Ambush Damage Add", "dbd_pig_ambushdamageadd", 0, 100,0 )
		panel:ControlHelp("how much extra damage does she deal when ambushing? (Default : 25)")
		
		panel:NumSlider( "Ambush Time", "dbd_pig_ambushtime", 1, 6,0 )
		panel:ControlHelp("How long does the ambush last? (Default : 3)")
		
		panel:CheckBox( "Ambush noise","dbd_pig_ambushnoise")
		panel:ControlHelp("Should the ambush sound play when ambushing?")
		
		panel:Help(" ")
		panel:Help(" ")
		
		panel:CheckBox( "Ambush Deal Bleed Damage","dbd_pig_ambushbleedenemy")
		panel:ControlHelp("Should the enemy bleed when attacked by the ambush?")
		
		panel:NumSlider( "Ambush Bleed Time Per Rep", "dbd_pig_ambushbleedtimeperrep", 1, 10,0 )
		panel:ControlHelp("How long until each bleed rep? (Default : 3)")
		
		panel:NumSlider( "Ambush Bleed Reps", "dbd_pig_ambushbleedreps", 1, 10,0 )
		panel:ControlHelp("How many times does the bleed timer repeat? (Default : 5)")
		
		panel:NumSlider( "Ambush Bleed Damage", "dbd_pig_ambushbleeddamage", 1, 25,0 )
		panel:ControlHelp("How much damage does the bleed damage deal? (Default : 5)") 



		panel:CheckBox( "Random Cosmetics","dbd_pig_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Mask model ----------			")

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
		button1:SetImage( "customicons/dbdpig/pig_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdpig/pig_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdpig/pig_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdpig/pig_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_head 4")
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
		button1:SetImage( "customicons/dbdpig/pig_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdpig/pig_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdpig/pig_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdpig/pig_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_body 4")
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
		button1:SetImage( "wepicons/pig/fk_w01.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_weapon 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/pig/fk_w006.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_weapon 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/pig/fk_w007.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_weapon 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/pig/fk_w008.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_pig_weapon 4")
		end


	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDPig_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdpig")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdpig = true, npc_drg_dbdpigteam = true}
	if bottbl[bot:GetClass()] then
	local crouched = bot:GetNWBool('DBDPig_Crouched',false )
	local ambushing = bot:GetNWBool('DBDPig_Ambushing',false)
	local dispcd = bot:GetNWInt('DBDPig_DispCD',0)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdpig/dbdpig_icon")) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )


	----------- Crouch Toggle --------------
	
		local num = 0.06
		local num2 = -0.1
		
	if CurTime() > dispcd then
		
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	if crouched == false then
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Crouch") 
	
	else
	
			num = 0.26
			num2 = 0.1
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	surface.DrawText( "Uncrouch")
	
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Ambush",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
	
	
	end
	
	end
	
	end
	end
end )

CreateConVar( "dbd_cenobite_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_speed", 322,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_cenobite_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_cenobite_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_chainstrikecd", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_chainstrikechainamnt", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_mainchaindamage", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_smallchaindamage", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_passivechaindamage", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_passivechaindamagerate", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_pullforce", 250, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_maxchaincharges", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_chainhuntgraceperiod", 25, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_tpchainamnt", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_boxchainamnt", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_weapon", "models/dbd/wepmodels/pinhead_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_head", "models/dbd/heads/pinhead_head1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_cenobite_lament_solvetime", 8, {FCVAR_ARCHIVE, FCVAR_REPLICATED, FCVAR_NOTIFY, FCVAR_USERINFO})

CreateConVar( "dbd_cenobite_boxrenderdist", 1500, {FCVAR_ARCHIVE, FCVAR_REPLICATED, FCVAR_NOTIFY, FCVAR_USERINFO})

CreateConVar( "dbd_cenobite_lamentdetectdist", 1500, {FCVAR_ARCHIVE, FCVAR_REPLICATED, FCVAR_NOTIFY, FCVAR_USERINFO})

-----------------------------------------
hook.Add("Initialize","DBD Cenobite",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingspinhead", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Control Killers", "DBDKillerSettings_ThePinhead", "The Cenobite", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_cenobite_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_cenobite_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_cenobite_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_cenobite_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Chain Strike Cooldown", "dbd_cenobite_chainstrikecd", 2, 10,0 )
		panel:ControlHelp("Range Attack Cooldown. (Default : 6)")
		
		panel:NumSlider( "Strike Spawn Amnt", "dbd_cenobite_chainstrikechainamnt", 0, 6,0 )
		panel:ControlHelp("How many chains spawn on the victim when hit. (Default : 3)")
	
		panel:NumSlider( "Teleport Chain Spawn Amount", "dbd_cenobite_tpchainamnt", 1, 6,0 )
		panel:ControlHelp("How many chains spawn when the Cenobite teleports (Default : 3)")	
		
		panel:NumSlider( "Box Chain Spawn Amount", "dbd_cenobite_boxchainamnt", 1, 6,0 )
		panel:ControlHelp("How many chains spawn per enemy when the Cenobite picks up the Lament Config (Default : 3)")	
		
		panel:NumSlider( "Chain Strike Damage.", "dbd_cenobite_mainchaindamage", 0, 30,0 )
		panel:ControlHelp("How much damage the chain strike deals on impact. (Default : 10)")
		
		panel:NumSlider( "Chain Damage", "dbd_cenobite_smallchaindamage", 0, 5,0 )
		panel:ControlHelp("How much damage the chains deal on impact. (Default : 2)")
		
		panel:NumSlider( "Chain Passive Damage", "dbd_cenobite_passivechaindamage", 0, 5,0 )
		panel:ControlHelp("How much damage attached chains deal over time. (Default : 1)")
		
		panel:NumSlider( "Chain Passive Damage Rate", "dbd_cenobite_passivechaindamagerate", 1, 2 )
		panel:ControlHelp("Passive chain damage rate. (Default : 2)")
		
		panel:NumSlider( "Chain Pull Force", "dbd_cenobite_pullforce", 0, 750,0 )
		panel:ControlHelp("The pull force of the chains when attached to a victim. (Default : 250)")
		
		panel:NumSlider( "Chain Hunt Grace Period", "dbd_cenobite_chainhuntgraceperiod", 5, 60,0 )
		panel:ControlHelp("How long it takes before chain hunt activates or gains a tier. (Default : 25)")


		
	--------- Head Menu ----------------
	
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
	
	local bottomposhead = panel:AddItem(DBDHeadMenu)
	
	local  DBDHeadMenuScroll = vgui.Create( "DScrollPanel", DBDHeadMenu )
	DBDHeadMenuScroll:Dock( FILL )
	 
	local  DBDHeadMenuList = vgui.Create( "DIconLayout", DBDHeadMenuScroll )
	DBDHeadMenuList:Dock( FILL ) 
	DBDHeadMenuList:SetSpaceY( 10 ) 
	DBDHeadMenuList:SetSpaceX( 10 )

		local buttonhead1 = vgui.Create( "DImageButton", DBDHeadMenuList )
		buttonhead1:SetSize(70,70)
		buttonhead1:SetImage( "headicons/cenobite/cenobite_head1.png" ) 
		buttonhead1.DoClick = function()
			LocalPlayer():ConCommand("dbd_cenobite_head models/dbd/heads/pinhead_head1.mdl")
		end
		
		local buttonhead2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		buttonhead2:SetSize(70,70)
		buttonhead2:SetImage( "headicons/cenobite/cenobite_head2.png" ) 
		buttonhead2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cenobite_head models/dbd/heads/chatter_head1.mdl")
		end
	
	--------- Weapon Menu ----------------
	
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
		button1:SetImage( "wepicons/cenobite/cenobite_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_cenobite_weapon models/dbd/wepmodels/pinhead_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/cenobite/cenobite_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_cenobite_weapon models/dbd/wepmodels/pinhead_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/cenobite/cenobite_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_cenobite_weapon models/dbd/wepmodels/pinhead_wep3.mdl")
		end


	end )
end )

local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDCenobite_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdcenobite")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local pathkeys = "overlays/dbdshared/keys/"
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdcenobite = true, npc_drg_dbdcenobiteteam = true}
	if bottbl[bot:GetClass()] then
	local aiming = bot:GetNWBool('DBDCen_Aiming',false)
	local channeling = bot:GetNWBool('DBDCen_Channeling',false)
	local stat = bot:GetNWBool('DBDCen_Chainhuntstat',false)
	local aimcd = bot:GetNWInt('DBDCen_AimCD',false)
	local dispcd = bot:GetNWInt('DBDCen_DispCD',0)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdcenobite/cenobite_powericon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )
	
	if stat == true then
	
	local num = 0.0
	local tier = bot:GetNWInt('DBDCen_ChainTier',1)
	for count = 1, tier, 1 do
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdcenobite/cenobite_tally"))
	surface.DrawTexturedRect( scrw / 2 + boxW *-num - 790, scrh / 1.158 - boxH / 2, boxW*0.08, boxH*0.32 )
	
	num = num + 0.04

	end
	end
	
	
	-------- Channel Gateway --------

	if CurTime() > dispcd then
	
	if channeling == false then
		
		local bind = "+attack2"
		local textpos = 0.065 
		local bindpos = -0.1
		local text = "Aim Gateway"
		
		for k,v in pairs(ents.FindByClass("cenobite_lamentspawn")) do
		if bot:GetPos():Distance(v:GetPos()) < 75 and aiming == false then
			bindpos = 0.065
			textpos = 0.225

		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )

		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText("Pickup")

		end

		end
		
		
		if aiming == true then
		bind = "+attack"
		text = "Summon Gateway"
		end
		
		if aimcd != 0 then
		text = aimcd
		end
		
		surface.SetTexture(DBDIcon(pathkeys..BindD(bind))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *bindpos, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *textpos, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText(text)
		
		
	else
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText("Cancel")
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+attack"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.01, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
		surface.SetFont( "HudSelectionText" ) 
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *0.15, scrh / 1.18 - boxH / 2 ) 
		surface.DrawText("Attack")
		
	end
	
	
	
	
	
	end
	

	
	-------- Gateway Waypoint --------
	if aiming == true then
	local pos = bot:GetNWVector('DBDCen_GatewayPos',Vector(0,0,0))
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdcenobite/cenobite_powericon"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 16,pos.y -75,36,36)
	surface.DrawTexturedRect(pos.x,pos.y,5,5)
	
	-------- Increase/Decrease gateway spawn dist --------
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.48, scrh / 1.04 + scrh * 0.04 - boxH / 0.9 ) 
	surface.DrawText( "Increase",true)	

	surface.SetTexture(DBDIcon(pathkeys..BindD("+speed"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.59, scrh / 1.125 + scrh * 0.04 - boxH / 2, boxW*0.1, boxH*0.4 )
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.48, scrh / 1.0 + scrh * 0.04 - boxH / 0.9 ) 
	surface.DrawText( "Decrease",true)	
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.59, scrh / 1.072 + scrh * 0.04 - boxH / 2, boxW*0.08, boxH*0.32 )
	
	surface.SetTextPos( scrw * 0.475 + boxW *-1.58, scrh / 1.15 + scrh * 0.04 - boxH / 2 )
	surface.DrawText( "Distance : "..bot:GetNWInt('DBDCen_PowerRange',0),true)	
	
	
	
	----------- cancel gateway --------
	


	else


	end	
	
	if aiming == false and bot:GetNWBool('DBDCen_Channeling',false) == false and bot:GetNWBool('DBDCen_Teleporting',false) == false then
	
	for k,v in pairs(player.GetAll()) do

	if v:GetNWBool('DBDCen_Solving',false) == true || v:GetNWBool('DBDCen_Revealed',false) == true then


	----------- Killer Instinct ------------
	local pos = v:GetPos()
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdcenobite/lament_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 60,pos.y -100,125,125)
	
	----------- Controls ------------	
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.48, scrh / 1.0 + scrh * 0.04 - boxH / 0.9 ) 
	surface.DrawText( "Teleport",true)	
	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+duck"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.59, scrh / 1.072 + scrh * 0.04 - boxH / 2, boxW*0.08, boxH*0.32 )
		
	end
	end
	end
	
	if bot:GetNWBool('DBDCen_Opening',false) == true then --- make sure this is only being called when the reveal waypoints should be shown just in case theres a lot of npcs.
	
	for k,v in pairs(ents.FindByClass("npc_*")) do

	if v:GetNWBool('DBDCen_Revealed',false) == true then


	----------- Killer Instinct ------------
	local pos = v:GetPos()
	pos = pos:ToScreen()
	surface.SetTexture(surface.GetTextureID("overlays/dbdcenobite/lament_instinct"))
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 60,pos.y -100,125,125)
	
	end
	end
	end
	
	end
	end
	
end )
---------------- Lament Config ------------------------------------------
hook.Add( "HUDPaint", "DBDCen_LamentConfigItem", function()
	
	local ply = LocalPlayer()
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)

	if IsValid(ply:GetActiveWeapon()) and ply:GetActiveWeapon():GetClass() == "weapon_dbdlamentconfig" then

	local base = ply:GetNWInt('DBDCen_MaxSolveCharges',0)
	local charges = ply:GetNWInt('DBDCen_SolveCharges',0)
	local value = DBD_SmoothedProgress("cenobite_lament", charges/base)

	------------------- Progress Bar ----------------------------------------------	
	
	if ply:GetNWBool('DBDCen_Solving',false) == true then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.15 - boxH / 2.6, boxW*1, boxH*0.2 )

	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.15 - boxH / 2.6, boxW*1*value, boxH*0.2 )	
	
	end
	end

end )

hook.Add("HUDPaint", "DBDAuras_LamentConfig", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("cenobite_lamentspawn")) == nil then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1

	cam.Start3D()
	local bot = ply:DrG_Possessing()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("cenobite_lamentspawn")) do
			local ppos = ply:GetPos() + ply:GetForward()*-25
			local dist = ppos:Distance(v:GetPos())
			local dadd = 0
			local activated = v:GetNWBool('DBDDrone_Activated',false)
			local detectamnt = 1000

			if ply:DrG_IsPossessing() then detectamnt = 2500 end

			if dist >= 400 then
			
			dadd = math.max(0.0,math.min(1,(dist*0.0002050)))
			
			elseif dist >= 200 then dadd = math.max(0.0,math.min(1,(dist*0.0002550)))
			
			else dadd = math.max(0.0,math.min(0.5,(dist*0.0001225)))
				
			end
					render.SetColorModulation(125,125,0)

				if dist >= 150 and dist <= detectamnt then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()
end)

CreateConVar( "dbd_plague_viledamage", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_corruptdamage", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_searchradius", 1250, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_corruptduration", 30, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_initfountaincorrupttime", 6, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_fountaincorrupttime", 15, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_power", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_speed", 308,{FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_plague_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO }) 

CreateConVar( "dbd_plague_spotduration", 20, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_plague_wipelimit", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_plague_team", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_plague_fountainpopulatoramnt", 10, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_plague_climb", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO })

CreateConVar( "dbd_plague_head", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_body", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_weapon", "models/dbd/wepmodels/plague_wep1.mdl", {FCVAR_ARCHIVE, FCVAR_USERINFO} )

CreateConVar( "dbd_plague_randomc", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBD plague",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsplague", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "Ranged Killers", "DBDKillerSettings_TheCovid", "The Plague", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- General settings ----------			")
		
		panel:NumSlider( "Damage", "dbd_plague_damage", 1, 1000 )
		panel:ControlHelp("Sets their Melee Damage to this amount (Default : 50)")

		panel:NumSlider( "Move Speed", "dbd_plague_speed", 50, 1000 )
		panel:ControlHelp("Sets their Movement speed to this amount (Default : 300)")

		panel:CheckBox("Teamed", "dbd_plague_team")
		panel:ControlHelp("Toggles whether they are teamed with other teamed DBD Nextbots")

		panel:NumSlider( "Fountain Populator Amount", "dbd_plague_fountainpopulatoramnt", 1, 20,0 )
		panel:ControlHelp("How many fountains get spawned when using the populator (Default : 10)")

		panel:Help(" ")
		panel:Help("			---------- Power settings ----------			")
		
		panel:CheckBox( "Use Power","dbd_plague_power")
		panel:ControlHelp("Toggles use of their power")

		panel:NumSlider( "Vile Purge Damage", "dbd_plague_viledamage", 1, 5,0 )
		panel:ControlHelp("How much damage does vile purge deal per hit? (Default : 1)")
		
		panel:NumSlider( "Corrupt Purge Damage", "dbd_plague_corruptdamage", 1, 50,0 )
		panel:ControlHelp("How much damage does corrupt purge deal per hit? (Default : 15)")
		
		panel:NumSlider( "Fountain Search Radius", "dbd_plague_searchradius", 600, 5000,0 )
		panel:ControlHelp("How far can she detect a fountain from? (Default : 1250)")
		
		panel:NumSlider( "Corrupt Duration", "dbd_plague_corruptduration", 10, 100,0 )
		panel:ControlHelp("How long does corrupt purge last? (Default : 30)")
		
		panel:NumSlider( "Initial Fountain Corrupt Time", "dbd_plague_initfountaincorrupttime", 1, 30,0 )
		panel:ControlHelp("How long does take for a fountain to corrupt when first spawned. (Default : 6)")
		
		panel:NumSlider( "Fountain Recorrupt Time", "dbd_plague_fountaincorrupttime", 1, 20,0 )
		panel:ControlHelp("How long does take for a fountain to become recorrupted after being used. (Default : 15)")

		panel:CheckBox( "Random Cosmetics","dbd_plague_randomc")
		panel:ControlHelp("Should they have random cosmetics")
		
		panel:Help(" ")
		panel:Help(" ")
		panel:Help("			---------- Mask model ----------			")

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
		button1:SetImage( "customicons/dbdplague/plague_head1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_head 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdplague/plague_head2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_head 2")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdplague/plague_head3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_head 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDHeadMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdplague/plague_head4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_head 4")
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
		button1:SetImage( "customicons/dbdplague/plague_Body1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_body 1")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "customicons/dbdplague/plague_Body2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_body 2")
		end

		local button3 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "customicons/dbdplague/plague_Body3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_body 3")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDBodyMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "customicons/dbdplague/plague_Body4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_body 4")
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
		button1:SetImage( "wepicons/plague/plague_wep1.png" ) 
		button1.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep1.mdl")
		end
		
		local button2 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button2:SetSize(70,70)
		button2:SetImage( "wepicons/plague/plague_wep2.png" ) 
		button2.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep2.mdl")
		end
		
		local button3 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button3:SetSize(70,70)
		button3:SetImage( "wepicons/plague/plague_wep3.png" ) 
		button3.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep3.mdl")
		end
		
		local button4 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button4:SetSize(70,70)
		button4:SetImage( "wepicons/plague/plague_wep4.png" ) 
		button4.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep4.mdl")
		end
		
		local button5 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button5:SetSize(70,70)
		button5:SetImage( "wepicons/plague/plague_wep5.png" ) 
		button5.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep5.mdl")
		end
		
		local button6 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button6:SetSize(70,70)
		button6:SetImage( "wepicons/plague/plague_wep6.png" ) 
		button6.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep6.mdl")
		end
		
		local button7 = vgui.Create( "DImageButton", DBDWeaponMenuList )
		button7:SetSize(70,70)
		button7:SetImage( "wepicons/plague/plague_wep7.png" ) 
		button7.DoClick = function()
			LocalPlayer():ConCommand("dbd_plague_weapon models/dbd/wepmodels/plague_wep7.mdl")
		end

	end )
end )


local function DBDIcon(text) --------- make code look somewhat cleaner lol
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end


hook.Add( "HUDPaint", "DBDPlague_PossessorPowerStuff", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbdplague")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	local pathkeys = "overlays/dbdshared/keys/"
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdplague = true, npc_drg_dbdplagueteam = true}
	if bottbl[bot:GetClass()] then
	local charges = bot:GetNWInt('DBDPlague_VomitCharges',0)
	local maxcharges = bot:GetNWInt('DBDPlague_MaxVomitCharges',0)
	local value = DBD_SmoothedProgress("plague_vomit", charges/maxcharges)
	local dispcd = bot:GetNWInt('DBDPlague_DispCD',0)
	local aiming =  bot:GetNWBool('DBDPlague_Aiming',false)
	local corrupt = bot:GetNWBool('DBDPlague_Corrupt',false)
	local vomiting = bot:GetNWBool('DBDPlague_Vomiting',false)
	local purgetime = bot:GetNWInt('DBDPlague_PurgeTime',0)
	------------------- Power Icon ----------------------------------------------
	surface.SetTexture(surface.GetTextureID("overlays/dbdplague/dbdplague_icon"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.SetDrawColor(Color(255,255,255,70))
	surface.DrawTexturedRect( scrw * 0.475 + boxW *-1.8, scrh / 1.13 + scrh * 0.04 - boxH / 2, boxW*0.2, boxH*0.8 )


	-------------- Power Bar -------------------------------------------------------
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5, scrh / 1.25 - boxH / 2.6, boxW*1, boxH*0.2 )
	
	
	if bot:GetNWBool('DBDPlague_Vomiting',false) == true || bot:GetNWBool('DBDPlague_Aiming',false) == true then

	if bot:GetNWBool('DBDPlague_Aiming',false) == true then
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	else
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
	surface.SetDrawColor( Color(255, 255, 255, 255) )
	end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.5 + boxW * 0.009, scrh / 1.25 - boxH / 2.6, boxW*value, boxH*0.2 )	
	end
	

	
	
	
	
	
	
	------------------- Button Binding ----------------------------------------------	
	
	local num = 0.06
	local num2 = -0.1

	if CurTime() > dispcd and vomiting == false and aiming == false then
	
	if corrupt == true then
	
	surface.SetFont( "HudNumbers" ) 
	surface.SetTextColor( col.r, col.g, col.b, 70 )
	surface.SetTextPos( scrw * 0.475 + boxW *-1.632, scrh / 1.17 + scrh * 0.04 - boxH / 2 ) 
	surface.DrawText( purgetime,true)	
	surface.SetFont( "HudSelectionText" )
	
	else
	
	
		------------------- Fountain Icons ----------------------------------------------		
		for k,v in pairs(ents.FindByClass("plague_fountaindbd")) do
		if v:GetNWBool('DBDFountain_Corrupted',false) == true then
		if bot:GetPos():Distance(v:GetPos()) > 500 then
		local pos = v:GetPos() + v:GetUp()*25
		pos = pos:ToScreen()
		surface.SetTexture(surface.GetTextureID("overlays/dbdplague/dbdplague_icon"))
		surface.SetDrawColor(0,0,0,200)
		surface.DrawTexturedRect(pos.x - 4,pos.y -4,24,24)
		elseif bot:GetPos():Distance(v:GetPos()) < 100 then
		num = 0.26
		num2 = 0.1
		
		surface.SetTextColor( col.r, col.g, col.b )
		surface.SetTextPos( scrw / 2 + boxW *-0.15, scrh / 1.17 - boxH / 2 ) 
		surface.DrawText( "Use Fountain",true)
	
		surface.SetTexture(DBDIcon(pathkeys..BindD("+reload"))) 
	
		surface.SetDrawColor( Color(255,0,0,128) ) 
		surface.DrawTexturedRect( scrw / 2 + boxW *-0.33, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )	
		

		end 
		end
		end
		end		

	
	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack2"))) 
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *num2, scrh / 1.2 - boxH / 2, boxW*0.15, boxH*0.5 )
	
	surface.SetFont( "HudSelectionText" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *num, scrh / 1.18 - boxH / 2 ) 
	
	if corrupt == true then
	surface.DrawText( "Corrupt Purge") 
	else
	surface.DrawText( "Vile Purge") 
	end
	
	
	

	
	end

	end
	end
end )

hook.Add("HUDPaint", "DBDAuras_PlagueFountains", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("plague_fountaindbd")) == nil then return end

	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	if ply:DrG_IsPossessing() and ply:DrG_Possessing():GetClass() == "npc_drg_dbdplague" then

	cam.Start3D()
	local bot = ply:DrG_Possessing()
	local aura_mat = Material("models/dbd/shared/DBD_AuraWhite")

		for k,v in pairs(ents.FindByClass("plague_fountaindbd")) do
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

			if v:GetNWBool('DBDFountain_Corrupted',false) == false  then
			
				render.SetColorModulation(255,0,0)

			else

					render.SetColorModulation(255,255,255)
			end

				if dist >= 150 then 
				
				render.SetBlend(dadd)
				render.ModelMaterialOverride(aura_mat)
				v:DrawModel()
			end
		end
	cam.End3D()

	end
end)