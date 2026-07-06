AddCSLuaFile()

DEFINE_BASECLASS( "base_gmodentity" )

ENT.Type = "anim"
ENT.PrintName 		= "The Security Door"
ENT.Author 			= "Jmar"
ENT.Purpose 		= "Surveillance and transportation"
ENT.Category		= "Dead by Daylight"
ENT.Spawnable = true
ENT.AdminSpawnable = false

ENT.RenderGroup = RENDERGROUP_TRANSLUCENT

ENT.AutomaticFrameAdvance = true

ENT.RCD = 0
ENT.Group = "B"

ENT.Camera = nil
ENT.CameraView = nil
ENT.TPView = nil
ENT.User = nil
ENT.PBase = nil
ENT.PMerge = nil
ENT.BeingUsed = false
ENT.Viewer = nil
ENT.Traveling = false
ENT.TravelExit = false
ENT.Traveler = nil
ENT.Light = nil
ENT.OldSelCam = nil
ENT.ButtonCD = 0
ENT.WeaponCD = 0

ENT.Killer = nil
ENT.KillerDuration = 0
ENT.TeleportTarget = nil

ENT.RevealCharges = 0
ENT.RevealDrain = 0
ENT.TravelDur = 0

ENT.OldWeps = {}


-------- Sounds -------
ENT.StepSound = nil
ENT.ComputerSound = nil
ENT.FanSound = nil
ENT.DoorOpenSnd = nil
ENT.ScareSnd = nil
ENT.AlertSnd = nil

ENT.SelectSndCD = 0

ENT.SwitchSnd = nil
ENT.SwitchSndCD = 0
ENT.SelectSnd = nil
ENT.CamLoop = nil
ENT.RevealLoop = nil

ENT.ReadyforSelect = true


if SERVER then
    function ENT:Initialize()
        self:SetModel( "models/dbd/structures/securitydoor_base.mdl" )
        self:PhysicsInit( SOLID_NONE )
        self:SetMoveType( 0 )
        self:SetSolid( SOLID_VPHYSICS )

         --------- Camera Model -------------

        self.Camera = ents.Create("prop_dynamic")
        local cam = self.Camera
        local attachn = self:LookupAttachment("joint_SecCamAttach")
        local att = self:GetAttachment(attachn)
        cam:SetPos(att.Pos)
        cam:SetAngles(self:GetAngles())
        cam:SetModel("models/dbd/structures/securitydoor_cam.mdl")
        cam:SetParent(self)
        cam:Spawn()

    ------------- Telport View Ent --------------

     self.TPView = ents.Create("prop_dynamic")
     local tview = self.TPView

     tview:SetModel("models/hunter/blocks/cube025x025x025.mdl")
     tview:SetPos(self:GetPos() + self:GetUp()*65 + self:GetForward()*95)
     local pos = self:GetPos() + self:GetUp()*33
     local tviewpos = tview:GetPos()
     tview:SetAngles((pos - tviewpos):Angle())
     tview:SetParent(self)
    tview:SetRenderMode(RENDERMODE_NONE)
    tview:DrawShadow(false)
     tview:Spawn()

        --------- Camera View -------------

        self.CameraView = ents.Create("prop_dynamic")
        local camv = self.CameraView
        local attachn = self:LookupAttachment("joint_SecCamAttach")
        local att = self:GetAttachment(attachn)
        camv:SetPos(att.Pos + self:GetForward()*25 + self:GetUp()*18)
        camv:SetAngles(self:GetAngles())
        camv:SetModel("models/hunter/blocks/cube025x025x025.mdl")
        camv:SetParent(cam)
        camv:SetRenderMode(RENDERMODE_NONE)
        camv:DrawShadow(false)
        camv:Spawn()

        


         --------- Body Model -------------

        local body = ents.Create("prop_dynamic")
        body:SetPos(self:GetPos())
        body:SetAngles(self:GetAngles())
        body:SetModel("models/dbd/structures/securitydoor_body.mdl")
        body:SetParent(self)
        body:Spawn()
        self:SetNW2Entity('DBDDoor_Body',body)

       self.User = nil

        self:DisablePM()

        self:SpawnLight()

    self.CamLoop = CreateSound( self, "dbd/animatronic/securitydoor/camera_loop.wav" )
	self.CamLoop:SetSoundLevel(80)
	self.CamLoop:PlayEx(0.5,115)
    self.CamLoop:ChangeVolume(0,.5)

    self.RevealLoop = CreateSound( self, "dbd/animatronic/securitydoor/reveal_loop.wav")
	self.RevealLoop:SetSoundLevel(100)
	self.RevealLoop:PlayEx(1,100)
    self.RevealLoop:ChangeVolume(0,.5)


    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:RemoveExcessDoors()
	local mindist = 1250
	local hardcap = 650

    for k,v in ipairs(ents.FindByClass("dbd_securitydoor")) do
        if self:GetPos():Distance(v:GetPos()) <= math.max(10,hardcap) and v != self then
            v:Remove()
        end
    end


    if self.Group == "A" then

	for k,v in ipairs(ents.FindByClass("dbd_securitydoor")) do

		if self:GetPos():Distance(v:GetPos()) <= math.max(10,mindist) then
			local tr = util.TraceLine( {
			start = self:GetPos() + self:GetUp()*100,
			endpos = v:GetPos() + v:GetUp()*5,
			filter = { self }
		} )
			if !tr.HitWorld and v != self then
            
			v:Remove()
           
			end

		end

	end
