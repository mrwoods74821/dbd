ENT.Type = "ai"
ENT.Base = "base_gmodentity"
ENT.PrintName = "DBD Hatch"
ENT.Author = "elijah"
ENT.Category = "Dead by Daylight"
ENT.Spawnable = false
ENT.AdminOnly = true
ENT.RenderGroup = RENDERGROUP_OPAQUE

ENT.Model = "models/dbd/interactable_objects/hatch/hatch_ref.mdl"

ENT.SoundsAmbience = {
	"dbd/sfx/hatch/0004.mp3",
}

-- Sliding/swinging metal sounds played during the open animation.
ENT.SoundsOpen = {
	"dbd/sfx/hatch/0001.mp3",
	"dbd/sfx/hatch/0006.mp3",
	"dbd/sfx/hatch/0010.mp3",
	"dbd/sfx/hatch/0016.mp3",
	"dbd/sfx/hatch/0019.mp3",
}

-- Lock/tinker sounds played at the start and end of the open animation.
ENT.SoundsTinker = {
	"dbd/sfx/hatch/0002.mp3",
	"dbd/sfx/hatch/0003.mp3",
	"dbd/sfx/hatch/0009.mp3",
	"dbd/sfx/hatch/0013.mp3",
	"dbd/sfx/hatch/0014.mp3",
	"dbd/sfx/hatch/0017.mp3",
	"dbd/sfx/hatch/0018.mp3",
	"dbd/sfx/hatch/0020.mp3",
	"dbd/sfx/hatch/0021.mp3",
}

ENT.SoundsShut = {
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_01.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_02.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_03.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_04.ogg",
	"dbd/interactable_objects/hatch/sfx_hatch_close_impact_05.ogg",
}

function ENT:SetupDataTables()
	self:NetworkVar("Bool", 0, "Open")
	self:NetworkVar("Bool", 1, "Closed")
end
