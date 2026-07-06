ENT.Base 			= "base_gmodentity"
ENT.Type 			= "ai"
ENT.PrintName 		= "The Blood Orb"
ENT.Author 			= "Jmar"
ENT.Purpose 		= "Absorbed by Oni"

-- Network Variables --
-- Network Variables (created on both realms so clients can read them)
CreateConVar("dbd_bloodorb_renderrange", 500, 0, "Distance at which blood orbs render")
CreateConVar("dbd_bloodorb_maxactive", 300, 0, "Maximum number of active blood orbs")
CreateConVar("dbd_bloodorb_spawnrate", 10, 0, "Time in seconds between spawns from same entity")
CreateConVar("dbd_bloodorb_hpthreshold", 0.80, 0, "Health percentage threshold for spawning orbs")
CreateConVar("dbd_bloodorb_absorb_amount", 10, 0, "How many blood charges one orb gives when absorbed")