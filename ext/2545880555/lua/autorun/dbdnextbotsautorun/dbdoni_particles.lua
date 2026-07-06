game.AddParticles( "particles/dbdoni_fx.pcf" )
PrecacheParticleSystem( "oni_bloodparticle" )
PrecacheParticleSystem( "oni_bloodpassive" )
PrecacheParticleSystem( "oni_explosion" )
PrecacheParticleSystem( "oni_fire" )

game.AddParticles( "particles/dbdmori_fx.pcf" )
PrecacheParticleSystem( "blood_impact_red_01_blight" )
PrecacheParticleSystem( "blood_impact_red_01_chunk_blight" )
PrecacheParticleSystem( "blood_impact_red_01_goop_blight" )
PrecacheParticleSystem( "blood_impact_red_01_mist_blight" )
PrecacheParticleSystem( "blood_impact_red_01_smalldroplets_blight" )
PrecacheParticleSystem( "dbdblight_moribubbles_01_main" )
PrecacheParticleSystem( "dbdblight_moribubbles_01" )



------- Sounds too ---------

for count = 1, 4, 1 do
sound.Add( {
	name = "oni_run"..count,
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/oni/run"..count..".mp3"
} )

end

for count = 1, 4, 1 do
sound.Add( {
	name = "oni_footstep"..count,
	channel = CHAN_ITEM,
	volume = 0.5,
	level = 80,
	pitch = {90, 115},
	sound = "dbd/oni/footstep"..count..".mp3"
} )

end