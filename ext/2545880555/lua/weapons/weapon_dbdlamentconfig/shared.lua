/*---------------------------------
Created with buu342s Swep Creator
---------------------------------*/

SWEP.PrintName = "Lament Configuration"
    
SWEP.Author = "Jmar"
SWEP.Contact = ""
SWEP.Purpose = "Stop Chain Hunt"
SWEP.Instructions = "Hold down left click to solve the box"

SWEP.Category = "Dead by daylight"

SWEP.Spawnable= true
SWEP.AdminSpawnable= true
SWEP.AdminOnly = true
SWEP.DrawAmmo = false
SWEP.ViewModelFOV = 60
SWEP.ViewModel = "models/dbd/item_models/c_lamentconfig.mdl" 
SWEP.WorldModel = "models/dbd/item_models/w_lamentconfig.mdl"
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

SWEP.Solving = false
SWEP.Swapped = true
SWEP.IsSwapping = false
SWEP.SolveCD = 0
SWEP.SwapCD = 0

SWEP.CureCharges = 0
SWEP.BaseCharges = 600
SWEP.HealEnt = nil
SWEP.Base = "weapon_base"

SWEP.SolveSoundCD = 0


function SWEP:Initialize()
    self:SetWeaponHoldType( self.HoldType )
	self.Weapon.SolveCD = CurTime() + 0.75
	self.Weapon.BaseCharges = GetConVarNumber("dbd_cenobite_lament_solvetime")*100
	
	timer.Simple(0.05,function() if IsValid(self) and IsValid(self:GetOwner()) then
	self.Weapon.BaseCharges = self:GetOwner():GetInfoNum( "dbd_cenobite_lament_solvetime", 1 )*100
	end end)
end

function SWEP:Equip()
	timer.Simple(0.15,function() if IsValid(self) then
	self:CallOnClient("StartMusic")
	end end)
end

function SWEP:StartMusic()
	local ply = self:GetOwner()
	
	if ply.DBDCeno_LamentMusic then ply.DBDCeno_LamentMusic:Stop() end
	
	ply.DBDCeno_LamentMusic = CreateSound(ply,"dbd/cenobite/box/lamentloop.wav")
	ply.DBDCeno_LamentMusic:Play()
	
end

function SWEP:StopMusic()
	local ply = self:GetOwner()
	if ply.DBDCeno_LamentMusic then ply.DBDCeno_LamentMusic:Stop() end
end

function SWEP:Think()
	self:CheckPlayerKeyDown() 
	self:DoLamentCharges()
	local ply = self:GetOwner()
	self:SolveSounds(ply)
	if IsValid(ply) and ply:DrG_IsPossessing() then
	self:Remove()
	end
end 

function SWEP:DoLamentCharges()
	local owner = self:GetOwner()
	if self.Weapon.Solving == true then
	owner:SetNWInt('DBDCen_SolveCharges',math.min(self.Weapon.BaseCharges,owner:GetNWInt('DBDCen_SolveCharges') + 1.5))
	owner:SetNWInt('DBDCen_MaxSolveCharges',self.Weapon.BaseCharges)
	
	if owner:GetNWInt('DBDCen_SolveCharges',0) == self.Weapon.BaseCharges then
	owner:SetNWInt('DBDCen_SolveCharges',0)
	self:Remove()
	owner:SwitchToDefaultWeapon()
	owner:EmitSound("dbd/cenobite/box/solved.mp3",80,100)
	self:ResetCenobites(owner)
	end
	end
end

function SWEP:ResetCenobites(owner)
	owner:SetNWBool('DBDCen_Solving',false)
	for k,v in pairs(ents.FindByClass("npc_drg_dbdcenobite*")) do
	if v:Disposition(owner) != D_NU and v:Disposition(owner) != D_LI then
	v:ResetChainHunt()
	end
	end
end

function SWEP:SolveSounds(ply)
	if self.Weapon.Solving == true and CurTime() > self.Weapon.SolveSoundCD then
	self.Weapon.SolveSoundCD = CurTime() + 1.5
	ply:EmitSound("cenobite_survsolve"..math.random(1,12))
	end
