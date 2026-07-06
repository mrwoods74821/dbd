
SWEP.PrintName = "EMP"
    
SWEP.Author = "Jmar"
SWEP.Contact = ""
SWEP.Purpose = "EMP Balls"
SWEP.Instructions = "Hold down left click to charge emp"
SWEP.Category = "Dead by daylight"

SWEP.Spawnable= true
SWEP.AdminSpawnable= true
SWEP.AdminOnly = false
SWEP.DrawAmmo = false
SWEP.ViewModelFOV = 75
SWEP.ViewModel = "models/dbd/weapons/c_DBDEMP.mdl" 
SWEP.WorldModel = "models/dbd/weapons/w_DBDEMP.mdl"
SWEP.ViewModelFlip = false
SWEP.m_WeaponDeploySpeed = 100
SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true

SWEP.Slot = 2
SWEP.SlotPos = 1
SWEP.Primary.Ammo = "none"
SWEP.Primary.Automatic = true 
SWEP.Secondary.Ammo	= "none"
SWEP.UseHands = true
SWEP.HoldType = "Pistol" 
SWEP.FiresUnderwater = true
SWEP.DrawCrosshair = false

SWEP.Charging = false
SWEP.Swapped = true
SWEP.IsSwapping = false
SWEP.ChargingAlly = false
SWEP.InjectCD = 0
SWEP.SwapCD = 0
SWEP.SndCD = 0
SWEP.SphereResetTime = 0

SWEP.CureCharges = 0
SWEP.BaseCharges = 200
SWEP.BlastSize = 400
SWEP.HealEnt = nil 
SWEP.Base = "weapon_base"

function SWEP:Initialize()

    self:SetWeaponHoldType( self.HoldType )

	self.Weapon.BaseCharges = self.BaseCharges

end 

function SWEP:Think()
	self:CheckPlayerKeyDown()  
	self:SwapToIdleAnim()
	self:DoEMPCharges()



end 

function SWEP:DoEMPCharges()
	local owner = self:GetOwner()



	if self.Weapon.Charging == true then
	owner:SetNWInt('DBDEMP_Charges',math.min(self.Weapon.BaseCharges,owner:GetNWInt('DBDEMP_Charges') + 0.75))
	owner:SetNWInt('DBDEMP_MaxCharges',self.Weapon.BaseCharges)

	end
end

function SWEP:CheckPlayerKeyDown()
	local owner = self:GetOwner()
	if self.Weapon.Charging == true and CurTime() > self.Weapon.InjectCD then

	if self.Weapon.Charging == true  and !owner:KeyDown(IN_ATTACK) then
	self:ResetEMP(ACT_VM_PULLBACK_HIGH)
	end

	end
end

function SWEP:ResetEMP(anim)
	local owner = self:GetOwner()
	local dur = self.Weapon:SequenceDuration(3) - 0.1
	self.Weapon.IsSwapping = true
	self.Weapon.InjectCD = CurTime() + 0.5
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false 
	self.Weapon.Charging = false
	self.Weapon.ChargingAlly = false
	self.Weapon:SendWeaponAnim( anim )
	owner:SetNWInt('DBDEMP_Charges',0)
	owner:SetNWBool('DBDEMP_Charging',false)
	self.Weapon.HealEnt = nil
end

function SWEP:SwapToIdleAnim()
	if CurTime() > self.Weapon.SwapCD and self.Weapon.Swapped == false then
	self.Weapon.Swapped = true
	if self.Weapon.Charging == true then
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_LOWERED )
	else
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
	end
	end
end

function SWEP:PrimaryAttack()
	local owner = self:GetOwner()

	if self.Weapon.Charging then

		if CurTime() > self.SndCD then
			self.SndCD = CurTime() + 1.5

				if owner:GetNWInt('DBDEMP_Charges',0) == owner:GetNWInt('DBDEMP_MaxCharges',100) then
					self:EmitSound("dbdemp_beepgreen")
				else
					self:EmitSound("dbdemp_beepred")
				end
		end
	end

	if owner:GetNWBool('DBDEMP_Charging',false) == false then
	local dur = self.Weapon:SequenceDuration(1) - 0.1
	owner:SetNWBool('DBDEMP_Charging',true)
	owner:SetNWInt('DBDEMP_Charges',0)
	owner:SetNWInt('DBDEMP_Size',self.Weapon.BlastSize)
	self.Weapon.IsSwapping = true
	self.Weapon.InjectCD = CurTime() + 0.5
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false
	self.Weapon.Charging = true
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_TO_LOWERED )
	self:EmitSound("dbdemp_start")

	end




end

function SWEP:SecondaryAttack()
	local owner = self:GetOwner()
	if owner:GetNWInt('DBDEMP_Charges',0) == self.Weapon.BaseCharges and self.Weapon.Charging then
		
		if SERVER then

		ParticleEffect( "singularity_empblast", owner:GetPos() + owner:GetUp()*50, Angle(0,0,0),owner )
	
		for k,v in pairs(ents.FindInSphere(self:GetOwner():GetPos(),self.Weapon.BlastSize)) do
			if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then
	
				if v:GetNWBool('DBDSingu_Infected',false) then
					v:SetNWBool('DBDSingu_Infected',false)
				end
	
			end

			if v:GetClass() == "dbd_biopod" then
				v:EmitSound("dbd/singularity/pods/emp_destroy.mp3",80,math.random(95,110))
				v:DoRemoveSequence(true)
			end
		end
		self:EmitSound("dbdemp_blast_radius")
		self:EmitSound("dbdemp_blast_start")
		self:Remove()
		owner:SwitchToDefaultWeapon()

	end



		end
end

function SWEP:IsViableTarget(ent)
	if ent:IsPlayer() then return true end
	if ent:IsNPC() || ent:IsNextBot() then
	if ent:Disposition(self:GetOwner()) != D_HT then
	return true end
	end
end

function SWEP:Deploy()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDEMP_Charging',false)
	self.Weapon:SendWeaponAnim( ACT_VM_PULLBACK_LOW )
	self.Weapon.Swapped = false
	self.Weapon.InjectCD = CurTime() + 0.5
	self.Weapon.SwapCD = CurTime() + 0.5
	self.Weapon.Charging = false
end

function SWEP:Holster( wep )
	local owner = self:GetOwner()
	owner:SetNWBool('DBDEMP_Charging',false)
	return true
end

function SWEP:OnRemove()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDEMP_Charging',false)
	return true
end

function SWEP:Reload()
end

