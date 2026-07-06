---------------- Entity --------------
list.Set("SpawnableEntities", "nemesis_vaccinecratedbd", {
	Name = "Vaccine Crate",
	Class = "nemesis_vaccinecratedbd",
	Category = "Dead by Daylight"
})
---------------- Particles --------------

game.AddParticles( "particles/dbdnemesis_fx.pcf" )
PrecacheParticleSystem( "dbdnem_contamination" )
PrecacheParticleSystem( "dbdnem_fire1" )
---------------- Sounds --------------
sound.Add( {
	name = "dbdnem_contaminate",
	channel = CHAN_STATIC,
	volume = 0.55,
	level = 100,
	pitch = {95, 110},
	sound = "dbd/nemesis/contaminated.mp3"
} )
sound.Add( {
	name = "dbdnem_cured1",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 0,
	pitch = {95, 110},
	sound = "dbd/nemesis/cure1.mp3"
} )
sound.Add( {
	name = "dbdnem_cured2",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 0,
	pitch = {95, 110},
	sound = "dbd/nemesis/cure2.mp3"
} )
sound.Add( {
	name = "dbdnem_inject1",
	channel = CHAN_STATIC,
	volume = 0.25,
	level = 100,
	pitch = {75, 80},
	sound = "dbd/nemesis/vaccine/syringeinject1.mp3"
} )
sound.Add( {
	name = "dbdnem_inject2",
	channel = CHAN_STATIC,
	volume = 0.25,
	level = 100,
	pitch = {75, 80},
	sound = "dbd/nemesis/vaccine/syringeinject2.mp3"
} )
sound.Add( {
	name = "dbdnem_tier2",
	channel = CHAN_STATIC,
	volume = 0.4,
	level = 100,
	pitch = {100, 100},
	sound = "dbd/nemesis/tier2.mp3"
} )
sound.Add( {
	name = "dbdnem_tier3",
	channel = CHAN_STATIC,
	volume = 0.25,
	level = 100,
	pitch = {100, 100},
	sound = "dbd/nemesis/tier3.mp3"
} )
sound.Add( {
	name = "dbdnem_stars1",
	channel = CHAN_STATIC,
	volume = 0.55,
	level = 85,
	pitch = {100, 100},
	sound = "dbd/nemesis/stars1.mp3"
} )
sound.Add( {
	name = "dbdnem_stars2",
	channel = CHAN_STATIC,
	volume = 0.55,
	level = 85,
	pitch = {100, 100},
	sound = "dbd/nemesis/stars2.mp3"
} )
sound.Add( {
	name = "dbdnem_stars3",
	channel = CHAN_STATIC,
	volume = 0.55,
	level = 85,
	pitch = {100, 100},
	sound = "dbd/nemesis/stars3.mp3"
} )

local meta = FindMetaTable( "Entity" )
CreateConVar("dbd_vaccine_curetime",3,FCVAR_LUA_SERVER)
CreateConVar("dbd_crate_revealtime",3,FCVAR_LUA_SERVER)
CreateConVar("dbd_zom_revealtime",5,FCVAR_LUA_SERVER)
function meta:DBDContaminate() ----------- become contaminated
	if self:GetNWBool('DBDNem_Contaminated',false) == false then
	self:SetNWBool('DBDNem_Contaminated',true)
	ParticleEffectAttach("dbdnem_contamination", 4,self,-1 )
	------------- create particle timers -----------------
	
	local enttimer = "Entity_DBDNemesis_"..self:EntIndex().."ParticleTimer" --------- particle timer
	timer.Create(enttimer, 2.5, 86400, function()
	if IsValid(self) and self:GetNWBool('DBDNem_Contaminated',false) == true then
	ParticleEffectAttach("dbdnem_contamination", 4,self,-1 )
	else
	timer.Remove(enttimer)
	end
	end)
	
	end
end

function meta:DBDReveal_VaccineCrate() ----------- While contaminated, reveal to nemesis possessors if they interacted with a crate for a short period
	if self:GetNWBool('DBDNem_Contaminated',false) == true and self:GetNWBool('DBDNem_CrateRevealed',false) == false then
	self:SetNWBool('DBDNem_CrateRevealed',true)
	timer.Simple(GetConVarNumber("dbd_crate_revealtime"),function() if IsValid(self) then self:SetNWBool('DBDNem_CrateRevealed',false) end end)
	end
end

function meta:DBDReveal_ZombieAlert() ----------- While contaminated, reveal to nemesis possessors if they get spotted by a zombie for a short period
	if self:GetNWBool('DBDNem_Contaminated',false) == true and self:GetNWBool('DBDNem_ZomRevealed',false) == false then
	self:SetNWBool('DBDNem_ZomRevealed',true)
	timer.Simple(GetConVarNumber("dbd_zom_revealtime"),function() if IsValid(self) then self:SetNWBool('DBDNem_ZomRevealed',false) end end)
	end
end

function meta:DBDReveal_VacCured()
	if self:GetNWBool('DBDNem_Vaccured',false) == false then
	self:SetNWBool('DBDNem_Vaccured',true)
	timer.Simple(1,function() if IsValid(self) then self:SetNWBool('DBDNem_Vaccured',false) end end)
	end
end

hook.Add("PlayerDeathThink", "DBDNem_ResetContaminationDeath" ,function(ply) ----------------- Reset contamination status after death.
	ply:SetNWBool('DBDNem_Contaminated',false)
	ply:SetNWBool('DBDNem_CrateRevealed',false)
end)


hook.Add("SetupPlayerVisibility", "DBDNem_AddZombieToPVS", function(pPlayer, pViewEntity)
	for k,v in pairs( ents.FindByClass("npc_drg_dbdzombie") ) do
		AddOriginToPVS(v:GetPos())
	end
end)