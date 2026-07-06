AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Armed = false
ENT.BeingUsed = false
ENT.OutlineModel = nil
ENT.RemoveTime = 4
ENT.Factions = {"FACTION_DBDDEMOGORGON"}
ENT.PortalHealth = 100
ENT.DecayTime = 240

ENT.IdleSoundCD = 0
ENT.IdleSet = 1


function ENT:Initialize()
	self.IdleSoundCD = CurTime() + math.random(4,10)
	self:SetModel( "models/dbd/demogorgon_portal.mdl" ) 
	self:SetSolid( SOLID_OBB )
	self:SetCollisionGroup(2)
	self:SetCollisionBounds(self:GetModelBounds())
	self:SetHealth(self.PortalHealth)
	self:SetModelScale(0,0)
	self:SetModelScale(1,1)
	self:EmitSound("dbd/demogorgon/portal_spawn"..math.random(1,3)..".mp3",75,math.random(95,105))
	timer.Simple(1,function() if IsValid(self) then self.Armed = true end end)
	timer.Simple(self.DecayTime,function() if IsValid(self) and self.Armed == true then
	self:TakeDamage(self:Health()) end end)
end

function ENT:OnTakeDamage(dmg)
	if self.Armed == true then
	self:TakePhysicsDamage(dmg)
	local attacker = dmg:GetAttacker()
	if(self:Health() <= 0) then return end
 
	self:SetHealth(math.max(0,self:Health() - dmg:GetDamage()))
 
	if(self:Health() <= 0) then
		self:DoDeath(attacker)
	end
	end
end
function ENT:DoDeath(attacker)
	self.Armed = false
	self:DrG_DeathNotice(attacker, attacker)
	self:ResetSequence(4)
	self:SetSequence(4)
	self:SetModelScale(0.5,self.RemoveTime*2)
	self:EmitSound("dbd/demogorgon/portal_destroy"..math.random(1,2)..".mp3",100,math.random(95,105))
	timer.Simple(self.RemoveTime,function() if IsValid(self) then self:Remove() end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:DoRelationships()
	self:PushAway()
	self:IdleSounds()
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IdleSounds()
	if self.IdleSet == 1 and CurTime() > self.IdleSoundCD then
	
	self.IdleSoundCD = CurTime() + math.random(6,16)
	
	self:EmitSound("dbd/demogorgon/portal_idle"..math.random(1,2)..".mp3",75,100)
	self.IdleSet = 2
	
	end
	
	if self.IdleSet == 2 and CurTime() > self.IdleSoundCD then
	
	self.IdleSoundCD = CurTime() + math.random(6,16)
	
	self:EmitSound("dbd/demogorgon/portal_idle"..math.random(3,4)..".mp3",75,100)
	self.IdleSet = 1
	
	end

end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoRelationships()
	if IsValid(self:GetOwner()) then
	local Owner = self:GetOwner()
	

	if Owner:GetClass() == "npc_drg_dbddemogorgonteam" then

		for k,v in pairs(ents.FindByClass("npc_drg_dbd*")) do
		v:SetEntityRelationship(self,D_LI,99)
		end
	
	elseif Owner:GetClass() == "npc_drg_dbddemogorgon" then
	
		for k,v in pairs(ents.FindByClass("npc_drg_dbddemogorgon*")) do
		v:SetEntityRelationship(self,D_LI,99)
		end
		
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
  function ENT:SetTeam(team)
    local current = self:Team()
    self:SetNW2Int("DrGBaseTeam", team)
    if team ~= current then self:UpdateRelationships() end
  end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PushAway()
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove() 
end
 