DBD = DBD or {}

local PARTICLE_FILES = {
    "particles/drgbase.pcf",
    "particles/impact_fx.pcf",
    "particles/dbd/dbd_particles_fx.pcf",
    "particles/dbdnurse_fx.pcf",
    "particles/blood_impact.pcf",
}

local PARTICLE_SYSTEMS = {
    "drg_plasma_ball",
    "drg_smokescreen",
    "impact_wood",
    "impact_wood_cheap",
    "hatch_fog",
    "nurse_handparticle",
    "blood_advisor_puncture",
    "blood_advisor_shrapnel_spray_1",
}

local MAP_PARTICLE_FILES = {
    dbd_macmilanestates = {
        "particles/dbd_macmillanestates_fx.pcf",
    },
    gm_macmillanestates = {
        "particles/dbd_macmillanestates_fx.pcf",
    },
}

local MAP_PARTICLE_SYSTEMS = {
    dbd_macmilanestates = {
        "dbd_mapfog",
    },
    gm_macmillanestates = {
        "dbd_mapfog",
    },
}

local function RegisterParticleFile(path)
    if not isstring(path) or path == "" then return end
    game.AddParticles(path)
end

local function RegisterParticleSystem(name)
    if not isstring(name) or name == "" then return end
    PrecacheParticleSystem(name)
end

function DBD.RegisterParticles()
    if DBD.ParticlesRegistered then return end
    DBD.ParticlesRegistered = true

    for _, path in ipairs(PARTICLE_FILES) do
        RegisterParticleFile(path)
    end

    local mapName = string.lower(game.GetMap() or "")

    for _, path in ipairs(MAP_PARTICLE_FILES[mapName] or {}) do
        RegisterParticleFile(path)
    end

    for _, name in ipairs(PARTICLE_SYSTEMS) do
        RegisterParticleSystem(name)
    end

    for _, name in ipairs(MAP_PARTICLE_SYSTEMS[mapName] or {}) do
        RegisterParticleSystem(name)
    end
end

DBD.RegisterParticles()
