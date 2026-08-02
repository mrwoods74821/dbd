DeriveGamemode("sandbox")

GM.Name = "Dead By Daylight"
GM.Author = "Elijah"
GM.Email = ""
GM.Website = ""
GM.TeamBased = false

DBD = DBD or {}
DBD.Version = "0.1.0"
DBD.SelectedKillers = {
    npc_drg_dbdtrapper = true,
    npc_drg_dbdhillbilly = true,
    npc_drg_dbdwraith = true,
    npc_drg_dbdnurse = true,
    npc_drg_dbdhuntress = true,
}

local function IncludeShared(path)
    if SERVER then AddCSLuaFile(path) end
    return include(path)
end

IncludeShared("sh_particles.lua")
IncludeShared("framework/niknaks/sh_bootstrap.lua")
IncludeShared("framework/drgbase/sh_bootstrap.lua")
IncludeShared("integrations/survivors/sh_setup.lua")
IncludeShared("integrations/killers/sh_setup.lua")
IncludeShared("integrations/terror_radius/sh_terror_radius.lua")
