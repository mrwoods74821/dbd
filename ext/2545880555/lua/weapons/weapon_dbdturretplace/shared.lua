
SWEP.PrintName = "Flame Turret"
    
SWEP.Author = "Jmar"
SWEP.Contact = ""
SWEP.Purpose = "Place Turret"
SWEP.Instructions = "Find a good spot and place turret"
SWEP.Category = "Dead by daylight"

SWEP.Spawnable= false
SWEP.AdminSpawnable= false
SWEP.AdminOnly = false
SWEP.DrawAmmo = false
SWEP.ViewModelFOV = 80
SWEP.ViewModel = "models/dbd/weapons/c_dbdturret.mdl" 
SWEP.WorldModel = "models/dbd/weapons/w_dbdturret.mdl"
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
SWEP.ButtonCD = 0
SWEP.SwapCD = 0
SWEP.SndCD = 0
SWEP.PlaceTime = 0

SWEP.Base = "weapon_base"

function SWEP:Initialize()

    self:SetWeaponHoldType( self.HoldType )

	self.Weapon.BaseCharges = self.BaseCharges

end 

function SWEP:Think()
	self:CheckPlayerKeyDown()  
	self:SwapToIdleAnim()
	self:SetupBuildPos()
	self:PlaceChecks()
end 

function SWEP:PlaceChecks()
	if self.Weapon.Charging and CurTime() > self.Weapon.PlaceTime then
		local owner = self:GetOwner()
		self:Remove()
		owner:SwitchToDefaultWeapon()

		self:CreateTurret()
	end
end

function SWEP:CreateTurret()
	local ply = self:GetOwner()
	local turret = ents.Create("npc_drg_dbdflameturret")
	local visang = ply:GetNWVector('DBDTurret_VisAng',Angle(0,0,0))
	local vispos = ply:GetNWVector('DBDTurret_VisPos',Vector(0,0,0))
	turret:SetPos(vispos)
	turret:SetAngles(visang)
	turret:SetOwner(ply)
	turret:Spawn()
	timer.Simple(0.1,function() if IsValid(turret) then 
		turret:SetCollisionBounds(
		Vector(turret.CollisionBounds.x, turret.CollisionBounds.y, turret.CollisionBounds.z),
		Vector(-turret.CollisionBounds.x, -turret.CollisionBounds.y, 0)
	)
end end)
end


function SWEP:SetupBuildPos()
	local ply = self:GetOwner()
	if ply:GetNWBool('DBDTurret_Placing',false) == false then

		local frwd = ply:GetForward()*50
		local plyang = ply:GetAngles()
		local fixang = Angle(0,plyang.y,plyang.z)
	
	local tr = util.TraceLine( {
		start = ply:GetShootPos() + ( Vector(frwd.x,frwd.y,0) ),
		endpos = ply:GetShootPos() + ( Vector(frwd.x,frwd.y,0) + Vector(0,0,-65)),
		filter = self:GetOwner()
	} )
	debugoverlay.Sphere( tr.HitPos, 25, 0.1,Color( 255, 255, 255 ),false)

	ply:SetNWVector('DBDTurret_VisPos',tr.HitPos)
	ply:SetNWVector('DBDTurret_VisAng',fixang)

	local tr2 = util.TraceHull( {
		start = ply:GetNWVector('DBDTurret_VisPos',Vector(0,0,0)),
		endpos = ply:GetNWVector('DBDTurret_VisPos',Vector(0,0,5) + Vector(0,0,5)),
		filter = ent,
		mins = Vector( -12, -12, 5 ),
		maxs = Vector( 12, 12, 40 ),
		mask = MASK_PLAYERSOLID
	} ) 
	if tr2.Hit || !tr.Hit then
		ply:SetNWInt('DBDTurret_Model',"models/dbd/xeno_turret_invalid.mdl")
	else
		ply:SetNWInt('DBDTurret_Model',"models/dbd/xeno_turret_valid.mdl")
	end

end
end

function SWEP:CheckPlayerKeyDown()
	local owner = self:GetOwner()
	if self.Weapon.Charging == true and CurTime() > self.Weapon.ButtonCD then

	if self.Weapon.Charging == true and CurTime() > self.Weapon.ButtonCD and owner:KeyDown(IN_ATTACK2) then
	self:ResetPlace(ACT_VM_PULLBACK_HIGH)
	end

	end
end

function SWEP:ResetPlace(anim)
	local owner = self:GetOwner()
	self.Weapon.Charging = false
	self.Weapon.ButtonCD = CurTime() + 0.5
	self.Weapon:SendWeaponAnim( ACT_VM_PULLBACK_LOW )
	self.Weapon.SwapCD = CurTime() + 0.5
	owner:SetNWBool('DBDTurret_Placing',false)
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
	if !self.Weapon.Charging and CurTime() > self.Weapon.ButtonCD and CurTime() > self.Weapon.SwapCD then
	local owner = self:GetOwner()
	if owner:GetNWInt('DBDTurret_Model',"models/error.mdl") != "models/dbd/xeno_turret_invalid.mdl" then
	self.Weapon.Charging = true
	self.Weapon.ButtonCD = CurTime() + 0.5
	self.Weapon:SendWeaponAnim( ACT_VM_IDLE_TO_LOWERED )
	self.Weapon.SwapCD = CurTime() + 0.5
	owner:EmitSound("dbd/xenomorph/turret/prepare_l3_"..math.random(1,2)..".mp3",70,100)
	timer.Simple(0.75,function() if IsValid(owner) and owner:GetNWBool('DBDTurret_Placing',false) == true then owner:EmitSound("dbd/xenomorph/turret/prepare_l4_"..math.random(1,2)..".mp3",70,100) end end)
	owner:SetNWBool('DBDTurret_Placing',true)
	self.PlaceTime = CurTime() + 1
	end
	end
end

function SWEP:SecondaryAttack()

end

function SWEP:Deploy()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDTurret_Placing',false)

	self.Weapon:SendWeaponAnim( ACT_VM_PULLBACK_LOW )
	self.Weapon.Swapped = false
	self.Weapon.SwapCD = CurTime() + 0.5
	self.Weapon.Charging = false
end

function SWEP:Holster( wep )
	local owner = self:GetOwner()
	owner:SetNWBool('DBDTurret_Placing',false)
	return true
end

function SWEP:OnRemove()
	local owner = self:GetOwner()
	owner:SetNWBool('DBDTurret_Placing',false)
	return true
end

function SWEP:Reload()
end

