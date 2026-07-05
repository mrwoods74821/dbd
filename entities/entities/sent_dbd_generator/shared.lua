ENT.Type = "anim"
ENT.Base = "base_anim"
ENT.PrintName = "DBD Generator"
ENT.Author = "elijah"
ENT.Category = "Dead by Daylight"
ENT.Spawnable = false
ENT.AdminOnly = true
ENT.RenderGroup = RENDERGROUP_OPAQUE

function ENT:SetupDataTables()
    self:NetworkVar("Float", 0, "Progress")
    self:NetworkVar("Bool", 0, "Repairing")
    self:NetworkVar("Bool", 1, "EditorMode")
    self:NetworkVar("Bool", 2, "Visible")
    self:NetworkVar("Bool", 3, "HasCollision")
    self:NetworkVar("Bool", 4, "SideFront")
    self:NetworkVar("Bool", 5, "SideBack")
    self:NetworkVar("Bool", 6, "SideLeft")
    self:NetworkVar("Bool", 7, "SideRight")
end
