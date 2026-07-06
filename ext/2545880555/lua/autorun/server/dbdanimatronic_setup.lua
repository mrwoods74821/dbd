AddCSLuaFile( "dbdanimatronic_setup.lua" )

----------- precache ------------
util.PrecacheModel("models/dbd/structures/animatronic_officebase.mdl")
util.PrecacheModel("models/dbd/structures/animatronic_office_props_a.mdl")
util.PrecacheModel("models/dbd/structures/animatronic_office_props_b.mdl")
util.PrecacheModel("models/dbd/structures/animatronic_office_props_c.mdl")
util.PrecacheModel("models/dbd/animatronic_ref.mdl")
util.PrecacheModel("models/dbd/wepmodels/animatronic_wep1.mdl")
util.PrecacheModel("models/dbd/animatronic_playergestures.mdl")
util.PrecacheModel("models/dbd/structures/securitydoor_base.mdl")
util.PrecacheModel("models/dbd/structures/securitydoor_body.mdl")
util.PrecacheModel("models/dbd/structures/securitydoor_cam.mdl")
util.PrecacheModel("models/dbd/structures/securityroom_door.mdl")

util.PrecacheSound("dbd/animatronic/securitydoor/camera_loop.wav")
util.PrecacheSound("dbd/animatronic/securitydoor/reveal_loop.wav")
util.PrecacheSound("dbd/animatronic/axe_loop_bubble.wav")
util.PrecacheSound("dbd/animatronic/axe_loop_fire.wav")
util.PrecacheSound("dbd/animatronic/securitydoor/office_jumpscare.mp3")

sound.Add( {
	name = "dbdfireaxe_fireloop",
	channel = CHAN_STATIC,
	volume = 1.2,
	level = 90,
	pitch = 100,
	sound = "dbd/animatronic/axe_loop_fire.wav"
} )

sound.Add( {
	name = "dbdfireaxe_bubbleloop",
	channel = CHAN_STATIC,
	volume = 1.2,
	level = 90,
	pitch = 100,
	sound = "dbd/animatronic/axe_loop_bubble.wav"
} )

local meta = FindMetaTable("Player")
local metaent = FindMetaTable("Entity")
---------------------------------
function metaent:CreateKillerInstinct(dur)
    if self:GetNWBool('DBDPly_Instinct',false) == false then
    self:SetNWBool('DBDPly_Instinct',true)
    timer.Create("DB_Player_KillerInstinct_Duration_"..self:EntIndex(),dur,1,function() if IsValid(self) then
    self:SetNWBool('DBDPly_Instinct',false)
    end end)
end
end

function meta:DBD_CreateOfficeProps(viewang,viewpos,viewsequence,makenew,killer,killermodel,wepmodel)
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    -------------- Office ----------------------
    if makenew then
	local csentity = ents.Create("prop_dynamic_override")
    csentity:SetModel("models/dbd/structures/animatronic_officebase.mdl")
    csentity:SetPos(pos + Vector(-25,0,0))
    csentity:SetAngles(Angle(0,0,0))
    csentity:Spawn()
    csentity:SetRenderMode(RENDERMODE_NONE)
    self:SetNW2Entity('DBDAnimatronic_Office',csentity)
    csentity:SetNWBool('DBD_IsOfficeSet',true)
    csentity:SetNW2Entity('DBDOffice_Owner',self)

    self:DBD_EntsCreateProp("models/dbd/structures/animatronic_office_props_a.mdl",pos + Vector(-25,0,0),Angle(0,0,0))
    self:DBD_EntsCreateProp("models/dbd/structures/animatronic_office_props_b.mdl",pos + Vector(-25,0,0),Angle(0,0,0))
    self:DBD_EntsCreateProp("models/dbd/structures/animatronic_office_props_c.mdl",pos + Vector(-25,0,0),Angle(0,0,0))
    self:DBD_EntsCreateProp("models/dbd/structures/animatronic_office_props_fan.mdl",pos + Vector(-25,0,0),Angle(0,0,0),"Spin")
    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(160,0,0),Angle(0,180,0),"Door_Open_Stay")
    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(-1,-87,0),Angle(0,-90,0),nil,"doora")
    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(-113,-87,0),Angle(0,-90,0),nil)
    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(-160,-57,0),Angle(0,180,0),nil)
    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(-162,43,1),Angle(0,180,0),nil,"doorb")
