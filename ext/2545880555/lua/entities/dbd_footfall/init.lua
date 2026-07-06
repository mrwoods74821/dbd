AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Footfall"

ENT.IsDBDItem = true
ENT.ForwardOffset = 0
ENT.FootCD = 0

ENT.SoundTbl_FootStep = {"dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav"}

ENT.StepSoundLevel = 90
ENT.StepVolume = 1
ENT.StepSound = nil

function ENT:Initialize()
	self:SetModel("models/dbd/wepmodels/chucky_foot.mdl")
	self:SetModelScale(2,0)
	self:SetNoDraw(true)
	timer.Simple(math.random(1,1.25),function() if IsValid(self) then self:Remove() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PlaceFootfall()

	local foot = ents.Create("prop_dynamic")
	foot:SetModel("models/dbd/wepmodels/chucky_foot.mdl")
	foot:SetNWBool('DBDChucky_footfall',true)
	foot:SetModelScale(0,0)
	foot:SetModelScale(1,0.5)
	timer.Simple(0.7,function() if IsValid(foot) then foot:SetModelScale(0,0.5) end end)
	timer.Simple(1.25,function() if IsValid(foot) then foot:Remove() end end)
	foot:SetSolid(SOLID_NONE)
	foot:SetMoveType(0)
	foot:SetMoveCollide(0)
	self.ForwardOffset = self.ForwardOffset + 20

	self:PlayFSound(foot)


	if self.FootDir == "RIGHT" then
		self.FootDir = "LEFT"
		foot:SetPos(self:GetPos() + self:GetRight()*5 + self:GetForward()*self.ForwardOffset)
	else
		self.FootDir = "RIGHT"
		foot:SetPos(self:GetPos() + self:GetRight()*-5 + self:GetForward()*self.ForwardOffset)
	end
	foot:SetAngles(self:GetAngles())
	foot:Spawn()
end
function ENT:PlayFSound(foot)
	local filter = RecipientFilter()
	filter:AddAllPlayers()
	local sound = CreateSound(foot,table.Random(self.SoundTbl_FootStep),filter)
	sound:SetSoundLevel(self.StepSoundLevel)
	
	sound:PlayEx(0.1,math.random(95,105))
	sound:ChangeVolume(1,0.5)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:FootstepSurfaceCode() 
	local pos = self:GetPos() + self:GetUp()*8
	local ang = self:GetUp()*-30
	local tracedata = {}
	tracedata.start = pos 
	tracedata.endpos = pos + (ang*50)
	tracedata.filter = self
	local trace = util.TraceLine(tracedata)
	if trace.MatType == 85 || 68 and trace.HitWorld then
self.SoundTbl_FootStep = { "dbd/shared/boots/dirtstep1.wav","dbd/shared/boots/dirtstep2.wav", "dbd/shared/boots/dirtstep3.wav", "dbd/shared/boots/dirtstep4.wav" } end
self.StepVolume = 0.45
	if trace.MatType == 67 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.35
	if trace.MatType == 84 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/concretestep1.wav","dbd/shared/boots/concretestep2.wav", "dbd/shared/boots/concretestep3.wav", "dbd/shared/boots/concretestep4.wav" } end
self.StepVolume = 0.25
	if trace.MatType == 77 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/metalstep1.wav","dbd/shared/boots/metalstep2.wav", "dbd/shared/boots/metalstep3.wav", "dbd/shared/boots/metalstep4.wav" } end
self.StepVolume = 0.55
	if trace.MatType == 87 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/woodstep1.wav","dbd/shared/boots/woodstep2.wav", "dbd/shared/boots/woodstep3.wav", "dbd/shared/boots/woodstep4.wav" } end
self.StepVolume = 0.35
	if trace.MatType == 89 and trace.HitWorld then 
self.SoundTbl_FootStep = { "dbd/shared/boots/glasstep1.wav","dbd/shared/boots/glasstep2.wav", "dbd/shared/boots/glasstep3.wav", "dbd/shared/boots/glasstep4.wav" } end
self.StepVolume = 0.35
	if trace.MatType == 75 then 
self.SoundTbl_FootStep = { "dbd/shared/boots/snowstep1.wav","dbd/shared/boots/snowstep2.wav", "dbd/shared/boots/snowstep3.wav", "dbd/shared/boots/snowstep4.wav" } end
self.StepVolume = 0.35
end
------------------------------------------------  
function ENT:Custom_StopSound(sound) 
	if sound then sound:Stop()
	end
end
-----------------------------------------------------------
function ENT:Think()
	self:FootstepSurfaceCode()
	if CurTime() > self.FootCD then
		self.FootCD = CurTime() + 0.11
		self:PlaceFootfall()
	



	end
end
-----------------------------------------------------------