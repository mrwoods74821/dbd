AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.HasTape = true
ENT.RenableDur = 0
ENT.RenableTime = 20
ENT.UseCD = 0
ENT.TapeCD = 0 --- so players cant immedietly take and place tapes on the same tv
ENT.ConAddAmnt = 25
ENT.ConRmAmnt = 75


function ENT:Initialize()
	self:SetModel( "models/dbd/objects/onryo_tvoutline.mdl" )
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 