end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SpawnLight() 
    local brightness = 0.5
    local dist = 111
    local color = Color(44, 44, 125)

	self.Light = ents.Create("light_dynamic")
	self.Light:SetKeyValue("brightness", brightness)
	self.Light:SetKeyValue("distance", dist)
	self.Light:SetLocalPos(self:GetPos() + self:GetForward()*75 + self:GetUp()*33)
	self.Light:SetLocalAngles(self:GetAngles())
	self.Light:Fire("Color", color.r.." "..color.g.." "..color.b) 
	self.Light:SetParent(self)
	self.Light:Spawn()
	self.Light:Activate()
	self.Light:Fire("TurnOn","",6)
	self:DeleteOnRemove(self.Light)
end
------------------------------------------------
function ENT:PlayerSequence(name,ply)

    if IsValid(self.PBase) then self.PBase:Remove() end
    if IsValid(self.PMerge) then self.PMerge:Remove() end

     --------- Animation Base Model -------------
    local attn = self:LookupAttachment("Attach")
    local pattach = self:GetAttachment(attn)

	self.PBase = ents.Create("prop_dynamic")
	local base = self.PBase
	base:SetModel("models/dbd/animatronic_playergestures.mdl")
	base:SetParent(self)
	base:SetPos(pattach.Pos)
    base:SetAngles(self:GetAngles() + Angle(0,200,0))
	base:SetRenderMode(RENDERMODE_NONE)
	base:DrawShadow(false)
    base:Spawn()
       
     --------- Animation Merge Model -------------
	self.PMerge = ents.Create("prop_dynamic")
	local merged = self.PMerge
    
    merged:SetModel("models/dbd/animatronic_playergestures.mdl")
	merged:SetParent(self.PBase)
	merged:AddEffects(EF_BONEMERGE)
	merged:SetPos(self.PBase:GetPos())


        local base = self.PBase
        base:ResetSequenceInfo()
        base:SetSequence(name)
        base:SetCycle( 1 )

    if ply then self:SetupPlayerModel(ply) end

