AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.Target = nil
ENT.RemoveCD = 0

function ENT:Initialize()
	self:SetModel( "models/dbd/singularity_assimilation.mdl" ) 
	self:SetSolid(SOLID_NONE)
	self:SetMoveType(MOVETYPE_NONE)
	self.RemoveCD = CurTime() + 0.1
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetUpTendrils()
	if IsValid(self.Target) then
		local target = self.Target

		local pos = target:GetPos() + target:GetUp()*50

		self:SetPos(pos + self:GetForward()*-14)
	end
end 
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:SetNWEntity('DBDAss_Target',self.Target)
	self:SetUpTendrils()
	if !IsValid(self.Target) then
		self:Remove()
	else
		local ta = self.Target
		self:SetParent(ta,1)

		if ta:GetNWBool('DBDSingu_Infected',false) == false and CurTime() > self.RemoveCD then
			self.RemoveCD = CurTime() + 1
			self:EmitSound("dbd/singularity/pods/destroy_"..math.random(1,3)..".mp3",70,math.random(95,110))
			self:DoRemoveSequence()
		end

	end
	
end
------------------------------------------------   
function ENT:DoRemoveSequence()
	self:SetModelScale(1.5,0.4)
	ParticleEffectAttach( "singularity_goop", 4, self,0 )
	timer.Simple(0.5,function() if IsValid(self) then self:Remove() end end)
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 