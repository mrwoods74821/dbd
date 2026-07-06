AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.Spawnable = false
ENT.BannerTime = 10
ENT.Circle = nil
ENT.EffectCD = 0

ENT.BannerSound = nil
ENT.BannerSound2 = nil
ENT.BannerSCD = 0

ENT.BLoop = nil

function ENT:Initialize()
	local Owner = self:GetOwner()
	local spawntime = Owner.BannerTime
	self:SetModel("models/dbd/guards/assassin_banner.mdl")
	self:SetSolid(SOLID_OBB)
	self:SetModelScale(0,0)
	self:SetModelScale(1,spawntime)
	self:DBD_StartFireSound()
	
	if IsValid(Owner) then
	timer.Simple(spawntime,function() if IsValid(self) then self:SetNWBool('DBDStand_On',true) self.Enabled = true self:DoBannerSound() end end)
	
	self.Circle = ents.Create("prop_physics")
	
	self.Circle:SetModel("models/dbd/guards/guard_sightline.mdl")
	self.Circle:SetParent(self)
	self.Circle:AddEffects(EF_BONEMERGE)
	self.Circle:SetPos(self:GetPos())
	self.Circle:SetPoseParameter("height",55)
	self.Circle:DrawShadow(false)	
	self.Circle:SetModelScale(0,0)
	self.Circle:SetModelScale(0.15,spawntime)
	self.StandLight = ents.Create("light_dynamic")
	self.StandLight:SetKeyValue("distance", "120")
	self.StandLight:SetKeyValue("brightness", "0.033")
	self.StandLight:SetLocalPos(self:GetPos() + self:GetUp()*15)
	self.StandLight:Fire("Color", "0 255 0")
	self.StandLight:SetParent(self)
	self.StandLight:Spawn()
	self.StandLight:Activate()
	self.StandLight:Fire("TurnOn", "", 0)
	self:DeleteOnRemove(self.StandLight)
	end
end
------------------------------------------------
function ENT:DBD_StartFireSound()
	local bsnd = Sound("dbd/knight/objects/flag_fire.mp3")

	local bfilter = RecipientFilter()
	bfilter:AddAllPlayers()
	self.BLoop = CreateSound( self, bsnd,bfilter)
	
	self.BLoop:PlayEx(0.1,100)
	self.BLoop:ChangeVolume(1,3)
	self.BLoop:SetSoundLevel(75)
end
------------------------------------------------
function ENT:DoBannerSound()
	local Owner = self:GetOwner()
	local Leader = Owner:GetOwner()
	if IsValid(Owner) then
	local vic = Owner.Target
	
	if CurTime() > self.BannerSCD then
	
	---------------------------- Sound part --------------------------------------------
		local globalf = RecipientFilter()
		local privatef = RecipientFilter()
		local stinger = Sound("dbd/knight/objects/banner_stinger.mp3")
		
		--------- play two individual sounds, one normal scream that everyone but the targets hear, and one that plays 2D only for the target ------------
		
		globalf:AddAllPlayers()
		
		if vic:IsPlayer() then
		globalf:RemovePlayer(vic)
		privatef:AddPlayer(vic)
		end
		
			if IsValid(Leader) and Leader:IsPossessed() then
			privatef:AddPlayer(Leader:GetPossessor())
			globalf:RemovePlayer(Leader:GetPossessor())
			end
		
		------------- play sound --------------------
		self.BannerSCD = CurTime() + 1
		
		self.BannerSound = CreateSound( self, stinger, globalf )
		self.BannerSound:SetSoundLevel(100) 
		self.BannerSound:PlayEx(1,100)
		
		self.BannerSound2 = CreateSound( self, stinger, privatef )
		self.BannerSound2:SetSoundLevel(0) 
		self.BannerSound2:PlayEx(1,100)
	
	end


	end
end

function ENT:SetupStandard(mdl,spawntime)
	self:SetModel(mdl)
	self:SetModelScale(1,spawntime)
	
end

function ENT:Think()
	if !IsValid(self:GetOwner()) then
	self:Remove()
	end
	
	if CurTime() > self.EffectCD then
	self.EffectCD = CurTime() + 10
	ParticleEffectAttach("knight_standardbase",1,self,1)
	ParticleEffectAttach("knight_standardpassive",1,self,1)
	end
	
	
	
	local vic = self:GetNWEntity('DBDKnight_Target',nil)
	local Owner = self:GetOwner()
	if IsValid(vic) and !vic:IsPlayer() and self.Enabled and self:GetPos():Distance(vic:GetPos()) < 50 and CurTime() > Owner.BRemoveCD then
	Owner:DoExpire() self:Remove()
	end
end
 
 
function ENT:Use(ent)
	local Owner = self:GetOwner()
	if ent:IsPlayer() and  self.Enabled and ent:GetNWBool('DBDKnight_Hunted',false) == true and CurTime() > Owner.BRemoveCD then
	Owner:DoExpire() 
	self:EmitSound("dbd/knight/objects/grabbed_sound.mp3",80,100)
	self:EmitSound("dbd/knight/objects/grabbed_stinger.mp3",80,100)
	self:Remove() 
	end 
end

function ENT:OnRemove()
	if self.BLoop then self.BLoop:Stop() end
end