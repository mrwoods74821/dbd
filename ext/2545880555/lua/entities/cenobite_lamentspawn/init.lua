AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.Cen = nil
ENT.Impacted = false
ENT.HarpoonDamage = 10
ENT.DamageCD = 0
ENT.ReelCD = 0
ENT.DirCD = 0
ENT.EffectCD = 0
ENT.VictimDefaultSpeed = 0


 
function ENT:Initialize()
	self:SetModel("models/dbd/items/lament_box.mdl")
	self:SetModelScale(2.5)
	self:SetSolid(SOLID_BBOX)
	self:SetUseType(SIMPLE_USE)
	self:SetCollisionGroup(1)
end

function ENT:Think()
	if CurTime() > self.EffectCD then
	self.EffectCD = CurTime() + math.random(2,4)
local vPoint = self:GetPos()
local effectdata = EffectData()
effectdata:SetOrigin( vPoint )
effectdata:SetMagnitude(5) 
effectdata:SetScale(0.00000001) 
effectdata:SetRadius(0.0000001) 
util.Effect( "Sparks", effectdata )	 
end
end

function ENT:OnRemove()
	for k,v in pairs(ents.FindByClass("npc_drg_dbdcenobite*")) do
	
	v.BoxSpawnCD = CurTime() + v.GracePeriod
	
	end
end

function ENT:Use(activator)

	if activator:IsPlayer() and !activator:HasWeapon("weapon_dbdlamentconfig") then
	activator:Give("weapon_dbdlamentconfig") 
	activator:SelectWeapon("weapon_dbdlamentconfig") 
	self:Remove()
	end
end
