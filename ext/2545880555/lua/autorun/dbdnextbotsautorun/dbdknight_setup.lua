game.AddParticles( "particles/dbdknight_fx.pcf" )
PrecacheParticleSystem( "dbdknight_fire" )
PrecacheParticleSystem( "dbdknight_targetring" )
PrecacheParticleSystem( "dbdknight_carni" )
PrecacheParticleSystem( "dbdknight_assassin" )
PrecacheParticleSystem( "dbdknight_jailer" )
PrecacheParticleSystem( "knight_standardbase" )
PrecacheParticleSystem( "knight_standardbase_b" )
PrecacheParticleSystem( "dbdknight_puff" )
PrecacheParticleSystem( "dbdknight_puffb" )
PrecacheParticleSystem( "dbdknight_patrolpoint" )
PrecacheParticleSystem( "dbdknight_patrolpoint_b" )
PrecacheParticleSystem( "dbdknight_sizzle" )
PrecacheParticleSystem( "knight_standardpassive" )

sound.Add( {
	name = "dbdknight_powerstartglobal",
	channel = CHAN_STATIC,
	volume = 0.8,
	level = 85,
	pitch = 100,
	sound = "dbd/knight/weapon/use_power.mp3"
} )

sound.Add( {
	name = "dbdknight_pathloop",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 75,
	pitch = 100,
	sound = "dbd/knight/objects/path_loop.wav"
} )