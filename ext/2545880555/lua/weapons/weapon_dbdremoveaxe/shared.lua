SWEP.PrintName = "Remove Fire Axe"
    
SWEP.Author = "Jmar"
SWEP.Contact = ""
SWEP.Purpose = "Remove"
SWEP.Instructions = "Hold down left click to remove axe"

SWEP.Category = "Dead by daylight"

SWEP.Spawnable= false
SWEP.AdminSpawnable= false
SWEP.AdminOnly = false
SWEP.DrawAmmo = false
SWEP.ViewModelFOV = 60
SWEP.ViewModelFlip = false

SWEP.AutoSwitchTo = true
SWEP.AutoSwitchFrom = true

SWEP.Slot = 2
SWEP.SlotPos = 1
SWEP.Primary.Ammo = "none"
SWEP.Secondary.Ammo	= "none"
SWEP.UseHands = false
SWEP.ViewModel = "models/hunter/blocks/cube025x025x025.mdl" 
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
    self:SetWeaponHoldType( "normal" )
	self:SetRenderMode(RENDERMODE_NONE)
end 

function SWEP:Axe_HandlePlayerAnims()
end

function SWEP:Think()
	self:PlyInputCheck()
	self:Axe_HandlePlayerAnims()
end 

function SWEP:PlyInputCheck()
	if IsValid(self:GetOwner()) then
	local owner = self:GetOwner()
	local m1down = owner:KeyDown(IN_ATTACK)

	if m1down then
		owner:SetNWBool('DBDPly_RemovingAxe',true)
	else
		owner:SetNWBool('DBDPly_RemovingAxe',false)
	end

	end
end

function SWEP:PrimaryAttack()

end

function SWEP:SecondaryAttack()
end 

function SWEP:Holster( wep )
	local owner = self:GetOwner()
	owner:SetNWBool('DBDPly_RemovingAxe',false)
	return true
end

function SWEP:OnRemove()
	local owner = self:GetOwner()
	if IsValid(owner) then
	owner:SetNWBool('DBDPly_RemovingAxe',false)
	end
	return true
end

function SWEP:Reload()
end