end
------------------------------------------------
function ENT:KillerEnter(ent)
    self.ButtonCD = CurTime() + 3
    self:ResetSequence("Enter_Killer")
    self:SetSequence("Enter_Killer")
    timer.Simple(0.5,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",80,math.random(90,110)) end end)
    timer.Simple(1.8,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_close.mp3",80,math.random(90,110)) end end)
end
------------------------------------------------
function ENT:EnableKiller(ent)
    if IsValid(ent) then
    local mdl = ent:GetModel() or "models/dbd/animatronic_ref.mdl"
    local wepmdl = ent.WeaponEnt:GetModel() or "models/dbd/wepmodels/animatronic_wep1.mdl"
    self.Killer = ent
    self.KillerDuration = CurTime() + 8
    end
end
------------------------------------------------
function ENT:DisableKiller()
    if IsValid(self.Killer) and CurTime() > self.KillerDuration then
        self.ButtonCD = CurTime() + 3.5
        
        self.Killer = nil
        self.KillerDuration = CurTime() + 3.5
    end
end
------------------------------------------------
function ENT:KillerExit(ent)
    if self.BeingUsed and IsValid(self.User) and self.User:GetNWBool('DBDPlayer_InitiatingTP',false) == false and self.User:GetNWBool('DBDPlayer_TravelingOffice',false) == false then
        self:ExitMainCam(self.User,false)
    end



    self.BeingUsed = false
    self.ButtonCD = CurTime() + 2
    self:ResetSequence("Exit_Killer")
    self:SetSequence("Exit_Killer")
    self:EmitSound("dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",80,math.random(90,110))
    timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_close.mp3",80,math.random(90,110)) end end)

    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.User == ent and v.User:GetNWBool('DBDPlayer_InitiatingTP',false) == false and v.User:GetNWBool('DBDPlayer_TravelingOffice',false) == false then
            v.User = nil
            v.BeingUsed = false
        end
    end
end
------------------------------------------------
function ENT:Use(activator)
    if CurTime() > self.ButtonCD and !IsValid(self.User) and activator:GetNWBool('DBDPlayer_UsingCam',false) == false and activator:GetNWBool('DBDAxe_Attached',false) == false then

    local usepos = self:GetPos() + self:GetForward()*65

    if activator:GetPos():Distance(usepos) <= 45 and activator:IsPlayer() then

        self:EnterMainCam(activator)
        self:PlayerSequence("DBD_Door_Loop",nil)
        self:SetupPlayerModel(activator)
        
    end

end

end
------------------------------------------------
function ENT:EnterMainCam(ply)
    self.User = ply
    self.BeingUsed = true
    self:SetNWBool('DBDDoor_BeingUsed',true)
    self:PlaySwitchSound(ply)
    
    ply:Flashlight(false)
    ply:AllowFlashlight(false)
    ply:SetMoveType(4)
    ply:SetNW2Vector('DBDPly_OfficeLoc',ply:GetPos())
    ply:SetNWBool('DBDPlayer_UsingCam',true)
    ply:SetNW2Entity('DBDPlayer_OGCam',self)
    ply:SetNW2Entity('DBDPlayer_CurCamTP',nil)
    ply:SetNWInt('DBDPly_ButtonCD',CurTime() + 0.33)
    ply:SetRenderMode(RENDERMODE_NONE)
    ply:DrawWorldModel(false)
    self:SetCamView(ply)

    local attn = self:LookupAttachment("Attach")
    local attach = self:GetAttachment(attn)
    
    timer.Create("DBDSetPlyPos"..self:EntIndex(),0.1,10,function() if IsValid(ply) and IsValid(self) and ply:Alive() then ply:SetPos(attach.Pos) end end)

    ----------- Player Model -----------------

    self:EnablePM()

    --------- Weapons --------
	for k,v in pairs(ply:GetWeapons()) do
	
	table.insert(self.OldWeps,v:GetClass())
	end
	
	ply:StripWeapons()
end
------------------------------------------------
function ENT:SetCamView(ply)
    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do if v.Viewer == ply then v.Viewer = nil end end
    self.Viewer = ply
    ply:SetNWInt('DBDPly_ButtonCD',CurTime() + 0.5)
    ply:SetEyeAngles(self.CameraView:GetAngles())
    ply:SetViewEntity(self.CameraView)
    
end
------------------------------------------------
function ENT:ExitMainCam(ply,exit)
    if IsValid(ply) then
    self:Custom_StopSound(self.StepSound)
    self:Custom_StopSound(self.ComputerSound)
    self:Custom_StopSound(self.FanSound)
    ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 0.25)
    ply:SetNWBool('DBDPlayer_UsingCam',false)
    ply:SetNWBool('DBDPly_Jumpscared',false)
    ply:SetNW2Entity('DBDPlayer_CurCamTP',nil)
    ply:SetNW2Entity('DBDPlayer_OGCam',nil)
    ply:SetViewEntity(ply)

    ply:SetNWBool('DBDPlayer_InitiatingTP',false)
    ply:SetNWBool('DBDPlayer_TravelingOffice',false)
    ply:DBD_OfficeSceneCleanup()

    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.User == ply then v:ResetPlayer(ply)
        end
    end

    if exit then

    timer.Simple(2,function() if IsValid(ply) then 
        ply:SetRenderMode(RENDERMODE_TRANSCOLOR) 
        ply:AllowFlashlight(true)
        ply:SetMoveType(2)
        ply:RemoveFlags(FL_NOTARGET)
        ply:DrawWorldModel(true)
        
        
    end end)

    else
        ply:SetRenderMode(RENDERMODE_TRANSCOLOR)
        ply:AllowFlashlight(true)
        ply:SetMoveType(2)
        ply:RemoveFlags(FL_NOTARGET)
        ply:DrawWorldModel(true)
    end

    end



    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.Viewer == ply then v.Viewer = nil
        end
    end


	-------------- reset weps ----------------
	for k,v in pairs(self.OldWeps) do
	ply:Give(v)
	end	


    ---------- Reset Player Model --------------
    self:DisablePM()

end
------------------------------------------------
function ENT:EnablePM()
    if IsValid(self.PMerge) then
    self.PMerge:SetRenderMode(RENDERMODE_NORMAL)
    self.PMerge:DrawShadow(true)
    end
end
------------------------------------------------
function ENT:DisablePM()
    if IsValid(self.PMerge) then
    self.PMerge:SetRenderMode(RENDERMODE_NONE)
    self.PMerge:DrawShadow(false)
    end
end
------------------------------------------------
function ENT:ResetPlayer(ply)
    self.User = nil
    self.BeingUsed = false
    self:SetNWBool('DBDDoor_BeingUsed',false)
    local attn = self:LookupAttachment("Attach")
    local attach = self:GetAttachment(attn)
    ply:SetPos(attach.Pos + self:GetForward()*5)
    ply:SetViewEntity(ply)
    ply:SetMoveType(2)
    ply:AllowFlashlight(true)

    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.Viewer == ply then v.Viewer = nil
        end
    end
end
------------------------------------------------
function ENT:SetupPlayerModel(ply)
    if IsValid(self.PMerge) then
    local merge = self.PMerge
    merge:SetModel(ply:GetModel())
    merge:SetRenderMode(RENDERMODE_TRANSCOLOR)
    merge:DrawShadow(true)
    
    --------- Set Player Color -----------
    local color = ply:GetPlayerColor()


    end
end
------------------------------------------------
function ENT:Think()
    
    local sang = self:GetLocalAngles()
    self:SetAngles(Angle(0,sang.y,0))

    self:AdjustCamAngles()
    self:PlayerControls()
    self:TPChecks()
    self:AddTravelProgress()
    self:DisableKiller()

    

    self:NextThink(CurTime())
    return true

end
------------------------------------------------
function ENT:PlayerControls()
    if !IsValid(self.Viewer) then
    if self.RevealLoop then self.RevealLoop:ChangeVolume(0,0) end
    if self.CamLoop then self.CamLoop:ChangeVolume(0,0) end
    end

    if !self.Traveling and IsValid(self.Viewer) and IsValid(self.CameraView) and CurTime() > self.ButtonCD then
    local ply = self.Viewer
    local attn = self:LookupAttachment("Attach")
    local attach = self:GetAttachment(attn)

    if ply:GetNWBool('DBDPlayer_TravelingOffice',false) == false then
    

    if CurTime() > ply:GetNWInt('DBDPly_ButtonCD',0) and ply:KeyDown(IN_DUCK) then
        for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
            if v.User == ply then v:ExitMainCam(ply,false) end
        end
    end


    if IsValid(ply:GetNW2Entity('DBDPlayer_CurCamTP',nil)) and CurTime() > ply:GetNWInt('DBDPly_ButtonCD',0) and ply:KeyDown(IN_RELOAD) then
        local curcam = ply:GetNW2Entity('DBDPlayer_CurCamTP',nil)
        local ogcam = ply:GetNW2Entity('DBDPlayer_OGCam',nil)
        if curcam.User != ply and !curcam.BeingUsed and curcam.Viewer == ply and curcam != ogcam then
        
        ogcam:InitiateTP(ply) 
        curcam:ReceiveTP(ply)
        
        end

    end


    ---------------- Player DBD Killer Reveal ---------------------
    if ply:GetViewEntity() == self.CameraView then
            local cam = ply:GetViewEntity()
			local startpos = cam:GetPos() + cam:GetUp()*33
			local endpos1 = startpos + cam:GetAngles():Forward()*999999

			local ktrace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( ent:GetClass() == "npc_drg_dbdanimatronic" and ent:GetPos():Distance(self:GetPos()) <= 1500 and ent:GetNWBool('DBDAnimatronic_Revealed',false) == false ) end,
				mins = Vector( -120, -120, -90 ),
				maxs = Vector( 120, 120, 90 )
				})
				
				if IsValid(ktrace.Entity) then
				ply:SetNW2Entity('DBDPlayer_RevealEnt',ktrace.Entity)
                ply:SetNWInt('DBDPlayer_AnimRevealCharges',self.RevealCharges)
                self.RevealCharges = math.min(1000,self.RevealCharges + 8)
                self.RevealLoop:ChangeVolume(1,0)
                if self.RevealCharges >= 900 and ktrace.Entity:GetClass() == "npc_drg_dbdanimatronic" then self.RevealCharges = 0 ktrace.Entity:RevealSelf() end
				else
                self.RevealLoop:ChangeVolume(0,0)
				ply:SetNW2Entity('DBDPlayer_RevealEnt',nil)
				end
            end   

            if !IsValid(ply:GetNW2Entity('DBDPlayer_RevealEnt',nil)) and self.RevealCharges != 0 then
                self.RevealCharges = math.max(0,self.RevealCharges - 25)
				ply:SetNW2Entity('DBDPlayer_RevealEnt',nil)
            end

    ---------------- Player Door Select Trace ---------------------
    if ply:GetViewEntity() == self.CameraView then







            local cam = ply:GetViewEntity()
			local startpos = cam:GetPos() + cam:GetUp()*33
			local endpos1 = startpos + cam:GetAngles():Forward()*999999

			local trace = util.TraceHull({
				start = startpos,
				endpos = endpos1,
				ignoreworld = true,
				filter = function( ent ) return ( ent:GetClass() == "dbd_securitydoor" and ent != self ) end,
				mins = Vector( -90, -90, -120 ),
				maxs = Vector( 90, 90, 120 )
				})
				
				if trace.Entity != nil and trace.Entity != self then
				ply:SetNW2Entity('DBDPlayer_SelCam',trace.Entity)

                if self.OldSelCam != trace.Entity then self.SelectSndCD = 0 end

                self:PlaySelectSound(ply,ply:GetNW2Entity('DBDPlayer_SelCam'))
				else
				ply:SetNW2Entity('DBDPlayer_SelCam',nil)
                
				end
            end



        -------------- Switch Cams ---------------------
        local selcam = ply:GetNW2Entity('DBDPlayer_SelCam',nil)



        if !self.Traveling and IsValid(selcam) and CurTime() > ply:GetNWInt('DBDCam_ButtonCD',0) and ply:KeyDown(IN_ATTACK) then
            selcam.WeaponCD = CurTime() + 0.5
            selcam.OldWeps = self.OldWeps
            ply:SetNW2Entity('DBDPlayer_CurCamTP',selcam)
            ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 0.25)
            ply:SetViewEntity(ply)
            self:PlaySwitchSound(ply)
            selcam:SetCamView(ply)
        end

    end

