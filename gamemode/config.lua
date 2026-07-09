-- DBD Gamemode Configuration
-- Edit this file to control which player is assigned to which role.
-- Values accept: SteamID64 (recommended, e.g. "76561198000000000"),
--                SteamID   (e.g. "STEAM_0:1:12345678"),
--                or exact player name.
-- Leave as "" for no preference (first connected player becomes killer).

DBD_CONFIG = DBD_CONFIG or {}

-- Player forced into the killer role every round.
DBD_CONFIG.KillerSteamID = ""

-- Player forced into the first survivor slot every round.
DBD_CONFIG.SurvivorSteamID = ""
