--------------- Rope ---------------
list.Set( "RopeMaterials", "DBDChain",		"dbdrope/shared_chain" )
--------------- Effect Entity ---------------
list.Set("SpawnableEntities", "cenobite_mainchainspawn", {
	Name = "Portal Effect",
	Class = "cenobite_mainchainspawn",
	Category = "Dead by Daylight"
})
--------------- Particles ---------------
game.AddParticles( "particles/dbdcenobite_fx.pcf" )
PrecacheParticleSystem( "cenobite_chainportal" )
PrecacheParticleSystem( "cenobite_chainportalicon" )
PrecacheParticleSystem( "cenobite_chainportalmini" )
PrecacheParticleSystem( "cenobite_chainportaliconmini" )

hook.Add("SetupMove", "DBD_DisableSprintChains", function(ply, mvd, cmd)
	if ply:GetNWBool('DBDChained',false) == true then
	ply:SetRunSpeed(ply:GetWalkSpeed()) 
	end
end)

hook.Add("PlayerPostThink", "DBD_RemoveStatusControl" ,function(ply) ---- reset chain status
	if ply:DrG_IsPossessing() || !ply:Alive() then
	ply:SetNWBool('DBDChained',false)
	end
end)
 
--------- Meta -----------

local meta = FindMetaTable( "Entity" )

function meta:DBDReveal_LamentPickup(dur) ----------- Reveal all players for a set period
	self:SetNWBool('DBDCen_Revealed',true)
	timer.Simple(dur,function() if IsValid(self) then
	self:SetNWBool('DBDCen_Revealed',false)
	end end)
end

------------- Sounds -------------

sound.Add( {
	name = "cenobite_lamentloop",
	channel = CHAN_ITEM,
	volume = 0,
	level = 0,
	pitch = 100,
	sound = "dbd/cenobite/box/lamentloop.wav"
} )

sound.Add( {
	name = "cenobite_bell",
	channel = CHAN_ITEM,
	volume = 0.85,
	level = 90,
	pitch = 100,
	sound = "dbd/cenobite/box/teleportbell.mp3"
} )


sound.Add( {
	name = "cenobite_chainstrikemain",
	channel = CHAN_ITEM,
	volume = 0.65,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/main_chainstrike.mp3"
} )

sound.Add( {
	name = "cenobite_portal",
	channel = CHAN_ITEM,
	volume = 0.25,
	level = 100,
	pitch = {90, 115},
	sound = "dbd/cenobite/vault.mp3"
} )

sound.Add( {
	name = "cenobite_gatewayopen",
	channel = CHAN_ITEM,
	volume = 0.15,
	level = 85,
	pitch = {90, 110},
	sound = "dbd/cenobite/gatewayopen.mp3"
} )

sound.Add( {
	name = "cenobite_main_chainstrike",
	channel = CHAN_ITEM,
	volume = 0.45,
	level = 90,
	pitch = {95, 105},
	sound = "dbd/cenobite/main_chainstrike.mp3"
} )

sound.Add( {
	name = "cenobite_chainmove",
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 90,
	pitch = {95, 105},
	sound = "dbd/cenobite/chain_move.mp3"
} )

for count = 1, 5, 1 do
sound.Add( {
	name = "cenobite_chainbreak"..count,
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 80,
	pitch = {95, 105},
	sound = "dbd/cenobite/chainbreak"..count..".mp3"
} )

end

for count = 1, 3, 1 do
sound.Add( {
	name = "cenobite_chainwipe"..count,
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/chainwipe"..count..".mp3"
} )

end

for count = 1, 12, 1 do
sound.Add( {
	name = "cenobite_survsolve"..count,
	channel = CHAN_ITEM,
	volume = 0.75,
	level = 80,
	pitch = {95, 105},
	sound = "dbd/cenobite/box/srv_solve"..count..".mp3"
} )

end

for count = 1, 3, 1 do
sound.Add( {
	name = "cenobite_impact"..count,
	channel = CHAN_ITEM,
	volume = 0.65,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/impact"..count..".mp3"
} )

end

for count = 1, 3, 1 do
sound.Add( {
	name = "cenobite_doorchain"..count,
	channel = CHAN_ITEM,
	volume = 0.45,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/doorchain"..count..".mp3"
} )

end

for count = 1, 3, 1 do
sound.Add( {
	name = "cenobite_attack"..count,
	channel = CHAN_ITEM,
	volume = 0.45,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/attack"..count..".mp3"
} )

end

for count = 1, 4, 1 do
sound.Add( {
	name = "cenobite_chainimp"..count,
	channel = CHAN_ITEM,
	volume = 0.45,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/chainimp"..count..".mp3"
} )

end

for count = 1, 5, 1 do
sound.Add( {
	name = "cenobite_arm"..count,
	channel = CHAN_ITEM,
	volume = 0.45,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/cenobite/arm"..count..".mp3"
} )

end

for count = 1, 6, 1 do
sound.Add( {
	name = "cenobite_repossess"..count,
	channel = CHAN_ITEM,
	volume = 0.15,
	level = 90,
	pitch = {90, 115},
	sound = "dbd/cenobite/repossess"..count..".mp3"
} )

end