end

end
------------------------------------------------
function ENT:PlaySelectSound(ply,selcam)
    if CurTime() > self.SelectSndCD and IsValid(selcam) then
    
    self.OldSelCam = selcam
    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)
    self.SelectSnd = CreateSound( ply, "dbd/animatronic/securitydoor/door_hover.mp3",dfilter )
	self.SelectSnd:SetSoundLevel(0)
	self.SelectSnd:PlayEx(0.33,100)
    self.SelectSndCD = CurTime() + 999
    end
end
------------------------------------------------
function ENT:PlaySwitchSound(ply)
    if CurTime() > self.SwitchSndCD then

    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)
    if self.SwitchSnd then self.SwitchSnd:Stop() end
    self.SwitchSnd = CreateSound( ply, "dbd/animatronic/securitydoor/cam_select_"..math.random(1,4)..".mp3",dfilter )
	self.SwitchSnd:SetSoundLevel(0)
	self.SwitchSnd:PlayEx(0.33,100)
    self.SwitchSndCD = CurTime() + 0.5
    end
end
------------------------------------------------
function ENT:TPChecks()

    if self.Traveling and (!IsValid(self.Traveler) || (IsValid(self.Traveler) and self.Traveler:GetNWBool('DBDPly_Jumpscared',false) == true)) and CurTime() > self.TravelDur then
         self:ResetTP()
    end

    if self.Traveling and IsValid(self.Traveler) and self.Traveler:GetNWBool('DBDPly_Jumpscared',false) == false and CurTime() > self.TravelDur  then
        
        self:FinishTP()

    end

    if !self.Traveling then
        self.Traveler = nil
    end

    if IsValid(self.Traveler) then
    local ply = self.Traveler
    local prog = ply:GetNWInt('DBDPly_DoorProgress')
    local door = ply:GetNW2Entity('DBDPly_DoorB',nil)
    
    if prog >= 145 and IsValid(door) and CurTime() > door:GetNWInt('DBDDoor_OpenCD',0) then
        door:SetNWInt('DBDDoor_OpenCD',CurTime() + 5)
        door:ResetSequenceInfo()
        door:SetPlaybackRate(1)
        door:SetSequence("Door_Open_Stay")

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
    dofilter:AddPlayer(ply)

    self.DoorOpenSnd = CreateSound( ply, "dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",dofilter )
	self.DoorOpenSnd:SetSoundLevel(0)
	self.DoorOpenSnd:PlayEx(1,math.random(90,110))
    end

    end
