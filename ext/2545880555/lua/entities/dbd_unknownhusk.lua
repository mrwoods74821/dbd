AddCSLuaFile()

DEFINE_BASECLASS( "base_gmodentity" )

ENT.Type = "anim"
ENT.PrintName 		= "The Unknown Husk"
ENT.Author 			= "Jmar"
ENT.Purpose 		= "Have you seen my dog?"
ENT.Category		= "Dead by Daylight"
ENT.Spawnable = false
ENT.AdminSpawnable = false
ENT.AutomaticFrameAdvance = true


ENT.CollisionBounds = Vector(8, 8, 65)
ENT.WeaponEnt = nil
ENT.Active = false
ENT.Rotating = false
ENT.User = nil
ENT.Survivor = nil

ENT.ActivateCD = 0
ENT.UseCD = 0
ENT.CCD = 0
ENT.ResetT = 12

ENT.DCharges = 0
ENT.MaxCharges = 6

ENT.DefaultFOV = 100

ENT.ChatterCD = 0
ENT.ExtraCD = 0
ENT.ChatterCharges = 0
ENT.MaxChatterCharges = 10000
ENT.ChatterRate = 1

ENT.ChatterSound = nil
ENT.NormalSound = nil
ENT.ChatterSet = 1

ENT.StalkLoop = nil
ENT.DestroyLoop = nil
ENT.UVXSound = nil

ENT.Gender = "male"

--- weakened ---

ENT.UVXMaxCharges = 1000
ENT.DrainRate = 3

-------- Sounds -------

if SERVER then

function ENT:Initialize()
    self.ActivateCD = CurTime() + self.ResetT
    self.UseCD = CurTime() + 1
    self.ChatterCD = CurTime() + math.random(1,2)
    self.ChatterSet = math.random(1,10)
    self:SetModel("models/dbd/unknown_ref.mdl")
    self:EmitSound("dbd/unknown/grunt_husk_"..math.random(1,6)..".mp3",70,100)
        -- Set to a group that passes through things
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

        -- Re-enable collision after X seconds
        timer.Simple(0.1, function()
        if IsValid(self) then
            self:SetCollisionGroup(9)
        end end)
    self:SetSolid(SOLID_BBOX)

			self:SetCollisionBounds(
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
			)

    self:Disableself()

	local appear = EffectData()
	appear:SetEntity( self)
	appear:SetOrigin(self:GetPos())
   
	util.Effect( "dbdunknown_huskspawn", appear, true, true )
    self.MaxCharges = math.random(4,6)
    timer.Simple(0.33,function() if IsValid(self) then self.MaxCharges = self.MaxCharges*1000 end end)


	self.WeaponEnt = ents.Create("prop_physics")
	
	self.WeaponEnt:SetModel("models/dbd/wepmodels/unknown_wep1.mdl")
	self.WeaponEnt:SetParent(self)
	self.WeaponEnt:AddEffects(EF_BONEMERGE)
	self.WeaponEnt:SetPos(self:GetPos())

    if IsValid(self.WeaponEnt) then
	local effect2 = EffectData()
	effect2:SetEntity( self.WeaponEnt)
	effect2:SetOrigin(self:GetPos())
	util.Effect( "dbdunknown_huskspawn", effect2, true, true )
    end

    local sfilter = RecipientFilter()

    sfilter:AddAllPlayers()

    for k,v in pairs(ents.FindByClass("npc_drg_dbdunknown")) do
        if v:IsPossessed() then
            sfilter:RemovePlayer(v:GetPossessor())
        end
    end

	self.StalkLoop = CreateSound( self, "dbd/unknown/power/husk_stalk_loop.wav",sfilter )
	self.StalkLoop:SetSoundLevel(52)
	self.StalkLoop:PlayEx(0.1,100)
    self.StalkLoop:ChangeVolume(1,1)

end

