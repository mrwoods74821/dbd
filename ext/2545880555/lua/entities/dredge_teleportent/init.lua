AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.HasOwner = false 
ENT.IsDBDItem = true
ENT.HasBonusDMG = true
ENT.Pierce = false
ENT.CanTP = false
ENT.TPCD = 0
ENT.RenableDur = 0
ENT.RenableTime = 20
ENT.UseCD = 0
ENT.RemoveCharges = 0
ENT.Locker = nil
ENT.CrowScale = 1.25
ENT.RotateCD = 0

ENT.NonLethalDmg = 5
ENT.LethalDmg = 25
ENT.BonusDmg = 15
ENT.BonusDmgDist = 150
ENT.BonusDmgOrigin = Vector(0,0,0)

ENT.CrowModel = nil

function ENT:Initialize()
	self.TPCD = CurTime() + 6
	self.RotateCD = CurTime() + 3
	self:SetModel( "models/hunter/blocks/cube025x025x025.mdl" )
	self:SetModelScale(5,1)
	self:SetNoDraw(true)
	self:SetSolid( SOLID_NONE )
	self:SetColor(Color(218,218,218,106))

	self:SetMoveType(8)
	self:SetSolidFlags(4) 
	
	
end
function ENT:DoRemoveTimers(dur)
	timer.Simple(dur,function() if IsValid(self) then self:Remove() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	local Owner = self:GetOwner()
	
	if IsValid(self.Locker) and IsValid(Owner) then
	local lock = self.Locker
	
	if lock:GetPos():Distance(self:GetPos()) <= 175 then
	self:Remove()
	end
	
	if IsValid(lock) then
	local vec1 = self:GetPos()
	local vec2 = lock:WorldSpaceCenter()
	self:SetAngles(( vec2 - vec1 ):Angle())
	end

	end
	
	self:NextThink(CurTime())
	return true
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	 Owner:Ply_FinishTP()
	 end 
end 
 