end
    ------------- Viewent -----------------

  local viewent = ents.Create("prop_dynamic_override")

  if killer then
  viewent:SetModel(killermodel)

    local killerm = ents.Create("prop_dynamic_override")
    killerm:SetModel(killermodel)
    killerm:SetAngles(viewang) 
    killerm:SetPos(pos + viewpos + Vector(0,0,-10))
    killerm:Spawn()
    killerm:SetNWBool('DBD_IsOfficeSet',true)
    killerm:SetNW2Entity('DBDOffice_Owner',self)
    killerm:ResetSequenceInfo()
    killerm:SetSequence(viewsequence) 
    
    local knife = ents.Create("prop_dynamic_override")
    knife:SetModel(wepmodel)
    knife:SetAngles(viewang)
	knife:SetParent(killerm)
	knife:AddEffects(EF_BONEMERGE)
    knife:SetPos(pos + viewpos + Vector(0,0,-10))
    knife:SetNWBool('DBD_IsOfficeSet',true)
    knife:SetNW2Entity('DBDOffice_Owner',self)
  else
  viewent:SetModel("models/dbd/animatronic_playergestures.mdl")
  end

  viewent:SetRenderMode(RENDERMODE_NONE)
  viewent:SetAngles(viewang)
  viewent:SetPos(pos + viewpos)
  viewent:Spawn()
  viewent:SetNW2Entity('DBDOffice_Owner',self)
  self:SetViewEntity(viewent)
  self:SetNW2Entity('DBDOffice_ViewEnt',viewent)
  viewent:SetNWBool('DBD_IsOfficeSet',true)
  viewent:ResetSequenceInfo()
  viewent:SetSequence(viewsequence)

  if self:DrG_IsPossessing() then
    self:DrG_Possessing():SetNW2Entity('DBDOffice_ViewEnt',viewent)
  end 
end
---------------------------------
function meta:DBD_SetDoorPos() -----was used to debug door positions :D
      local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    for k,v in pairs(ents.FindByClass("prop_*")) do
        if v:GetModel() == "models/dbd/structures/securityroom_door.mdl" then v:Remove() end
    end

    self:DBD_EntsCreateProp("models/dbd/structures/securityroom_door.mdl",pos + Vector(-160,43,0),Angle(0,180,0))
end
---------------------------------
function meta:DBD_EntsCreateProp(mdl,pos,ang,seq,doorid)
	local selfprop = ents.Create("prop_dynamic_override")
    selfprop:SetModel(mdl)
    selfprop:SetPos(pos)
    selfprop:SetAngles(ang)
    selfprop:Spawn()
    selfprop:SetRenderMode(RENDERMODE_NONE)
    selfprop:SetNWBool('DBD_IsOfficeSet',true)
    selfprop:SetNW2Entity('DBDOffice_Owner',self)

    
    if seq then
       selfprop:ResetSequenceInfo()
       selfprop:SetSequence(seq)
    end

    if doorid == "doora" then
        self:SetNW2Entity('DBDPly_DoorA',selfprop)
    end

    if doorid == "doorb" then
        self:SetNW2Entity('DBDPly_DoorB',selfprop)
    end
end
---------------------------------
function meta:DBD_PlayTravelScene()

    self:DBD_CreateOfficeProps(Angle(0,2,-2),Vector(5,0,0),"DBD_Office_Travel_Full",true)


   
end
---------------------------------
function meta:DBD_PlayKillerTravelScene(killermodel,wepmodel)
    self:DBD_CreateOfficeProps(Angle(0,0,0),Vector(0,0,0),"Office_Travel",true,true,killermodel,wepmodel)