end
------------------------------------------------
function ENT:InitiateTP(ply)

    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)
    self.SelectSnd = CreateSound( self, "dbd/animatronic/securitydoor/door_select.mp3",dfilter )
	self.SelectSnd:SetSoundLevel(0)
	self.SelectSnd:PlayEx(0.33,100)
    self.SelectSnd = CurTime() + 0.5



    local base = self.PBase
    
    ply:SetNW2Vector('DBDPly_OfficeLoc',ply:GetPos())
    ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 0.5)
    ply:SetNWBool('DBDPlayer_InitiatingTP',true)
    ply:GodEnable()
    ply:DrawWorldModel(false)
    self.TeleportTarget = ply
    if IsValid(self.TPView) then ply:SetViewEntity(self.TPView) end
    self:EnablePM()
        
    self:PlayerSequence("DBD_Door_Enter",ply)
    if IsValid(self.PBase) then self.PBase:SetAngles(self.PBase:GetAngles() + Angle(0,-15,0)) end
    
    self:ResetSequence("Enter_Survivor")
    self:SetSequence("Enter_Survivor")
    timer.Simple(0.05,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",80,math.random(90,110)) end end)
    timer.Simple(1.5,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_close.mp3",80,math.random(90,110)) end end)
    

    self:SetPlyOfficePos(ply,v)

    for k,v in pairs(ents.FindByClass("sky_camera")) do
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetPos() + v:GetUp()*25)
    end
    
    ----------- Timers Galore I'm sorry ---------------

    timer.Simple(0.925,function() if IsValid(ply) then
    if IsValid(self.PMerge) then self.PMerge:SetRenderMode(RENDERMODE_NONE) end
    ply:ScreenFade( SCREENFADE.OUT, Color( 0, 0, 0, 255 ), 0.6, 0.1 )
   
        timer.Simple(0.6,function() if IsValid(ply) then
        ply:ScreenFade( SCREENFADE.IN, Color( 0, 0, 0, 255 ), 1,0 )
        end end)

    end end)

    timer.Simple(1.5,function() if IsValid(ply) and IsValid(self) then 
    ply:SetNWBool('DBDPlayer_InitiatingTP',false)
    self:Ply_StartTP(ply)
    end end)

    ply:SetNWInt('DBDPly_DoorProgress',0)
    for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do if !v:IsPossessed() and v:GetEnemy() == ply then v:SetEnemy(nil) end end

end

function ENT:SetPlyOfficePos(ply,v)

    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1000,-1000,-1000),Vector(1000,1000,1000))) do
        if v:GetSizeY() > 75 and v:GetSizeX() > 75 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,0,25))
        end
    end

    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1500,-1500,-1500),Vector(1500,1500,1500))) do
        if v:GetSizeY() > 150 and v:GetSizeX() > 150 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,0,25))
        end
    end

    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1500,-1500,-1500),Vector(1500,1500,1500))) do
        if v:GetSizeY() > 175 and v:GetSizeX() > 175 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,0,25))
        end
    end
    
    for k,v in RandomPairs(navmesh.FindInBox(Vector(-1500,-1500,-1500),Vector(1500,1500,1500))) do
        if v:GetSizeY() > 250 and v:GetSizeX() > 250 then
        ply:SetNW2Vector('DBDPly_OfficeLoc',v:GetCenter() + Vector(0,0,25))
        end
    end

