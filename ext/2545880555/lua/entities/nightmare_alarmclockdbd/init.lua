AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false

ENT.RenableDur = 0
ENT.RenableTime = 20
ENT.UseCD = 0


ENT.TickSound = nil
ENT.AlarmSound = nil

function ENT:Initialize()
	self:SetModel( "models/dbd/nightmare_alarmclock.mdl" ) 
	self:SetSolid( 2 )
	
	self.AlarmSound = CreateSound(self,"dbd/nightmare/alarmloop.wav")
	self.AlarmSound:SetSoundLevel(65)
	self.AlarmSound:PlayEx(0.15,100)
	
	self.TickSound = CreateSound(self,"dbd/nightmare/tickloop.wav")
	self.AlarmSound:SetSoundLevel(65)
	self.TickSound:PlayEx(0.15,100)
	
	
	self.AlarmSound:ChangeVolume(0)
	self.TickSound:ChangeVolume(0)

	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats() 
	
	self:DisableClock()
	
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

	self.RenableTime = Creator:GetInfoNum( "dbd_nightmare_alarmclocktime", 1 )


	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DisableClock()
	self.Enabled = false
	self.AlarmSound:ChangeVolume(0)
	self.TickSound:ChangeVolume(0.25,0.5)
	self.RenableDur = CurTime() + self.RenableTime
	local seq = self:LookupSequence("DownIdle")
	self:ResetSequence(seq)
	self:SetSequence(seq)	
	timer.Simple(self.RenableTime,function() if IsValid(self) then
	
	self:EnableClock()
	
	end end)

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:EnableClock()
	self.UseCD = CurTime() + 1.25
	self.Enabled = true
	self.AlarmSound:ChangeVolume(0.25,1)
	self.TickSound:ChangeVolume(0)
	local seqopen = self:LookupSequence("Respawn")
	self:ResetSequence(seqopen)
	self:SetSequence(seqopen)
	
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:InteractClock()
	local seqint = self:LookupSequence("Interact")
	self:ResetSequence(seqint)
	self:SetSequence(seqint)
	self.AlarmSound:ChangeVolume(1,1)
	timer.Simple(0.8,function() if IsValid(self) then self:EmitSound("dbd/nightmare/wakeup"..math.random(1,2)..".mp3",70,100) end end)
	timer.Simple(1.25,function() if IsValid(self) then

	self:DisableClock()
	
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Use(activator)
	if self.Enabled == true and CurTime() > self.UseCD then

	
	
	if activator:IsPlayer() then
	local ply = activator
	
	if ply:GetNWBool('DBDDreamWorld',false) == true then
	self.UseCD = CurTime() + 3
	self:InteractClock()
	
	ply:SetNWBool('DBDDreamWorld',false)
	ply:ConCommand("pp_sobel 0")
	ply:ConCommand("pp_colormod 0")	

	end
	end
	
	
	end
end


---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()

end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove() 
	if self.AlarmSound then self.AlarmSound:Stop() end
	if self.TickSound then self.TickSound:Stop() end
end
 