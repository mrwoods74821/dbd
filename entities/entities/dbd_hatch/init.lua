AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.IsDBDItem = true
ENT.IsOpen = false
ENT.SoundLoop = NULL
ENT.SoundImpact = NULL
ENT.SoundSwitch = NULL
ENT.SoundSqueak = NULL
ENT.SoundUnlock = NULL
ENT.SoundsCloseImpact = {
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_02.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_03.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_04.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_05.ogg"
}
ENT.SoundsCloseMetalSwitch = {
	"dbd/interactable_objects/hatch/sfx_hatch_close_metal_switch_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_metal_switch_02.ogg"
}
ENT.SoundsCloseLock = {
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_lock_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_lock_03.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_lock_05.ogg"
}
ENT.SoundsCloseSqueak = {
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_squeak_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_squeak_02.ogg"
}
ENT.SoundsOpenSqueak = {
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_squeak_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_close_squeak_02.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_squeak_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_squeak_02.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_squeak_03.ogg"
}
ENT.SoundsOpenUnlock = {
	"dbd/interactable_objects/hatch/sfx_hatch_open_unlock_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_unlock_02.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_unlock_03.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_open_unlock_04.ogg"
}

function ENT:Initialize()
	self:SetModel("models/dbd/interactable_objects/hatch/hatch_ref.mdl")
	self:SetSolid(SOLID_VPHYSICS)
	self:AddEFlags(EFL_NO_PHYSCANNON_INTERACTION)
	self:AddFlags(FL_NOTARGET)
	self:SetSequence(self:LookupSequence("IdleClose"))
end

function ENT:Think()
	local dist = 52.5 * 8

	for k, ent in ipairs(ents.FindInSphere(self:GetPos(), dist)) do
		if not ent:IsPlayer() and not ent:IsNPC() and not ent:IsNextBot() or ent == self then continue end
		if ent:GetPos():DistToSqr(self:GetPos()) <= dist * dist then
		if not self.IsOpen then self:Open() return else return end
		end
	end

	if self.IsOpen then self:Close() end
end

function ENT:OnRemove()
	if self.SoundLoop != NULL and self.SoundLoop:IsPlaying() then
		self.SoundLoop:Stop()
	end
end

function ENT:Open()
	if self.IsOpen then return end
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	self.SoundLoop = CreateSound(self, "dbd/interactable_objects/hatch/Hatch_Open_Loop_Mix_Bounce.wav", filter)
	self.SoundSqueak = CreateSound(self, self.SoundsOpenSqueak[math.random(#self.SoundsOpenSqueak)], filter)
	self.SoundUnlock = CreateSound(self, self.SoundsOpenUnlock[math.random(#self.SoundsOpenUnlock)], filter)
	self.SoundLoop:PlayEx(0, 100)
	self.SoundSqueak:Play()
	self.SoundUnlock:Play()
	self.SoundLoop:ChangeVolume(1, 0.5)
	self:SetSequence(self:LookupSequence("Open"))
	ParticleEffectAttach("hatch_fog", PATTACH_ABSORIGIN_FOLLOW, self, 0)
	self.IsOpen = true
end

function ENT:Close()
	if not self.IsOpen then return end
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	self.SoundImpact = CreateSound(self, self.SoundsCloseImpact[math.random(#self.SoundsCloseImpact)], filter)
	self.SoundSwitch = CreateSound(self, self.SoundsCloseMetalSwitch[math.random(#self.SoundsCloseMetalSwitch)], filter)
	self.SoundSqueak = CreateSound(self, self.SoundsCloseSqueak[math.random(#self.SoundsCloseSqueak)], filter)
	self.SoundUnlock = CreateSound(self, self.SoundsCloseLock[math.random(#self.SoundsCloseLock)], filter)
	timer.Simple(0.15, function()
		if self:IsValid() then
			self.SoundImpact:Play()
		end
	end)
	self.SoundSwitch:Play()
	self.SoundSqueak:Play()
	self.SoundUnlock:Play()
	self.SoundLoop:Stop()
	self:SetSequence(self:LookupSequence("Close"))
	self:StopParticles()
	self.IsOpen = false
end