end

function ENT:AddTravelProgress()
    if self.Traveling and IsValid(self.Traveler) then
    local ply = self.Traveler
    local prog = ply:GetNWInt('DBDPly_DoorProgress',0)
    ply:SetNWInt('DBDPly_DoorProgress',math.min(1000,prog + 0.33))
end
end
------------------------------------------------
function ENT:Ply_StartTP(ply)
    ply:SetNWBool('DBDPlayer_TravelingOffice',true)
    
    ply:DBD_PlayTravelScene()
    ply:AddFlags(FL_NOTARGET)

    if IsValid(self.Killer) then
    local killer = self.Killer
    self.Killer.DoorCheckCD = CurTime() + 3
    ply:DBD_PlayGrabScene_Ambush(killer:GetModel(),killer.WeaponEnt:GetModel(),killer)

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
    dofilter:AddPlayer(ply)
    
    self.ScareSnd = CreateSound( ply, "dbd/animatronic/securitydoor/office_jumpscare.mp3",dofilter )
	self.ScareSnd:SetSoundLevel(0)
	self.ScareSnd:PlayEx(0.9,100)
    
    end

    ------------- Audio ---------------

    local office = ply:GetNW2Entity('DBDAnimatronic_Office',nil)
    local entity = self

    if IsValid(office) then entity = office end

    local dfilter = RecipientFilter()
    dfilter:RemoveAllPlayers()
    dfilter:AddPlayer(ply)

    self.StepSound = CreateSound( ply, "dbd/animatronic/securitydoor/survivor_office_travel.mp3",dfilter )
	self.StepSound:SetSoundLevel(0)
	self.StepSound:PlayEx(0.33,100)

    self.ComputerSound = CreateSound( entity, "dbd/animatronic/securitydoor/computer_loop.wav",dfilter )
	self.ComputerSound:SetSoundLevel(50)
	self.ComputerSound:PlayEx(0.1,100)

    self.FanSound = CreateSound( entity, "dbd/animatronic/securitydoor/fan_loop.wav",dfilter )
	self.FanSound:SetSoundLevel(40)
	self.FanSound:PlayEx(0.4,100)

