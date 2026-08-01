CreateConVar( "dbd_nb_enablehealth", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )
CreateConVar( "dbd_nb_enabledoorhelper", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO} )
CreateConVar( "dbdnb_lockercorner", 4, {FCVAR_ARCHIVE, FCVAR_USERINFO} )
CreateConVar( "dbdnb_lockermindist", 80, {FCVAR_ARCHIVE, FCVAR_USERINFO} )

-----------------------------------------
hook.Add("Initialize","DBDNextbot_Helpers",function()
-----------------------------------------
end)

hook.Add( "PopulateToolMenu", "CustomMenuSettingsDBDHelper", function()
	spawnmenu.AddToolMenuOption( "DBD Nextbots", "DBD Helpers", "Custom_Menu", "#Settings", "", "", function( panel )

		panel:ClearControls()

		panel:Help(" ")
		panel:Help("			---------- Health Bar ----------			")
		
		panel:CheckBox( "Enable Bar","dbd_nb_enablehealth")
		panel:ControlHelp("Toggle Health Bar Display")
		
		panel:Help(" ")
		panel:Help("			---------- Door Helper ----------			")
		
		panel:CheckBox( "Enable Display","dbd_nb_enabledoorhelper")
		panel:ControlHelp("Toggle Door Bind Display")
		
		panel:Help(" ")
		panel:Help("			---------- Locker Populator options ----------			")
		
		panel:NumSlider( "Maximum Nav Corner Count", "dbdnb_lockercorner", 1, 4,0 )
		panel:ControlHelp("How many lockers can spawn in each corner of an area (maximum of 4 per area)  (Default : 4)")
		
		panel:NumSlider( "Locker Minimum Distance", "dbdnb_lockermindist", 80, 800,0 )
		panel:ControlHelp("Only one locker within this distance(in units) of each other (Default : 80)")
		
	end )
end )

local function DBDIcon(text)
	return surface.GetTextureID(text)
end
local function BindD(bind) --------- also to make code look cleaner
	return input.LookupBinding(bind)
end



