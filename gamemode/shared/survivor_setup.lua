-- ConCommands
if CLIENT then

    local function SurvivorSetHealthState(ply, cmd, args, argsStr)
        if IsValid(ply) and IsValid(ply:GetNW2Entity("DrGBasePossessing", NULL)) and ply:GetNW2Entity("DrGBasePossessing", NULL):GetNWBool("DBD_IsSurvivor", false) then

            local healthstates = {
                ["0"] = true,
                ["1"] = true,
                ["2"] = true,
                ["healthy"] = true,
                ["injured"] = true,
                ["dying"] = true,
            }

            if !healthstates[string.Trim(argsStr)] then print("You must type survivor's new healthstate! Available arguments are \"healthy\" (or \"0\"), \"injured\" (or \"1\") and \"dying\" (or \"2\")") return end

            local survivor = ply:GetNW2Entity("DrGBasePossessing", NULL)
            net.Start("dbd_survivor_concommand_set_health_state", true)
            net.WriteString(string.Trim(argsStr))
            net.WriteEntity(survivor)
            net.SendToServer()

        else
            print("You must possess the survivor to run this command!")
        end
    end

    local function SurvivorSetHealthStateAutoComplete(cmd, argsStr, args)
        local results = {}
        if string.find("healthy", string.Trim(argsStr)) or string.Trim(argsStr) == "0" then table.insert(results, cmd .. " healthy") table.insert(results, cmd .. " 0") end
        if string.find("injured", string.Trim(argsStr)) or string.Trim(argsStr) == "1" then table.insert(results, cmd .. " injured") table.insert(results, cmd .. " 1") end
        if string.find("dying", string.Trim(argsStr)) or string.Trim(argsStr) == "2" then table.insert(results, cmd .. " dying") table.insert(results, cmd .. " 2") end
        table.sort(results)
        return results
    end

    concommand.Add("dbd_survivor_set_healthstate", SurvivorSetHealthState, SurvivorSetHealthStateAutoComplete, "Changes the survivor's healthstate you're possessing. Available arguments are \"healthy\" (or \"0\"), \"injured\" (or \"1\") and \"dying\" (or \"2\")", {FCVAR_CHEAT, FCVAR_SERVER_CAN_EXECUTE, FCVAR_USERINFO})

end

if SERVER then
    net.Receive("dbd_survivor_concommand_set_health_state", function()

        local state = net.ReadString()
        local survivor = net.ReadEntity()
        if state == "" or !IsValid(survivor) or survivor.CurrentAction == "mori" then return end

        local ply = survivor:GetPossessor()
        if survivor.HealthState ~= "healthy" and (state == "healthy" or state == "0") then
            print("Player " .. ply:Nick() .. " setting healthy state for " .. survivor:GetClass() .. "(" .. survivor:EntIndex() .. ")")
            survivor:DoHealthyState()
        elseif survivor.HealthState ~= "injured" and (state == "injured" or state == "1") then
            print("Player " .. ply:Nick() .. " setting injured state for " .. survivor:GetClass() .. "(" .. survivor:EntIndex() .. ")")
            survivor:DoInjuredState()
        elseif survivor.HealthState ~= "dying" and (state == "dying" or state == "2") then
            print("Player " .. ply:Nick() .. " setting dying state for " .. survivor:GetClass() .. "(" .. survivor:EntIndex() .. ")")
            survivor.LastDamage = DamageInfo()
            survivor.LastDamage:SetAttacker(ply)
            survivor.LastDamage:SetInflictor(game.GetWorld())
            survivor.LastDamage:SetDamage(survivor.SpawnHealth)
            survivor.LastDamage:SetDamageType(DMG_GENERIC)
            survivor.LastDamage:SetDamagePosition(survivor:GetPos() - survivor:GetForward() * 5)
            survivor:TakeDamageInfo(survivor.LastDamage)
        end

    end)
end