end

------------------------------------------------
function ENT:PlayJumpScare(ply,ent)
   local prog = ply:GetNWInt('DBDPly_DoorProgress')
   local mdl = ent:GetModel()
   local wpnmdl = ent.WeaponEnt:GetModel()

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
    dofilter:AddPlayer(ply)
    
    self.ScareSnd = CreateSound( ply, "dbd/animatronic/securitydoor/office_jumpscare.mp3",dofilter )
	self.ScareSnd:SetSoundLevel(0)
	self.ScareSnd:PlayEx(0.9,100)

    if prog > 0 and prog <= 120 then
    ply:DBD_PlayGrabScene_180(mdl,wpnmdl,ent)
    end

    if prog > 115 and prog <= 136 then
    ply:DBD_PlayGrabScene_90(mdl,wpnmdl,ent)
    end
 
    if prog > 136 then
    ply:DBD_PlayGrabScene_Straight(mdl,wpnmdl,ent)
    
    end
end
------------------------------------------------
function ENT:ReceiveTP(ply)
    self.TravelDur = CurTime() + 8.5
    ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 8.5)
    self.Traveling = true
    self.Traveler = ply
    self.TeleportTarget = ply
    self:SetNW2Entity('DBDDoor_TPTarget',ply)

    local dofilter = RecipientFilter()
    dofilter:RemoveAllPlayers()
   
    for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do
        if v:IsPossessed() and v.UsingCam then
        local ply = v:GetPossessor()
        print(ply)
        dofilter:AddPlayer(ply)
        end
    end
    
    self.AlertSnd = CreateSound( ply, "dbd/animatronic/securitydoor/security_poweron_"..math.random(1,2)..".mp3",dofilter )
	self.AlertSnd:SetSoundLevel(0)
	self.AlertSnd:PlayEx(0.9,100)




    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if IsValid(self.Killer) then v:EnableKiller(self.Killer) end
        if v.User == ply then v.TravelDur = CurTime() + 8.5 v.Traveler = ply
        end
    end

     for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do if !v:IsPossessed() and v:GetEnemy() == ply then v:LoseEntity(ply) end end

