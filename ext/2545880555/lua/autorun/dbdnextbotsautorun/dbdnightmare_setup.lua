list.Set("SpawnableEntities", "nightmare_alarmclockdbd", {
	Name = "The Alarm Clock",
	Class = "nightmare_alarmclockdbd",
	Category = "Dead by Daylight"
})

game.AddParticles( "particles/nightmaredbd_fx.pcf" )
PrecacheParticleSystem( "nightmare_bloodsplatter_b" )
PrecacheParticleSystem( "nightmare_dreamparticles" )

for count = 1, 5, 1 do
sound.Add( {
	name = "dbdsnare_scream"..count,
	channel = CHAN_ITEM,
	volume = 1,
	level = 100,
	pitch = {100},
	sound = "dbd/nightmare/snaretrigger"..count..".mp3"
} )
end
