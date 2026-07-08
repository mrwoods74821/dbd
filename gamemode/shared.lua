GM.Name = "Dead By Daylight"
GM.Author = "dayflare"
GM.Version = "0.2"

DeriveGamemode("sandbox")

-- DBD NPC framework: must load before entities/entities/ scripts.
-- shared/survivor_setup.lua defines DBD_RANGE_METER (used at file-load time by
-- drgbase_nextbot_dbdsurvivor/shared.lua); shared/lockers.lua adds Vehicle meta
-- methods (SearchEmpty/SearchFound) referenced by the killer base.
include("shared/niknaks.lua")
include("shared/survivor_setup.lua")
include("shared/lockers.lua")

TEAM_SURVIVOR = 1
TEAM_KILLER = 2
TEAM_SPECTATOR = 3

function GM:CreateTeams()
    team.SetUp(TEAM_SURVIVOR, "Survivors", Color(80, 150, 255), false)
    team.SetUp(TEAM_KILLER, "Killer", Color(200, 40, 40), false)
    team.SetUp(TEAM_SPECTATOR, "Spectators", Color(150, 150, 150), true)
end

GM.DBD_Killers = {
    -- Huntress only while testing killer gameplay.
    "npc_drg_dbdhuntress",
    -- "npc_drg_dbdhillbilly",
    -- "npc_drg_dbdwraith",
    -- "npc_drg_dbdnurse",
    -- "npc_drg_dbdtrapper",
    -- "npc_drg_dbddoctor",
}

GM.DBD_Survivors = {
    "npc_drg_dbd_s01_dwight",
    "npc_drg_dbd_s02_meg",
    "npc_drg_dbd_s03_claudette",
    "npc_drg_dbd_s04_jake",
    "npc_drg_dbd_s05_nea",
}

GM.DBD_GeneratorModel = "models/dbd/interactable_objects/generator/generator_ref.mdl"

ROUND_WAITING = 0
ROUND_PREP = 1
ROUND_ACTIVE = 2
ROUND_ENDED = 3

WIN_NONE = 0
WIN_SURVIVOR = 1
WIN_KILLER = 2
WIN_DRAW = 3

DBD_GEN_MAX = 7