end
---------------------------------
function meta:DBD_PlayGrabScene_FPV(model,wepmodel,plymdl)
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    if jumpscared == false then
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    self:DBD_SetTravelCD(3.25)
    self:DBD_RemoveOldViewEnt(model)
    self:SetNWBool('DBDPly_Jumpscared',true)
    local ang = Angle(0,90,0)
    

    local plybase = ents.Create("prop_dynamic_override")
    plybase:SetModel("models/dbd/animatronic_playergestures.mdl")
    plybase:SetAngles(ang) 
    plybase:SetPos(pos + Vector(-5,0,-6))
    plybase:SetNoDraw(true)
    plybase:Spawn()
    plybase:SetNWBool('DBD_IsOfficeSetPlyBase',true)
    plybase:SetNWBool('DBD_IsOfficeSet',true)
    plybase:SetNW2Entity('DBDOffice_Owner',self)
    plybase:ResetSequenceInfo()
    plybase:SetSequence("DBD_Office_Grab_Survivor")

    local plymerge = ents.Create("prop_dynamic_override")
    plymerge:SetModel(plymdl)
    plymerge:SetAngles(ang) 
    plymerge:SetPos(pos)
    plymerge:SetParent(plybase)
    plymerge:AddEffects(EF_BONEMERGE)
    plymerge:SetNWBool('DBD_IsOfficeSet',true)
    plymerge:SetNW2Entity('DBDOffice_Owner',self)
    
    self:DBD_CreateOfficeProps(Angle(0,0,0),Vector(-30,0,0),"Office_Grab_FPV",true,true,model,wepmodel)
    end
end
---------------------------------
function meta:DBD_SetTravelCD(dur)
    timer.Simple(0.01,function() if IsValid(self) and self:Alive() then
    self:SetNWInt('DBDCam_ButtonCD',CurTime() + dur)
    self:SetNWInt('DBDPly_ButtonCD',CurTime() + dur)
    for k,v in pairs(ents.FindByClass("prop_dynamic_override")) do
        if v.Traveler == ply then
            v.TravelDur = CurTime() + dur
        end 
    end
end end)
end
---------------------------------
function meta:DBD_PlayGrabScene_180(model,wepmodel,ent)
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    if jumpscared == false then
    self:SetNWBool('DBDPly_Jumpscared',true)
    self:DBD_SetTravelCD(3)
    self:DBD_RemoveOldViewEnt("models/dbd/animatronic_playergestures.mdl")
    self:DBD_JumpscareOfficeKill(3,ent)
    
    self:DBD_CreateOffice_Killer(pos + Vector(50,1,0),Angle(5,0,0),model,wepmodel)
    self:DBD_CreateOfficeProps(Angle(0,-4,2),Vector(0,10,2),"DBD_Office_Grab_180",false)
    end
end
---------------------------------
function meta:DBD_CreateOffice_Killer(pos,ang,model,wepmodel)
    -------- Animatronic -----------
    local killer = ents.Create("prop_dynamic_override")
    killer:SetModel(model)
    killer:SetAngles(ang) 
    killer:SetPos(pos)
    killer:Spawn()
    killer:SetNWBool('DBD_IsOfficeSet',true)
    killer:SetNW2Entity('DBDOffice_Owner',self)
    killer:ResetSequenceInfo()
    killer:SetSequence("Security_Grab")

    if killer:GetModel() == "models/dbd/animatronic_skin4.mdl" then
        print("yes")
			local face = killer:GetFlexIDByName("Emote01")
			local beard = killer:GetFlexIDByName("Emote04")
			killer:SetFlexWeight(face,0.4)
			killer:SetFlexWeight(beard,0.4)
    end

    -------- Weapon -----------
    local knife = ents.Create("prop_dynamic_override")
    knife:SetModel(wepmodel)
    knife:SetAngles(ang)
	knife:SetParent(killer)
	knife:AddEffects(EF_BONEMERGE)
    knife:SetPos(pos)
    knife:SetNWBool('DBD_IsOfficeSet',true)
    knife:SetNW2Entity('DBDOffice_Owner',self)