------------------------------------------------
function ENT:Use(activator)
    if !IsValid(self.User) and !IsValid(self.Survivor) and CurTime() > self.UseCD and self:GetPos():Distance(activator:GetPos()) <= 80 then
        self.UseCD = CurTime() + 1.5 
        self.CCD = CurTime() + 0.1
        self.ChatterCD = CurTime() + math.random(3,4)
        self.DCharges = 0
        if activator:IsPlayer() then

        if self.StalkLoop then
        self.StalkLoop:ChangeVolume(0.1,0.5)
        end

        if CurTime() > self.ExtraCD then
        self:DoChatter()
        end

        --- Dispel Sound ---

        local dfilter = RecipientFilter()
        dfilter:AddPlayer(activator)

        self.DestroyLoop = CreateSound( self, "dbd/unknown/power/husk_destroy_buildup.mp3",dfilter )
        self.DestroyLoop:SetSoundLevel(0)
        self.DestroyLoop:PlayEx(0.1,100)
        self.DestroyLoop:ChangeVolume(1,0.5)

        local dtime = self.MaxCharges*0.001
        self.User = activator
        self.DefaultFOV = activator:GetFOV()
        activator:SetNW2Entity('DBDPlayer_DispelTarget',self)
        activator:SetNWBool('DBDPlayer_Dispelling',true)
        activator:SetFOV(90, dtime)
        activator:ScreenFade(2,Color(0,0,0,130),dtime,1)
        local curseq = self:GetSequence()
        local seqname = self:GetSequenceName(curseq)
        if seqname == "Husk_Loop" then
            self:DoStandupSequence()
        end

        end
    end
end
------------------------------------------------
function ENT:Think()
    self:DBD_Rotate()
    self:DBD_EyeAngles()
    self:Activateself()
    self:DispelCharges()
    self:UserControls()
    self:CollisionStuff()
    self:NWValues()
    self:DoChatterCharges()

    self:NextThink(CurTime())
    return true
end
------------------------------------------------
function ENT:DoChatterCharges()
    if CurTime() > self.ChatterCD then
    local num = math.random(0,20)
    local value = num*self.ChatterRate

    self.ChatterCharges = math.min(10000,self.ChatterCharges + value)
    if self.ChatterCharges == 10000 then 
    self.ChatterCharges = 0 
    self:DoChatter() 
    self.ChatterCD = CurTime() + math.random(2,3) 
    end

    end
end
------------------------------------------------
function ENT:DoChatter()
    local mfilter = RecipientFilter()
    local nfilter = RecipientFilter()
    self.ExtraCD = CurTime() + 5

    mfilter:AddAllPlayers()
    nfilter:AddAllPlayers()

    for k,v in pairs(player.GetAll()) do
        if v:GetNW2Bool('DBDPlayer_Weakened',false) == true then
            mfilter:RemovePlayer(v)
        else
            nfilter:RemovePlayer(v)
        end
    end

    if self.ChatterSound then
    self.ChatterSound:Stop()
    end

    if self.NormalSound then
      self.NormalSound:Stop()
    end

    local chattervalues = {
    [1] = { mimicMin = 1,  mimicMax = 2,  normalMin = 1,  normalMax = 2  },
    [2] = { mimicMin = 3,  mimicMax = 5,  normalMin = 3,  normalMax = 5  },
    [3] = { mimicMin = 6,  mimicMax = 7, normalMin = 6,  normalMax = 7 }, -- :O
    [4] = { mimicMin = 8, mimicMax = 9, normalMin = 8, normalMax = 9 },
    [5] = { mimicMin = 10, mimicMax = 11, normalMin = 10, normalMax = 11 },
    [6] = { mimicMin = 12, mimicMax = 13, normalMin = 12, normalMax = 13 },
    [7] = { mimicMin = 14, mimicMax = 16, normalMin = 14, normalMax = 16 },
    [8] = { mimicMin = 17, mimicMax = 19, normalMin = 17, normalMax = 19 },
    [9] = { mimicMin = 20, mimicMax = 22, normalMin = 20, normalMax = 22 },
    [10] = { mimicMin = 23, mimicMax = 26, normalMin = 23, normalMax = 25 }
    }

    local random = math.random

    local range = chattervalues[self.ChatterSet]

    if range then
    local basePath = "dbd/unknown/" .. self.Gender .. "/dialogue/"

    local mimicPath = basePath .. "mimic/callout_" .. random(range.mimicMin, range.mimicMax) .. ".mp3"
    local normalpath = basePath .. "normal/callout_" .. random(range.normalMin, range.normalMax) .. ".mp3"

    self.ChatterSound = CreateSound(self, mimicPath, mfilter)
    self.NormalSound = CreateSound(self, normalpath, nfilter)

    end 

    if self.ChatterSound then
	self.ChatterSound:SetSoundLevel(70)
	self.ChatterSound:PlayEx(1,100)
    end
    
    if self.NormalSound then
	self.NormalSound:SetSoundLevel(70)
	self.NormalSound:PlayEx(1,90)
    end

    self.ChatterSet = math.min(10,self.ChatterSet + math.random(1,2))

    if self.ChatterSet == 10 then
    self.ChatterSet = math.random(1,3)
    end

