---------------- Particles --------------
game.AddParticles( "particles/dbdartist_fx.pcf" )
PrecacheParticleSystem( "artist_crowswarm" )
PrecacheParticleSystem( "artist_featherburst" )


hook.Add("SetupPlayerVisibility", "AddCrowPVSDBD", function(pPlayer, pViewEntity)
	for k,v in pairs( ents.FindByClass("artist_crowdbd") ) do
		AddOriginToPVS(v:GetPos())
	end
end)

hook.Add("PlayerTick", "ResetCrowStatus", function(ply)
	if !ply:Alive() || ply:DrG_IsPossessing() || ply.IsControlingNPC == true then
	ply:SetNWBool('DBDArtist_Swarmed',false)
	ply:StopParticles()
	end
end)

local meta = FindMetaTable( "Entity" )


function meta:DBDResetSwarmStatus()
	self:SetNWBool('DBDArtist_Swarmed',false)
	self:StopParticles()
end

function meta:DBD_DoCrowStinger()
	local stingerf = RecipientFilter()
	stingerf:AddPlayer(self)
	
	if stinger then
	stinger:Stop()
	end
	
	local stinger = CreateSound( self, "dbd/artist/fire_stinger.mp3",stingerf )
	stinger:SetSoundLevel(0)
	stinger:Play()
end

function meta:DBDArtist_HitStinger()
	local stingerh = RecipientFilter()
	
	for k,v in pairs(player.GetAll()) do
		if !v:DrG_IsPossessing() then
		stingerh:AddPlayer(v)
		end
	end
	
	if stinger then
	stinger:Stop()
	end
	
	local stingerc = CreateSound( self, "dbd/artist/crowimpact.mp3",stingerh )
	stingerc:SetSoundLevel(0)
	stingerc:PlayEx(0.33,100)
end