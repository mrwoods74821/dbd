AddCSLuaFile("shared.lua")
AddCSLuaFile("cl_init.lua")
include("shared.lua")

function ENT:Initialize()
	self:SetModel(self.Model)
	self:SetMoveType(MOVETYPE_NONE)
	self:SetSolid(SOLID_NONE)
	self:AddEFlags(EFL_NO_PHYSCANNON_INTERACTION)
	self:AddFlags(FL_NOTARGET)
	self:SetUseType(SIMPLE_USE)

	self:SetOpen(false)
	self:SetClosed(false)

	local seq = self:LookupSequence("idleclose")
	if seq and seq > 0 then
		self:ResetSequenceInfo()
		self:SetSequence(seq)
	end

	self.AmbientSound = nil
	self.AmbientRestartTimer = nil

	for _, snd in ipairs(self.SoundsOpen) do util.PrecacheSound(snd) end
	for _, snd in ipairs(self.SoundsTinker) do util.PrecacheSound(snd) end
	for _, snd in ipairs(self.SoundsShut) do util.PrecacheSound(snd) end
	for _, snd in ipairs(self.SoundsAmbience) do util.PrecacheSound(snd) end
end

-- Build a filter that sends the sound to every player, bypassing PVS/PAS checks.
local function AllPlayersFilter()
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	return filter
end

-- Play a one-shot spatialized sound from the hatch.
function ENT:PlayHatchSound(path, level)
	if not IsValid(self) then return end
	local filter = AllPlayersFilter()
	local patch = CreateSound(self, path, filter)
	if patch then
		patch:SetSoundLevel(level or 85)
		patch:PlayEx(1, 100)
		-- Keep the patch referenced so Lua GC doesn't kill the sound mid-play.
		self.ActiveHatchSounds = self.ActiveHatchSounds or {}
		local idx = #self.ActiveHatchSounds + 1
		self.ActiveHatchSounds[idx] = patch
		timer.Simple(5, function()
			if IsValid(self) and self.ActiveHatchSounds then
				self.ActiveHatchSounds[idx] = nil
			end
		end)
	end
	return patch
end

function ENT:Open()
	if self:GetOpen() or self:GetClosed() then return end

	self:SetOpen(true)
	self:SetClosed(false)

	-- Tinker/lock sound at the start of the opening sequence.
	local tinker = self.SoundsTinker[math.random(#self.SoundsTinker)]
	self:PlayHatchSound(tinker, 85)

	local seq = self:LookupSequence("open")
	local dur = 0.1
	if seq and seq > 0 then
		self:ResetSequenceInfo()
		self:SetSequence(seq)
		dur = self:SequenceDuration()
	end

	-- Sliding/swinging sound during the open animation.
	timer.Simple(math.Clamp(dur * 0.25, 0.05, 0.3), function()
		if not IsValid(self) or self:GetClosed() then return end
		local slide = self.SoundsOpen[math.random(#self.SoundsOpen)]
		self:PlayHatchSound(slide, 85)
	end)

	-- Tinker/lock sound at the end of the opening sequence + ambience start.
	timer.Simple(math.max(dur, 0.01), function()
		if not IsValid(self) or self:GetClosed() then return end
		local idle = self:LookupSequence("idleopen")
		if idle and idle > 0 then
			self:SetSequence(idle)
		end
		local finish = self.SoundsTinker[math.random(#self.SoundsTinker)]
		self:PlayHatchSound(finish, 85)
		self:StartAmbience()
	end)
end

function ENT:StartAmbience()
	if self:GetClosed() or not self:GetOpen() then return end
	self:StopAmbience()

	local filter = AllPlayersFilter()
	self.AmbientSound = CreateSound(self, self.SoundsAmbience[1], filter)
	if not self.AmbientSound then return end

	self.AmbientSound:SetSoundLevel(70)
	self.AmbientSound:PlayEx(1, 100)
	self:ScheduleAmbienceRestart()
end

function ENT:ScheduleAmbienceRestart()
	if self.AmbientRestartTimer then
		timer.Remove(self.AmbientRestartTimer)
		self.AmbientRestartTimer = nil
	end

	self.AmbientRestartTimer = "DBD_HatchAmbience_" .. self:EntIndex()
	-- The ambient file is 7.53 seconds. Create a fresh patch each loop because
	-- restarting a finished CSoundPatch with PlayEx is unreliable.
	timer.Create(self.AmbientRestartTimer, 7.5, 1, function()
		if not IsValid(self) then return end
		if self:GetClosed() or not self:GetOpen() then return end
		self:StartAmbience()
	end)
end

function ENT:StopAmbience()
	if self.AmbientRestartTimer then
		timer.Remove(self.AmbientRestartTimer)
		self.AmbientRestartTimer = nil
	end
	if self.AmbientSound then
		self.AmbientSound:Stop()
		self.AmbientSound = nil
	end
end

function ENT:Close()
	if not self:GetOpen() or self:GetClosed() then return end

	self:SetOpen(false)
	self:SetClosed(true)

	self:StopAmbience()

	-- Play a hatch shut sound at the start of the closing sequence.
	local shut = self.SoundsShut[math.random(#self.SoundsShut)]
	self:PlayHatchSound(shut, 85)

	local seq = self:LookupSequence("close")
	local dur = 0.1
	if seq and seq > 0 then
		self:ResetSequenceInfo()
		self:SetSequence(seq)
		dur = self:SequenceDuration()
	end

	timer.Simple(math.max(dur, 0.01), function()
		if not IsValid(self) then return end
		local idle = self:LookupSequence("idleclose")
		if idle and idle > 0 then
			self:SetSequence(idle)
		end
	end)

	if DBD_BroadcastMsg then
		DBD_BroadcastMsg("The hatch has closed!")
	end
end

function ENT:KillerClose()
	if not self:GetOpen() or self:GetClosed() then return end

	self:SetOpen(false)
	self:SetClosed(true)

	self:StopAmbience()

	local snd = self.SoundsShut[math.random(#self.SoundsShut)]
	self:PlayHatchSound(snd, 85)

	local seq = self:LookupSequence("close")
	local dur = 0.1
	if seq and seq > 0 then
		self:ResetSequenceInfo()
		self:SetSequence(seq)
		dur = self:SequenceDuration()
	end

	timer.Simple(math.max(dur, 0.01), function()
		if not IsValid(self) then return end
		local idle = self:LookupSequence("idleclose")
		if idle and idle > 0 then
			self:SetSequence(idle)
		end
	end)

	if DBD_BroadcastMsg then
		DBD_BroadcastMsg("The hatch has been closed!")
	end
end

function ENT:Think()
	-- base_gmodentity ai entities are always active; no extra NextThink needed.
end

function ENT:UpdateTransmitState()
	return TRANSMIT_ALWAYS
end

function ENT:OnRemove()
	self:StopAmbience()
end