end
------------------------------------------------
function ENT:NWValues()
    self:SetNW2Int('DBDHusk_MaxCharges',self.MaxCharges)
    self:SetNW2Bool('DBDHusk_CDReady',CurTime() > self.UseCD)
end
------------------------------------------------
function ENT:CollisionStuff()
    if self:GetCollisionGroup() != COLLISION_GROUP_DEBRIS and !IsValid(self.User) then
			local ktrace = util.TraceHull({
				start = self:GetPos(),
				endpos = self:GetPos() + self:GetForward()*4,
				ignoreworld = true,
				filter = self,
				mins = Vector( Vector(-8.25, -8.25, 0) ),
				maxs = Vector( Vector(8.25, 8.25, self.CollisionBounds.z) )
				})
				if IsValid(ktrace.Entity) then
                local class = ktrace.Entity:GetClass()
                if string.find(tostring(class),"npc_drg_dbd") then
            -- Store the old collision group
        local oldGroup = self:GetCollisionGroup()
    
        -- Set to a group that passes through things
        self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)

        -- Re-enable collision after X seconds
        timer.Simple(0.2, function()
        if IsValid(self) then
            self:SetCollisionGroup(oldGroup)
        end
        end)

        end

    end
    end
end
------------------------------------------------
function ENT:UserControls()
    if IsValid(self.User) and self.User:IsPlayer()  then

        local ply = self.User
        local usedown = ply:KeyDown(IN_USE)
        local usecd = self.UseCD

        if !ply:Alive() then
        self:ResetUser(ply)
        self.User = nil
        end

        if CurTime() > usecd and usedown then
            self:CancelDispel(ply)
            if !self.Active then
            self:Disableself()
            self.ActivateCD = CurTime() + (self.ResetT*0.5)
            end 
        end

    end
end
------------------------------------------------
function ENT:CancelDispel()
    if IsValid(self.User) then self:ResetUser(self.User) end
    self.UseCD = CurTime() + 1.5

    if self.StalkLoop then
    self.StalkLoop:ChangeVolume(1,0.5)
    end

    if self.DestroyLoop then
    self.DestroyLoop:Stop()
    end

    if self.User:IsPlayer() then
    local ply = self.User
    ply:SetNW2Entity('DBDPlayer_DispelTarget',nil)
    self:SetNW2Int('DBDHusk_CurCharges',0)
    ply:ScreenFade(SCREENFADE.PURGE, Color(0, 0, 0, 0), 0, 0)
    if !IsValid(self:GetOwner()) then
    ply:ApplyUVX(self:GetOwner(),self.UVXMaxCharges,self.DrainRate)
    self:CreateEffectModel(ply)
    
    local ufilter = RecipientFilter()
    ufilter:AddPlayer(ply)
	self.UVXSound = CreateSound( self, "dbd/unknown/power/projectile_infect.mp3",ufilter )
	self.UVXSound:SetSoundLevel(0)
	self.UVXSound:PlayEx(1,100)

    end
    end

    self.User = nil
end
------------------------------------------------
function ENT:CreateEffectModel(ent)
		if !IsValid(ent:GetNW2Entity('DBDEnt_WeakenedMdl',nil)) then
		local mdl = ents.Create("prop_dynamic") 
		mdl:SetModel("models/dbd/wepmodels/unknown_weakeffect.mdl")
		mdl:SetPos(ent:GetPos())
		mdl:SetParent(ent)
		mdl:Spawn()

		ent:SetNW2Entity('DBDEnt_WeakenedMdl',mdl)
		end
end
------------------------------------------------
function ENT:DispelCharges()
    if (IsValid(self.User) || IsValid(self.Survivor)) and CurTime() > self.CCD then
        self.DCharges = math.min(self.MaxCharges,self.DCharges + 16)
        self:SetNW2Int('DBDHusk_CurCharges',self.DCharges)
        if self.DCharges == self.MaxCharges then self:Dispelself() end
    end
