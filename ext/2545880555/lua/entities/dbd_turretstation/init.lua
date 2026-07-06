AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.UseCD = 0

ENT.Ready = false
ENT.Charges = 0
ENT.MaxCharges = 5000
ENT.ChargeAmnt = 10
ENT.ChargeTime = 0.1
ENT.ChargeCD = 0

function ENT:Initialize()
	self:SetNWInt('DBDStation_DispCD',CurTime() + 0.1)
	local mins = Vector(-12,-12,0)
	local maxs = Vector(12,12,44)
	self:SetModel( "models/dbd/xeno_station.mdl" ) 
	self:SetSolid( 2 )
	self:SetBloodColor(BLOOD_COLOR_MECH)
	self:SetCollisionBounds(mins,maxs)
	self:ResetSequenceInfo()
	

	timer.Simple(0.05,function() if IsValid(self) then 
	self:SetCustomStats() 
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()

	if IsValid(self:GetCreator()) then
	
	local Creator = self:GetCreator()
	self.MaxCharges = Creator:GetInfoNum( "dbd_xenomorph_stationmaxcharges", 1 )
	self.ChargeAmnt = Creator:GetInfoNum( "dbd_xenomorph_stationchargeamnt", 1 )
	self.ChargeTime = Creator:GetInfoNum( "dbd_xenomorph_stationchargetime", 1 )

	end
end

---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Use(activator)
	if CurTime() > self.UseCD and self.Ready and !activator:HasWeapon("weapon_dbdturretplace") then
		self.UseCD = CurTime() + 2
		self.ChargeCD = CurTime() + 1.5
		self.Charges = 0
		self:SetSkin(0)

		self:ResetSequence(2)
		self:SetSequence(2)
		self:EmitSound("items/ammocrate_open.wav")
		timer.Simple(1.5,function() if IsValid(self) then self.Ready = false self:SetNWBool('DBDXeno_StationActive',false) end end)
		timer.Simple(1,function() if IsValid(self) then activator:Give("weapon_dbdturretplace") activator:SelectWeapon("weapon_dbdturretplace") self:EmitSound("items/ammo_pickup.wav",80,math.random(90,110)) end end)
		timer.Simple(0.75,function() if IsValid(self) then self:SetBodygroup(1,1) end end)
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:BuildCharges()


end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:BuildCharges()
	if !self.Ready and CurTime() > self.ChargeCD then
		self.ChargeCD = CurTime() + self.ChargeTime
		self.Charges = math.min(self.MaxCharges,self.Charges + self.ChargeAmnt)
		if self.Charges == self.MaxCharges then self:Activateself() end

		self:SetNWInt('DBDCrate_Charges',self.Charges)
		self:SetNWInt('DBDCrate_MaxCharges',self.MaxCharges)	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Activateself()
	self.Ready = true
	self:SetNWBool('DBDXeno_StationActive',true)
	self:SetSkin(1)
	self:SetBodygroup(1,0)
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
end
 