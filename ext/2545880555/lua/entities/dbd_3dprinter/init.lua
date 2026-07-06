AddCSLuaFile( "shared.lua" )
include('shared.lua')

ENT.UseCD = 0
ENT.Activated = false
ENT.Charges = 0
ENT.MaxCharges = 1000
ENT.ChargeCD = 0
ENT.ChargeRate = 0.1
ENT.ChargeAmnt = 0.4
ENT.ButtonCD = 0
ENT.AccelerateAmnt = 18

function ENT:Initialize()
	
	self:SetModel( "models/dbd/dbd_3dprinter.mdl" ) 
	self:SetSolid( SOLID_VPHYSICS )
	self:PhysicsInit( SOLID_VPHYSICS ) 
	self:SetMoveType(0)
	self:SetCollisionBounds(self:GetModelBounds())
	self:ResetSequenceInfo()
	self:EmitSound("printer_loop")

	timer.Simple(0.05,function() if IsValid(self) then 
	self:SetCustomStats() 
	end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:SetCustomStats()
	if IsValid(self:GetCreator()) then
		local Creator = self:GetCreator()

		self.MaxCharges = Creator:GetInfoNum( "dbd_singularity_printer_charges", 1 )

		self.ChargeRate = Creator:GetInfoNum( "dbd_singularity_printer_chargerate", 1 )

		self.ChargeAmnt = Creator:GetInfoNum( "dbd_singularity_printer_chargeamnt", 1 )

		self.AccelerateAmnt = Creator:GetInfoNum( "dbd_singularity_printer_accamnt", 1 )

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Use(activator)

	if !self.Activated and CurTime() > self.ButtonCD then
		self.ButtonCD = CurTime() + 0.25
		self:EmitSound("dbdprinter_"..math.random(1,4))
		self.Charges = math.min(self.MaxCharges, self.Charges + self.AccelerateAmnt)
	
	end
---------------------------------------------------------------------------------------------------------------------------------------------
	if self.Activated and CurTime() > self.ButtonCD then
		if activator:IsPlayer() and !IsValid(activator:GetWeapon("weapon_dbdemp")) then
			activator:Give("weapon_dbdemp")
			self:EmitSound("items/ammo_pickup.wav",80,math.random(90,110))
			self:Resetself()
		end
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Resetself()
	self.Charges = 0
	self.ChargeCD = CurTime() + self.ChargeRate
	self.Activated = false
	self:SetBodygroup(1,1)
	self:ResetSequenceInfo(3)
	self:SetSequence(3)
	self:EmitSound("dbd/singularity/printer/printer_close.mp3",80,math.random(90,110))
	timer.Simple(1,function() if IsValid(self) then self:EmitSound("dbd/singularity/printer/printer_close_lid.mp3",80,math.random(90,110)) end end)
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:GainCharges()

	
	self:SetNWInt("DBDCrate_ButtonCD",self.ButtonCD)
	self:SetNWInt("DBDCrate_MaxCharges",self.MaxCharges)
	self:SetNWInt("DBDCrate_Charges",self.Charges)
	self:SetNWBool("DBDCrate_Activated",self.Activated)
	self:NextThink(CurTime() ) 
	return true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:GainCharges()
	if CurTime() > self.ChargeCD and !self.Activated then
		self.ChargeCD = CurTime() + self.ChargeRate
		self.Charges = math.min(self.MaxCharges,self.Charges + self.ChargeAmnt)
		if self.Charges == self.MaxCharges then
				self:Activateself()
		end

	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Activateself()
	self.Activated = true
	self.ChargeCD = CurTime() + 1
	self.ButtonCD = CurTime() + 1
	self:SetBodygroup(1,0)
	self:ResetSequenceInfo(2)
	self:SetSequence(2)
	self:EmitSound("dbd/singularity/printer/printer_open.mp3",80,math.random(90,110))
	self:EmitSound("dbd/singularity/printer/printer_ready.mp3",80,math.random(90,110))
end
--------------------------------------------------------------------------------------------------------------------------------------------
function ENT:OnRemove()
	self:StopSound("printer_loop")
end
 