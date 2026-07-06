AddCSLuaFile( "shared.lua" )
include('shared.lua')

-- Misc --
ENT.PrintName = "Flame Turret"

function ENT:Initialize()
	self:SetModel("models/dbd/xeno_turret.mdl")
	self:SetHealth(60)

	local mins = Vector(0,0,0)
	local max = Vector(5,5,25)
	self:SetCollisionBounds(mins,max)
	self:SetSolid( 2 )
end
-----------------------------------------------------------
function ENT:Think()
	local pos = Entity(1):GetPos()
	local selfpos = self:GetPos()
	local angle = (pos - selfpos):Angle()
	angle:Normalize()
	print(angle.y)
	self:SetPos(self:GetPos())
end
------------------------------------------------   
function ENT:DoEnemyPoseParameters()
	local pos = self:GetPos() + self:GetUp()*75
	local aimvec = self:GetAimVector()*999999
	local trace = self:DrG_TraceLine(aimvec,{start = pos})
	self:AimAt(trace.HitPos)
end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:AimAt(pos)
    self:DirectPoseParametersAt(pos, "aim", self:GetPos() + self:GetForward()*55)
  end