--------------------------- General ---------------------------
hook.Add( "HUDPaint", "DBDNextbot_Helpers", function()
	local ply = LocalPlayer()  

	if next(ents.FindByClass("npc_drg_dbd*")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local scrw,scrh = ScrW(), ScrH() 
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local class = bot:GetClass()
	local healthenabled = ply:GetInfoNum("dbd_nb_enablehealth",1)
	local doorenabled = ply:GetInfoNum("dbd_nb_enabledoorhelper",1)
	local pathkeys = "overlays/dbdshared/keys/"

	if string.find( class, "npc_drg_dbd" ) then

	------------ Health Bar ---------------------
	if healthenabled == 1 then 
	
	surface.SetTexture(DBDIcon("overlays/dbdshared/hp"))
	surface.SetDrawColor( Color(255,255,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-1.925, scrh / 1.04 - boxH / 1, boxW*0.12, boxH*0.5 )



	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_base"))
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-1.95, scrh / 1.05 - boxH / 2.6, boxW*0.75, boxH*0.2 )
	
	local maxhealth = bot:GetMaxHealth()
	local health = bot:Health()
	local value = health/maxhealth
	
		if health <= maxhealth*0.4 then 
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_red"))
		else
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/progbar_bar"))
		end
	
	surface.SetDrawColor( Color(255,0,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-1.95, scrh / 1.05 - boxH / 2.6, boxW*value*0.75, boxH*0.2 )

	end
	
	------------ Door Bind ---------------------
	if doorenabled == 1 then
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	
	if input.LookupBinding( "+jump") == nil then
	
	surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdshared_icon"))
	surface.SetDrawColor( Color(255,255,0,128) ) 
	surface.DrawTexturedRect( scrw / 2 + boxW *-0.88, scrh / 1.04 - boxH / 1, boxW*0.2, boxH*0.75 )	
	
	surface.SetFont( "Default" ) 
	surface.SetTextColor( col.r, col.g, col.b )
	surface.SetTextPos( scrw / 2 + boxW *-0.85, scrh / 1.03 - boxH / 1, boxW*0.12, boxH*0.5 ) 
	surface.DrawText( "Bind your",true)
	
	surface.SetTextPos( scrw / 2 + boxW *-0.89, scrh / 1.015 - boxH / 1, boxW*0.12, boxH*0.5 ) 
	surface.DrawText( "Jump Key",true)

	surface.SetTextPos( scrw / 2 + boxW *-0.87, scrh / 1.00 - boxH / 1, boxW*0.12, boxH*0.5 ) 
	surface.DrawText( "To Kick Locked Doors",true)
	end
	
	local door = bot:GetNWEntity('DBDNB_DoorEntity',nil)
	local kicking = bot:GetNWBool('DBDNB_Kicking',false)
	
	if IsValid(door) and door != "NONE" and kicking == false then
	local pos = door:WorldSpaceCenter() + Vector(0,0,10)
	pos = pos:ToScreen()

		if input.LookupBinding( "+jump") == nil then
		surface.SetTexture(surface.GetTextureID("overlays/dbdshared/dbdshared_icon"))
		else 
		surface.SetTexture(DBDIcon(pathkeys..BindD("+jump")))
		end
	
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 75,pos.y -4,175,75)
	end
	
	end  
	end
	end
end )

local hide = { 
	["CHudHealth"] = true,
	["CHudBattery"] = true
}

hook.Add( "HUDShouldDraw", "DBDNB_HideHUDPos", function( name )
		local ply = LocalPlayer()
		if not isfunction(ply.DrG_IsPossessing) then return end
		
	if ( hide[ name ] ) and ply:DrG_IsPossessing() and ply:DrG_Possessing():GetNWBool('DBD_IsNextbot',false) == true then
		return false
	end
end )

hook.Add( "HUDPaint", "DBDDrGKiller_MoriDisplay", function()
	local ply = LocalPlayer()

	if next(ents.FindByClass("npc_drg_dbd*")) == nil then return end

	if !ply:DrG_Possessing() then return end

	local pathkeys = "overlays/dbdshared/keys/"
	local scrw,scrh = ScrW(), ScrH()
	local boxW,boxH = scrw * .25, scrh * .1
	local col = Color(255,255,255,255)
	if ply:DrG_IsPossessing() then
	local bot = ply:DrG_Possessing()
	local bottbl = {npc_drg_dbdanimatronic = true}
	local moritarget = bot:GetNWEntity('DBDNB_MoriTarget',nil)
	local dispcd = bot:GetNWInt('DBDKiller_DispCD',0)
	if string.find( bot:GetClass(), "npc_drg_dbd" ) and bot:GetNWBool('DBDKiller_HasMori',false) == true and CurTime() > dispcd then
	for k,v in pairs(ents.FindByClass("npc_drg_dbd_s*")) do
	if v:GetNWEntity('DBDMori_Inflictor',nil) == bot and bot:GetPos():Distance(v:GetPos()) <= 75 then
	local pos = v:WorldSpaceCenter() + Vector(0,0,10)
	pos = pos:ToScreen()

	surface.SetTexture(DBDIcon(pathkeys..BindD("+attack")))
	
	surface.SetDrawColor(0,0,0,200)
	surface.DrawTexturedRect(pos.x - 4,pos.y -4,48,48)
	end
	end

	end
	
	end

end) 

hook.Add("PreRender","DBDNB_SetupFPV", function()
	local ply = LocalPlayer()

	if ply:DrG_IsPossessing() then
		local bot = ply:DrG_Possessing()
		local fpvbase = bot:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)
		local infp = bot:GetNWBool('DBDNB_InFirstPerson',false)
		local doingmori = bot:GetNW2Bool('DBDNB_PerformingMori',false)

        for k,v in pairs(ents.FindByClass("prop_dbdfpv")) do
        if v:GetParent() != fpvbase then
        v:SetNoDraw(true)
        end
    end
		if IsValid(fpvbase) then
	
		if infp and !doingmori then

		local cusview = bot:GetNWEntity('DBDNB_CusViewEnt',nil)

		if IsValid(cusview) then
		local attn = fpvbase:LookupAttachment("CamDetails")
		local att = fpvbase:GetAttachment(attn)
		cusview:SetPos(att.Pos)
		cusview:SetAngles(att.Ang)
		ply:SetEyeAngles(att.Ang)
		end
            
        ------- if the fpv model belongs to the possessed bot then unhide ------- 
		for k,v in pairs(ents.FindByClass("prop_dbdfpv")) do
			if v:GetParent() == fpvbase then

        ------- Setup clipping since just setting no draw to true has issues >:( -------
        local normal = bot:GetUp()*50
        local position = normal:Dot( bot:GetPos() + bot:GetUp()*150 )
        bot:SetRenderClipPlaneEnabled( true )
        bot:SetRenderClipPlane( normal, position )
        bot:SetNoDraw(true)

		for k,v in pairs(bot:GetChildren()) do
		v:SetNoDraw(true)
		end

		v:SetNoDraw(false)
		end
		end

		else

        for k,v in pairs(fpvbase:GetChildren()) do
        v:SetNoDraw(false)
        end
        
        ------- While the player is in third person and the bot doesnt need to be fully hidden, then unhide -------
        
		if bot:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
			bot:SetNoDraw(false)
		end

		for k,wep in pairs(bot:GetChildren()) do
		if wep:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
		wep:SetNoDraw(false)
		end
		end 

        bot:SetRenderClipPlaneEnabled( false )

		for k,v in pairs(ents.FindByClass("prop_dbdfpv")) do
			if v:GetParent() == fpvbase then
			v:SetNoDraw(true)
			end
		end

		end

		else
			
		if bot:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
			bot:SetNoDraw(false)
		end

		for k,v in pairs(bot:GetChildren()) do
		if v:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
		v:SetNoDraw(false)
		end
		end 
		
        bot:SetRenderClipPlaneEnabled( false )
		end

    else

        for k,v in pairs(ents.FindByClass("npc_drg_dbd*")) do

		if v:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
			v:SetNoDraw(false)

		for k,wep in pairs(v:GetChildren()) do
		if wep:GetNW2Bool('DBDNB_IsNoDraw',false) == false then
		wep:SetNoDraw(false)
		end
		end 

		end

        v:SetRenderClipPlaneEnabled( false )
        end
        
        for k,v in pairs(ents.FindByClass("prop_dbdfpv")) do
        v:SetNoDraw(true)
        end

	end

    --- extra check to make sure multiple possessors cant see each others fpv models ---

    if ply:DrG_IsPossessing() then
    local bot = ply:DrG_Possessing()
    local fpvbase = bot:GetNW2Entity('DBDNB_FPVBase_Fnd',nil)
        for k,v in pairs(ents.FindByClass("prop_dbdfpv")) do
            if v:GetParent() != fpvbase then
                v:SetNoDraw(true)
            end
        end
    end


end)




hook.Add("Think", "DBDNB_ForcePlayerCamLookFPV", function() --For specific instances where the player needs to follow an animations angle
    local ply = LocalPlayer()
    local target = ply:GetNWAngle("DBDNB_TargetView")
    
    if target and target ~= Angle(0,0,0) then
        local current = ply:EyeAngles()
        -- LerpAngle(fraction, startAngle, endAngle)
        -- 0.05 is the speed, lower is slower
        local newAng = LerpAngle(0.25, current, target)
        
        ply:SetEyeAngles(newAng)
        
        -- Optional: stop hooking once target is reached to save performance
        if current == target then
            ply:SetNWAngle("TargetView", nil) 
        end
    end
end)
