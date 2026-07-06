---------------- Particles --------------
game.AddParticles( "particles/singularitydbd_fx.pcf" )
PrecacheParticleSystem( "singularity_goop" )
PrecacheParticleSystem( "singularity_teleportgoop" )
PrecacheParticleSystem( "singularity_teleportgoop_b" )
PrecacheParticleSystem( "singularity_teleportgoop_c" )
PrecacheParticleSystem( "singularity_empblast" )
PrecacheParticleSystem( "singularity_empblast_b" )
PrecacheParticleSystem( "singularity_empblast_c" )
PrecacheParticleSystem( "singularity_overclockstatic" )
PrecacheParticleSystem( "ocstatic_b" )
PrecacheParticleSystem( "ocstatic_c" )


-------- Adding sound here too ------

sound.Add( {
	name = "printer_loop",
	channel = CHAN_STATIC,
	volume = 0.75,
	level = 80,
	pitch = 100,
	sound = "dbd/singularity/printer/printer_loop.wav"
} )

sound.Add( {
	name = "dbdsingu_chargeloop",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 80,
	pitch = {98, 102},
	sound = "dbd/singularity/power/charge_loop.wav"
} )

sound.Add( {
	name = "dbdemp_start",
	channel = CHAN_STATIC,
	volume = 0.75,
	level = 80,
	pitch = {95, 105},
	sound = "dbd/singularity/emp/start.mp3"
} )

sound.Add( {
	name = "dbdemp_blast_start",
	channel = CHAN_STATIC,
	volume = 0.65,
	level = 100,
	pitch = {95, 105},
	sound = "dbd/singularity/emp/blast_start.mp3"
} )
sound.Add( {
	name = "dbdemp_blast_radius",
	channel = CHAN_STATIC,
	volume = 0.65,
	level = 100,
	pitch = {95, 105},
	sound = "dbd/singularity/emp/blast_radius.mp3"
} )

sound.Add( {
	name = "dbdemp_beepgreen",
	channel = CHAN_STATIC,
	volume = 0.12,
	level = 100,
	pitch = {99, 101},
	sound = "dbd/singularity/emp/beep_green.mp3"
} )
sound.Add( {
	name = "dbdsingu_lockon",
	channel = CHAN_STATIC,
	volume = 0.05,
	level = 100,
	pitch = {99, 101},
	sound = "dbd/singularity/pods/lock_loop.wav"
} )
sound.Add( {
	name = "dbdemp_beepred",
	channel = CHAN_STATIC,
	volume = 0.05,
	level = 100,
	pitch = {99, 101},
	sound = "dbd/singularity/emp/beep_red.mp3"
} )
sound.Add( {
	name = "dbdsingu_charge_start",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 80,
	pitch = {99, 101},
	sound = "dbd/singularity/power/charge_start.mp3"
} )
sound.Add( {
	name = "dbdsingu_charge_end",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 80,
	pitch = {99, 101},
	sound = "dbd/singularity/power/charge_end.mp3"
} )

for count = 1, 5, 1 do
	sound.Add( {
		name = "dbdsingu_shoot_"..count,
		channel = CHAN_ITEM,
		volume = 0.65,
		level = 80,
		pitch = 100,
		sound = "dbd/singularity/power/shoot_"..count..".mp3"
	} )
	
	end

for count = 1, 4, 1 do
	sound.Add( {
		name = "dbdprinter_"..count,
		channel = CHAN_ITEM,
		volume = 0.5,
		level = 90,
		pitch = {89, 116},
		sound = "dbd/singularity/printer/press_"..count..".mp3"
	} )
	
	end

local meta = FindMetaTable( "Entity" )

function meta:DBDStartDetectEffect() 

	if self:GetNWBool('DBD_DetectEffect',false) == false then
		
		if self:GetNWBool('DBDSingu_Infected',false) == true then
			self:EmitSound("dbd/singularity/pods/warning.mp3",80,100)
		else
			self:EmitSound("dbd/singularity/power/alert.mp3",80,100)
		end

	end

		self:SetNWBool('DBD_DetectEffect',true)
		self:SetNWInt('DBD_DetectEffectDur',CurTime() + 0.25)

end

hook.Add("PlayerDeathThink", "DBDSingul_RemoveEffectsIfDeadD" ,function(ply)
	if ply:GetNWBool('DBD_DetectEffect',false) == true then
		ply:SetNWBool('DBD_DetectEffect',false)
		ply:SetNWInt('DBD_DetectEffectDur',CurTime() + 0.1)
	end

	ply:SetNWBool('DBDSingu_Infected',false)
end)

local nextRun = 0
local cooldown = 0.65

hook.Add("Think", "DBDSingul_RemoveDetectEffectIfTimerIsDone" ,function()

	if ( CurTime() < nextRun ) then return end

	for k,v in pairs(ents.GetAll()) do
		if v:IsPlayer() || v:IsNPC() || v:IsNextBot() then


		if CurTime() > v:GetNWInt('DBD_DetectEffectDur',0) then
		v:SetNWBool('DBD_DetectEffect',false)
		end
		
	if v:GetNWBool('DBD_DetectEffect',false) == true and CurTime() > v:GetNWInt('DBD_DetectEffectDur',0) then
	v:SetNWBool('DBD_DetectEffect',false)
	end
	end

	 nextRun = CurTime() + cooldown
end
end)

hook.Add( "SetupPlayerVisibility", "DBDSinguPodView_PVS", function(  )

	for k,v in pairs(ents.FindByClass("dbd_3dprinter")) do
		AddOriginToPVS( v:GetPos() )
	end


	for k,v in pairs(player.GetAll()) do
	if v:DrG_IsPossessing() then
		local bot = v:DrG_Possessing()
		local curpod = bot:GetNWEntity('DBDSingu_CurPod',nil)

		if IsValid(curpod)  then
			AddOriginToPVS( curpod:GetPos() )
		end
	end

end
end )