end
------------------------------------------------
function ENT:ResetTP()
    self.Traveler = nil
    self.TravelDur = CurTime() + 3
    self.Traveling = false
end
------------------------------------------------
function ENT:FinishTP()
    local ply = self.Traveler
    self.TravelDur = CurTime() + 1
    self.Traveling = false
    self.Traveler = false
    self:SetNW2Entity('DBDDoor_TPTarget',nil)
    if IsValid(ply) and ply:GetNWBool('DBDPlayer_TravelingOffice',false) == true then

    ply:SetNWBool('DBDPlayer_TravelingOffice',false)
    ply:SetNWBool('DBDPlayer_UsingCam',false)
    ply:DBD_OfficeSceneCleanup()
    

    if ply:Alive() then
    ply:GodDisable()
    self:PlayerSequence("DBD_Door_Exit",ply)
    self:ResetSequence("Exit_Survivor")
    self:SetSequence("Exit_Survivor")
    self:EmitSound("dbd/animatronic/securitydoor/security_door_open_"..math.random(1,2)..".mp3",80,math.random(90,110))
    timer.Simple(1.5,function() if IsValid(self) then self:EmitSound("dbd/animatronic/securitydoor/security_door_close.mp3",80,math.random(90,110)) end end)
    
    if IsValid(self.PBase) then self.PBase:SetAngles(self.PBase:GetAngles() + Angle(0,175,0)) end
    
    timer.Simple(2,function() if IsValid(self.PMerge) then self.PMerge:SetRenderMode(RENDERMODE_NONE) end end)

   for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.User == ply and v.User:GetNWBool('DBDPlayer_InitiatingTP',false) == false then
            v:ExitMainCam(ply,true)
        end
    end

    ---------------- Views ----------------

    local tpview = self.TPView

    if IsValid(tpview) then ply:SetViewEntity(self.TPView) end

    timer.Simple(2,function() if IsValid(ply) then ply:RemoveFlags(FL_NOTARGET) ply:SetViewEntity(ply) end end)
    
    if IsValid(self.PBase) then self.PBase:SetAngles(self:GetNW2Angle('DBDDoor_Angle',self:GetAngles())) end

    --------- Teleport to destination --------------
    local attn = self:LookupAttachment("Attach")
    local attach = self:GetAttachment(attn)
    ply:SetPos(attach.Pos + self:GetForward()*5)
    ply:SetEyeAngles(self:GetAngles())

     timer.Create("DBDPlayer_SecDoorStuckChecks"..self:EntIndex(),0.1,15,function() if IsValid(ply) and ply:Alive() then
      ply:DBDSecDoor_StuckChecks()
      end end)
    

end
    end
end
------------------------------------------------
function ENT:AdjustCamAngles()
    

    if IsValid(self.Camera) and IsValid(self.CameraView) and IsValid(self.Viewer) then
        local cam = self.Camera
        local ply = self.Viewer
        local ang = ply:EyeAngles()
        local angx = math.min(36,ang.x)
        local oldang = cam:GetAngles()
        local finalang = Angle(math.max(-36,angx),ang.y,ang.z)
        cam:SetAngles(finalang)
        if cam:GetAngles() != oldang then
        self.CamLoop:ChangeVolume(1,0)
        else
          self.CamLoop:ChangeVolume(0,0)  
        end
    end
end
------------------------------------------------  
function ENT:Custom_StopSound(sound) 
	if sound then sound:Stop()
	end
end
------------------------------------------------
function ENT:OnRemove()
    self:Custom_StopSound(self.StepSound)
    self:Custom_StopSound(self.ComputerSound)
    self:Custom_StopSound(self.FanSound)
    self:Custom_StopSound(self.CamLoop)
    self:Custom_StopSound(self.RevealLoop)

    if IsValid(self.User) then
        self:ExitMainCam(self.User)
    end

    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if IsValid(self.User) then v:ResetPlayer(self.User)
        end
    end
end
------------------------------------------------
function ENT:Draw()
local normal = Vector( 0, 0, -1 );
local distance = normal:Dot( self:GetPos() + self:GetUp()*87);
 
local alreadyClipping = render.EnableClipping( true );
render.PushCustomClipPlane( normal, distance );
self:DrawModel();
render.PopCustomClipPlane();
render.EnableClipping( alreadyClipping ); -- We must not disable clipping if there is already clipping ongoing.
end
