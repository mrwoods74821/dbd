game.AddParticles( "particles/ghostface_fx.pcf" )
PrecacheParticleSystem( "ghostface_puff" )

-------- Adding sound here too ------

sound.Add( {
	name = "dbd_exposed",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 100,
	pitch = 100,
	sound = "dbd/ghostface/exposed.mp3"
} )

sound.Add( {
	name = "dbdgf_spotted",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = 100,
	pitch = 100,
	sound = "dbd/ghostface/shroudspot.mp3"
} )


local meta = FindMetaTable( "Entity" )

	function meta:DBDStalkTimerCode(timervalue)
		self.Exposed = true 
		self:SetNWBool('DBDGhostface_Exposed',true)
		self:SetNWInt('DBDGhostface_ExposedDur',timervalue)
		self:SetNWInt( 'DBDExposeMeter', 0)
		self:EmitSound("dbd_exposed")
		self:SetColor(Color(128,0,0, 255))
		timer.Simple(0.5,function() if IsValid(self) then self:SetColor(Color(255,255,255)) end end)
				
		local enttimercountdown = "DBDEntity_Exposed"..self:EntIndex().."TimerCountdown"
				timer.Create(enttimercountdown, 1, timervalue*2, function()
					if IsValid(self) then
					self:SetNWInt('DBDGhostface_ExposedDur',self:GetNWInt('DBDGhostface_ExposedDur',0) - 1)
						if self:GetNWInt('DBDGhostface_ExposedDur',0) <= 0 then
						timer.Remove(enttimercountdown)
						self.Exposed = false
						self:SetNWBool('DBDGhostface_Exposed',false)
						end
					end
				end)
end

hook.Add("PlayerDeathThink", "DBDGhostface_RemoveExposedStatusIfDead" ,function(ply) ----------------- Extra checks
	if ply:GetNWBool('DBDGhostface_Exposed',false) == true then
		ply.Exposed = false 
		ply:SetNWBool('DBDGhostface_Exposed',false)
		ply:SetNWInt('DBDGhostface_ExposedDur',timervalue)
		ply:SetNWInt( 'DBDExposeMeter', 0)
	end
end)

local nextRun = 0
local cooldown = 2

hook.Add("Think", "DBDGhostface_RemoveExposedStatusIfTimerIsDone" ,function() ----------------- Remove Exposed status if meter is 0

	if ( CurTime() < nextRun ) then return end
	
	for k,v in pairs(ents.GetAll()) do
	if v:GetNWBool('DBDGhostface_Exposed',false) == true and v:GetNWInt('DBDGhostface_ExposedDur',0) == 0 then
	v.Exposed = false
	v:SetNWBool('DBDGhostface_Exposed',false)
	
	end
	end

	nextRun = CurTime() + cooldown
end)