end

function SWEP:CheckPlayerKeyDown()
	local owner = self:GetOwner()
	if CurTime() > self.Weapon.SolveCD and self.Weapon.Solving == true and self.IsSwapping == false and !owner:KeyDown(IN_ATTACK) then
	self:ResetSolve(ACT_VM_PULLBACK_HIGH)
	end
end

function SWEP:DoTeleportAction()
	local owner = self:GetOwner()
	self:ResetCenobites(owner)
	self.Weapon.IsSwapping = true
	self.Solving = false
	owner:SetNWInt('DBDCen_SolveCharges',0)
	owner:SetNWBool('DBDCen_Solving',false)
	owner:SetNWBool('DBDCen_Locked',true)
	owner:EmitSound("dbd/cenobite/box/solved.mp3",80,100)
	owner:Freeze(true)
	self.Weapon:SendWeaponAnim(ACT_VM_PULLBACK)
	timer.Simple(1.5,function() if IsValid(self.Weapon) and IsValid(owner) and owner:Alive() then owner:SetNWBool('DBDCen_Locked',false) owner:Freeze(false) self:Remove() owner:SwitchToDefaultWeapon() self.Weapon:Remove() end end)
end

function SWEP:ResetSolve(anim)
	local owner = self:GetOwner()
	local dur = self.Weapon:SequenceDuration(3) - 0.1
	self.Weapon.IsSwapping = true
	self.Weapon.SolveCD = CurTime() + 0.6
	self.SwapCD = CurTime() + dur
	self.Weapon.Swapped = false 
	self.Weapon.Solving = false
	self.Weapon:SendWeaponAnim( anim )
	owner:SetNWInt('DBDCen_SolveCharges',0)
	owner:SetNWBool('DBDCen_Solving',false)
	timer.Simple(0.5,function() if IsValid(self.Weapon) then self.Weapon.IsSwapping = false self.Weapon:SendWeaponAnim(ACT_VM_IDLE) end end)
end

function SWEP:PrimaryAttack()
	local owner = self:GetOwner()
	if self.Weapon.Solving == false and self.Weapon.IsSwapping == false and CurTime() > self.Weapon.SolveCD then
	self.Weapon.SolveCD = CurTime() + 0.75
	self.Weapon.Solving = true
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_TO_LOWERED )

	timer.Simple(self.Weapon:SequenceDuration(1),function() if IsValid(self.Weapon) and self.Weapon.IsSwapping == false then owner:SetNWBool('DBDCen_Solving',true) self.Weapon:SendWeaponAnim(ACT_VM_IDLE_LOWERED) end end)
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
end 

function SWEP:Deploy()
	local owner = self:GetOwner()
	self.Weapon:SendWeaponAnim( ACT_VM_PULLBACK_LOW )
	self.Weapon.Swapped = false
	self.Weapon.SolveCD = CurTime() + 0.5
	self.Weapon.SwapCD = CurTime() + 0.5
	owner:SetNWBool('DBDCen_Solving',false)
	timer.Simple(0.5,function() if IsValid(self.Weapon) then self.Weapon:SendWeaponAnim(ACT_VM_IDLE) end end)
end

function SWEP:Holster( wep )
	local owner = self:GetOwner()
	self.Weapon.Solving = false
	owner:Freeze(false)
	owner:SetNWInt('DBDCen_SolveCharges',0)
	owner:SetNWBool('DBDCen_Solving',false)
	owner:SetNWBool('DBDCen_Locked',false)
	return true
end

function SWEP:OnRemove()
	self:CallOnClient("StopMusic")
	local owner = self:GetOwner()
	if owner.DBDCeno_LamentMusic then owner.DBDCeno_LamentMusic:Stop() end
	owner:SetNWInt('DBDCen_SolveCharges',0)
	owner:SetNWBool('DBDCen_Solving',false)
	return true
end

function SWEP:Reload()
end

