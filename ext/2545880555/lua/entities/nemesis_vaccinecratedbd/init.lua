AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.UseCD = 0

function ENT:Initialize()
	self:SetModel( "models/dbd/items/dbd_vaccinecrate.mdl" ) 
	self:SetSolid( 2 )
	self:SetCollisionBounds(self:GetModelBounds())
	self:ResetSequenceInfo()
	

	timer.Simple(0.05,function() if IsValid(self) then 
	self:SetCustomStats() 
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()

	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Use(activator)
	if CurTime() > self.UseCD then
	local dur = self:SequenceDuration(2) + 1
	self:SetNWBool('DBDCrate_Opened',true)
	self:SetBodygroup(1,1)
	self.UseCD = CurTime() + dur
	self:ResetSequenceInfo()
	self:ResetSequence(2)
	self:SetSequence(2)
	self:EmitSound("items/ammocrate_open.wav",80,math.random(95,105))
	activator:DBDReveal_VaccineCrate()
	timer.Simple(0.75,function() if IsValid(activator) and IsValid(self) and activator:IsPlayer() and !IsValid(activator:GetWeapon("weapon_dbdnemvaccine")) then
	activator:Give("weapon_dbdnemvaccine")
	self:EmitSound("items/ammo_pickup.wav",80,math.random(90,110))
	end end)
	timer.Simple(dur - 1,function() if IsValid(self) then
	self:SetBodygroup(1,0)
	self:EmitSound("items/ammocrate_close.wav",80,math.random(90,110))
	self:SetNWBool('DBDCrate_Opened',false)
	end end)
	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 