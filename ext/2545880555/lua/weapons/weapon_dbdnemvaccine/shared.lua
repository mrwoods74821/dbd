/*---------------------------------
Created with buu342s Swep Creator
---------------------------------*/

SWEP.PrintName = "Vaccine"
    
SWEP.Author = "Jmar"
SWEP.Contact = ""
SWEP.Purpose = "Inject"
SWEP.Instructions = "Hold down left click to fully inject vaccine."

SWEP.Category = "Dead by daylight"

SWEP.Spawnable= true
SWEP.AdminSpawnable= true
SWEP.AdminOnly = false
SWEP.DrawAmmo = false
SWEP.ViewModelFOV = 60
SWEP.ViewModel = "models/dbd/item_models/v_vaccine.mdl" 
SWEP.WorldModel = "models/dbd/item_models/w_vaccine.mdl"
SWEP.ViewModelFlip = false

SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true

SWEP.Slot = 2
SWEP.SlotPos = 1
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo	= "none"
SWEP.UseHands = true
SWEP.HoldType = "Pistol" 
SWEP.FiresUnderwater = false
SWEP.DrawCrosshair = false

SWEP.Injecting = false
SWEP.Swapped = true
SWEP.IsSwapping = false
SWEP.InjectingAlly = false
SWEP.InjectCD = 0
SWEP.SwapCD = 0

SWEP.CureCharges = 0
SWEP.BaseCharges = 600
SWEP.HealEnt = nil
SWEP.Base = "weapon_base"

function SWEP:Initialize()

    self:SetWeaponHoldType( self.HoldType )
	self.Weapon.InjectCD = CurTime() + 0.75

	self.Weapon.BaseCharges = GetConVarNumber("dbd_vaccine_curetime")*100

end 

function SWEP:Think()
	self:CheckPlayerKeyDown()  
	self:SwapToIdleAnim()
	self:DoInjectCharges()
	

end 

function SWEP:DoInjectCharges()
	local owner = self:GetOwner()
	if self.Weapon.Injecting == true then
	owner:SetNWInt('DBDNem_VacCharges',math.min(self.Weapon.BaseCharges,owner:GetNWInt('DBDNem_VacCharges') + 1.5))
	owner:SetNWInt('DBDNem_MaxVacCharges',self.Weapon.BaseCharges)
	
	if owner:GetNWInt('DBDNem_VacCharges',0) == self.Weapon.BaseCharges then
	self:DoCure()
	end
	end
end

function SWEP:DoCure()
	local owner = self:GetOwner()
	self:Remove()
	if self.Weapon.InjectingAlly == true and IsValid(self.Weapon.HealEnt) then
	local ent = self.Weapon.HealEnt
	ent:DBDReveal_VacCured()
	ent:SetNWBool('DBDNem_Contaminated',false)
	ent:EmitSound("dbdnem_cured"..math.random(1,2))
	
	else
	
	owner:DBDReveal_VacCured()
	owner:SetNWBool('DBDNem_Contaminated',false)
	owner:StripWeapon( "weapon_dbdnemvaccine" )
	owner:EmitSound("dbdnem_cured"..math.random(1,2))
	end
end

function SWEP:CheckPlayerKeyDown()
	local owner = self:GetOwner()
	if self.Weapon.Injecting == true and CurTime() > self.Weapon.InjectCD then

	if self.InjectingAlly == true and !owner:KeyDown(IN_ATTACK2) then
	self:ResetVaccine(ACT_VM_PULLBACK_HIGH)
	end

	if self.InjectingAlly == false and !owner:KeyDown(IN_ATTACK) then
	self:ResetVaccine(ACT_VM_PULLBACK_HIGH)
	end

	end
end

function SWEP:ResetVaccine(anim)
	local owner = self:GetOwner()
	local dur = self.Weapon:SequenceDuration(3) - 0.1
	self.Weapon.IsSwapping = true
	self.Weapon.InjectCD = CurTime() + 0.5
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false 
	self.Weapon.Injecting = false
	self.Weapon.InjectingAlly = false
	self.Weapon:SendWeaponAnim( anim )
	owner:SetNWInt('DBDNem_VacCharges',0)
	owner:SetNWBool('DBDNem_Injecting',false)
	self.Weapon.HealEnt = nil
end

function SWEP:SwapToIdleAnim()
	if CurTime() > self.Weapon.SwapCD and self.Weapon.Swapped == false then
	self.Weapon.Swapped = true
	if self.Weapon.Injecting == true then
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_LOWERED )
	else
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE )
	end
	end
end

function SWEP:PrimaryAttack()
	local owner = self:GetOwner()
	if self.Weapon.Injecting == false and CurTime() > self.Weapon.InjectCD and owner:GetNWBool('DBDNem_Contaminated',false) == true then
	local dur = self.Weapon:SequenceDuration(1) - 0.1
	owner:SetNWBool('DBDNem_Injecting',true)
	owner:SetNWInt('DBDNem_VacCharges',0)
	self.Weapon.IsSwapping = true
	self.Weapon.InjectCD = CurTime() + 0.5
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false
	self.Weapon.Injecting = true
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_TO_LOWERED )
	self:EmitSound("dbdnem_inject"..math.random(1,2))
	end
end

function SWEP:IsViableTarget(ent)
	if ent:IsPlayer() then return true end
	if ent:IsNPC() || ent:IsNextBot() then
	if ent:Disposition(self:GetOwner()) != D_HT then
	return true end
	end
end

function SWEP:SecondaryAttack()
	local traceent = self:GetOwner():GetEyeTrace().Entity
	local owner = self:GetOwner()
	if self.Weapon.Injecting == false and CurTime() > self.Weapon.InjectCD and self:IsViableTarget(traceent) and traceent:GetNWBool('DBDNem_Contaminated',false) == true then
	local dur = self.Weapon:SequenceDuration(1) - 0.1
	owner:SetNWBool('DBDNem_Injecting',true)
	owner:SetNWInt('DBDNem_VacCharges',0)
	self.Weapon.IsSwapping = true
	self.Weapon.InjectCD = CurTime() + 0.5
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false
	self.Weapon.InjectingAlly = true
	self.Weapon.HealEnt = traceent
	self.Weapon.Injecting = true
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_TO_LOWERED )
	self:EmitSound("dbdnem_inject"..math.random(1,2))
	end
end 

function SWEP:Deploy()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDNem_Injecting',false)
	self.Weapon:SendWeaponAnim( ACT_VM_PULLBACK_LOW )
	self.Weapon.Swapped = false
	self.Weapon.InjectCD = CurTime() + 0.5
	self.Weapon.SwapCD = CurTime() + 0.5
end

function SWEP:Holster( wep )
	local owner = self:GetOwner()
	owner:SetNWBool('DBDNem_Injecting',false)
	return true
end

function SWEP:OnRemove()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDNem_Injecting',false)
	return true
end

function SWEP:Reload()
end

