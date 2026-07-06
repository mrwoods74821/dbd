AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.HasOwner = false 
ENT.IsDBDItem = true
ENT.HasBonusDMG = true
ENT.Pierce = false
ENT.RenableDur = 0
ENT.RenableTime = 20
ENT.UseCD = 0
ENT.RemoveCharges = 0

ENT.CrowScale = 1.25

ENT.NonLethalDmg = 5
ENT.LethalDmg = 25
ENT.BonusDmg = 15
ENT.BonusDmgDist = 150
ENT.BonusDmgOrigin = Vector(0,0,0)

function ENT:Initialize()
	self.BonusDmgOrigin = self:GetPos()
	self:SetModel( "Models/dbd/artist_crow.mdl" )
	self:SetModelScale(0)
	self:SetModelScale(self.CrowScale,0.25)
	
	
	self:SetSolid( SOLID_NONE )
	self:SetRenderMode(RENDERMODE_TRANSCOLOR)
	self:SetColor(Color(218,218,218,106))
	self:SetMoveType(8)
	self:SetSolidFlags(4)
	timer.Simple(0.01,function() if IsValid(self) then
	self:ResetSequence(3)
	self:ResetSequenceInfo()
	self:SetSequence(3)  
	self:SetPos(self:GetPos() + Vector(0,0,50))
	timer.Simple(self:SequenceDuration(3),function() if IsValid(self) then
	self:ResetSequence(1)
	self:ResetSequenceInfo()
	self:SetSequence(1) 
	end end)
	
	
	end end)
	self:EmitSound("dbd/artist/crowspawn"..math.random(1,5)..".mp3",75,math.random(95,105))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Charge()
	self.Enabled = true
	self:SetNWBool('DBDCrow_Enabled',true)
	self.RemoveCharges = 100
	self:ResetSequence(2)
	self:ResetSequence(1)
	self:ResetSequenceInfo()
	self:SetSequence(2) 
	
end

function ENT:IsViableTarget(v)

	if v:IsNPC() || v:IsPlayer() || v:IsNextBot() then
	return true
	end
end

function ENT:IsHostile(v)
	local Owner = self:GetOwner()
	
		if IsValid(Owner) then
		
		if Owner:Disposition(v) == D_HT then
		return true
		end
	
		end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	local Owner = self:GetOwner()
	if self.Enabled == true then
	self:SetVelocity(self:GetForward()*450)
	self:DoRemoveCharges()
	for k,v in pairs(ents.FindInSphere(self:GetPos(),80*self:GetModelScale())) do
		
	
		if self:IsViableTarget(v) and self:IsHostile(v) then
		self:DoCrowDamage(v,Owner)
		
		end
	end
	end
	
	if self.HasOwner == true and !IsValid(Owner) then
	self:Remove()
	end
	
	if IsValid(Owner) and !IsValid(Owner:GetNWEntity('DBDArtist_RemoveCrow',nil)) then
		Owner:SetNWEntity('DBDArtist_RemoveCrow',self)
	end
	
	
	-------- Bonus Damage Distance ------
	
	if self.Enabled == true && self.HasBonusDMG == true && self:GetPos():Distance(self.BonusDmgOrigin) > self.BonusDmgDist then
	self.HasBonusDMG = false
	end
end

function ENT:DoRemoveCharges()
	if !self:IsInWorld() then  
	self.RemoveCharges = math.max(0,self.RemoveCharges - 18)
	else
	self.RemoveCharges = math.min(100,self.RemoveCharges + 33)
	end

	if self.RemoveCharges == 0 then self:Remove() end
end

function ENT:DoCrowDamage(ent,Owner)
	if CurTime() > ent:GetNWInt('DBDCrow_DamageCD',0) then
		ent:SetNWInt('DBDCrow_DamageCD',CurTime() + 0.1)
		Owner:HitStinger()
		ent:DBDArtist_HitStinger()
		local dmg = DamageInfo()
		
			if IsValid(Owner) then
			dmg:SetInflictor(Owner)
			dmg:SetAttacker(Owner)
			else
			dmg:SetInflictor(self)
			dmg:SetAttacker(self)
			end	
	

		ParticleEffectAttach("artist_featherburst",4,self,1)
		--------------- Swarm status ---------------------
		if ent:GetNWBool('DBDArtist_Swarmed',false) == false then
		
		dmg:SetDamage(self.NonLethalDmg)
		
		local crows = ents.Create("artist_crowswarmdbd")
		ent:SetNWBool('DBDArtist_Swarmed',true)
		crows:SetPos(ent:GetPos() + ent:GetUp()*40)
		crows:SetParent(ent)
		crows:SetNWEntity('DBDCrow_Target',ent)
		crows:Spawn()
		ParticleEffectAttach("artist_crowswarm",4,ent,1)
		ent:SetNWEntity('DBDVictim_CrowSwarm',crows)
		else
		dmg:SetDamage(self.LethalDmg)
			if IsValid(ent:GetNWEntity('DBDVictim_CrowSwarm',nil)) then
			ent:GetNWEntity('DBDVictim_CrowSwarm',nil).LatchCharges = 0
			end
		
		end
		
		if self.HasBonusDMG == true then
		dmg:SetDamage(dmg:GetDamage() + self.BonusDmg)
		end
				
		
		
		ent:TakeDamageInfo(dmg)
		
		
		if self.Pierce == false then
		self:Remove()
		end
	end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 