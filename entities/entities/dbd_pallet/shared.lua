ENT.Base 			= "base_gmodentity"
ENT.Type 			= "ai"
ENT.PrintName 		= "#dbd_pallet"
ENT.Author 			= "The Villain"
ENT.Purpose 		= "Stop Sign for the Killer"
ENT.Category		= "Dead by Daylight - Survivors"
ENT.Spawnable = true
ENT.AdminSpawnable = false

-- Main --
ENT.SpawnHealth = 50
ENT.CollisionBounds = {
	["mins"] = Vector(-10, -10, 0),
	["maxs"] = Vector(10, 10, 86),
}
ENT.DroppedCollisionBounds = {
	["mins"] = Vector(0, -28, 0),
	["maxs"] = Vector(82, 28, 50),
}
ENT.DropHitBox = {
	["mins"] = Vector(10, -58, 0),
	["maxs"] = Vector(83, 58, 86),
}
ENT.Dropper = NULL
ENT.Damage = 50

ENT.IsDBDItem = true
ENT.IsDropped = false
ENT.IsBreakable = false

ENT.IsDamageable = true
ENT.IsPullable = false

ENT.SoundDissolve = NULL
ENT.SoundDissolveBurn = NULL
ENT.SoundHit = NULL
ENT.SoundMove = NULL

ENT.SoundsBreak = {
	"dbd/interactable_objects/pallet/sfx_pallet_break_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_03.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_04.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_05.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_06.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_07.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_08.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_09.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_break_10.ogg"
}
ENT.SoundsDissolve = {
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_03.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_04.ogg"
}
ENT.SoundsDissolveBurn = {
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_burn_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_burn_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_dissolve_burn_03.ogg"
}
ENT.SoundsKick = {
	"dbd/interactable_objects/pallet/sfx_pallet_kick_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_03.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_04.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_05.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_06.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_07.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_08.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_09.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_kick_10.ogg"
}
ENT.SoundsHit = {
	"dbd/interactable_objects/pallet/sfx_pallet_killer_hit_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_killer_hit_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_killer_hit_03.ogg"
}
ENT.SoundsLand = {
	"dbd/interactable_objects/pallet/sfx_pallet_land_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_land_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_land_03.ogg"
}
ENT.SoundsPullUp = {
	"dbd/interactable_objects/pallet/sfx_pallet_pullup_01.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_pullup_02.ogg",
	"dbd/interactable_objects/pallet/sfx_pallet_pullup_03.ogg"
}