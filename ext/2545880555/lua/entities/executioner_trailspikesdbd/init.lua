AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.VJ_NPC_Class = {"CLASS_EXECUTIONER","CLASS_DBDTRAP"}
ENT.DamageCD = 0
ENT.RelationshipCD = 0
ENT.TargetCD = 0
ENT.Lifespan = 75
ENT.TrailDamageCD = 0
ENT.IsDBDItem = true

function ENT:Initialize()
 
	self:SetModelScale(0)
	self:SetModelScale(2,0.5)
	self:DrawShadow(false)

	self:SetModel( "models/dbd/pyramid_trail.mdl" )
	self:SetSolid( SOLID_VPHYSICS )  
	self:SetCollisionGroup(1)
	self:SetBodygroup(0,math.random(0,2))
	self:DropToFloor()
	
	timer.Simple(0.5,function() if IsValid(self) then
	self:SetModelScale(0,0.5)
	timer.Simple(0.5,function() if IsValid(self) then
	self:Remove()
	end end) end end)
end