end
------------------------------------------------
function ENT:Dispelself()
    self.UseCD = CurTime() + 1

    ----- effects -----
	local effect = EffectData()
	effect:SetEntity( self)
	effect:SetOrigin(self:GetPos())
	util.Effect( "dbd_dispel", effect, true, true )

    if IsValid(self.WeaponEnt) then
	local effect2 = EffectData()
	effect2:SetEntity( self.WeaponEnt)
	effect2:SetOrigin(self:GetPos())
	util.Effect( "dbd_dispel", effect2, true, true )
    end

    timer.Simple(0.45,function() if IsValid(self) then self:Remove() end end)
end
------------------------------------------------
function ENT:Activateself()
    if !self.Active and !IsValid(self.User) and CurTime() > self.ActivateCD then
    self.UseCD = CurTime() + 1
    self.Active = true
    self.ActivateCD = CurTime() + 1
    self:DoStandupSequence()
    end
end
------------------------------------------------
function ENT:Disableself()
    self.ActivateCD = CurTime() + self.ResetT
    self.Active = false
    self:ResetSequenceInfo()
    self:ResetSequence("Husk_IN")
    self:SetSequence("Husk_IN")
    local dur = self:SequenceDuration("Husk_IN")
    timer.Simple(dur,function() if IsValid(self) then
    self:ResetSequenceInfo()
    self:ResetSequence("Husk_Loop")
    self:SetSequence("Husk_Loop")
    end end)
end
------------------------------------------------
function ENT:DoStandupSequence()
    self:ResetSequenceInfo()
    self:ResetSequence("Husk_OUT")
    self:SetSequence("Husk_OUT")
    local dur = self:SequenceDuration("Husk_OUT")
    timer.Simple(dur,function() if IsValid(self) then
    self:ResetSequence("Idle")
    self:SetSequence("Idle")
    end end)
end
------------------------------------------------
function ENT:DBD_Rotate()
    if IsValid(self.User) and self.User:IsPlayer() then
    local prop = self
    local target = self.User
    local turnSpeed = 3
    if IsValid(prop) and IsValid(target) then
     
        local targetDir = (target:GetPos() - prop:GetPos()):Angle()
        targetDir.p = 0
        targetDir.r = 0

        local currentAng = prop:GetAngles()
        local newAng = LerpAngle(turnSpeed * FrameTime(), currentAng, targetDir)

        prop:SetAngles(newAng)
    end
end
end
------------------------------------------------
function ENT:DBD_EyeAngles()
    if IsValid(self.User) and self.User:IsPlayer() then
    local ply = self.User
    -- 1. Get current eye angles
    local currentAng = ply:EyeAngles()
    local speed = 0.05
    
    -- 2. Calculate direction to entity
    local targetPos = self:GetPos() + self:GetUp()*70
    local eyePos = ply:GetShootPos()
    local targetAng = (targetPos - eyePos):Angle()
    local newAng = LerpAngle(speed, currentAng, targetAng)
    
    -- 4. Apply new angles
    ply:SetEyeAngles(newAng)
    end
end

------------------------------------------------
function ENT:ResetUser(ply)
    self.UseCD = CurTime() + 1
    ply:SetNWBool('DBDPlayer_Dispelling',false)
    self:SetNW2Int('DBDHusk_CurCharges',0)
    local eyeang = ply:EyeAngles()
    ply:SetFOV(self.DefaultFOV, 0.25)
    ply:SetEyeAngles(Angle(eyeang.x,eyeang.y,0))
    ply:SetNW2Entity('DBDPlayer_DispelTarget',nil)
    
end
------------------------------------------------
function ENT:OnRemove()
    self:EmitSound("dbd/unknown/power/husk_despawn_whoosh_"..math.random(1,3)..".mp3",70,100)

    if IsValid(self.User) then
    local ply = self.User
        self:ResetUser(ply)
    end

    if self.StalkLoop then
        self.StalkLoop:Stop()
    end

    if self.DestroyLoop then
    self.DestroyLoop:Stop()
    end

    if self.ChatterSound then
    self.ChatterSound:Stop()
    end

    if self.NormalSound then
      self.NormalSound:Stop()
    end
end

end