end
---------------------------------
function meta:DBD_PlayGrabScene_90(model,wepmodel,ent)
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    if !jumpscared then

    self:SetNWBool('DBDPly_Jumpscared',true)
    self:DBD_SetTravelCD(3)
    self:DBD_RemoveOldViewEnt("models/dbd/animatronic_playergestures.mdl")
   self:DBD_JumpscareOfficeKill(3,ent)
    
    --------- Open Door -------------
    local door = self:GetNW2Entity('DBDPly_DoorA',nil)
    if IsValid(door) then
        door:ResetSequenceInfo()
        door:SetSequence("Exit_Killer")
    end

    self:DBD_CreateOffice_Killer(pos + Vector(6,-50,-2),Angle(0,-100,0),model,wepmodel)
    self:DBD_CreateOfficeProps(Angle(5,-4,-15),Vector(-12,-10,-6),"DBD_Office_Grab_90",false)
end
end
---------------------------------
function meta:DBD_PlayGrabScene_Straight(model,wepmodel,ent)
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    if !jumpscared then
    self:SetNWBool('DBDPly_Jumpscared',true)
    self:DBD_SetTravelCD(3)
    self:DBD_RemoveOldViewEnt("models/dbd/animatronic_playergestures.mdl")
    self:DBD_JumpscareOfficeKill(3,ent) 

    --------- Open Door -------------
    local door = self:GetNW2Entity('DBDPly_DoorB',nil)
    if IsValid(door) and CurTime() > door:GetNWInt('DBDDoor_OpenCD',0) then
        door:SetNWInt('DBDDoor_OpenCD',CurTime() + 1)
        door:ResetSequenceInfo()
        door:SetPlaybackRate(1.2)
        door:SetSequence("Exit_Killer")
    end

    self:DBD_CreateOffice_Killer(pos + Vector(-115,41,0),Angle(0,177,0),model,wepmodel)
    self:DBD_CreateOfficeProps(Angle(-10,90,0),Vector(-37,59,23),"DBD_Office_Grab_Straight",false)
end
end
---------------------------------
function meta:DBD_PlayGrabScene_Ambush(model,wepmodel,ent)
    local pos = self:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    if !jumpscared then

    self:SetNWBool('DBDPly_Jumpscared',true)
    self:DBD_SetTravelCD(3)
    self:DBD_RemoveOldViewEnt("models/dbd/animatronic_playergestures.mdl")
    self:DBD_JumpscareOfficeKill(3,ent)
    
    self:DBD_CreateOffice_Killer(pos + Vector(125,-3,2),Angle(0,170,0),model,wepmodel)
    self:DBD_CreateOfficeProps(Angle(-2,90,5),Vector(200,6,18),"DBD_Office_Grab_Straight",false)
    end
end
---------------------------------
function meta:DBD_JumpscareOfficeKill(dur,ent)
    local traveling = self:GetNWBool('DBDPlayer_TravelingOffice',false)
    local jumpscared = self:GetNWBool('DBDPly_Jumpscared',false)
    timer.Simple(dur,function() if IsValid(self) and self:Alive() and traveling == true and jumpscared == true then
        
        self:GodDisable()

        if IsValid(ent) then
            self:TakeDamage(self:Health(),ent)
        else
            self:TakeDamage(self:Health())
        end

        self:DBD_OfficeSceneCleanup()
    
    end end)
end
---------------------------------
function meta:DBD_RemoveOldViewEnt(model)
    for k,v in pairs(ents.FindByClass("prop_*")) do
        if v:GetNW2Entity('DBDOffice_Owner',nil) == self and (v:GetModel() == "models/dbd/animatronic_playergestures.mdl" || v:GetModel() == model) then
            v:Remove()
        end
    end
end
---------------------------------
function meta:DBD_OfficeSceneCleanup()
    local snd = self:GetNW2Entity('DBDPlayer_OfficeStepSound',nil)
    if IsValid(snd) and snd:GetClass() == "CSoundPatch" then snd:Stop() end


    for k,v in pairs(ents.GetAll()) do
        if v:GetNW2Entity('DBDOffice_Owner',nil) == self then
            v:Remove()
        end
    end

