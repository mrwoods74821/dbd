AddCSLuaFile( "shared.lua" )
include('shared.lua') 

ENT.InstaKill = false

ENT.HatchetDamage = 50
ENT.DamageCD = 0


ENT.MoveSound = nil 
ENT.HitStinger = nil



function ENT:Initialize()
			
	self:SetModel("models/dbd/wepmodels/huntress_hatchet1.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
    self:SetMoveType(MOVETYPE_VPHYSICS)
    self:SetSolid(SOLID_VPHYSICS)
	self:SetMoveCollide(MOVECOLLIDE_FLY_BOUNCE)
	self:SetGravity(0.1)
    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
      phys:Wake()
      phys:EnableDrag(false)
      phys:EnableGravity(true)
	  phys:SetMass(1)
	
    end
	
	util.SpriteTrail( self, 0, Color( 255, 255, 255 ), false, 1, 0.25, 0.1, 1 / ( 5 + 1 ) * 0.5, "effects/beam_generic01" )
	
	self.MoveSound = CreateSound(self,"dbd/huntress/throwloop.wav")
	self.MoveSound:SetSoundLevel(90)
	self.MoveSound:PlayEx(0.9,math.random(90,110))
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DetectEnemyHit()
	for k,v in pairs(ents.FindInSphere(self:GetPos() + self:GetForward()*5,22)) do
	if v:IsNPC() || v:IsNextBot() || v:IsPlayer() then
	self:DoDamageCode(v)
	self:DoDamageCodeOwner(v)
	self:Remove()
	end
end 
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:Think()
	self:DetectEnemyHit()

	self:NextThink(CurTime())
	return true
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:PhysicsCollide(data)
	 local ent = data.HitEntity
	if self:IsViable(ent) then
	self:DoDamageCode(ent)
	self:DoDamageCodeOwner(ent)
	end
	if !self:IsViable(ent) then self:CollideSound(data) end
	self:Remove()
end
---------------------------------------------------------------------------------------------------------------------------------------------
-- Surface prop -> material category.  Names are preferred because surface-prop
-- indices can change between maps/addons.
local SURFACE_MATERIALS = {
    dirt = {"dirt", "grass", "sand", "mud", "snow", "foliage", "leaves",
            "gravel", "pebbles"},
    wood = {"wood", "tree", "plank", "board", "timber"},
    metal = {"metal", "metalgrate", "metalbox", "chainlink", "barrel",
             "solidmetal", "canister", "vent"},
    rock = {"rock", "stone", "concrete", "boulder", "brick", "tile",
            "ceramic", "cinderblock", "plaster", "drywall"},
    glass = {"glass", "plastic", "rubber", "cardboard", "paper", "carpet",
             "upholstery", "plexiglass"}
}

local MATERIAL_SOUNDS = {
    dirt = {
        "dbd/huntress/projdirt1.mp3",
        "dbd/huntress/projdirt2.mp3",
        "dbd/huntress/projdirt3.mp3",
        "dbd/impact/imp_sur_dirt_bounce_01.ogg",
        "dbd/impact/imp_sur_dirt_bounce_02.ogg",
        "dbd/impact/imp_sur_dirt_bounce_03.ogg",
        "dbd/impact/imp_sur_dirt_bounce_04.ogg",
        "dbd/impact/imp_sur_dirt_bounce_05.ogg",
        "dbd/impact/imp_sur_dirt_bounce_06.ogg",
        "dbd/impact/imp_sur_dirt_bounce_07.ogg",
        "dbd/impact/imp_sur_mud_bounce_01.ogg",
        "dbd/impact/imp_sur_mud_bounce_02.ogg",
        "dbd/impact/imp_sur_mud_bounce_03.ogg",
        "dbd/impact/imp_sur_mud_bounce_04.ogg",
        "dbd/impact/imp_sur_mud_bounce_05.ogg",
        "dbd/impact/imp_sur_mud_bounce_07.ogg",
        "dbd/impact/imp_sur_sand_01.ogg",
        "dbd/impact/imp_sur_sand_02.ogg",
        "dbd/impact/imp_sur_sand_03.ogg",
        "dbd/impact/imp_sur_sand_04.ogg",
        "dbd/impact/imp_sur_sand_05.ogg",
        "dbd/impact/imp_sur_sand_06.ogg",
        "dbd/impact/imp_sur_sand_07.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_gravel_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_snow_01.ogg",
        "dbd/impact/sfx_weapon_impact_snow_02.ogg",
        "dbd/impact/sfx_weapon_impact_snow_03.ogg"
    },
    rock = {
        "dbd/huntress/projrock1.mp3",
        "dbd/huntress/projrock2.mp3",
        "dbd/huntress/projrock3.mp3",
        "dbd/impact/imp_sur_brick_bounce_01.ogg",
        "dbd/impact/imp_sur_brick_bounce_02.ogg",
        "dbd/impact/imp_sur_brick_bounce_03.ogg",
        "dbd/impact/imp_sur_brick_bounce_04.ogg",
        "dbd/impact/imp_sur_brick_bounce_05.ogg",
        "dbd/impact/imp_sur_concrete_bounce_01.ogg",
        "dbd/impact/imp_sur_concrete_bounce_02.ogg",
        "dbd/impact/imp_sur_concrete_bounce_03.ogg",
        "dbd/impact/imp_sur_concrete_bounce_04.ogg",
        "dbd/impact/imp_sur_rock_bounce_01.ogg",
        "dbd/impact/imp_sur_rock_bounce_02.ogg",
        "dbd/impact/imp_sur_rock_bounce_03.ogg",
        "dbd/impact/imp_sur_rock_bounce_04.ogg",
        "dbd/impact/imp_sur_rock_bounce_05.ogg",
        "dbd/impact/imp_sur_rock_bounce_08.ogg",
        "dbd/impact/imp_sur_rock_bounce_09.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_01.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_02.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_03.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_04.ogg",
        "dbd/impact/sfx_weapon_impact_debris_rock_05.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_01.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_02.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_03.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_05.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_06.ogg",
        "dbd/impact/sfx_weapon_impact_debris_drywall_07.ogg"
    },
    metal = {
        "dbd/huntress/projmetal1.mp3",
        "dbd/huntress/projmetal2.mp3",
        "dbd/huntress/projmetal3.mp3",
        "dbd/impact/imp_sur_chainlinkfence_bounce_01.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_02.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_03.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_04.ogg",
        "dbd/impact/imp_sur_chainlinkfence_bounce_05.ogg",
        "dbd/impact/sfx_impact_barrel_metal_07.ogg",
        "dbd/impact/sfx_impact_barrel_metal_08.ogg",
        "dbd/impact/sfx_impact_barrel_metal_09.ogg",
        "dbd/impact/sfx_impact_barrel_metal_10.ogg",
        "dbd/impact/sfx_impact_barrel_metal_11.ogg",
        "dbd/impact/sfx_impact_barrel_metal_12.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_metal_hard_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_01.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_02.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_03.ogg",
        "dbd/impact/sfx_weapon_impact_metal_soft_hit_04.ogg"
    },
    wood = {
        "dbd/huntress/projwood1.mp3",
        "dbd/huntress/projwood2.mp3",
        "dbd/huntress/projwood3.mp3",
        "dbd/impact/imp_sur_tree_bounce_01.ogg",
        "dbd/impact/imp_sur_tree_bounce_02.ogg",
        "dbd/impact/imp_sur_tree_bounce_03.ogg",
        "dbd/impact/imp_sur_tree_bounce_04.ogg",
        "dbd/impact/imp_sur_tree_bounce_05.ogg",
        "dbd/impact/imp_sur_tree_bounce_06.ogg",
        "dbd/impact/imp_sur_tree_bounce_07.ogg",
        "dbd/impact/imp_sur_tree_bounce_09.ogg",
        "dbd/impact/imp_sur_tree_bounce_10.ogg",
        "dbd/impact/imp_sur_wood_bounce_01.ogg",
        "dbd/impact/imp_sur_wood_bounce_02.ogg",
        "dbd/impact/imp_sur_wood_bounce_03.ogg",
        "dbd/impact/imp_sur_wood_bounce_04.ogg",
        "dbd/impact/imp_sur_wood_bounce_05.ogg",
        "dbd/impact/imp_sur_wood_bounce_06.ogg",
        "dbd/impact/imp_sur_wood_bounce_07.ogg",
        "dbd/impact/imp_sur_wood_bounce_09.ogg"
    },
    glass = {
        "dbd/huntress/projglass1.mp3",
        "dbd/huntress/projglass2.mp3",
        "dbd/huntress/projglass3.mp3",
        "dbd/impact/imp_sur_glass_bounce_01.ogg",
        "dbd/impact/imp_sur_glass_bounce_04.ogg",
        "dbd/impact/imp_sur_glass_bounce_05.ogg",
        "dbd/impact/imp_sur_glass_bounce_06.ogg",
        "dbd/impact/sfx_impact_plexiglass_01.ogg",
        "dbd/impact/sfx_impact_plexiglass_02.ogg",
        "dbd/impact/sfx_impact_plexiglass_03.ogg",
        "dbd/impact/sfx_impact_plexiglass_04.ogg",
        "dbd/impact/sfx_impact_plexiglass_05.ogg",
        "dbd/impact/sfx_impact_plexiglass_06.ogg",
        "dbd/impact/sfx_impact_ceramic_01.ogg",
        "dbd/impact/sfx_impact_ceramic_02.ogg",
        "dbd/impact/sfx_impact_ceramic_03.ogg",
        "dbd/impact/sfx_impact_ceramic_04.ogg",
        "dbd/impact/sfx_impact_ceramic_05.ogg",
        "dbd/impact/sfx_impact_ceramic_06.ogg",
        "dbd/impact/sfx_impact_cardboard_07.ogg",
        "dbd/impact/sfx_impact_cardboard_08.ogg",
        "dbd/impact/sfx_impact_cardboard_09.ogg"
    }
}

-- Hard-coded fallback for the original surface-prop indices used by the map
-- pools that shipped with this gamemode.
local SURFACE_ID_FALLBACK = {
    [12] = "dirt",
    [19] = "wood",
    [3]  = "metal",
    [28] = "glass",
    [30] = "rock",
    [35] = "rock",
    [47] = "rock"
}

local function GetSurfaceMaterial(surfaceProp)
    surfaceProp = surfaceProp or 0
    if surfaceProp == 0 then return "rock" end

    if util.GetSurfacePropName then
        local name = util.GetSurfacePropName(surfaceProp)
        if name then
            name = string.lower(name)
            for mat, patterns in pairs(SURFACE_MATERIALS) do
                for _, pat in ipairs(patterns) do
                    if string.find(name, pat, 1, true) then
                        return mat
                    end
                end
            end
        end
    end

    return SURFACE_ID_FALLBACK[surfaceProp] or "rock"
end

function ENT:CollideSound(data)
    local material = GetSurfaceMaterial(data and data.TheirSurfaceProps)
    local sounds = MATERIAL_SOUNDS[material]

    if sounds and #sounds > 0 then
        self:EmitSound(sounds[math.random(1, #sounds)], 80, math.random(95, 105))
    end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCode(ent)
	if CurTime() > self.DamageCD and !IsValid(self:GetOwner()) then
	
	local enttbl =
	{npc_drg_dbdhuntress = true,
	npc_drg_dbdhuntressteam = true}

	
	if !enttbl[ent:GetClass()] and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/huntress/impact"..math.random(1,3)..".mp3",80,100)
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.HatchetDamage)
	dmg:SetAttacker(self)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(self)
	ent:TakeDamageInfo(dmg)
	
	
	end
	
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:DoDamageCodeOwner(ent)
	if CurTime() > self.DamageCD and IsValid(self:GetOwner()) then
	
	local Owner = self:GetOwner()

	
	if Owner:Disposition(ent) == D_HT and self:IsViable(ent) then
	self.DamageCD = CurTime() + 1 
	self:EmitSound("dbd/huntress/impact"..math.random(1,3)..".mp3",80,math.random(90,110))	
	
	if Owner:IsPossessed() then
		Owner:PlayHitStinger(Owner:GetPossessor())
	end

	if self.InstaKill == true then
	local dmg = DamageInfo()

	dmg:SetDamage(ent:GetMaxHealth())
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	else
	
	local dmg = DamageInfo()

	dmg:SetDamage(self.HatchetDamage)
	dmg:SetAttacker(Owner)
	dmg:SetDamageType(DMG_SLASH)
	dmg:SetInflictor(Owner)
	ent:TakeDamageInfo(dmg)
	
	end
	end
	
	
	end
end

function ENT:OnRemove()
	if self.MoveSound then
	self.MoveSound:Stop()
	end
end
---------------------------------------------------------------------------------------------------------------------------------------------
function ENT:IsViable(ent)
	if ent:IsPlayer() || ent:IsNPC() || ent:IsNextBot() then
	return true
	else
	return false
	end
end