-- ConVars
local defaultSpeed = 280 -- Was 210 as 4.0 m/s
DBD_SVR_CVAR_SERVERSETUP = CreateConVar("dbd_survivor_server_setup", 0, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "If enabled, all survivors use settings set by the server/host, regardless of the settings set by other clients. Otherwise, the survivors use the settings of the users who spawned them. Can be changed by the server/host only.")
DBD_SVR_CVAR_HEALTH = CreateConVar("dbd_survivor_health", 100, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's max health amount.", 1)

DBD_SVR_CVAR_DYINGTIME = CreateConVar("dbd_survivor_dying_time", 240, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the time in seconds it takes for survivor to perish in dying state. Zero value makes them turn into ragdoll on fatal damage instantly.", 0)
DBD_SVR_CVAR_DYINGTIMERESET = CreateConVar("dbd_survivor_dying_time_reset", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes whether the bleedout time in the dying state should be fully reset or should it keep the same value of the last time survivor being downed.", 0)
DBD_SVR_CVAR_DYINGRECOVERRATE = CreateConVar("dbd_survivor_dying_recover_rate", 32, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the speed at which survivors will be able to recover by themselves in the dying state. Value represents the time in seconds needed to get to the next healthstate.", 0)
DBD_SVR_CVAR_DYINGRECOVERCAP = CreateConVar("dbd_survivor_dying_recover_cap", 95, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the max percentage cap of survivor's self-recovering progress in the dying state. The rest of the heal progress will require the help of another survivor teammate.", 0, 100)

DBD_SVR_CVAR_SPEEDRUN = CreateConVar("dbd_survivor_speed_run", defaultSpeed, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's running speed in units per second.", 0)
DBD_SVR_CVAR_SPEEDWALK = CreateConVar("dbd_survivor_speed_walk", defaultSpeed * 0.565, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's walking speed in units per second.", 0)
DBD_SVR_CVAR_SPEEDCROUCH = CreateConVar("dbd_survivor_speed_crouch", defaultSpeed * 0.2825, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's crouching speed in units per second.", 0)
DBD_SVR_CVAR_SPEEDCRAWL = CreateConVar("dbd_survivor_speed_crawl", defaultSpeed * 0.175, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's crawling speed in units per second.", 0)
DBD_SVR_CVAR_SPEEDACCELERATION = CreateConVar("dbd_survivor_speed_acceleration", 700, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's speed acceleration (and deceleration too) in units per second. Can be modified to make the survivor's movement more stable.", 0)

DBD_SVR_CVAR_HITBOOSTTIME = CreateConVar("dbd_survivor_hit_boost_time", 1.8, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's on injury speed boost duration. It also affects how long the survivor will be able to pass through other entities.", 0)
DBD_SVR_CVAR_HITBOOSTMULT = CreateConVar("dbd_survivor_hit_boost_multiplier", 1.65, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the survivor's on injury speed boost multiplier.")

DBD_SVR_CVAR_BLOODTRAIL = CreateConVar("dbd_survivor_blood_trail", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will leave a blood trail while being injured.")

DBD_SVR_CVAR_CLIMBEVERYTHING = CreateConVar("dbd_survivor_climb_everything", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will be able to climb on almost everything.")
DBD_SVR_CVAR_CLIMBLADDERS = CreateConVar("dbd_survivor_climb_ladders", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will be able to use ladders (created in navmesh) to climb up.")

DBD_SVR_CVAR_JUMPABILITY = CreateConVar("dbd_survivor_jump_ability", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so that the survivors can learn how to jump! Replaces ability to vault obstacles.")
DBD_SVR_CVAR_JUMPHEIGHT = CreateConVar("dbd_survivor_jump_height", 68, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "You can also change the value by which bots can jump higher (or lower)!", 1)

DBD_SVR_CVAR_FALLSTAGGERMINHEIGHT = CreateConVar("dbd_survivor_fall_stagger_min_height", 65.62, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the minimum height for survivor's short fall stagger.", 0)
DBD_SVR_CVAR_FALLSTAGGERMAXHEIGHT = CreateConVar("dbd_survivor_fall_stagger_max_height", 262.47, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the maximum height for survivor's long fall stagger.", 0)
DBD_SVR_CVAR_FALLSTAGGERMINTIME = CreateConVar("dbd_survivor_fall_stagger_min_time", 0.5, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the minimum duration of survivor's fall stagger.", 0)
DBD_SVR_CVAR_FALLSTAGGERMAXTIME = CreateConVar("dbd_survivor_fall_stagger_max_time", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the maximum duration of survivor's fall stagger.", 0)

-- DBD_SVR_CVAR = CreateConVar("dbd_survivor_use_ability", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will be able to interact with things requiring \"+use\" key.")

-- DBD_SVR_CVAR = CreateConVar("dbd_survivor_door_auto", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so the doors will open and close automatically, when the survivor approaches.")
DBD_SVR_CVAR_DOORLOCK = CreateConVar("dbd_survivor_door_lock", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will lock the doors after closing them.")
DBD_SVR_CVAR_DOORUNLOCK = CreateConVar("dbd_survivor_door_unlock", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors will unlock the locked doors.")

DBD_SVR_CVAR_HEALING = CreateConVar("dbd_survivor_healing", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes if the survivors will be able to heal each other.")
DBD_SVR_CVAR_HEALINGRATE = CreateConVar("dbd_survivor_healing_rate", 16, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the speed at which survivors will heal their teammates. Value represents the time in seconds needed to get to the next healthstate.", 0)
DBD_SVR_CVAR_HEALERSCAP = CreateConVar("dbd_survivor_healers_cap", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the maximum number of survivors who can heal one survivor at a time.", 0, 4)
DBD_SVR_CVAR_SELFCARE = CreateConVar("dbd_survivor_selfcare", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn this on to allow every survivor to heal by themselves. Turn it off to allow survivors only to mend (heal to the injured state).")

-- Misc or Survivor Specific
DBD_SVR_CVAR_MORI = CreateConVar("dbd_survivor_mori", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so survivors could be moried by the DBD Killers when downed.")
DBD_SVR_CVAR_MORITRESHOLD = CreateConVar("dbd_survivor_mori_treshold", 2, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the amount of needed transitions to dying state, so the survivor can be moried.", 1)

DBD_SVR_CVAR_CHASESCREAM = CreateConVar("dbd_survivor_chase_scream", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes if survivor will use scare screams when being chased.")
DBD_SVR_CVAR_CHASESCREAMGESTURE = CreateConVar("dbd_survivor_chase_scream_gesture", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes if survivor will use scream gesture when being chased. Chase Scream must be enabled.")

DBD_SVR_CVAR_AI_SPEAKCHANCE = CreateConVar("dbd_survivor_ai_speak_chance", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the chance that a survivor bot will try to say some lobby voiceline to another survivor on sight.", 0, 100)

DBD_SVR_CVAR_AURA_MODE = CreateConVar("dbd_survivor_aura_mode", 1, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "Changes which auras the players possessing the survivors will be able to see of other survivors. 0 - Auras disabled, 1- Only downed auras, 2 - From injured to downed auras, 3 - From healthy to downed auras. Can be changed by the server/host only.")
DBD_SVR_CVAR_AURA_TRANSMIT = CreateConVar("dbd_survivor_aura_transmit", 1, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED}, "Turn it on so survivors will be transmitted everywhere to every client. This will make their auras to not stuck outside PVS but it can have an impact on the server performance. Can be changed by the server/host only.")

CreateConVar("dbd_survivor_s19_model", 3, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the model version used for the Nancy Wheeler. Accepts number values from 0 to more.")
CreateConVar("dbd_survivor_s29_voice", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the voiceover version used for the Jonah Vasquez. Accepts number values from 0 to more.")

-- Interactable Objects
DBD_PALLET_CVAR_DAMAGEABLE = CreateConVar("dbd_pallet_damageable", 1, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so the pallets could be broken by damaging them.")
DBD_PALLET_CVAR_HEALTH = CreateConVar("dbd_pallet_health", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the pallet's max health amount.", 1)
DBD_PALLET_CVAR_DAMAGE = CreateConVar("dbd_pallet_damage", 50, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Changes the pallet drop damage amount to other entities.", 0)
DBD_PALLET_CVAR_PULLABLE = CreateConVar("dbd_pallet_pullable", 0, {FCVAR_ARCHIVE, FCVAR_USERINFO}, "Turn it on so the pallets could be pulled up back.")

if CLIENT then
    -- Client ConVars
    DBD_SVR_CVAR_HUD_DISPLAYCOUNT = CreateClientConVar("dbd_survivor_hud_displaycount", 4, true, false, "Changes the maximum number of survivors displayed on the HUD.", 0, 8)
    DBD_SVR_CVAR_HUD_DISPLAYHOOKSTRIKES = CreateClientConVar("dbd_survivor_hud_display_hookstrikes", 1, true, false, "Toggle the display of kinda the \"hook stages\" on the HUD. Two white marks means the Memento Mori can be used on the survivor by the DBD Killers.")
    DBD_SVR_CVAR_HUD_DISPLAYDOWNCOUNT = CreateClientConVar("dbd_survivor_hud_display_downcount", 1, true, false, "Toggle the display of the survivor's dying state transition count on the HUD.")
    DBD_SVR_CVAR_HUD_DISPLAYHEALTHBAR = CreateClientConVar("dbd_survivor_hud_display_healthbar", 1, true, false, "Toggle the display of the survivor's health bar (AKA bleed out timer).")
    DBD_SVR_CVAR_HUD_DISPLAYBOTTAG = CreateClientConVar("dbd_survivor_hud_display_bottag", 0, true, false, "Toggle the display of the \"BOT\" tags for survivors, if they're not possessed.")

    DBD_SVR_CVAR_AURA_COLOR_HEALTHY = CreateClientConVar("dbd_survivor_aura_color_healthy", "255 255 0", true, false, "Changes the RGB aura color for healthy survivors.")
    DBD_SVR_CVAR_AURA_COLOR_INJURED = CreateClientConVar("dbd_survivor_aura_color_injured", "255 128 0", true, false, "Changes the RGB aura color for injured survivors.")
    DBD_SVR_CVAR_AURA_COLOR_DOWNED = CreateClientConVar("dbd_survivor_aura_color_downed", "255 0 0", true, false, "Changes the RGB aura color for downed survivors.")
end

-- Precaching Particles
-- game.AddParticles() must be called at FILE SCOPE (not in a hook). The engine
-- processes the registered PCF list during its initialization phase, BEFORE any
-- InitPostEntity hooks fire. Calling it inside InitPostEntity is too late --
-- the engine has already flushed the list, producing "unknown particle system"
-- warnings. PrecacheParticleSystem() is deferred to InitPostEntity since that's
-- when entities exist and precaching makes sense.

local DBD_PCF_FILES = {
	"particles/blood_impact.pcf",
	"particles/impact_fx.pcf",
	"particles/dbd/dbd_particles_fx.pcf",
	"particles/dbdartist_fx.pcf",
	"particles/dbdcenobite_fx.pcf",
	"particles/dbdclown_fx.pcf",
	"particles/dbddoctor_fx.pcf",
	"particles/dbddredge_fx.pcf",
	"particles/dbdhag_fx.pcf",
	"particles/dbdhawkins_fx.pcf",
	"particles/dbdknight_fx.pcf",
	"particles/dbd_macmillanestates_fx.pcf",
	"particles/dbdmori_fx.pcf",
	"particles/dbdnemesis_fx.pcf",
	"particles/dbdnurse_fx.pcf",
	"particles/dbdoni_fx.pcf",
	"particles/dbdunknown_fx.pcf",
	"particles/dbdxeno_effects.pcf",
	"particles/executioner_fx.pcf",
	"particles/ghostface_fx.pcf",
	"particles/nightmaredbd_fx.pcf",
	"particles/plague_fx.pcf",
	"particles/singularitydbd_fx.pcf",
}

local DBD_PARTICLES = {
	-- HL2 / generic impacts (used by gamemode code)
	"blood_advisor_puncture",
	"blood_advisor_shrapnel_spray_1",
	"impact_wood",
	"impact_wood_cheap",

	-- Map fog / atmosphere
	"dbd_mapfog",
	"dbd_fog2",
	"dbd_fog3",
	"dbdhawkins_entitydust",

	-- Artist
	"artist_crowswarm",
	"artist_featherburst",

	-- Blight / Mori
	"blood_impact_red_01_blight",
	"blood_impact_red_01_chunk_blight",
	"blood_impact_red_01_goop_blight",
	"blood_impact_red_01_mist_blight",
	"blood_impact_red_01_smalldroplets_blight",
	"dbdblight_moribubbles_01",
	"dbdblight_moribubbles_01_main",

	-- Cenobite
	"cenobite_chainportal",
	"cenobite_chainportalicon",
	"cenobite_chainportalmini",
	"cenobite_chainportaliconmini",
	"cenobite_portalwipe",
	"cenobite_portalwipeicon",

	-- Clown
	"dbdclown_gascloud",
	"dbdclown_gascloudb",
	"dbdclown_gascloudc",

	-- Doctor
	"doctor_sparkblast",
	"doctor_sparktherapy",
	"doctor_staticblast",
	"therapy_spark",
	"victim_shock",
	"victim_shockb",

	-- Dredge
	"remnant_puff",
	"remnant_puffb",
	"dredge_smoke",
	"dredge_smoke2",

	-- Executioner
	"executioner_previz",
	"executioner_previzb",
	"executioner_previzc",
	"executioner_barbedwire",

	-- Ghostface
	"ghostface_puff",

	-- Hag
	"hag_dirtsplash",

	-- Knight
	"dbdknight_fire",
	"dbdknight_targetring",
	"dbdknight_carni",
	"dbdknight_assassin",
	"dbdknight_jailer",
	"dbdknight_puff",
	"dbdknight_puffb",
	"dbdknight_patrolpoint",
	"dbdknight_patrolpoint_b",
	"dbdknight_sizzle",
	"knight_standardbase",
	"knight_standardbase_b",
	"knight_standardpassive",

	-- Nemesis
	"dbdnem_fire1",
	"dbdnem_contamination",

	-- Nurse
	"nurse_handparticle",

	-- Oni
	"oni_explosion",
	"oni_fire",
	"oni_bloodparticle",
	"oni_bloodpassive",

	-- Plague
	"plague_purge1",
	"plague_single_vomit_b",
	"plague_vomit_single",
	"plague_corrupt_single",
	"plague_corruptparticles",

	-- Singularity
	"singularity_goop",
	"singularity_teleportgoop",
	"singularity_teleportgoop_b",
	"singularity_teleportgoop_c",
	"singularity_overclockstatic",
	"ocstatic_b",
	"ocstatic_c",
	"singularity_empblast",
	"singularity_empblast_b",
	"singularity_empblast_c",

	-- Unknown
	"unknown_ball",
	"unknown_goop",
	"unknown_goop_drip",
	"unknown_dust_mori",
	"unknown_impact",

	-- Xeno
	"dbdxeno_flame",
	"dbdxeno_smoke",
	"dbdxeno_explosion",

	-- Nightmare (Freddy)
	"nightmare_bloodsplatter_b",
	"nightmare_bloosplatter",
	"nightmare_bloosplatter_c",
	"nightmare_dreamparticles",
}

-- Register all PCF files at file scope so the engine processes them
-- during its initialization phase (before InitPostEntity hooks fire).
for _, pcf in ipairs(DBD_PCF_FILES) do
	game.AddParticles(pcf)
end

hook.Add("InitPostEntity", "DBD_PrecacheParticles", function()
	for _, name in ipairs(DBD_PARTICLES) do
		PrecacheParticleSystem(name)
	end
end)

-- Network Strings
if SERVER then
    util.AddNetworkString("dbd_survivor_concommand_set_health_state")
end

-- Constants
DBD_RANGE_METER = 52.5
DBD_COLORS_AURA = {
    -- Red
    Color(249, 70, 70),
    Color(226, 100, 101),
    Color(148, 88, 88),
    -- Orange
    Color(168, 88, 0),
    Color(204, 136, 61),
    Color(169, 137, 88),
    -- Yellow
    Color(173, 170, 7),
    Color(137, 140, 33),
    Color(149, 146, 93),
    -- Green
    Color(102, 142, 45),
    Color(147, 168, 93),
    Color(144, 162, 122),
    -- Cyan
    Color(88, 160, 136),
    Color(63, 123, 89),
    Color(124, 148, 124),
    -- Blue
    Color(88, 123, 187),
    Color(87, 123, 147),
    Color(87, 99, 123),
    -- Purple
    Color(62, 55, 123),
    Color(110, 78, 161),
    Color(136, 123, 166),
    -- Pink
    Color(158, 66, 107),
    Color(170, 88, 136),
    Color(178, 107, 149),
    -- White
    Color(136, 136, 136),
    Color(178, 178, 178),
}

DBD_COLORS_SCRATCHMARKS = {
    -- Scratchmarks' Palette
    Color(254, 2, 0),
    Color(45, 123, 189),
    Color(21, 166, 151),
    Color(206, 67, 34),
    Color(202, 130, 30),
    Color(182, 0, 75),
    Color(81, 133, 25),
    Color(0, 120, 113),
    Color(119, 114, 94),
    Color(86, 59, 166),
}

-- Survivor Ambient Music
DBD_SVR_MU_LAYER1 = NULL
DBD_SVR_MU_LAYER2 = NULL
DBD_SVR_MU_LAYER3 = NULL