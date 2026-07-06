AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.Enabled = false
ENT.HasTape = true
ENT.RenableDur = 0
ENT.RenableTime = 30
ENT.UseCD = 0
ENT.TapeCD = 0 --- so players cant immedietly take and place tapes on the same tv
ENT.ConAddAmnt = 25
ENT.ConRmAmnt = 50
ENT.OutlineEnt = nil


function ENT:Initialize()
	self:SetNWBool('DBDTV_TurnedOn',false)
	self:SetModel( "models/dbd/objects/onryo_tv.mdl" ) 
	self:SetSolid( SOLID_VPHYSICS )
	self.RenableDur = CurTime() + self.RenableTime*0.33
	timer.Simple(0.05,function() if IsValid(self) then self:SetCustomStats() self:TurnOff()


	
	end end)
	
	constraint.Keepupright( self, self:GetAngles(), 1, 999999 )


end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()
	if IsValid(self:GetCreator()) then
	print("H")
	local Creator = self:GetCreator()
	self.ConAddAmnt = Creator:GetInfoNum( "dbd_onryo_tvtakeadd", 1 )
	self.ConRmAmnt = Creator:GetInfoNum( "dbd_onryo_tvtakeremove", 1 )
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:TurnOff()
	self:SetNWBool('DBDTV_TurnedOn',false)
	self.RenableDur = CurTime() + self.RenableTime
	self.Enabled = false
	self:SetSkin(1)
	self:EmitSound("dbd/onryo/tv/turnoff.mp3",80,math.random(90,110))
	self:StopSound("dbdtv_staticloop")
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:TurnOn()
	self:SetNWBool('DBDTV_TurnedOn',true)
	self.UseCD = CurTime() + 0.1
	self:SetSkin(2)
	self.RenableDur = CurTime() + 1
	self.Enabled = true
	timer.Simple(0.1,function() if IsValid(self) then self:SetSkin(0) end end)
	self:EmitSound("dbd/onryo/tv/turnon.mp3",80,math.random(90,110))
	self:EmitSound("dbdtv_staticloop")
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoTeleportEffect()
	self:SetNWInt('DBDTV_TapeCD',CurTime() + 5)
	self:SetSkin(2)
	self:EmitSound("dbdonryo_teleport"..math.random(1,4))
	timer.Simple(1.5,function() if IsValid(self) then
	self:TurnOff()
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Use(activator)
	if self.Enabled == true and CurTime() > self.UseCD and self.HasTape == true and activator:GetNWBool('DBDOnryo_HasTape',false) == false then
	self.HasTape = false
	self.UseCD = CurTime() + 2
	activator:SetNWBool('DBDOnryo_HasTape',true)
	activator:AddCondemned(self.ConAddAmnt)
	self:TurnOff()
	self:ResetSequence(1)
	self:SetSequence(1)
	self:SetBodygroup(1,1)
	timer.Simple(1.5,function() if IsValid(self) then 	
	self:ResetSequence(0)
	self:SetSequence(0)
	self:SetBodygroup(1,0) end end)
	self.TapeCD = CurTime() + 10
	self:SetNWInt('DBDTV_TapeCD',CurTime() + 20)
	end
	
	if self.Enabled == false and CurTime() > self.TapeCD and CurTime() > self.UseCD and activator:GetNWBool('DBDOnryo_HasTape',false) == true then
	self:TurnOn()
	self.HasTape = true
	self.UseCD = CurTime() + 2
	activator:SetNWBool('DBDOnryo_HasTape',false)
	activator:RemoveCondemned(self.ConRmAmnt)
	self:ResetSequence(2)
	self:SetSequence(2)
	self:SetBodygroup(1,1)
	timer.Simple(1.5,function() if IsValid(self) then 	
	self:ResetSequence(0)
	self:SetSequence(0)
	self:SetBodygroup(1,0) end end)
	self:SetNWInt('DBDTV_TapeCD',CurTime() + 20)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	if self.Enabled == false and CurTime() > self.RenableDur then
	self:TurnOn()
	end
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	self:StopSound("dbdtv_staticloop")
end
 