end
---------------------------------
function meta:DBDSecDoor_StuckChecks()
    local pos = self:GetPos()
    local rndm = self:DrG_RandomPos()

	local ktrace = util.TraceHull({
		start = self:GetPos(),
		endpos = self:GetPos() + self:GetForward()*5,
		ignoreworld = false, 
		filter = self,
		mins = Vector( Vector(-self:GetCollisionBounds().x, -self:GetCollisionBounds().y, 0) ),
		maxs = Vector( Vector(self:GetCollisionBounds().x, self:GetCollisionBounds().y, self:GetCollisionBounds().z) )
		})

        if ktrace.HitWorld || ktrace.Hit then self:SetPos(self:DrG_RandomPos(1,2)) PrintMessage(4,"STUCKKK") end



   
end
---------------------------------
hook.Add("Think", "DBDAnimatronic_RemovePlayerRagdoll", function(owner,ent)
end)

hook.Add("DoPlayerDeath", "DBDAnimatronic_ResetPlayerDeath", function(ply)

    if ply:GetNWBool('DBDPlayer_TravelingOffice',false) == true || ply:GetNWBool('DBDPlayer_UsingCam',false) == true then
    ply:SetNWBool('DBDPlayer_UsingCam',false)
    ply:SetNWBool('DBDPly_Jumpscared',false)
    ply:SetViewEntity(ply)
    ply:SetNWInt('DBDCam_ButtonCD',CurTime() + 0.5)
    ply:SetNWBool('DBDPlayer_InitiatingTP',false)
    ply:SetNWBool('DBDPlayer_TravelingOffice',false)

    for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
        if v.User == ply then v:ExitMainCam(ply) v:ResetPlayer(ply)
    end

        if v.Viewer == ply then v.Viewer = nil
        end

        if v.Traveler == ply then v:ResetTP()
        end
    end

end
end)

hook.Add("EntityTakeDamage", "DBDPlayer_KickOffCamDamage", function(ent, dmg)
	if ent:IsPlayer() and ent:GetNWBool('DBDPlayer_UsingCam',false) == true and ent:GetNWBool('DBDPlayer_InitiatingTP',false) == false || ent:SetNWBool('DBDPlayer_TravelingOffice',false) == false then
        for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
            if v.User == ent then
            v:ExitMainCam(ent,false)
            end
        end
    end
end)

hook.Add("PlayerDeath", "DBDPlayer_CancelCamOnDeath",function(ply)
if ply:GetNWBool('DBDPlayer_UsingCam',false) == true and IsValid(ply:GetNW2Entity('DBDPlayer_CamEnt',nil)) then 
    local cent = ply:GetNW2Entity('DBDPlayer_CamEnt',nil) 
    cent:ExitCam(ply,false)
end
end)

		hook.Add("SetupPlayerVisibility", "DBDAnimatronic_OfficePVS", function(ply)
		if ply:GetNWBool('DBDPlayer_TravelingOffice',false) == true then
			local pos = ply:GetNW2Vector('DBDPly_OfficeLoc',Vector(0,0,0))
			AddOriginToPVS(pos)
		end
	end)

		hook.Add("SetupPlayerVisibility", "DBDAnimatronic_RevealedPVS", function(ply)
            for k,v in pairs(ents.FindByClass("npc_drg_dbdanimatronic")) do
                if v:GetNWBool('DBDAnimatronic_Revealed',false) == true || ply:GetNW2Entity('DBDPlayer_RevealEnt',nil) == v then
                   AddOriginToPVS(v:GetPos())
                end 
            end
           
	end)

		hook.Add("SetupPlayerVisibility", "DBDAnimatronic_DoorPVS", function(ply)
            local count = 0
			for k,v in pairs(ents.FindByClass("dbd_securitydoor")) do
               

                if CurTime() < v:GetNWInt('DBDDoor_PVSCD',0) and CurTime() > ply:GetNWInt('DBDPly_PVSCD',0) then
                
			    AddOriginToPVS(v:GetPos())
                count = count + 1
                    if count == 8 then
                     ply:SetNWInt('DBDPly_PVSCD',CurTime() + 0.01)
                    end
                end
			end
	end)